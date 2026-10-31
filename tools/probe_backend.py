#!/usr/bin/env python3
"""Read-only direct NVIDIA kernel UAPI probe: no proprietary userspace library.

Open /dev/nvidiactl O_RDONLY, query and strictly check API version, request
NV_ESC_CARD_INFO, then correlate kernel proc metadata and PCI sysfs identities.
The two ioctl request shapes come from local public NVIDIA MIT UAPI headers.
"""
import ctypes
import hashlib
import json
import os
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parent.parent
class Pci(ctypes.Structure):
    _fields_=[('domain',ctypes.c_uint32),('bus',ctypes.c_uint8),('slot',ctypes.c_uint8),('function',ctypes.c_uint8),('vendor_id',ctypes.c_uint16),('device_id',ctypes.c_uint16)]
class Card(ctypes.Structure):
    _fields_=[('valid',ctypes.c_uint8),('pci_info',Pci),('gpu_id',ctypes.c_uint32),('interrupt_line',ctypes.c_uint16),('reg_address',ctypes.c_uint64),('reg_size',ctypes.c_uint64),('fb_address',ctypes.c_uint64),('fb_size',ctypes.c_uint64),('minor_number',ctypes.c_uint32),('dev_name',ctypes.c_char*10)]
class Version(ctypes.Structure):
    _fields_=[('cmd',ctypes.c_uint32),('reply',ctypes.c_uint32),('versionString',ctypes.c_char*64)]
def request(number,size):return (3<<30)|(size<<16)|(ord('F')<<8)|number

def main():
    target=Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'evidence/device-backend/live-kernel-probe.json'
    libc=ctypes.CDLL(None,use_errno=True);libc.ioctl.argtypes=[ctypes.c_int,ctypes.c_ulong,ctypes.c_void_p];libc.ioctl.restype=ctypes.c_int
    report={'source':'direct kernel UAPI; Python ctypes, no NVIDIA userspace library loaded','open_flags':'O_RDONLY|O_CLOEXEC','struct_sizes':{'pci':ctypes.sizeof(Pci),'card':ctypes.sizeof(Card),'version':ctypes.sizeof(Version)},'calls':[],'cards':[]}
    try:
        fd=os.open('/dev/nvidiactl',os.O_RDONLY|os.O_CLOEXEC)
        try:
            for command,version in [(ord('2'),b''),(0,b'595.99.02')]:
                payload=Version(command,0,version);code=request(210,ctypes.sizeof(payload))
                ret=libc.ioctl(fd,code,ctypes.byref(payload));error=ctypes.get_errno() if ret<0 else 0
                report['calls'].append({'operation':'query_api_version' if command else 'strict_api_version_check','request':hex(code),'command':command,'input_version':version.decode(),'return':ret,'errno':error,'reply':payload.reply,'returned_version':bytes(payload.versionString).decode(errors='replace')})
                if ret<0:raise OSError(error,os.strerror(error))
            cards=(Card*32)();code=request(200,ctypes.sizeof(cards));ret=libc.ioctl(fd,code,ctypes.byref(cards));error=ctypes.get_errno() if ret<0 else 0
            report['calls'].append({'operation':'NV_ESC_CARD_INFO','request':hex(code),'return':ret,'errno':error,'capacity':32})
            if ret<0:raise OSError(error,os.strerror(error))
            for c in cards:
                if not c.valid:continue
                p=c.pci_info;bus=f'{p.domain:04x}:{p.bus:02x}:{p.slot:02x}.{p.function:x}'
                info=Path('/proc/driver/nvidia/gpus')/bus/'information';text=info.read_text();metadata={line.split(':',1)[0].strip():line.split(':',1)[1].strip() for line in text.splitlines() if ':' in line}
                sysdir=Path('/sys/bus/pci/devices')/bus
                pci={key:int((sysdir/key).read_text().strip(),16) for key in ['vendor','device','subsystem_vendor','subsystem_device']}
                row={'pci_domain':p.domain,'pci_bus':p.bus,'pci_device':p.slot,'pci_function':p.function,'vendor_id':p.vendor_id,'device_id':p.device_id,'gpu_id':c.gpu_id,'minor':c.minor_number,'proc_information_path':str(info),'proc_information':metadata,'sysfs_identity':pci,'proc_bus_matches':metadata.get('Bus Location')==bus,'proc_minor_matches':metadata.get('Device Minor')==str(c.minor_number),'sysfs_device_matches':pci['vendor']==p.vendor_id and pci['device']==p.device_id}
                report['cards'].append(row)
        finally:os.close(fd)
        report['status']='passed'
    except OSError as error:report['status']='error';report['error']={'errno':error.errno,'message':str(error)}
    report['public_sources']={str(Path('/usr/src/nvidia-595.99.02/common/inc')/name):hashlib.sha256((Path('/usr/src/nvidia-595.99.02/common/inc')/name).read_bytes()).hexdigest() for name in ['nv-ioctl.h','nv-ioctl-numbers.h','nvtypes.h']}
    target.parent.mkdir(parents=True,exist_ok=True)
    with target.open('x') as output:output.write(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
    return 0 if report['status']=='passed' else 1
if __name__=='__main__':raise SystemExit(main())
