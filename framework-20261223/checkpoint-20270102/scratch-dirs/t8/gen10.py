"""Build Common_8_Phase.obl: same-multiset contact orders whose signed conjugation agrees and whose literal phase differs.
Lane claude/turok-files of the joint handoff NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md (pin 20f037ea), proofs at 32e210f9.
Every value is computed by multiplying charge words exactly.  Generators g_i: g_i^2 = 1, g_i g_j = (-1)^C[i][j] g_j g_i.
A contact u = (a g_i + b g_j)/sqrt2 with g_i, g_j anticommuting, so u^2 = 1 and u^-1 = u.
Words of one multiset have one length L; the common factor 2^(-L/2) is dropped, so all coefficients are integers.
Writes Common_8_Phase.obl and replay.json into the folder it is run from."""
import itertools, json
def mono_mul(s, t, C):
    """Product of ordered monomials s, t (tuples of generator indices): returns (sign, sorted monomial)."""
    w = list(s) + list(t); sign = 1; i = 0
    # bubble sort with the commutation signs, then cancel equal neighbours (g^2 = 1)
    changed = True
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
def contact(i, a, j, b): return {(i,): a, (j,): b}
def word(letters, U, C):
    W = {(): 1}
    for l in letters: W = mul(W, U[l], C)
    return W
def act(letters, U, C, n):
    """Full signed conjugation action: image of every generator under W g W^-1 (W^-1 = reversed word)."""
    W = word(letters, U, C); Wr = word(letters[::-1], U, C)
    return tuple(key(mul(mul(W, gen(g), C), Wr, C)) for g in range(n))
def anti(n): return [[int(i != j) for j in range(n)] for i in range(n)]
class Ids:
    def __init__(s): s.d = {}
    def __call__(s, k): return s.d.setdefault(k, len(s.d))
def bits(vals, name):
    w = max(1, max(vals).bit_length()); return {f'{name}{b}': [(v >> (w-1-b)) & 1 for v in vals] for b in range(w)}
OUT = []; REPLAY = {}
def emit(model, names, R, J, notes):
    OUT.append(''); OUT.extend('# ' + t for t in notes)
    OUT.append(f'model {model} {{ case [{", ".join(names)}] }}')
    OUT.extend(f'read {k} = [{",".join(map(str, v))}]' for k, v in R.items())
    OUT.extend(J); REPLAY[model] = dict(cases=names, reads=R)
# ---------- Model Braid: 4 marks, one chart, three pairs of same-multiset words ----------
C = anti(4)
U = {'e': contact(0, 1, 1, 1), 'f': contact(2, 1, 3, 1),       # disjoint contacts {1,2}, {3,4}
     'g': contact(1, 1, 2, 1),                                   # {2,3}, same coefficient as e at mark 2
     'k': contact(1, -1, 2, 1)}                                  # {2,3}, opposite coefficient at mark 2
fams = [('ef', 'fe', 1), ('ege', 'geg', 1), ('eke', 'kek', 0)]    # kern = 1: disjoint, or equal shared coefficient
names = []; rows = []; ai = Ids(); li = Ids()
for fi, (w1, w2, kern) in enumerate(fams):
    W1 = word(w1, U, C); A1 = act(w1, U, C, 4)
    for o, w in enumerate((w1, w2)):
        W = word(w, U, C); A = act(w, U, C, 4)
        assert A == A1, w                                        # same signed action within each pair
        ph = 0 if key(W) == key(W1) else 1 if key(W) == key(neg(W1)) else None; assert ph is not None
        names.append('w_' + w); rows.append(dict(fam=fi, order=o, kern=kern, phase=ph, act=ai(A), lit=li(key(W))))
assert [r['phase'] for r in rows] == [0, 1, 0, 1, 0, 0]
R = {'one': [1]*6, 'fam_hi': [r['fam'] >> 1 for r in rows], 'fam_lo': [r['fam'] & 1 for r in rows],
     'order': [r['order'] for r in rows], 'kern': [r['kern'] for r in rows], 'phase': [r['phase'] for r in rows]}
