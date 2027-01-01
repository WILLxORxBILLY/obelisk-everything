"""Identical scalar interface for the two flags. No table in either implementation."""
from bank import *
import statistics,subprocess,time
def main(tmp):
    report=json.loads((OUT/'report.json').read_text())
    circuit=json.loads(read('generated/circuit.json'))
    k,V,T,_=bank()
    code=['''#include <stdio.h>
#include <time.h>
#include <stdint.h>
#define FN __attribute__((noinline,noclone)) unsigned
''']
    def begin(name):
        code.append(f'FN {name}(unsigned x) {{unsigned v0=0, v1=1;')
        for i in range(10):code.append(f'unsigned v{i+2}=(x>>{i})&1;')
    begin('old')
    seen=set()
    def visit(i):
        if i<12 or i in seen:return
        seen.add(i)
        op,a,b=circuit['nodes'][i-12]
        visit(a);visit(b)
        oper='&' if op=='change' else '^'
        code.append(f'unsigned v{i}=v{a}{oper}v{b};')
    a,b=circuit['roots'][:2];visit(a);visit(b)
    code.append(f'return v{a}|(v{b}<<1);}}')
    oldcost=sum(circuit['nodes'][i-12][0]=='change' for i in seen)
    begin('fresh')
    code.append('unsigned p=(v3^v10)&v11;')
    names=['v1']+['v'+str(i+2) for i in range(10)]+['p','g','y','z']
    a,b,c,d,m,alpha,e,gamma,v=report['examples'][0]
    def expr(x):return '('+'^'.join(n for i,n in enumerate(names) if x>>i&1)+')'
    code.append(f'unsigned g={expr(2*a)}&{expr(2*b)};')
    code.append(f'unsigned y={expr(c+4096)}&{expr(d*2)};')
    code.append(f'unsigned z={expr(m+alpha*4096+8192)}&{expr(e)};')
    code.append(f'return {expr(v+gamma*4096+16384)}|((p^v11)<<1);}}')
    code.append('static unsigned keys[]={'+','.join(map(str,k))+'};')
    code.append('static unsigned answers[]={'+','.join(str((T[0]>>i&1)+2*(T[1]>>i&1)) for i in range(len(k)))+'};')
    code.append('''static unsigned input[65536];
static volatile unsigned sink;
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
int main(void){
 for(int i=0;i<231;i++)if(old(keys[i])!=answers[i]||fresh(keys[i])!=answers[i])return 1;
 uint32_t seed=7283;
 for(int i=0;i<65536;i++){seed=1664525*seed+1013904223;input[i]=keys[(seed>>8)%231];}
 for(int j=-1;j<21;j++)for(int i=0;i<2;i++){
  int idx=(j+i+2)%2;
  unsigned (*f)(unsigned)=idx?fresh:old;
  unsigned sum=0;
  double t=now();
  for(int a=0;a<64;a++)for(int r=0;r<65536;r++)sum+=f(input[r]);
  double ns=1e9*(now()-t)/(64*65536);
  sink=sum;
  if(j>=0)printf("%d %.8f\\n",idx,ns);
 }
}''')
    (OUT/'flags.c').write_text('\n'.join(code)+'\n')
    t=time.perf_counter()
    subprocess.run(['gcc','-O3','-std=gnu11',OUT/'flags.c','-o',tmp/'flags'],check=True)
    compile_s=time.perf_counter()-t
    ns=[[],[]]
    for line in subprocess.check_output([tmp/'flags'],text=True).splitlines():
        idx,n=line.split()
        ns[int(idx)].append(float(n))
    med=list(map(statistics.median,ns))
    dump('bench.json',dict(old_changes=oldcost,old_other=len(seen)-oldcost,compile_s=compile_s,ns=ns,median_ns=med))
    print('old',oldcost,'changes,',len(seen)-oldcost,'XORs. Median nanoseconds',med)
if __name__=='__main__':main(Path(sys.argv[1]))
