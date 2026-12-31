"""Two explicit scalar transcript encoders. Standard library, no SAT dependency."""
from itertools import combinations, product
from pathlib import Path
from math import comb
from hashlib import sha256
import json, sys

root = Path(__file__).resolve().parent
P = dict(a=(0,1,2), b=(0,1,3), c=(0,2,3), d=(1,2,3),
         x=(0,2,4), y=(0,3,4), w=(0,1,4))


def parity(x):
    return x.bit_count() % 2


def cubic(rows, axes):
    i,j,k = axes
    return parity(rows[i] & rows[j] & rows[k])


def read(rows, p):
    return cubic(rows, P[p])


def frames(r):
    # Sort the columns, never the observed coordinates.
    def rec(cols, pool):
        if len(cols) == r:
            yield [sum(((v >> i) & 1) << j for j,v in enumerate(cols)) for i in range(r)]
        for i,v in enumerate(pool):
            yield from rec(cols+[v], [u for u in pool[i+1:] if not parity(u & v)])
    return rec([], [i for i in range(1,1<<r) if parity(i)])


def assert_orthogonal(rows):
    for i,u in enumerate(rows):
        assert parity(u) == 1
        assert all(not parity(u & v) for v in rows[:i])


def local_control():
    cubes = {}
    for r,want in enumerate([1,1,1,1,2,6]):
        cube = set()
        for rows in frames(r):
            assert_orthogonal(rows)
            cube.add(tuple(cubic(rows, q) for q in combinations(range(r),3)))
            if r == 5:
                key = sum(read(rows, p)<<i for i,p in enumerate("abcd"))
                assert key not in cubes
                cubes[key] = {p:read(rows,p) for p in P}
        assert len(cube) == want
    assert sorted(cubes) == [0,1,2,4,8,15]
    for cell in cubes.values():
        a,b,c,d,x,y,w = cell.values()
        assert (x,y,w) == (a^c,b^c,a^b)
        if not d:
            assert c == x*y and w == (x^y)
    assert {(v["x"],v["y"]) for v in cubes.values() if not v["d"]} == set(product(range(2),repeat=2))
    return cubes


def layout(n,F):
    """Equations of arity one (pin zero) or two (equality), then the lone test."""
    assert n >= 0 and all(len(cl)==3 and all(1 <= abs(l) <= n for l in cl) for cl in F)
    B = 1+n+2*len(F)
    probes = [((i,"d"),) for i in range(B)] + [((0,"y"),)]
    for i in range(1,n+1):
        probes += [((i,"a"),), ((i,"y"),(0,"x"))]
    for j,cl in enumerate(F):
        u,v,w = [(abs(t), "w" if t>0 else "x") for t in cl]
        p = 1+n+2*j
        q = p+1
        probes += [((p,"x"),u), ((p,"y"),v), ((q,"x"),(p,"c")), ((q,"y"),w), ((q,"c"),)]
    assert len(probes) == 2+3*n+7*len(F)
    return B, probes, ((0,"x"),)


def masks(eq):
    assert len(set(i for i,_ in eq)) == len(eq)
    return tuple(sum(1 << (5*i+P[p][t]) for i,p in eq) for t in range(3))


def combine(rows, word):
    ans = 0
    while word:
        bit = word & -word
        ans ^= rows[bit.bit_length()-1]
        word ^= bit
    return ans


def scalar(rows, probe):
    a,b,c = (combine(rows,t) for t in probe)
    return parity(a&b&c)


def local_frame(code, dimension):
    # Complement four coordinates on each activated cell. No ancillary action.
    rows = [1<<i for i in range(dimension)]
    for cell,k in enumerate(code):
        if k:
            mask = sum(1 << (5*cell+i) for i in (*P["abc"[k.bit_length()-1]],4))
            for i in range(5*cell,5*cell+5):
                if mask >> i & 1:
                    rows[i] ^= mask
    assert_orthogonal(rows)
    return rows


def reduced_models(cubes, n, F, B, probes):
    # Complete enumeration of local states after the B diagonal-in-quotient pins.
    active = sorted(k for k,v in cubes.items() if not v["d"])
    assert active == [0,1,2,4]
    models = []
    for code in product(active, repeat=B):
        if all(sum(cubes[code[i]][p] for i,p in eq)%2==0 for eq in probes[B:]):
            models.append(code)
    def decode(code):
        return tuple(cubes[v]["x"] for v in code[:n+1])
    expected = [(0,)*(n+1)] + [(1,)+a for a in product((0,1), repeat=n)
        if all(any(a[abs(l)-1]==(l>0) for l in cl) for cl in F)]
    assert sorted(map(decode, models)) == expected
    assert models[0] == (0,)*B
    return models, expected


def complete(rows, d):
    """Complete by splitting one odd vector other than the characteristic vector."""
    assert_orthogonal(rows)
    def project(v, basis):
        for b in basis:
            if parity(v & b):
                v ^= b
        return v
    residual = [project(1<<i, rows) for i in range(d)]
    z = project((1<<d)-1, rows)
    assert z
    while len(rows)<d:
        odd = next(t for t in residual if parity(t))
        if odd==z and len(rows)+1<d:
            v = next(t for t in residual if t and t!=z)
            odd = v if parity(v) else odd^v
        assert parity(odd)
        rows.append(odd)
        residual = [project(t, [odd]) for t in residual]
        z ^= odd
    assert_orthogonal(rows)
    return rows


