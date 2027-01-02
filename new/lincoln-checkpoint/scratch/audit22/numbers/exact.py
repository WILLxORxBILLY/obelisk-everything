# exact chance (sum over all runs, by counts) that one given ready thing is made within L acts, even odds. Any frame given by independent items and who is other to whom.
# checked against (1) Late.shrinking with the least A that is true on all records that come up, (2) the plain bound 26 M^2 / s, (3) thing by thing, by drawing
import sys, random
from math import isqrt
def frame(n,edges):
    E=[0]*n
    for i,j in edges: E[i]|=1<<j; E[j]|=1<<i
    def B(a,b):
        r=0
        for i in range(n):
            if a>>i&1: r^=bin(E[i]&b).count('1')&1
        return r
    ks=[1<<i for i in range(n)]
    ch=True
    while ch:
        ch=False
        for a in ks[:]:
            for b in ks[:]:
                if B(a,b) and a^b not in ks: ks.append(a^b); ch=True
    return ks,B
def exact(ks,B,start,rec,mark,L):
    # start: how many start items of each kind; rec: how many things now; mark: the kind of the given ready thing
    ix={k:i for i,k in enumerate(ks)}
    prs=[(i,j,ix[a^b]) for i,a in enumerate(ks) for j,b in enumerate(ks) if B(a,b)]
    st=[start.get(k,0) for k in ks]; cur=tuple(rec.get(k,0) for k in ks); mk=ix[mark]
    W={cur:1.0}; res=[]; A=0.0; N0=sum(cur)
    for n in range(L+1):
        Z={}
        for c,w in W.items():
            r=[s-x for s,x in zip(st,c)]
            for i,j,m in prs: r[m]+=c[i]*c[j]
            k=sum(r); N=sum(c); s=isqrt(N); A=max(A,s*(s+1)*(2*s+1)/k)
            if n==L: continue
            r[mk]-=1
            for m,x in enumerate(r):
                if x>0:
                    d=c[:m]+(c[m]+1,)+c[m+1:]; Z[d]=Z.get(d,0.0)+w*x/k
        if n<L: W=Z; res.append(1-sum(W.values()))
    s=isqrt(N0); t=N0-s*s
    return res,A*((2*s+1)*(s+1)-t)/(s*(s+1)*(2*s+1)),A,s,len(W)
def drawn(ks,B,start,mark,L,R,rng):
    hit=0
    for _ in range(R):
        th=[k for k in ks for _ in range(start.get(k,0))]; done=set(); g=None
        for i,a in enumerate(th):
            for j,b in enumerate(th):
                if g is None and B(a,b) and a^b==mark: g=(i,j)
        for _ in range(L):
            while True:
                i,j=rng.randrange(len(th)),rng.randrange(len(th))
                if B(th[i],th[j]) and (i,j) not in done: break
            done.add((i,j)); th.append(th[i]^th[j])
            if (i,j)==g: hit+=1; break
    return hit/R
if __name__=='__main__':
    P=frame(2,[(0,1)]); Q3=frame(3,[(0,1),(1,2),(0,2)]); P4=frame(4,[(0,1),(1,2),(2,3)]); T2=frame(4,[(0,1),(2,3)])
    rng=random.Random(4)
    for name,(ks,B),start,rec,mark,L in [
        ('one pair, 1 x 1 y',P,{1:1,2:1},{1:1,2:1},3,60),('one pair, 10 x 10 y',P,{1:10,2:10},{1:10,2:10},3,60),
        ('one pair, late and uneven: 100 x 10 y 10 z from 1 1',P,{1:1,2:1},{1:100,2:10,3:10},3,60),('one pair, late and uneven: 400 x 20 y 20 z',P,{1:1,2:1},{1:400,2:20,3:20},3,60),
        ('three, all other',Q3,{1:1,2:1,4:1},{1:1,2:1,4:1},3,14),('path of four (10 kinds)',P4,{1:1,2:1,4:1,8:1},{1:1,2:1,4:1,8:1},3,9),('two pairs silent to each other',T2,{1:2,2:2,4:2,8:2},{1:2,2:2,4:2,8:2},3,14)]:
        r,b,A,s,n=exact(ks,B,start,rec,mark,L); M=len(ks)+1
        dr=drawn(ks,B,start,mark,min(L,9),20000,rng) if start==rec else None
        print(f'{name}: kinds {len(ks)}, records {n}; made within {L} acts: exact {r[-1]:.5f}; shrinking with the least true A={A:.2f}: {b:.5f}; holds {r[-1]<=b+1e-12};', '' if dr is None else f'after {min(L,9)} acts exact {r[min(L,9)-1]:.4f}, drawn {dr:.4f}')
