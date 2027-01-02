"""Build Common_10_Names.obl: one source, one model, for when a sign or a hit can be seen from inside a bank.
Agent-written, 2027-01-01.  Lane claude/turok-files.  Adds the chain's step 286 (signs_that_are_names: a sign is a fact only
where held things add up to nothing) and the Pusey session's step 290 as relayed (a bank that writes over its target: a hit is
seen from inside just when its actor is other to a third held thing).  Charge words g_i: g_i^2 = 1, g_i g_j = (-1)^B g_j g_i.
Eight .obl words only; one model per file.  Writes Common_10_Names.obl and replay.json into the folder it is run from."""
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

def bank_view(bank, C, n):
    """What the bank shows from inside, slot by slot: the comparison of every two slots, and for every set of slots whose
    meanings add up to nothing, the scalar sign of their product in slot order.  A change of names (turning the sign of every
    held thing that some t is other to) keeps both."""
    mono = [next(iter(T)) for T in bank]; sg = [next(iter(T.values())) for T in bank]
    def vec(m): return sum(1 << i for i in m)
    def Bm(m1, m2): return sum(C[i][j] for i in m1 for j in m2) % 2
    table = tuple(Bm(mono[i], mono[j]) for i in range(len(bank)) for j in range(i + 1, len(bank)))
    deps = []
    for sub in itertools.product((0, 1), repeat=len(bank)):
        if not any(sub): continue
        v = 0
        for i, s_ in enumerate(sub):
            if s_: v ^= vec(mono[i])
        if v: continue
        P = {(): 1}
        for i, s_ in enumerate(sub):
            if s_: P = mul(P, bank[i], C)
        assert list(P) == [()]; deps.append((sub, P[()]))
    return table, tuple(deps)
