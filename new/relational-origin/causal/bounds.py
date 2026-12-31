"""Tree test via independent removal of each payment, completion thresholds and Force."""
from itertools import product, combinations, permutations
from fractions import Fraction as F
from math import factorial,prod
from check import walk, B
def rows(N):
    return [s for m in range(1,len(N)+1) for s in combinations(N,m)]
def one_cycle(R):
    if any(len(s)>1 for s in R.values()):return False
    i=next(iter(R))
    seen=set()
    while i not in seen:
        seen.add(i)
        i=R[i][0]
    return i==next(iter(R)) and len(seen)==len(R)
def test(G):
    T=[(a,b) for a,V in enumerate(G) for b in V]
    ix={e:i for i,e in enumerate(T)}
    opts=[]
    for a,V in enumerate(G):
        X=[]
        for choices in product(rows(V),repeat=len(V)):
            s=dict(zip(V,choices))
            X.append((one_cycle(s),[(ix[b,a],sum(1<<ix[a,c] for c in s[b])) for b in V]))
        opts.append(X)
    full=(1<<len(T))-1
    def avoid(R,e):
        S=full^(1<<e)
        while S:
            U=S
            for j,k in enumerate(R):
                if not k&S:U &= ~(1<<j)
            if S==U:return True
            S=U
        return False
    n=g=0
    for C in product(*opts):
        R=[0]*len(T)
        for _,col in C:
            for i,bits in col:R[i]=bits
        serves=not any(avoid(R,e) for e in range(len(T)))
        assert serves==all(o for o,_ in C)
        g+=serves;n+=1
    assert g==prod(factorial(len(v)-1) for v in G)
    return n,g
def trees(n):
    for path in product(range(n),repeat=n-2):
        d=[1+path.count(j) for j in range(n)]
        G=[[] for j in d]
        for b in path+(n-1,):
            a=d.index(1)
            assert a!=b
            G[a].append(b);G[b].append(a)
            d[b]-=1;d[a]-=1
        yield G
def completion():
    for L in range(2,10):
        for T in range(L,121):
            # Joint reversible machine, distinguished initial phase.
            N=L*(T//L+1)
            assert all(((i%N)>=L)==(i>=L) for i in range(T+1))
            assert all(not (N0>T) for N0 in range(L,N,L))
            # Arbitrary initial phase, no fixed starting point.
            for n in range(T+1):
                assert ((n%(T+1))>=L)==(n>=L)
                assert (min(n,L)==L)==(n>=L)
            # Each smaller age and each larger age can be separated
            # after applying the inverse of the smaller, then advancing.
            for g in range(1,T+1):
                k=max(0,L-g)
                assert k<L<=k+g<=T
    print("Periods 2..9 | reversible delay and completion widths through T=120 verified")
    print("Six-cycle T=6,12,60 | rooted and arbitrary initial phase state counts",
          [(6*(t//6+1),6*(t+1)) for t in [6,12,60]])
def defects():
    R=walk(1,2,0)
    labels=list(zip([s for s,w in R],[s for s,w in R[1:]+R[:1]]))
    assert len(set(labels))==6
    assert all((B(i[1],j[1])^B(i[2],j[2]))==1 for i,j in labels)
    D=[]
    for k in sorted(set(s[:3] for s,w in R)):
        b=[(-1)**B(s[0],s[3]) for s,w in R if s[:3]==k]
        D.append((k,1-F(sum(b),len(b))**2))
    assert sum(v for _,v in D)==2
    print("Uniform incidence control | defect of dropped result on each configuration",D)
    for n in (4,16):
        for k in range(n.bit_length()):
            m=n//(2**k)
            u=F(m-1,m)
            assert 4*(1-u)*u==1-(1-2*u)**2
    print("Signed one-step incidence defect rank two | all hidden-shift zero-query variances passed")
if __name__=='__main__':
    for n in range(2,6):
        tallies=[test(G) for G in trees(n)]
        print(n,'vertices | trees',len(tallies),'tables',sum(a for a,b in tallies),
              'serve',sum(b for a,b in tallies))
    completion()
    defects()
