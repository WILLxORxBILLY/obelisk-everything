"""Independent all-key verifier and two-flag CPU benchmark. Runs only after discovery."""
import os,sys,subprocess,re,json,itertools,functools,operator,statistics,time
from pathlib import Path
if not __debug__:raise RuntimeError('assertions required')
out=Path(os.environ.get('OUT','evidence'))
def load(x):return json.loads((out/(x+'.json')).read_text())
def dump(x,o):(out/(x+'.json')).write_text(json.dumps(o,sort_keys=True)+'\n')
def read(path):return subprocess.check_output(['git','show','5a8f616930531aa8a045c90148ec1ff682c5fbce:new/blueprint-derive/'+path],text=True)
raw={name:json.loads(row) for name,row in re.findall(r'^read ([ra]\d+) = (\[.*\])$',read('native/DeriveControl.obl'),re.M)}
def pack(row):return int(''.join(map(str,row))[::-1],2)
def bank(c,n):return map(pack,zip(*(raw[c+str(i)] for i in range(n))))
cases=dict(zip(bank('r',10),bank('a',47)))
K=sorted(cases)
r=load('result');s=load('certificate')
assert r['keys']==K and len(K)==231
assert [a['solutions'][0][0] for a in r['rounds']]==[1,0]
def rank(vs):
    bs={}
    for v in vs:
        while v and (v&-v) in bs:v^=bs[v&-v]
        if v:bs[v&-v]=v
    return len(bs)
V=[(1<<231)-1]+[pack(x>>i&1 for x in K) for i in range(10)]
T=[pack(cases[x]>>i&1 for x in K) for i in range(47)]
A=V+[T[1]]
def mon(A,k):return [functools.reduce(operator.and_,u) for u in itertools.combinations_with_replacement(A,k)]
C=mon(A,3)
assert rank(V)==11 and rank(A)==12 and rank(C)==137 and rank(C+T)==182
assert len(s['dual'])==45 and len(s['rows'])==182 and 0 in s['answers']
for j,mask in s['dual'].items():
    w=int(mask,16)
    assert all((w&v).bit_count()%2==0 for v in C)
    assert all((w&T[i]).bit_count()%2==(i==int(j)) for i in s['answers'])
for ev in r['events']:
    node=r['nodes'][ev['node']]
    w=int(ev['w'],16)
    assert w&~int(node['domain'],16)==0
    assert (w&T[node['answer']]).bit_count()%2
    assert all((w&z).bit_count()%2==0 for z in mon(V if ev['node']==0 else A,ev['k']))
old=json.loads(read('generated/circuit.json'))
src=['#include <stdio.h>','#include <time.h>']
def begin(fname):
    src.append('__attribute__((noinline,noclone)) unsigned '+fname+'(unsigned x){unsigned v0=0,v1=1;')
    for i in range(10):src.append(f'unsigned v{i+2}=(x>>{i})&1;')
begin('old')
seen=set()
def visit(i):
    if i<12 or i in seen:return
    seen.add(i);o,a,b=old['nodes'][i-12]
    visit(a);visit(b)
    op='&' if o=='change' else '^'
    src.append(f'unsigned v{i}=v{a}{op}v{b};')
a,b=old['roots'][:2];visit(a);visit(b)
src.append(f'return v{a}|(v{b}<<1);}}')
assert sum(old['nodes'][i-12][0]=='change' for i in seen)==16
begin('fresh')
names=['v1']+['v'+str(i+2) for i in range(10)]
arrays=[(1<<1024)-1]+[pack(x>>j&1 for x in range(1024)) for j in range(10)]
gates=[]
def linear(m):
    idx=[i for i in range(len(names)) if m>>i&1]
    return '('+('^'.join(names[i] for i in idx) or '0')+')',functools.reduce(operator.xor,[arrays[i] for i in idx],0)
def emit(o):
    f,F=linear(o['free'])
    if 'child' not in o:return f,F
    y,Y=emit(o['child']);x,X=linear(o['active'])
    id='g'+str(len(gates)+1);src.append(f'unsigned {id}={x}&{y};')
    gates.append(X&Y)
    return '('+id+'^'+f+')',(X&Y)^F
for z in r['rounds']:
    i,x=z['solutions'][0]
    f,F=emit(x);src.append(f'unsigned a{i}={f};')
    names.append(f'a{i}');arrays.append(F)
src.append('return a0|(a1<<1);}')
assert len(gates)==4
assert not any((o['active']|o['free'])>>11 for o in [r['rounds'][1]['solutions'][0][1]['child'],r['rounds'][1]['solutions'][0][1]['child']['child']])
table=[]
for x in range(1024):
    vals=[v>>x&1 for v in gates];y=(arrays[-1]>>x&1)+2*(arrays[-2]>>x&1)
    assert vals[0]==(y>>1) and vals[3]==((y&1)^(y>>1))
    if x in cases:assert y==cases[x]&3
    table.append([x,x in cases,cases.get(x,0)&3,y,pack(vals)])
dump('truth',table)
src+=['static unsigned K[]={'+','.join(map(str,K))+'};','static unsigned ref[]={'+','.join(str(cases[x]&3) for x in K)+'};']
src+=['static unsigned input[65536];static volatile unsigned sink;',
'double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}',
'int main(void){for(int i=0;i<231;++i)if(old(K[i])!=ref[i]||fresh(K[i])!=ref[i])return 2;',
'unsigned s=7283;for(int i=0;i<65536;i++){s=s*1664525+1013904223;input[i]=K[(s>>8)%231];}',
'for(int j=-1;j<31;j++)for(int l=0;l<2;l++){int i=(l+j+2)%2;unsigned (*f)(unsigned)=i?fresh:old;',
'double t=now();unsigned v=0;for(int p=0;p<64;p++)for(int k=0;k<65536;k++)v+=f(input[k]);sink=v;',
'printf("%d %.8f\\n",i,1e9*(now()-t)/(64*65536));}}']
(out/'pair.c').write_text('\n'.join(src)+'\n')
print('unused differences',sum(t[2]!=t[3] for t in table))
if len(sys.argv)>1:
    t=time.perf_counter()
    subprocess.run(['gcc','-std=gnu11','-O3',out/'pair.c','-o',sys.argv[1]],check=True)
    elapsed=time.perf_counter()-t
    times=[[],[]]
    for line in subprocess.check_output([sys.argv[1]],text=True).splitlines()[2:]:
        i,s=line.split();times[int(i)].append(float(s))
    assert len(times[0])==len(times[1])==31
    med=list(map(statistics.median,times))
    dump('cpu',dict(compiler=elapsed,raw=times,median=med))
    print(med)
