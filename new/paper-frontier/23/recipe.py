"""Pick actual edges, then replay the complete recovery on the eight-index table."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bridge import *
from ys import choose
import schedule as sc
os.chdir(place)
def points(Z):return [x^y for x,y in C(Z,2)]
def product():
 P,Q=map(points,[BB,HH]);base=P[0]^Q[0]
 def factor(Z,t):
    p=points(Z)
    Y=[(x^t,y^t)for x,y in C(p,2)if x^y in p]
    u,v,_=choose(Z)
    return [I[edge(*Y[j])]for j in u],[I[edge(*Y[j])]for j in v]
 u,v=factor(BB,Q[0]);t,w=factor(HH,P[0])
 pure=u+sum((factor(HH,h)[0] for h in P),[])
 assert len(set(pure))==99
 loops=[]
 for i in v+w:
    x,y=E[i]
    p=base if i not in (v[-1],w[-1])else ((P[1]^Q[0]) if i==v[-1]else (Q[1]^P[0]))
    a,b=I[edge(p,x)],I[edge(p,y)]
    assert a in pure+v[:6]+w[:6]and b in pure+v[:6]+w[:6]
    loops.append([p,x,y,p])
 return base,pure,v+w,loops

def plan():
 base,pure,seeds,loops=product()
 forest=ax.exterior(set())[-1]
 other=[p[0][0]for i,q,x,p in clusters() if len(p)==1 and len(p[0])==18]
 assert len(other)==50
 roots=pure+forest
 used=set(pure+seeds);steps=[];counts=[]
 faces=[set(i for i,s in f)for f in F]
 def add(goal):
    depth=[]
    while used!=goal:
        group={}
        for j,m in enumerate(faces):
            if m<=goal and len(m-used)==1:group.setdefault(next(iter(m-used)),j)
        assert group
        steps.extend(sorted(group.items()));used.update(group)
        depth.append(len(group))
    counts.append(depth)
 add(ax.grid)
 used.update(other);add(ax.base)
 used.update(forest);add(ax.active)
 assert len(steps)==2315 and len(set(j for i,j in steps))==2315
 return base,roots,seeds,loops,other,steps,counts

def decode(d,steps,inv,mul,neg):
 for k,j in steps:
    f=F[j];h=next(i for i,(e,s)in enumerate(f)if e==k)
    x,y,z=[d[i]if s>0 else inv(d[i])for i,s in f[h+1:]+f[:h]]
    v=neg(mul(mul(x,y),z))
    d[k]=v if f[h][1]<0 else inv(v)
def replay():
 b,T0,S,L,M,steps,counts=plan()
 neg=lambda x:tuple(-v for v in x)
 p={b:sc.one}
 for i in T0:
    k=next(j for j in T0 if len(p.keys()&set(E[j]))==1)
    u,v=E[k]
    if v in p:u,v=v,u
    p[v]=sc.mul(p[u],sc.read((u,v)))
 def actual(i):
    u,v=E[i]
    return sc.mul(sc.mul(p[u],sc.read((u,v))),sc.inv(p[v]))
 d={i:sc.one for i in T0}
 for i,l in zip(S,L):
    t,x,y,_=l
    a,k=I[edge(t,x)],I[edge(t,y)]
    r=sc.one
    for u,v in around(l[:-1]):r=sc.mul(r,sc.read((u,v)))
    r=sc.mul(sc.mul(p[t],r),sc.inv(p[t]))
    d[i]=sc.mul(sc.mul(sc.inv(d[a])if t<x else d[a],r),d[k]if t<y else sc.inv(d[k]))
    assert d[i]==actual(i)
 d.update({i:actual(i)for i in M})
 decode(d,steps,sc.inv,sc.mul,neg)
 assert all(d[i]==actual(i)for i in ax.active)
 def faults():
    bad=0
    for f in F:
        v=sc.one
        for i,s in f:v=sc.mul(v,d[i]if s>0 else sc.inv(d[i]))
        bad+=v!=sc.minus
    return bad
 assert faults()==0
 print('tree, pure returns, bridge reads, pivot faces, remaining',len(T0),len(S),len(M),len(steps),len(F)-len(steps))
 print('pure, bridges, exterior waves',counts)
 print('locations',L)
 print('sign flip after recovery, failed faces',end='')
 for i in [S[0],M[0],steps[-1][0]]:
    d[i]=neg(d[i]);n=faults();assert n;print(' '+str(n),end='');d[i]=neg(d[i])
 print()
if __name__=='__main__':replay()
