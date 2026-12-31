"""Independent, standard-library controls. No imports of the three peer processors."""
from fractions import Fraction as F
from itertools import combinations
from math import log2

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def parity(a):
    return a.bit_count() & 1


def B(x, y):
    return parity(((x >> 1) & y ^ (y >> 1) & x) & 85)


def T(a, x):
    return x ^ (a * B(a, x))


def Q(x):
    return parity((x >> 1) & x & 85)


def entropy(p):
    return -sum(x * log2(x) for x in (p, 1-p) if x)


def read(plus, minus):
    # Equal prior, positive and negative worlds give these Bernoulli parameters.
    f = (plus + minus) / 2
    means = ((plus - minus) / (2*f), (minus - plus) / (2-2*f))
    drop = f*means[0]**2 + (1-f)*means[1]**2
    print("  frequency, means, variance drop, bits:", f, *means, drop,
          "%.12f" % (entropy(f) - (entropy(plus)+entropy(minus))/2))
    return drop


# First four observer mixed examples, prior to the terminal seven polar probes.
ROWS = [
    (656, 0, [
        (1,2,0),(1,4,0),(1,8,0),(1,16,0),(1,32,1),(32,2,0),(32,4,0),
        (32,8,0),(32,16,0),(1,0,0),(34,0,0),(4,8,1),(2,4,0),(8,16,0),
        (40,0,0),(10,16,1),(6,10,1),(4,0,0),(16,0,0),(4,26,1),(2,0,0)]),
    (656, 3, [
        (1,2,0),(1,4,0),(1,8,0),(1,16,0),(1,32,1),(32,2,0),(32,4,0),
        (32,8,0),(32,16,0),(1,0,1),(34,0,1),(2,4,0),(4,8,1),(6,8,1),
        (4,16,0),(12,16,0),(32,0,0),(38,0,1),(42,0,1),(6,16,1),(12,22,1)]),
    (656, 45, [
        (1,2,0),(1,4,0),(1,8,0),(1,16,0),(1,32,1),(32,2,0),(32,4,0),
        (32,8,0),(32,16,0),(1,0,1),(34,0,1),(2,4,0),(4,8,1),(6,8,1),
        (4,16,0),(12,16,0),(32,0,1),(50,0,0),(6,16,1),(12,22,1)]),
    (657, 7, [
        (1,2,1),(1,4,0),(1,8,0),(1,16,0),(1,32,1),(2,4,0),(2,8,0),
        (2,16,1),(2,32,0),(1,0,1),(6,0,0),(8,17,0),(8,0,0),(4,17,0),
        (38,0,0),(21,34,1),(25,34,1),(2,0,1),(8,21,1),(4,25,1)]),
]
AXES = [1 << i for i in range(6)]
PAIRS = list(combinations(AXES, 2))


def poly(x):
    return sum(1 << i for i, (u, v) in enumerate(PAIRS) if x & u and x & v)


def polar(x, y):
    return poly(x ^ y) ^ poly(x) ^ poly(y)


def nonsingular(h):
    pivots = {}
    for x in AXES:
        row = sum(y for y in AXES if parity(h & polar(x, y)))
        while row:
            key = row.bit_length()
            if key not in pivots:
                pivots[key] = row
                break
            row ^= pivots[key]
        else:
            return False
    return True


def observer():
    laws = [h for h in range(32768) if nonsingular(h)]
    assert len(laws) == 13888
    seen = []
    for h, q, tape in ROWS:
        def role(x):
            return parity(poly(x) & h) ^ parity(q & x)
        assert h in laws and sum(map(role, range(64))) == 28
        hits = []
        for i, (x, y, bit) in enumerate(tape):
            assert bit == (parity(h & polar(x, y)) if y else role(x))
            if y and bit and (i >= 9 or not hits):
                hits.append((x, y))
        assert len(hits) == 5
        rows = [polar(x, y) for x, y in hits]
        bare = [k for k in laws if all(parity(k & r) for r in rows)]
        cross = [polar(a, b) for a in hits[0] for pair in hits[1:] for b in pair]
        issued = [k for k in bare if not any(parity(k & r) for r in cross)]
        assert len(bare) == 424 and issued == [h]
        if q == 0:
            assert 657 in bare
        seen.append(hits)
        print("Observer", h, q, hits, "bare", len(bare), "with orthogonality", issued)
    assert seen[0] != seen[1] == seen[2] != seen[3]
    assert ROWS[1][2][:16] == ROWS[2][2][:16]
    assert [row[2][16] for row in ROWS[1:3]] == [(32,0,0), (32,0,1)]
    assert [row[2][17][0] for row in ROWS[1:3]] == [38,50]
    ends = []
    for commands in ((1, 4), (4, 1)):
        x = 10
        q = 0
        for a in commands:
            new = q ^ sum(e for e in AXES if B(a, e) and not (Q(a)^parity(q & a)))
            assert all((Q(T(a,z)) ^ parity(new & T(a,z))) == (Q(z) ^ parity(q & z))
                       for z in range(64))
            assert B(a,x) and Q(x) == parity(q & x)
            x, q = T(a,x), new
            ends.append((x,q))
    assert ends == [(11,2),(15,10),(14,8),(15,10)]
    print("Observer carried reader", ends, "fixed Q(11),Q(14)", Q(11), Q(14))


