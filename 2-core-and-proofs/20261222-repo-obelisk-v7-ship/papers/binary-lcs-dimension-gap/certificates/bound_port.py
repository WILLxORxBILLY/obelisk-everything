# Python port of seven-rows/bound.cpp (enumeration + check), returning
# witnesses, followed by an independent explicit Pauli realization check of
# every accepted witness.  Usage: python3 -B bound_port.py ORBITS_FILE
import sys, json, time
from itertools import combinations
import pauli as PA

E = list(combinations(range(5), 2))
Dm = [sum(1 << j for j, f in enumerate(E) if not set(e) & set(f)) for e in E]
CUTS = sorted(sum(1 << k for k, (a, b) in enumerate(E) if ((s >> a) ^ (s >> b)) & 1) for s in range(16))

def bits(s):
    while s:
        b = s & -s; yield b.bit_length() - 1; s ^= b
def par(v): return bin(v).count('1') & 1

def reduce_rank(rows):
    B = {}
    for v in rows:
        while v:
            h = v.bit_length() - 1
            if h in B: v ^= B[h]
            else: B[h] = v; break
    return len(B)

def rk(A, x, y):
    w = x | (y << 10); A = list(A)
    for a in bits(w):
        A[a] ^= (1025 * D[a % 10]) & w
    return reduce_rank(A)

def tag(k, x, y, r, c, m, method, h):
    a = x >> k & 1; b = y >> k & 1; p = D[k] & x; q = D[k] & y
    if m:
        if r != q or c != p: return 16
        t = 8 if a == b else 0
        if h: t |= (2 if (a or r) else 0) | (4 if (b or c) else 0)
        else: t |= (2 if ((not b) or q) else 0) | (4 if ((not a) or p) else 0)
        return t
    if method == 1: return (1 | (8 if a else 0) | (4 if (a != b or c) else 0)) if (not h and not r) else 16
    if method == 2: return (1 | (8 if b else 0) | (2 if (a != b or r) else 0)) if (not h and not c) else 16
    return 1 | (2 if (a or r) else 0) | (4 if (b or c) else 0)

def subsets_desc(l):
    t = l
    while True:
        yield t
        if not t: break
        t = (t - 1) & l

def tryit(A, rest, j, y, x, parity):
    if not rest:
        return list(A) if (not parity and rk(A, x, y) <= 10) else None
    a = (rest & -rest).bit_length() - 1; rest ^= 1 << a
    l = D[a] & j
    for t in subsets_desc(l):
        if not par(t ^ (A[a] >> 10)):
            B = list(A); B[a] |= t << 10
            for b in bits(t): B[10 + b] |= 1 << a
            r = tryit(B, rest, j, y, x, parity ^ t)
            if r is not None: return r
    return None

def check(key, h):
    m = i = j = 0; L = [0] * 10
    for a in range(10):
        L[a] = (key >> (4 * a)) & 15
        if not (L[a] & 1): m |= 1 << a
        else:
            if L[a] & 2: i |= 1 << a
            if L[a] & 4: j |= 1 << a
    if not m: return ('trivial',)
    for z in cuts:
        if any(D[a] & m for a in bits(m & ~z)): continue   # disjoint mandatory => z=1
        one = zero = 0
        for a in range(10):
            for d in range(2):
                u = d << a; v = u ^ (z & (1 << a))
                ok = any(not (tag(a, u, v, 0, 0, m >> a & 1, s, h) & ~L[a]) for s in range(3))
                if not ok:
                    if d: zero |= 1 << a
                    else: one |= 1 << a
        if zero & one: continue
        free = 1023 ^ (zero | one)
        nfree = bin(free).count('1')
        for loop in range((1 << nfree) if h else 16):
            if h:
                x = one; b = loop
                for a in bits(free): x |= (b & 1) << a; b >>= 1
            else:
                x = cuts[loop]
                if (x & zero) or (one & ~x): continue
            y = x ^ z; A = [0] * 20; ok = True
            for a in bits(m):
                r = D[a] & y; c = D[a] & x
                if (par(r) or par(c) or (r & ~(j | m)) or (c & ~(i | m))
                        or (r & m) != ((D[a] & m) if (x >> a & 1) else 0)
                        or (tag(a, x, y, r, c, True, 0, h) & ~L[a])):
                    ok = False; break
                for b in bits(r): A[a] |= 1 << (10 + b); A[10 + b] |= 1 << a
                for b in bits(c): A[b] |= 1 << (10 + a); A[10 + a] |= 1 << b
            if not ok: continue
            p = 0
            for a in bits(j):
                if par(A[10 + a]): p |= 1 << a
            res = tryit(A, i, j, y, x, p)
            if res is not None:
                return ('ok', z, x, y, res)
    return None

# ---------------- explicit Pauli realization check ----------------
CORE_Q, CORE_LAB = PA.realize(Dm)          # 3 qubits
CORE = [PA.herm(*l) for l in CORE_LAB]

