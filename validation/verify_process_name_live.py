#!/usr/bin/env python3
"""Live differential NVML process-name tests, with real original initialization.

Requires NVIDIA device access for original nvmlInit_v2 and a C compiler for an
owned process fixture. No GPU settings or process outside the fixtures change.
"""
import argparse
import ctypes
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time

ORIGINAL=Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED_SHA256='770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
SOURCE=r'''
#include <sys/prctl.h>
#include <unistd.h>
int main(int argc, char **argv) {
    char byte;
    (void)argc; (void)argv;
    if (prctl(PR_SET_NAME, "nvrs-comm-other", 0, 0, 0)) return 2;
    if (write(STDOUT_FILENO, "R", 1) != 1) return 3;
    while (read(STDIN_FILENO, &byte, 1) > 0) { }
    return 0;
}
'''

def bind(path):
    lib=ctypes.CDLL(str(path))
    lib.nvmlInit_v2.argtypes=[];lib.nvmlInit_v2.restype=ctypes.c_int
    lib.nvmlShutdown.argtypes=[];lib.nvmlShutdown.restype=ctypes.c_int
    lib.nvmlSystemGetProcessName.argtypes=[ctypes.c_uint32,ctypes.c_void_p,ctypes.c_uint32]
    lib.nvmlSystemGetProcessName.restype=ctypes.c_int
    return lib

