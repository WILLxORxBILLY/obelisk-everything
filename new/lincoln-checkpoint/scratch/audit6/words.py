# audit6/words.py -- WRITTEN BUT NOT RUN (the shell was blocked partway through the audit).
# Python 3, no packages. Run:  python3 -I words.py
# Only start items and y act, on y, one word at a time (no made thing ever acts).
#  1. the step  c(y)*q_w(y) = q_(w,y,c)(y) xor q_(w,c)(y)            -- random words, random tables
#  2. a word with m acts by y asks degree <= 2m+2 in the readings    -- all words up to a length
#  3. the word a,b,y,c,d on two silent pairs asks a polynomial with a*b*c*d (degree 4, ONE act by y)
#  4. one pair: which questions single words ask (expect 0, a, b, a+b, a+b+ab)
#  5. two silent pairs: do words with at most one act by y already span all 15 products?
import itertools, random

def table(n, edges):
    rows = [0] * n
    for i, j in edges:
        rows[i] |= 1 << j; rows[j] |= 1 << i
    return rows

def Dv(rows, v):
    s = 0
    for j in range(len(rows)):
        if v >> j & 1: s ^= rows[j]
    return s

def B(rows, u, v):
    return bin(u & Dv(rows, v)).count('1') & 1

def turn(rows, a, x):
    return x ^ a if B(rows, a, x) else x

def run(rows, word, y):                      # word: item indices or 'y', time order, acting on y
    x = y
    for l in word:
        x = turn(rows, y if l == 'y' else 1 << l, x)
    return x

def question(rows, word):
    return tuple(B(rows, y, run(rows, word, y)) for y in range(2 ** len(rows)))

def readings(rows, y):
    return sum(B(rows, 1 << i, y) << i for i in range(len(rows)))

def anf(rows, f):                            # monomials in the readings (needs independent readings)
    n = len(rows); N = 2 ** n; g = [None] * N
    for y in range(N):
        r = readings(rows, y)
        assert g[r] is None or g[r] == f[y]
        g[r] = f[y]
    assert None not in g, 'readings not independent'
    c = list(g)
    for i in range(n):
        for x in range(N):
            if x >> i & 1: c[x] ^= c[x ^ (1 << i)]
    return [x for x in range(N) if c[x]]

def deg(mons): return max((bin(x).count('1') for x in mons), default=-1)

rnd = random.Random(6)
# 1. the step, any table (degenerate ones too)
bad = tot = 0
for _ in range(400):
    n = rnd.randint(1, 6)
    rows = table(n, [e for e in itertools.combinations(range(n), 2) if rnd.random() < .5])
    w = [rnd.choice(list(range(n)) + ['y']) for _ in range(rnd.randint(0, 7))]
    c = rnd.randrange(n)
    qw, q1, q2 = question(rows, w), question(rows, w + ['y', c]), question(rows, w + [c])
    for y in range(2 ** n):
        tot += 1; bad += (B(rows, 1 << c, y) & qw[y]) != (q1[y] ^ q2[y])
print(f'1. step c*q_w = q_(w,y,c) xor q_(w,c): {tot} checks, {bad} failures')

# 2. degree bound 2m+2
for n, edges, L in ((4, [(0, 1), (2, 3)], 7), (4, [(0, 1), (1, 2), (2, 3)], 7), (6, [(0, 1), (2, 3), (4, 5)], 5)):
    rows = table(n, edges); top = {}
    for k in range(L + 1):
        for w in itertools.product(list(range(n)) + ['y'], repeat=k):
            m = w.count('y'); d = deg(anf(rows, question(rows, list(w))))
            top[m] = max(top.get(m, -1), d)
    print(f'2. table {edges}: highest degree by number of acts by y: {dict(sorted(top.items()))}; bound 2m+2 holds:',
          all(d <= 2 * m + 2 for m, d in top.items()))

# 3. one act by y, degree 4
rows = table(4, [(0, 1), (2, 3)])
mons = anf(rows, question(rows, [0, 1, 'y', 2, 3]))
print('3. word a,b,y,c,d on two silent pairs: degree', deg(mons), '; has a*b*c*d:', 0b1111 in mons)

# 4. one pair
rows = table(2, [(0, 1)]); seen = {}
for k in range(9):
    for w in itertools.product([0, 1, 'y'], repeat=k):
        f = question(rows, list(w)); seen.setdefault(f, w)
name = lambda ms: '+'.join('*'.join('ab'[i] for i in range(2) if x >> i & 1) for x in ms) or '0'
print('4. one pair, single words ask:', sorted(name(anf(rows, f)) for f in seen))

# 5. two silent pairs: span of words with at most one act by y
rows = table(4, [(0, 1), (2, 3)]); basis = {}
def add(v):
    while v:
        h = v.bit_length()
        if h in basis: v ^= basis[h]
        else: basis[h] = v; return
for k in range(8):
    for w in itertools.product([0, 1, 2, 3, 'y'], repeat=k):
        if w.count('y') <= 1:
            add(sum(b << y for y, b in enumerate(question(rows, list(w)))))
print('5. two silent pairs, words with at most one act by y: span dimension', len(basis), 'of 15')
