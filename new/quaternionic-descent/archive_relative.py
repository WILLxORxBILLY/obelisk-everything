"""Exact relative integral chains with the sign local system. Python standard library."""
from itertools import product
from collections import Counter

E = range(16)
def b(g): return (g>>2)&1
def R(g): return (g>>1)&1
def mult(g,h):
    return (g+(-1)**b(g)*h)%4 + 4*((g//4+h//4)%4)
H = [g for g in E if g%2 == 0]
J = [g for g in E if g%2 == b(g)]


def boundary(c):
    """Non-normalized faces. The caller omits degenerate terms."""
    if not c:
        return
    yield (-1)**b(c[0]), c[1:]
    for i in range(len(c)-1):
        yield (-1)**(i+1), c[:i]+(mult(c[i],c[i+1]),)+c[i+2:]
    yield (-1)**len(c), c[:-1]


def boundary_sum(chain):
    out = Counter()
    for c,n in chain.items():
        for s,f in boundary(c):
            out[f] += n*s
    return {k:v for k,v in out.items() if v}


KH = {(2,4):1, (6,2):1}
KJ = {(2,5):1, (7,2):1}
N = {(1,1,4):-1, (1,1,5):1, (1,6,2):1}
assert not boundary_sum(KH) and not boundary_sum(KJ)
assert boundary_sum(N) == {**KH, **{k:-v for k,v in KJ.items()}}
for subgroup,K in ((H,KH),(J,KJ)):
    assert all(R(mult(g,h)) == R(g)^R(h) for g,h in product(subgroup,repeat=2))
    assert sum(b(g)*R(h)*n for (g,h),n in K.items()) == 1


def chains(n, groups):
    for p,group in enumerate(groups):
        degree = n - (p!=0)
        if degree >= 0:
            for c in product(group[1:],repeat=degree):
                yield p,c


def columns(n, groups):
    ids = {c:i for i,c in enumerate(chains(n, groups))}
    for p,c in chains(n+1, groups):
        row = Counter()
        if p:
            row[ids[0,c]] += 1
        for s,f in boundary(c):
            if 0 not in f:
                row[ids[p,f]] += -s if p else s
        yield row


def smith2(rows,mod):
    """Smith pivot counts for 1,2,... mod a power of 2."""
    if mod == 1:
        return []
    pivots = {}
    rest = []
    def clear(v):
        # Each pivot column has zero entries at every earlier pivot.
        while True:
            p = min((k for k in v if k in pivots),key=lambda k:pivots[k][0],default=None)
            if p is None:
                return
            a = v.pop(p)
            for j,e in pivots[p][1].items():
                t = (v.get(j,0)-a*e)%mod
                if t:
                    v[j] = t
                else:
                    v.pop(j,None)
    for col in rows:
        v = {k:x%mod for k,x in col.items() if x%mod}
        clear(v)
        p = max((k for k in v if v[k]%2),default=None)
        if p is not None:
            u = pow(v.pop(p),-1,mod)
            pivots[p] = (len(pivots),{k:x*u%mod for k,x in v.items()})
        elif v:
            rest.append(v)
    def residual():
        for v in rest:
            clear(v)
            assert not any(x%2 for x in v.values())
            if v:
                yield {k:x//2 for k,x in v.items()}
    return [len(pivots)] + smith2(residual(),mod//2)



def check(groups,expected):
    rank = 0
    for n,answer in enumerate(expected):
        size = sum(1 for _ in chains(n,groups))
        rank = size-rank  # rational acyclicity by sign on E,H,J
        powers = smith2(columns(n, groups),8)
        print(n,size,rank,powers)
        assert sum(powers)==rank and powers==answer


if __name__ == '__main__':
    print('Positive rays, mapping cone for H and J')
    check([E,H,J], [[1,0,0],[15,0,1],[221,2,0],[3248,0,2]])
    print('Projective axes, both stabilizers E')
    check([E,E,E], [[1,0,0],[15,1,0],[238,0,1],[3584,1,1]])
