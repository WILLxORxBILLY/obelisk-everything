"""Exact finite controls for the finite native extension theorem. Stdlib only.
Run python3 check.py with assertions enabled. No continuum of maps is sampled.
"""
from itertools import combinations, combinations_with_replacement, product
from functools import cache
from fractions import Fraction as F
import json
from math import comb
import sys

if not __debug__:
    raise RuntimeError("Run without -O")
V = frozenset(range(8))
def subsets(s):
    s = tuple(s)
    for k in range(len(s)+1):
        yield from combinations(s,k)

def span(vectors):
    out = {0}
    for v in vectors:
        out.update([x^v for x in out])
    return frozenset(out)

def sign(y,x):
    return 1 - 2*((y&x).bit_count()%2)

def rank(rows):
    return len(span(rows)).bit_length()-1

def beta_check(cols):
    n = len(cols)
    r = [rank(x for i,x in enumerate(cols) if (m>>i)&1) for m in range(2**n)]
    connected = all(r[m]+r[-1-m]>r[-1] for m in range(1,2**n-1))
    beta = sum((-1)**(m.bit_count()+r[-1])*k for m,k in enumerate(r))
    assert beta >= 0 and (beta>0)==connected
    # Exhaustively maximize signed utilities for every active set and sign.
    # A projected sign assignment on active columns is the binary code image.
    # Superseding weights make the maximum a minimum of a binary error integer.
    # Separately compute direct dot products for cross-checks, including Fano.
    code = {sum(((b&x).bit_count()%2)<<i for i,x in enumerate(cols)) for b in V}
    assert len(code) == 2**r[-1]
    allmask = (1<<n)-1
    total = 0
    for active in range(1<<n):
        best = sum(active - 2*min((s^c)&active for c in code) for s in range(1<<n))
        total += (-1)**(n-active.bit_count()) * best
    assert total == (1<<n)*(-1)**(n+r[-1])*beta
    return int(connected), beta

def direct(cols,labels):
    # Independent implementation. Include nonzero offsets, repeated activation
    # labels and exact Fourier signs; do not choose a greedy basis.
    n = len(cols)
    beta = beta_check(cols)[1]
    for y in V:
        terms = [[2**i*sign(y,(3*i)%8)*sign(b,x) for i,x in enumerate(cols)] for b in V]
        directions = [sign(y,h) for h in labels]
        value = 0
        for eta in product((-1,1),repeat=n):
            indices = [i for i in range(n) if eta[i]==directions[i]]
            for sigma in product((-1,1),repeat=n):
                value += (-1)**eta.count(-1)*max(sum(sigma[i]*row[i] for i in indices) for row in terms)
        h = 0
        for k in labels:
            h ^= k
        assert value == 2**n*sign(y,h)*(-1)**(n+rank(cols))*beta

def positive_kernel_line(cols,missing):
    # A support is minimal precisely for a 1-dimensional nullspace
    # containing an everywhere strictly positive vector.
    a = [[F(sign(y,x)) for y in cols] for x in missing]
    pivots = []
    for j in range(len(cols)):
        k = len(pivots)
        p = next((i for i in range(k,len(a)) if a[i][j]),None)
        if p is None:
            continue
        a[k],a[p] = a[p],a[k]
        a[k] = [x/a[k][j] for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                a[i] = [x-a[i][j]*v for x,v in zip(a[i],a[k])]
        pivots.append(j)
    free = set(range(len(cols)))-set(pivots)
    if len(free)!=1:
        return False
    j = free.pop()
    return all(a[i][j]<0 for i in range(len(pivots)))

@cache
def circuits(X):
    return {frozenset(c) for c in subsets(V) if 1<=len(c)<=1+len(V-X)
            and positive_kernel_line(c,V-X)}

@cache
def fibers(S):
    return {frozenset(z for z in V if all(sign(z^y,x)==1 for x in S)) for y in V}

def alternating(f,x,y):
    return sum(((f>>k)&1)*(((x>>a)&1)*((y>>b)&1)+((x>>b)&1)*((y>>a)&1))
               for k,(a,b) in enumerate(((0,1),(0,2),(1,2))))%2

def check_separators(fam):
    count = 0
    for S in fam:
        # Project by least coset representative. Split a set of columns
        # exactly when the two ranks add, independently of the beta test.
        def rep(x):
            return min(x^s for s in S)
        def relrank(Q):
            return rank(tuple(S)+tuple(Q))-rank(S)
        def components(Q):
            for block in subsets(Q):
                B = frozenset(block)
                if B and B!=Q and relrank(B)+relrank(Q-B)==relrank(Q):
                    return components(B)+components(Q-B)
            return [Q] if Q else []
        others = [T for T in fam if T!=S]
        Q = frozenset(rep(x) for T in others for x in T-S)
        used = []
        for part in components(Q):
            branch = [T for T in others if any(rep(x) in part for x in T)]
            used += branch
            B = frozenset().union(*branch)
            assert span(B)&S == B&S
            count += 1
        assert len(used)==len(others) and set(used)==set(others)
    return count

def diagrams():
    subs = sorted({span(s) for s in subsets(V-{0}) if s}, key=lambda s:(len(s),sorted(s)))
    assert len(subs)==15
    out = dict(spanning_antichains=0, classical_pass=0, separators=0, forms_on_passing_families=0,
               cross_commuting=0, missing_anti_pair=0, four_term_only=0)
    for fam in subsets(subs):
        if any(S<T or T<S for S,T in combinations(fam,2)):
            continue
        X = frozenset().union(*fam)
        if span(X)!=V:
            continue
        out['spanning_antichains'] += 1
        if not circuits(X)<=set().union(*(fibers(S) for S in fam)):
            continue
        out['classical_pass'] += 1
        assert all(any(U<=S for S in fam) for U in subs if U<=X)
        out['separators'] += check_separators(fam)
        for f in range(8):
            out['forms_on_passing_families'] += 1
            def anti(a,b): return alternating(f,a,b)
            bad = any(anti(x,y) for S,T in combinations(fam,2) for x in S for y in T)
            pair = any(anti(x,y) and x^y not in X for x,y in combinations(X,2))
            four = any(x^y not in X and not anti(x,y) and anti(x,z) and anti(y,z)
                       and x^y^z in X for x,y in combinations(X,2) for z in X)
            assert bad == (pair or four)
            out['missing_anti_pair' if pair else 'four_term_only' if four else 'cross_commuting'] += 1
    return out

def main():
    stats = dict(multisets=0,connected=0,max_beta=0)
    for n in range(1,6):
        for cols in combinations_with_replacement(range(1,8),n):
            ok,beta = beta_check(cols)
            stats['multisets']+=1
            stats['connected']+=ok
            stats['max_beta']=max(stats['max_beta'],beta)
    assert stats['multisets']==comb(12,5)-1
    fixtures = [((1,1),(1,2)), ((1,2),(2,3)), ((1,2,3),(1,2,4)),
                ((1,2,3,3,4,7),(1,2,0,1,4,0)), (tuple(range(1,8)),(1,3,2,5,0,4,7))]
    for cols,labels in fixtures:
        direct(cols,labels)
    out = dict(activation=stats,direct_fixtures=len(fixtures),diagrams=diagrams())
    result = json.dumps(out,indent=2,sort_keys=True)
    print(result)
    if len(sys.argv)>1:
        with open(sys.argv[1],'x') as f:
            f.write(result+'\n')
if __name__=='__main__':
    main()