def B_(C, m, r): return sum(C[i][r] for i in m) % 2
rows = []; names = []
# ---------- Piece A (step 286 on step 282's runs): residents a, b, c = g1, g2, g3, target x = g0 written over by each hit;
#            held = 1: the bank also holds the start x0 = x, so x0, a, b, c and the target add up to nothing. ----------
pairs = [('abc', 'cba'), ('acb', 'bca'), ('bac', 'cab')]; idx = {'a': 1, 'b': 2, 'c': 3}
for held in (0, 1):
    for cx in itertools.product((0, 1), repeat=3):
        for cr in itertools.product((0, 1), repeat=3):
            C = [[0]*4 for _ in range(4)]
            for (i, j), v in zip([(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (1, 3)], cx + cr): C[i][j] = C[j][i] = v
            for oi, pr in enumerate(pairs):
                ends = []; ks = []
                for run in pr:
                    T = {(0,): 1}; real = 1
                    for l in run:
                        r = idx[l]; cross = B_(C, next(iter(T)), r); ks.append(cross)
                        if cross: T = mul(gen(r), T, C)
                        else: real = 0
                    ends.append((T, real))
                (T1, r1), (T2, r2) = ends; both = r1 * r2; same = int(both and set(T1) == set(T2))
                lam = int(same and key(T1) != key(T2))
                views = []
                for T in (T1, T2):
                    bank = [gen(1), gen(2), gen(3), T] + ([gen(0)] if held else [])
                    views.append(bank_view(bank, C, 4))
                seen = int(same and views[0] != views[1])
                names.append(f'a{held}' + ''.join(map(str, cx + cr)) + '_' + pr[0])
                rows.append(dict(W=0, cA=cx + cr, o=oi, kA=tuple(ks), kW=0, cW=(0, 0, 0), third=0, cdep=0,
                                 held=held, dep=held, both=both, same=same, lam=lam, seen=seen))
# ---------- Piece W (step 290 as relayed): a bank that writes over its target.  Actor a = g1, target T = g0, third thing c.
#            Two runs: the hit (T := a T if a and T are other, else nothing) and no act.  third = 0: bank {a, T};
#            third = 1: bank {a, T, c}, c = g2 with comparisons (c_ac, c_Tc), or c = a T (cdep = 1: a, T, c add up to nothing). ----------
for caT in (0, 1):
    opts = [(0, None)] + [(1, v) for v in itertools.product((0, 1), repeat=2)] + [(1, 'dep')]
    for third, cc in opts:
        C = [[0]*3 for _ in range(3)]; C[0][1] = C[1][0] = caT
        if third and cc != 'dep': C[1][2] = C[2][1] = cc[0]; C[0][2] = C[2][0] = cc[1]
        A_, T0 = gen(1), gen(0)
        cthing = [] if not third else [mul(A_, T0, C)] if cc == 'dep' else [gen(2)]
        k = B_(C, (0,), 1)
        T1 = mul(A_, T0, C) if k else T0
        before = [A_, T0] + cthing; after = [A_, T1] + cthing
        seen = int(bank_view(before, C, 3) != bank_view(after, C, 3))
        cac = B_(C, next(iter(cthing[0])), 1) if third else 0
        cTc = B_(C, next(iter(cthing[0])), 0) if third else 0
        dep = int(cc == 'dep')
        names.append(f'w{caT}' + ('n' if not third else 'd' if dep else f'{cc[0]}{cc[1]}'))
        rows.append(dict(W=1, cA=(0,)*6, o=0, kA=(0,)*6, kW=k, cW=(caT, cac, cTc), third=third, cdep=dep,
                         held=0, dep=dep, both=0, same=0, lam=0, seen=seen))
n = len(rows)
R = {'one': [1]*n, 'pieceW': [r['W'] for r in rows]}
for j, nm in enumerate(['c_xa', 'c_xb', 'c_xc', 'c_ab', 'c_bc', 'c_ac']): R[nm] = [r['cA'][j] for r in rows]
R['o_hi'] = [r['o'] >> 1 for r in rows]; R['o_lo'] = [r['o'] & 1 for r in rows]
for j in range(6): R[f'k{j+1}'] = [r['kA'][j] for r in rows]
R['kw'] = [r['kW'] for r in rows]
for j, nm in enumerate(['w_at', 'w_ac', 'w_tc']): R[nm] = [r['cW'][j] for r in rows]
for nm in ['third', 'held', 'dep', 'both', 'same', 'lam', 'seen']: R[nm] = [r[nm] for r in rows]
A = 'other(one, pieceW)'
CA = 'c_xa, c_xb, c_xc, c_ab, c_bc, c_ac'; ORD = 'o_hi, o_lo'; KA = 'k1, k2, k3, k4, k5, k6'; CW = 'w_at, w_ac, w_tc'
J = [
 '# Part 1 (step 286).  Without a set of held things that adds up to nothing, the sign the order leaves is only a name.',
 f'prove force(change({A}, other(one, held)), 1, seen, 0)',
 f'refute force(change({A}, other(one, held)), 1, lam, 0)',
 '# With one (the start kept beside the target), the sign is a fact just where the two orders leave opposite signs.',
 f'prove force(change({A}, held), 1, other(seen, lam), 0)',
 '# Part 2 (step 290, as relayed).  Two held things alone: the hit changes only names, never what the bank shows.',
 'prove force(change(pieceW, other(one, third)), 1, seen, 0)',
 '# With a third held thing, the hit is seen just when it happens and its actor is other to the third.',
 'prove force(change(pieceW, third), 1, other(seen, change(kw, w_ac)), 0)',
 '# Part 3.  What the three records fix.  Comparisons, order record and per-act record together do not fix what is seen:',
 '# whether a set adds up to nothing is one more datum.',
 f'refute covers([pieceW, {CA}, {ORD}, {KA}, kw, {CW}, third], seen)',
 f'prove covers([pieceW, {CA}, {ORD}, {KA}, kw, {CW}, third, dep], seen)',
 '# The comparisons do not show whether a set adds up to nothing, on either piece.',
 f'refute covers([pieceW, {CA}, {CW}, third], dep)',
 'refute covers([pieceW, w_at, w_ac, w_tc, third], dep)',
 '# On the order piece the cross bits of the hits, kept hit by hit, do the order record\'s work: with the comparisons they fix it.',
 '# On the write-over piece the per-act record is needed, and the order record is idle.',
 f'prove covers([pieceW, {CA}, {KA}, kw, {CW}, third, dep], seen)',
 f'refute covers([pieceW, {CA}, {ORD}, {KA}, w_ac, w_tc, third, dep], seen)',
 f'prove covers([pieceW, kw, {CW}, third, dep, {CA}, {ORD}], seen)',
 '# No record fixes it alone.',
 f'refute covers([pieceW, {CA}, {CW}, dep], seen)',
 f'refute covers([pieceW, {ORD}, dep], seen)',
 f'refute covers([pieceW, {KA}, kw, dep], seen)',
]
notes = [
 'One source for what a bank shows from inside: the chain\'s step 286 and the Pusey session\'s step 290 (as relayed).  Agent-written, 2027-01-01.  Generated by gen12.py.',
 'Eight words only.  One model.  seen = 1 when the two runs leave banks that differ in what they show from inside: the comparison of every two slots,',
 '  and the scalar sign of every set of slots that adds up to nothing.  A change of names keeps both (steps 286: signs_that_are_names).',
 'Piece A (pieceW = 0, cases a<held><c_xa c_xb c_xc c_ab c_bc c_ac>_<order>): step 282\'s three hits on a target x, each written over the target;',
 '  each case is an order and its reverse (o_hi o_lo).  k1..k6 = cross bits of the six hits.  lam = the two ends are opposite operators.',
 '  The bank holds a, b, c and the target; held = 1: it also holds the start x, so x, a, b, c and the target add up to nothing (dep = held).',
 'Piece W (pieceW = 1, cases w<w_at><n | c_ac c_tc | d>): a bank that writes over its target.  Runs: the hit by a on T, and no act.',
 '  kw = the hit is real (a other to T).  third = 0: bank {a, T}.  third = 1: bank {a, T, c}; c a new thing (w_ac, w_tc its comparisons),',
 '  or c = a T (dep = 1: a, T, c add up to nothing).',
]
OUT = ['# ' + t for t in notes]
OUT.append(f'model Names {{ case [{", ".join(names)}] }}')
OUT.extend(f'read {k} = [{",".join(map(str, v))}]' for k, v in R.items())
OUT.extend(J)
open('Common_10_Names.obl', 'w').write('\n'.join(OUT) + '\n')
json.dump(dict(cases=names, reads=R), open('replay.json', 'w'), sort_keys=True)
print(n, 'cases', sum(1 for j in J if not j.startswith('#')), 'judgments')
