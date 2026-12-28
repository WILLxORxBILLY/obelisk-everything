"""Derive balance from F16, and test what 'least turns' selects.

F16 judged fibre by fibre: record R = the current reading (values 0, 1), query q = the next
reading.  Requirement U16: every attained value of R leaves q Undetermined (neither Forced 0
nor Forced 1).  Compare with the weak F15 form used in 8b (R does not cover q).
Part 1: words of 1 to 3 turns (all 21 types, GF(2)^6, every dimension): what U16 leaves.
Part 2: words of exactly 4 turns with independent actors (all 64 comparison patterns,
GF(2)^8, every dimension): what U16 leaves, by connectedness.  If new readings appear, the
least-turns step is doing real work.
"""
from functools import reduce
from itertools import product, combinations
import time

def make(m):
    N = 1 << (2 * m)
    def Bf(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    return N, Bf

def canon(seq):
    P = len(seq); per = next(p for p in range(1, P + 1) if P % p == 0 and seq[p:] + seq[:p] == seq)
    seq = seq[:per]
    return min("".join(map(str, seq[i:] + seq[:i])) for i in range(per))

def judge(p):
    s = [int(c) for c in p]; n = len(s)
    follow = {0: set(), 1: set()}
    for j in range(n): follow[s[j]].add(s[(j + 1) % n])
    u16 = all(len(v) == 2 for v in follow.values() if v)        # every attained value: Undetermined
    u15 = any(len(v) == 2 for v in follow.values())            # some value: Undetermined
    balanced = 2 * sum(s) == n
    runs = []; st = next((i for i in range(n) if s[i] != s[i - 1]), None); r = 1
    for j in range(1, n + 1):
        if s[(st + j) % n] == s[(st + j - 1) % n]: r += 1
        else: runs.append(r); r = 1
    return u16, u15, balanced, min(runs) >= 2

def readings(word, N, Bf):
    def T(a, x): return x ^ (a if Bf(a, x) else 0)
    def g(x):
        for a in reversed(word): x = T(a, x)
        return x
    out = set()
    for x in range(1, N):
        orb = [x]; y = g(x)
        while y != x: orb.append(y); y = g(y)
        if len(orb) == 1: continue
        for l in range(1, N):
            seq = [Bf(l, z) for z in orb]
            if 0 < sum(seq) < len(seq): out.add(canon(seq))
    return out

def connected(gram, k):
    adj = {i: set() for i in range(k)}; e = 0
    for i, j in combinations(range(k), 2):
        if gram[e]: adj[i].add(j); adj[j].add(i)
        e += 1
    seen = {0}; stack = [0]
    while stack:
        u = stack.pop()
        for v in adj[u] - seen: seen.add(v); stack.append(v)
    return len(seen) == k

print("\n== Part 1: 1 to 3 turns")
N, Bf = make(3)
types = {}
for k in (1, 2, 3):
    for word in product(range(1, N), repeat=k):
        rel = tuple(mask for mask in range(1, 1 << k) if not reduce(lambda u, i: u ^ (word[i] if (mask >> i) & 1 else 0), range(k), 0))
        key = (k, tuple(Bf(word[i], word[j]) for i, j in combinations(range(k), 2)), rel)
        types.setdefault(key, word)
for k in (1, 2, 3):
    u16 = set(); u15b = set()
    for key, w in types.items():
        if key[0] != k: continue
        for p in readings(w, N, Bf):
            a, b, bal, per = judge(p)
            if a: u16.add(p)
            if b and bal: u15b.add(p)
    print(f" {k} turn(s): U16 leaves {sorted(u16, key=len) or 'nothing'}; (8b: balanced and U15 left {sorted(u15b, key=len) or 'nothing'})")
    if u16: print(f"   all U16 readings balanced: {all(judge(p)[2] for p in u16)}; all persistent: {all(judge(p)[3] for p in u16)}")

print("\n== Part 2: exactly 4 turns, independent actors, every comparison pattern (GF(2)^8)")
t0 = time.time()
N8, B8 = make(4)
basis = [1 << i for i in range(8)]
# realize every Gram pattern of 4 independent actors inside GF(2)^8: actor i = e_(2i) + sum_{j<i, gram(j,i)} e_(2j+1)
res = {}
for gram in product((0, 1), repeat=6):
    G = {}
    e = 0
    for i, j in combinations(range(4), 2): G[(i, j)] = gram[e]; e += 1
    acts = []
    for i in range(4):
        a = 1 << (2 * i)
        for j in range(i):
            if G[(j, i)]: a |= 1 << (2 * j + 1)
        acts.append(a)
    assert all(B8(acts[i], acts[j]) == G[(i, j)] for i, j in combinations(range(4), 2))
    pats = readings(acts, N8, B8)
    u16 = sorted((p for p in pats if judge(p)[0]), key=lambda p: (len(p), p))
    res[gram] = (connected(gram, 4), sum(gram), u16)
print(f" [{time.time()-t0:.0f}s]")
summary = {}
for gram, (con, edges, u16) in res.items():
    summary.setdefault((con, edges), set()).update(u16)
for (con, edges), pats in sorted(summary.items()):
    print(f" {'connected' if con else 'not connected'}, {edges} positive comparisons: U16 readings {sorted(pats, key=lambda p: (len(p), p))}")
allc = set().union(*[v for (c, e), v in summary.items() if c])
print(f" connected 4-turn words, all U16 readings: {sorted(allc, key=lambda p: (len(p), p))}")
print(f"   balanced: {all(judge(p)[2] for p in allc)}; persistent: {all(judge(p)[3] for p in allc)}; the quarter turn among them: {'0011' in allc}")
