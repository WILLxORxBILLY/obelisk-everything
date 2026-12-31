"""Independent least-fixed-point audit on all supersets of every triangle/leaf tour."""
from net import graph,orbits,fixed,powers
from itertools import combinations
from collections import Counter

def extensions(lines,prefix=()):
    if not lines:
        yield prefix
        return
    for i,L in enumerate(lines):
        left=lines[:i]+([L[1:]] if len(L)>1 else [])+lines[i+1:]
        yield from extensions(left,prefix+(L[0],))

def chains(n,S):
    B=[]
    for a in sorted(S):
        line=[a]
        while (line[-1]+1)%n not in S:line.append((line[-1]+1)%n)
        B.append(line)
    assert sorted(sum(B,[]))==list(range(n))
    return B

def audit():
    D,A,P=graph([(0,1),(1,2),(2,3),(1,3)])
    n=len(D)
    tours=checks=anychecks=0
    sizes=Counter()
    for p in P:
        if len(orbits(p))!=1:continue
        tours+=1
        C=orbits(p)[0]
        V=[D[x][1] for x in C]
        extra=[(i,(j+1)%n) for i in range(n) for j in range(n) if i!=j and V[i]==V[j]]
        assert len(extra)==10
        choices=[]
        for mask in range(1<<len(extra)):
            M=[[(k+1)%n] for k in range(n)]
            for b,(i,y) in enumerate(extra):
                if (mask>>b)&1:M[i].append(y)
            paid=sum(1<<c for c in range(n) if fixed(M,{c}))
            choices.append((mask,M,paid))
        for S in powers(range(n)):
            demand=sum(1<<c for c in S)
            B=chains(n,S)
            permitted=sum(1<<b for b,(i,y) in enumerate(extra) if
                          any(i in L and (y-1)%n in L[L.index(i):] for L in B))
            K=sum(m*(m-1)//2 for L in B for m in Counter(V[z] for z in L).values())
            assert permitted.bit_count()==K
            successes=0
            for mask,_,paid in choices:
                checks+=1
                win=paid&demand==demand
                assert win==(mask&~permitted==0)
                successes+=win
            assert successes==2**K
            sizes[K]+=1
        for S in combinations(range(n),2):
            # A single obligation with a choice of two interchangeable sites.
            allowances=set()
            for order in extensions(chains(n,S)):
                rank={x:i for i,x in enumerate(order)}
                allowances.add(sum(1<<b for b,(i,y) in enumerate(extra)
                                   if y in S or rank[i]<rank[y]))
            for mask,M,_ in choices:
                anychecks+=1
                assert bool(fixed(M,set(S)))==any(mask&~a==0 for a in allowances)
    print(tours,'tours |',checks,'independent-target trials |',anychecks,'two-site alternative trials')
    print('Tour and nonempty target set counts by optional entries',sorted(sizes.items()))
    C=[(0,1),(1,2),(2,1),(1,3),(3,2),(2,3),(3,1),(1,0)]
    assert sorted(C)==D
    tests=[]
    for take in ((),((1,5),),((6,1),),((1,5),(6,1))):
        M=[[(i+1)%n] for i in range(n)]
        for i,y in take:M[i].append(y)
        assert all(C[x][1]==C[y][0] for x,opts in enumerate(M) for y in opts)
        tests.append(fixed(M,{0,3}))
    assert all(tests[:3]) and tests[-1] is None
    print('Worst waits for either site | tour, first, second, both',tests)
if __name__=='__main__':audit()