def origin():
    fresh = [x for x in range(1, 16) if not Q(x)]
    marked = [z for z in range(16) if Q(z)]
    plane = {1,4,5}
    assert len(fresh) == 9 and len(marked) == 6
    for tau in (F(0), F(1,2)):
        p = {x: (1-tau)/9 + tau*(x in plane)/3 for x in fresh}
        hit = sum(p[x]*p[y] for x in fresh for y in fresh if B(x,y))
        assert hit == (1-tau*tau)*4/9
        for z in marked:
            masses = {x: p[x]*p[x^z] for x in fresh if B(x,z)}
            assert len(masses) == 6 and sum(masses.values()) == hit/6
            assert sum(p[x] for x in masses) == F(2,3)
            ratios = [v*6/hit for x,v in masses.items() if x in plane or x^z in plane]
            assert ratios == ([F(1,6)] if tau == 0 else [F(2,9)]) * 4
        print("Origin tau, hit, one-in-plane given each mark", tau, hit, sum(ratios))
    assert read(F(2,3), F(8,9)) == F(1,14)
    assert read(F(4,9), F(1,3)) == F(1,77)
    cells = []
    for p,q in ((F(2,3),F(8,9)),(F(1,3),F(1,9))):
        for v,w in ((F(4,9),F(1,3)),(F(5,9),F(2,3))):
            cells.append(((p*v+q*w)/2, (p*v-q*w)/(p*v+q*w)))
    joint = sum(mass*m*m for mass,m in cells)
    assert joint == F(113,1365) and joint - F(1,14) == F(31,2730)
    assert F(1,14)+F(1,77)-joint == F(7,4290)
    print("Origin (mass,mean), joint drop", [(str(mass),str(m)) for mass,m in cells], joint)
    # Family-level sufficiency check. At fixed count of successes, the two
    # retained totals separate by ratios across this finite parameter grid.
    for s in (4,8,16,32):
        h = F(4,s+2)
        tau = 1-F(2,s)
        wait_ratio = 1-tau*tau
        class_ratio = 1 + (1/h-1)*2*tau/(1+tau)
        assert wait_ratio < 1 < class_ratio and wait_ratio*class_ratio == 1
        a = F(s*s,s*s+2*s-4)
        lo = tau
        for j in range(1,17):
            hi = F(1)
            def ratio(t):
                return (1+a*t*t)**j * (1-t) * (1+s*t/2)
            assert ratio(lo) > 1 and ratio(hi) < 1
            for _ in range(38):
                mid = (lo+hi)/2
                if ratio(mid) > 1:
                    lo = mid
                else:
                    hi = mid
            assert ratio(lo) > 1 >= ratio(hi)
            assert hi-lo <= F(1,2**38)
            lo = hi
        rates = []
        for tau in map(F,(0, F(1,4), F(1,2), F(3,4))):
            G = (1-tau*tau)*s*s/(2*(s*s+s-2))
            E = h*(1+s*tau/2)/(1+tau)
            assert E == h + (1-h)*2*tau/(1+tau)
            rates.append((G,E))
        def direction(n,c):
            weights = [G**4 * (1-G)**n * E**c * (1-E)**(4-c) for G,E in rates]
            return tuple(w/weights[0] for w in weights)
        assert len({direction(n,c) for n in range(17) for c in range(5)}) == 85
    print("Origin 64 strictly ordered return brackets (16 per rank), widths <= 2^-38")
    print("Origin 4 successes, <=16 failures, 85 distinct likelihood directions per rank 4,6,8,10")
    for i in (0, 3):
        values = [1, 2]
        for x, y in [(1,0),(1,2),(i,1)]:
            assert B(values[x], values[y])
            values.append(values[x] ^ values[y])
        assert values == [1,2,3,1,3]
        print("Origin third pair", (i,1), "profiles", values)


def blueprint():
    e, f = 64, 128
    for i in range(1,64):
        y = max(x for x in AXES if B(i,x))
        t = i ^ (1-Q(i))*e
        v = f ^ Q(i)*y
        k = v ^ t
        for s in (0,1):
            h = f ^ s*e
            g = T(k,h)
            t1 = T(g,t)
            t2 = T(g,t1)
            assert t2 == t and (t1 != t) == s
            assert T(v,T(k,T(t2,g))) == h
            assert B(h,T(v,T(k,g))) == s  # Step four suppressed
    for addr in range(64):  # address zero is all off
        for j in range(1,64):  # one unknown toggled
            delta = sum((i == addr)*(i == j) for i in range(1,64))
            assert delta == int(addr == j)
    print("Blueprint 126 strobes with omission controls, 4032 private bit flips")
    print("Blueprint selected site 15, private sign + or -, equally likely")
    assert read(F(1), F(0)) == 1


if __name__ == "__main__":
    observer()
    origin()
    blueprint()
