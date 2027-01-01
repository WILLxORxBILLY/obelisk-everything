"""Build Common_9_Cycle.obl: one source, one model, for the relative sign of two runs of acts.
Agent-written, 2027-01-01.  Lane claude/turok-files.  Adds to Common_6..8 the framework chain's step 236 (cycle holonomy)
and step 282 (three hits, odd ring).  Every value is computed by multiplying charge words exactly.
Generators g_i: g_i^2 = 1, g_i g_j = (-1)^B(i,j) g_j g_i.  Eight .obl words only; one model per file.
Writes Common_9_Cycle.obl and replay.json into the folder it is run from."""
import itertools, json
def mono_mul(s, t, C):
    w = list(s) + list(t); sign = 1; changed = True
    while changed:
        changed = False
        for k in range(len(w) - 1):
            if w[k] > w[k+1]:
                if C[w[k]][w[k+1]]: sign = -sign
                w[k], w[k+1] = w[k+1], w[k]; changed = True
        k = 0; out = []
        while k < len(w):
            if k + 1 < len(w) and w[k] == w[k+1]: k += 2; changed = True
            else: out.append(w[k]); k += 1
        w = out
    return sign, tuple(w)
def mul(A, B, C):
    R = {}
    for s, a in A.items():
        for t, b in B.items():
            sg, m = mono_mul(s, t, C); R[m] = R.get(m, 0) + sg*a*b
    return {m: c for m, c in R.items() if c}
def key(A): return tuple(sorted(A.items()))
def neg(A): return {m: -c for m, c in A.items()}
def gen(i): return {(i,): 1}
def contact(i, a, j, b): return {(i,): a, (j,): b}          # (a g_i + b g_j)/sqrt2, the 1/sqrt2 dropped
def word(letters, U, C):
    W = {(): 1}
    for l in letters: W = mul(W, U[l], C)
    return W
