"""Rechecks Report 19's 512-phase figures from its pinned data (my code, Jan 1 2027). Usage: python3 -I r19_tape.py
Data read with git from commit 4c81047f: new/fork-beal/after/joint/common/inputs.json (the 512 phase inputs X_i and the 17
label tables on 64 inputs, one-based in the pinned order). The chart, actors, D and F are as printed in REPORT.md
sections 4, 7 and 10. No peer code is run."""
import sys; sys.dont_write_bytecode = True
import os, re, json, itertools, subprocess, functools
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE)); C19 = '4c81047f170bcc0ee74dfa3381156a393cdfd3c2'
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
blob = lambda p: subprocess.run(['git', 'cat-file', 'blob', f'{C19}:{p}'], cwd=ROOT, capture_output=True, text=True, check=True).stdout
d = json.loads(blob('new/fork-beal/after/joint/common/inputs.json')); X = d['X']; LAB = d['labels']
rep = blob('new/fork-beal/after/joint/REPORT.md')
cols10 = [36, 20, 11, 4, 2, 1, 128, 64, 512, 256]
def B(x, y):
    a = 0
    for i in range(10):
        if x >> i & 1: a ^= cols10[i]
    return bin(a & y).count('1') % 2
T = lambda a, x: x ^ a if B(a, x) else x
D = [32, 16, 8, 52, 10, 9]; F = [1, 1, 2, 4, 8, 8]
lin = lambda cols, x: functools.reduce(lambda u, v: u ^ v, [cols[i] for i in range(6) if x >> i & 1], 0)
acts = [140, 538, 553, 708, 884]
h = lambda x: bin(51 & x).count('1') % 2
s = [(-1) ** h(x) for x in X]
report("source: the report prints the chart, the five actors, D = (32,16,8,52,10,9), F = (1,1,2,4,8,8) and the question h = 51.X",
       all(k in rep for k in ('$(36,20,11,4,2,1,128,64,512,256)$', '$140,538,553,708,884$', '$(32,16,8,52,10,9)$', '$(1,1,2,4,8,8)$', '$h_i=51\\cdot X_i$')))
report("section 7.2: the five mutually silent actors take every clean input X to (DX, FX)",
       all(B(a, b) == 0 for a, b in itertools.combinations(acts, 2)) and all(functools.reduce(lambda y, a: T(a, y), acts, x) == lin(D, x) | lin(F, x) << 6 for x in range(64)))
# ---- theorem 19.3 on the tape ----
report("theorem 19.3: the signed sums on the two residues modulo 2 are -20 and +20, so no nonconstant public quotient both preserves the crossing and updates on the next phase",
       (sum(s[0::2]), sum(s[1::2])) == (-20, 20))
# ---- the 17 records ----
def balanced(fam):
    cells = {}
    for i, x in enumerate(X): cells.setdefault(tuple(LAB[f][x] for f in fam), []).append(s[i])
    return all(sum(v) == 0 for v in cells.values())
report("the 17 records: each is balanced on the 512 starts (zero signed mass in every cell)", all(balanced([f]) for f in range(17)))
comp = {(a, b) for a, b in itertools.combinations(range(17), 2) if balanced([a, b])}
adj = {a: {b for b in range(17) if (min(a, b), max(a, b)) in comp} for a in range(17)}
cliques = []
def bk(R, P, Xs):
    if not P and not Xs: cliques.append(sorted(R)); return
    for v in list(P): bk(R | {v}, P & adj[v], Xs & adj[v]); P = P - {v}; Xs = Xs | {v}
bk(set(), set(range(17)), set())
menus = sorted(sorted(x + 1 for x in c) for c in cliques)
want = sorted([[1, 2, 5, 17], [8, 9], [8, 10]] + [[11, j] for j in range(12, 16)] + [[3], [4], [6], [7], [16]])
report("theorem 19.2: the maximal compatible families are exactly the twelve stated menus {1,2,5,17}, {8,9}, {8,10}, {11,j} (12 <= j <= 15), {3}, {4}, {6}, {7}, {16}; every clique of pairwise compatible records is jointly balanced",
       menus == want and all(balanced([x - 1 for x in sub]) for m in menus for k in range(1, len(m) + 1) for sub in itertools.combinations(m, k)),
       str(menus))
