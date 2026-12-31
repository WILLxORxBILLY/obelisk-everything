"""Report 11. Exact rank-based sampler controls, with separate exhaustive audits."""
from collections import Counter
from itertools import product
from pathlib import Path
import json
import sys

here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / 'replace'))
from examples import Bank, bits, gamma, parse, sizes


def multiplicity(cols, target):
    """Number of choices of column coefficients giving the specified target."""
    piv = {}
    for v in cols:
        while v:
            j = v.bit_length()
            if j not in piv:
                piv[j] = v
                break
            v ^= piv[j]
    while target:
        j = target.bit_length()
        if j not in piv:
            return 0
        target ^= piv[j]
    return 1 << (len(cols) - len(piv))


def score(flats, prefix, skip=0):
    """Sum of the triple score over the completions of prefix."""
    value = 0
    for (a, u), (b, v), (c, w) in product(flats, repeat=3):
        cols = [z >> skip for z in u + v + w]
        value += multiplicity(cols, prefix ^ ((a ^ b ^ c) >> skip))
    return value


def choose(bucket, n):
    """Conditional expectations by full prefix sums (equal denominators)."""
    def count(prefix, r):
        return sum(score(group, prefix, r) for group in bucket)
    sums = []
    total = count(0, n)
    x = 0
    for r in reversed(range(n)):
        left, right = count(x*2, r), count(x*2+1, r)
        assert total == left + right
        x = 2*x + int(left > right)
        total = min(left, right)
        sums.append([left, right])
    return x, sums


def points(flat):
    a, u = flat
    s = {a}
    for v in u:
        s |= {x ^ v for x in s}
    assert len(s) == 1 << len(u)
    return s


def schedule(k):
    n = k*k
    h = n-k+1
    d = k-max(1, k.bit_length()-2)
    L = 4 << (k-d)
    z = sizes(n, h-1, h+1)
    assert n <= z['H'] and 8*(L-1)**3*(1 << d) < (1 << n)
    return dict(n=n, k=k, d=d, T=1 << k, L=L, wrong=1 << (k-1), paid=h-1,
                H=z['H'], Lcnf=z['L'], c=z['c'], A=z['A'], Tnot=z['T'], V=z['V'])


def raw_and_cnf(row):
    n, k = row['n'], row['k']
    h = n-k+1
    B = Bank(n)
    t = B.gate(0)
    for i in range(1, h):
        t = B.gate(t, B.gate(i))
    y = B.gate(t)
    return encode(row, B, y)


def encode(row, B, y):
    n = row['n']
    assert len(B.ops) == row['A'] + row['Tnot']
    outs = [n+1, y]
    V = row['V']
    w = (V-2).bit_length()
    raw = ''.join(gamma(i+1) for i in [n, row['A'], row['Tnot'], 1])
    raw += ''.join(str(len(op)-1)+''.join(bits(i,w) for i in op) for op in B.ops)
    raw += ''.join(bits(i,w) for i in outs)
    assert len(raw) == row['H'] and parse(raw, False) == (n, B.ops, outs)
    clauses = [[(n+1,0)], [(n+2,1)], [(outs[0]+1,1)]]
    for i, op in enumerate(B.ops):
        x, z = op[0]+1, i+n+3
        if len(op) == 1:
            clauses += [[(x,0),(z,0)], [(x,1),(z,1)]]
        else:
            v = op[1]+1
            clauses += [[(z,0),(x,1)], [(z,0),(v,1)], [(x,0),(v,0),(z,1)]]
    clauses += [[(0,0),(y+1,1)], [(0,1),(y+1,0)]]
    q = (V-1).bit_length()
    cnf = gamma(V)+gamma(1)+gamma(len(clauses)+1)
    cnf += ''.join(gamma(len(c)+1)+''.join(bits(i,q)+str(b) for i,b in c) for c in clauses)
    assert len(clauses) == row['c'] and len(cnf) == row['Lcnf']
    assert parse(cnf, True) == (V, clauses)
    return raw, cnf


