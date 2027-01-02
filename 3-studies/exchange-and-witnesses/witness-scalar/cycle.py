"""Exhaust the permutation roots on two and eight witnesses."""
from itertools import permutations, product


def bit(u, v):
    return bin((((u & 10) >> 1) | ((u & 5) << 1)) & v).count("1") % 2


def check(space, d):
    F = tuple(t for t in space if bit(d, t))
    P = [u for u in space if not bit(d, u)]
    roots = set()
    for seq in permutations(F):
        r = dict(zip(F, seq))
        if not all(r[r[t]] == t ^ d for t in F):
            continue
        roots.add(seq)
        for t in F:
            orbit = (t, r[t], r[r[t]], r[r[r[t]]])
            assert len(set(orbit)) == 4
            assert bit(t, r[t]) != bit(r[t], r[r[t]])
            for p in space:
                vals = [bit(u, p) for u in orbit]
                windows = set(zip(vals, vals[1:] + vals[:1]))
                assert (len(windows) == 4) == bool(bit(d, p))
                if p in F:
                    g = [bit(u, p) - bit(u ^ d, p) for u in orbit]
                    assert all(abs(v) == 1 for v in g)
                    assert g[2:] == [-v for v in g[:2]]
    constructed = {tuple(t ^ a ^ (bit(t, b) * d) for t in F)
                   for a, b in product(P, repeat=2) if bit(a, b)}
    assert constructed == roots
    assert len(roots) == {2: 0, 8: 12}[len(F)]
    print(f"{len(F)} witnesses: {len(roots)} roots, formula realizes all")
    return roots


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so all assertions are checked.")
    check(range(4), 2)
    check(range(16), 8)
    d, a, b, p = 8, 2, 1, 4
    r = {t: t ^ a ^ (bit(t, b) * d) for t in range(16) if bit(d, t)}
    t = p
    for j in range(4):
        print(f"{t:04b} -> {r[t]:04b}   probe {p:04b} reads {bit(t,p)}{bit(r[t],p)}")
        t = r[t]
    assert t == p
    print("PASS")
