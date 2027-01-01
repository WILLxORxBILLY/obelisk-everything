"""Compare scalar compiled circuits, all 47 bits packed in one word. No table in the candidate."""
from discover import *
from statistics import median
import tempfile
with tempfile.TemporaryDirectory() as d:
    tmp=Path(d)
    begin=time.perf_counter()
    subprocess.run(['python3','-B','comparison/prior.py',str(tmp/'prior.json')],check=True,stdout=subprocess.DEVNULL)
    prior_runtime=time.perf_counter()-begin
    old=json.loads(read('generated/circuit.json'))
    prev=json.loads((tmp/'prior.json').read_text())
    new=json.loads((OUT/'circuit.json').read_text())
    src=['#include <stdint.h>','#include <stdio.h>','#include <time.h>','#include <stdlib.h>']
    c=Core();_,target,_=finite_source(c);c.p.stdin.close();assert c.p.wait()==0
    def emit(name,net,select=None):
        assert verify(net,target)
        src.append(f'__attribute__((noinline,noclone)) uint64_t {name}(unsigned x){{')
        src.append('unsigned v0=0, v1=1;')
        for i in range(10):src.append(f'unsigned v{i+2}=(x>>{i})&1;')
        for i,(op,a,b) in enumerate(net['nodes']):
            op='^' if op=='other' else '&'
            src.append(f'unsigned v{i+12}=v{a}{op}v{b};')
        if select==None:
            src.append('return '+'|'.join(f'((uint64_t)v{y}<<{i})' for i,y in enumerate(net['roots']))+';}')
        else:src.append(f'return v{net["roots"][select]};}}')
    for name,net in [('base',old),('prior',prev),('candidate',new)]:emit(name,net)
    emit('negative',old,1)
    first=json.loads((OUT/'first.json').read_text())
    a,b=first['live']['products'][0]['factors']
    assert (a,b)==(258,512)
    src.append('__attribute__((noinline,noclone)) uint64_t shortbit(unsigned x){return (x>>9)&(1^(x>>1)^(x>>8));}')
    src.append('static uint64_t lookup[1024];')
    src.append('__attribute__((noinline,noclone)) uint64_t table(unsigned x){return lookup[x];}')
    src.append('static const unsigned keys[231]={'+','.join(map(str,sorted(target)))+'};')
    src.append(r"""
typedef uint64_t (*fn)(unsigned);
static fn fs[6]={base,prior,candidate,table,negative,shortbit};
static volatile uint64_t barrier;
static double now(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+1e-9*t.tv_nsec;}
static unsigned input[65536];
int main(int argc,char **argv){
 FILE *file=fopen(argv[1],"rb");
 if(!file || fread(lookup,sizeof(uint64_t),1024,file)!=1024) return 4;
 fclose(file);
 for(unsigned i=0;i<1024;++i){
  if(base(i)!=lookup[i]||prior(i)!=lookup[i]||candidate(i)!=lookup[i]) return 2;
  if(lookup[i] && negative(i)!=shortbit(i)) return 3;
 }
 unsigned s=7283;
 for(int i=0;i<65536;++i){s=s*1664525u+1013904223u; input[i]=keys[(s>>8)%231];}
 for(int j=-1;j<15;++j){
  for(int l=0;l<6;++l){
   int k=(l+j+6)%6;fn f=fs[k];int loops=k<3?3:48;
   double t=now();uint64_t sum=0;
   for(int a=0;a<loops;++a) for(int i=0;i<65536;++i)sum+=f(input[i]);
   double ns=(now()-t)*1e9/(65536*loops);barrier=sum;
   if(j>=0)printf("%d %d %.6f\n",j,k,ns);
  }
 }
}
""")
    (tmp/'run.c').write_text('\n'.join(src))
    begin=time.perf_counter()
    subprocess.run(['gcc','-std=gnu11','-O3','-o',str(tmp/'run'),str(tmp/'run.c')],check=True)
    compile_time=time.perf_counter()-begin
    rows=subprocess.check_output([tmp/'run',OUT/'decoder.bin'],text=True).splitlines()
    timings=[[float(line.split()[2]) for line in rows if int(line.split()[1])==j] for j in range(6)]
    names=['base','prior','candidate','table','negative','shortbit']
    med=dict(zip(names,map(median,timings)))
    dump('benchmark.json',dict(names=names,ns=timings,median_ns=med,priorReplay=prior_runtime,compileSuite=compile_time,
        gcc=subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]))
    print(med,'suite compilation',compile_time)
