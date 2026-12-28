"""Finite controls using literal pair acts, strict counts and exact row elimination."""
from itertools import combinations_with_replacement, product
from pathlib import Path
from math import gcd

def B(x,y):
    return (((x & 5) & (y >> 1)).bit_count() + ((y & 5) & (x >> 1)).bit_count()) % 2

def yes(N,h):
    pop = list(range(N)) + list(h)
    return {y for y in range(N) if 2*sum(B(x,y) for x in pop)>len(pop)}

def rank(rows):
    # Fraction-free row reduction over Q
    basis = {}
    for v in rows:
        for i in range(len(v)):
            if not v[i]:
                continue
            if i not in basis:
                basis[i] = v
                break
            u = basis[i]
            a,b = u[i],v[i]
            g = gcd(a,b)
            v = [(a*x-b*y)//g for x,y in zip(v,u)]
    return len(basis)

def spaces(N):
    V = range(1,N)
    rows = [[2*B(x,y)-1 for x in V] for y in V]
    flat = 0
    extended = 0
    for mask in range(1,1<<(N-1)):
        S = [x for x in V if mask >> (x-1) & 1]
        D = {x^S[0] for x in S}
        affine = all(u^v in D for u in D for v in D)
        def mixed(T):
            return [[r[x-1] for x in S] for r in rows
                    if any(r[x-1]!=r[T[0]-1] for x in T)]
        A = mixed(S)
        assert rank(A) == len(S)-int(affine)
        if affine:
            flat += 1
            assert all(sum(row)==0 for row in A)
            for z in V:
                if z not in S:
                    assert rank(mixed(S+[z])) == len(S)
                    extended += 1
    print(N, "supports",mask,"affine",flat,"single extensions",extended)

def histories(N,H):
    V = range(1,N)
    P = {v^u for u,v in product(range(N),repeat=2) if B(u,v)}
    assert P==set(V)
    seen = set()
    count = 0
    for t in range(H+1):
        for h in combinations_with_replacement(V,t):
            count += 1
            m = {y:sum(2*B(x,y)-1 for x in h) for y in V}
            Y = yes(N,h)
            assert Y=={y for y in V if m[y]>0}
            assert bool(Y)==bool(h)
            for x in V:
                assert sum(m[y] for y in V if B(x,y))==N//2*h.count(x)
            assert sum(m.values())==t
            key = tuple(max(1-H,min(H,v)) for v in m.values())
            assert key not in seen
            seen.add(key)
            if len(Y)==1:
                a, = Y
                assert t%(N//2)==0
                assert all(h.count(x)==B(x,a)*(t//(N//2)) for x in V)
            if N==4:
                # Enumerate actual continuations up to the constructive bound.
                found = {tuple(sorted(yes(N,h+k))) for d in range(t+7)
                         for k in combinations_with_replacement(V,d)}
                predict = {tuple(y for y in V if i>>(y-1)&1) for i in range(8)
                           if all(any(B(x,y) and i>>(y-1)&1 for y in V) for x in h)}
                assert found==predict
    print(N,"histograms",count,"through",H)

def cases():
    hs = [(),(1,),(1,1),(1,2),(1,2,3),(2,),(3,)]
    rows = {"history":list(range(7)), "occurred":[int(bool(h)) for h in hs],
            "present_meanings":[sum(1<<x for x in set(range(4))|set(h)) for h in hs],
            "after2_yes2":[int(2 in yes(4,h+(2,))) for h in hs]}
    for y in range(1,4):
        rows["yes"+str(y)] = [int(y in yes(4,h)) for h in hs]
        rows["can_show_only"+str(y)] = [
            int(any(yes(4,h+k)=={y} for d in range(len(h)+3)
                    for k in combinations_with_replacement(range(1,4),d))) for h in hs]
    lines = Path("Cases.obl").read_text().splitlines()
    for name,values in rows.items():
        assert "read "+name+" = ["+",".join(map(str,values))+"]" in lines
    print("verified",len(rows),"numeric columns")

if __name__=="__main__":
    cases()
    for N in [4,16]:
        histories(N,5)
        spaces(N)