det = lambda fam: len({tuple(LAB[f][x] for f in fam) + (h(x),) for x in range(64)}) == len({tuple(LAB[f][x] for f in fam) for x in range(64)})
small = [c for k in (1, 2, 3) for c in itertools.combinations(range(17), k)]
four = [c for c in itertools.combinations(range(17), 4) if det(c)]
report("section 5: no family of one to three records (833 of them) determines the conserved bit on all 64 inputs; exactly twelve families of four do, among them {1, 9, 13, 16}; the union of all records has 22 labels",
       len(small) == 833 and not any(det(c) for c in small) and len(four) == 12 and (0, 8, 12, 15) in four
       and len({tuple(LAB[f][x] for f in range(17)) for x in range(64)}) == 22,
       f"{len(four)} four-record families; union labels {len({tuple(LAB[f][x] for f in range(17)) for x in range(64)})}")
# ---- theorem 19.4: the private tag and record 9 ----
tag = lambda x: lin(F, x)
ker = [x for x in range(64) if tag(x) == 0]
def maxmult(f):
    fib = {}
    for x in range(64): fib.setdefault((LAB[f][x], tag(x)), []).append(x)
    return max(len(v) for v in fib.values()), fib
occ_in = [sum(1 for x in range(64) if LAB[8][x] == c) for c in range(3)]
occ_ph = [sum(1 for x in X if LAB[8][x] == c) for c in range(3)]
mm9, fib9 = maxmult(8)
others = [maxmult(f)[0] for f in range(17) if f != 8]
pairs9 = [tuple(v) for v in fib9.values() if len(v) == 2]
def r(x):
    xb = [x >> i & 1 for i in range(6)]; t = [tag(x) >> i & 1 for i in range(4)]
    return (xb[4] + xb[0] * (t[0] + t[1] + t[2] + t[3] + t[0] * (t[1] + t[2]))) % 2
diffs = []
for tv in range(16):
    ps = sorted({(min(a, b), max(a, b)) for (a, b) in pairs9 if tag(a) == tv})
    diffs.append(ps[0][0] ^ ps[0][1] if ps else None)
report("theorem 19.4: tag kernel {0,3,48,51}; record 9 has occupancies 14, 25, 25 on inputs and 126, 198, 188 on phases, joint multiplicity at most 2 with the tag; every other record has a four-input collision",
       ker == [0, 3, 48, 51] and occ_in == [14, 25, 25] and occ_ph == [126, 198, 188] and mm9 == 2 and all(m == 4 for m in others),
       f"occupancies {occ_in} / {occ_ph}; other maxima {sorted(set(others))}")
report("theorem 19.4: the supplement r = x4 + x0 (t0+t1+t2+t3+t0(t1+t2)) separates all 31 colliding pairs of record 9; the pair differences by tag 0..15 are 51,3,48,3,3,3,51,3,48,51,48,51,48,51,48,51",
       len(pairs9) == 31 and all(r(a) != r(b) for a, b in pairs9) and diffs == [51, 3, 48, 3, 3, 3, 51, 3, 48, 51, 48, 51, 48, 51, 48, 51], str(diffs))

# ---- section 6: exactly two products for the sealed supplement ----
W = [[x >> i & 1 for i in range(6)] + [int(LAB[8][x] != 0), int(LAB[8][x] == 2), 1] for x in range(64)]
aff = [[sum(W[x][k] for k in range(9) if m >> k & 1) % 2 for x in range(64)] for m in range(512)]
deltas = [a ^ b for a, b in pairs9]
cpat = {tuple(aff[m][a] ^ aff[m][b] for a, b in pairs9) for m in range(512)}
one_product = sum(1 for ma in range(512) for mb in range(ma, 512)
                  if tuple(1 ^ ((aff[ma][a] & aff[mb][a]) ^ (aff[ma][b] & aff[mb][b])) for a, b in pairs9) in cpat)
report("section 6: on the eight wires (six inputs, the two public code bits) no affine function and no ab + c with one product separates the 31 pairs; the stated r uses two, so the encoder price is exactly two",
       len(cpat) == 4 and not any(all(v) for v in cpat) and one_product == 0)
# ---- section 9: the continuing private bit on the seven products of circuit 9 ----
circ = json.loads(blob('new/fork-beal/after/joint/paid/circuits.json'))['9']
def wires(x):
    w = [x >> i & 1 for i in range(6)] + [1]
    for ma, mb in circ['gates']:
        w.append((sum(w[k] for k in range(len(w)) if ma >> k & 1) % 2) & (sum(w[k] for k in range(len(w)) if mb >> k & 1) % 2))
    return w
