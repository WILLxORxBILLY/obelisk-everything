"""Exact small checks of complete-state recovery. Requires Python 3.9+."""
from fractions import Fraction as Q
from itertools import permutations, product
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")
S = run_path(str(Path(__file__).resolve().parents[1] / "recursion" / "verify.py"))["S"]
a, t = None, Q(0)
frame = (a, t, Q(1), Q(-1))


def step(x, z):
    """The old neighbor x controls an involution on target z."""
    return S(a, S(t, x, a), z)


def simultaneous(v):
    x, y = v
    return step(y, x), step(x, y)


def sequential(v, order):
    w = list(v)
    for j in order:
        w[j] = step(w[1-j], w[j])
    return tuple(w)


def samples():
    for k in range(1, 17):
        yield Q(k)
        yield Q(-k)
        yield Q(1, 2*k)
        yield Q(-1, 2*k)


def pair_check():
    count = 0
    for p in samples():
        b = S(t, p, a)
        assert p != t and b != a and p not in (a, b)
        v = (p, p)
        assert simultaneous(v) == (t, t)
        assert sequential(v, (0, 1)) == (t, p)
        assert sequential(v, (1, 0)) == (p, t)
        count += 1
    print(f"{count} distinct complete starts all give (0, 0) simultaneously.")
    for v in product(frame, repeat=2):
        for order in ((0, 1), (1, 0)):
            assert sequential(sequential(v, order), order[::-1]) == v
    v = Q(1), Q(3)
    assert simultaneous(v) == (2, -2)
    assert sequential(v, (0, 1)) == (2, -1)
    assert sequential(v, (1, 0)) == (-3, -2)
    print("At (1, 3), simultaneous gives (2, -2), left first (2, -1), right first (-3, -2).")
    print("Both sequential orders invert by reversing the order on all 16 named pairs.")


vertices = tuple(range(3))
possible_edges = tuple(permutations(vertices, 2))


def subsets(items):
    for mask in range(1 << len(items)):
        yield {x for j, x in enumerate(items) if mask & (1 << j)}


def missed_cycle(edges, saved):
    # Independent direct enumeration, for comparison with source removal.
    unknown = [j for j in vertices if j not in saved]
    for size in range(2, len(unknown)+1):
        for ring in permutations(unknown, size):
            if all((ring[k-1], j) in edges for k, j in enumerate(ring)):
                return ring
    return None


def source_order(before, saved):
    known = set(saved)
    order = []
    while len(known) < len(vertices):
        for j in vertices:
            if j not in known and before[j] <= known:
                known.add(j)
                order.append(j)
                break
        else:
            return None
    return order


def update(j, v, before):
    # One sample rule using all allowed neighbors as controls. Their
    # values are frozen during this target's exchange.
    x = Q(1)
    for k in sorted(before[j]):
        x = S(a, v[k], x)
    return step(x, v[j])


def replay(v, before, order):
    w = list(v)
    for j in order:
        w[j] = update(j, w, before)
    return tuple(w)


def positive(before, saved, order):
    for old in product(frame, repeat=3):
        new = tuple(update(j, old, before) for j in vertices)
        # Overwrite only saved positions with their old values, then
        # recover each other position from its output and old controls.
        merged = tuple(old[j] if j in saved else new[j] for j in vertices)
        assert replay(merged, before, order) == old
        assert replay(old, before, reversed(order)) == merged


def negative(edges, saved, ring):
    # Use just the edges of one missed cycle. Other targets undergo
    # independent fixed exchanges. Edges specify permitted dependencies.
    pred = {j: ring[k-1] for k, j in enumerate(ring)}
    assert all((k, j) in edges for j, k in pred.items())
    first = None
    for p in (Q(1), Q(-1), Q(2), Q(-2)):
        old = tuple(p if j in pred else Q(3) for j in vertices)
        new = tuple(step(old[pred[j]], old[j]) if j in pred else S(a, t, old[j])
                    for j in vertices)
        record = new, tuple(old[j] for j in sorted(saved))
        if first is None:
            first = old, record
        else:
            assert old != first[0] and record == first[1]


