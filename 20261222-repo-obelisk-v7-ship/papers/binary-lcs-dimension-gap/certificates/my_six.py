# Independent re-verification of the six-row certificates (cert*.json) and of
# the coverage logic of verify6.py, written from the mathematical description.
#   * every stored construction matrix is realized by explicit signed Paulis
#     and all rows are checked (involutions, commutation, real scalar
#     products, odd circuit sign computed from the operators themselves);
#   * every stored exclusion label (wheel / oct / switch / faces) is
#     re-derived by an independent implementation;
#   * every trace basis printed in verify6.log is re-derived by an
#     independent two-puncture solver (linear algebra per embedding);
#   * coverage of all (f, p) is re-checked with subset lattices.
import sys, json, re, time
from itertools import combinations, permutations, product
from functools import lru_cache
import numpy as np
import pauli as PA

V = range(6); E = list(combinations(V, 2)); NE = 15
EI = {e: k for k, e in enumerate(E)}
def ems(es): return sum(1 << EI[tuple(sorted(e))] for e in es)
def el(m): return [k for k in range(NE) if m >> k & 1]
STAR = [ems(e for e in E if v in e) for v in V]
DISJ = [[not set(E[a]) & set(E[b]) for b in range(NE)] for a in range(NE)]
def pbit(i, j):  # packed pair bit over 30 coordinates, low bit reserved
    i, j = min(i, j), max(i, j); return 1 << (1 + j * (j - 1) // 2 + i)
PERMS = [[EI[tuple(sorted((p[a], p[b])))] for a, b in E] for p in permutations(V)]
def img(m, t): return sum(1 << t[k] for k in el(m))
def autos(g): return [t for t in PERMS if img(g, t) == g]

# ---------- explicit realization of a construction ----------
def realize_construction(g, f, p, x, r):
    L = el(g) + [15 + k for k in el(p)]
    K = [sum(1 << b for b, cb in enumerate(L) if x & pbit(ca, cb)) if True else 0 for ca in L]
    for a in range(len(L)): K[a] &= ~(1 << a)
    q, lab = PA.realize(K)
    if 2 * q != r: return 'rank mismatch %d vs %d' % (2 * q, r)
    W = {c: PA.herm(*lab[a]) for a, c in enumerate(L)}
    letters = {}   # edge -> list of (word, tested)
    for k in el(g):
        P = W[k]
        if p >> k & 1:
            X = W[15 + k]; Y = PA.mul(P, X)
            if not PA.comm(P, X): return 'P,X noncommuting'
            letters[k] = [(X, True), (Y, False)]
        elif f >> k & 1: letters[k] = [(P, True)]
        else: letters[k] = [(P, False)]
    for ws in letters.values():
        for w, _ in ws:
            if not PA.is_invol(w): return 'not involution'
    rows = [[w for k in el(g & STAR[v]) for w, _ in letters[k]] for v in V]
    test = [w for k in el(g) for w, t in letters[k] if t]
    sg = []
    for row in rows + [test]:
        if not all(PA.comm(a, b) for a, b in combinations(row, 2)): return 'noncommuting row'
        pr = PA.prod(row)
        if not PA.is_scalar(pr) or pr[0] % 2: return 'nonscalar row'
        sg.append(pr[0] // 2)
    if sum(sg[:6]) % 2 != 1: return 'even circuit'
    return 'ok'

# ---------- signed matrices on merged edges ----------
INTER = [(a, b) for a in range(NE) for b in range(a + 1, NE)
         if E[a][0] < E[b][0] < E[a][1] < E[b][1]]
def signed_space(g, f):
    """Affine solution space (particular, basis) of exchange bits on merged
    edges: zero on incident/absent pairs and on pairs inside f; each edge
    commutes with every vertex product; odd interlacing parity."""
    pairs = [(a, b) for a in el(g) for b in el(g) if a < b and DISJ[a][b] and not (f >> a & 1 and f >> b & 1)]
    idx = {pr: n for n, pr in enumerate(pairs)}
    def var(a, b): return idx.get((min(a, b), max(a, b)))
    eqs = []
    for a in el(g):
        for v in V:
            m = 0
            for b in el(g & STAR[v]):
                n = var(a, b)
                if n is not None: m ^= 1 << n
            eqs.append((m, 0))
    m = 0
    for a, b in INTER:
        n = var(a, b)
        if n is not None and g >> a & 1 and g >> b & 1: m ^= 1 << n
    eqs.append((m, 1))
    piv = {}
    for mm, rh in eqs:
        while mm:
            h = mm.bit_length() - 1
            if h in piv: mm ^= piv[h][0]; rh ^= piv[h][1]
            else: piv[h] = (mm, rh); break
        else:
            if rh: return pairs, None, None
    # reduce to RREF
    keys = sorted(piv)
    for h in keys:
        mm, rh = piv[h]
        for h2 in keys:
            if h2 != h and piv[h2][0] >> h & 1:
                piv[h2] = (piv[h2][0] ^ mm, piv[h2][1] ^ rh)
    free = [n for n in range(len(pairs)) if n not in piv]
    part = 0
    for h, (mm, rh) in piv.items():
        if rh: part |= 1 << h
    basis = []
    for fr in free:
        v = 1 << fr
        for h, (mm, rh) in piv.items():
            if mm >> fr & 1: v |= 1 << h
        basis.append(v)
    return pairs, part, basis

def forms(g):
    """All (selected set s, minimal rank) with rank <= 6 over all signed
    matrices of g, s pairwise commuting with zero exchange sum."""
    pairs, part, basis = signed_space(g, 0)
    S = {}
    if part is None: return S, pairs, part, basis
    eg = el(g); n = len(eg); pos = {k: i for i, k in enumerate(eg)}
    sub = np.arange(1 << n, dtype=np.int64)
    for c in range(1 << len(basis)):
        v = part
        for i, b in enumerate(basis):
            if c >> i & 1: v ^= b
        rowsE = [0] * NE
        for t, (a, b) in enumerate(pairs):
            if v >> t & 1: rowsE[a] |= 1 << b; rowsE[b] |= 1 << a
        r = PA.gf2rank([rowsE[k] for k in eg])
        if r > 6: continue
        # local rows over positions
        loc = [sum(1 << pos[b] for b in el(rowsE[k])) for k in eg]
        xs = np.zeros(1 << n, dtype=np.int64); ok = np.ones(1 << n, dtype=bool)
        for i in range(n):
            lo, hi = 0, 1 << i
            xs[hi:2 * hi] = xs[lo:hi] ^ loc[i]
            ok[hi:2 * hi] = ok[lo:hi] & ((sub[lo:hi] & loc[i]) == 0)
        good = np.nonzero(ok & (xs == 0))[0]
        for s in good:
            smask = sum(1 << eg[i] for i in range(n) if s >> i & 1)
            if smask not in S or r < S[smask][0]:
                S[smask] = (r, v)
    return S, pairs, part, basis

def pack_merged(pairs, v):
    x = 0
    for t, (a, b) in enumerate(pairs):
        if v >> t & 1: x |= pbit(a, b)
    return x

# ---------- closure and exclusions ----------
def closure(g, f, p):
    # letters: (edge, 'X') tested, (edge, 'Y') untested
    lets = []
    for k in el(g):
        if p >> k & 1: lets += [(k, 'X'), (k, 'Y')]
        elif f >> k & 1: lets.append((k, 'X'))
        else: lets.append((k, 'Y'))
    rows = [[l for l in lets if v in E[l[0]]] for v in V] + [[l for l in lets if l[1] == 'X']]
    N = {a: set() for a in lets}
    for a in lets:
        for b in lets:
            if a != b and not any(a in r and b in r for r in rows): N[a].add(b)
    changed = True
    while changed:
        changed = False
        for a in lets:
            for r in rows:
                t = N[a] & set(r)
                if len(t) == 1:
                    b = t.pop(); N[a].discard(b); N[b].discard(a); changed = True
    adj = [0] * NE
    for a in lets:
        for b in N[a]: adj[a[0]] |= 1 << b[0]
    return adj
CYC5 = set()
for S5 in combinations(V, 5):
    for pp in permutations(S5):
        if pp[0] == S5[0]: CYC5.add(ems(zip(pp, pp[1:] + pp[:1])))
def excl_closure(g, f, p):
    adj = closure(g, f, p)
    for c in CYC5:
        if all(not (adj[k] & c) for k in el(c & g)): return 'wheel'
    h = sum(1 << k for k in range(NE) if adj[k])
    if all(bin(h & s).count('1') == 4 for s in STAR): return 'oct'
    return None
def excl_switch(g, f, p):
    for s in STAR:
        if bin(s & p).count('1') <= 1 and not (s & g & ~(f | p)):
            if excl_closure(g, f & ~(s & g & ~p), p) == 'wheel': return 'switch'
    return None

# ---------- planar embeddings and puncture solver ----------
K33 = [ems((a, b) for a in S for b in V if b not in S) for S in combinations(V, 3)]
K5s = [ems(combinations(S, 2)) for S in combinations(V, 5)]
K5sub = []
for S in combinations(V, 5):
    w = [v for v in V if v not in S][0]
    for a, b in combinations(S, 2):
        K5sub.append((ems(combinations(S, 2)) & ~ems([(a, b)])) | ems([(a, w), (w, b)]))
def nonplanar(h): return any(h & k == k for k in K33 + K5s + K5sub)

@lru_cache(None)
def embeddings(h, dummies=0):
    """Planar rotation systems of the graph h (+ dummy identity edges) made
    connected by dummies.  Returns list of (faces, dartface, edges)."""
    allm = h | dummies
    if nonplanar(allm): return []
    adj = {v: [u for u in V if u != v and allm >> EI[tuple(sorted((u, v)))] & 1] for v in V}
    comp = {}
    for v in V:
        if v in comp: continue
        st = [v]; comp[v] = v
        while st:
            u = st.pop()
            for w in adj[u]:
                if w not in comp: comp[w] = v; st.append(w)
    roots = sorted(set(comp.values()))
    if len(roots) > 1:
        out = []
        c0 = [v for v in V if comp[v] == roots[0]]
        for u in c0:
            for w in V:
                if comp[w] != roots[0]:
                    out += embeddings(h, dummies | ems([(u, w)]))
        return out
    if not allm: return []
    ne = bin(allm).count('1'); res = []
    choices = [[(adj[v][0],) + q for q in permutations(adj[v][1:])] for v in V]
    for R in product(*choices):
        rot = dict(zip(V, R)); dart = {}; nf = 0
        for v in V:
            for u in rot[v]:
                if (v, u) in dart: continue
                a, b = v, u
                while (a, b) not in dart:
                    dart[(a, b)] = nf; r = rot[b]; a, b = b, r[(r.index(a) + 1) % len(r)]
                nf += 1
        if 6 - ne + nf == 2: res.append((nf, dart, allm, dummies))
    return res

def partition(nf, dart, allm, dummies, k):
    i, j = E[k]; par_ = list(range(nf))
    def find(a):
        while par_[a] != a: par_[a] = par_[par_[a]]; a = par_[a]
        return a
    for (a, b), fc in dart.items():
        e = EI[tuple(sorted((a, b)))]
        if (dummies >> e & 1) or a in (i, j) or b in (i, j):
            par_[find(fc)] = find(dart[(b, a)])
    return [find(x) for x in range(nf)]

def drawable(g, f, p, Z=0):
    """Is there a planar drawing of the Y graph with an even set of test-row
    copies (and, if Z, two puncture faces carrying Z) in which every tested
    letter can be paired without forbidden crossings?"""
    X = f | p; h = g & ~f
    for nf, dart, allm, dummies in embeddings(h):
        anyface = {}
        for (a, b), fc in dart.items(): anyface.setdefault(a, fc)
        parts = {k: partition(nf, dart, allm, dummies, k) for k in el(X)}
        punct = [(None, None)] if not Z else [(a, b) for a in range(nf) for b in range(a + 1, nf)]
        for a, b in punct:
            eqs = [((1 << nf) - 1, 0)]
            for k in el(X):
                P = parts[k]; i, j = E[k]
                comps = {}
                for fc in range(nf): comps.setdefault(P[fc], []).append(fc)
                for c, fcs in comps.items():
                    m = sum(1 << fc for fc in fcs)
                    rhs = (P[anyface[i]] == c) ^ (P[anyface[j]] == c)
                    if Z >> k & 1: rhs ^= (P[a] == c) ^ (P[b] == c)
                    eqs.append((m, int(rhs)))
            piv = {}; ok = True
            for mm, rh in eqs:
                while mm:
                    hh = mm.bit_length() - 1
                    if hh in piv: mm ^= piv[hh][0]; rh ^= piv[hh][1]
                    else: piv[hh] = (mm, rh); break
                else:
                    if rh: ok = False; break
            if ok: return True
    return False

def why(g, f, p):
    c = excl_closure(g, f, p)
    if c: return c
    if excl_switch(g, f, p): return 'switch'
    if drawable(g, f, p): return 'faces'
    return None

# ---------- subset lattice helpers ----------
def up_closure(n, gens):
    a = np.zeros(1 << n, dtype=bool); a[list(gens)] = True if gens else False
    for i in range(n):
        b = 1 << i
        idx = np.arange(1 << n); sel = (idx & b) == 0
        a[idx[sel] | b] |= a[idx[sel]]
    return a
def down_closure(n, gens):
    a = np.zeros(1 << n, dtype=bool)
    if gens: a[list(gens)] = True
    for i in range(n):
        b = 1 << i
        idx = np.arange(1 << n); sel = (idx & b) != 0
        a[idx[sel] ^ b] |= a[idx[sel]]
    return a

def to_local(m, pos): return sum(1 << pos[k] for k in el(m) if k in pos)

# ---------- main ----------
def main(certdir, logfile):
    graphs = [4060, 4061, 4063, 4095, 8157, 8159, 8191, 15871, 16383, 32767, 5887, 6143, 6142]
    tr = {}
    for line in open(logfile):
        if line.startswith('trace'):
            _, g, f, q, rest = line.split(' ', 4)
            tr.setdefault(int(g), []).append((int(f), int(q), json.loads(rest)))
    summary = {}
    for g in graphs:
        t0 = time.time()
        S, pairs, part, basis = forms(g)
        for s, (r, v) in S.items():
            res = realize_construction(g, s, 0, pack_merged(pairs, v), r)
            assert res == 'ok', (g, s, res)
        if g == 5871:
            Dl, Al = [], []
        else:
            Dl, Al = json.load(open('%s/cert%d.json' % (certdir, g)))
        for f, p, x in Dl:
            res = realize_construction(g, f, p, x, 6); assert res == 'ok', (g, f, p, res)
        cnt = {}
        for row in Al:
            f, p, t = row[:3]
            if t == 8:
                res = realize_construction(g, f, p, row[3], 8); assert res == 'ok', (g, f, p, res)
                B = row[4][1:]; assert len(B) == 4
                for c in range(1, 16):
                    Z = 0
                    for i in range(4):
                        if c >> i & 1: Z ^= B[i]
                    assert Z and Z & ~(f | p) == 0 and drawable(g, f, p, Z), (g, f, p, B, c)
            else:
                w = why(g, f, p)
                assert w == t, (g, f, p, t, w)
            cnt[t] = cnt.get(t, 0) + 1
        for f, q, B in tr.get(g, []):
            assert len(B) == 4
            assert why(g, f, q) is None
            for c in range(1, 16):
                Z = 0
                for i in range(4):
                    if c >> i & 1: Z ^= B[i]
                assert Z and drawable(g, f, q, Z), (g, f, q, B, c)
        # coverage
        A = autos(g); seen = set(); nreps = 0; trace_needed = []; uncovered = []
        for f in range(1 << NE):
            if f & ~g or f in seen: continue
            seen |= {img(f, t) for t in A}; nreps += 1
            pr, pt, bs = signed_space(g, f)
            if pt is None: continue          # no signed core matrix with f commuting
            rest = el(g & ~f); n = len(rest); pos = {k: i for i, k in enumerate(rest)}
            light = [to_local(s & ~f, pos) for s in S if s & f == f] + [to_local(pp, pos) for ff, pp, x in Dl if ff == f]
            heavy = [to_local(pp, pos) for ff, pp, t, *_ in Al if ff == f and t == 8]
            bad = [to_local(pp, pos) for ff, pp, t, *_ in Al if ff == f and t != 8]
            U = up_closure(n, light); UH = up_closure(n, light + heavy); Dn = down_closure(n, bad)
            if not np.all(UH | Dn):
                uncovered.append((f, int(np.nonzero(~(UH | Dn))[0][0]))); continue
            # light-free sets must be excluded or carry a lower bound 16:
            # maximal light-free sets
            free = ~U
            idx = np.arange(1 << n)
            maximal = free.copy()
            for i in range(n):
                b = 1 << i; sel = (idx & b) == 0
                maximal[idx[sel]] &= ~free[idx[sel] | b]
            for qloc in np.nonzero(maximal)[0]:
                q = sum(1 << rest[i] for i in range(n) if qloc >> i & 1)
                if why(g, f, q) is None: trace_needed.append((f, q))
        tl = {(f, q) for f, q, B in tr.get(g, [])}
        assert not uncovered, (g, uncovered[:5])
        assert set(trace_needed) <= tl, (g, set(trace_needed) - tl)
        summary[g] = dict(forms=len(S), splits=len(Dl), labels=cnt, f_reps=nreps,
                          trace_needed=len(trace_needed), secs=round(time.time() - t0))
        print(g, summary[g], flush=True)
    json.dump({str(k): v for k, v in summary.items()}, open('my_six.json', 'w'), indent=1)

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