Sm = lambda w, m: sum(w[k] for k in range(len(w)) if m >> k & 1) % 2
enc = {}
for x in range(64): enc.setdefault(tuple(Sm(wires(x), m) for m in circ['out']), set()).add(LAB[8][x])
sig = {}
for x in range(64): sig.setdefault(LAB[8][x], set()).add(LAB[8][lin(D, x)])
tb = lambda x, i: tag(x) >> i & 1
report("section 9: circuit 9's two outputs encode record 9; under D the labels 1 and 2 swap and the tag moves as t' = (t3, t2, t1+t3, t0)",
       len(enc) == 3 and all(len(v) == 1 for v in enc.values()) and sig == {0: {0}, 1: {2}, 2: {1}}
       and all([tb(lin(D, x), i) for i in range(4)] == [tb(x, 3), tb(x, 2), tb(x, 1) ^ tb(x, 3), tb(x, 0)] for x in range(64)))
def sol(qf, upd, hdef):
    return (len({(tag(x), qf(x), LAB[8][x]) for x in range(64)}) == 64
            and all(qf(lin(D, x)) == upd(qf(x), [tb(x, i) for i in range(4)], hdef(x)) for x in range(64)))
q1 = lambda x: (lambda w: Sm(w, 14981) ^ (Sm(w, 15) & (Sm(w, 5810) ^ (Sm(w, 4) & Sm(w, 817)))))(wires(x))
u1 = lambda q, t, hh: q ^ t[1] ^ ((t[3] ^ hh) & (t[2] ^ ((t[1] ^ t[2] ^ t[3]) & hh)))
q2 = lambda x: (lambda w: Sm(w, 4241) ^ (Sm(w, 1) & (Sm(w, 2178) ^ (Sm(w, 50) & Sm(w, 10124)))))(wires(x))
u2 = lambda q, t, hh: q ^ t[1] ^ ((t[2] ^ t[3]) & (t[0] ^ hh ^ ((t[0] ^ t[3]) & (t[0] ^ t[1] ^ t[2] ^ hh))))
report("section 9: both displayed one-bit codes (hint [L=2], and hint [L=1]) are injective together with the tag and the label, and update exactly by their displayed laws under D; each law has two products, as does each load on the circuit-9 wires",
       sol(q1, u1, lambda x: int(LAB[8][x] == 2)) and sol(q2, u2, lambda x: int(LAB[8][x] == 1)))
def hint_ok(code, hdef):
    seen = {}
    for x in range(64):
        k = (tag(x), code(x), hdef(x)); v = code(lin(D, x))
        if seen.setdefault(k, v) != v: return False
    return True
hints = {0: lambda x: int(LAB[8][x] == 0), 1: lambda x: int(LAB[8][x] == 1), 2: lambda x: int(LAB[8][x] == 2)}
wit = {0: (12, 15), 1: (24, 27), 2: (0, 3)}
report("section 9: the sealed code r of section 6 fails every binary hint; the stated witnesses (12,15), (24,27), (0,3) have equal old data and equal hint but unequal next r",
       not any(hint_ok(r, hd) for hd in hints.values())
       and all((tag(a), r(a), hints[k](a)) == (tag(b), r(b), hints[k](b)) and r(lin(D, a)) != r(lin(D, b)) for k, (a, b) in wit.items()))
cyc = [12]
while len(cyc) < 5: cyc.append(lin(D, cyc[-1]))
labs = [LAB[8][x] for x in cyc[:4]]
no_code = not any(all(qv[i] != qv[j] for i, j in ((0, 2), (1, 3))) and len({(qv[i], qv[(i + 1) % 4]) for i in range(4)}) == len({qv[i] for i in range(4)})
                  for qv in itertools.product((0, 1), repeat=4))
report("section 6: tag 6 is fixed and its four inputs cycle 12, 60, 63, 15 with labels 2, 1, 2, 1; no one-bit private code can update from the tag alone (constant or refusal-only hint)",
       cyc == [12, 60, 63, 15, 12] and labs == [2, 1, 2, 1] and all(tag(x) == 6 for x in cyc) and no_code)

# ---- section 9: which hints allow a one-bit code, and the exact prices (lower bounds) ----
Dx = [lin(D, x) for x in range(64)]
fibT = {}
for x in range(64): fibT.setdefault(tag(x), []).append(x)
Mt = {tv: tag(Dx[xs[0]]) for tv, xs in fibT.items()}
cycT, seenT = [], set()
for tv in range(16):
    if tv in seenT: continue
    cyc_ = [tv]; seenT.add(tv)
    while Mt[cyc_[-1]] != tv: cyc_.append(Mt[cyc_[-1]]); seenT.add(cyc_[-1])
    cycT.append(cyc_)