def act(letters, U, C, n):
    """Signed conjugation W g W^-1 on every parent, scale 2^len removed (each contact squares to 2 before scaling)."""
    W = word(letters, U, C); Wr = word(letters[::-1], U, C); f = 2 ** len(letters); out = []
    for g in range(n):
        A = mul(mul(W, gen(g), C), Wr, C); assert all(c % f == 0 for c in A.values()); out.append(key({m: c // f for m, c in A.items()}))
    return tuple(out)
rows = []; names = []
# ---------- Piece H (step 236): parents x, y, z all other; contacts e0 = a0 x + b0 y, e1 = a1 y + b1 z, e2 = a2 x + b2 z ----------
CH = [[int(i != j) for j in range(3)] for i in range(3)]
for s in itertools.product((1, -1), repeat=6):
    a0, b0, a1, b1, a2, b2 = s
    U = {'0': contact(0, a0, 1, b0), '1': contact(1, a1, 2, b1), '2': contact(0, a2, 2, b2)}
    w1, w2 = '0102', '2010'                                     # same calls, step 236's W1 and W2
    assert act(w1, U, CH, 3) == act(w2, U, CH, 3)               # same signed action
    W1, W2 = word(w1, U, CH), word(w2, U, CH)
    lam = 0 if key(W1) == key(W2) else 1 if key(W1) == key(neg(W2)) else None; assert lam is not None
    twist = int((-a0*b0)*(-a1*b1)*(-a2*b2) == -1)             # holonomy -1
    ident = act('', U, CH, 3)
    order = next(k for k in range(1, 9) if act('012' * k, U, CH, 3) == ident)
    assert order == (4 if twist else 2)
    names.append('h' + ''.join('0' if v == 1 else '1' for v in s))
    rows.append(dict(P=0, c=(0, 0, 0, 1, 1, 1), o=0, sg=tuple(int(v == -1) for v in s), k=(0,)*6,
                     both=0, same=0, tri=0, hol=twist, loop4=int(order == 4), lam=lam))
# ---------- Piece P (step 282): target x = g0, residents a, b, c = g1, g2, g3; a hit by r on T is real iff B(T, r) = 1 and gives r*T ----------
pairs = [('abc', 'cba'), ('acb', 'bca'), ('bac', 'cab')]
idx = {'x': 0, 'a': 1, 'b': 2, 'c': 3}
def B(C, m, r): return sum(C[i][r] for i in m) % 2
for cx in itertools.product((0, 1), repeat=3):
    for cr in itertools.product((0, 1), repeat=3):              # (ab, bc, ac)
        C = [[0]*4 for _ in range(4)]
        for (i, j), v in zip([(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (1, 3)], cx + cr): C[i][j] = C[j][i] = v
        for oi, pr in enumerate(pairs):
            ends = []; ks = []
            for run in pr:
                T = {(0,): 1}; real = 1; kk = []
                for l in run:
                    r = idx[l]; m = next(iter(T)); cross = B(C, m, r); kk.append(cross)
                    if cross: T = mul(gen(r), T, C)
                    else: real = 0
                ends.append((T, real)); ks += kk
            (T1, r1), (T2, r2) = ends
            both = r1 * r2
            same = int(both and set(T1) == set(T2))
            lam = 0
            if same: lam = 0 if key(T1) == key(T2) else 1
            names.append('p' + ''.join(map(str, cx + cr)) + '_' + pr[0])
            rows.append(dict(P=1, c=cx + cr, o=oi, sg=(0,)*6, k=tuple(ks), both=both, same=same,
                             tri=int(cr == (1, 1, 1)), hol=0, loop4=0, lam=lam))
n = len(rows)
R = {'one': [1]*n, 'pieceP': [r['P'] for r in rows]}
for j, nm in enumerate(['c_xa', 'c_xb', 'c_xc', 'c_ab', 'c_bc', 'c_ac']): R[nm] = [r['c'][j] for r in rows]
R['o_hi'] = [r['o'] >> 1 for r in rows]; R['o_lo'] = [r['o'] & 1 for r in rows]
for j, nm in enumerate(['s_a0', 's_b0', 's_a1', 's_b1', 's_a2', 's_b2']): R[nm] = [r['sg'][j] for r in rows]
for j, nm in enumerate(['k1', 'k2', 'k3', 'k4', 'k5', 'k6']): R[nm] = [r['k'][j] for r in rows]
for nm in ['both', 'same', 'tri', 'hol', 'loop4', 'lam']: R[nm] = [r[nm] for r in rows]
R['pusey'] = [int(nm == 'p101111_abc') for nm in names]; assert sum(R['pusey']) == 1
CMP = 'c_xa, c_xb, c_xc, c_ab, c_bc, c_ac'; ORD = 'o_hi, o_lo'; SG = 's_a0, s_b0, s_a1, s_b1, s_a2, s_b2'; K = 'k1, k2, k3, k4, k5, k6'
H_ = 'other(one, pieceP)'
J = [
 '# Part 1. Order record and comparisons (step 236).  On a cycle of contacts they leave the relative sign open.',
 f'refute covers([pieceP, {CMP}, {ORD}], lam)',
 '# One holonomy bit more closes it, on both pieces at once.',
 f'prove covers([pieceP, {CMP}, {ORD}, hol], lam)',
 f'prove force({H_}, 1, other(lam, hol), 0)',
 '# An ordinary signed readout sees the bit: the loop e0 e1 e2 needs four turns to act as nothing, not two.  No comparison sees it.',
 'prove covers([pieceP, loop4], hol)',
 f'refute covers([pieceP, {CMP}, {ORD}], hol)',
 '# Part 2. Per-act record (the signed lift of each contact).  Whole, it fixes the sign; with one sign left out it does not.',
 f'prove covers([pieceP, {SG}, {CMP}, {ORD}], lam)',
 f'refute covers([pieceP, s_a0, s_b0, s_a1, s_b1, s_a2, {CMP}, {ORD}], lam)',
 '# Part 3. Three hits (step 282).  Two orders that both happen end at the same meaning.',
 'prove force(change(pieceP, both), 1, same, 1)',
 '# With an odd ring among the residents the two orders leave opposite signs; with two colours they leave none.',
 'prove force(change(both, tri), 1, lam, 1)',
 'prove force(change(both, other(one, tri)), 1, lam, 0)',
 '# The chain\'s own instance: a, b, c all other, x other to a and c and silent to b.  abc and cba both happen and leave opposite signs.',
 'prove force(pusey, 1, both, 1)',
 'prove force(pusey, 1, lam, 1)',
 '# On the three-hit piece the comparisons and the order record fix the sign (Part 2\'s covers, with s_* zero here); the per-act record (which hits were real) does not.',
 f'refute covers([pieceP, {SG}, {K}], lam)',
 f'refute covers([pieceP, {SG}, {ORD}, {K}], lam)',
 '# Part 4. Of the three records, what each fixes alone: none.  With s_* kept, every witness below is a pair of three-hit cases.',
 f'refute covers([pieceP, {SG}, {CMP}], lam)',
 f'refute covers([pieceP, {SG}, {ORD}], lam)',
 f'refute covers([pieceP, {SG}], lam)',
 '# And on the cycle piece neither the comparisons nor the order record alone: the witnesses are pairs of cycle cases.',
 f'refute covers([pieceP, {CMP}], lam)',
 f'refute covers([pieceP, {ORD}], lam)',
]
notes = [
 'One source for the relative sign of two runs: Common_6..8 plus the chain\'s steps 236 and 282.  Agent-written, 2027-01-01.  Generated by gen11.py.',
 'Eight words only.  One model.  Charge words g_i: g_i^2 = 1, g_i g_j = (-1)^B g_j g_i.  lam = 1 when the two runs end at opposite operators.',
 'Piece H (pieceP = 0, cases h<six signs>): parents x, y, z all other (written in c_ab, c_bc, c_ac).  Contacts e0 = a0 x + b0 y, e1 = a1 y + b1 z, e2 = a2 x + b2 z;',
 '  s_* = 1 where the sign is minus.  Runs W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0 have one signed action.  hol = 1 when the holonomy (-a0 b0)(-a1 b1)(-a2 b2) is -1.',
 '  loop4 = 1 when the loop e0 e1 e2 needs four turns, not two, to act as nothing on the parents.',
 'Piece P (pieceP = 1, cases p<c_xa c_xb c_xc c_ab c_bc c_ac>_<order>): target x, residents a, b, c.  A hit by r on T is real iff B(T, r) = 1; it gives r T.',
 '  Each case is an order and its reverse (o_hi o_lo: abc/cba, acb/bca, bac/cab).  k1..k6 = cross bits of the six hits (the per-act record).',
 '  both = all six hits real.  same = both and the same meaning at the end.  tri = a, b, c all other (an odd ring).  pusey = the case p101111_abc.',
]
OUT = ['# ' + t for t in notes]
OUT.append(f'model Cycle {{ case [{", ".join(names)}] }}')
OUT.extend(f'read {k} = [{",".join(map(str, v))}]' for k, v in R.items())
OUT.extend(J)
open('Common_9_Cycle.obl', 'w').write('\n'.join(OUT) + '\n')
json.dump(dict(cases=names, reads=R), open('replay.json', 'w'), sort_keys=True)
print(n, 'cases', sum(1 for j in J if not j.startswith('#')), 'judgments')
