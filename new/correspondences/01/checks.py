"""Independent exact examples for B, S and M. Python 3.10+ standard library."""
from itertools import permutations, combinations, product
from math import comb, prod
from fractions import Fraction as F
from collections import Counter

if not __debug__:
    raise SystemExit("Assertions required")


def binary_basis(words):
    piv = {}
    for x in words:
        while x:
            i = x.bit_length()
            if i not in piv:
                piv[i] = x
                break
            x ^= piv[i]
    return list(piv.values())


def span(basis):
    s = [0]
    for x in basis:
        s += [a ^ x for a in s]
    return set(s)


def kernel(basis, fn):
    piv, zero = {}, []
    for x in basis:
        y = fn(x)
        while y:
            i = y.bit_length()
            if i not in piv:
                piv[i] = x, y
                break
            a, b = piv[i]
            x, y = x ^ a, y ^ b
        else:
            zero.append(x)
    return zero


def boundary(n):
    points = range(1 << n)
    probes = [s for s in points if 1 <= s.bit_count() <= 3]
    for s in probes:
        ids = [i for i in range(n) if s >> i & 1]
        i, j, k = ids[0], ids[min(1,len(ids)-1)], ids[-1]

        def c(x,y,z):
            return (x >> i) & (y >> j) & (z >> k) & 1

        for x, y, z, w in product(points, repeat=4):
            assert not c(y,z,w)^c(x^y,z,w)^c(x,y^z,w)^c(x,y,z^w)^c(x,y,z)
        assert all(c(x,x,x) == (x&s == s) for x in points)
    histogram = Counter()
    for code in range(1 << len(probes)):
        coeff = [s for i,s in enumerate(probes) if code >> i & 1]
        q = [sum(x&s == s for s in coeff)%2 for x in points]
        assert coeff == [s for s in probes if sum(q[x] for x in points if x&s==x)%2]
        basis = [1 << i for i in range(n)]
        for degree in (2,1,0):
            masks = [s for s in points if s.bit_count()==degree]

            def signature(v):
                return sum((sum(q[x]^q[x^v] for x in points if x&s==x)%2)<<i
                           for i,s in enumerate(masks))

            basis = kernel(basis,signature)
        assert span(basis) == {v for v in points if all(q[x]==q[x^v] for x in points)}
        states = len({tuple(q[x^v] for x in points) for v in points})
        assert states == 2**(n-len(basis))
        histogram[states] += 1
    print("B", n, "probes",len(probes),"states",sorted(histogram.items()))


def surface(n):
    pairs = list(combinations(range(n),2))
    V = range(1<<n)

    def cross(x,y):
        return sum(((x>>i)&(y>>j)&1)<<k for k,(i,j) in enumerate(pairs))

    def rank(a):
        rows = [0]*n
        for i,j in pairs:
            if a&1:
                rows[i] |= 1<<j
                rows[j] |= 1<<i
            a >>= 1
        return len(binary_basis(rows))

    wedges = {cross(x,y)^cross(y,x) for x,y in product(V,repeat=2)}
    front, seen, levels = {0}, set(), []
    while front:
        assert all(rank(x)==2*len(levels) for x in front)
        levels.append(len(front))
        seen |= front
        if len(seen)==1<<len(pairs):
            break
        front = {a^b for a in front for b in wedges}-seen
    assert len(seen)==1<<len(pairs)
    print("S",n,"minimum genus histogram",levels)
    if n==6:
        u,v,w = (1<<pairs.index(p) for p in ((0,1),(2,3),(4,5)))
        relations = [0,u,v^w,u^v^w]
        assert [rank(x) for x in relations]==[0,2,4,6]
        assert [len(binary_basis(x for x in relations if rank(x)<=2*g)) for g in range(4)]==[0,1,2,2]
        # Exhaustively optimize worst-case decision tree on four characters.
        def cost(pool):
            if len(pool)==1:
                return 0
            values = []
            for i,x in enumerate(relations[1:],1):
                halves = [[a for a in pool if (i&a).bit_count()%2==b] for b in range(2)]
                if all(halves):
                    values.append(rank(x)+1+max(map(cost, halves)))
            return min(values)
        assert cost(range(4))==8
        print("S4 independent tree optimum",cost(range(4)))


def exact_rank(rows):
    piv = {}
    for row in rows:
        v = {i:F(x) for i,x in enumerate(row) if x}
        while v:
            j = min(v)
            a = v[j]
            if j not in piv:
                piv[j] = {k:x/a for k,x in v.items()}
                break
            for k,x in piv[j].items():
                v[k] = v.get(k,0)-x*a
                if not v[k]:
                    del v[k]
    return len(piv)