def colourings(tv):
    xs = fibT[tv]
    return [dict(zip(xs, bits)) for bits in itertools.product((0, 1), repeat=4)
            if all(bits[i] != bits[j] for i, j in itertools.combinations(range(4), 2) if LAB[8][xs[i]] == LAB[8][xs[j]])]
def compatible(qa, qb, tv, hd):
    nxt = {}
    for x in fibT[tv]:
        if nxt.setdefault((qa[x], hd(x)), qb[Dx[x]]) != qb[Dx[x]]: return False
    return True
def count_codes(hd):
    total = 1
    for cyc_ in cycT:
        opts = [colourings(tv) for tv in cyc_]; cnt = 0
        for q0 in opts[0]:
            cur = [q0]
            for i in range(1, len(cyc_)): cur = [qb for qa in cur for qb in opts[i] if compatible(qa, qb, cyc_[i - 1], hd)]
            cnt += sum(1 for qa in cur if compatible(qa, q0, cyc_[-1], hd))
        total *= cnt
    return total
hintsall = {'constant': lambda x: 0, '[L=0]': hints[0], '[L=1]': hints[1], '[L=2]': hints[2]}
counts = {k: count_codes(hd) for k, hd in hintsall.items()}
report("section 9: exact count of one-bit private codes (injective with tag and label, updating from tag, code and one hint bit): none with a constant hint or with [L=0], 2^29 each with [L=1] and [L=2]",
       counts == {'constant': 0, '[L=0]': 0, '[L=1]': 2 ** 29, '[L=2]': 2 ** 29}, str(counts))
def basis_of(vecs):
    bas = {}
    for v in vecs:
        for pv in sorted(bas, reverse=True):
            if v >> pv & 1: v ^= bas[pv]
        if v:
            pv = v.bit_length() - 1
            for qv in list(bas):
                if bas[qv] >> pv & 1: bas[qv] ^= v
            bas[pv] = v
    return bas
def toggle_constraints(hd, gens):
    """constraints on the toggle z (a function on the 32 points t + 16h) over valid codes in span(gens); None if no valid code"""
    pi = [tag(x) | (hd(x) << 4) for x in range(64)]; nq = len(gens)
    qcol = lambda x: sum(1 << k for k, g in enumerate(gens) if g >> x & 1)
    rows = [((qcol(x) ^ qcol(Dx[x])) << 32 | (1 << pi[x]), 0) for x in range(64)] + [((qcol(a) ^ qcol(b)) << 32, 1) for a, b in pairs9]
    bas = {}
    for v, cc in rows:
        for pv in sorted(bas, reverse=True):
            if v >> pv & 1: v ^= bas[pv][0]; cc ^= bas[pv][1]
        if v:
            pv = v.bit_length() - 1
            for qv in list(bas):
                if bas[qv][0] >> pv & 1: bas[qv] = (bas[qv][0] ^ v, bas[qv][1] ^ cc)
            bas[pv] = (v, cc)
        elif cc: return None
    return [(v, cc) for pv, (v, cc) in bas.items() if pv < 32], pi
var5 = [sum(1 << pt for pt in range(32) if pt >> i & 1) for i in range(5)]; ONES32 = (1 << 32) - 1
aff5 = [functools.reduce(lambda u, v: u ^ v, [var5[i] for i in range(5) if m >> i & 1], ONES32 if m >> 5 & 1 else 0) for m in range(64)]
mons = [ONES32] + var5 + [var5[i] & var5[j] for i in range(5) for j in range(i)]
minw = min(bin(functools.reduce(lambda u, v: u ^ v, [mons[k] for k in range(16) if cw >> k & 1], 0)).count('1') for cw in range(1, 1 << 16))
MC1 = {a & b ^ cc for a in aff5 for b in aff5 for cc in aff5}
allq = [1 << x for x in range(64)]
cov = {k: len({tag(a) | (hd(a) << 4) for a, b in pairs9}) for k, hd in (('[L=1]', hints[1]), ('[L=2]', hints[2]))}
noMC1 = all(not any(all(bin(f & v).count('1') % 2 == cc for v, cc in toggle_constraints(hd, allq)[0]) for f in MC1) for hd in (hints[1], hints[2]))
report("section 9.2: every code needs at least two products per update: the update must flip on the 28 of 32 points (t,h) covered by pairs, a nonzero polynomial of degree <= 2 on five bits has weight >= 8, so an update with <= 2 products is q + z(t,h); no feasible toggle z (over all 2^29 codes, by elimination) has <= 1 product (9,984 functions tried)",
       cov == {'[L=1]': 28, '[L=2]': 28} and minw == 8 and len(MC1) == 9984 and noMC1)
