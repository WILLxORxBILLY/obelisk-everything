"""Base the four faces of each tetrahedron before comparing directions."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from space import *
def ss(x,y):return int(bool(x and y and x!=y))
def tags(f):
 for l in open(f):
    if l.startswith('survivor'):yield dict(zip(U,map(int,l.split()[-1]),strict=True))
def make0(c):
 z={a:parity(c[x]for x in a)for a in triangles}
 anti=lambda a,b:1^ss(z[a],z[b])
 ht={a for a in triangles if any(anti(a,b)for b in g[a])}
 kid={a for a in triangles if any(not anti(a,b)and not anti(a,c)and anti(b,c)for b in g[a]for c in g[a]&g[b])}
 return z,ht,kid
def tetra0():
 for t in sorted({t for a,t in X}):
    W=[a for a in U if B[t][a]]
    for a,b,c in C(W,3):
        if not (a^b in U and a^c in U and b^c in U):continue
        l=[tuple(sorted((x,y,x^y))) for x,y in C([a,b,c],2)]
        h=tuple(sorted((a^b,a^c,b^c)))
        if all((u,t)in X for u in l)and(h,t^a)in X:yield t,l,h
def ray(c):
 z,ht,kid=make0(c)
 # co-status dynamics
 tt=full
 H=set((a,component[a,t])for a,t in X if a in ht)
 Z0=set((a,component[a,t])for a,t in X if a in kid)
 def label(a,t):return a,component[a,t]
 same=set()
 for _ in range(9):
    for t,l,h in tt:
        i,j,k=l
        R=[label(a,t)for a in l]+[label(h,t^(set(i)&set(j)).pop())]
        m=[a for a in R if a not in Z0]
        if len(m)==1:Z0.update(m)
        if len(m)==2 and any(a in H for a in m):H.update(m)
        if R[3]in Z0 and len(m)==2:same.add((t,*sorted(a for a,k in m)))
 print(len(H),len(Z0),len(same))
 assert not H&Z0
 for t in [6]:
    groups={a:{a}for a in triangles if(a,t)in X and label(a,t)in H}
    for u,a,b in same:
        if t==u and a in groups:
            G=groups[a]|groups[b]
            for x in G:groups[x]=G
    V0=sorted(a for a in groups if a==min(groups[a]))
    G=[sum(1<<j for j,b in enumerate(V0)if any(x in g[y]and not ss(z[x],z[y])for x in groups[a]for y in groups[b]))for a in V0]
    if any(G[j]>>j&1 for j in range(len(G))):print('loop');return True
    try:n=check3(G);print('excluded',t,len(G),n);return True
    except ValueError:pass
 print('pass')
if __name__=='__main__':
 full=list(tetra0())
 assert len(list(tags('s17.log')))==8
 for c in tags('s17.log'):assert ray(c)