def graphs():
    yes = no = acyclic = 0
    for edges in subsets(possible_edges):
        before = [{k for k, v in edges if v == j} for j in vertices]
        for saved in subsets(vertices):
            ring = missed_cycle(edges, saved)
            order = source_order(before, saved)
            assert (ring is None) == (order is not None)
            if order is not None:
                positive(before, saved, order)
                yes += 1
                if not saved:
                    acyclic += 1
            else:
                negative(edges, saved, ring)
                no += 1
    assert yes + no == 64*8 and acyclic == 25
    print(f"64 directed loop-free graphs on three vertices, {acyclic} acyclic.")
    print(f"{yes} sufficient coordinate sets checked on 64 starts each.")
    print(f"{no} insufficient coordinate sets witnessed by four colliding starts each.")


def triple(p):
    x, y, z = p
    return S(y,z,x), S(x,z,y), S(x,y,z)


def balanced(p):
    x,y,z,w = p
    return S(z,w,x), S(z,w,y), S(x,y,z), S(x,y,w)


def four(p):
    x,y,z,w = p
    return S(y,z,x), S(x,z,y), S(x,w,z), S(x,z,w)


def unpair(u,v,c):
    # Inverse of the first two simultaneous outputs of the triple at fixed c.
    return triple((u,v,S(u,v,c)))[:2]


def first_inverse(p, x):
    # Undo the symmetric rule with only the original first register x.
    u,v,w,z = p
    if u == v:
        y = x
    elif w == z:
        y = v
    elif u == x:
        if w == x:
            y,d = unpair(v,z,x)
            return x,y,x,d
        assert z == x
        y,c = unpair(v,w,x)
        return x,y,c,x
    else:
        j = S(w,z,x)
        y = u if j == u else S(u,j,x)
    return x,y,S(x,y,w),S(x,y,z)


def write(c,m):
    # Fixed i,o,e used only by the extension with an extra register.
    i,o,e,_ = frame
    b = S(o,c,i)
    r = S(o,S(i,b,o),e)
    r = S(o,c,r)
    return S(i,b,S(e,r,m))


def lift(v):
    x,y,z,w,m = v
    r = write(z,m)
    return S(y,r,x),S(x,r,y),S(x,w,z),S(x,z,w),r


def undo(v):
    u,v,w,q,r = v
    x,y = unpair(u,v,r)
    z,d = unpair(w,q,x)
    return x,y,z,d,write(z,r)


def four_check():
    i,o,e,d = frame
    assert (S(o,e,i),S(i,e,o)) == (Q(1,2),Q(2))
    f = (i,Q(1,2),o,Q(2))
    assert balanced(f)==balanced(f[2:]+f[:2])==(e,d,e,d)
    for p in samples():
        x = S(i,p,o)
        assert len({x,p,i,o})==4
        assert (S(i,p,x),S(o,x,p)) == (o,i)
        if p in (e,d):
            continue
        other = S(e,d,p)
        start = p,S(other,e,p),other,S(p,e,other)
        assert len(set(start))==4 and not (set(start)&{e,d})
        assert balanced(start)==(e,d,e,d)
        assert first_inverse(balanced(start),p)==start
    print("Two raw controlled exchanges and the symmetric four-register family verified.")
    values = frame + (Q(2),Q(1,2))
    for p in product(values,repeat=3):
        assert triple(triple(p))==p
    for p in product(values,repeat=4):
        assert first_inverse(balanced(p),p[0])==p
        assert lift(p+(o,))==four(p)+(p[2],)
    for p in product(frame,repeat=5):
        assert undo(lift(p)) == p and lift(undo(p)) == p
    print("Triples: 216 involution checks. Four registers: 1296 recoveries and initialized lifts.")
    print("Five registers: both directions verified on 1024 states including nonblank memory.")


if __name__ == "__main__":
    four_check()
    pair_check()
    graphs()