def dilation(B, all_eq):
    legs = [a for eq in all_eq for a in masks(eq)]
    L = len(legs)
    z = 1 << (5*B+3*L)
    d = z.bit_length()
    units = [31<<(5*i) for i in range(B)]
    u = [7<<(5*B+3*j) for j in range(L)]
    p = [3<<(5*B+3*j) for j in range(L)]
    q = [6<<(5*B+3*j) for j in range(L)]
    axes = units+u+([1<<d] if d%2 else [])
    d += d%2
    h = len(axes)
    even = []
    deflated = []
    for j,a in enumerate(legs):
        v = a
        for b in units:
            if parity(a&b):
                v ^= b
        c = p[j]
        for k,w in enumerate(even):
            if not parity(v&w):
                c ^= q[k]
        even.append(v)
        deflated.append(v^c^z)
    rows = complete(axes+deflated, d)
    pins = [tuple(range(j,j+3)) for j in range(h,h+L,3)]
    assert len(pins)==len(all_eq)
    return rows,h,pins


def gamma(x):
    assert x>=1
    return "0"*(x.bit_length()-1)+bin(x)[2:]


def bits(x,k):
    return format(x, "0%db"%k)


def pack(d,n,k,pins,test,rows=None):
    """Hash logical ASCII bit streams, not a JSON dump or an assumed free chart."""
    header = gamma(d)+gamma(n+1)
    digest = sha256(header.encode())
    cnt = one = 0
    for probe,reply in pins:
        one += reply
        cnt += 1
        digest.update(("".join(bits(i,k) for i in probe)+str(reply)).encode())
    assert cnt==n
    digest.update("".join(bits(i,k) for i in test).encode())
    if rows is not None:
        assert len(rows)==d
        digest.update("".join(bits(i,d) for i in rows).encode())
    return dict(d=d, probes=n, ones=one, test=test,
                bits=len(header)+(3*k+1)*n+3*k+(d*d if rows is not None else 0),
                sha256=digest.hexdigest())


def direct(B,probes,test,models):
    d = 5*B+B%2
    n = comb(d,3)-10*B+len(probes)
    frames_ = [local_frame(code,d) for code in models]
    def pins():
        for i,j,k in combinations(range(d),3):
            if i//5!=k//5:
                assert all(cubic(rows,(i,j,k))==0 for rows in frames_)
                yield (1<<i,1<<j,1<<k),0
        for eq in probes:
            q = masks(eq)
            assert all(scalar(rows,q)==0 for rows in frames_)
            yield q,0
    assert [scalar(rows,masks(test)) for rows in frames_]==[0]+[1]*(len(models)-1)
    return pack(d,n,d,pins(),masks(test))


def basis(B,probes,test,models):
    rows,h,queries = dilation(B,probes+[test])
    d = len(rows)
    n = comb(d,3)-comb(d-h,3)+len(probes)
    comp = []
    # Compare on all actual models and deliberate single-cell perturbations.
    controls = [(0,)*j+(v,)+(0,)*(B-j-1) for j in range(B) for v in (1,2,4)]
    for code in models+controls:
        local = local_frame(code,d)
        current = [combine(local,w) for w in rows]
        assert_orthogonal(current)
        for q,eq in zip(queries,probes+[test]):
            assert cubic(current,q)^cubic(rows,q)==scalar(local,masks(eq))
        if len(comp)<len(models):
            comp.append(current)
    def pins():
        for q in combinations(range(d),3):
            if q[0]>=h:
                break
            y = cubic(rows,q)
            assert all(cubic(t,q)==y for t in comp[1:])
            yield q,y
        for q in queries[:-1]:
            y = cubic(rows,q)
            assert all(cubic(t,q)==y for t in comp[1:])
            yield q,y
    out = pack(d,n,(d-1).bit_length(),pins(),queries[-1],rows)
    out.update(axes=h, projectionPins=n-len(probes),
               continuation=[cubic(t,queries[-1]) for t in comp],
               legs=[list(q) for q in queries], answers=[cubic(rows,q) for q in queries[:-1]])
    assert [c ^ out["continuation"][0] for c in out["continuation"]] == [0]+[1]*(len(models)-1)
    return out


def fixture(cubes,n,F,full=True):
    B,probes,test = layout(n,F)
    models, decoded = reduced_models(cubes,n,F,B,probes)
    record = dict(variables=n, clauses=F, cells=B, equations=probes, target=test,
                  models=models, switchAndInput=decoded, direct=direct(B,probes,test,models))
    if full:
        record["basis"] = basis(B,probes,test,models)
    return record


def main():
    cubes = local_control()
    records = [fixture(cubes,*f) for f in (
        (1,[(1,1,1)]),
        (1,[(1,1,1),(-1,-1,-1)]),
        (2,[(1,-2,1)]))]
    controls = 0
    for a in product((-2,-1,1,2),repeat=3):
        B,probes,test = layout(2,[a])
        reduced_models(cubes,2,[a],B,probes)
        controls+=1
    result = dict(cells=cubes, ports=P, cases=records, otherSingleClauses=controls)
    data = json.dumps(result,indent=2)+"\n"
    dest = root/"switch.json"
    if sys.argv[1:]==["--write"]:
        dest.write_text(data)
    assert dest.read_text()==data
    print("Independent orthogonal frame enumeration through dimension 5, six gate candidates, four after pin")
    for rec in records:
        print("n",rec["variables"],"m",len(rec["clauses"]),"B",rec["cells"],"J",len(rec["equations"]),
              "extensions",len(rec["models"]))
        for kind in ("direct","basis"):
            o = rec[kind]
            print(kind,o["d"],"coordinates",o["probes"],"probes",o["bits"],"bits",o["sha256"])
    print(controls,"other exhaustive signed one-clause layouts with two variables. PASS")

if __name__=="__main__":
    main()
