# Python re-implementation of seven-rows/completion.cpp with an independent
# pattern generator and an independent lower-bound certificate check.
# Usage: python3 -B completion_port.py [PATTERNS_FILE_TO_COMPARE]
import sys, random, time, json
from itertools import combinations, permutations
from collections import Counter
import pauli as PA

E = list(combinations(range(5), 2))
D = [sum(1 << j for j, f in enumerate(E) if not set(e) & set(f)) for e in E]
CUTS = sorted(set(sum(1 << k for k, (a, b) in enumerate(E) if ((s >> a) ^ (s >> b)) & 1) for s in range(32)))
assert len(CUTS) == 16
def bits(s):
    while s:
        b = s & -s; yield b.bit_length() - 1; s ^= b
def par(v): return bin(v).count('1') & 1
def pcount(v): return bin(v).count('1')

PERM = [[E.index(tuple(sorted((p[a], p[b])))) for a, b in E] for p in permutations(range(5))]
def img(s, t): return sum(1 << t[k] for k in bits(s))
def canon(i, j):
    return min(min((img(i, t), img(j, t)), (img(j, t), img(i, t))) for t in PERM)

def has_cycle(i, j):
    L = set(bits(i)); R = set(bits(j))
    while True:
        L2 = {a for a in L if sum(1 for b in R if D[a] >> b & 1) >= 2}
        R2 = {b for b in R if sum(1 for a in L if D[a] >> b & 1) >= 2}
        if (L2, R2) == (L, R): return bool(L)
        L, R = L2, R2

def gen_patterns():
    reps = []
    seen = set()
    for i in range(1024):
        for j in range(1024):
            if i | j == 1023 or (i, j) in seen: continue
            orb = set()
            for t in PERM:
                a, b = img(i, t), img(j, t)
                orb.add((a, b)); orb.add((b, a))
            seen |= orb
            reps.append(min(orb))
    out = []
    for (i, j) in sorted(reps):
        if not has_cycle(i, j): continue
        comp = 1023 ^ (i | j)
        m = comp
        while m:
            out.append((i, j, m)); m = (m - 1) & comp
    return out

def rank(rows):
    B = {}
    for v in rows:
        while v:
            h = v.bit_length() - 1
            if h in B: v ^= B[h]
            else: B[h] = v; break
    return len(B)

def apply(K, w):  # K symmetric, (K w)_a = <K[a], w>
    return sum(par(K[a] & w) << a for a in range(20))

def find_W(family, r, rng):
    """Randomized greedy search, with restarts, for r vectors W such that
    every K in family maps span(W) injectively.  Verified separately."""
    for attempt in range(400):
        spans = [dict() for _ in family]
        W = []
        cands = [1 << k for k in range(20)] if attempt == 0 else []
        stuck = 0
        while len(W) < r and stuck < 4000:
            v = cands.pop(0) if cands else rng.getrandbits(20)
            newimgs = []; ok = True
            for K, B in zip(family, spans):
                u = apply(K, v)
                while u:
                    h = u.bit_length() - 1
                    if h in B: u ^= B[h]
                    else: break
                if not u: ok = False; break
                newimgs.append(u)
            if not ok: stuck += 1; continue
            stuck = 0
            for B, u in zip(spans, newimgs): B[u.bit_length() - 1] = u
            W.append(v)
        if len(W) == r: return W
    return None

def verify_W(family, W):
    for K in family:
        if rank([apply(K, w) for w in W]) != len(W): return False
    return True

