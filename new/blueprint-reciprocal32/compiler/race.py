"""Benchmark after synthesis. No peer code or output enters our compiler."""
import sys,subprocess as sp,json,time,tempfile
from pathlib import Path
s=Path(__file__).resolve().parents[1]
def run(*cmd):
    start=time.monotonic()
    sp.run(cmd,cwd=s,check=True)
    print(cmd[0],round(time.monotonic()-start,5),'seconds',flush=True)
def emit():
    z=json.loads((s/'generated/Controller.json').read_text())
    # Demand just the same 64 bits as the peer driver, allow gcc to prune unused logic.
    a=['__attribute__((noinline,noclone)) static uint64_t ours(unsigned x,unsigned a,unsigned *q){',
       'unsigned y=x*8+a; unsigned u0=0,u1=1;']
    for i in range(13):a.append(f'unsigned u{i+2}=y>>{i}&1;')
    for i,(op,v,w) in enumerate(z['gates'],15):
        a.append(f'unsigned u{i}=u{v}'+('^' if op=='other' else '&')+f'u{w};')
    a.append('return '+'|'.join(f'((uint64_t)u{u}<<{i})' for i,u in enumerate(z['outputs'][:64]))+';}')
    return '\n'.join(a)
body=r"""
#include "direct.h"
#include "ours.h"
#include <assert.h>
#include <stdio.h>
#include <time.h>
#include <stdlib.h>
uint64_t table[8192];
static __attribute__((noinline,noclone)) uint64_t ram(unsigned x,unsigned a,unsigned *q){return table[8*x+a];}
static double timer(){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
typedef uint64_t (*fun)(unsigned,unsigned,unsigned*);
volatile uint64_t checksum;
int main(void){
  FILE *p=fopen("raw.bin","rb");assert(p && fread(table,8,8192,p)==8192);fclose(p);
  fun f[3]={ram,obelisk_step,ours};
  char *name[3]={"RAM","peer","SSA"};
  unsigned live[231],n=0;
  for(unsigned i=0;i<1024;i++){
    int b=0;
    for(unsigned a=0;a<8;a++)b|=table[i*8+a]!=((uint64_t)i<<48);
    if(b)live[n++]=i;
  }
  assert(n==231);
  for(int k=0;k<3;k++)for(unsigned i=0;i<8192;i++)assert(f[k](i/8,i%8,NULL)==table[i]);
  for(int mode=0;mode<2;mode++){
    uint64_t want=0;
    for(int k=0;k<3;k++){
      double ts[7];
      for(int r=0;r<7;r++){
        unsigned g=12,x=5;uint64_t sum=0;
        int N=131072;double start=timer();
        for(int i=0;i<N;i++){
          g=g*1664525u+1013904223u;
          if(!mode)x=live[(g>>8)%231];
          uint64_t v=f[k](x,g>>29,NULL);
          x=v>>48&1023;sum+=v;
        }
        ts[r]=1e9*(timer()-start)/N;checksum=sum;
        if(k==0)want=sum;
        assert(want==sum);
      }
      for(int i=0;i<7;i++)for(int j=0;j<i;j++)if(ts[i]<ts[j]){double z=ts[j];ts[j]=ts[i];ts[i]=z;}
      printf("%s %s ns/call median %.3f [%.3f,%.3f] checksum %llx\n",mode?"chained":"independent",name[k],ts[3],ts[0],ts[6],(unsigned long long)want);
    }
  }
}
"""
if __name__=='__main__':
    run('gcc','--version')
    print(next(v for v in Path('/proc/cpuinfo').read_text().splitlines() if 'model name' in v))
    with tempfile.TemporaryDirectory() as d:
        t=Path(d);run(sys.executable,'-B','sources/build.py','raw.bin',t/'peer')
        (t/'ours.h').write_text(emit());(t/'race.c').write_text(body)
        print('peer and SSA C source bytes',*(p.stat().st_size for p in [t/'peer/direct.h',t/'ours.h']))
        run('gcc','-O3','-march=native','-I',t/'peer',t/'race.c','-o',t/'race')
        run('size',t/'race');run('nm','--radix=d','-S','-t','d','--size-sort',t/'race')
        run(str(t/'race'))
