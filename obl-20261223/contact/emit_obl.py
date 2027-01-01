#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes ../obl/55-Contact.obl, the native replay of step 35 (contact/CONTACT.md).
Own code. It computes, with its own signed-word arithmetic, which branch each step takes (a turn acts only on what it is
other to), and writes every such comparison as a `prove` claim, so the compiler checks each branch the program relies on.
Run: python3 -I emit_obl.py > ../obl/55-Contact.obl"""
import itertools

def word(s):
    p = 0
    if s[0] in '+-': p = 2 if s[0] == '-' else 0; s = s[1:]
    if s[0] == 'i': p += 1; s = s[1:]
    x = tuple(1 if c in 'XJY' else 0 for c in s); z = tuple(1 if c in 'ZJY' else 0 for c in s)
    p += s.count('Y')
    return (p % 4, x, z)
def mul(a, b):
    return ((a[0] + b[0] + 2 * sum(u * v for u, v in zip(a[2], b[1]))) % 4,
            tuple(u ^ v for u, v in zip(a[1], b[1])), tuple(u ^ v for u, v in zip(a[2], b[2])))
def inv(a):
    r = (0, a[1], a[2]); return ((-a[0] + mul(r, r)[0]) % 4, a[1], a[2])
def B(a, b): return (sum(u * v for u, v in zip(a[1], b[2])) + sum(u * v for u, v in zip(a[2], b[1]))) % 2
ONE = word('IIII')
V = {}  # name -> word value
out = []
def say(s=''): out.append(s)
def defw(name, expr, val):
    V[name] = val; say(f'word {name} = {expr}')
def lit(name, s): defw(name, f'word("{s}")', word(s))
def comm(a, b): return f'enact(enact(enact({a}, {b}), enact(enact({b}, {a}), "inv")), "sign")'
def claim(expr, v): say(f'prove force(zero, 0, [{expr}], {v})')
def other(a, b):
    v = B(V[a], V[b]); claim(comm(a, b), v); return v
def question(a):
    assert mul(V[a], V[a]) == ONE; claim(f'enact(enact({a}, {a}), "sign")', 0)
def e_mul(*names):
    """the product of named words as a nested enact, and its value"""
    expr, val = names[0], V[names[0]]
    for n in names[1:]: expr, val = f'enact({expr}, {n})', mul(val, V[n])
    return expr, val
PROBES = ['p' + c + str(k) for k in range(1, 5) for c in 'xz']
def equal_sign(d, s):
    """d is s times the identity: its sign, its square, and silence to X and Z on every wire"""
    val = V[d]; assert not any(val[1]) and not any(val[2]) and val[0] == 2 * s
    claim(f'enact({d}, "sign")', s); claim(f'enact(enact({d}, {d}), "sign")', 0)
    for p in PROBES: claim(comm(d, p), 0)

P1 = {(0, 0): 'I', (1, 0): 'Z', (0, 1): 'X', (1, 1): 'Y'}
def fixture(M):
    m11, m12, m21, m22 = M
    pz, pw = P1[(m11, m21)], P1[(m12, m22)]; b = B(word(pz + 'III'), word(pw + 'III'))
    return pz + 'X' + ('X' if b else 'I') + 'I', pw + 'Z' + ('Z' if b else 'I') + 'I'
def level(M):
    if sum(M) % 2: return 'lines other'
    if len(set(M)) > 1: return 'checkerboard' if M[0] == M[3] and M[1] == M[2] else 'stripe'
    return 'scalar -1' if M[0] else 'equal'

say('# 55. Two contacts and the order of their lifts. Register: F15, F16, F18. Words: word, enact. With ../checks/Contact.lean')
say('# (22 theorems) and ../checks/contact_checks.py; written by ../contact/emit_obl.py; see ../contact/CONTACT.md and DERIVATION')
say('# step 35. A contact is two parents that are other: x, y (wire 1) and z, w. Its line is their fusion. The lift (x + y)/sqrt 2')
say('# is a sum, not a word. lift_factor: it is x times the quarter turn by the line, so its action on a word g is')
say('# x T(g) x^-1, where T(g) = line g if g is other to the line and g otherwise; every branch below is a claim. For each of')
say('# the 16 tables M of cross comparisons: the pairs, the four comparisons, the four grades independent, the lines (private')
say('# or not, other or not). Then where the two orders differ: stripes on a parent, checkerboards only on a word other to the')
say('# fusion of the two lines, 1111 only by a root. Then ends of one chart, a meeting from silence, and the controls.')
say('model Contact { case 1 }')
say('read zero = [0]')
for p in PROBES: lit(p, ''.join(('X' if p[1] == 'x' else 'Z') if k == int(p[2]) - 1 else 'I' for k in range(4)))
lit('i1', 'iIIII')
lit('x', 'XIII'); lit('y', 'ZIII'); defw('lx', 'enact(x, y)', mul(V['x'], V['y']))
say('# Side 1: x and y are questions and other. With the probes on wires 1 and 2 they are independent of anything on wire 2 on')
question('x'); question('y'); other('x', 'y')
for p in ('pz1', 'px1', 'pz2', 'px2'):
    for q in ('x', 'y'): other(p, q)
def act(L_name, parent, g, tag):
    """the signed action of the lift (parent, line L) on the named word g; defines and returns the image's name"""
    t = f'{g}_{tag}t'
    if other(L_name, g): defw(t, f'enact({L_name}, {g})', mul(V[L_name], V[g]))
    else: defw(t, g, V[g])
    img = f'{g}_{tag}'
    defw(img, f'enact({parent}, {t}, enact({parent}, "inv"))', mul(mul(V[parent], V[t]), inv(V[parent])))
    return img
