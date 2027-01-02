"""Generate identical ABI C evaluators, time and check every written byte."""
from chain import emit
import json,os,subprocess,sys,tempfile,statistics,random
from pathlib import Path
def previous(a,b,c):
    s=b-c;q=min(s//3,c//2)
    if 2*q==c and 3*q<s:q-=1
    r=s-3*q
    g=[]
    def op(k,x,y):g.append((k,x,y));return a+b+len(g)
    def mul(x,y):return op('change',x,y)
    def add(x,y):return op('other',x,y)
    out=[add(1+j,1+a+j) for j in range(b)]+list(range(b+1,a+1))
    i=1
    for _ in range(q):
        x,y,z,w,t=i,i+1,i+2,i+3,i+4
        h=add(x,mul(add(y,a+z),add(0,add(x,a+w))))
        out.extend([h,add(t,mul(add(h,w),add(0,add(t,a+z))))])
        i+=5
    if r:
        u=i
        for j in range(i+1,i+1+r):u=add(j,mul(u,add(0,j)))
        out.append(u);i+=1+r
    out+=list(range(a+i,a+b+1))
    assert len(out)==a+c
    return g,out
def network(name,g,o,n,labels=None):
    body=['U x0=~0ULL;'] if labels is None else ['U x0=0,x1=~0ULL;']
    shift=1 if labels is None else 2
    body.extend(f'U x{i+shift}=a[{i}];' for i in range(n))
    body.extend(f'U x{i+n+shift}=x{l}'+('^' if k=='other' else '&')+f'x{r};' for i,(k,l,r) in enumerate(g))
    body.extend(f'b[{j}]=x{x};' for j,x in enumerate(o))
    code=f'__attribute__((noinline,noclone)) void {name}(const U*a,U*b){{'+'\n'.join(body)+'}\n'
    return code,dict(products=sum(k=='change' for k,l,r in g),xor=sum(k=='other' for k,l,r in g),input=n,output=len(o))
def run():
    codes={};costs={};lab=''
    for name in ('guard','joint'):
        v=json.load(open(name+'/guard.json'))
        codes[name],costs[name]=network(name,v['gates'],v['outputs'],10,v['labels'])
        lab+='const unsigned char '+name+'ref[1024]={'+','.join(map(str,v['labels']))+'};\n'
    for name,f in [('block',previous),('cascade',emit)]:
        codes[name],costs[name]=network(name,*f(29,29,10),58)
    raw=[];fns=list(codes);builds=[];flags=['gcc','-std=gnu11','-O3','-march=native','-falign-functions=64']
    with tempfile.TemporaryDirectory() as d:
        d=Path(d);exe=d/'timer'
        for k in range(4):
            order=fns[k:]+fns[:k]
            (d/'body.h').write_text(lab+''.join(codes[f] for f in order))
            subprocess.run(flags+['-I',d,'timer.c','-o',exe],check=True)
            if not k:Path(sys.argv[1],'body.h').write_bytes((d/'body.h').read_bytes())
            sizes={z[3]:int(z[1],16) for line in subprocess.check_output(['nm','-S',exe],text=True).splitlines() if len(z:=line.split())==4 and z[3] in fns}
            builds.append(dict(order=order,sizes=sizes))
            for cpu in sorted(os.sched_getaffinity(0)):
                s=subprocess.check_output(['taskset','-c',str(cpu),exe],text=True)
                trials=[list(map(float,line.split())) for line in s.splitlines()]
                assert len(trials)==12 and all(len(r)==4 for r in trials)
                raw.append(dict(cpu=cpu,k=k,trials=trials,med=[statistics.median(w) for w in zip(*trials)]))
    report={}
    for i in [0,2]:
        a,b=[fns[i+j] for j in [0,1]]
        A,B=[[c['med'][i+j] for c in raw] for j in [0,1]]
        delta=[x-y for x,y in zip(A,B)]
        report[b]={a:statistics.median(A),b:statistics.median(B),'paired':statistics.median(delta),'wins':sum(x>0 for x in delta),'cells':len(raw)}
    print(costs,report)
    Path(sys.argv[1],'samples.json').write_text(json.dumps(dict(order=fns,costs=costs,builds=builds,flags=flags,raw=raw,report=report),indent=1)+'\n')
if __name__=='__main__':run()
