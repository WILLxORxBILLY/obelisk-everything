"""Exact two-sheet obstruction and complete census of this test on charge zero."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base import *
from collections import Counter
A=(1,162,163)
rows=json.load(open('w47.json'))
def verify(a,r):
 sums=Counter();verts=set();faces=set();support=set()
 for w,j,*f in r:
    assert abs(w)==1 and j in (0,1) and len(f)==4
    t,u,v,h=f;x,y=t^u,t^h
    assert len(set(f))==4 and t^u^v^h==0 and edge(x,y) in Pset
    assert all(edge(z,b)in Pset for z in a for b in (x,y))
    assert all(B[t][b] and Q(b) for b in (x,y))
    for k,(p,q)in enumerate(around(f)):
        assert (a,p)in X and B[p][p^q] and Q(p)==0
        s=j^(k&1);verts.add((p,s))
        e=(min(p,q),max(p,q),s^(p>q))
        sums[e]+=w*(1 if p<q else -1)
        support.add((p,p^q))
    faces.add((tuple(f),j))
 assert len(faces)==len(r) and sum(row[0]for row in r)==1
 assert not any(sums.values())
 return len(verts),len(sums),len(faces),len(support)
def P0():
 # Involution in the original eight-bit grade space.
 def m(x):return x^(B[x][197]*197)
 return tuple(sorted(m(x)for x in A)),[[w,j,*map(m,f)]for w,j,*f in rows]
def split(a,t):
 l,w,fs=side(a,t)
 def mask(f,j):
    return 1^sum(2<<(2*e+(j^(k&1)^(s<0)))for k,(e,s)in enumerate(f))
 p=upper(mask(f,j)for f in fs for j in (0,1))
 if 0 in p:return None
 x=1
 for i in sorted(p):x|=((x&p[i]).bit_count()%2)<<i
 assert all((mask(f,j)&x).bit_count()%2==0 for f in fs for j in (0,1))
 return [len(l),len(w),len(fs),len(p),x.bit_count()-1]
def test():
 print('Sheet certificate: triangle, lifted vertices, lifted edges, squares, directed base sides')
 reached=set()
 for a,r in [(A,rows),P0()]:
    print(a,*verify(a,r))
    reached.update(triangles[p[idx[a]]]for p in orbit())
 assert reached=={a for a in triangles if len(g[a])in (47,80)}
 stats=Counter()
 count=0
 for a in triangles:
    for z in components(a):
        # Cover all connected slide graphs up to cyclic relabelling
        # through the triangle edges. Check the actual partition below.
        t=z[0];l,w,fs=side(a,t)
        Z0=set(z)
        tri=[0]+list(a)
        assert all(q in Z0 for q in l)
        assert Z0=={q^x for q in l for x in tri if not x or B[q][x]}
        v=split(a,t)
        assert (v is None)==(a in reached)
        stats[len(g[a]),len(z),len(l),len(w),len(fs),v is None]+=1
        count+=len(z)
 print('neighbors, component, slide vertices, edges, squares, obstruction, multiplicity')
 for k,v in sorted(stats.items()):print(*k,v)
 print('components, based, forced names, forced based',sum(stats.values()),count,len(reached),sum(1 for a,t in X if a in reached))
if __name__=='__main__':test()
