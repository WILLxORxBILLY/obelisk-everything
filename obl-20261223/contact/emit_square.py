#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes ../obl/56-Square.obl, the native replay of step 36 (contact/SQUARE.md): the actual
fixtures in .obl's words. Own code. Each chart (rank-eight J8 and rank-six J6 of Origin Report 57, Blueprint 16's cube) is
carried to words by a basis change that keeps the comparison (checks/square_checks.py, line 1). The program first claims
every comparison of the chart's axis words, so the fixture is the actual chart, not a label; then it builds each receipt as a
product of axis words, so every hit, turn and table below is computed by the compiler and claimed.
Run: python3 -I emit_square.py > ../obl/56-Square.obl"""
import itertools, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'checks'))
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'checks', 'square_checks.py')).read().split('# 1\n')[0]
ns = {}; exec(src, ns)  # the charts, the basis change and the word arithmetic of square_checks.py (definitions only)
mul, PB, Bf, to_pauli = ns['mul'], ns['PB'], ns['Bf'], ns['to_pauli']
out = []; V = {}; SEEN = set()
def say(s=''): out.append(s)
def letters(w, m):
    p, x, z = w; s = ''
    for a, b in zip(x, z): s += 'I' if not a and not b else 'X' if a and not b else 'Z' if b and not a else 'J'
    return ('' if p == 0 else 'i' if p == 1 else '-' if p == 2 else '-i') + s
def lit(name, w, m): V[name] = w; say(f'word {name} = word("{letters(w, m)}")')
def defw(name, expr, val): V[name] = val; say(f'word {name} = {expr}')
def comm(a, b): return f'enact(enact(enact({a}, {b}), enact(enact({b}, {a}), "inv")), "sign")'
def claim(expr, v):
    line = f'prove force(zero, 0, [{expr}], {v})'
    if line not in SEEN: SEEN.add(line); say(line)
def other(a, b):
    v = PB(V[a], V[b]); claim(comm(a, b), v); return v
def expect(got, want):
    if got != want: raise SystemExit(f'emit_square: expected {want}, got {got}')
def inv(w): return ((-w[0] + mul((0,) + w[1:], (0,) + w[1:])[0]) % 4, w[1], w[2])
def product(name, names):
    if name in V: return
    expr, val = names[0], V[names[0]]
    for n in names[1:]: expr, val = f'enact({expr}, {n})', mul(val, V[n])
    defw(name, expr, val)
def grade_of(w): return (w[1], w[2])
def scalar_up_to_phase(d, probes):
    """d is a scalar (some phase): silent to X and Z on every wire"""
    for p in probes: claim(comm(d, p), 0)
def independent(names, probes_all):
    """no nonempty product of the four is a scalar: for each, a probe other to it"""
    for r in range(1, 5):
        for sub in itertools.combinations(names, r):
            g = (0, V[sub[0]][1], V[sub[0]][2])
            for n in sub[1:]: g = mul(g, V[n])
            pr = next(p for p in probes_all if PB(g, V[p]) == 1)
            nm = 'x' + '_'.join(sub)
            if len(sub) > 1: product(nm, list(sub))
            else: nm = sub[0]
            expect(other(nm, pr), 1)
def chart(tag, J, n):
    B = Bf(J); phi, m = to_pauli(B, n)
    say(f'# the axis words of the chart; every comparison between them is claimed: the fixture is the actual chart')
    for i in range(n):
        x, z = phi(1 << i); lit(f'{tag}e{i}', (0, x, z), m)
    for i, j in itertools.combinations(range(n), 2): expect(other(f'{tag}e{i}', f'{tag}e{j}'), B(1 << i, 1 << j))
    probes = []
    for k in range(m):
        for c in 'XZ':
            nm = f'{tag}p{c}{k}'; w = (0, tuple(int(c == 'X' and t == k) for t in range(m)), tuple(int(c == 'Z' and t == k) for t in range(m)))
            lit(nm, w, m); probes.append(nm)
    return B, phi, m, probes
def grade_word(tag, v, n):
    nm = f'{tag}g{v}'
    if nm not in V: product(nm, [f'{tag}e{i}' for i in range(n) if v >> i & 1])
    return nm

say('# 56. The actual fixtures, read with step 35. Register: F15, F16, F18. Words: word, enact. With ../checks/Square.lean')
say('# (9 theorems) and ../checks/square_checks.py; written by ../contact/emit_square.py; see ../contact/SQUARE.md and DERIVATION')
say('# step 36. Charts: the rank-eight form J8 and the rank-six form J6 of Origin Report 57 (2b239121), the cube chart of')
say('# Blueprint 16 (5bcfdd53). Rank eight: the held pair R = (3, 35) and the receipts (39, 103), (71, 7) share one port; one own')
say('# turn of R (3 by 35 gives the resident 32) makes the table 1111. Rank six and PairFold: two ports, a bare port, no sign.')
say('model Square { case 1 }')
say('read zero = [0]')
# ---- rank eight ----
say('# ==== rank eight (J8, four wires) ====')
B8, phi8, m8, pr8 = chart('a', ns['J8'], 8)
g = {v: grade_word('a', v, 8) for v in (7, 39, 3, 35)}
r64, r32 = 'ae6', 'ae5'
say('# the square: residents 64 and 32 act in turn, each other to what it acts on; they are silent to each other')
expect(other(r64, g[39]), 1); product('a103', [g[39], r64]); expect(other(r32, 'a103'), 1); product('a71', ['a103', r32])
expect(other(r64, 'a71'), 1); product('a7b', ['a71', r64]); expect(other(r32, 'a7b'), 1)
defw('aback', f'enact(a7b, enact({g[7]}, "inv"))', mul(V['a7b'], inv(V[g[7]])))
say('# back at 7, up to a phase')
scalar_up_to_phase('aback', pr8)
expect(other(r32, r64), 0)
say('# R is a pair; with (39, 103) and with (71, 7) the four grades are independent')
expect(other(g[3], g[35]), 1)
independent([g[39], 'a103', g[3], g[35]], pr8)
independent(['a71', 'a7b', g[3], g[35]], pr8)
say('# the tables: 0101 with (39, 103), 1010 with (71, 7): rank one, one port')
for a, b in ((g[39], g[3]), (g[39], g[35]), ('a103', g[3]), ('a103', g[35])): other(a, b)
for a, b in (('a71', g[3]), ('a71', g[35]), ('a7b', g[3]), ('a7b', g[35])): other(a, b)
expect(tuple(PB(V[a], V[b]) for a, b in ((g[39], g[3]), (g[39], g[35]), ('a103', g[3]), ('a103', g[35]))), (0, 1, 0, 1))
say('# one own turn of R: 3 turned by 35 is i 35 3, whose grade is the resident 32')
defw('at32', f'enact(word("iIIII"), {g[35]}, {g[3]})', mul(mul((1, (0,) * m8, (0,) * m8), V[g[35]]), V[g[3]]))
defw('ad32', f'enact(at32, enact({r32}, "inv"))', mul(V['at32'], inv(V[r32])))
scalar_up_to_phase('ad32', pr8)
say('# with R as (35, 32): the tables become 1111 with (103, 39) and with (7, 71)')
for a in ('a103', g[39]):
    for b in (g[35], 'at32'): expect(other(a, b), 1)
for a in ('a7b', 'a71'):
    for b in ('at32', g[3]): expect(other(a, b), 1)
say('# the lines: R\'s is now 3 (35 times 32), the other\'s is 64 (103 times 39); they are silent, so the turns by them commute')
product('alR', [g[35], 'at32']); product('alS', ['a103', g[39]]); expect(other('alR', 'alS'), 0)
say('# signed structure of Blueprint 16 (every axis odd): the four parents square to -1 (written with the phase that gives it)')
for v, nm in ((35, g[35]), (32, 'at32'), (103, 'a103'), (39, g[39])):
    w = V[nm]; sq = mul(w, w)[0]  # 0: +1, 2: -1
    if sq == 0: defw(f'{nm}o', f'enact(word("iIIII"), {nm})', mul((1, (0,) * m8, (0,) * m8), w)); nm2 = f'{nm}o'
    else: nm2 = nm
    claim(f'enact(enact({nm2}, {nm2}), "sign")', 1)
# ---- rank six ----
say('# ==== rank six (J6, three wires) ====')
B6, phi6, m6, pr6 = chart('b', ns['J6'], 6)
h = {v: grade_word('b', v, 6) for v in (7, 39, 3, 35)}
s16, s32 = 'be4', 'be5'
say('# the square: residents 16 and 32 act in turn; they are silent to each other')
expect(other(s16, h[39]), 1); product('b55', [h[39], s16]); expect(other(s32, 'b55'), 1); product('b23', ['b55', s32])
expect(other(s16, 'b23'), 1); product('b7b', ['b23', s16]); expect(other(s32, 'b7b'), 1); expect(other(s16, s32), 0)
expect(other(h[3], h[35]), 1)
say('# R with (39, 55) and with (23, 7): independent grades, table 1001 (rank two, two ports)')
independent([h[39], 'b55', h[3], h[35]], pr6)
independent(['b23', 'b7b', h[3], h[35]], pr6)
for (p, q) in ((h[39], 'b55'), ('b23', 'b7b')):
    expect(tuple(other(a, b) for a in (p, q) for b in (h[3], h[35])), (1, 0, 0, 1))
say('# the fusion of the two lines, 48, is silent to all four parents: a bare port; an outside word is other to it')
for k, (p, q) in enumerate(((h[39], 'b55'), ('b23', 'b7b'))):
    product(f'bd{k}', [p, q, h[3], h[35]])
    for a in (p, q, h[3], h[35]): expect(other(f'bd{k}', a), 0)
    o = next(pp for pp in pr6 if PB(V[f'bd{k}'], V[pp]) == 1); expect(other(f'bd{k}', o), 1)
# ---- PairFold ----
say('# ==== PairFold on the cube chart (four wires) ====')
BC, phiC, mC, prC = chart('c', ns['JC'], 8)
c1, c2, c4, c8 = 'ce0', 'ce1', 'ce2', 'ce3'
expect(other(c1, c2), 1); expect(other(c4, c8), 1)
independent([c1, c2, c4, c8], prC)
say('# the receipts (1, 2) and (4, 8): table 1001, two ports')
expect(tuple(other(a, b) for a in (c1, c2) for b in (c4, c8)), (1, 0, 0, 1))
say('# the fusion 15 is silent to all four parents; an outside word is other to it')
product('cd', [c1, c2, c4, c8])
for a in (c1, c2, c4, c8): expect(other('cd', a), 0)
o = next(pp for pp in prC if PB(V['cd'], V[pp]) == 1); expect(other('cd', o), 1)
print('\n'.join(out))
