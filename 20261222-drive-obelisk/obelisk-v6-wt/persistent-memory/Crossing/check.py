"""Independent one-gate certificate on the first four points of a rational orbit.

Standard library only. No bounded search for constants. Use --json to emit
exact evidence, or run without arguments to compare with certificate.json.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

STARTS = (Q(1, 2), Q(-11, 2), Q(1199, 718), Q(130656229, 2726446322))
EXPECTED = {1: [1,2,3,4,6,8,12], 2: [1,2,4,5,8,10]}
WIRES = range(4)


def show(x):
    return "infinity" if x is None else str(x)


def quotient(p, q):
    assert p or q
    return p/q if q else None


def S(a, b, v):
    """Harmonic exchange in slope coordinates including skips and poles."""
    if a == b:
        return v
    if a is None or b is None:
        c = b if a is None else a
        return None if v is None else 2*c-v
    if v is None:
        return (a+b)/2
    return quotient((a+b)*v-2*a*b, 2*v-a-b)


def step(row):
    a,b,c,d = row
    return S(c,d,a), S(c,d,b), S(a,b,c), S(a,b,d)


def state(x):
    if x is None:
        return (None,Q(0),None,Q(0))
    return x, quotient(Q(-1),x), -x, quotient(Q(1),x)


def T(x):
    if x is None:
        return x
    return quotient(x*x*x-3*x, 1-3*x*x)


def records(n):
    rows = []
    for x in STARTS:
        row, r = state(x), x
        for _ in range(n):
            row, r = step(row), T(r)
            assert row == state(r)
        assert len(set(row)) == 4 and x not in row and None not in row
        rows.append(row)
    for j in WIRES:
        assert len({row[j] for row in rows}) == 4
    return rows


def chart(v, x, z):
    """The chart carrying v to zero and x to infinity."""
    assert v != x and None not in (v,x)
    return Q(-1) if z is None else quotient(z-v, x-z)


def unchart(v, x, t):
    return x if t is None else quotient(v+t*x,1+t)


def square_test(q):
    """Exhibit either a square root or the floor between adjacent squares."""
    value = q.numerator*q.denominator
    if value < 0:
        return {"value":show(q), "square":False, "reason":"negative"}
    r = isqrt(value)
    assert r*r <= value < (r+1)*(r+1)
    return {"value":show(q), "square":(r*r == value), "floor":str(r)}


def reject_pair(i, j, rows):
    """Prove impossibility on these two rows by eliminating all slot types."""
    x,y = STARTS[i],STARTS[j]
    p,q = rows[i],rows[j]
    assert x != y and x not in p and y not in q
    # Three live slots, including repetitions. No change of coordinates.
    for a,b,c in product(WIRES,repeat=3):
        assert (S(p[a],p[b],p[c]), S(q[a],q[b],q[c])) != (x,y)
    # One constant and two live slots. Distinct wire labels give distinct
    # values on both rows. If repeated, a projection or constant results.
    for a,b in combinations(WIRES,2):
        assert S(p[a],p[b],x) != S(q[a],q[b],y)
    for a,b in product(WIRES,repeat=2):
        if a != b:
            assert S(p[b],x,p[a]) != S(q[b],y,q[a])
    # Two constants. All four choices of live input are examined separately.
    proof = []
    for a in WIRES:
        v = p[a]
        w = chart(v,x,q[a])
        t = chart(v,x,y)
        # These checks are specific to this certificate's excluded pairs.
        # The two images never cross or collide in these cases.
        assert None not in (w,t) and w and t and w != t
        assert t != w/2
        fixed = square_test(w*t)
        moving = square_test(9*w*w-8*w*t)
        assert not fixed["square"] and not moving["square"]
        proof.append({"wire":a,"w":show(w),"t":show(t),
                      "fixed":fixed,"moving":moving})
    return proof


def match_pair(i, j, rows):
    """Construct S(a, first wire, b) and test its complete success set."""
    x,y = STARTS[i],STARTS[j]
    v = rows[i][0]
    assert v == y
    w = chart(v,x,rows[j][0])
    assert w and w is not None
    a = unchart(v,x,3*w)
    b = unchart(v,x,3*w/2)
    outputs = [S(a,row[0],b) for row in rows]
    mask = sum(1 << k for k,ans in enumerate(outputs) if ans == STARTS[k])
    assert mask == (1<<i) + (1<<j)
    return {"mask":mask, "a":show(a), "b":show(b),
            "outputs":[show(v) for v in outputs]}


def cover(masks, size):
    full = (1<<size)-1
    masks = sorted({a & full for a in masks} - {0})
    for length in range(1,size+1):
        for choice in combinations(masks,length):
            a = 0
            for b in choice:
                a |= b
            if a == full:
                return list(choice)
    raise AssertionError("No cover")


def compute():
    assert all(T(a)==b for a,b in zip(STARTS,STARTS[1:]))
    assert S(Q(0),Q(0),None) is None
    assert S(None,Q(1),Q(-1))==Q(3) and S(Q(0),Q(2),Q(1)) is None
    result = {"starts":list(map(show,STARTS)),"horizons":{}}
    banks = {}
    for n in (1,2):
        rows = records(n)
        accepted, rejected = {}, {}
        masks = {1<<i for i in WIRES}
        for i,j in combinations(WIRES,2):
            key = str(i)+str(j)
            if j-i == n:
                accepted[key] = match_pair(i,j,rows)
                masks.add(accepted[key]["mask"])
            else:
                rejected[key] = reject_pair(i,j,rows)
        assert not any(all(str(a)+str(b) in accepted for a,b in combinations(tri,2))
                       for tri in combinations(WIRES,3))
        banks[n] = sorted(masks)
        assert banks[n] == EXPECTED[n]
        result["horizons"][str(n)] = {
            "records":[list(map(show,row)) for row in rows],
            "positive":accepted,"negative":rejected,"nonempty_masks":banks[n]}
    common = sorted({a & b for a in banks[1] for b in banks[2]}-{0})
    assert common==[1,2,4,8]
    result["persistent_nonempty_masks"] = common
    result["covers"] = {}
    for size in (3,4):
        covers = [cover(banks[1],size),cover(banks[2],size),cover(common,size)]
        labels = list(map(len,covers))
        bits = [(m-1).bit_length() for m in labels]
        assert labels==[2,2,size] and bits==[1,1,2]
        result["covers"][str(size)] = {"mask_covers":covers,"labels":labels,"bits":bits}
    return result


if __name__=="__main__":
    report = compute()
    if sys.argv[1:]==["--json"]:
        print(json.dumps(report,indent=2,sort_keys=True))
    elif sys.argv[1:]:
        raise SystemExit("Use check.py or check.py --json")
    else:
        assert report == json.loads(Path(__file__).with_name("certificate.json").read_text())
        print("Starts:",", ".join(report["starts"]))
        for n,details in report["horizons"].items():
            print("Horizon",n,"pairs",list(details["positive"]),"masks",details["nonempty_masks"])
        print("Persistent nonempty masks:",report["persistent_nonempty_masks"])
        for size,c in report["covers"].items():
            print(size,"starts. Labels",c["labels"],"bits",c["bits"])
        print("All exact comparisons and saved certificate passed.")
