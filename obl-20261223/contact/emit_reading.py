#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes ../obl/57-Reading.obl (DERIVATION step 38, contact/READING.md): a root reads the
double-cover sign on the actual rank-eight square. Own code. The chart J8 is carried to words on four wires by the basis
change of emit_square.py, with a fifth wire for the root; here the axis words carry no phase (each squares to +1); every
comparison of the axis words is claimed. Revised 2027-01-02 after two independent reviews: all four parents are questions,
the root's parents are pinned to their grades, and every conjugation is pinned to its sign. The contacts are the held
pair R after its own turn, (35, 32), and the receipt (103, 39). The root meets R only: 35 branch-conditioned twice, with 103
acting in both branches. A branch-conditioned word v is three signed quarter turns (by Z v with -i, by v with i, by Z with
i; Contact.lean three_turns), every branch a claim, every block's output pinned to the rule (X -> X v; g -> g Z when g is
other to v). Run: python3 -I emit_reading.py > ../obl/57-Reading.obl"""
import itertools

# ---- charts, basis change, signed words (as in checks/square_checks.py) ----
J8 = [22, 41, 73, 134, 97, 146, 148, 104]   # Origin Report 57 (2b239121), rank eight
JC = [sum(1 << j for j in range(8) if (i ^ j) in (1, 2, 4)) for i in range(8)]   # Blueprint 16's cube chart
def Bf(J):
    def B(x, y):
        acc = 0
        for i in range(len(J)):
            if x >> i & 1: acc ^= J[i]
        return bin(acc & y).count('1') % 2
    return B
def symplectic(B, n):
    rest = [1 << i for i in range(n)]; E, F = [], []
    while rest:
        e = rest.pop(0); j = next(k for k, v in enumerate(rest) if B(e, v)); f = rest.pop(j)
        rest = [v ^ (f if B(e, v) else 0) ^ (e if B(f, v) else 0) for v in rest]
        rest = [v for v in rest if v]; E.append(e); F.append(f)
    return E, F
def to_pauli(B, n):
    E, F = symplectic(B, n); m = n // 2
    return (lambda v: (tuple(B(v, F[i]) for i in range(m)), tuple(B(E[i], v) for i in range(m)))), m
def mul(a, b):
    return ((a[0] + b[0] + 2 * sum(u * v for u, v in zip(a[2], b[1]))) % 4,
            tuple(u ^ v for u, v in zip(a[1], b[1])), tuple(u ^ v for u, v in zip(a[2], b[2])))
def PB(a, b): return (sum(u * v for u, v in zip(a[1], b[2])) + sum(u * v for u, v in zip(a[2], b[1]))) % 2
def inv(w): return ((-w[0] + mul((0,) + w[1:], (0,) + w[1:])[0]) % 4, w[1], w[2])

out = []; V = {}; SEEN = set(); N = 5
def say(s=''): out.append(s)
def letters(w):
    p, x, z = w; s = ''.join('I' if not a and not b else 'X' if a and not b else 'Z' if b and not a else 'J' for a, b in zip(x, z))
    return ('' if p == 0 else 'i' if p == 1 else '-' if p == 2 else '-i') + s
def lit(name, w): V[name] = w; say(f'word {name} = word("{letters(w)}")')
def defw(name, expr, val): V[name] = val; say(f'word {name} = {expr}')
def comm(a, b): return f'enact(enact(enact({a}, {b}), enact(enact({b}, {a}), "inv")), "sign")'
def claim(expr, v):
    line = f'prove force(zero, 0, [{expr}], {v})'
    if line not in SEEN: SEEN.add(line); say(line)
def other(a, b):
    v = PB(V[a], V[b]); claim(comm(a, b), v); return v
def expect(got, want):
    if got != want: raise SystemExit(f'emit_reading: expected {want}, got {got}')
def product(name, names):
    if name in V: return
    expr, val = names[0], V[names[0]]
    for n in names[1:]: expr, val = f'enact({expr}, {n})', mul(val, V[n])
    defw(name, expr, val)
PROBES = []
def equal_sign(d, s):
    """d is s times the identity: sign, square, and silence to X and Z on every wire"""
    val = V[d]; expect((any(val[1]), any(val[2]), val[0]), (False, False, 2 * s))
    claim(f'enact({d}, "sign")', s); claim(f'enact(enact({d}, {d}), "sign")', 0)
    for p in PROBES: claim(comm(d, p), 0)
def scalar_up_to_phase(d):
    expect((any(V[d][1]), any(V[d][2])), (False, False))
    for p in PROBES: claim(comm(d, p), 0)

expect(J8, JC)
say('# 57. A root reads the double-cover sign on the actual rank-eight square. Register: F15, F16, F18. Words: word, enact.')
say('# Written by ../contact/emit_reading.py; see ../contact/READING.md and DERIVATION step 38. The chart J8 of Origin Report 57')
say(f'# ({J8}; the generator checks it is Blueprint 16\'s cube chart) on four wires, the root on the fifth. R after its own')
say('# turn is (35, 32); the other contact is the receipt (103, 39). The root meets R only: 35 branch-conditioned twice, 103')
say('# acting in both branches. Its X ends as -X: it reads 35 against 103, which the 1111 table makes the sign between the two')
say('# orders of the lifts. Control: the same protocol with 3 in place of 35 (R as given, table 0011) reads +1.')
say('model Reading { case 1 }')
say('read zero = [0]')
B8 = Bf(J8); phi, m = to_pauli(B8, 8)
ext = lambda w: (w[0], w[1] + (0,), w[2] + (0,))
for k in range(N):
    for c in 'XZ':
        nm = f'p{c}{k}'; lit(nm, (0, tuple(int(c == 'X' and t == k) for t in range(N)), tuple(int(c == 'Z' and t == k) for t in range(N)))); PROBES.append(nm)
say('# the probes: X and Z of each wire; their comparison table is claimed (X_k other to Z_k only)')
n0 = len(SEEN)
for a_, b_ in itertools.combinations(PROBES, 2): claim(comm(a_, b_), PB(V[a_], V[b_]))
expect(len(SEEN) - n0, len(PROBES) * (len(PROBES) - 1) // 2)    # every probe pair claimed
expect([PB(V[a_], V[b_]) for a_ in PROBES for b_ in PROBES], [int(a_[1] != b_[1] and a_[2:] == b_[2:]) for a_ in PROBES for b_ in PROBES])
expect([V[f'p{c}{k}'] for c in 'XZ' for k in range(N)], [(0, tuple(int(c == 'X' and t == k) for t in range(N)), tuple(int(c == 'Z' and t == k) for t in range(N))) for c in 'XZ' for k in range(N)])
say('# the axis words of J8; every comparison is claimed')
for i in range(8):
    x, z = phi(1 << i); lit(f'e{i}', ext((0, x, z))); claim(f'enact(enact(e{i}, e{i}), "sign")', 0); expect(mul(V[f'e{i}'], V[f'e{i}'])[0], 0)
n0 = len(SEEN)
for i, j in itertools.combinations(range(8), 2): expect(other(f'e{i}', f'e{j}'), B8(1 << i, 1 << j))
expect(len(SEEN) - n0, 28)                                         # every axis pair claimed
def gw(v):
    nm = f'g{v}'; product(nm, [f'e{i}' for i in range(8) if v >> i & 1]); return nm
def pin_grade(nm, v):
    """the word's comparisons with all eight axis words are claimed and must be grade v's row of the chart; the chart is
    nondegenerate, so this fixes the word's grade exactly"""
    expect(tuple(other(nm, f'e{i}') for i in range(8)), tuple(B8(v, 1 << i) for i in range(8)))
