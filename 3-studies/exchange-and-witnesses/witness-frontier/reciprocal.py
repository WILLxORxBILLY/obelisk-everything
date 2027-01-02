"""Maximal signed Weyl menus with a self-inverse representative for XZ.

Work on E with an alternating form pairing consecutive bits. A label
(u,v) stands for the two signs of the shift u with control v.
"""
from itertools import product

def B(x,y):
    return bin((((x >> 1) & y) ^ ((y >> 1) & x)) & 0x55555555).count("1") % 2


def omega(s,t):
    return B(s[0],t[1]) ^ B(t[0],s[1])


def check(m):
    assert 2 <= m <= 32 and m % 2 == 0
    a,b = 1,2
    e = range(1 << m)
    X,Z = (a,0),(0,b)
    roots = {(u,v) for u,v in product(e,repeat=2) if B(u,v)
             and not omega((u,v), X) and not omega((u,v), Z)}
    assert len(roots) == (2**(m-1)-1)*2**(m-2)
    # A diagonal Y has equal shift and control, after removing the sign.
    diagonal = {(u,v) for u,v in roots if u^a == v^b}
    assert diagonal == {(b^w,a^w) for w in e if not B(a,w) and not B(b,w)}
    fixed = set(roots)
    for w in e:
        if B(a,w) or B(b,w):
            continue
        flip = [x ^ (w*B(x,w)) for x in e]
        assert all(B(flip[x],flip[y]) == B(x,y) for x,y in product(e,repeat=2))
        assert {(flip[u],flip[v]) for u,v in roots} == roots
        fixed = {(u,v) for u,v in fixed if (flip[u],flip[v]) == (u,v)}
    assert fixed == {(b,a)}
    if m <= 6:
        labels = list(product(e,repeat=2))
        # Enumerate entire compatible hyperplanes, deduplicating their bit masks.
        masks = set()
        for u,v in roots:
            s = (u,v)
            plane = [t for t in labels if not omega(s,t)]
            masks.add(sum(1 << (p*len(e)+q) for p,q in plane))
            assert len(plane)*2 == len(labels) and {t[0] for t in plane} == set(e)
            Y = (u^a,v^b)
            assert Y in plane and B(*Y)==0
            assert all(omega(Y,t) == omega((a,b),t) for t in plane)
        assert len(masks) == len(roots)
    print(f"dim E={m}: {len(roots)} maximal menus, {len(diagonal)} diagonal lifts, {len(fixed)} invariant")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    for m in (2,4,6,8):
        check(m)
    print("PASS reciprocal pair and stabilizer counts")
