#!/usr/bin/env python3
"""Agent-written, 2027-01-01. Writes ../obl/55-Contact.obl, the native replay of step 35 (contact/CONTACT.md).
Own code. It computes, with its own signed-word arithmetic, which branch each step takes (a turn acts only on what it is
other to), writes every such comparison as a `prove` claim, and pins each result (the root blocks to the rule, the lift
images by two word identities that force them), so that a wrong branch is refused: ../checks/contact_mutation_checks.py.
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
import re
V = {}  # name -> word value
R = {}  # name -> its definition with every name resolved, so that one word under two names is seen as one
out = []
def say(s=''): out.append(s)
def resolve(expr): return re.sub(r'\b[A-Za-z_][A-Za-z0-9_]*\b', lambda m: R.get(m.group(0), m.group(0)), expr)
def defw(name, expr, val):
    V[name] = val; say(f'word {name} = {expr}')
    R[name] = R[expr] if expr in R else '(' + resolve(expr) + ')'  # a bare alias is the same word
def lit(name, s): defw(name, f'word("{s}")', word(s))
def comm(a, b): return f'enact(enact(enact({a}, {b}), enact(enact({b}, {a}), "inv")), "sign")'
SEEN = set()
BLOCKS = {}
ACTS = {}
PINNED = set()
def claim(expr, v, key=None):
    """each fact once: two claims on the same words (after names are resolved) are one claim"""
    k = key if key is not None else resolve(expr)
    if k not in SEEN: SEEN.add(k); say(f'prove force(zero, 0, [{expr}], {v})')
def other(a, b):
    v = B(V[a], V[b]); claim(comm(a, b), v, ('c',) + tuple(sorted((R[a], R[b])))); return v
def expect(got, want):
    """like assert, but never skipped: the calls that make claims must always run"""
    if got != want: raise SystemExit(f'emit_obl: expected {want}, got {got}')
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
say('# (26 theorems) and ../checks/contact_checks.py; written by ../contact/emit_obl.py; see ../contact/CONTACT.md and DERIVATION')
say('# step 35. A contact is two parents that are other: x, y (wire 1) and z, w. Its line is their fusion. The lift (x + y)/sqrt 2')
say('# is a sum, not a word. lift_factor: it is x times the quarter turn by the line, so its action on a word g is')
say('# x T(g) x^-1, where T(g) = line g if g is other to the line and g otherwise; every branch below is a claim. For each of')
say('# the 16 tables M of cross comparisons: the pairs, the four comparisons, the four grades independent, the lines (private')
say('# or not, other or not). Then where the two orders differ: stripes on a parent, checkerboards only on a word other to the')
say('# fusion of the two lines (four parents agree, one outside word flips), 1111 by a root (its X pushed through signed')
say('# quarter turns, every block pinned). Every lift image is pinned by two word identities that force it. Then ends,')
say('# meetings from silence, own turns, and controls.')
say('model Contact { case 1 }')
say('read zero = [0]')
for p in PROBES: lit(p, ''.join(('X' if p[1] == 'x' else 'Z') if k == int(p[2]) - 1 else 'I' for k in range(4)))
lit('i1', 'iIIII')
lit('x', 'XIII'); lit('y', 'ZIII'); defw('lx', 'enact(x, y)', mul(V['x'], V['y']))
say('# Side 1: x and y are questions and other. The probes X, Z on wires 1 and 2 give a triangular table of comparisons with')
say('# x, y, z, w below, so the four grades are independent for every table')
question('x'); question('y'); other('x', 'y')
for p in ('pz1', 'px1', 'pz2', 'px2'):
    for q in ('x', 'y'): other(p, q)
def act(L_name, parent, partner, g, tag):
    """the signed action of the lift (parent + partner; line L = parent partner) on the named word g; defines and returns
    the image h's name. h is computed by the turn by the line, then conjugation by the parent. Then it is pinned with no
    branch left unchecked: (parent + partner) g = h (parent + partner), split by grade, gives two word identities, either
    parent g = h parent and partner g = h partner, or parent g = h partner and partner g = h parent. Each pair forces h to
    be the true image; if the wrong pair were written, the words would differ in grade and the compiler would refuse."""
    key = (R[parent], R[partner], R[g])
    if key in ACTS: return ACTS[key]  # the same lift on the same word: one named image, pinned once
    t = f'{g}_{tag}t'
    if other(L_name, g): defw(t, f'enact({L_name}, {g})', mul(V[L_name], V[g]))
    else: defw(t, g, V[g])
    img = f'{g}_{tag}'
    defw(img, f'enact({parent}, {t}, enact({parent}, "inv"))', mul(mul(V[parent], V[t]), inv(V[parent])))
    ACTS[key] = img
    same = B(V[g], V[parent]) == B(V[g], V[partner])  # h has g's grade
    for n, (a, b_) in enumerate(((parent, parent), (partner, partner)) if same else ((parent, partner), (partner, parent))):
        d = f'{img}k{n}'
        defw(d, f'enact(enact({a}, {g}), enact(enact({img}, {b_}), "inv"))', mul(mul(V[a], V[g]), inv(mul(V[img], V[b_]))))
        equal_sign(d, 0)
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
        cands = ['x', 'y', z, w] if L == 'stripe' else []; found = L != 'stripe'
        if L == 'checkerboard':
            defw(f'd{k}', f'enact(lx, {lz})', mul(V['lx'], V[lz]))
            for q in ('x', 'y', z, w): expect(other(f'd{k}', q), 0)
            for s in itertools.product('IXZY', repeat=3):
                t = word(''.join(s) + 'I')
                if B(t, V[f'd{k}']): lit(f'o{k}', ''.join(s) + 'I'); break
            expect(other(f'd{k}', f'o{k}'), 1)
            cands = ['x', 'y', z, w, f'o{k}']
        for g in cands:
            a1 = act(lz, z, w, g, f'V{k}'); uv = act('lx', 'x', 'y', a1, f'U{k}')
            b1 = act('lx', 'x', 'y', g, f'U{k}'); vu = act(lz, z, w, b1, f'V{k}')
            q = f'q{k}_{g}'; defw(q, f'enact({uv}, enact({vu}, "inv"))', mul(V[uv], inv(V[vu])))
            val = V[q]
            if L == 'stripe' and val == word('-IIII'):
                say(f'# the two orders send {g} to opposite signs'); equal_sign(q, 1); found = True; break
            if L == 'checkerboard':
                s = 0 if g in ('x', 'y', z, w) else 1
                say(f'# the two orders agree on {g}' if s == 0 else f'# the two orders send the outside word {g} to opposite signs')
                equal_sign(q, s)
        assert found
    if L in ('scalar -1', 'equal'):
        if 'xr' not in V: lit('xr', 'IIIX'); lit('zr', 'IIIZ'); lit('mi1', '-iIIII')
        e = other('x', z)
        say(f'# root on wire 4. A branch-conditioned word v is three signed quarter turns: by Z v (minus), by v, by Z (Z = the')
        say('# root\'s Z). A signed quarter turn by m sends g to (+ or -) i m g if g is other to m, and leaves g if not. Each branch')
        say(f'# is a claim. The root\'s X goes through branch-conditioned x, {z}, x, {z}, and ends as +X or -X.')
        def sturn(m, sgn, g, tag):
            t = f'{tag}'
            if other(m, g): defw(t, f'enact({"i1" if sgn > 0 else "mi1"}, {m}, {g})', mul(mul(V['i1' if sgn > 0 else 'mi1'], V[m]), V[g]))
            else: defw(t, g, V[g])
            return t
        def branch(v, g, tag):
            zv = f'zm_{v}'
            if zv not in V: defw(zv, f'enact(zr, {v})', mul(V['zr'], V[v]))
            key = (v, R[g])
            if key in BLOCKS: return BLOCKS[key]  # the same block on the same word: one named block, pinned once
            a = sturn(zv, -1, g, tag + 'a'); b_ = sturn(v, 1, a, tag + 'b'); out_ = sturn('zr', 1, b_, tag + 'c')
            BLOCKS[key] = out_; return out_
        # after each block, the root's charge is pinned to the rule's image: X -> X v, Z -> Z, g -> g Z if g is other to v
        # (exact, with signs: contact_checks.py line 9), so no sign pattern can cancel between blocks
        rule = [['xr', 'x'], ['xr', z, 'x'] + (['zr'] if e else []), ['xr', 'x', z] + (['zr'] if e else []) + ['x'] + (['zr'] if e else []),
                ['xr', z, 'x'] + (['zr'] if e else []) + [z] + (['zr'] if e else []) + ['x'] + (['zr', 'zr'] if e else [])]
        g = 'xr'
        for j, v in enumerate(('x', z, 'x', z)):
            g = branch(v, g, f'r{k}_{j}')
            if g in PINNED: continue  # a reused block is pinned where it was first made
            PINNED.add(g)
            ex = e_mul(*rule[j]); defw(f'e{k}_{j}', ex[0], ex[1])
            defw(f'p{k}_{j}', f'enact({g}, enact(e{k}_{j}, "inv"))', mul(V[g], inv(V[f'e{k}_{j}']))); equal_sign(f'p{k}_{j}', 0)
        defw(f'rd{k}', f'enact({g}, enact(xr, "inv"))', mul(V[g], inv(V['xr'])))
        say(f'# the root reads {"-1: the two orders of the lifts differ by the sign" if e else "+1: the two orders are equal"}')
        equal_sign(f'rd{k}', e)
        say(f'# one contact is enough: x branch-conditioned twice, {z} acting in both branches (conjugation by {z}). After the')
        say(f'# first, the root\'s charge is other to {z} exactly when the contacts share the port: the port passes on (step 32)')
        g = branch('x', 'xr', f's{k}_0')
        if g not in PINNED:
            PINNED.add(g); defw(f'sp{k}_0', f'enact({g}, enact(e{k}_0, "inv"))', mul(V[g], inv(V[f'e{k}_0']))); equal_sign(f'sp{k}_0', 0)
        expect(other(g, z), e)
        defw(f's{k}_1', f'enact({z}, {g}, enact({z}, "inv"))', mul(mul(V[z], V[g]), inv(V[z])))
        g = branch('x', f's{k}_1', f's{k}_2')
        defw(f'sp{k}_2', f'enact({g}, enact(enact(s{k}_1, x), "inv"))', mul(V[g], inv(mul(V[f's{k}_1'], V['x'])))); equal_sign(f'sp{k}_2', 0)
        defw(f's{k}_3', f'enact({z}, {g}, enact({z}, "inv"))', mul(mul(V[z], V[g]), inv(V[z])))
        defw(f'sd{k}', f'enact(s{k}_3, enact(xr, "inv"))', mul(V[f's{k}_3'], inv(V['xr'])))
        equal_sign(f'sd{k}', e)
        if not e:
            say('# the meeting charge Z x is other to the root\'s X and to y: the root takes a port to contact 1')
            other('zm_x', 'xr'); other('zm_x', 'y')
        say('# control, by construction: a root that never meets is silent to both contacts, and stays so (no_port_from_silence)')
        for q in ('x', 'y', z, w): other('xr', q)
        if e:
            say('# control: the source -x in place of x has the same comparisons, and the root reads the same. So the reading')
            say('# depends on the comparisons only, and cannot tell this substitute from the original')
            lit('xm', '-XIII'); question('xm')
            g = branch('xm', 'xr', 'm0')
            defw('mp0', f'enact({g}, enact(enact(xr, xm), "inv"))', mul(V[g], inv(mul(V['xr'], V['xm'])))); equal_sign('mp0', 0)
            defw('m1', f'enact({z}, {g}, enact({z}, "inv"))', mul(mul(V[z], V[g]), inv(V[z])))
            g = branch('xm', 'm1', 'm2')
            defw('mp2', f'enact({g}, enact(enact(m1, xm), "inv"))', mul(V[g], inv(mul(V['m1'], V['xm'])))); equal_sign('mp2', 0)
            defw('m3', f'enact({z}, {g}, enact({z}, "inv"))', mul(mul(V[z], V[g]), inv(V[z])))
            defw('md', 'enact(m3, enact(xr, "inv"))', mul(V['m3'], inv(V['xr'])))
            equal_sign('md', e)
assert counts == {'lines other': 8, 'stripe': 4, 'checkerboard': 2, 'scalar -1': 1, 'equal': 1}

say('# Ends of one chart (step 32): g1, g2 on one side, g3, g4 on the other, all six pairs other. The lines g1 g2 and g3 g4')
say('# share no end, so they are silent (step 29). Take the port g1, g3 off: what is left is silent, so exactly one port.')
for n, s in (('g1', 'XIII'), ('g2', 'YIII'), ('g3', 'ZXII'), ('g4', 'ZYII')): lit(n, s); question(n)
for a, b in itertools.combinations(('g1', 'g2', 'g3', 'g4'), 2): expect(other(a, b), 1)
defw('l12', 'enact(g1, g2)', mul(V['g1'], V['g2'])); defw('l34', 'enact(g3, g4)', mul(V['g3'], V['g4']))
expect(other('l12', 'l34'), 0)
for a, b in (('l12', 'g3'), ('l12', 'g4'), ('l34', 'g1'), ('l34', 'g2')): expect(other(a, b), 0)
defw('g2r', 'enact(g2, g1)', mul(V['g2'], V['g1'])); defw('g4r', 'enact(g4, g3)', mul(V['g4'], V['g3']))
for a, b in (('g2r', 'g3'), ('g1', 'g4r'), ('g2r', 'g4r')): expect(other(a, b), 0)

say('# A meeting from silence (table 0000). b is a question other to all four parents. It acts on both x and y: the pair')
say('# stays, the table becomes 1111, and the line stays private. Acting on x alone breaks the pair. A go-between silent to y,')
say('# acting on x, gives the stripe 1100, with a line that is not private.')
lit('b', 'YYII'); question('b')
for q in ('x', 'y', 'z0000', 'w0000'): expect(other('b', q), 1)
defw('xb', 'enact(i1, x, b)', mul(mul(V['i1'], V['x']), V['b'])); defw('yb', 'enact(i1, y, b)', mul(mul(V['i1'], V['y']), V['b']))
question('xb'); question('yb'); expect(other('xb', 'yb'), 1)
for a in ('xb', 'yb'):
    for q in ('z0000', 'w0000'): expect(other(a, q), 1)
defw('lb', 'enact(xb, yb)', mul(V['xb'], V['yb']))
for q in ('z0000', 'w0000'): expect(other('lb', q), 0)
expect(other('xb', 'y'), 0)
lit('b2', 'ZYII'); question('b2'); expect(other('b2', 'x'), 1); expect(other('b2', 'y'), 0)
defw('x2', 'enact(i1, x, b2)', mul(mul(V['i1'], V['x']), V['b2'])); question('x2'); expect(other('x2', 'y'), 1)
got = tuple(other(a, q) for a in ('x2', 'y') for q in ('z0000', 'w0000')); assert got == (1, 1, 0, 0)
defw('l2', 'enact(x2, y)', mul(V['x2'], V['y'])); expect(other('l2', 'z0000'), 1)
say('# A go-between other to x and z only (ZZI) makes table 1000: one port. The sides\' own turns then give 1111 (y turned by')
say('# the new x, w turned by z): own turns change the table, not the number of ports')
lit('b3', 'ZZII'); question('b3')
expect([other('b3', q) for q in ('x', 'y', 'z0000', 'w0000')], [1, 0, 1, 0])
defw('x3', 'enact(i1, x, b3)', mul(mul(V['i1'], V['x']), V['b3'])); question('x3')
expect(tuple(other(a, q) for a in ('x3', 'y') for q in ('z0000', 'w0000')), (1, 0, 0, 0))
expect(other('x3', 'y'), 1)
defw('y3', 'enact(i1, x3, y)', mul(mul(V['i1'], V['x3']), V['y'])); question('y3')
defw('w3', 'enact(i1, z0000, w0000)', mul(mul(V['i1'], V['z0000']), V['w0000'])); question('w3')
expect(other('x3', 'y3'), 1); expect(other('z0000', 'w3'), 1)
expect(tuple(other(a, q) for a in ('x3', 'y3') for q in ('z0000', 'w3')), (1, 1, 1, 1))
print('\n'.join(out))