say('# the start 7 and the square\'s first two steps: 7 turned by the resident 32 is 39, 39 turned by the resident 64 is 103;')
say('# the grade words 7, 39, 103, 3, 35, 32 and, below, the question words x, u, z, y, w are pinned to their grades by their')
say('# comparisons with all eight axis words')
g7 = gw(7); pin_grade(g7, 7)
expect((7 ^ 32, 39 ^ 64), (39, 103))
expect(other('e5', g7), 1); product('s39', [g7, 'e5']); g3, g35, g39 = gw(3), gw(35), gw(39)
defw('q39', f'enact(s39, enact({g39}, "inv"))', mul(V['s39'], inv(V[g39]))); scalar_up_to_phase('q39')
expect(other('e6', g39), 1); product('g103', [g39, 'e6'])
for nm, v in ((g39, 39), ('g103', 103), (g3, 3), (g35, 35)): pin_grade(nm, v)
say('# R = (3, 35) is the hit of 3 by the resident 32 (Report 58): 3 is other to 32, and 35 is 3 turned by 32 (up to a phase)')
expect(other('e5', g3), 1); product('s35', [g3, 'e5'])
defw('q35', f'enact(s35, enact({g35}, "inv"))', mul(V['s35'], inv(V[g35]))); scalar_up_to_phase('q35')
say('# R\'s own turn: 3 by 35 gives the resident 32 (up to a phase)')
defw('t32', f'enact(word("iIIIII"), {g35}, {g3})', mul(mul((1, (0,) * N, (0,) * N), V[g35]), V[g3]))
defw('d32', f'enact(t32, enact(e5, "inv"))', mul(V['t32'], inv(V['e5']))); scalar_up_to_phase('d32'); pin_grade('t32', 32)
say('# the two contacts are pairs, and their table is 1111')
expect(other(g35, 't32'), 1); expect(other('g103', g39), 1)
for a in (g35, 't32'):
    for b in ('g103', g39): expect(other(a, b), 1)