R.update(bits([r['act'] for r in rows], 'act')); R.update(bits([r['lit'] for r in rows], 'lit'))
A_ = ', '.join(k for k in R if k.startswith('act')); L_ = ', '.join(k for k in R if k.startswith('lit'))
J = ['# B1. Inside each pair the two orders have one signed action: the action does not see the order, nor the phase.',
     f'refute covers([fam_hi, fam_lo, {A_}], order)', f'refute covers([fam_hi, fam_lo, {A_}], phase)',
     '# B2. The literal operator does see the phase.', f'prove covers([{L_}], phase)',
     '# B3. phase = order AND kern, exactly: no case breaks it.  kern is read off the parents (disjoint, or equal coefficient at the shared mark).',
     'prove force(other(phase, change(order, kern)), 1, one, "infeasible")',
     '# B4. With opposite coefficients at the shared mark (kern = 0) the braid words are one operator: no phase to pay for.',
     'prove force(other(kern, one), 1, phase, 0)']
emit('Braid', names, R, J, ['Model Braid: 4 marks in one chart (all pairs anticommute).  e = (g1+g2)/r2, f = (g3+g4)/r2, g = (g2+g3)/r2, k = (-g2+g3)/r2.',
     'Three pairs of same-multiset words: ef | fe (disjoint), ege | geg (shared mark, equal coefficient), eke | kek (shared mark, opposite coefficient).',
     'phase = 1 when the word is minus the first word of its pair.  act, lit = class numbers of the signed action and of the literal operator.'])
# ---------- Model Cross: the 16 cross matrices, two orders each; bare 4-mark fixture and one witness grade t ----------
def cross_chart(M, witness):
    n = 5 if witness else 4; Cm = anti(4)
    for (i, j), m in zip(((0, 2), (0, 3), (1, 2), (1, 3)), M): Cm[i][j] = Cm[j][i] = m   # x=g1, y=g2 | z=g3, w=g4
    if witness:
        Cm = [r + [0] for r in Cm] + [[0]*5]; Cm[4][0] = Cm[0][4] = 1                   # t = g5 anticommutes with x only
    return Cm, n
def central(A, C, n): return all(key(mul(A, gen(g), C)) == key(mul(gen(g), A, C)) for g in range(n))
names = []; rows = []; ai = Ids(); li = Ids()
Um = {'U': contact(0, 1, 1, 1), 'V': contact(2, 1, 3, 1)}
for M in itertools.product((0, 1), repeat=4):
    C4, _ = cross_chart(M, False); C5, _ = cross_chart(M, True)
    WUV = word('UV', Um, C4); WVU = word('VU', Um, C4)
    same4 = int(act('UV', Um, C4, 4) == act('VU', Um, C4, 4)); same5 = int(act('UV', Um, C5, 5) == act('VU', Um, C5, 5))
    flip = int(key(WVU) == key(neg(WUV))); eq = int(key(WVU) == key(WUV))
    Z = word('UVUV', Um, C4)                                                              # 4 UV (VU)^-1, unnormalized
    cen = int(central(Z, C4, 4) and set(Z) != {()})                                       # central but not a scalar
    for o, w in enumerate(('UV', 'VU')):
        W = word(w, Um, C4); S = {}; D = {}
        for m in set(W) | set(WUV):
            sm = W.get(m, 0) + WUV.get(m, 0); d = W.get(m, 0) - WUV.get(m, 0)
            if sm: S[m] = sm
            if d: D[m] = d
        names.append('m' + ''.join(map(str, M)) + '_' + w)
        rows.append(dict(M=M, order=o, same4=same4, same5=same5, flip=flip, eq=eq, cen=cen, out0=int(bool(S)), out1=int(bool(D)),
                         act=ai((M, act(w, Um, C5, 5))), lit=li((M, key(W)))))
