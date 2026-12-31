"""Ordered joint operations on actual inputs. Two sinks and one destination, no operand copies."""
from lower import *
from parallel import execute,columns,codes
import math
from itertools import product
root=HERE.parent/'tree/native'
class Net:
    def __init__(self,name):
        self.name=name
        self.n=-2;self.g=[];self.o=[];names={}
        for l in (root/(name+'.obl')).read_text().splitlines()[1:]:
            _,k,_,v=l.split()
            if v.startswith('['):
                self.n+=1
            elif v in names:
                self.o.append(names[v]);continue
            else:
                p,x,y=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',v).groups()
                a,b=names[x],names[y]
                assert a and b!=a
                if b<a:a,b=b,a
                assert (a>=2 or p=='other') and not self.o
                self.g.append((p=='change',a,b))
            names[k]=len(names)
    def run(self,x):
        z=[0,1]+[x>>i&1 for i in range(self.n)]
        for p,i,j in self.g:z.append(z[i]&z[j] if p else z[i]^z[j])
        return sum(z[t]<<j for j,t in enumerate(self.o))
    def lower(self,pins,start,dest,en=None):
        assert len(pins)==self.n
        z=[None,None]+pins
        w=[]
        for i,(p,x,y) in enumerate(self.g):
            t=start+i;z.append(t)
            if p:w.append((t,z[x],z[y]))
            else:w.extend([(t,z[y]),(t,) if x==1 else (t,z[x])])
        mid=[]
        for i,(j,x) in enumerate(zip(dest,self.o,strict=True)):
            if j is None or x==0:continue
            cs=[] if x==1 else [z[x]]
            if en is not None and i:cs.append(en)
            mid.append((j,*cs))
        return w+mid+inv(w)
load,join,split,opn=[Net(n) for n in ['Load','Join','Split','Open']]
N=209+max(len(join.g),len(split.g))
# m,L,R,D,ok,work. Unread split valid only on the promised image of Join.
steps=join.lower(list(range(139)),209,[208]+list(range(139,208)),208)
steps+=split.lower([0]+list(range(139,208)),209,[None]+list(range(1,139)),208)
def loadx(m,s,a):
    q=load.run(m+2*s+128*a)
    assert q&1
    return q>>1
def cases():
    allrows=[];rows={n:[] for n in [load,join,split,opn]}
    def check(m,p,q):
        x=m+(p<<1)+(q<<70)
        r=join.run(x)
        rows[join].append(x)
        if r&1:
            z=m+(r-1)
            rows[split].append(z);rows[opn].append(z)
            assert split.run(z)==(x|1)
            y=m+((r>>1)<<139)+(1<<208)
        else:y=x
        allrows.append((x,y))
        return r
    summary=[]
    for seq in ([1,4],[4,1]):
        a,b=seq
        for m in (0,1):
            old=10 if m else 0
            mid=10^a if m else 0
            l=loadx(m,old,a);r=loadx(m,mid,b)
            j=check(m,l,r)
            assert j&1
            summary.append(dict(mode=m,actors=seq,left=str(l),right=str(r),packet=str(j>>1)))
            if m:assert not check(m,l,loadx(1,10,b))&1
    for d in json.loads((root/'fixtures.json').read_text()):
        m=d['mode'];q=[]
        for x,a in d['leaves']:
            rows[load].append(m+2*x+128*a)
            q.append(loadx(m,x,a))
        for i,j in d['joins']:
            v=check(m,q[i],q[j])
            assert v&1
            q.append(v>>1)
        check(m,q[-1],q[0])
    return allrows,rows,summary
def stats(w,n):
    return dict(slots=n,narrow=count(w),fast=count(w,FAST),sha=digest(w),adjacentTurns=count(w)['turns']+84*sum(map(move,w)))
def verify(w,n,b,stop,rows):
    X,Y=zip(*rows)
    a=execute(w,columns(X,b),n,len(X))
    assert not any(a[stop:]) and codes(a[:stop],len(X))==list(Y)
if __name__=='__main__':
    batch,rows,pairs=cases()
    report={'junction':pairs}
    for net,inputs in rows.items():
        end=net.n+len(net.o);n=end+len(net.g)
        w=net.lower(list(range(net.n)),end,list(range(net.n,end)))
        verify(w,n,net.n,end,[(x,x+(net.run(x)<<net.n)) for x in inputs])
        report[net.name]=stats(w,n)
    verify(steps,N,139,209,batch)
    verify(inv(steps),N,209,139,[(y,x) for x,y in batch])
    report['exchange']=stats(steps,N)
    report['trials']=len(batch)
    print(len(batch),'tree joins and literal reverse',report['exchange'],flush=True)
    (HERE/'tree.json').write_text(json.dumps(report,indent=2)+'\n')
