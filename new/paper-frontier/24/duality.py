"""Verify the twist test from actor masks and actual square orientations."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base24 import *
def triangle(a):return parity(1<<U.index(x)for x in a)
def delta(x):return int(ax.kind[x]==(1,2))
def rhs(f):
 return sum(s*delta(actor(i))for i,s in f)//2%2
def duality():
 assert len(ax.active)==2513
 assert rank([sum(1<<i for i,s in f)for f in F])==2513-134-62
 vertices=[sum(1<<i for i in ax.active if t in E[i])for t in range(1,256)if not Q(t)]
 cols=[sum(1<<i for i in ax.active if actor(i)==x)for x in U]
 assert all(len(set(actor(i)for i,s in f))==2 and actor(f[0][0])==actor(f[2][0]) and actor(f[1][0])==actor(f[3][0])for f in F)
 assert rank(vertices)==134 and rank(vertices+cols)==196
 assert rank(vertices+[sum(1<<i for i in ax.active if delta(actor(i)))])==135
 assert all(sum(delta(x)for x in a)%2==0 for a in triangles)
 triples=[]
 for a in triangles:
    for h in g[a]:
        for c in g[a]&g[h]:
            if a<h<c:
                t=min(paths[a].keys()&paths[h].keys()&paths[c].keys())
                assert all(i in ax.active for v in (a,h,c)for i,s in paths[v][t])
                triples.append((a,h,c,t))
 assert len(triples)==1300
 assert rank(triangle(a)^triangle(h)^triangle(c) for a,h,c,t in triples)==rank(map(triangle,triangles))==61
 print('actor rank 62, triple and triangle ranks 61, triple count',len(triples))
 # Track dependence by row index. Edge 0 corresponds to bit one.
 piv={};best=None
 for j,f in enumerate(F):
    r=sum(2<<i for i,s in f)^rhs(f);v=1<<j
    while r>1 and (k:=r.bit_length()-1)in piv:
        a,b=piv[k];r^=a;v^=b
    if r>1:piv[r.bit_length()-1]=r,v
    elif r and (best is None or v.bit_count()<best.bit_count()):best=v
 select=list(bits(best))
 assert parity(sum(1<<i for i,s in F[j])for j in select)==0
 assert parity(rhs(F[j])for j in select)==1
 print('odd twist certificate',len(select),len(set(i for j in select for i,s in F[j])),sum(rhs(F[j])for j in select))
 return select
if __name__=='__main__':
 print(duality())
