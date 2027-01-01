"""Rechecks Report 19's 512-phase figures from its pinned data (my code, Jan 1 2027). Usage: python3 -I r19_tape.py
Data read with git from commit 4c81047f: new/fork-beal/after/joint/common/inputs.json (the 512 phase inputs X_i and the 17
label tables on 64 inputs, one-based in the pinned order). The chart, actors, D and F are as printed in REPORT.md
sections 4, 7 and 10. No peer code is run."""
import sys; sys.dont_write_bytecode = True
import os, json, itertools, subprocess, functools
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
