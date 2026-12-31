"""Fresh frames, hostile transcripts, finite equalities and prices."""
from acquire import *
from math import log2
from collections import Counter
from pathlib import Path
from itertools import product
import json
def randomF(n,R):
    F=axes(n)
    for i in range(4*n):
        v=R.getrandbits(n);v^=dot(v,v)
        F=[a^dot(v,a)*v for a in F]
    return sorted(F)
def simulate(F):
    @cache
    def c(x):return coord(F,x)
    return lambda queries:[(c(x)&c(y)&c(z)).bit_count()%2 for x,y,z in queries]
def orbit(L,k,H=()):
    if len(H)==k:yield H;return
    for j,b in enumerate(L):
        yield from orbit([x for x in L[j+1:] if not dot(b,x)],k,H+(b,))
def trial():
    R=Random(991);points=[]
    for r in range(4,65):
        x=mean(r);y=mean(r,False)
        a2=sum((r-i-1 if (r-i)%2 else r-i-2+(i-1).bit_length()) for i in range(2,r))
        assert log2(frames(r))-1e-9<=float(x)<=float(y)<=r*(r-1)
        points.append(dict(r=r,fast=float(x),peer=float(y),floor=log2(frames(r)),a2=a2,
                           exact=str(x) if r<=16 else None))
    for r in (6,8,16,40,64):print('Expected cost',r,*[round(points[r-4][k],5) for k in ['floor','fast','peer','a2']])
    samples=[]
    for n in (4,5,6,7,8,10,12,16,32):
        function=0;costs=[];g1=0;g2=0
        L=orbit([v for v in range(2**n) if dot(v,v)],n) if n<=8 else [randomF(n,R) for _ in range(36)]
        U=axes(n);g=list(grids(U))
        for F in L:
            function+=1;read=simulate(F)
            tr=[];count=0
            def ask(Q):
                nonlocal count
                count+=len(Q)
                return read(Q)
            assert fast(n,ask,R,tr)==list(F)
            assert count==sum(c[0] for node in tr for c in node['costs'])
            assert count<=comb(n,3)
            costs.append(count)
            def agrees(X,Y):
                return all(embed(F,coord(F,x)&coord(F,y))==x&y for x,y in product(X,Y))
            good=[agrees(*a) for a in g];g1+=good[0];g2+=all(good)
            assert all(good)==(list(F)==U)
        if n<=8:assert function==frames(n)
        print('Clean',n,function,'pass first / both grids',g1,g2)
        samples.append(dict(n=n,count=function,g1=g1,g2=g2,observed=sum(costs)/function))
    for b in range(2,11):
        D=list(range(1<<b))
        assert len(set(zig(i,b) for i in D))==len(set(i^zig(i,b) for i in D))==len(D)
    noisy=[]
    for r in (5,6,8,12,18,24):
        for policy in ['burst','adaptive','drip']:
            F=randomF(r,R);ask=simulate(F);left=T=r*r;reads=0;log=[]
            def evil(kind,Q):
                nonlocal left,reads
                V=ask(Q);reads+=len(V)
                if policy=='adaptive':
                    J=[i for i,(x,y,z) in enumerate(Q) if dot(x&y,z)!=V[i]][:left]
                elif policy=='drip':
                    J=R.sample(range(len(V)),min(left,1+T//15,len(V)))
                else:J=range(min(len(V),left))
                for i in J:V[i]^=1
                left-=len(J)
                return V
            assert acquire(r,T,evil,R,log)==F
            noisy.append(dict(n=r,reads=reads,damage=T-left,policy=policy,clock=log[-1]['clock'],
                              pop=sum(l['move']=='pop' for l in log)))
        print('Hostile',r,'cap',T,'reads',[a['reads'] for a in noisy[-3:]],flush=True)
    # Exhaust the sharp two-grid support test on 4x4 binary odd arrays.
    D=[]
    for X,Y in grids(axes(16)):
        survivors=[]
        for m in range(1,1<<16,2): # reconstruct odd support by changing the low coordinate
            v=(m^1)^int(not dot(m^1,m^1))
            good=all((dot(x,v)&dot(y,v))==dot(x&y,v) for x,y in product(X,Y))
            if good:survivors.append(v)
        D.append(set(survivors))
    assert len(D[0])==len(D[1])==64 and D[0]&D[1]==set(axes(16))
    # Direct guard at the entire budget. A good candidate always passes and a rival fails.
    for n in (4,6,8,13):
        F=randomF(n,R)
        U=axes(n)
        if F==U:F=sorted([15^v if v<16 else v for v in U])
        ask=simulate(F);T=5*n
        for test in [F,U]:
            left=T
            def persuade(kind,Q):
                nonlocal left
                V=ask(Q)
                for j,(x,y,z) in enumerate(Q):
                    want=dot(x&y,z)
                    if V[j]!=want and left:V[j]=want;left-=1
                return V
            assert check_frame(test,T,persuade)==(test==F)
    Path('data/decoder.json').write_text(json.dumps(dict(points=points,samples=samples,noisy=noisy),separators=(',',':'))+'\n')
if __name__=='__main__':trial()