def outputs(raw, cnf):
    n, ops, (e, y) = parse(raw, False)
    V, clauses = parse(cnf, True)
    table, models = [], {}
    for x in range(1 << n):
        wires = list(map(int, bits(x,n)))+[0,1]
        for op in ops:
            wires.append(1-wires[op[0]] if len(op)==1 else wires[op[0]] & wires[op[1]])
        assert wires[e] == 1 and len(wires) == V-1
        b = wires[y]
        table.append(b)
        if b not in models:
            for trial in [b, 1-b]:
                assignment = [trial]+wires
                ok = all(any(assignment[i] == v for i,v in c) for c in clauses)
                assert ok == (trial == b)
            models[b] = ''.join(map(str, [b]+wires))
    assert set(models) == {0,1}
    return table, [models[b] for b in [0,1]]


def chart(x, b, n, d):
    """The OR fixture fixes one live 1 on success. Force a common core."""
    if not b:
        return x, tuple(1 << j for j in range(d))
    anchor = (1 << n)-1
    line = anchor ^ x
    if line < 1 << (d-1):
        line = 1 << (d-1)
    return anchor, tuple(1 << j for j in range(d-1)) + (line,)


def run(row):
    raw, cnf = raw_and_cnf(row)
    table, models = outputs(raw, cnf)
    n, k, d, L = (row[a] for a in ('n','k','d','L'))
    assert all(y == int((x >> (k-1)) != 0) for x,y in enumerate(table))
    assert table.count(0) == row['wrong']
    print('Source bits',len(raw),'seeds',len(table),'minority',table.count(0))
    print('Tagged CNF bits',len(cnf),'clauses',row['c'],'both payloads witnessed, flips rejected')
    print('x colour R new covered pairLower')
    bucket = [[], []]
    steps = []
    cutoff = 1 << (2*d-2)
    while max(map(len, bucket)) < L:
        x, sums = choose(bucket, n)
        b = table[x]
        group = bucket[b]
        flat = chart(x, b, n, d)
        a, u = flat
        P = points(flat)
        assert x in P and all(table[v] == b for v in P)
        # Independent explicit audits only. No points or truth tables are needed by choose.
        old = list(map(points, group))
        U = set().union(*old)
        overlap = len(P & U)
        assert 4*overlap <= 3*len(P)
        r = score(group, x)
        direct = [j for C in old for j in C]
        assert r == sum((p ^ q ^ s) == x for p,q,s in product(direct, repeat=3))
        total = sum(score(z, x) for z in bucket)
        assert r <= total < cutoff and total == min(sums[-1])
        group.append(flat)
        cells = old + [P]
        pair = len(P)*len(cells)-sum(len(Q & Z) for i,Q in enumerate(cells) for Z in cells[:i])
        assert pair <= len(U | P)
        if b == 1:
            assert len(U | P) == (len(cells)+1) << (d-1)
            assert pair < row['T']
        steps.append(dict(x=bits(x,n), colour=b, origin=bits(a,n), basis=[bits(v,n) for v in u],
                          points=[bits(v,n) for v in sorted(P)], score=r, totalScore=total,
                          cutoff=cutoff, prefixSums=sums, old=len(U), overlap=overlap,
                          fresh=len(P)-overlap, union=len(U | P), pairLower=pair))
        print(bits(x,n),b,r,len(P)-overlap,len(U | P),pair)
    assert b == 1 and len(U | P) >= row['T']
    return dict(row, steps=steps, raw=raw, cnf=cnf, models=models)


def reversals():
    # Incoming plane t=0, old hyperplanes u_j=0 for j=0,1,2.
    group = [(0, tuple(1 << i for i in range(4) if i != j)) for j in range(3)]
    x = 7
    flat = (0, (1,2,4))
    U = set.union(*map(points,group))
    A = points(flat)
    r = score(group,x)
    assert x in A-U and len(A-U) == 1 and 4*r >= len(A)**2
    print('Centre unseen yet overlap 7/8, R =',r,'rejected')
    return dict(n=4, centre=x, old=[sorted(points(p)) for p in group], incoming=sorted(A), score=r)


