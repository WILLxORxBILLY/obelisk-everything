#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes ../obl/56-Square.obl, the native replay of step 36 (contact/SQUARE.md): the actual
fixtures in .obl's words. Own code, self-contained. Each chart (rank-eight J8 and rank-six J6 of Origin Report 57; J8 is
also Blueprint 16's cube chart) is carried to words by a basis change that keeps the comparison (checks/square_checks.py,
line 1). The program first claims every comparison of the chart's axis words, so the words have the chart's comparisons
(that the chart is Report 57's rests on the literal, which the emitter checks against the cube chart at rank eight; at rank
six its checks together leave J6 and 15 other charts); then it builds each receipt as a product of axis words, so every hit, turn and table
is computed and claimed.
Run: python3 -I emit_square.py > ../obl/56-Square.obl"""
import itertools

# ---- charts, basis change, signed words (as in checks/square_checks.py) ----
J8 = [22, 41, 73, 134, 97, 146, 148, 104]   # Origin Report 57 (2b239121), rank eight
J6 = [36, 20, 11, 4, 2, 1]                  # Origin Report 57, rank six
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

out = []; V = {}; SEEN = set()
def say(s=''): out.append(s)
def letters(w):
    p, x, z = w
    s = ''.join('I' if not a and not b else 'X' if a and not b else 'Z' if b and not a else 'J' for a, b in zip(x, z))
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
    if got != want: raise SystemExit(f'emit_square: expected {want}, got {got}')
def product(name, names):
    if name in V: return name
    expr, val = names[0], V[names[0]]
    for n in names[1:]: expr, val = f'enact({expr}, {n})', mul(val, V[n])
    defw(name, expr, val); return name
def chart(tag, J, n):
    B = Bf(J); phi, m = to_pauli(B, n)
    probes = []
    for k in range(m):
        for c in 'XZ':
            nm = f'{tag}p{c}{k}'; lit(nm, (0, tuple(int(c == 'X' and t == k) for t in range(m)), tuple(int(c == 'Z' and t == k) for t in range(m)))); probes.append(nm)
    say('# the probes\' comparison table (X_k other to Z_k only)')
    n0 = len(SEEN)
    for a_, b_ in itertools.combinations(probes, 2): claim(comm(a_, b_), PB(V[a_], V[b_]))
    expect(len(SEEN) - n0, len(probes) * (len(probes) - 1) // 2)
    expect([PB(V[a_], V[b_]) for a_ in probes for b_ in probes], [int(a_[-2] != b_[-2] and a_[-1] == b_[-1]) for a_ in probes for b_ in probes])
    expect([V[f'{tag}p{c}{k}'] for k in range(m) for c in 'XZ'], [(0, tuple(int(c == 'X' and t == k) for t in range(m)), tuple(int(c == 'Z' and t == k) for t in range(m))) for k in range(m) for c in 'XZ'])
    say('# the axis words of the chart; every comparison between them is claimed, so the words have the chart\'s comparisons. Each axis')
    say('# word is written with the phase that makes it square to -1 (odd), so a product squares as the declared charge says')
    for i in range(n):
        x, z = phi(1 << i); w = (0, x, z)
        if mul(w, w)[0] == 0: w = (1, x, z)  # i X^x Z^z squares to -1 when X^x Z^z squares to +1
        lit(f'{tag}e{i}', w); claim(f'enact(enact({tag}e{i}, {tag}e{i}), "sign")', 1)
    n0 = len(SEEN)
    for i, j in itertools.combinations(range(n), 2): expect(other(f'{tag}e{i}', f'{tag}e{j}'), B(1 << i, 1 << j))
    expect(len(SEEN) - n0, n * (n - 1) // 2)
    return B, m, probes
def g(tag, v, n): return product(f'{tag}g{v}', [f'{tag}e{i}' for i in range(n) if v >> i & 1])
def scalar(d, probes):
    expect((any(V[d][1]), any(V[d][2])), (False, False))
    for p in probes: claim(comm(d, p), 0)
def independent(names, probes):
    """no nonempty product of the four is a scalar: for each, a probe other to it"""
    for r in range(1, 5):
        for sub in itertools.combinations(names, r):
            nm = sub[0] if len(sub) == 1 else product('x' + '_'.join(sub), list(sub))
            pr = next(p for p in probes if PB(V[nm], V[p]) == 1); expect(other(nm, pr), 1)
def table(a, b, c, d): return tuple(other(p, q) for p in (a, b) for q in (c, d))
def square(tag, n, probes, acts, names):
    """the square from 7 by the actors, each a hit; it returns to 7 up to a phase"""
    y = g(tag, 7, n); expect(other(g(tag, 39, n), y), 1)
    for k, (a, nm) in enumerate(zip(acts, names)):
        expect(other(f'{tag}e{a.bit_length() - 1}', y), 1); y = product(nm, [y, f'{tag}e{a.bit_length() - 1}'])
    defw(f'{tag}back', f'enact({y}, enact({g(tag, 7, n)}, "inv"))', mul(V[y], inv(V[g(tag, 7, n)]))); scalar(f'{tag}back', probes)

expect(J8, JC)
def shape(J, n):   # symmetric, zero on the diagonal, nondegenerate over F2
    rows = [[J[i] >> j & 1 for j in range(n)] for i in range(n)]
    sym = all(rows[i][j] == rows[j][i] for i in range(n) for j in range(n)) and not any(rows[i][i] for i in range(n))
    vs = list(J); rk = 0
    for bit in range(n):
        piv = next((v for v in vs if v >> bit & 1), None)
        if piv is None: continue
        vs = [v ^ piv if v >> bit & 1 else v for v in vs if v != piv]; rk += 1
    return sym and rk == n and all(0 <= v < (1 << n) for v in J)
expect((shape(J8, 8), shape(J6, 6)), (True, True))
def project(B, t, x, y): return t ^ (x if B(t, y) else 0) ^ (y if B(t, x) else 0)
RP8 = (project(Bf(J8), 35, 7, 39), 7 ^ 103)   # Report 20's (r, h): r = the witness 35 projected off (7, 39); h = x + z
RP6 = (project(Bf(J6), 10, 7, 39), 7 ^ 55)
expect((RP8, RP6), ((36, 96), (10, 48)))
say('# 56. The actual fixtures, read with step 35. Register: F15, F16, F18. Words: word, enact. With ../checks/Square.lean')
say('# (11 theorems) and ../checks/square_checks.py; written by ../contact/emit_square.py; see ../contact/SQUARE.md and')
say(f'# DERIVATION step 36. Charts: J8 = {J8} and J6 = {J6} of Origin Report 57 (2b239121); J8 is Blueprint 16\'s cube chart')
say(f'# (checked by the emitter). Report 20\'s constructed silent second pair (r, h) (b2f02922): {RP8} at rank eight, {RP6} at')
say('# rank six; silent to the start (7, 39) and one port with each later receipt, both by construction. The held pair R = (3, 35)')
say('# of Report 58, an actual hit, reaches 1111 with (39, 103) by the own turn 3 by 35 and with (71, 7) by 35 by 3. With real')
say('# turns (step 37) R\'s three charges are odd wherever R\'s own turn is live (32 of the 64 structures with the square\'s turns')
say('# real); 96 = 32 + 64 is always even, so the silent pair\'s route needs the phase i. PairFold\'s (1, 2), (4, 8): two ports,')
say('# a bare port. J6 rests on the literal: the generator\'s rank-six checks together exclude every single symmetric change')
say('# of it, and 15 other charts pass them all; R\'s tables alone admit 448 charts.')
say('model Square { case 1 }')
say('read zero = [0]')
say('# ==== rank eight (J8, four wires) ====')
B8, m8, pr8 = chart('a', J8, 8)
say('# the square 7, 39, 103, 71 by the residents 32, 64, 32, 64: each step a hit, back at 7; the residents are silent')
square('a', 8, pr8, (32, 64, 32, 64), ('as39', 'a103', 'a71', 'a7b'))
expect(other('ae5', 'ae6'), 0)
say('# 39 as reached by the square is the grade 39 (up to a phase)')
defw('ad39', f'enact(as39, enact({g("a", 39, 8)}, "inv"))', mul(V['as39'], inv(V['ag39']))); scalar('ad39', pr8)
say(f'# Report 20\'s pair {RP8}: a pair, silent to the start (7, 39) by construction, with independent grades')
r36, r96 = g('a', RP8[0], 8), g('a', RP8[1], 8); expect(other(r36, r96), 1)
independent(['ag7', 'ag39', r36, r96], pr8); expect(table('ag7', 'ag39', r36, r96), (0, 0, 0, 0))
say('# each later receipt: independent grades and one port (a table of rank one)')
for (p, q) in (('ag39', 'a103'), ('a103', 'a71'), ('a71', 'a7b')):
    independent([p, q, r36, r96], pr8); t = table(p, q, r36, r96)
    expect(t != (0, 0, 0, 0) and (t[0] & t[3]) == (t[1] & t[2]), True)
say('# one own turn of the pair, with the phase i: 96 by 36 is i 36 96, of grade 68; it is a pair with 36, and the middle')
say('# receipt then has table 1111; with i, 36 and the turned word both square to +1, so the lift is an involution')
defw('at68', f'enact(word("iIIII"), {r36}, {r96})', mul(mul((1, (0,) * m8, (0,) * m8), V[r36]), V[r96]))
defw('ad68', f'enact(at68, enact({g("a", 68, 8)}, "inv"))', mul(V['at68'], inv(V['ag68']))); scalar('ad68', pr8)
expect(other(r36, 'at68'), 1); expect(table('a103', 'a71', r36, 'at68'), (1, 1, 1, 1))
for nm in (r36, 'at68'): claim(f'enact(enact({nm}, {nm}), "sign")', 1 if mul(V[nm], V[nm])[0] == 2 else 0)
expect((mul(V[r36], V[r36])[0], mul(V['at68'], V['at68'])[0]), (0, 0))
say('# under the declared charge (odd axis words; one of the structures with real turns) the charges 36, 96, 68 are not all odd: 36 and 96 square to')
say('# +1, 68 to -1; so no real own turn of (36, 96) is live with an invertible lift (RealTurns.lean own_turn_real)')
for nm in (r36, r96, 'ag68'): claim(f'enact(enact({nm}, {nm}), "sign")', 1 if mul(V[nm], V[nm])[0] == 2 else 0)
expect(tuple(mul(V[nm], V[nm])[0] for nm in (r36, r96, 'ag68')), (0, 0, 2))
say('# the held pair R = (3, 35) of Report 58: one port with (39, 103) and with (71, 7)')
g3, g35 = g('a', 3, 8), g('a', 35, 8); expect(other(g3, g35), 1)
for (p, q) in (('ag39', 'a103'), ('a71', 'a7b')):
    independent([p, q, g3, g35], pr8); t = table(p, q, g3, g35)
    expect(t != (0, 0, 0, 0) and (t[0] & t[3]) == (t[1] & t[2]), True)
say('# the real turn of 3 by 35 is the product 35 3 (conjugation by 1 + 35, with 35 odd), of grade 32: it is the resident up to')
say('# a sign (the quotient is a scalar of square +1). With R as (35, 32) the table with (103, 39) is 1111; R\'s line is then 3,')
say('# silent to the other line 64')
defw('at32', f'enact({g35}, {g3})', mul(V[g35], V[g3]))
defw('ad32', f'enact(at32, enact(ae5, "inv"))', mul(V['at32'], inv(V['ae5']))); scalar('ad32', pr8)
claim('enact(enact(ad32, ad32), "sign")', 0); expect(mul(V['ad32'], V['ad32'])[0], 0)
expect(other(g35, 'at32'), 1)
expect(table('a103', 'ag39', g35, 'at32'), (1, 1, 1, 1))
product('alR', [g35, 'at32']); product('alS', ['a103', 'ag39']); expect(other('alR', 'alS'), 0)
say('# the real turn of 35 by 3 is the product 3 35, also of grade 32 up to a sign: with R as (3, 32) the table with (7, 71) is')
say('# 1111; R\'s line is then 35, silent to 64. With R as (35, 32) the table with (7, 71) is not 1111: each receipt needs its own turn')
defw('au32', f'enact({g3}, {g35})', mul(V[g3], V[g35]))
defw('au32d', f'enact(au32, enact(ae5, "inv"))', mul(V['au32'], inv(V['ae5']))); scalar('au32d', pr8)
claim('enact(enact(au32d, au32d), "sign")', 0); expect(mul(V['au32d'], V['au32d'])[0], 0)
expect(other(g3, 'au32'), 1)
expect(table('a7b', 'a71', g3, 'au32'), (1, 1, 1, 1))
product('alR2', [g3, 'au32']); product('alS2', ['a7b', 'a71']); expect(other('alR2', 'alS2'), 0)
def pin8(nm, v): expect(tuple(other(nm, f'ae{i}') for i in range(8)), tuple(B8(v, 1 << i) for i in range(8)))
for nm, v in (('alR', 3), ('alS', 64), ('alR2', 35), ('alS2', 64)): pin8(nm, v)   # the lines pinned to their grades
expect(table('a7b', 'a71', g35, 'at32') != (1, 1, 1, 1), True)
say('# the declared charge (every axis odd): the parents are products of odd axis words, and their squares are claimed as')
say('# they come, with no phase chosen afterwards: R\'s three charges (3, 35 and the real turn 32) and the receipts\' parents all')
say('# square to -1, so both lifts of each R case are invertible; the grade 9 is even and squares to +1 (control)')
RC = (g35, g3, 'at32', 'au32', 'ae5', 'a103', 'ag39', 'a71', 'a7b')
for nm in RC: claim(f'enact(enact({nm}, {nm}), "sign")', 1 if mul(V[nm], V[nm])[0] == 2 else 0)
expect(all(f'prove force(zero, 0, [enact(enact({nm}, {nm}), "sign")], 1)' in SEEN for nm in RC), True)   # every square claimed (some earlier)
expect(RC, ('ag35', 'ag3', 'at32', 'au32', 'ae5', 'a103', 'ag39', 'a71', 'a7b'))   # the fixed list of R's charges and the receipts' parents
expect(tuple(mul(V[nm], V[nm])[0] for nm in RC), (2,) * len(RC))
g9 = g('a', 9, 8); claim(f'enact(enact({g9}, {g9}), "sign")', 0); expect(mul(V[g9], V[g9])[0], 0)
expect(tuple(other(g9, f'ae{i}') for i in range(8)), tuple(B8(9, 1 << i) for i in range(8)))   # the control pinned to grade 9
say('# ==== rank six (J6, three wires) ====')
B6, m6, pr6 = chart('b', J6, 6)
say('# the square 7, 39, 55, 23 by the residents 32, 16, 32, 16: each step a hit, back at 7; the residents are silent')
square('b', 6, pr6, (32, 16, 32, 16), ('bs39', 'b55', 'b23', 'b7b'))
expect(other('be5', 'be4'), 0)
defw('bd39', f'enact(bs39, enact({g("b", 39, 6)}, "inv"))', mul(V['bs39'], inv(V['bg39']))); scalar('bd39', pr6)
say(f'# Report 20\'s pair {RP6}: a pair, silent to the start (7, 39) by construction, with independent grades')
s10, s48 = g('b', RP6[0], 6), g('b', RP6[1], 6); expect(other(s10, s48), 1)
independent(['bg7', 'bg39', s10, s48], pr6); expect(table('bg7', 'bg39', s10, s48), (0, 0, 0, 0))
say('# each later receipt: independent grades and one port')
for (p, q) in (('bg39', 'b55'), ('b55', 'b23'), ('b23', 'b7b')):
    independent([p, q, s10, s48], pr6); t = table(p, q, s10, s48)
    expect(t != (0, 0, 0, 0) and (t[0] & t[3]) == (t[1] & t[2]), True)
say('# one own turn of the pair, with the phase i: 48 by 10 is i 10 48, of grade 58; a pair with 10; the middle receipt then')
say('# has table 1111. With odd axis words, 10 and 48 square to +1 and 58 to -1: not all three odd, so no real route')
defw('bt58', f'enact(word("iIII"), {s10}, {s48})', mul(mul((1, (0,) * m6, (0,) * m6), V[s10]), V[s48]))
defw('bd58', f'enact(bt58, enact({g("b", 58, 6)}, "inv"))', mul(V['bt58'], inv(V['bg58']))); scalar('bd58', pr6)
expect(other(s10, 'bt58'), 1); expect(table('b55', 'b23', s10, 'bt58'), (1, 1, 1, 1))
for nm in (s10, 'bt58'): claim(f'enact(enact({nm}, {nm}), "sign")', 1 if mul(V[nm], V[nm])[0] == 2 else 0)
expect((mul(V[s10], V[s10])[0], mul(V['bt58'], V['bt58'])[0]), (0, 0))
for nm in (s10, s48, 'bg58'): claim(f'enact(enact({nm}, {nm}), "sign")', 1 if mul(V[nm], V[nm])[0] == 2 else 0)
expect(tuple(mul(V[nm], V[nm])[0] for nm in (s10, s48, 'bg58')), (0, 0, 2))
say('# R carried to rank six (as the ledger\'s K9 does; no source gives R there): with (39, 55) and with (23, 7) its table is')
say('# 1001, two ports, so no own turn gives a sign; these tables also constrain the rank-six chart')
h3, h35 = g('b', 3, 6), g('b', 35, 6)
for nm, v in ((h3, 3), (h35, 35)): expect(tuple(other(nm, f'be{i}') for i in range(6)), tuple(B6(v, 1 << i) for i in range(6)))
for (p_, q_) in (('bg39', 'b55'), ('b23', 'b7b')): expect(table(p_, q_, h3, h35), (1, 0, 0, 1))
say('# ==== PairFold on the cube chart, which is J8: the receipts (1, 2) and (4, 8) ====')
c1, c2, c4, c8 = 'ae0', 'ae1', 'ae2', 'ae3'
expect((c1, c2, c4, c8), ('ae0', 'ae1', 'ae2', 'ae3'))   # the axis words of grades 1, 2, 4, 8 (already pinned by the chart claims)
expect(other(c1, c2), 1); expect(other(c4, c8), 1); independent([c1, c2, c4, c8], pr8)
say('# their table is 1001 (rank two, two ports)')
claim(comm(c1, c4), 1); claim(comm(c1, c8), 0); claim(comm(c2, c4), 0); claim(comm(c2, c8), 1)
expect((PB(V[c1], V[c4]), PB(V[c1], V[c8]), PB(V[c2], V[c4]), PB(V[c2], V[c8])), (1, 0, 0, 1))
say('# the fusion 15 of the two lines is silent to all four parents; an outside word is other to it')
product('cd', [c1, c2, c4, c8]); pin8('cd', 15)
for a in (c1, c2, c4, c8): expect(other('cd', a), 0)
o = next(p for p in pr8 if PB(V['cd'], V[p]) == 1); expect(other('cd', o), 1)
print('\n'.join(out))