Wcols = [sum(wires(x)[k] << x for x in range(64)) for k in range(14)]
Wv = list(basis_of(Wcols).values())
pairvec = lambda f: sum(((f >> a ^ f >> b) & 1) << k for k, (a, b) in enumerate(pairs9))
pb = basis_of([pairvec(w) for w in Wv]); onesv = (1 << 31) - 1
for pv in sorted(pb, reverse=True):
    if onesv >> pv & 1: onesv ^= pb[pv]
report("section 9.2: no valid code is affine in the 14 loader wires (x, 1, the seven products of circuit 9), so loading costs at least one product", len(Wv) == 14 and onesv != 0)
import numpy as np
A5 = np.array(aff5, dtype=np.uint64); T1 = sorted({a & b for a in aff5 for b in aff5}); reps = set()
for u in T1:
    sp = np.concatenate([A5, A5 ^ np.uint64(u)]); prod = np.unique((sp[:, None] & sp[None, :]).ravel() ^ np.uint64(u))
    reps.update((prod[:, None] ^ A5[None, :]).min(axis=1).tolist())
reps = np.array(sorted(reps), dtype=np.uint64)
elems = [0]
for v in Wv: elems += [e ^ v for e in elems]
firsts = {}
for a in elems: firsts.setdefault(min(a, a ^ ((1 << 64) - 1)), a)
affsig = [ONES32] + var5
feasible_a = {}; mc2_hits = {}
for hk, hd in (('[L=1]', hints[1]), ('[L=2]', hints[2])):
    fa = hit = 0
    for a in firsts.values():
        out_ = toggle_constraints(hd, list(basis_of([a & w for w in Wv] + Wv).values()))
        if out_ is None: continue
        fa += 1; zc = out_[0]; piv = []; red = []
        for v, cc in zc:
            sg = sum((bin(v & g).count('1') % 2) << k for k, g in enumerate(affsig))
            for (bs, bv, bc) in piv:
                if sg >> (bs.bit_length() - 1) & 1: sg ^= bs; v ^= bv; cc ^= bc
            if sg: piv.append((sg, v, cc)); piv.sort(key=lambda t_: -t_[0])
            else: red.append((v, cc))
        okm = np.ones(len(reps), dtype=bool)
        for v, cc in red: okm &= (np.bitwise_count(reps & np.uint64(v)) % 2) == cc
        hit += bool(okm.any())
    feasible_a[hk] = fa; mc2_hits[hk] = hit
report("section 9.2: no code loadable with one product on the loader wires has an update with <= 2 products (all 8,192 first factors; 28,304 two-product classes modulo affine); hence the joint price of loading and k >= 1 steps is at least min(1 + 3k, 2 + 2k) = 2 + 2k, and the construction attains it",
       len(firsts) == 8192 and len(reps) == 28304 and mc2_hits == {'[L=1]': 0, '[L=2]': 0} and all(v > 0 for v in feasible_a.values()),
       f"first factors with some valid code: {feasible_a}")
q3 = lambda x: (lambda w: Sm(w, 1056) ^ (Sm(w, 540) & Sm(w, 14464)))(wires(x))
def some_update(code, hd):
    seen_ = {}
    return len({(tag(x), code(x), LAB[8][x]) for x in range(64)}) == 64 and all(seen_.setdefault((tag(x), code(x), hd(x)), code(Dx[x])) == code(Dx[x]) for x in range(64))
report("section 9.1: the scratch loader [1056] + [540][14464] costs one product and admits an update under either successful hint",
       some_update(q3, hints[1]) and some_update(q3, hints[2]))

# ---- the common audit, sections 2 and 3 (common/README.md), and the bill of section 10 ----
aud = blob('new/fork-beal/after/joint/common/README.md')
report("source: the common audit states the hit masks 15,18,33,11,8, the parity mask 63, the six sets (720 words), the printed table and the installed six- and seven-turn words",
       all(k in aud for k in ('$15,18,33,11,8$', 'mask 63', 'exactly six sets, or 720 ordered words', '$258178687/293395200$', '$844,474,489,260,180,960$', 'actor $719$', '$U=377186465/377213922$', '$U=6042931/6799104$')))
