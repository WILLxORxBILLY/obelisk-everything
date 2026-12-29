"""Support thresholds on the ten positions. Vectors are pairs of five-bit masks."""
from itertools import product, combinations
from pathlib import Path
from runpy import run_path

c=run_path(str(Path(__file__).resolve().parent/"certificate.py"))
edges, meet = set(c["ALL"]), c["hit"]
all_masks = range(32)
bits = int.bit_count


def plus(a,b):
    return a[0]^b[0], a[1]^b[1]


def base(a):
    return int(bits(a[0]) in (1,2,5))


def rival(a):
    return int(bits(a[1]) in (1,2,5))


def one(a):
    x,y=a
    return base(a) ^ ((x&1) & (bits(x>>1)^1))


def cross(a):
    x,y=a
    return base(a) ^ ((x&1) & bits(y))


def chart(start):
    positions = [(0,0)]
    for a in start:
        positions += [plus(a,z) for z in positions]
    assert len(set(positions))==len(positions)==1024
    return positions


def check_charge(start,coords,q):
    # Verify the unique charge including singleton terms on the entire formal space.
    assert all(q(v)==1 for v in start)
    pairs = [(i,j) for i,j in combinations(range(10),2) if q(plus(start[i],start[j]))]
    for n,z in enumerate(coords):
        assert (bits(n)+sum((n>>i)&(n>>j)&1 for i,j in pairs))%2==q(z)
    group={0}
    for _ in range(10):
        group.update(j for i,j in pairs if i in group)
        group.update(i for i,j in pairs if j in group)
    assert len(group)==10
    return pairs


def reach(start,q):
    # Both charges must remain one on every new positive product.
    items = start.copy()
    found = set(items)
    for i,u in enumerate(items):
        for v in items[:i]:
            z = plus(u,v)
            if z not in found and meet(u[0],v[0]) and q(z):
                items.append(z)
                found.add(z)
    return found


def test(start):
    coords=chart(start)
    original = check_charge(start,coords,base)
    full=set(product(edges,all_masks))
    for q,expected in [(base,480),(one,448),(cross,400),(rival,225)]:
        alt=check_charge(start,coords,q)
        assert (alt==original)==(q is base)
        S = reach(start,q)
        assert S<=full and len(S)==expected
        if q is rival:
            assert S==set(product(edges,repeat=2))
        else:
            assert S=={v for v in full if q(v)}
        assert len({x for x,_ in S})==(14 if q is one else 15)
        pairs = [(u,v) for u,v in product(full,repeat=2) if meet(u[0],v[0])]
        assert len(pairs)==480*256
        miss=sum(not(q(u)^q(v)^q(plus(u,v))) for u,v in pairs)
        if q is rival:
            assert miss*32==17*len(pairs)
        print(f"{q.__name__:6}  tables differ on {len(set(alt)^set(original)):2} entries, "
              f"shared parities {len(S)}, violated positive equations {miss}/{len(pairs)}")


if __name__=="__main__":
    # Weights of nonzero affine functions restricted to the fifteen edges.
    w=sorted({sum(((bits(x&t)^b)&1) for x in edges)
              for t,b in product(all_masks,(0,1)) if t or b})
    assert min(w)==5
    print("nonzero affine weights on the 15 edges",w)
    for side,start in [("L",c["START"]),("R",[(b,a) for a,b in c["START"]])]:
        print("True side",side)
        test(start)
    print("PASS")
