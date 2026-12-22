"""Finite checks using the repository's original twisted construction."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from functools import reduce
from operator import xor
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'presence'))
from audit_presence import twisted, span, read, parity, check, rank, weight
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

ids=range(64)
R=[sum(twisted(divmod(i,8),divmod(j,8))<<j for j in ids) for i in ids]
check(R)
V=span(R)
assert len(V)==1024 and rank(R)==10

def recipe(*indices):
    return reduce(xor,(R[i] for i in indices),0)

def signature(v,tests):
    return ''.join(str((v>>j)&1) for j in tests)

def test(x,q):
    return parity(x&V[q])

def table(L):
    T=[sum(test(x,q)<<j for j,q in enumerate(L)) for x in L]
    check(T)
    assert len(set(T))==len(L)
    assert all(w&((1<<64)-1)==v for w,v in zip(T,L))
    assert rank(T)==10
    return T

def score(L,q):
    return len(L)-2*sum(test(x,q) for x in L)

def histogram(L,tests):
    return Counter(signature(x,tests) for x in L)

def main():
    F=recipe(4,39)
    G=recipe(4,15,48)
    assert not {F,G}&set(R)
    U,W=recipe(9),recipe(4,13,27)
    assert not U&W
    assert (test(F,U),test(F,W))==(1,1)
    assert (test(G,U),test(G,W))==(1,0)
    print('65 objects: F and G worlds. Common inputs for 9 and (4 XOR 13 XOR 27)')
    for v in (F,G):
        L=R+[v]
        print(sum(test(x,U)*test(x,W) for x in L))
    print('All possible profiles with that same joint answer',
          sum(test(x,U)*test(x,W) for x in V))

    shortest={0:()}
    for k in range(1,4):
        for indices in combinations(range(1,64),k):
            shortest.setdefault(recipe(*indices),indices)
        print('At most',k,'original probes reach',len(shortest),'profiles')
    assert set(shortest)==set(V)
    assert Counter(map(len,shortest.values()))=={0:1,1:63,2:510,3:450}
    for q,t in shortest.items():
        assert q==recipe(*t)
        assert all(test(x,q)==reduce(xor,((x>>i)&1 for i in t),0) for x in V)

    A,B,C=recipe(1,4,6),recipe(1,4,38),recipe(4,12,16)
    assert not ((A&B)|(A&C)|(B&C))
    assert [weight(v) for v in [A,B,C]]==[16]*3
    Q=(20,5,2)
    cube=[F^a^b^c for a in (0,A) for b in (0,B) for c in (0,C)]
    assert len(set(cube))==8 and not set(cube)&set(R) and cube[1]==G
    assert {weight(v) for v in cube}=={32}
    print('corner, world, (20,5,2), old-probe recipe')
    for i,x in enumerate(cube):
        assert signature(x,Q)==format(6^i,'03b')
        print(format(i,'03b'),('even','odd')[parity(i)],signature(x,Q),shortest[x])
    P=R+[v for i,v in enumerate(cube) if not parity(i)]
    N=R+[v for i,v in enumerate(cube) if parity(i)]
    T,H=table(P),table(N)
    assert T[4]==H[4] and T[39]==H[39]
    assert T[4]^T[39] in T and H[4]^H[39] not in H
    assert reduce(xor,P)==reduce(xor,N)
    assert all((score(P,q)-score(N,q))%4==0 for q in V)
    print('Representatives of F',int(F in P),int(F in N))
    assert all(histogram(P,q)==histogram(N,q) for q in combinations(ids,2))
    print('All 2016 pair histograms of the original probes agree.')
    n=sum(histogram(P,q)!=histogram(N,q) for q in combinations(ids,3))
    assert n==16**3
    print('Different triple histograms',n,'of 41664')
    for L in (P,N):
        h=histogram(L,Q)
        print('000 to 111',*[h[format(i,'03b')] for i in range(8)])
        print('Odd responses',sum(test(x,recipe(*Q)) for x in L))
    assert score(P,recipe(*Q))==4 and score(N,recipe(*Q))==-4
    caps=[recipe(3,4,38),recipe(4,14,51)]
    assert not set(caps)&(set(cube)|set(R))
    assert all(not (x & ~caps[i%2]) for i,x in enumerate(cube))
    for x in caps:
        assert weight(x)==48
    for L in (P+caps,N+caps):
        assert len(L)==70
        E=table(L)
        assert (E[4]^E[39] in E)==(F in L)
        print('70 objects, F present',F in L,'odd responses at 20,5,2',sum(test(x,recipe(*Q)) for x in L))
    print('Both common additions cover every positive support of every cube row.')
    # Exact inverse. Walsh sums are over all 1024 questions, each replaced by
    # its chosen expression in at most three original probes.
    for title,L in [('even',P),('odd',N),('with covers',P+caps),('mixed',R+sorted(set(V)-set(R))[::7])]:
        scores=[(V[q],score(L,q)) for q in shortest]
        Lset=set(L)
        for x in V:
            total=sum((-v if parity(x&mask) else v) for mask,v in scores)
            assert total==1024*int(x in Lset)
        print('Recovered all 1024 indicators exactly for',title,len(L),'objects')

if __name__=='__main__':
    main()