trace = lambda x, word: tuple(B(a, x) for a in word)
masks = [sum(B(a, 1 << i) << i for i in range(6)) for a in acts]
odd5 = [cc for cc in range(1, 32) if bin(cc).count('1') % 2]
sets6 = [S for S in itertools.combinations(odd5, 5) if all(bin(a & b).count('1') % 2 == 0 for a, b in itertools.combinations(S, 2))]
words6 = [[functools.reduce(lambda u, v: u ^ v, [acts[i] for i in range(5) if cc >> i & 1], 0) for cc in S] for S in sets6]
same_transport = all(functools.reduce(lambda y, a: T(a, y), list(pw), x) == functools.reduce(lambda y, a: T(a, y), acts, x)
                     for w in words6 for pw in itertools.permutations(w) for x in range(64))
par63 = lambda x: bin(63 & x).count('1') % 2
report("common 2: the hit masks of the printed word are 15, 18, 33, 11, 8; its trace has 32 values with kernel {0, 51}; every record splits some pair x, x+51; the orthonormal odd coefficient sets are exactly six, all 720 ordered words give the printed transport, and for all of them the moved parity is mask 63",
       masks == [15, 18, 33, 11, 8] and [x for x in range(64) if trace(x, acts) == (0,) * 5] == [0, 51] and len({trace(x, acts) for x in range(64)}) == 32
       and all(any(LAB[f][x] != LAB[f][x ^ 51] for x in range(64)) for f in range(17)) and len(sets6) == 6 and same_transport
       and all(sum(trace(x, w)) % 2 == par63(x) for w in words6 for x in range(64)))
def Ucells(key):
    cells = {}
    for x in X: cells.setdefault(key(x), []).append((-1) ** h(x))
    return sum(Fr(len(v), 512) * (1 - Fr(sum(v), len(v)) ** 2) for v in cells.values()), cells
ev = [x for x in X if par63(x) == 0]; od = [x for x in X if par63(x) == 1]
u16, c16 = Ucells(lambda x: (LAB[15][x], par63(x)))
report("common 2: the parity holds 120/120 phases on even and 136/136 on odd; beside every one of the 17 records it breaks the crossing; record 16 comes closest at U = 377186465/377213922, with a joint cell of 83 positives and 84 negatives",
       (sum(1 for x in ev if h(x) == 0), sum(1 for x in ev if h(x)), sum(1 for x in od if h(x) == 0), sum(1 for x in od if h(x))) == (120, 120, 136, 136)
       and all(any(sum(v) != 0 for v in Ucells(lambda x, f=f: (LAB[f][x], par63(x)))[1].values()) for f in range(17))
       and u16 == Fr(377186465, 377213922) and any(sorted([v.count(1), v.count(-1)]) == [83, 84] for v in c16.values()))
m1 = sum(par63(lin(D, 1 << i)) << i for i in range(6)); m2 = sum(par63(lin(D, lin(D, 1 << i))) << i for i in range(6))
rows_t = {k: [0, 0] for k in range(6)}
for x in X: rows_t[sum(trace(x, acts))][h(x)] += 1
Us = [Ucells(lambda x, w=w: sum(trace(x, w)))[0] for w in words6]
lvl_ok = True
for w in words6:
    cnt = {}
    for x in X: cnt.setdefault(sum(trace(x, w)), [0, 0])[h(x)] += 1
    ks = sorted(cnt)
    good = sorted(Ss for rr in range(len(ks) + 1) for Ss in itertools.combinations(ks, rr) if sum(cnt[k][0] for k in Ss) == sum(cnt[k][1] for k in Ss))
    lvl_ok &= good == sorted([(), tuple(ks), tuple(k for k in ks if k % 2 == 0), tuple(k for k in ks if k % 2)])
pr = [i for i, S in enumerate(sets6) if sorted(words6[i]) == sorted(acts)]
report("common 2: fresh reissue on Dx and D^2x gives masks 15 and 12 (first and third XOR to 51); zero moves happen only at 0 and 51, and 0 is a present positive phase; the printed table is + 23,23,84,85,13,28 and - 0,36,91,100,29,0; the printed set uniquely maximizes U = 258178687/293395200 with the integer bill exposed; for all six sets the only balanced level sets of the bill are empty, full, even and odd",
       (m1, m2, 63 ^ m2) == (15, 12, 51) and [x for x in range(64) if sum(trace(x, acts)) == 0] == [0, 51] and h(0) == 0 and 0 in X
       and [rows_t[k][0] for k in range(6)] == [23, 23, 84, 85, 13, 28] and [rows_t[k][1] for k in range(6)] == [0, 36, 91, 100, 29, 0]
       and len(pr) == 1 and Us[pr[0]] == max(Us) == Fr(258178687, 293395200) and Us.count(max(Us)) == 1 and lvl_ok)
