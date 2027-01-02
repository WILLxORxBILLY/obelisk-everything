"""Independent checks of quadratic selection and of peer inputs. No archive code."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import combinations
from json import loads
from math import prod
from pathlib import Path
from re import findall
from subprocess import check_output
assert __debug__


def passage(key):
    pin, = (p for p in loads(Path("pins.json").read_bytes()) if p["key"] == key)
    blob = check_output(["git", "--no-lazy-fetch", "--no-replace-objects", "cat-file",
                         "blob", pin["commit"] + ":" + pin["path"]]).decode()
    return "\n".join(blob.splitlines()[pin["first"]-1:pin["last"]])


# Dynamic maximum of E|h−mu|. k is current affine dimension, 2t is polar
# rank, s is the sign of the current mean, r is remaining depth.
@cache
def best(m, k, t, s, r):
    a = k-2*t
    assert a >= 0 and (a or s)
    if r == 0:
        return abs(F(s, 2**t)-F(1, 2**m))
    def children(u, v, w):
        return (best(m, k-1, u, v, r-1)+best(m, k-1, u, w, r-1))/2
    options = []
    if t:
        options.append(children(t-1, s, 0))
    if a and (s or a > 1):
        options.append(children(t, s, s))
    if a and not s:
        options.append(children(t, -1, 1))
    return max(options)


for m in range(1, 17):
    mu = F(1, 2**m)
    law = [best(m, 2*m, m, 1, r)/(2+2*mu) for r in range(2*m+1)]
    assert law == [0]+[F(2**r, 4*(2**m+1)) for r in range(1, m+1)]+[(1-mu)/2]*m
    if m == 4:
        print('J8 adaptive optima', *law[:6])
print('Dynamic cell maxima for every depth, m = 1 through 16 PASS')


def numbers(txt):
    return tuple(int(x) for x in findall(r'\d+', txt))


def dot(x, y):
    return (x & y).bit_count() % 2


def xor_basis(basis, label):
    x = 0
    for i, b in enumerate(basis):
        if label >> i & 1:
            x ^= b
    return x


def variation(output, target):
    assert len(output) == len(target) == 256
    total = Counter(output)
    accepted = Counter(x for x, q in zip(output, target) if q == 0)
    assert sum(accepted.values()) == 136
    return sum(abs(F(accepted[x],136)-F(n,256)) for x,n in total.items())/2


V = range(256)
charts = loads(Path('../../reference/data/plan.json').read_text())['B']
assert tuple(charts[0]) == numbers(findall(r'J = \[([\d, ]+)\]', passage('arf'))[0])
spread = loads(Path('../../matching/data/spread.json').read_text())['panels']
for chart, rows in zip('EU', charts):
    bx = [xor_basis(rows, x) for x in V]
    assert set(bx) == set(V)
    q0 = [sum(dot(row & ((1 << i)-1), x) for i, row in enumerate(rows)
              if x >> i & 1) % 2 for x in V]
    q = [q0[x] ^ dot(255,x) for x in V]
    assert all(q[x^y] == q[x] ^ q[y] ^ dot(bx[x],y) for x in V for y in V)
    assert set(x for x in V if q[x] == 0) == {0, *sum(spread[chart], [])}
    if chart == 'E':
        qE = q
        sums = [sum((-1)**(q0[x]^dot(c,x)) for x in V) for c in V]
        assert all(sums[c] == 16*(-1)**q0[c] for c in V)
        assert all(sum(q0[x^y] != q0[x] for x in V) == 128 for y in V if y)
        print('J8 Arf census', sorted(Counter(sums).items()), 'all 255 translations PASS')
    # Use each ordered pair of XI panels as complementary coordinate spaces.
    def basis(rows):
        return next(b for b in combinations(rows,4)
                    if len({xor_basis(b,j) for j in range(16)}) == 16)
    for L in spread[chart]:
        a = basis(L)
        u = [sum(dot(bx[x],y) << i for i,y in enumerate(a)) for x in V]
        assert variation(u,q) == F(15,272)
        for R in spread[chart]:
            if L == R:
                continue
            dual = [next(y for y in R if u[y] == 1 << j) for j in range(4)]
            v = [sum(dot(bx[x],y) << i for i,y in enumerate(dual)) for x in V]
            assert all(q[x] == dot(u[x],v[x]) for x in V)
            for r in range(1,6):
                def record(x):
                    prefix = u[x] & ((1 << (r-1))-1)
                    bit = dot(prefix,v[x]) if prefix else u[x] >> (r-1) & 1
                    return prefix,bit
                records = list(map(record,V))
                assert variation(records,q) == (F(2**r,68) if r<=4 else F(15,32))
                counts = Counter(zip(records,q))
                score = sum(max(counts[x,0],counts[x,1]) for x in set(records))
                assert F(score,256) == F(1,2)+F(2**(r-1),32)
                if r == 5:
                    assert all(q[x] == records[x][1] for x in V)
            for t, tv in enumerate([F(15,272), F(21,272), F(15,136)]):
                panel = list(a[:4-t])+dual[:t]
                assert variation([tuple(dot(bx[x],z) for z in panel) for x in V],q)==tv
    print(chart,'72 ordered complementary panel pairs, adaptive tree and fixed witnesses PASS')

# Reconstruct the E8 root orbit, charged grades, word signs and index.
assert prod(2**(2*i-2)-(-1)**i * 2**(i-1) for i in range(1,5)) == 4480
phi = numbers(findall(r'Φ=\(([\d,]+)\)',passage('lift'))[0])
edges = [(int(i),int(j)) for i,j in findall(r'([0-7])([0-7])',passage('lift').split('edges ')[1].split(', zero')[0])]
I = tuple(tuple(int(i==j) for j in range(8)) for i in range(8))
def grade(r):
    return xor_basis(phi,sum((v % 2) << i for i,v in enumerate(r)))
def form(r,s):
    return 2*sum(u*v for u,v in zip(r,s))-sum(r[i]*s[j]+r[j]*s[i] for i,j in edges)
def reflect(x,r):
    k = form(x,r)
    return tuple(a-k*b for a,b in zip(x,r))
def neg(x):
    return tuple(-v for v in x)
def index(A):
    if not A:
        return 1
    return sum((-1)**i*x*index(tuple(row[:i]+row[i+1:] for row in A[1:]))
               for i,x in enumerate(A[0]) if x)
assert len(edges)==7 and len({xor_basis(phi,i) for i in V})==256
assert all(qE[grade(r)] == form(r,r)//2%2 for r in
           [tuple(x>>i&1 for i in range(8)) for x in V])
roots, todo = set(I), list(I)
while todo:
    r = todo.pop()
    for s in I:
        t = reflect(r,s)
        if t not in roots:
            roots.add(t)
            todo.append(t)
bygrade = {grade(r): r for r in roots if next(x for x in r if x)>0}
assert len(roots)==240 and set(bygrade)=={x for x in V if qE[x]}
assert all(neg(r) in roots and form(r,r)==2 for r in roots)
def action(word):
    T = I
    for g in word:
        T = tuple(reflect(x,bygrade[g]) for x in T)
    return T
def negative(T):
    return tuple(map(neg,T))
original = [1<<i for i in range(8)]
a,b,c,d,loop = [numbers(line.split('|')[2]) for line in passage('words').splitlines()
                if line.startswith('|') and line.count(',')>=7]
assert action(a)==negative(action(b))==negative(action(original))
assert action(c)==negative(action(d))
assert action(loop)==action(original*3)==negative(I)
assert action(a*3)==I
indices = [abs(index(tuple(bygrade[x] for x in w))) for w in [original,a,b,c,d]]
assert indices == [1,9,1,9,1]
print('Orientation count 4480, 240 integral roots, four scalar words, −I loop, indices', indices,'PASS')

# Choi matrices and exact trace distances for k-level uniform Schmidt inputs.
# A signed permutation contributes one nonzero element per column.
for d in [2,4,8,16]:
    gram = [Counter(),Counter()]
    for i in range(d):
        for j in range(d):
            line = [((x^j)*d+x,(-1)**dot(x^j,i)) for x in range(d)]
            for x,u in line:
                for y,v in line:
                    gram[dot(j,i)][x,y] += u*v
    for sign, matrix in zip([1,-1], gram):
        for x in range(d*d):
            swap = (x%d)*d+x//d
            for y in range(d*d):
                assert 2*matrix[x,y] == d*((x==y)+sign*(swap==y))
    for k in range(1,d+1):
        sym, skew, free = k*(k+1)//2, k*(k-1)//2, (d-k)*k
        eig = F(1,k*(d+1))
        reset = F(1,k*d)
        trace = sym*(2*eig-reset)-skew*reset+free*(eig-reset)
        assert trace == 0 and 2*eig>reset>eig
        tv = sym*(2*eig-reset)
        assert tv == F((k+1)*(d-1), 2*d*(d+1))
        assert tv/F(d-1,2*d) == F(k+1,d+1)
    print('d =',d,'both charge-selective Choi matrices and every spectator rank PASS')
