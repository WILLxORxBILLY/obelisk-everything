"""Enumerate ALL directed reversible tables on a diamond. No gauge fixing."""
from itertools import permutations, product
from collections import Counter
from fractions import Fraction

for m in (2,3):
    P=list(permutations(range(m)))
    # edge order s-a,s-b,a-t,b-t and their respective reversals
    legal=set()
    tested=0
    for w in product(P,repeat=8):
        tested+=1
        a,b,c,d,e,f,g,h=w
        t=c[a[0]]
        if t!=d[b[0]]:continue
        S,T={0},set()
        for _ in range(1,m):
            A={a[x] for x in S}|{g[x] for x in T}
            B={b[x] for x in S}|{h[x] for x in T}
            S,T={e[x] for x in A}|{f[x] for x in B},{c[x] for x in A}|{d[x] for x in B}
            if t in T and _>1:break
        else:
            # Only arrivals to t from a,b matter in last pair
            if all(c[a[x]]!=t and d[b[x]]!=t for x in S) and all(
                c[g[x]]!=t and d[h[x]]!=t for x in T):legal.add(w)
    def edge(u,v,j):
        return tuple(v[(u.index(x)+j)%m] for x in range(m))
    normal=set()
    for s,a,b,t in product(P,repeat=4):
        if s[0]:continue
        pairs=[(s,a),(s,b),(a,t),(b,t)]
        normal.add(tuple(edge(u,v,0)for u,v in pairs)+tuple(edge(v,u,1)for u,v in pairs))
    assert normal==legal and len(normal)*m==len(P)**4
    print('square states',m,'tested',tested,'exact',len(legal),'all and only gauge counters')
for N,F in [(3,[0,1]),(7,[0,1,3]),(13,[0,1,3,9])]:
    b=len(F)
    diff=Counter((x-y)%N for x in F for y in F if x!=y)
    lam=diff[1]
    assert all(diff[j]==lam for j in range(1,N))
    eps=Fraction(b-lam,b*b)
    assert eps==Fraction(N-b,b*(N-1))
    print('phase',N,F,'lambda',lam,'sharp acceptance',eps)
for S in range(101):
    h=S//2;m=h+1
    assert next(t for t in range(1,104)if all(2*i%t for i in range(1,h+1)))==m+(m%2==0)
    for D in range(1,55):
        assert (D//2)%m==((D+2*m)//2)%m
        assert all((D//2)%m!=((D+2*i)//2)%m for i in range(1,m))
    for lengths in product(range(1,7),repeat=3):
        if sum(lengths)>3+S:continue
        accept=all(x%2 for x in lengths) and sum(x//2 for x in lengths)%m==0
        assert accept==(sum(lengths)==3)
    M=(S+2)//2
    assert len({(i%2,i//2%M)for i in range(S+1)})==S+1
    for t in range(1,M):assert len({(i%2,i//2%t)for i in range(S+1)})<S+1
print('PASS 101 slack and guard budgets, 54 distances, lengths 1..6 in three windows')