def run_w(word, x):
    k = 0
    for a in word: k += B(a, x); x = T(a, x)
    return x, k
six_w = [844, 474, 489, 260, 180, 960]; seven_w = six_w + [719]
cells6 = {}
for x in X: cells6.setdefault(run_w(six_w, x)[1], []).append((-1) ** h(x))
U6 = sum(Fr(len(v), 512) * (1 - Fr(sum(v), len(v)) ** 2) for v in cells6.values())
report("common 3: b = 960 is pure auxiliary and meets each actor; the six-turn word 844,474,489,260,180,960 agrees with the five on every clean start with even parity, differs on 512 of 1,024 full inputs, and its count is k + (k mod 2) with U = 6042931/6799104; adding 719 gives the five-turn map on all 1,024 inputs with even parity",
       960 & 63 == 0 and all(B(960, a) for a in acts) and all(run_w(six_w, x)[0] == run_w(acts, x)[0] and run_w(six_w, x)[1] % 2 == 0 for x in range(64))
       and sum(run_w(six_w, x)[0] != run_w(acts, x)[0] for x in range(1024)) == 512 and all(run_w(six_w, x)[1] == run_w(acts, x)[1] + run_w(acts, x)[1] % 2 for x in range(64))
       and U6 == Fr(6042931, 6799104) and all(run_w(seven_w, x)[0] == run_w(acts, x)[0] and run_w(seven_w, x)[1] % 2 == 0 for x in range(1024)))
seam = blob('new/fork-beal/after/joint/Seam.obl'); sl = seam.split('\n')
isj = lambda l: re.match(r'^\s*(prove|refute)\b', l)
sports = [q.strip() for q in re.search(r'port \[(.*?)\]', seam).group(1).split(',')]
sD = json.loads(re.search(r'compare = (\[\[.*?\]\])', seam).group(1)); spi = [sports.index(f'p{i}') for i in range(10)]; svi = [sports.index(f'v{k}') for k in range(6)]
Jv = lambda v: functools.reduce(lambda u, w: u ^ w, [cols10[i] for i in range(10) if v >> i & 1], 0)
report("section 10 bill, counted in the pinned Seam.obl: 1,062,346 bytes; 30,730 turns; 273 changes (273 x 512 = 139,776 scalar products); 18,975 profile XORs, 1,810 read XORs and 69 XORs inside judgments; 88 comparisons; 69 force and 53 coverage judgments; its table is the ten-column form with residents 14, 13, 11, 7, 16, 32",
       len(seam.encode()) == 1062346 and seam.count('turn(') == 30730 and seam.count('change(') == 273 and 273 * 512 == 139776
       and sum(l.count('other(') for l in sl if not l.startswith('read ') and not isj(l)) == 18975
       and sum(l.count('other(') for l in sl if l.startswith('read ') and not isj(l)) == 1810
       and sum(l.count('other(') for l in sl if isj(l)) == 69 and seam.count('compare(') == 88
       and len(re.findall(r'^\s*(prove|refute)\s+force\(', seam, re.M)) == 69 and len(re.findall(r'^\s*(prove|refute)\s+covers\(', seam, re.M)) == 53
       and [sum(sD[spi[j]][spi[i]] << j for j in range(10)) for i in range(10)] == cols10
       and [sum(sD[svi[k]][spi[i]] << i for i in range(10)) for k in range(6)] == [Jv(v) for v in (14, 13, 11, 7, 16, 32)])

# ---- common audit: the exact binary count of five moved bits, and of the repaired count ----
def anf_degree(tt, n):
    c = list(tt)
    for i in range(n):
        for m in range(1 << n):
            if m >> i & 1: c[m] ^= c[m ^ (1 << i)]
    return max((bin(m).count('1') for m in range(1 << n) if c[m]), default=-1)
def cnt_bits(a, b, c_, d_, e):
    hh = a ^ b ^ c_; q = ((a ^ c_) & (b ^ c_)) ^ c_; pp = hh ^ d_ ^ e; ss = ((hh ^ e) & (d_ ^ e)) ^ e
    return pp, q ^ ss, q & ss, q, ss
