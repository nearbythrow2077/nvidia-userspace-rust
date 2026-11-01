import ctypes as C,json
lib=C.CDLL('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02'); mark=C.CDLL(None).nvrs_trace_mark;mark.argtypes=[C.c_char_p]
mark(b'init');assert lib.nvmlInit_v2()==0
h=C.c_void_p();assert lib.nvmlDeviceGetHandleByIndex_v2(0,C.byref(h))==0
rows=[]
try:
 for name,args in [('nvmlDeviceGetPerformanceState',[]),('nvmlDeviceGetPowerState',[]),('nvmlDeviceGetUtilizationRates',[]),('nvmlDeviceGetClockInfo',[0]),('nvmlDeviceGetClockInfo',[1]),('nvmlDeviceGetClockInfo',[2]),('nvmlDeviceGetClockInfo',[3])]:
  mark((name+str(args)).encode()); out=(C.c_uint32*32)(*([0xa5a5a5a5]*32));fn=getattr(lib,name);fn.argtypes=[C.c_void_p]+[C.c_uint32]*len(args)+[C.c_void_p];fn.restype=C.c_int
  status=fn(h,*args,out); rows.append(dict(name=name,args=args,status=status,output=list(out)[:4]))
finally:
 mark(b'shutdown');lib.nvmlShutdown()
print(json.dumps(rows,indent=2))
