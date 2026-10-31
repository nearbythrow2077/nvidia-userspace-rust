#!/usr/bin/env python3
"""Direct-kernel RM prototype: owned client/device/subdevice and read-only memory query."""
import ctypes as C
import json
import os
from pathlib import Path
import sys

class Alloc(C.Structure):
    _fields_ = [('root',C.c_uint32),('parent',C.c_uint32),('new',C.c_uint32),('cls',C.c_uint32),('params',C.c_uint64),('rights',C.c_uint64),('size',C.c_uint32),('flags',C.c_uint32),('status',C.c_uint32)]
class Control(C.Structure):
    _fields_ = [('client',C.c_uint32),('object',C.c_uint32),('cmd',C.c_uint32),('flags',C.c_uint32),('params',C.c_uint64),('size',C.c_uint32),('status',C.c_uint32)]
class Free(C.Structure):
    _fields_ = [('root',C.c_uint32),('parent',C.c_uint32),('old',C.c_uint32),('status',C.c_uint32)]

def main():
    target=Path(sys.argv[1]); assert not target.exists()
    libc=C.CDLL(None,use_errno=True);libc.ioctl.argtypes=[C.c_int,C.c_ulong,C.c_void_p];libc.ioctl.restype=C.c_int
    calls=[];ctl=os.open('/dev/nvidiactl',os.O_RDWR|os.O_CLOEXEC);gpu=None;client=0
    def invoke(n,p):
        code=(3<<30)|(C.sizeof(p)<<16)|(ord('F')<<8)|n
        ret=libc.ioctl(ctl,code,C.byref(p));row={'nr':n,'size':C.sizeof(p),'return':ret,'status':getattr(p,'status',None)};calls.append(row)
        if ret<0:raise OSError(C.get_errno(),os.strerror(C.get_errno()))
        if getattr(p,'status',0):raise RuntimeError(row)
    def control(obj,cmd,p):
        block=Control(client,obj,cmd,0,C.addressof(p),C.sizeof(p),0);invoke(42,block)
    try:
        # Strict public kernel-version check, exactly the admitted release.
        class Version(C.Structure):_fields_=[('command',C.c_uint32),('reply',C.c_uint32),('version',C.c_char*64)]
        invoke(210,Version(0,0,b'595.99.02'))
        root=Alloc();invoke(43,root);client=root.new
        ids=(C.c_uint32*96)();control(client,0x214,ids);gpu_id=ids[0]
        info=(C.c_uint32*8)(gpu_id);control(client,0x205,info)
        gpu=os.open('/dev/nvidia0',os.O_RDWR|os.O_CLOEXEC)
        fd=C.c_int(ctl);request=(3<<30)|(4<<16)|(ord('F')<<8)|201
        if libc.ioctl(gpu,request,C.byref(fd))<0:raise OSError(C.get_errno(),os.strerror(C.get_errno()))
        devparams=(C.c_uint64*7)();C.cast(devparams,C.POINTER(C.c_uint32))[0]=info[2]
        device=Alloc(client,client,0x1000,0x80,C.addressof(devparams),0,0,0,0);invoke(43,device)
        subparams=C.c_uint32(info[3]);sub=Alloc(client,device.new,0x1001,0x2080,C.addressof(subparams),0,0,0,0);invoke(43,sub)
        fb=(C.c_uint32*257)();fb[0]=3;fb[1]=0x16;fb[3]=8;fb[5]=9
        control(sub.new,0x20801303,fb)
        bar=(C.c_uint32*257)();bar[0]=2;bar[1]=5;bar[3]=0x1d;control(sub.new,0x20801303,bar)
        report={'status':'passed','scope':'Owned RM objects and live read-only kernel memory queries; no NVIDIA userspace library loaded','gpu_id':gpu_id,'device_instance':info[2],'subdevice_instance':info[3],
                'memory_bytes':{'total':fb[4]<<10,'reserved':(fb[4]-fb[6])<<10,'free':fb[2]<<10,'used_v2':(fb[6]-fb[2])<<10},'bar1_bytes':{'total':bar[2]<<10,'free':bar[4]<<10,'used':(bar[2]-bar[4])<<10}}
    finally:
        if client:
            # Freeing the client recursively frees its owned child objects.
            invoke(41,Free(client,client,client,0))
        if gpu is not None:os.close(gpu)
        os.close(ctl)
    report['calls']=calls
    with target.open('x') as out:json.dump(report,out,indent=2)
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
