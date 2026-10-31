#!/usr/bin/env python3
"""Observe original NVML memory/temperature ABI and validated in-process dispatch.

Only initializes NVML, resolves one physical device and runs read-only queries.
No arbitrary addresses are called. Pointer reads are limited to readable mapped
regions and offsets identified in the saved original disassembly.
"""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import struct
import subprocess
import sys

ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
SHA = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', required=True, type=Path)
    parser.add_argument('--null-bar1-child', action='store_true', help=argparse.SUPPRESS)
    args = parser.parse_args()
    assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest() == SHA
    lib = C.CDLL(str(ORIGINAL))
    for name in ['nvmlInit_v2', 'nvmlShutdown']:
        getattr(lib, name).argtypes = []; getattr(lib, name).restype = C.c_int
    lib.nvmlDeviceGetHandleByIndex_v2.argtypes = [C.c_uint, C.POINTER(C.c_void_p)]
    lib.nvmlDeviceGetHandleByIndex_v2.restype = C.c_int
    names = ['nvmlDeviceGetMemoryInfo', 'nvmlDeviceGetMemoryInfo_v2',
             'nvmlDeviceGetBAR1MemoryInfo', 'nvmlDeviceGetTemperature']
    for name in names:
        f = getattr(lib, name); f.restype = C.c_int
        f.argtypes = [C.c_void_p, C.c_uint, C.c_void_p] if name.endswith('Temperature') else [C.c_void_p, C.c_void_p]
    if args.null_bar1_child:
        assert lib.nvmlInit_v2() == 0
        data = C.create_string_buffer(64)
        status = lib.nvmlDeviceGetBAR1MemoryInfo(None, data)
        print(json.dumps({'status': status}))
        lib.nvmlShutdown()
        return
    records = []

    def observe(name, phase, handle, output_null=False, version=0x02000028, sensor=0):
        data = (C.c_ubyte * 96)(*([0xA5] * 96))
        if name.endswith('_v2'):
            C.memmove(C.byref(data, 16), struct.pack('<I', version), 4)
        before = bytes(data)
        args = [handle]
        if name.endswith('Temperature'): args.append(sensor)
        args.append(None if output_null else C.byref(data, 16))
        os.write(2, f'BEGIN {phase} {name} sensor={sensor} version={version}\n'.encode())
        status = getattr(lib, name)(*args)
        os.write(2, f'END {phase} {name} status={status}\n'.encode())
        after = bytes(data)
        assert after[:16] == before[:16] and after[80:] == before[80:]
        records.append({'phase': phase, 'function': name, 'handle_null': not handle,
                        'output_null': output_null, 'version': version if name.endswith('_v2') else None,
                        'sensor': sensor if name.endswith('Temperature') else None,
                        'status': status, 'output_hex': after[16:80].hex(),
                        'changed_offsets': [i for i in range(64) if before[i+16] != after[i+16]]})

    for name in names:
        observe(name, 'preinit', None)
        observe(name, 'preinit', None, True)
    status = lib.nvmlInit_v2()
    assert status == 0, f'original NVML initialization failed: {status}'
    try:
        handle = C.c_void_p()
        assert lib.nvmlDeviceGetHandleByIndex_v2(0, C.byref(handle)) == 0
        for name in names:
            for device in [None, handle]:
                if name == 'nvmlDeviceGetBAR1MemoryInfo' and device is None: continue
                for output_null in [False, True]:
                    observe(name, 'initialized', device, output_null)
        for version in [0, 40, 0x01000028, 0x02000018, 0x02000020, 0x02000028, 0x02000030, 0x03000028, 0xFFFFFFFF]:
            observe('nvmlDeviceGetMemoryInfo_v2', 'versions', handle, version=version)
        for sensor in [0, 1, 2, 0xFFFFFFFF]:
            observe('nvmlDeviceGetTemperature', 'sensors', handle, sensor=sensor)
        # These offsets are corroborated by original asm in evidence/rm-memory.
        maps = []
        for line in Path('/proc/self/maps').read_text().splitlines():
            f = line.split(); a, b = [int(v, 16) for v in f[0].split('-')]
            maps.append((a, b, f))
        base = min(a-int(f[2], 16) for a,b,f in maps if len(f)>5 and f[-1] == str(ORIGINAL))
        def ptr(address):
            assert any(a <= address and address+8 <= b and f[1][0] == 'r' for a,b,f in maps), hex(address)
            return C.c_uint64.from_address(address).value
        ctx = ptr(handle.value + 0x256d8)
        global_ctx = ptr(base + 0x280800 + 0xe95ca0)
        dispatch = {'device_context': hex(ctx), 'memory_service_context': hex(global_ctx),
                    'device_memory_method_elf_va': hex(ptr(ptr(ctx+0x68))-base),
                    'global_memory_method_elf_va': hex(ptr(ptr(global_ctx+0x68)+0x28)-base),
                    'bar1_method_elf_va': hex(ptr(ptr(ctx+0x68)+0x10)-base),
                    'temperature_method_elf_va': hex(ptr(ptr(ctx+0x118))-base)}
    finally:
        shutdown = lib.nvmlShutdown()
    result = {'original_path': str(ORIGINAL), 'original_sha256': SHA,
              'initialization': status, 'shutdown': shutdown, 'dispatch': dispatch,
              'case_count': len(records), 'records': records,
              'limits': ['One physical GTX1650Ti; no MIG', 'Dynamic telemetry values change between calls',
                         'Only null and valid handles tested; arbitrary invalid handles can crash the original']}
    child = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--out', str(args.out), '--null-bar1-child'], capture_output=True, text=True)
    result['isolated_null_bar1'] = {'returncode': child.returncode, 'stdout': child.stdout, 'stderr': child.stderr,
                                  'meaning': 'Signal exit is captured as original out-of-contract behavior, not a normal API status.'}
    with args.out.open('x') as out: out.write(json.dumps(result, indent=2)+'\n')
    print(json.dumps({'out': str(args.out), 'case_count': len(records), 'dispatch': dispatch}, indent=2))


if __name__ == '__main__': main()