say('# all four parents as questions (each with the phase that makes its square +1): 35 and 103 square to +1 as written; 39')
say('# and the turned word 32 take the phase i. Each root parent is pinned to its grade. The two contacts (x, u) and (z, y) are')
say('# pairs with table 1111, so both lifts are involutions (Contact.lean lift_factor) and rooted_factor makes the root\'s')
say('# reading of x against z the sign between the two orders of the lifts')
def question(name, base, phase):
    """phase: whether the base needs the phase i to square to +1 (checked, not chosen afterwards)"""
    w = V[base]; sq = mul(w, w)[0]; expect(sq != 0, phase)
    if sq == 0: defw(name, base, w)
    else: defw(name, f'enact(word("iIIIII"), {base})', mul((1, (0,) * N, (0,) * N), w))
    claim(f'enact(enact({name}, {name}), "sign")', 0); expect(mul(V[name], V[name])[0], 0)
    defw(name + 'g', f'enact({name}, enact({base}, "inv"))', mul(V[name], inv(V[base]))); scalar_up_to_phase(name + 'g')
question('x', g35, False); question('u', 't32', True); question('z', 'g103', False); question('y', g39, True)
for nm, v in (('x', 35), ('u', 32), ('z', 103), ('y', 39)): pin_grade(nm, v)
expect(other('x', 'u'), 1); expect(other('z', 'y'), 1)
expect(tuple(other(a, b) for a in ('x', 'u') for b in ('z', 'y')), (1, 1, 1, 1))
lit('xr', (0, (0,) * 4 + (1,), (0,) * 5)); lit('zr', (0, (0,) * 5, (0,) * 4 + (1,)))
say('# the root wire is separate: xr and zr are other to each other, silent to every axis word and to the probes of wires 1 to 4')
expect(other('xr', 'zr'), 1)
for a_ in [f'e{i}' for i in range(8)] + [f'p{c}{k}' for c in 'XZ' for k in range(4)]:
    expect((other('xr', a_), other('zr', a_)), (0, 0))
lit('i1', (1, (0,) * N, (0,) * N)); lit('mi1', (3, (0,) * N, (0,) * N))
def sturn(m_, sgn, g, tag):
    """a signed quarter turn of g by m_; when it acts, its output is claimed to be a question (square +1), which pins the
    phase to i or -i (no phase, or -1, would square to -1)"""
    if other(m_, g):
        defw(tag, f'enact({"i1" if sgn > 0 else "mi1"}, {m_}, {g})', mul(mul(V['i1' if sgn > 0 else 'mi1'], V[m_]), V[g]))
        claim(f'enact(enact({tag}, {tag}), "sign")', 0); expect(mul(V[tag], V[tag])[0], 0)
    else: defw(tag, g, V[g])
    return tag