def matching(n):
    I = range(n)
    pairs = list(combinations(I,2))
    perms = list(permutations(I))
    signs = {p:(-1)**sum(p[i]>p[j] for i,j in pairs) for p in perms}

    def swap(p,ij):
        i,j = ij
        q = list(p)
        q[i],q[j] = p[j],p[i]
        return tuple(q)

    triples, squares = [], []
    for p in perms:
        for tri in combinations(I,3):
            if sorted(p[i] for i in tri)==[p[i] for i in tri]:
                triples.append([signs[q] if all(q[i]==p[i] for i in I if i not in tri)
                                else 0 for q in perms])
        for s,t in combinations(pairs,2):
            if set(s)&set(t):
                continue
            a,b = swap(p,s),swap(p,t)
            if p<a and p<b:
                d = {p:1,a:-1,b:-1,swap(a,t):1}
                squares.append([d.get(q,0) for q in perms])
    r, h = exact_rank(triples),exact_rank(triples+squares)
    edge = exact_rank([[int(p[i]==j) for i,j in product(I,repeat=2)] for p in perms])
    assert len(perms)-r==comb(2*n,n)//(n+1)
    assert len(perms)-h==edge==1+(n-1)**2
    print("M",n,"character dimensions",len(perms)-r,edge,"residual",h-r)

    def hessian(weights,s):
        # Monomial differentiation, without using any block formula.
        point = [int(i==j) for i,j in product(I,repeat=2)]
        i,j = s
        point[n*i+j] = point[n*j+i] = 1
        point[n*j+j] = F(-weights[swap(tuple(I),s)],weights[tuple(I)])
        A = [[0]*(n*n) for _ in point]
        val = 0
        for p,c in weights.items():
            ids = [n*k+p[k] for k in I]
            val += c*prod(point[k] for k in ids)
            for a,b in permutations(ids,2):
                A[a][b] += c*prod(point[k] for k in ids if k!=a and k!=b)
        assert val==0
        return exact_rank(A)

    if n==3:
        for row in product([-1,1],repeat=6):
            weights = dict(zip(perms,row))
            for s in pairs:
                assert hessian(weights,s)==(6 if prod(row)==-1 else 8)
    if n>=4:
        ex = [int(set(p[:2])=={0,1}) for p in perms]
        def defect(row):
            return sum(x*y for x,y in zip(row,ex))
        assert not any(map(defect,triples)) and any(map(defect,squares))
        weights = {p:signs[p]*(1+x) for p,x in zip(perms,ex)}
        rank = hessian(weights,(0,2))
        assert rank==2*(n+n-3)
        dense = [sum((i+1)*(x+1) for i,x in enumerate(p))**2 for p in perms]
        def mixed(row):
            return sum(x*y for x,y in zip(row,dense))
        assert not any(map(mixed,triples)) and all(map(mixed,squares))
        dense_rank = hessian({p:signs[p]*(1<<x) for p,x in zip(perms,dense)},(0,2))
        assert dense_rank == 2*(n+comb(n-2,2))
        print("M dense",n,"failed squares",len(squares),"Hessian",dense_rank)
        print("M explicit",n,"failed squares",sum(bool(defect(x)) for x in squares),"Hessian",rank)


def panel(n):
    pairs = list(combinations(range(n),2))
    counts = [0,0,0]
    for p in permutations(range(n)):
        inv = [(i,j) for i,j in pairs if p[i]>p[j]]
        if any(j==k for i,j in inv for k,l in inv):
            counts[0] += 1
        elif any(len({i,j,k,l})==4 for i,j in inv for k,l in inv):
            counts[1] += 1
        else:
            counts[2] += 1
            assert not inv or set.intersection(*(set(a) for a in inv))
    assert sum(counts[1:])==comb(2*n,n)//(n+1)
    assert counts[2]==1+(n-1)**2
    print("M5",n,"triples / squares / free",counts)


for d in range(3,9):
    panel(d)
for d in [3,4]:
    boundary(d)
for d in [4,6]:
    surface(d)
for d in [3,4,5]:
    matching(d)

# E2. The twirl on k by r dimensions equals the desired channel
# on all D^2 matrix units. Track phases as exponents modulo 4.
k = r = 4
D = k*r
for i,j in product(range(D), repeat=2):
    a,b = divmod(i,r)
    c,d = divmod(j,r)
    raw = Counter()
    for z,u,v in product(range(4),repeat=3):
        power = (z*(a-c)+v*(b-d))%4
        raw[a*r+(b+u)%r,c*r+(d+u)%r,power%2] += 1 if power<2 else -1
    ideal = {(a*r+x,a*r+x,0):16 for x in range(r)} if i==j else {}
    assert {key:n for key,n in raw.items() if n}==ideal
for epsilon in [F(i,32) for i in range(25)]:
    p = [[(F(1,4)+(epsilon if j==i else -epsilon/3)) if i//4==j//4 else F(0)
          for j in range(16)] for i in range(16)]
    assert all(sum(row)==1 and min(row)>=0 for row in p)
    assert sum(max(column) for column in zip(*p))/16==F(1,4)+epsilon
print("E 256 matrix units / 64 unitaries / 25 perturbations",F(1,4),1-F(k,D*D))

# B6. Evaluate the six terms of the slant commutator for every basis monomial.
for t in range(1,15):
    ids = [i for i in range(4) if t>>i&1]
    i,j,k = ids[0],ids[min(1,len(ids)-1)],ids[-1]
    for a,x,y in product(range(16),repeat=3):
        u = sum((b>>i)&(c>>j)&(d>>k)&1 for b,c,d in permutations((a,x,y)))%2
        v = sum(z&t==t for z in (0,a,x,y,a^x,a^y,x^y,a^x^y))%2
        assert u==v
print("B6 all 57344 slant controls")
