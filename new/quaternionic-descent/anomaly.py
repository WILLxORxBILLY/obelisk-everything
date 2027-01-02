"""Bit elimination in homogeneous cohomology, with an orientation character."""
from bank import V,B,q,axes,planes
from itertools import combinations_with_replacement as monomials, combinations
from functools import cache

M = list(monomials(axes,3))
def rank(seq):
    piv = {}
    for v in seq:
        while v:
            i = v.bit_length()
            if i not in piv:
                piv[i] = v
                break
            v ^= piv[i]
    return len(piv)

def form(terms):
    out = 0
    for term in terms:
        out ^= 1 << M.index(tuple(sorted(term)))
    return out

sing = [v for v in V if v and not q(v)]
lines = [(x,y) for x,y in combinations(sing,2) if y<x^y and not B(x,y)]
@cache
def evaluate(x):
    return sum(1<<i for i,m in enumerate(M) if all(x&a for a in m))

@cache
def mixed(x,y):
    # coefficient of u²v in P(ux+vy)
    return sum(1<<i for i,m in enumerate(M)
               if sum(bool(m[j]&y and m[j-1]&x and m[j-2]&x) for j in range(3))%2)

Q = [(a,a) for a in axes if q(a)] + [(a,b) for a,b in combinations(axes,2) if B(a,b)]
F = form((a,a,b) for a,b in Q)
def cob(t):
    for a,b in monomials(axes,2):
        yield form([(a,a,b),(a,b,b)] + [(a,b,c) for c in axes if B(t,c)])
    for c in axes:
        yield form((a,b,c) for a,b in Q)

def tests(t):
    for x in sing:
        if not B(t,x):
            yield evaluate(x)
    for x,y in lines:
        if B(t,x) or B(t,y):
            if not B(t,x):
                x,y = y,x
            if B(t,y):
                y ^= x
            yield mixed(x,y)
        else:
            yield mixed(x,y)^mixed(y,x)

if __name__=='__main__':
    assert len(lines)==1575 and len(M)==120
    for t in [0,sing[0],1]:
        rel = list(cob(t))
        probes = list(tests(t))
        assert all(not (p&r).bit_count()%2 for p in probes for r in rel)
        print('t, q, cob, probes, residual, F fails',t,q(t),rank(rel),rank(probes),
              len(M)-rank(rel)-rank(probes),sum((p&F).bit_count()%2 for p in probes))
        if t:
            print('witness',next(((x,y) for x in sing for y in sing if B(t,x) and not B(t,y) and not B(x,y) and (mixed(x,y)&F).bit_count()%2),None))
    print('untwisted plane restrictions',sum(((evaluate(a)^evaluate(b)^evaluate(c))&F).bit_count()%2 for a,b,c in planes))

    assert all((evaluate(v)&F).bit_count()%2==q(v) for v in V)
    for t in [0,6,1]:
        orbit = {t}
        while True:
            old = len(orbit)
            orbit |= {x^a for x in orbit for a in axes if B(x,a)}
            if len(orbit)==old:
                break
        assert orbit=={x for x in V if bool(t)==bool(x) and q(t)==q(x)}
        assert (rank(cob(t)),rank(tests(t)))==(36+bool(t),83)
        assert rank([*cob(t),F])==37+bool(t)
