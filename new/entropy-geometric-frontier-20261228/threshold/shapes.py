"""Enumerate the deterministic readings and their affine symmetries."""
from itertools import product,combinations,permutations
from collections import Counter
V=range(8)
E=range(1,8)
def dot(x,y):return (x&y).bit_count()&1
def gl():
    for a,b,c in permutations(E,3):
        if a^b!=c:
            yield tuple((a*(s&1))^(b*(s>>1&1))^(c*(s>>2)) for s in V)
group=[tuple(y^s for s in g) for g in gl() for y in V]
def mask(x):return sum(1<<i for i in x)
def bits(m):return [i for i in V if m>>i&1]
def act(g,F):
    A=[0]*8
    for i,v in enumerate(F):
        A[g[i]]=mask(g[j] for j in bits(v))
    return tuple(A)
def shapes(budget=23):
    opts={i:[] for i in V}
    for i in V:
        for d in E:
            opts[i].append((mask(j for j in V if i!=j and dot(d,i^j)==0),2))
            opts[i].append((1<<(i^d),3))
        opts[i].append((0,4))
    def join(F,cost):
        i=len(F)
        if i==8:
            yield F
            return
        req=mask(j for j,f in enumerate(F) if f>>i&1)
        for m,k in opts[i]:
            if m%(1<<i)==req and cost+k+2*(7-i)<=budget:
                yield from join(F+(m,),cost+k)
    return join((),0)
def orbits(n):
    A=set(shapes(n))
    out=[]
    while A:
        F=min(A)
        orb={act(g,F) for g in group}
        assert orb<=A
        out.append((F,len(orb)))
        A-=orb
    return out
def names(F):
    return ''.join({3:"A",1:"B",0:"C"}[x.bit_count()] for x in F)
from collections import defaultdict
def signs(F):
    edges=[(s,t) for s,t in combinations(V,2) if F[s]>>t&1]
    def affine(a,b,c,d,s):
        return d^dot(s,2*a+4*b)^(dot(s,a+4*c)<<1)^(dot(s,b+2*c)<<2)
    shift={mask(i for i,(s,t) in enumerate(edges) if dot(s^t,affine(a,b,c,d,s))) for a,b,c,d in product(range(2),range(2),range(2),V)}
    for v in range(1<<len(edges)):
        if any(v^w<v for w in shift):continue
        H=[{0:0} for s in V]
        for i,(s,t) in enumerate(edges):
            H[s][s^t]=H[t][s^t]=v>>i&1
        if all(any(all(dot(u,t)==w for u,w in h.items()) for t in V) for h in H):
            yield H
def model(H):
    # symbols for all ordered readings, incl b=0 as 1
    G=defaultdict(list)
    for s in V:
        for b in V:
            G[s,b].append(((s^b,b),1))
            for q,w in H[s].items():
                G[s,b].append(((s,b^q),(-1)**w))
    D={}; n=0
    for a in G:
        if a in D:continue
        comp={a:1};Q=[a];twist=False
        for y in Q:
            for z,f in G[y]:
                t=comp[y]*f
                if z in comp:twist|=t!=comp[z]
                else:comp[z]=t;Q.append(z)
        if twist:
            if any(not b for s,b in comp):return
            for x in comp:D[x]=0
        elif any(not b for s,b in comp):
            for x in comp:D[x]=comp[x]
            assert all(D[x]==1 for x in comp if x[1]==0)
        else:
            n+=1
            for x in comp:D[x]=(n+1)*comp[x]
    for s,h in enumerate(H):
        if any(abs(D[s,b])==1 for b in V if b not in h):return
    return n,D
def rows(D,n):
    out=[]
    for s in V:
        R=[]
        for t in V:
            z=[0]*(n+1)
            for b in V:
                d=D[s,b]
                if d:z[abs(d)-1]+=(-1)**dot(b,t)*(1 if d>0 else -1)
            R.append(tuple(z))
        out.append(R)
    return out

from fractions import Fraction
from math import comb
def solve(rs):
    n=len(rs)
    A=[list(map(Fraction,r[1:]))+[-r[0]] for r in rs]
    for i in range(n):
        j=next((k for k in range(i,n) if A[k][i]),None)
        if j is None:return None
        A[j],A[i]=A[i],A[j]
        A[i]=[x/A[i][i] for x in A[i]]
        for j in range(n):
            if i!=j and A[j][i]:
                A[j]=[x-A[j][i]*y for x,y in zip(A[j],A[i])]
    return (1,)+tuple(v[n] for v in A)
def candidates(F,h):
    n,D=model(h)
    cells=rows(D,n)
    forms=sorted(set(r for row in cells for r in row if any(r)))
    pts=set()
    for rs in combinations(forms,n):
        p=solve(rs)
        if p is None or any(abs(x)>=1 for x in p[1:]):continue
        if any(sum(x*y for x,y in zip(r,p))<0 for r in forms):continue
        if sum(sum(x*y for x,y in zip(r,p))>0 for row in cells for r in row)<=23:
            pts.add(p)
    for p in pts:
        Y=(0,1,3,6,7,4,5,2)
        H={(s,t^Y[s]):sum(x*y for x,y in zip(r,p))
           for s,row in enumerate(cells) for t,r in enumerate(row) if sum(x*y for x,y in zip(r,p))}
        assert set(H.values())=={4} and len(H)==16
        s0,t0=min(H)
        W={(s^s0,t^t0) for s,t in H}
        assert all((s^r,t^u) in W for (s,t),(r,u) in product(W,repeat=2))
        orth=[(a,b) for a,b in product(V,repeat=2) if all(dot(a,s)==dot(b,t) for s,t in W)]
        assert len(orth)==4 and sum(dot(a,b) for a,b in orth)==3
    return n,len(forms),comb(len(forms),n),len(pts)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    assert len(set(group))==1344
    orbs=orbits(23)
    print('Under 24, no singleton. Orbit count',len(orbs),'patterns',sum(m for F,m in orbs))
    print('id pattern orbit masks [dimension, forms, trials, surviving interior candidates]')
    count=0
    for i,(F,n) in enumerate(orbs):
        stats=[candidates(F,h) for h in signs(F)]
        print(i,names(F),n,*F,stats)
        count+=sum(x[-1] for x in stats)
    print('Total candidate representatives',count,'all uniform affine four-flats')
    print('All row patterns at all sizes',len(orbits(32)),'orbits')
