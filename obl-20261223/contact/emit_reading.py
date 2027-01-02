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
J8 = [22, 41, 73, 134, 97, 146, 148, 104]
J6 = [36, 20, 11, 4, 2, 1]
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
    for p in PROBES: claim(comm(d, p), 0)

say('# 57. A root reads the double-cover sign on the actual rank-eight square. Register: F15, F16, F18. Words: word, enact.')
say('# Written by ../contact/emit_reading.py; see ../contact/READING.md and DERIVATION step 38. The chart J8 of Origin Report 57')
say('# on four wires, the root on the fifth. R after its own turn is (35, 32); the other contact is the receipt (103, 39). The')
say('# root meets R only: 35 branch-conditioned twice, 103 acting in both branches. Its X ends as -X: the two orders of the')
say('# lifts differ by -1. Control: the same comparison with R as given, (3, 35), reads x against z only, with no sign of the')
say('# orders (table 0011); a root that never meets stays silent.')
say('model Reading { case 1 }')
say('read zero = [0]')
B8 = Bf(J8); phi, m = to_pauli(B8, 8)
ext = lambda w: (w[0], w[1] + (0,), w[2] + (0,))
for k in range(N):
    for c in 'XZ':
        nm = f'p{c}{k}'; lit(nm, (0, tuple(int(c == 'X' and t == k) for t in range(N)), tuple(int(c == 'Z' and t == k) for t in range(N)))); PROBES.append(nm)
say('# the axis words of J8; every comparison is claimed')
for i in range(8):
    x, z = phi(1 << i); lit(f'e{i}', ext((0, x, z)))
for i, j in itertools.combinations(range(8), 2): expect(other(f'e{i}', f'e{j}'), B8(1 << i, 1 << j))
def gw(v):
    nm = f'g{v}'; product(nm, [f'e{i}' for i in range(8) if v >> i & 1]); return nm
g3, g35, g39 = gw(3), gw(35), gw(39)
say('# the receipt 103 is 39 turned by the resident 64; R\'s own turn: 3 by 35 gives the resident 32 (up to a phase)')
expect(other('e6', g39), 1); product('g103', [g39, 'e6'])
defw('t32', f'enact(word("iIIIII"), {g35}, {g3})', mul(mul((1, (0,) * N, (0,) * N), V[g35]), V[g3]))
defw('d32', f'enact(t32, enact(e5, "inv"))', mul(V['t32'], inv(V['e5']))); scalar_up_to_phase('d32')
say('# the two contacts are pairs, and their table is 1111')
expect(other(g35, 't32'), 1); expect(other('g103', g39), 1)
for a in (g35, 't32'):
    for b in ('g103', g39): expect(other(a, b), 1)
say('# all four parents as questions (each with the phase that makes its square +1): 35 and 103 square to +1 as written; 39')
say('# and the turned word 32 take the phase i. Each root parent is pinned to its grade. The two contacts (x, u) and (z, y) are')
say('# pairs with table 1111, so both lifts are involutions (Contact.lean lift_factor) and rooted_factor makes the root\'s')
say('# reading of x against z the sign between the two orders of the lifts')
def question(name, base):
    w = V[base]; sq = mul(w, w)[0]
    if sq == 0: defw(name, base, w)
    else: defw(name, f'enact(word("iIIIII"), {base})', mul((1, (0,) * N, (0,) * N), w))
    claim(f'enact(enact({name}, {name}), "sign")', 0); expect(mul(V[name], V[name])[0], 0)
    defw(name + 'g', f'enact({name}, enact({base}, "inv"))', mul(V[name], inv(V[base]))); scalar_up_to_phase(name + 'g')
question('x', g35); question('u', 't32'); question('z', 'g103'); question('y', g39)
expect(other('x', 'u'), 1); expect(other('z', 'y'), 1)
expect(tuple(other(a, b) for a in ('x', 'u') for b in ('z', 'y')), (1, 1, 1, 1))
lit('xr', (0, (0,) * 4 + (1,), (0,) * 5)); lit('zr', (0, (0,) * 5, (0,) * 4 + (1,)))
lit('i1', (1, (0,) * N, (0,) * N)); lit('mi1', (3, (0,) * N, (0,) * N))
def sturn(m_, sgn, g, tag):
    if other(m_, g): defw(tag, f'enact({"i1" if sgn > 0 else "mi1"}, {m_}, {g})', mul(mul(V['i1' if sgn > 0 else 'mi1'], V[m_]), V[g]))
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
e = other('x', 'z')
say(f'# x and z are {"other" if e else "silent"}: the sign the root should read')
say('# the root meets R: x branch-conditioned, then z acts in both branches (conjugation by z), then x again, then z')
g = branch('x', 'xr', 's0'); pin(g, ['xr', 'x'], 's0')
say('# after the first meeting the root\'s charge is other to z exactly when the contacts share the port: it passes on')
expect(other(g, 'z'), e)
say('# conjugation by z: the charge g goes to -g exactly when g is other to z; both conjugations are pinned to that sign')
def conj(tag, g):
    e_ = other(g, 'z')
    defw(tag, f'enact(z, {g}, enact(z, "inv"))', mul(mul(V['z'], V[g]), inv(V['z'])))
    defw(tag + 'q', f'enact({tag}, enact({g}, "inv"))', mul(V[tag], inv(V[g]))); equal_sign(tag + 'q', e_)
conj('s1', g)
g = branch('x', 's1', 's2'); pin(g, ['s1', 'x'], 's2')
conj('s3', g)
defw('sd', 'enact(s3, enact(xr, "inv"))', mul(V['s3'], inv(V['xr'])))
say(f'# the root reads {"-1" if e else "+1"}: the two orders of the lifts of the two actual contacts differ by {"-1" if e else "nothing"}')
equal_sign('sd', e)
say('# control: a root that never meets is silent to both contacts (by the wire layout)')
for a in (g35, 't32', 'g103', g39): expect(other('xr', a), 0)
say('# control: with R as given, (3, 35), the table with (103, 39) is 0011 (step 36 wrote it 0101, as columns): not constant, so')
say('# rooted_factor does not apply; the root would still read 35 against 103, but that is then not a sign between the orders')
expect(tuple(other(a, b) for a in (g3, g35) for b in ('g103', g39)), (0, 0, 1, 1))
print('\n'.join(out))
