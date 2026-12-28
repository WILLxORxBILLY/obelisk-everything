"""Independent linear and finite group checks for the two-reading classification."""
from itertools import combinations, permutations, product

V = tuple(range(6))
def edge(i, j):
    return (1 << i) ^ (1 << j)

E = tuple(edge(i, j) for i, j in combinations(V, 2))
A = tuple(e for e in E if e & 7 in (0, e))  # internal to the two triples
pairs = [(a,b) for a,b in permutations(E, 2) if a & b]
assert len(pairs) == 120 and len(A) == 6
C = {p: 2 << i for i,p in enumerate(pairs)}  # low bit is affine constant
order = [C[a,b] ^ C[b,a] ^ 1 for a,b in pairs if a < b]

def path(i,j,k,l):
    a,b,d = edge(i,j),edge(j,k),edge(k,l)
    return C[a,b] ^ C[a^b,d] ^ C[b,d] ^ C[a,b^d]

paths = [path(*p) for p in permutations(V,4)]

def move(x,z):
    return x ^ z if (x,z) in C else x

def test(a,b,z):
    return (C[a,b] ^ C.get((a^b,z),0) ^ C.get((a,z),0) ^
            C.get((b,z),0) ^ C[move(a,z),move(b,z)])

carry = {z:[test(a,b,z) for a,b in pairs] for z in E}

def turns(actors):
    return [q for z in actors for q in carry[z]]

def reduce_rows(rows):
    basis = {}
    for x in rows:
        while x:
            assert x != 1, "inconsistent"
            j = x.bit_length() - 1
            if j not in basis:
                basis[j] = x
                break
            x ^= basis[j]
    return basis

def dim(rows):
    return len(C) - len(reduce_rows(order + rows))

def bit(vector, row):
    return (vector & row).bit_count() % 2

def encode(c):
    return 1 | sum(C[p]*c[p] for p in pairs)

def ok(x, rows):
    return all(bit(x,r)==0 for r in rows)

def gauge():
    # Flips away from vertex 0 give all distinct changes of edge names.
    effects = [sum(C[a,b] for a,b in pairs if z in (a,b,a^b)) for z in E]
    def span(rows):
        s = {0}
        for r in rows:
            s |= {x^r for x in s}
        return s
    result = span([r for z,r in zip(E,effects,strict=True) if not z&1])
    assert len(result)==1024 and result==span(effects)
    return result

def path_model(colour):
    # Central sign is bit 5. Mask records an ordered subset of the five spokes.
    square = sum(1<<(i-1) for i in V[1:] if colour[i]==colour[0])
    def mul(x,y):
        u,v = x & 31,y & 31
        parity = (u & v & square).bit_count()
        for i in range(5):
            if u >> i & 1:
                parity += (v & ((1 << i)-1)).bit_count()
        return x ^ y ^ ((parity%2)<<5)

    def inv(x):
        return x ^ mul(x,x)

    g = [0,1,2,4,8,16]
    edges = {edge(i,j):mul(inv(g[i]),g[j]) for i,j in combinations(V,2)}
    q = {edge(i,j):int(colour[i]==colour[j]) for i,j in combinations(V,2)}
    c = {}
    for a,b in pairs:
        u,v = edges[a],edges[b]
        out = mul(u,v)^edges[a^b]
        assert out in (0,32)
        c[a,b] = out>>5
        for s,t in product((0,32),repeat=2):
            assert mul(u^s,v^t) == (edges[a^b]^s^t^out)
        assert mul(u,u)==32*q[a]
        assert mul(mul(v,u),u)==v^(32*q[a])
    x = encode(c)
    assert ok(x,order+paths)
    assert all(ok(x,carry[z])==bool(q[z]) for z in E)
    group = {0}
    while True:
        more = {mul(u,v) for u in group for v in g} - group
        if not more:
            break
        group.update(more)
    assert group==set(range(64))
    center = {u for u in group if all(mul(u,v)==mul(v,u) for v in group)}
    assert center=={0,32,31,63}
    readings = {u^s for u in edges.values() for s in (0,32)}
    assert len(readings)==30 and not readings & center
    k = min(sum(colour),6-sum(colour))
    assert mul(31,31) == 32*(1-k%2)
    for w in (31,63):
        if mul(w,w)==0:
            def project(u):
                return min(u,mul(u,w))
            assert len({project(u) for u in readings})==30
            assert len({project(u) for u in group})==32
            assert all(project(mul(u,v))==project(mul(project(u),project(v)))
                       for u in group for v in group)
        else:
            assert mul(w,w)==32
    return x,k,sum(q.values()),mul(31,31)>>5

def four(a,b):
    # Start with the increasing orientations as zero names.
    d = {}
    for i,j,k in permutations(V,3):
        x,y = edge(i,j),edge(j,k)
        change = (a if i<3 else b) if x not in A and y not in A else 0
        d[x,y] = (i>j) ^ (j>k) ^ (i>k) ^ change
    return encode(d)

def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    from collections import Counter
    dims = [dim(rows) for rows in ([],paths,turns(A),turns(A)+paths,turns(E))]
    assert dims==[60,15,12,11,10]
    print("Affine dimensions after reversal, paths, six turns, six plus paths, all turns:",dims)
    G = gauge()
    print("Distinct changes of names:",len(G))
    # Verify gauge generators preserve all the linear tests.
    tests = order+paths+turns(E)
    for z in E:
        dx = sum(C[a,b] for a,b in pairs if z in (a,b,a^b))
        assert all(bit(dx,r)==0 for r in tests)
    models = {}
    counts = Counter()
    for h in product((0,1),repeat=5):
        x,k,n,v = path_model((0,)+h)
        counts[k,n,v] += 1
        for dx in G:
            assert x^dx not in models
            models[x^dx] = h
    assert len(models)==1<<dims[1]
    assert counts=={(0,15,1):1,(1,10,0):6,(2,7,1):15,(3,6,0):10}
    print("Path models by (smaller block, carriers, volume square bit):",sorted(counts.items()))
    print(len(models),"distinct path tables exhaust the affine space.")
    axial = set()
    for a,b in product((0,1),repeat=2):
        x = four(a,b)
        assert ok(x,order+turns(A))
        assert ok(x,paths)==(a==b)
        assert bit(x,path(0,3,1,4))==a^b
        errors = sum(bit(x,r) for r in paths)
        actors = [z for z in E if ok(x,carry[z])]
        assert actors==list(E if (a,b)==(0,0) else A)
        for i,j,k in permutations(V,3):
            u,v = edge(i,j),edge(j,k)
            tick = bit(x,C[u,v]^C[u^v,v])
            assert tick==(1 if v in A else 1^(a if i<3 else b))
        orbit = {x^dx for dx in G}
        assert not axial & orbit
        assert all((t in models)==(a==b) for t in orbit)
        if a==b:
            assert models[x]==(0,0,a,a,a)
        axial.update(orbit)
        print(f"Case {a}{b}: {errors}/360 bad paths, {len(actors)} carriers, 1024 tables.")
    assert len(axial)==1<<dims[2] and len(axial.intersection(models))==1<<dims[3]
    print(len(axial),"distinct six-turn tables exhaust the affine space.")
    print("PASS")

if __name__=="__main__":
    main()