ins = list(itertools.product((0, 1), repeat=5))
formula_ok = all(a + b + c_ + d_ + e == cnt_bits(a, b, c_, d_, e)[0] + 2 * cnt_bits(a, b, c_, d_, e)[1] + 4 * cnt_bits(a, b, c_, d_, e)[2] for a, b, c_, d_, e in ins)
tt = lambda f: [f(*[m >> i & 1 for i in range(5)]) for m in range(32)]
high = tt(lambda *v: cnt_bits(*v)[2])
rep_ok = all((lambda k, pp, q, ss: (k + k % 2) == 2 * (pp ^ q ^ ss) + 4 * (((pp ^ q) & (pp ^ ss)) ^ pp))(sum(v), cnt_bits(*v)[0], cnt_bits(*v)[3], cnt_bits(*v)[4]) for v in ins)
high2 = tt(lambda *v: (lambda pp, q, ss: ((pp ^ q) & (pp ^ ss)) ^ pp)(cnt_bits(*v)[0], cnt_bits(*v)[3], cnt_bits(*v)[4]))
report("common audit: with h = a+b+c, q = (a+c)(b+c)+c, p = h+d+e, s = (h+e)(d+e)+e the count of five bits is (p, q+s, qs), using three products; the high bit qs has algebraic degree 4 and a circuit with k shared products has degree at most k + 1, so three are necessary; the five moved bits are independent (all 32 trace words occur), so this applies to the actual count; the repaired count k + (k mod 2) has digits 0, p+q+s, (p+q)(p+s)+p, whose high digit again has degree 4 and three products",
       formula_ok and anf_degree(high, 5) == 4 and len({trace(x, acts) for x in range(64)}) == 32 and rep_ok and anf_degree(high2, 5) == 4)

# ---- section 11: reversal of the issuance order ----
starts = X
def trace(order, x):
    hits = []; y = x
    for a in order: hits.append(B(a, y)); y = T(a, y)
    return y, hits
fwd = [trace(acts, x) for x in starts]; rev = [trace(acts[::-1], x) for x in starts]
hit_diff = sum(1 for (y1, h1), (y2, h2) in zip(fwd, rev) if h1 != h2)
list_diff = sum(1 for (y1, h1), (y2, h2) in zip(fwd, rev) if [a for a, b in zip(acts, h1) if b] != [a for a, b in zip(acts[::-1], h2) if b])
slot_diff = sum(1 for (y1, h1), (y2, h2) in zip(fwd, rev) if [(k, a) for k, (a, b) in enumerate(zip(acts, h1)) if b] != [(k, a) for k, (a, b) in enumerate(zip(acts[::-1], h2)) if b])
same_end = all(y1 == y2 and sum(h1) == sum(h2) for (y1, h1), (y2, h2) in zip(fwd, rev))
report("section 11: reversing the order of issuance keeps every endpoint and the bill, and changes the ordered hit string on 384 phases, the untimed list of effective profiles on 430, the slot-labelled sequence on 480",
       same_end and (hit_diff, list_diff, slot_diff) == (384, 430, 480), f"{hit_diff}, {list_diff}, {slot_diff}")
# ---- section 7.3: the erasure control ----
acc = []
for i, x in enumerate(starts):
    y = lin(D, x) | lin(F, x) << 6
    z = functools.reduce(lambda u, a: T(a, u), acts[::-1], y & 63)     # erase the private tag, then reverse
    acc.append(z == x)
pos = [s[i] for i in range(512) if acc[i]]; neg_cell = [s[i] for i in range(512) if not acc[i]]
report("section 7.3: erasing the private tag before the literal reversal accepts exactly 28 phases, all of positive sign; the failed cell has 228 positive and 256 negative phases; the folded area (weight of the failed cell times 1 - m^2) falls to 114/121 of the full value",
       sum(acc) == 28 and all(v == 1 for v in pos) and (neg_cell.count(1), neg_cell.count(-1)) == (228, 256) and (len(neg_cell) * (1 - Fr(sum(neg_cell), len(neg_cell)) ** 2)) / 512 == Fr(114, 121),
       f"accepted {sum(acc)}; failed cell +{neg_cell.count(1)} / -{neg_cell.count(-1)}")
# ---- section 3: the geometric crossing ----
w, dd = Fr(4, 147), Fr(6, 7)
f = lambda U: 3 * (dd * dd + U) ** 2 - 64 * U
report("section 3: 3(d^2+U)^2 = 64U with d = 6/7 has the root U = w = 4/147, and it is the only root on [0, w] (the left side minus the right is strictly decreasing there and positive at 0)",
       f(w) == 0 and f(Fr(0)) > 0 and 6 * (dd * dd + w) - 64 < 0)
print("PASS" if ok_all else "FAIL")