pick = lambda k: [''.join(map(str, r['M'])) for r in rows if r[k] and r['order'] == 0]
assert pick('same5') == ['0000', '1111'] and pick('flip') == ['1111'] and pick('eq') == ['0000']
assert pick('same4') == ['0000', '0110', '1001', '1111'] and pick('cen') == ['0110', '1001']
R = {'one': [1]*32}
for b, nm in enumerate(('m11', 'm12', 'm21', 'm22')): R[nm] = [r['M'][b] for r in rows]
for k in ('order', 'same4', 'same5', 'flip', 'cen', 'out0', 'out1'): R[k] = [r[k] for r in rows]
R.update(bits([r['act'] for r in rows], 'act')); R.update(bits([r['lit'] for r in rows], 'lit'))
A_ = ', '.join(k for k in R if k.startswith('act')); L_ = ', '.join(k for k in R if k.startswith('lit'))
MM = 'm11, m12, m21, m22'; DD = 'other(m11, m12), other(m11, m21), other(m11, m22)'
CONST = 'change(other(other(m11, m12), one), change(other(other(m11, m21), one), other(other(m11, m22), one)))'
TWIST = 'change(other(m11, m12), change(other(m11, m21), other(other(m11, m22), one)))'
ALL1 = 'change(m11, ' + CONST + ')'; ALL0 = 'change(other(m11, one), ' + CONST + ')'
J = ['# X1. With the witness grade t the handoff criterion holds on all 16: one signed action exactly when M is constant.',
     f'prove force(other(same5, {CONST}), 1, one, "infeasible")',
     '# X2. On the bare 4-mark fixture it fails twice: M = 0110 and 1001 (the twist) also give one signed action.',
     f'prove force(other(same4, other({CONST}, {TWIST})), 1, one, "infeasible")',
     f'prove force({TWIST}, 1, same4, 1)', f'prove force({TWIST}, 1, same5, 0)',
     '# X3. There the two orders differ by a central element that is not a sign (-xyzw or +xyzw): not a phase, and no sector of the comparator is empty.',
     f'prove force({TWIST}, 1, cen, 1)', f'prove force({TWIST}, 1, flip, 0)', f'prove force(change({TWIST}, order), 1, out0, 1)',
     f'prove force(change({TWIST}, order), 1, out1, 1)',
     '# X4. Common chart (all 1): same action, opposite operator.  Silent sides (all 0): same action, same operator.',
     f'prove force({ALL1}, 1, flip, 1)', f'prove force({ALL0}, 1, flip, 0)', 'prove force(flip, 1, same5, 1)',
     '# X5. The differences of M fix "same" but not the sign: silent sides and the common chart differ only in m11.',
     f'prove covers([{DD}], same5)', f'refute covers([{DD}], flip)', f'prove covers([m11, {DD}], flip)',
     '# X6. M and every conjugation readout (witness included) do not fix which order occurred.',
     f'refute covers([{MM}, {A_}], order)',
     '# X7. On silent sides even the literal operator does not fix the order: an order record there can only be supplied.',
     f'refute covers([{MM}, {L_}], order)', f'prove force({ALL0}, 1, out1, 0)',
     '# X8. With a supplied reference (the UV word) the comparator reads the order exactly in the common chart.',
     f'prove force({ALL1}, 1, other(out1, order), 0)', f'prove force({ALL1}, 1, other(out0, order), 1)']
emit('Cross', names, R, J, ['Model Cross: x = g1, y = g2 anticommute; z = g3, w = g4 anticommute; cross matrix M (m11 = x|z, m12 = x|w, m21 = y|z, m22 = y|w), 1 = anticommute.',
     'U = (x+y)/r2, V = (z+w)/r2.  Cases: 16 matrices times the orders UV, VU.  same4 = one signed action on the bare fixture g1..g4.',
     'same5 = one signed action when a witness grade t = g5 (anticommutes with x only) is also read.  flip = VU = -UV.  cen = VU = c UV with c central and not a sign.',
     'act = class of the signed action on g1..g5.  out0, out1 = sectors of (H/r2) diag(W, UV) (H/r2), UV the supplied reference: out0 = (W+UV) nonzero, out1 = (W-UV) nonzero.'])
# ---------- Model Price: three disjoint contacts, all six orders, in one chart and on silent sides ----------
def perm_models(silent):
    n = 6; C6 = anti(n)
    if silent:
        for i in range(n):
            for j in range(n):
                if i // 2 != j // 2: C6[i][j] = 0
    U6 = {'e': contact(0, 1, 1, 1), 'f': contact(2, 1, 3, 1), 'h': contact(4, 1, 5, 1)}
    base = word('efh', U6, C6); out = []
    for p in itertools.permutations('efh'):
        w = ''.join(p); W = word(w, U6, C6)
        assert act(w, U6, C6, n) == act('efh', U6, C6, n)
        inv = sum(1 for a in range(3) for b in range(a+1, 3) if p[a] > p[b]) % 2
        s = 0 if key(W) == key(base) else 1 if key(W) == key(neg(base)) else None; assert s is not None
        out.append(dict(w=w, inv=inv, sign=s, lit=key(W), first='efh'.index(p[0])))
    return out