def branch(v, g, tag):
    zv = f'zm_{v}'
    if zv not in V: defw(zv, f'enact(zr, {v})', mul(V['zr'], V[v]))
    a = sturn(zv, -1, g, tag + 'a'); b = sturn(v, 1, a, tag + 'b'); return sturn('zr', 1, b, tag + 'c')
def pin(g, factors, tag):
    ex = factors[0]; val = V[ex]; expr = ex
    for f in factors[1:]: expr, val = f'enact({expr}, {f})', mul(val, V[f])
    defw(tag + 'e', expr, val); defw(tag + 'p', f'enact({g}, enact({tag}e, "inv"))', mul(V[g], inv(V[tag + 'e']))); equal_sign(tag + 'p', 0)
def conj(tag, g, zn):
    e_ = other(g, zn)
    defw(tag, f'enact({zn}, {g}, enact({zn}, "inv"))', mul(mul(V[zn], V[g]), inv(V[zn])))
    defw(tag + 'q', f'enact({tag}, enact({g}, "inv"))', mul(V[tag], inv(V[g]))); equal_sign(tag + 'q', e_)
def root(p, xn, zn):
    """the root meets the contact of xn: xn branch-conditioned, conjugation by zn, xn again, conjugation by zn; it reads xn
    against zn. Names: p0 (first block), p1 (first conjugation), p2 (second block), p3 (second conjugation), pd (reading)"""
    row = tuple(other(zn, f'e{i}') for i in range(8))   # the conjugating word must have the row of 103 or 39: a receipt parent
    expect(row in (tuple(B8(103, 1 << i) for i in range(8)), tuple(B8(39, 1 << i) for i in range(8))), True)
    e = other(xn, zn)
    g = branch(xn, 'xr', p + '0'); pin(g, ['xr', xn], p + '0')
    expect(other(g, zn), e)
    conj(p + '1', g, zn)
    g = branch(xn, p + '1', p + '2'); pin(g, [p + '1', xn], p + '2')
    conj(p + '3', g, zn)
    defw(p + 'd', f'enact({p}3, enact(xr, "inv"))', mul(V[p + '3'], inv(V['xr'])))
    equal_sign(p + 'd', e)
    return e
say('# the root meets R: x branch-conditioned, then z acts in both branches (conjugation by z), then x again, then z. After the')
say('# first meeting the root\'s charge is other to z exactly when x is: the port passes on. Each conjugation by z is pinned to')
say('# its sign (the charge goes to minus itself exactly when it is other to z). The root reads x against z')
RECEIPT = 'z'   # the receipt's parent compared by the root, in both runs; root() accepts only a word with the row of 103 or 39
e = root('s', 'x', RECEIPT)
expect(e, 1)
say('# the root reads -1: x and z are other; with the 1111 table and all four parents questions, rooted_factor makes this the')
say('# sign between the two orders of the lifts of R after its own turn and the receipt')
say('# control: the same protocol with 3 in place of 35 (R as given, whose table with (103, 39) is 0011) reads +1: the reading')
say('# depends on the parent compared with 103')
question('w', g3, True); pin_grade('w', 3)
expect(root('c', 'w', RECEIPT), 0)
say('# the reading does not use R\'s own turn: the root compares 35 with 103, which are other with R as given too; the turn')
say('# enters only through the 1111 table (claimed above) that makes this comparison the sign between the orders')
say('# control: a root that never meets is silent to both contacts (by the wire layout)')
for a in (g35, 't32', 'g103', g39): expect(other('xr', a), 0)
say('# control: with R as given, (3, 35), the table with (103, 39) is 0011 (step 36 wrote it 0101, as columns): not constant, so')
say('# rooted_factor does not apply there')
expect(tuple(other(a, b) for a in (g3, g35) for b in ('g103', g39)), (0, 0, 1, 1))
say('# the root wire is untouched by every contact: xr and zr are silent to all parents and their question forms')
for a_ in (g3, g35, 't32', 'g103', g39, 'x', 'u', 'z', 'y', 'w'): expect((other('xr', a_), other('zr', a_)), (0, 0))
print('\n'.join(out))
