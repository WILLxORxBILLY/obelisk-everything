"""Exhaustive small-graph check, independent tree enumeration and integer ranks."""
from itertools import product,permutations,combinations
from collections import Counter
from math import gcd
from functools import reduce
from tours import cycles,local,service

def spanning(n,T):
    parts=list(range(n))
    for a,b in T:
        x,y=parts[a],parts[b]
        if x==y:return False
        parts=[y if t==x else t for t in parts]
    return len(set(parts))==1

def odd(n,C):
    parts=list(range(n))
    for a,b in C:
        x,y=parts[a],parts[b]
        parts=[y if t==x else t for t in parts]
    return sum(t%2 for t in Counter(parts[x] for x,y in C).values())

def rank(M):
    # Eliminate over Q by integer row operations and primitive normalization.
    M=[r[:] for r in M];k=0
    for j in range(len(M)):
        i=next((i for i in range(k,len(M)) if M[i][j]),None)
        if i is None:continue
        M[k],M[i]=M[i],M[k]
        for i in range(k+1,len(M)):
            if not M[i][j]:continue
            r=[M[k][j]*a-M[i][j]*b for a,b in zip(M[i],M[k])]
            d=reduce(gcd,r,0) or 1
            M[i]=[a//d for a in r]
        k+=1
    return k

def fundamental(n,T,C):
    adj=[[] for _ in range(n)]
    for a,b in T:adj[a].append(b);adj[b].append(a)
    Z=[]
    for a,b in C:
        pred={b:a}
        Q=[b]
        for v in Q:
            for u in adj[v]:
                if u not in pred:Q.append(u);pred[u]=v
        r={}
        v=a
        while True:
            u=pred[v]
            r[v,u]=-1;r[u,v]=1
            v=u
            if v==a:break
        Z.append(r)
    return Z
def form(rows,Z):
    d=len(Z)
    M=[[0]*d for _ in Z]
    for v,r in enumerate(rows):
        for a,b in combinations(r,2):
            c=[z.get((v,a),0) for z in Z]
            e=[z.get((v,b),0) for z in Z]
            for i in range(d):
                for j in range(d):
                    M[i][j]+=c[i]*e[j]-e[i]*c[j]
    return M # twice the form
def down(R):
    # Join two different current service cycles at a common head.
    R=R.copy();steps=0
    while True:
        parts=cycles(service(R))
        if len(parts)==1:return steps
        mark={}
        for i,C in enumerate(parts):
            for a,v in C:
                if v in mark and mark[v][0]!=i:
                    b=mark[v][1]
                    R[v,a],R[v,b]=R[v,b],R[v,a]
                    break
                mark[v]=(i,a)
            else:continue
            break
        else:raise AssertionError
        assert len(cycles(service(R)))==len(parts)-1
        steps+=1

def check(n):
    possible=list(combinations(range(n),2))
    cases=systems=free=0;distr=Counter()
    for k in range(n-1,len(possible)+1):
        for edges in combinations(possible,k):
            trees=[T for T in combinations(edges,n-1) if spanning(n,T)]
            if not trees:continue
            E=set(edges)
            xi=min(odd(n,E-set(T)) for T in trees)
            Z=fundamental(n,trees[0],E-set(trees[0]))
            cases+=1;distr[xi]+=1
            neigh=[tuple(w for w in range(n) if (v,w) in E or (w,v) in E) for v in range(n)]
            vals=[]
            for rows in product(*[[(V[0],)+r for r in permutations(V[1:])] for V in neigh]):
                R={(v,a):b for v,r in enumerate(rows) for a,b in zip(r,r[1:]+r[:1])}
                F=len(cycles(service(R)))
                assert rank(form(rows,Z))==k-n+2-F
                assert down(R)==F-1
                vals.append(F);systems+=1
            assert min(vals)==1+xi
            if n<=4:
                prices=[]
                for rows in product(*[permutations(V) for V in neigh]):
                    R={(v,a):b for v,row in enumerate(rows) for a,b in zip(neigh[v],row)}
                    free+=1
                    if len(cycles(service(R)))==1:
                        prices.append(len(cycles(local(R)))-n)
                assert min(prices)==xi
    print(n,'vertices | connected',cases,'| deficiency',sorted(distr.items()),'| rotations',systems,'| unrestricted tables',free)
if __name__=='__main__':
    for n in range(2,6):check(n)
    # Two triangles joined by a bridge show that even beta alone is not enough.
    E={(0,1),(1,2),(0,2),(2,3),(3,4),(4,5),(3,5)}
    assert min(odd(6,E-set(t)) for t in combinations(E,5) if spanning(6,t))==2
    print('Two triangles joined by one bridge | beta 2 | deficiency 2 | minimum 3 orbits')
