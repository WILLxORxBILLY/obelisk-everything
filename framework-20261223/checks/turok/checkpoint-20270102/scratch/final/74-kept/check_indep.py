"""Independent replay of Common_15_Kept (gen17.py): another method.  Symmetries as matrices: x -> Mx + t with M invertible
over F2 (built from rows), a send as (direction, question, answer), its image by the formula q -> (M^T)^-1 q with the answer
flipped by q'.t; completion by trying every kept set of productive sends (a set fixed by every symmetry of the state), not
unions of orbits.  Reads keptX, nfX for X in F, A, L, T, and lab, are recomputed and compared with replay.json."""
import itertools, json, sys
sys.setrecursionlimit(10000)
par = lambda n: bin(n).count('1') & 1
def mv(M, x): return sum(par(M[i] & x) << i for i in range(3))
MATS = [M for M in itertools.product(range(8), repeat=3) if len({mv(M, x) for x in range(8)}) == 8]
assert len(MATS) == 168
def tr(M): return tuple(sum(((M[j] >> i) & 1) << j for j in range(3)) for i in range(3))
def inv(M): return next(N for N in MATS if all(mv(M, mv(N, x)) == x for x in range(8)))
MAPS = []
for M in MATS:
    Q = inv(tr(M))
    for t in range(8): MAPS.append((M, t, Q))
def on_set(g, U):
    M, t, _ = g; return frozenset(mv(M, x) ^ t for x in U)
def on_send(g, r, m):
    M, t, Q = g; d, q, v = m; q2 = mv(Q, q); return (d ^ r, q2, v ^ par(q2 & t))
def sends(A, B):
    out = []
    for d, S, R in ((0, A, B), (1, B, A)):
        for q in range(1, 8):
            vs = {par(q & x) for x in S}
            if len(vs) == 1:
                v = vs.pop(); keep = frozenset(x for x in R if par(q & x) == v)
                if keep and keep != R: out.append((d, q, v))
    return out
def apply(A, B, U):
    for d, q, v in U:
        if d == 0: B = frozenset(x for x in B if par(q & x) == v)
        else: A = frozenset(x for x in A if par(q & x) == v)
    return (A, B) if A and B else None
TE = {}
def ends(s):
    if s not in TE:
        m = sends(*s); TE[s] = {s} if not m else set().union(*(ends(apply(*s, [x])) for x in m))
    return TE[s]
def group(which):
    G = []
    for g in MAPS:
        M, t, _ = g
        if which == 'L' and t: continue
        if which == 'T' and M != (1, 2, 4): continue
        for r in ((0,) if which == 'A' else (0, 1)): G.append((g, r))
    return G
def acts(g, r, s):
    a, b = on_set(g, s[0]), on_set(g, s[1]); return (b, a) if r else (a, b)
def solve(G):
    memo = {}
    def stab(s, lab=None): return [(g, r) for g, r in G if acts(g, r, s) == s and (lab is None or acts(g, r, lab) == lab)]
    def nf(s, lab=None):
        key = (s, lab)
        if key in memo: return memo[key]
        pr = sends(*s)
        if not pr: memo[key] = True; return True
        H = stab(s, lab); ok = False
        for n in range(1, len(pr) + 1):
            for U in itertools.combinations(pr, n):
                Us = set(U)
                if any({on_send(g, r, m) for m in U} != Us for g, r in H): continue
                t = apply(*s, U)
                if t is not None and t != s and nf(t, lab): ok = True; break
            if ok: break
        memo[key] = ok; return ok
    def kept(s):
        H = stab(s); return any(all(acts(g, r, e) == e for g, r in H) for e in ends(s))
    return stab, nf, kept
R = json.load(open('replay.json'))
def unmask(m): return frozenset(x for x in range(8) if m >> x & 1)
cases = [tuple(unmask(int(v)) for v in c[1:].split('_')) for c in R['cases']]
bad = 0
for X in 'FALT':
    stab, nf, kept = solve(group(X))
    for s, r in zip(cases, R['rows']):
        if int(kept(s)) != r['kept' + X] or int(nf(s)) != r['nf' + X]: bad += 1
    if X == 'F':
        for s, r in zip(cases, R['rows']):
            if r['keptF']: continue
            H = stab(s); T = list(ends(s)); orb = []
            for e in T:
                o = frozenset(acts(g, rr, e) for g, rr in H)
                if o not in orb: orb.append(o)
            k = min(len(o) for o in orb)
            lab = int(any(nf(s, e) for o in orb if len(o) == k for e in o))
            bad += lab != r['lab'] or int(len(orb) == 1) != r['oneorb'] or r[f'lo{k}'] != 1
print(len(cases), 'cases; mismatches:', bad)