def margin():
    # Majority on each supplied chart, with a vanishing margin.
    n, k, d, L = 36, 6, 5, 8
    base = tuple(1 << i for i in range(d-1))
    centres = [1 << (i+d-1) for i in range(L)]
    B = Bank(n)
    def equal(z, span):
        refs = [j if z >> (n-1-j) & 1 else B.gate(j) for j in range(n-span)]
        t = refs[0]
        for w in refs[1:]:
            t = B.gate(t,w)
        return t
    bad = equal(0,d-1)
    for z in centres:
        bad = B.either(bad, equal(z,0))
    y = B.gate(bad)
    a = sum(len(op) == 2 for op in B.ops)
    t = len(B.ops)-a
    assert (a,t) == (n-d+L*n,n-d+1+L*(n+2)+1)
    size = sizes(n,a,t)
    row = dict(n=n, k=k, d=d, L=L, paid=a, A=a, Tnot=t, H=size['H'],
               c=size['c'], Lcnf=size['L'], V=size['V'])
    raw, cnf = encode(row,B,y)
    n, ops, (e,out) = parse(raw,False)
    badset = points((0,base)) | set(centres)
    assert len(badset) == 24 < 1 << k
    group, tests = [], []
    for x in centres:
        flat = (0, base+(x,))
        A = points(flat)
        for z in A:
            v = list(map(int,bits(z,n)))+[0,1]
            for op in ops:
                v.append(1-v[op[0]] if len(op)==1 else v[op[0]] & v[op[1]])
            assert v[e] and v[out] == int(z not in badset)
        r = score(group,x)
        assert x in badset and r == 0 and len(A & badset) == 17
        tests.append(dict(x=x, score=r, minorityOnFlat=len(A & badset)))
        group.append(flat)
    print('Weak local majority',len(group),'charts each 17/32 wrong, all R=0, total wrong',len(badset))
    triples = Counter(a^b^c for a,b,c in product(badset,repeat=3))
    assert {triples[x] for x in centres} == {70}
    print('Minority triple counts by value',sorted(Counter(triples[x] for x in badset).items()))
    return dict(row, tests=tests, wrong=sorted(badset), raw=raw, cnf=cnf,
                triples=[triples[x] for x in sorted(badset)])


def convolution():
    # The active k-coordinate subspace has size 64, the rest are frozen to zero.
    k = 6
    S = [z for z in range(1<<k) if z.bit_count() <= k//2]
    R = Counter(a^b^c for a,b,c in product(S, repeat=3))
    def sign(x,y):
        return (-1)**((x&y).bit_count())
    f = [sum(sign(x,y) for x in S) for y in range(1<<k)]
    assert sum(a*a for a in f) == len(S) << k
    for z in range(1<<k):
        assert R[z] << k == sum(a**3 * sign(z,y) for y,a in enumerate(f))
    M = 1 << k
    assert min(R[x] for x in S) >= len(S)*(2*len(S)-M)
    print('Hamming ball',len(S),'of',M,'local triples min',min(R[x] for x in S),
          'Walsh inversion and Parseval verified')
    return dict(k=k, n=k*k, wrong=S, walsh=f, triples=[R[z] for z in range(1<<k)])


def audit():
    # Exhaust all F2^3 affine planes as arrivals and ordered prior pairs.
    flats = {}
    for a,u,v in product(range(8),repeat=3):
        if u and v and u != v:
            f = (a,(u,v))
            flats[frozenset(points(f))] = f
    assert len(flats) == 14
    tested, admitted = 0,0
    for old in product(flats, repeat=2):
        A,B = old
        U = A | B
        vals = list(A)+list(B)
        hist = Counter(a^b^c for a,b,c in product(vals, repeat=3))
        group = list(map(flats.get,old))
        for x in range(8):
            assert score(group, x) == hist[x]
        for cell in flats:
            for x in cell:
                tested += 1
                if 4*hist[x] < len(cell)**2:
                    admitted += 1
                    assert 4*len(cell & U) <= 3*len(cell)
    assert admitted > 0
    print('Ordered old plane pairs, incoming planes and centres',tested,'admitted',admitted)
    return dict(tested=tested,admitted=admitted)


if __name__ == '__main__':
    data = run(schedule(4))
    data.update(reversal=reversals(), margin=margin(), convolution=convolution(), exhaustive=audit(), family=[schedule(k) for k in [4,5,8,12,16,24,32,48]])
    raw = json.dumps(data, indent=2)+'\n'
    path = here/'flats.json'
    if '--write' in sys.argv:
        path.write_text(raw)
    assert raw == path.read_text()
    print('Exact data match')