counts = {}
for M in itertools.product((0, 1), repeat=4):
    k = ''.join(map(str, M)); L = level(M); counts[L] = counts.get(L, 0) + 1
    zs, ws = fixture(M); z, w, lz = f'z{k}', f'w{k}', f'lz{k}'
    say(f'# table {k}: {L}')
    lit(z, zs); lit(w, ws); question(z); question(w); other(z, w)
    got = tuple(B(V[a], V[b]) for a in ('x', 'y') for b in (z, w)); assert got == M
    for a in ('x', 'y'):
        for b in (z, w): other(a, b)
    for p in ('pz2', 'px2'):
        for q in (z, w): other(p, q)
    defw(lz, f'enact({z}, {w})', mul(V[z], V[w]))
    priv = [other('lx', z), other('lx', w), other(lz, 'x'), other(lz, 'y')]
    lo = other('lx', lz)
    assert (not any(priv)) == (len(set(M)) == 1) and lo == sum(M) % 2
    if L in ('stripe', 'checkerboard'):
        # the two orders on a word: UV applies V first
        cands = ['x', 'y', z, w] if L == 'stripe' else []
        if L == 'checkerboard':
            defw(f'd{k}', f'enact(lx, {lz})', mul(V['lx'], V[lz]))
            for q in ('x', 'y', z, w): assert other(f'd{k}', q) == 0
            for s in itertools.product('IXZY', repeat=3):
                t = word(''.join(s) + 'I')
                if B(t, V[f'd{k}']): lit(f'o{k}', ''.join(s) + 'I'); break
            assert other(f'd{k}', f'o{k}') == 1
            cands = ['x', f'o{k}']
        for g in cands:
            a1 = act(lz, z, g, f'V{k}'); uv = act('lx', 'x', a1, 'U')
            b1 = act('lx', 'x', g, f'U{k}'); vu = act(lz, z, b1, 'V')
            q = f'q{k}_{g}'; defw(q, f'enact({uv}, enact({vu}, "inv"))', mul(V[uv], inv(V[vu])))
            val = V[q]
            if L == 'stripe' and val == word('-IIII'):
                say(f'# the two orders send {g} to opposite signs'); equal_sign(q, 1); break
            if L == 'checkerboard':
                s = 0 if g == 'x' else 1
                say(f'# the two orders agree on {g}' if s == 0 else f'# the two orders send the outside word {g} to opposite signs')
                equal_sign(q, s)
    if L in ('scalar -1', 'equal'):
        say(f'# root on wire 4. Four branch-conditioned parents x, {z}, x, {z}: the root\'s X goes to X times their')
        say('# commutator. Rule of a branch-conditioned word v: X of the root -> X v; Z of the root stays; g -> g Z if g is other to v')
        if 'xr' not in V: lit('xr', 'IIIX'); lit('zr', 'IIIZ')
        e = other('x', z)
        r1 = e_mul('xr', 'x'); defw(f'r1_{k}', r1[0], r1[1])
        # C_z on X_r x: X_r -> X_r z, x -> x Z^e
        f = ['xr', z, 'x'] + (['zr'] if e else []); ex = e_mul(*f); defw(f'r2_{k}', ex[0], ex[1])
        # C_x on X_r z x Z^e: X_r -> X_r x, z -> z Z^e, x -> x, Z -> Z
        f = ['xr', 'x', z] + (['zr'] if e else []) + ['x'] + (['zr'] if e else []); ex = e_mul(*f); defw(f'r3_{k}', ex[0], ex[1])
        # C_z on X_r x z Z^e x Z^e: X_r -> X_r z, x -> x Z^e, z -> z, Z -> Z
        f = ['xr', z, 'x'] + (['zr'] if e else []) + [z] + (['zr'] if e else []) + ['x'] + (['zr', 'zr'] if e else [])
        ex = e_mul(*f); defw(f'r4_{k}', ex[0], ex[1])
        defw(f'rd{k}', f'enact(r4_{k}, enact(xr, "inv"))', mul(V[f'r4_{k}'], inv(V['xr'])))
        say(f'# the root reads {"-1: the two orders of the lifts differ by the sign" if e else "+1: the two orders are equal"}')
        equal_sign(f'rd{k}', e)
        defw(f'mp{k}', 'enact(zr, x)', mul(V['zr'], V['x']))
        say('# the meeting charge Z x is other to the root\'s X and to y: the root must take a port to the contact')
        other(f'mp{k}', 'xr'); other(f'mp{k}', 'y')
        say('# control: without meetings the root is silent to both contacts, so no step of theirs moves its X')
        for q in ('x', 'y', z, w): other('xr', q)
        if e:
            say('# control: the opposite-signed parent -x gives the same comparison and the same action on z')
            lit('xm', '-XIII'); other('xm', z)
            defw('cm', f'enact(enact(xm, {z}, enact(xm, "inv")), enact(enact(x, {z}, enact(x, "inv")), "inv"))',
                 mul(mul(mul(V['xm'], V[z]), inv(V['xm'])), inv(mul(mul(V['x'], V[z]), inv(V['x'])))))
            equal_sign('cm', 0)
