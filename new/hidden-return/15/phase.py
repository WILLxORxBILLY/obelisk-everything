"""Least-period flow on the zero-slack face. Phase tests for other inputs."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path('../14').resolve()))
from edge import *
from functools import lru_cache
from itertools import combinations
from predict import graph,solve_graph
from fractions import Fraction

def flip(x):
    return x.translate(str.maketrans('+-','-+'))
def average(plan):
    order=lcm(*(len(a) for _,a,c,b in plan))
    m=mixture([[p,*[u*(order//len(u)) for u in w]] for p,*w in plan])
    assert all(v==m[0] for v in m[10:])
    return list(m[:10])

@lru_cache(None)
def library(p):
    out={}
    def add(a,c,b,symmetric=False):
        row=[[F(1),a,c,b]] if not symmetric else [[F(1,2),a,w,b] for w in [c,flip(c)]]
        v=tuple(average(row))
        assert cost(v)==0
        out[v]=row
    # Active walks. Coalesce equal accumulated moment vectors at the same ends.
    nodes=list(product((-1,1),repeat=2))
    for start in nodes:
        cur={(start,(0,)*10):([start[0]],[start[1]])}
        for t in range(p):
            nxt={}
            for ((a,b),s),(u,v) in cur.items():
                for x,y in nodes:
                    if t+1==p and (x,y)!=start:continue
                    if elt(a,b,x,y) not in (0,1):continue
                    new=tuple(k+l for k,l in zip(s,edge(a,1,b,x,1,y)))
                    nxt[(x,y),new]=u+[x],v+[y]
            cur=nxt
        for (node,s),(u,v) in cur.items():
            assert node==start
            add(signs(u[:-1]),'+'*p,signs(v[:-1]))
    if p%2==0:
        for d in range(p//2):
            x=[1]*(p//2)
            for k in range(d):x[k+1]=-x[k]
            a=signs([j for h in x for j in (h,-h)])
            b=signs([-h for h in x for j in range(2)])
            add(a,'+-'*(p//2),b,True)
    return out
def period(x,p):
    pool=library(p)
    slots=[i for i,t in enumerate(x) if t is not None]
    M=[[1]*len(pool)]+[[1+v[i] for v in pool] for i in slots]
    b=[F(1)]+[1+x[i] for i in slots]
    w,y=old.simplex(M,b)
    if y:
        return dict(period=p,dual=y,margin=sum(b[i]*v for i,v in y.items())/sum(abs(v) for i,v in y.items() if i))
    plans=list(pool.values())
    ans=[[q*j,*l] for k,q in w.items() for j,*l in plans[k]]
    m=average(ans)
    assert all(x[i]==m[i] for i in slots)
    return dict(period=p,plan=ans)
def minimum(raw):
    x=unpack(raw)
    assert all(x[i] is not None for i in (0,3,4,6,8)) and cost(x)==0
    neg=[]
    for p in range(1,13):
        z=period(x,p)
        if 'plan' in z:return dict(z,lower=neg)
        neg.append(z)
    return dict(period=None,lower=neg)

def cap(raw,q):
    assert q>0 and q%2==0
    return solve_graph(raw,*graph((-1,)+(0,)*(q-1)+(1,)))
def tests():
    r=[x for x,w in recipes()]
    center=[sum(v)/len(r) for v in zip(*r)]
    x=[(F(31,64)*(a+b)+c/32) for a,b,c in zip(r[4],r[7],center)]
    hard=minimum(x)
    assert hard['period']==12 and max(map(abs,x))<1
    fixed=[F(j,4) for j in [2,2,2,3,1,2,1,2,3,2]]
    assert minimum(fixed)['period']==4
    # A=(x,x), B=(-x,x) in tiles, random C from a constant or alternating source.
    A,B='++++----','-+-++-+-'
    C='++++++++'
    plan=[[F(1,2),A,C,B],[F(1,4),A,'+-+-+-+-',B],[F(1,4),A,'-+-+-+-+',B]]
    add=[[F(1,2)*w,a,c,b] for w,a,c,b in plan]+[[F(1,2),'++','++','-+']]
    y=average(add); k,b,c,d,a,e,f,g,j,i=y
    assert 2+d-a+j-f==0 and all(abs(v)<1 for v in y)
    t=cap(y,2)
    assert t['status']=='yes' and t['order']<=24
    assert all(cost(transform(y,op))>0 for op in product(range(2),repeat=4))
    no=y.copy();no[7]+=F(1,8)
    assert cap(no,2)['status']=='no'
    save('phase',dict(target=x,hard=hard,fixed=fixed,small=minimum(fixed),counts=[len(library(p)) for p in range(1,13)],
        tile=y,flow=t,impossible=no))
    print('Sharp strictly noisy minimum 12, fixed input minimum 4, phase-flow yes and no')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(minimum(json.loads(sys.argv[1])),default=str))
