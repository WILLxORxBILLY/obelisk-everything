"""Equal available-act counts, opposite intrinsic bits. Run python3 -IB equal.py."""
from collections import Counter, defaultdict
from functools import reduce
from itertools import combinations, product
from operator import xor

SITES = range(8)
PAIRS = list(combinations(SITES, 2))
EDGES = [1 << i | 1 << j for i,j in PAIRS]
JOINT = list(product(EDGES, repeat=2))


def parse(s):
    return tuple(1 << int(i) | 1 << int(j) for i,j in s.split())


def hit(x,y):
    return (x & y).bit_count() == 1


def contacts(xs):
    return sum(hit(x,y) for x,y in combinations(xs,2))


def check_list(xs,bit):
    assert all(x in EDGES for x in xs)
    assert reduce(xor,xs) == 255*bit
    seen = {xs[0]}
    for _ in xs:
        seen |= {x for x in xs if any(hit(x,y) for y in seen)}
    assert set(xs) == seen


def tiny(left,right):
    l,r = parse(left),parse(right)
    for xs,bit in ((l,1),(r,0)):
        check_list(xs,bit)
        assert hit(*xs[-2:])
    assert len(l)==len(r) and contacts(l)==contacts(r)
    if len(l)==8:
        assert len(set(l))==len(set(r))==8
    def degrees(xs):
        a,b = xs[-2:]
        return [sum(hit(x,y) for y in xs) for x in (a,b,a^b)]
    assert degrees(l)==degrees(r)
    print(len(l),"roles, initial positive unordered pairs",contacts(l),"triangle degrees",degrees(l))


L = parse("04 05 06 07 12 13 14 15 16 17 23 24 25 26 27 34 35 36 37 56 57 67")
R = parse("04 23 06 07 27 12 67 15 05 17 13 24 57 26 36 34 35 03 47 56 14 37")
A = parse("01 45 02 46 03 47")
B = parse("01 45 02 46 25 16")
START = list(zip(L,R,strict=True))
N = len(START)
SLOTS = list(combinations(range(N),2))
TABLES = [sum(int(hit(xs[i],xs[j]))<<k for k,(i,j) in enumerate(SLOTS)) for xs in (L,R)]
# Every ordered positive decomposition of an edge x is (a,a XOR x).
DECOMP = {x:[(a,a^x) for a in EDGES if hit(x,a)] for x in EDGES}


def ways(counts,z):
    x,y = z
    return sum(counts[a,c]*counts[b,d] for (a,b),(c,d) in product(DECOMP[x],DECOMP[y]))


def block(g):
    assert sorted(g)==list(SITES)
    return [(x,1 << g[i] | 1 << g[j]) for x,(i,j) in zip(EDGES,PAIRS,strict=True)]


def bootstrap():
    check_list(L,0)
    check_list(R,1)
    assert set(L+A)==set(R+B)==set(EDGES)
    assert contacts(L)==contacts(R)==102
    print(N,"roles, initial positive unordered pairs",contacts(L),"bits 0 1")
    counts = Counter(START)
    outputs = []

    def add(z):
        assert ways(counts,z) > counts[z]
        outputs.append(z)
        counts[z]+=1

    for z in reversed(list(zip(A,B,strict=True))):
        add(z)
    perms = [list(SITES)] + [[j if h==i else i if h==j else h for h in SITES] for i,j in PAIRS]
    order = [0,3,4,5,6,*range(8,29),1,2,7]
    assert sorted(order)==list(range(29))
    for index in order:
        todo = set(block(perms[index]))
        while todo:
            old = len(todo)
            for z in sorted(todo):
                if ways(counts,z)>counts[z]:
                    add(z)
                    todo.remove(z)
            assert len(todo)<old
    assert len(outputs)==818 and len(counts)==371 and max(counts.values())==18
    assert all(counts[x,y] for x,y in JOINT if x&y)
    assert all(sum(counts[z] for z in JOINT if z[j]==x)==30 for j in (0,1) for x in EDGES)
    gap = min(ways(counts,z)-counts[z] for z in JOINT)
    assert gap==24
    print("818 acts, 371 joint values, each marginal multiplicity 30, min W-N",gap)
    return outputs


def multiply(a,x):
    # Binary polynomial multiplication modulo X^3 + X + 1.
    u=0
    while x:
        if x&1:
            u^=a
        x>>=1
        a=(a<<1)^(11 if a&4 else 0)
    return u


def round_outputs():
    out = [z for a in range(1,8) for b in SITES
           for z in block([multiply(a,x)^b for x in SITES])]
    assert Counter(out)==Counter({z:2 for z in JOINT})
    assert all(len(DECOMP[x])==12 for x in EDGES)
    print("56 permutation blocks per round, 1568 acts, each of 784 joint values twice")
    return out


def equation(v,w):
    # Pack upper triangular coefficients in lexicographic slot order.
    row=0
    for i in range(N):
        u = (w if (v>>i)&1 else 0) ^ (v if (w>>i)&1 else 0)
        row |= (u>>(i+1)) << (i*(2*N-i-1)//2)
    return row


def increase(basis,q):
    while q:
        k=q.bit_length()
        if k not in basis:
            basis[k]=q
            return True
        q^=basis[k]
    return False


def choose(z,indices,used,vectors,basis):
    # Prefer an independent equation from the first fresh pair per decomposition.
    # If none contributes, the first fresh pair works.
    x,y=z
    pick=None
    for (a,b),(c,d) in product(DECOMP[x],DECOMP[y]):
        pair=next(((i,j) for i in indices[a,c] for j in indices[b,d] if (i,j) not in used),None)
        if pair is None:
            continue
        if pick is None:
            pick=pair
        i,j=pair
        if len(basis)==230 or increase(basis,equation(vectors[i],vectors[j])):
            return pair
    assert pick is not None
    return pick


def replay(outputs):
    indices=defaultdict(list)
    for i,z in enumerate(START):
        indices[z].append(i)
    values = START.copy()
    vectors = [1<<i for i in range(N)]
    basis,used = {},set()
    totals = [contacts(L),contacts(R)]
    full = None
    for k,z in enumerate(outputs,1):
        i,j=choose(z,indices,used,vectors,basis)
        assert (i,j) not in used and i<len(values) and j<len(values)
        used.add((i,j))
        v,w = vectors[i],vectors[j]
        q = sum((((v>>a & w>>b) ^ (v>>b & w>>a))&1)<<h for h,(a,b) in enumerate(SLOTS))
        assert q==equation(v,w) and all((q&t).bit_count()%2 for t in TABLES)
        for t in (0,1):
            a,b=values[i][t],values[j][t]
            assert hit(a,b) and a^b==z[t]
            totals[t]+=sum(hit(z[t],p[t]) for p in values)
        assert totals[0]==totals[1]
        indices[z].append(len(values))
        values.append(z)
        vectors.append(v^w)
        if full is None and len(basis)==230:
            full=k
    assert full==852 and len(SLOTS)==231 and TABLES[0]!=TABLES[1]
    print("Rank 230 of 231 reached at act",full,"on this prefix. Exactly two possible tables.")
    print("Checked",len(used),"fresh ordered acts. Same ready counts after every step. Final count",
          2*totals[0]-len(used))


if __name__=="__main__":
    tiny("47 04 05 46 23 03 13","04 23 17 12 07 03 04")
    tiny("27 37 56 34 04 14 57 35","16 35 25 14 37 27 56 45")
    replay(bootstrap()+round_outputs())
    print("PASS")