assert counts == {'lines other': 8, 'stripe': 4, 'checkerboard': 2, 'scalar -1': 1, 'equal': 1}

say('# Ends of one chart (step 32): g1, g2 on one side, g3, g4 on the other, all six pairs other. The lines g1 g2 and g3 g4')
say('# share no end, so they are silent (step 29). Take the port g1, g3 off: what is left is silent, so exactly one port.')
for n, s in (('g1', 'XIII'), ('g2', 'YIII'), ('g3', 'ZXII'), ('g4', 'ZYII')): lit(n, s); question(n)
for a, b in itertools.combinations(('g1', 'g2', 'g3', 'g4'), 2): assert other(a, b) == 1
defw('l12', 'enact(g1, g2)', mul(V['g1'], V['g2'])); defw('l34', 'enact(g3, g4)', mul(V['g3'], V['g4']))
assert other('l12', 'l34') == 0
for a, b in (('l12', 'g3'), ('l12', 'g4'), ('l34', 'g1'), ('l34', 'g2')): assert other(a, b) == 0
defw('g2r', 'enact(g2, g1)', mul(V['g2'], V['g1'])); defw('g4r', 'enact(g4, g3)', mul(V['g4'], V['g3']))
for a, b in (('g2r', 'g3'), ('g1', 'g4r'), ('g2r', 'g4r')): assert other(a, b) == 0

say('# A meeting from silence (table 0000). b is a question other to all four parents. It acts on both x and y: the pair')
say('# stays, the table becomes 1111, and the line stays private. Acting on x alone breaks the pair. A go-between silent to y,')
say('# acting on x, gives the stripe 1100, with a line that is not private.')
lit('b', 'YYII'); question('b')
for q in ('x', 'y', 'z0000', 'w0000'): assert other('b', q) == 1
defw('xb', 'enact(i1, x, b)', mul(mul(V['i1'], V['x']), V['b'])); defw('yb', 'enact(i1, y, b)', mul(mul(V['i1'], V['y']), V['b']))
question('xb'); question('yb'); assert other('xb', 'yb') == 1
for a in ('xb', 'yb'):
    for q in ('z0000', 'w0000'): assert other(a, q) == 1
defw('lb', 'enact(xb, yb)', mul(V['xb'], V['yb']))
for q in ('z0000', 'w0000'): assert other('lb', q) == 0
assert other('xb', 'y') == 0
lit('b2', 'ZYII'); question('b2'); assert other('b2', 'x') == 1 and other('b2', 'y') == 0
defw('x2', 'enact(i1, x, b2)', mul(mul(V['i1'], V['x']), V['b2'])); question('x2'); assert other('x2', 'y') == 1
got = tuple(other(a, q) for a in ('x2', 'y') for q in ('z0000', 'w0000')); assert got == (1, 1, 0, 0)
defw('l2', 'enact(x2, y)', mul(V['x2'], V['y'])); assert other('l2', 'z0000') == 1
print('\n'.join(out))
