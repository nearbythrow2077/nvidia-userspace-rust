#define _GNU_SOURCE
#include <stdint.h>
#include <stdarg.h>
#include <stdlib.h>
#include <stdio.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <string.h>
struct control {uint32_t client,object,command,flags; uint64_t params; uint32_t size,status;};
static int reads=0,discover=0,types=0;
int ioctl(int fd,unsigned long request,...) {
 va_list ap; va_start(ap,request); void *arg=va_arg(ap,void*);va_end(ap);
 if((request&255)==42 && ((request>>8)&255)=='F' && ((request>>16)&0x3fff)==32 && arg){
  struct control *c=arg;
  if(c->command==0x20800513 && c->size==1432){
   uint32_t *p=(void*)(uintptr_t)c->params; const char *mode=getenv("THERMAL_FIXTURE"); if(!mode) mode="normal";
   uint32_t op=p[8],idx=p[9]; c->status=0;p[4]=1;p[6]=0;p[7]=1;
   if(op==0x100){discover++;p[9]=!strcmp(mode,"empty")?0:!strcmp(mode,"gpu_second")?2:1; if(!strcmp(mode,"discovery_error"))c->status=86;}
   else if(op==0x101){types++;p[10]=!strcmp(mode,"gpu_second")?(idx==0?2:1):!strcmp(mode,"no_gpu")?2:!strcmp(mode,"unknown_type")?4:1;}
   else if(op==0x1500){reads++;p[10]=!strcmp(mode,"zero")?0:!strcmp(mode,"negative")?0xffffffff:!strcmp(mode,"high")?251:!strcmp(mode,"max")?250:!strcmp(mode,"retry_then_ok")?(reads<3?0:50):50;
    if(!strcmp(mode,"raw15"))c->status=15;
    if(!strcmp(mode,"raw86"))c->status=86;
    if(!strcmp(mode,"unexecuted"))p[7]=0;
    if(!strcmp(mode,"instruction86"))p[6]=86;
    if(!strcmp(mode,"instruction15"))p[6]=15;
   }
   fprintf(stderr,"THERMAL_FIXTURE opcode=%x input_index=%u d=%d t=%d r=%d\n",op,idx,discover,types,reads);return 0;
  }
 }
 return syscall(SYS_ioctl,fd,request,arg);
}