def observe(fn,pid,length,null=False):
    storage=(ctypes.c_ubyte*(length+32))(*([0xA5]*(length+32)))
    before=bytes(storage)
    pointer=None if null else ctypes.byref(storage,16)
    status=fn(pid,pointer,length)
    after=bytes(storage)
    assert after[:16]==before[:16] and after[16+length:]==before[16+length:], 'caller extent exceeded'
    changed=[i for i,(old,new) in enumerate(zip(before,after)) if old!=new]
    return status,after,changed

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--library',required=True,type=Path)
    ap.add_argument('--out',type=Path,help='new report path; refuses overwrite')
    args=ap.parse_args()
    digest=hashlib.sha256(ORIGINAL.read_bytes()).hexdigest()
    assert digest==EXPECTED_SHA256, 'original changed: repeat static analysis'
    rebuilt=args.library.resolve(strict=True)
    original=bind(ORIGINAL);rust=bind(rebuilt)
    old_init=original.nvmlInit_v2()
    assert old_init==0,f'original NVML initialization failed with {old_init}; run with real NVIDIA device access'
    rust_initialized=False
    children=[]
    report_rows=[]
    fixtures=[]
    old_shutdown=None;new_shutdown=None
    try:
        new_init=rust.nvmlInit_v2();assert new_init==0,f'Rust facade initialization failed with {new_init}'
        rust_initialized=True
        with tempfile.TemporaryDirectory(prefix='nvrs-process-name-') as directory:
            root=Path(directory)
            source=root/'fixture.c';exe=root/'actual-executable-name'
            source.write_text(SOURCE)
            subprocess.run(['cc','-O2','-Wall','-Wextra',str(source),'-o',str(exe)],check=True,capture_output=True)
            argv_cases=[
                ('custom_path_and_spaces',[b'/pretend/path/custom argv zero',b'--flag',b'second argument']),
                ('empty_argv0',[b'',b'empty first argument']),
                ('non_utf8_argv0',[b'/pretend/\xffname',b'arg\xfevalue']),
                ('long_extra_argument',[b'fixture-label',b'X'*6000,b'last']),
            ]
            for label,argv in argv_cases:
                child=subprocess.Popen(argv,executable=os.fsencode(exe),stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
                children.append(child)
                assert child.stdout.read(1)==b'R','controlled fixture did not become ready'
                cmdline=Path(f'/proc/{child.pid}/cmdline').read_bytes()
                comm=Path(f'/proc/{child.pid}/comm').read_bytes()
                fixture={'label':label,'pid':child.pid,'argv0_hex':argv[0].hex(),'cmdline_size':len(cmdline),'cmdline_sha256':hashlib.sha256(cmdline).hexdigest(),'comm_hex':comm.hex(),'executable_basename':exe.name}
                fixtures.append(fixture)
                lengths=sorted(set([0,1,2,3,7,8,9,16,31,32,63,64,127,128,255,256,511,512,1023,1024,4095,4096,8192,len(cmdline)-1,len(cmdline),len(cmdline)+1,len(cmdline)+2]))
                for length in lengths:
                    if length<0:continue
                    old=observe(original.nvmlSystemGetProcessName,child.pid,length)
                    new=observe(rust.nvmlSystemGetProcessName,child.pid,length)
                    assert old==new,(label,length,old[0],new[0],old[1].hex(),new[1].hex())
                    if length==0:assert old[0]==2 and not old[2]
                    else:assert old[0]==0
                    report_rows.append({'case':label,'length':length,'status':old[0],'written_byte_count':len(old[2]),'entire_buffer_sha256':hashlib.sha256(old[1]).hexdigest(),'buffer_prefix_hex':old[1][16:16+min(length,80)].hex()})
                for length in [0,1,32,4096]:
                    old=observe(original.nvmlSystemGetProcessName,child.pid,length,True)
                    new=observe(rust.nvmlSystemGetProcessName,child.pid,length,True)
                    assert old==new and old[0]==2 and not old[2]
                    report_rows.append({'case':label+'_null','length':length,'status':old[0],'written_byte_count':0})

            # An owned exited-but-unreaped child has a real empty cmdline. This
            # distinguishes NO_DATA from missing PID and successful empty output.
            zombie=children[0]
            zombie.stdin.close()
            until=time.monotonic()+5
            while time.monotonic()<until:
                state=Path(f'/proc/{zombie.pid}/status').read_text()
                if any(line.startswith('State:') and '\tZ ' in line for line in state.splitlines()):break
                time.sleep(0.005)
            else:raise AssertionError('fixture did not become zombie')
            for length in [0,1,2,32,4096]:
                old=observe(original.nvmlSystemGetProcessName,zombie.pid,length)
                new=observe(rust.nvmlSystemGetProcessName,zombie.pid,length)
                expected=2 if length==0 else 21
                assert old==new and old[0]==expected and not old[2]
                report_rows.append({'case':'zombie_empty_cmdline','length':length,'status':old[0],'written_byte_count':0})
            zombie.wait(timeout=5)
            for label,pid in [('zero_pid',0),('maximum_unsigned_pid',0xFFFFFFFF),('reaped_fixture_pid',zombie.pid)]:
                for length in [0,1,2,32,4096]:
                    old=observe(original.nvmlSystemGetProcessName,pid,length)
                    new=observe(rust.nvmlSystemGetProcessName,pid,length)
                    expected=2 if length==0 else 6
                    assert old==new and old[0]==expected and not old[2]
                    report_rows.append({'case':label,'length':length,'status':old[0],'written_byte_count':0})
    finally:
        for child in children:
            if child.stdin and not child.stdin.closed:child.stdin.close()
            try:child.wait(timeout=5)
            except subprocess.TimeoutExpired:child.kill();child.wait(timeout=5)
        if rust_initialized:new_shutdown=rust.nvmlShutdown()
        old_shutdown=original.nvmlShutdown()
    assert old_shutdown==new_shutdown==0,(old_shutdown,new_shutdown)
    report={'status':'passed','original_path':str(ORIGINAL),'original_sha256':digest,'rebuilt_path':str(rebuilt),'rebuilt_sha256':hashlib.sha256(rebuilt.read_bytes()).hexdigest(),'initialization':{'original':old_init,'rust':new_init},'shutdown':{'original':old_shutdown,'rust':new_shutdown},'case_count':len(report_rows),'all_statuses_and_entire_buffers_equal':True,'fixtures':fixtures,'cases':report_rows,'limits':['Original initialized against the actual NVIDIA driver','No process outside owned fixtures was modified','Entire output extents and both sentinels compared, including bytes after argv0 NUL','Permission-denied fopen and mid-read errors are supported by static code but not dynamically fault-injected','No concurrent process exit/race equivalence claim']}
    rendered=json.dumps(report,indent=2)+'\n'
    if args.out:
        with args.out.open('x') as out:out.write(rendered)
    if args.out:
        print(json.dumps({key: report[key] for key in ['status', 'case_count',
                         'all_statuses_and_entire_buffers_equal', 'rebuilt_sha256']}))
    else:
        print(rendered)

if __name__=='__main__':main()