P = perm_models(False); Q = perm_models(True)
names = ['c_' + r['w'] for r in P] + ['s_' + r['w'] for r in Q]; rows = P + Q; li = Ids()
R = {'one': [1]*12, 'silent': [0]*6 + [1]*6, 'inv': [r['inv'] for r in rows], 'sign': [r['sign'] for r in rows],
     'first_hi': [r['first'] >> 1 for r in rows], 'first_lo': [r['first'] & 1 for r in rows]}
R.update(bits([li((i >= 6, r['lit'])) for i, r in enumerate(rows)], 'lit'))
L_ = ', '.join(k for k in R if k.startswith('lit'))
J = ['# P1. In one chart the literal sign of an order is exactly the parity of its inversions: 1 bit of the log2(6) bits of the order.',
     'prove force(other(silent, one), 1, other(sign, inv), 0)',
     '# P2. That bit does not fix the order: it does not fix which contact came first.',
     'refute covers([silent, inv], first_hi)', 'refute covers([silent, inv], first_lo)',
     '# P3. On silent sides every order is one literal operator: the sign is never paid and the order leaves no mark.',
     'prove force(silent, 1, sign, 0)', 'refute covers([silent, ' + L_ + '], inv)']
emit('Price', names, R, J, ['Model Price: 6 marks, contacts e = {1,2}, f = {3,4}, h = {5,6}, all six orders of efh.',
     'c_ cases: one chart (all pairs anticommute).  s_ cases: silent sides (marks of different contacts commute).',
     'inv = parity of inversions of the order against efh.  sign = 1 when the word is minus efh.  first = which contact came first (e 0, f 1, h 2).'])
# ---------- Model Slot: two disjoint contacts and one idle slot (Common_7's clock question on the literal effect) ----------
U = {'e': contact(0, 1, 1, 1), 'f': contact(2, 1, 3, 1)}; C = anti(4)
hist = [p for p in itertools.permutations('ef_')]
base = word('ef', U, C); names = []; rows = []; li = Ids()
for p in hist:
    w = ''.join(p); lw = w.replace('_', ''); W = word(lw, U, C)
    s = 0 if key(W) == key(base) else 1
    names.append('t_' + w.replace('_', 'n'))
    rows.append(dict(order=int(lw == 'fe'), sign=s, se=p.index('e'), sf=p.index('f'), lit=li(key(W))))
R = {'one': [1]*6, 'order': [r['order'] for r in rows], 'sign': [r['sign'] for r in rows],
     'se_hi': [r['se'] >> 1 for r in rows], 'se_lo': [r['se'] & 1 for r in rows],
     'sf_hi': [r['sf'] >> 1 for r in rows], 'sf_lo': [r['sf'] & 1 for r in rows]}
R.update(bits([r['lit'] for r in rows], 'lit')); L_ = ', '.join(k for k in R if k.startswith('lit'))
J = ['# S1. The order record (which contact first, no slot) fixes the literal sign exactly.',
     'prove force(other(order, sign), 1, one, "infeasible")',
     '# S2. The slot record (a clock) fixes the order record; the order record does not fix the slots.',
     'prove covers([se_hi, se_lo, sf_hi, sf_lo], order)', 'refute covers([order], se_lo)',
     '# S3. The literal operator does not see the clock: an idle slot is the identity.',
     f'refute covers([{L_}], se_lo)', f'prove covers([{L_}], order)']
emit('Slot', names, R, J, ['Model Slot: 4 marks in one chart, e = {1,2}, f = {3,4}, three slots holding e, f and one idle slot (n).',
     'order = 1 when f came before e.  se, sf = slot of e and of f.  sign = 1 when the literal operator is minus ef.'])
head = ['# Common_8_Phase.obl: same-multiset contact orders where signed conjugation agrees and literal phase differs.  Agent-written, 2027-01-01.  Eight words only.  Generated by gen10.py.',
        '# Lane claude/turok-files of NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md (pin 20f037ea).  Uses the coherent contact cover and the mixed contact proofs at 32e210f9.',
        '# All reads are computed by exact charge-word multiplication in gen10.py.  No probability, clock, scheduler, metric or Hilbert space is used.']
open('Common_8_Phase.obl', 'w').write('\n'.join(head + OUT) + '\n')
json.dump(REPLAY, open('replay.json', 'w'), indent=0, sort_keys=True)
print('written', sum(len(v['cases']) for v in REPLAY.values()), 'cases in', len(REPLAY), 'models')
