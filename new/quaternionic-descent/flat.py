"""Classification and constructive inverse of flat real, complex and H rays.

Uses calibration's native-row hyperbolic chart, including its full product
test. No floating-point decisions. No subgroup orders or numerical searches.
"""
from collections import Counter, deque
from itertools import combinations, product
from math import gcd

from bank import B, V, actors, eta, here, planes, q, settings
from calibration import D, J, dot

assert __debug__
sym = [s for s in V if s and not q(s)]


def canonical(v):
    """Primitive integer ray. The first nonzero entry is positive."""
    g = gcd(*v)
    if next(x for x in v if x) < 0:
        g = -g
    return tuple(x//g for x in v)


def translate(v,a):
    return tuple(v[i^a] for i in D)


def turn(v,a):
    w = list(v)
    for i,(j,s) in enumerate(J[a]):
        w[j] += s*v[i]
    return canonical(w)


def bitmap(v):
    n = sum(x*x for x in v)
    field = 0
    for a in sym:
        c = sum(v[j]*v[i]*s for i,(j,s) in enumerate(J[a]))
        assert 3*abs(c)==n
        field |= (c<0)<<a
    return field


def recover(bits):
    """Return a primitive integer vector, or None if the pattern is invalid."""
    # 48 rho = 3I + sum sign(s) J_s. Its first nonzero column spans the ray.
    for i in D:
        v = [0]*16
        v[i] = 3
        for a in sym:
            j,s = J[a][i]
            v[j] += s*(1-2*((bits>>a)&1))
        if any(v):
            w = canonical(v)
            m = sum(t*t for t in w)
            if all(3*sum(w[j]*w[i]*s for i,(j,s) in enumerate(J[a])) ==
                   m*(1-2*((bits>>a)&1)) for a in sym):
                return w
            return None
    return None


def generate():
    # A. Full support. Flip the heavy coordinate of a quadratic sign.
    monomials = [1,2,4,8,3,5,9,6,10,12]
    rows = [sum(((x&t)==t)<<k for k,t in enumerate(monomials)) for x in D]
    for coeff in range(1024):
        v = [(-3 if i==0 else 1)*(1-2*dot(coeff,rows[i])) for i in D]
        for a in D:
            yield canonical(translate(v,a))
    # B. One representation of every nonzero difference.
    for support in combinations(D,6):
        if len({a^b for a,b in combinations(support,2)}) == 15:
            for signs in product([1,-1],repeat=5):
                v = [0]*16
                for i,s in zip(support,(1,)+signs):
                    v[i] = s
                yield tuple(v)
    # C. Affine hyperplane with odd sign parity, plus one double entry outside.
    for z in range(1,16):
        support = [i for i in D if dot(i,z)]
        for signs in product([1,-1],repeat=8):
            if sum(signs)%4==0:
                continue
            v = [2]+[0]*15
            for i,s in zip(support,signs):
                v[i] = s
            for a in D:
                yield canonical(translate(v,a))


def shells(rays,norms):
    # L = (RM(1,4)+2D16)/sqrt(2), and Lprime=sqrt(2) L*.
    affine = {tuple(dot(z,i)^b for i in D) for b in range(2) for z in D}

    def first(y):  # y/sqrt(2) in L
        return sum(y)%4==0 and tuple(t%2 for t in y) in affine

    def second(y):  # y/2 in Lprime
        if not all((t-y[0])%2==0 for t in y):
            return False
        weight = address = 0
        for i,t in enumerate(y):
            if (t//2)%2:
                weight += 1
                address ^= i
        return weight%2==address==0

    for v in rays:
        if norms[v]==12:
            assert first(v)
        else:
            assert second(v if norms[v]==24 else [2*t for t in v])

    # Test L->Lprime on generators RM(1,4), twice the D16 basis.
    generators = sorted(affine) + [[2*int(i==j) - 2*int(i==0) for i in D]
                                   for j in range(1,16)] + [[4]+[0]*15]
    for a in actors:
        for y in generators:
            w = list(y)
            for i,(j,s) in enumerate(J[a]):
                w[j] += s*y[i]
            assert second(w)
    print("Both norm-six shells verified, all 120 charged generator actions")


def quaternionic():
    a,b,c = planes[0]
    assert (a,b,c)==(1,2,3)
    W = [x for x in V if not (B(a,x) or B(b,x))]
    S = [x for x in sym if x in W]
    L = sorted({tuple(sorted((x,y,x^y))) for x,y in combinations(S,2) if not B(x,y)})
    assert len(S)==27 and len(L)==45

    def spreads(T):
        if not T:
            yield []
            return
        u = min(T)
        for line in L:
            if u in line and T.issuperset(line):
                for rest in spreads(T.difference(line)):
                    yield [line]+rest

    def solve(bad):
        # Use input mask numbers as column numbers. Bit zero is the constant.
        pivots = {}
        for x,y,z in L:
            r = (1<<x) | (1<<y) | (1<<z) | (eta(x,y)^int((x,y,z) in bad))
            while r>1:
                i = r.bit_length()-1
                if i not in pivots:
                    pivots[i] = r
                    break
                r ^= pivots[i]
            if r==1:
                return None
        assert len(pivots)==21
        bits = 1
        for i in sorted(pivots):
            bits |= dot(bits,pivots[i])<<i
        assert all(not dot(bits,r) for r in pivots.values())
        return bits-1

    images = set()
    count = Counter()
    for bad in spreads(set(S)):
        f = solve(bad)
        count[f is not None] += 1
        if f is not None:
            images.update(f^sum(B(r,x)<<x for x in S) for r in W)
    assert count=={False:160,True:40} and len(images)==2560
    print("Quaternionic spreads",dict(count),"flat H rays",len(images))
    return images, W, (a,b,c)


def check():
    rays = set(generate())
    norms = {v:sum(x*x for x in v) for v in rays}
    assert Counter(norms.values())=={24:16384,6:14336,12:30720}
    print("Primitive real norms",sorted(Counter(norms.values()).items()))

    shells(rays,norms)

    # Read the published seed only as a cross-check. Generate from a simple
    # quadratic, reach the entire classification with the ten native settings.
    origin = (3,)+(-1,)*15
    queue = deque([origin])
    parent = {origin:None}
    distances = {origin:0}
    while queue:
        v = queue.popleft()
        for a in settings:
            w = turn(v,a)
            assert (norms[w]==12) != (norms[v]==12)
            if w not in parent:
                queue.append(w)
                parent[w] = (v,a)
                distances[w] = distances[v]+1
    assert parent.keys()==rays
    seedbits = int((here/'COMMON.md').read_text().split('sign exponent at x)')[1].split()[0],16)
    seed = recover(seedbits)
    assert seed in rays and bitmap(seed)==seedbits and recover(seedbits^(1<<sym[0])) is None
    path = []
    v = seed
    while parent[v]:
        v,a = parent[v]
        path.append(a)
    print("Forward distances",sorted(Counter(distances.values()).items()))
    print("Shortest forward word to COMMON seed",path[::-1],"primitive seed",seed)

    H,W,P = quaternionic()
    hm = sum(1<<x for x in W if x and not q(x))
    cm = sum(1<<x for x in sym if not B(x,P[0]))
    # Test all signs once per K-orbit, then propagate by actual J_t and
    # cross-check the underlying integer vectors. Character transport follows
    # from the full signed product test executed in calibration.
    chars = [sum(B(t,x)<<x for x in sym) for t in V]
    done,allbits = set(),set()
    for v in sorted(rays):
        if v in done:
            continue
        bits = bitmap(v)
        assert recover(bits)==v
        dirs = Counter()
        for u in W:
            if q(u):
                axis = [((bits>>(u^p))&1)^eta(u,p) for p in P]
                dirs[axis[1]^axis[0],axis[2]^axis[0]] += 1
        assert sorted(dirs.values())==[9]*4
        for t in V:
            w = [0]*16
            for i,(j,s) in enumerate(J[t]):
                w[j] = s*v[i]
            done.add(canonical(w))
            allbits.add(bits^chars[t])
    assert done==rays and len(allbits)==61440 and seedbits in allbits
    real_to_H = Counter(b&hm for b in allbits)
    real_to_C = Counter(b&cm for b in allbits)
    assert set(real_to_H)==H and set(real_to_H.values())=={24}
    assert len(real_to_C)==15360 and set(real_to_C.values())=={4}
    assert set(Counter(b&hm for b in real_to_C).values())=={6}
    print("Restriction counts R -> C -> H",len(allbits),len(real_to_C),len(H))
    print("All K-orbit seeds have axis direction counts 9,9,9,9")

    # Negative controls from the three profile classes, including a six-set
    # with a repeated difference and a parity-positive hyperplane.
    for v in [(3,)+(1,)*15,(1,)*6+(0,)*10, (2,)+(0,)*7+(1,)*8]:
        assert canonical(v) not in rays
        assert any(abs(3*sum(v[i]*v[j]*s for i,(j,s) in enumerate(J[a])))
                   != sum(t*t for t in v) for a in sym)


if __name__=='__main__':
    check()