def main():
    pats = gen_patterns()
    print("patterns (own generator):", len(pats), flush=True)
    if len(sys.argv) > 1:
        lines = open(sys.argv[1]).read().split('\n')
        theirs = [tuple(map(int, l.split())) for l in lines[2:] if l.strip()]
        print("patterns in release file:", len(theirs))
        # compare as orbit classes of (i,j) together with |m| profile
        def prof(P):
            c = Counter()
            for i, j, m in P: c[(canon(i, j), pcount(m))] += 1
            return c
        print("same (i,j)-orbit / |m| profile:", prof(pats) == prof(theirs), flush=True)
    rng = random.Random(712)
    total = 0; stars = 0; hist = Counter(); maxb = 0; fails = 0; realfail = 0
    t0 = time.time()
    for n, (i, j, m) in enumerate(pats):
        # unknown bipartite graph: left a in i (index a), right b in j (index 10+b)
        pa = list(range(20)); paths = [[0] * 20 for _ in range(20)]
        basis = []
        for a in bits(i):
            for b in bits(D[a] & j):
                c = 10 + b; w = [0] * 20; w[a] = 1 << c; w[c] = 1 << a
                for t in range(20): w[t] ^= paths[a][t] ^ paths[c][t]
                if pa[a] == pa[c]: basis.append(w)
                else:
                    f = pa[a]
                    for l in range(20):
                        if pa[l] == f:
                            pa[l] = pa[c]
                            for t in range(20): paths[l][t] ^= w[t]
        maxb = max(maxb, len(basis))
        for z in CUTS:
            if z & ~(i | j | m): continue
            if any(D[a] & m for a in bits(m & ~z)): continue
            for h in range(2):
                for xx in range(1024 if h else 16):
                    x = xx if h else CUTS[xx]; y = x ^ z
                    if h and ((x & ~(i | m)) or (y & ~(j | m))): continue
                    if not ((x | y) & m): continue
                    if h and not (m & (m - 1)):
                        simple = not (m & z)
                        for q in CUTS:
                            if (q & m) and not (q & ~(i | j | m)) and pcount(q) == 4: simple = True
                        if simple: stars += 1; continue
                    A = [0] * 20; can = True
                    for a in bits(m):
                        u = D[a] & y; v = D[a] & x
                        if par(u) or par(v) or (u & ~(j | m)) or (v & ~(i | m)): can = False; break
                        if (u & m) != ((D[a] & m) if (x >> a & 1) else 0): can = False; break
                        A[a] |= u << 10; A[10 + a] |= v
                        for b in bits(u): A[10 + b] |= 1 << a
                        for b in bits(v): A[b] |= 1 << (10 + a)
                    if not can: continue
                    rem = 0; pre = list(A)
                    for a in range(20):
                        if par(pre[a]):
                            rem ^= 1 << pa[a]
                            for t in range(20): A[t] ^= paths[a][t]
                    if rem: continue
                    assert all(not par(v) for v in A)
                    w = x | (y << 10)
                    for a in bits(w): A[a] ^= (1025 * D[a % 10]) & w
                    family = []; r = 20; cur = list(A); best = None
                    for k in range(1 << len(basis)):
                        if k:
                            bvec = basis[(k & -k).bit_length() - 1]
                            cur = [cur[t] ^ bvec[t] for t in range(20)]
                        rr = rank(cur)
                        if rr < r: r = rr; best = list(cur)
                        family.append(list(cur))
                    total += 1; hist[r] += 1
                    W = find_W(family, r, rng)
                    if W is None or not verify_W(family, W):
                        fails += 1; print("CERT FAIL", i, j, m, h, x, y, r, len(family))
                    # explicit realization of the minimum-rank completion
                    if not realize_family(best, i, j, m, h, x, y, r): realfail += 1
        if n % 200 == 0: print(n, total, stars, "t=%.0fs" % (time.time() - t0), flush=True)
    print("star shortcuts", stars); print("total", total)
    for k in sorted(hist): print(k, hist[k])
    print("max cycle-space dimension", maxb)
    print("certificate failures", fails, "realization failures", realfail)
    json.dump({'stars': stars, 'total': total, 'hist': dict(hist), 'certfail': fails, 'realfail': realfail},
              open('completion_port.json', 'w'))

CORE_Q, CORE_LAB = PA.realize(D)
CORE = [PA.herm(*l) for l in CORE_LAB]
def realize_family(K, i, j, m, h, x, y, r):
    """Explicit Pauli solution of the canonical system with every type allowed
    by (i, j, m): mandatory edges carry U,V,H; optional edges carry 00 and H,
    plus U iff in i and V iff in j.  Dimension must be 2^(3 + r/2)."""
    q, lab = PA.realize(K)
    if 2 * q != r: return False
    mult = [PA.herm(*l) for l in lab]
    ops = {}
    for k in range(10):
        P = PA.tensor(CORE[k], (0, 0, 0), q)
        X = PA.tensor(CORE[k] if x >> k & 1 else PA.I, mult[k], q)
        Y = PA.tensor(CORE[k] if y >> k & 1 else PA.I, mult[10 + k], q)
        if m >> k & 1:
            T = {2: X, 4: Y, 8: PA.prod([P, X, Y])} if h else {2: PA.mul(P, Y), 4: PA.mul(P, X), 8: PA.prod([P, X, Y])}
            present = (2, 4, 8)
        else:
            U_ok = bool(i >> k & 1); V_ok = bool(j >> k & 1)
            if h or (U_ok and V_ok): T = {2: X, 4: Y, 8: PA.I}
            elif not U_ok: T = {2: PA.I, 8: X, 4: PA.mul(X, Y)}
            else: T = {4: PA.I, 8: Y, 2: PA.mul(X, Y)}
            T[1] = PA.mul(P, PA.dag(PA.prod([T[2], T[4], T[8]])))
            present = (1, 8) + ((2,) if U_ok else ()) + ((4,) if V_ok else ())
        for t in (1, 2, 4, 8):
            if t in T and t not in present and not PA.is_scalar(T[t]): return False
        for t in present: ops[(k, t)] = T[t]
    if not all(PA.is_invol(w) for w in ops.values()): return False
    rows = [[ops[key] for key in ops if v in E[key[0]]] for v in range(5)]
    rA = [ops[key] for key in ops if key[1] in (2, 8)]
    rB = [ops[key] for key in ops if key[1] in (4, 8)]
    if h:
        W = PA.dag(PA.prod(rA))
        if not PA.is_invol(W): return False
        rA.append(W); rB.append(W)
    sg = []
    for row in rows + [rA, rB]:
        if not all(PA.comm(a, b) for a, b in combinations(row, 2)): return False
        pr = PA.prod(row)
        if not PA.is_scalar(pr) or pr[0] % 2: return False
        sg.append(pr[0] // 2)
    return sum(sg[:5]) % 2 == 1

if __name__ == '__main__':
    main()