def realize_witness(key, h, x, y, A):
    """Build explicit signed Pauli operators for the canonical system of
    (key, h) from the witness (x, y, A) and check every row."""
    L = [(key >> (4 * a)) & 15 for a in range(10)]
    mand = [not (L[a] & 1) for a in range(10)]
    # multiplicity exchange matrix K (20 x 20)
    K = list(A); w = x | (y << 10)
    for a in bits(w): K[a] ^= (1025 * D[a % 10]) & w
    for a in range(20):
        assert not (K[a] >> a & 1)
        for b in range(20): assert (K[a] >> b & 1) == (K[b] >> a & 1)
    q, lab = PA.realize(K)
    nb = q
    mult = [PA.herm(*l) for l in lab]
    Pk = [PA.tensor(CORE[k], (0, 0, 0), nb) for k in range(10)]
    def word(k, fam):  # X_k (fam 0) or Y_k (fam 1)
        e = (x if fam == 0 else y) >> k & 1
        core = CORE[k] if e else (0, 0, 0)
        return PA.tensor(core, mult[k + 10 * fam], nb)
    Xw = [word(k, 0) for k in range(10)]; Yw = [word(k, 1) for k in range(10)]
    for w_ in Xw + Yw: assert PA.is_invol(w_)
    ops = {}   # (edge, type) -> word ; types 1:00 2:U 4:V 8:H
    for k in range(10):
        P, X, Y = Pk[k], Xw[k], Yw[k]
        if mand[k]:
            if h: T = {2: X, 4: Y, 8: PA.prod([P, X, Y])}
            else: T = {2: PA.mul(P, Y), 4: PA.mul(P, X), 8: PA.prod([P, X, Y])}
            T[1] = PA.I
            cands = [T]
        else:
            cands = []
            meths = [0] if h else [0, 1, 2]
            for meth in meths:
                if meth == 0: T = {2: X, 4: Y, 8: PA.I}
                elif meth == 1: T = {2: PA.I, 8: X, 4: PA.mul(X, Y)}
                else: T = {4: PA.I, 8: Y, 2: PA.mul(X, Y)}
                M = PA.prod([T[2], T[4], T[8]])
                T[1] = PA.mul(P, PA.dag(M))
                cands.append(T)
        chosen = None
        for T in cands:
            if all(PA.is_scalar(T[t]) for t in (1, 2, 4, 8) if not (L[k] & t)):
                chosen = T; break
        if chosen is None: return 'absent type not scalar at edge %d' % k
        for t in (1, 2, 4, 8):
            if L[k] & t: ops[(k, t)] = chosen[t]
    for wv in ops.values():
        if not PA.is_invol(wv): return 'not involution'
    rows = []
    for v in range(5):
        rows.append([ops[(k, t)] for (k, t) in ops if v in E[k]])
    rowA = [ops[(k, t)] for (k, t) in ops if t in (2, 8)]
    rowB = [ops[(k, t)] for (k, t) in ops if t in (4, 8)]
    if h:
        W = PA.dag(PA.prod(rowA))
        if not PA.is_invol(W): return 'outside not involution'
        rowA = rowA + [W]; rowB = rowB + [W]
    signs = []
    for row in rows + [rowA, rowB]:
        for a, b in combinations(row, 2):
            if not PA.comm(a, b): return 'noncommuting row'
        pr = PA.prod(row)
        if not PA.is_scalar(pr) or pr[0] % 2: return 'row product not real scalar'
        signs.append(pr[0] // 2)
    if sum(signs[:5]) % 2 != 1: return 'circuit not odd'
    return ('ok', 3 + q)

def main():
    global D, cuts
    toks = open(sys.argv[1]).read().split()
    vals = list(map(int, toks))
    D = vals[:10]; cuts = vals[10:26]
    assert D == Dm and sorted(cuts) == CUTS
    mats = [vals[26 + 10 * t: 36 + 10 * t] for t in range(len(vals[26:]) // 10)]
    done = [dict(), dict()]
    count = [0]
    log = []
    fails = []
    t0 = time.time()
    for n, R in enumerate(mats, 1):
        A0 = [0] * 20
        for a in range(10):
            for b in bits(R[a]): A0[10 + b] |= 1 << a
            A0[a] = R[a] << 10
        for h in range(2):
            for z in cuts:
                for t in range(1024 if h else 16):
                    x = t if h else cuts[t]; y = x ^ z
                    if rk(A0, x, y) <= 10: continue
                    can = any((A0[k] >> 10) == (D[k] & y) and A0[k + 10] == (D[k] & x) for k in range(10))
                    if not can: continue
                    def enum(k, key, m):
                        if k == 10:
                            if not m: return
                            zz = x ^ y
                            if any(D[a] & m for a in bits(m & ~zz)): return
                            count[0] += 1
                            if key not in done[h]:
                                res = check(key, h)
                                if res is None:
                                    fails.append((h, x, y, key)); done[h][key] = None
                                else:
                                    done[h][key] = res
                            return
                        old = 0
                        for s in range(4):
                            tt = tag(k, x, y, A0[k] >> 10, A0[k + 10], s == 3, s, h)
                            if tt == 16 or (old >> tt & 1): continue
                            old |= 1 << tt
                            enum(k + 1, key | (tt << (4 * k)), m | ((1 << k) if s == 3 else 0))
                    enum(0, 0, 0)
        line = "%d %d %d %d" % (n, count[0], len(done[0]), len(done[1]))
        log.append(line); print(line, "  t=%.0fs" % (time.time() - t0), flush=True)
    open('bound_port.log', 'w').write('\n'.join(log) + '\n')
    print("check failures:", len(fails))
    # independent realization check of every accepted witness
    from collections import Counter
    dims = Counter(); bad = []
    for h in range(2):
        for key, res in done[h].items():
            if res is None: continue
            _, z, x, y, A = res
            assert rk(A, x, y) <= 10
            out = realize_witness(key, h, x, y, A)
            if out[0] != 'ok': bad.append((h, key, out))
            else: dims[(h, out[1])] += 1
    print("realization check: ok=%d bad=%d" % (sum(dims.values()), len(bad)))
    print("qubits used (h, total qubits): count", sorted(dims.items()))
    for b in bad[:20]: print("BAD", b)
    json.dump({'counts': log[-1], 'fails': fails, 'bad': bad[:100],
               'qubits': {str(k): v for k, v in dims.items()}}, open('bound_port.json', 'w'))

if __name__ == '__main__':
    main()
