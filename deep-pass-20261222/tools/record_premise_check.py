"""The premise "records compose with other", reduced. A record bit attached to each item, with the record of a
combination = record(first) + record(second) + c(u, v), where the correction c reads only the two meanings u, v
(decision 4: the law reads present meanings) and c(0, v) = c(u, 0) = 0. At one place (meanings 0, X, Z, Y) every such
correction is enumerated: 2^9 = 512. Checked:
 1. the records are independent of bracketing, ((xy)z) and (x(yz)) agreeing, exactly when c is a cocycle,
    c(u, v) + c(u + v, w) = c(v, w) + c(u, v + w); otherwise the combination is not associative;
 2. among the cocycles, those whose swap correction records the comparison (c(u, v) + c(v, u) = B(u, v)) all give one
    of exactly the two groups found in record_group_check.py: dihedral or quaternion; bilinearity was not needed;
 3. without the comparison condition, the cocycles also give the commutative groups (records that never register a
    comparison), so the comparison condition is what makes the record a witness.
 4. at one place the bracket-independent corrections are exactly the bilinear ones, so "a record does not depend on
    grouping" is "the record extends bilinearly through both arguments", the move F8 makes for the comparison itself;
    at two places a non-bilinear cocycle (the Core crossing plus the coboundary of a cubic) still gives the same group.
For more places, every cocycle is cohomologous to a bilinear one (standard for elementary abelian 2-groups), so
record_group_check.py's bilinear enumeration covers them. Own code, Python 3."""
import itertools
V = [0, 1, 2, 3]                       # bits (x, z): X = 1, Z = 2, Y = 3
def B(u, v): return ((u & 1) * ((v >> 1) & 1) + ((u >> 1) & 1) * (v & 1)) & 1
pairs = [(u, v) for u in V[1:] for v in V[1:]]
counts = {'all': 0, 'cocycle': 0, 'cocycle_B': 0}; types_B = {}; types_free = {}; nonassoc_ok = True
for bits in itertools.product((0, 1), repeat=len(pairs)):
    c = {(u, v): 0 for u in V for v in V}
    for (u, v), b in zip(pairs, bits): c[(u, v)] = b
    counts['all'] += 1
    G = [(s, u) for s in (0, 1) for u in V]
    mul = lambda a, b: ((a[0] + b[0] + c[(a[1], b[1])]) % 2, a[1] ^ b[1])
    assoc = all(mul(mul(a, b), d) == mul(a, mul(b, d)) for a in G for b in G for d in G)
    coc = all((c[(u, v)] + c[(u ^ v, w)]) % 2 == (c[(v, w)] + c[(u, v ^ w)]) % 2 for u in V for v in V for w in V)
    nonassoc_ok &= assoc == coc
    if not coc: continue
    counts['cocycle'] += 1
    order4 = sum(1 for a in G if mul(a, a) == (1, 0))
    abelian = all(mul(a, b) == mul(b, a) for a in G for b in G)
    key = (order4, abelian)
    if all((c[(u, v)] + c[(v, u)]) % 2 == B(u, v) for u in V for v in V):
        counts['cocycle_B'] += 1; types_B[key] = types_B.get(key, 0) + 1
    else:
        types_free[key] = types_free.get(key, 0) + 1
print('corrections reading only the two meanings: %d; bracket-independent (cocycles): %d; of these recording the comparison: %d' % (counts['all'], counts['cocycle'], counts['cocycle_B']))
print('bracket independence holds exactly when the correction is a cocycle (associativity), in every case: %s' % nonassoc_ok)
print('groups from comparison-recording cocycles, by (elements squaring to the bit, commutative): %s' % dict(sorted(types_B.items())))
print('groups from the other cocycles: %s' % dict(sorted(types_free.items())))
# 4. bracket independence = bilinearity at one place; at two places bilinear corrections are cocycles, and a non-bilinear
#    cocycle (from a cubic f) gives the same group as a bilinear one (cohomologous)
def bilinear(c, VV, add):
    return all(c[(add(u, v), w)] == (c[(u, w)] + c[(v, w)]) % 2 and c[(w, add(u, v))] == (c[(w, u)] + c[(w, v)]) % 2 for u in VV for v in VV for w in VV)
cocycles1 = []
for bits in itertools.product((0, 1), repeat=len(pairs)):
    c = {(u, v): 0 for u in V for v in V}
    for (u, v), b in zip(pairs, bits): c[(u, v)] = b
    if all((c[(u, v)] + c[(u ^ v, w)]) % 2 == (c[(v, w)] + c[(u, v ^ w)]) % 2 for u in V for v in V for w in V): cocycles1.append(c)
bil1 = sum(1 for c in cocycles1 if bilinear(c, V, lambda a, b: a ^ b))
print('one place: bracket-independent corrections %d, of which bilinear %d (so here bracket independence is exactly bilinearity: %s)' % (len(cocycles1), bil1, bil1 == len(cocycles1)))
W = list(range(16))      # two places: bits x1 x2 z1 z2 as a 4-bit number (x in the low 2 bits, z in the high 2)
def B2(u, v): return (bin((u & 3) & (v >> 2)).count('1') + bin((u >> 2) & (v & 3)).count('1')) & 1
cross = {(u, v): bin((u >> 2) & (v & 3)).count('1') & 1 for u in W for v in W}          # the Core crossing z . x'
f = {u: ((u & 1) * ((u >> 1) & 1) * ((u >> 2) & 1)) for u in W}                         # a cubic function, f(0) = 0
cub = {(u, v): (cross[(u, v)] + f[u] + f[v] + f[u ^ v]) % 2 for u in W for v in W}       # cross + coboundary of f
def is_cocycle(c): return all((c[(u, v)] + c[(u ^ v, w)]) % 2 == (c[(v, w)] + c[(u, v ^ w)]) % 2 for u in W for v in W for w in W)
def records_B(c): return all((c[(u, v)] + c[(v, u)]) % 2 == B2(u, v) for u in W for v in W)
def gtype(c):
    G = [(s, u) for s in (0, 1) for u in W]
    mul = lambda a, b: ((a[0] + b[0] + c[(a[1], b[1])]) % 2, a[1] ^ b[1])
    return sum(1 for a in G if mul(a, a) == (1, 0))
two = is_cocycle(cross) and records_B(cross) and bilinear(cross, W, lambda a, b: a ^ b) and is_cocycle(cub) and records_B(cub) \
      and not bilinear(cub, W, lambda a, b: a ^ b) and gtype(cub) == gtype(cross)
print('two places: the Core crossing is a bilinear, comparison-recording cocycle; adding the coboundary of a cubic f gives a non-bilinear cocycle that also records the comparison and gives the same group (%d elements squaring to the bit each): %s'
      % (gtype(cross), two))
ok = nonassoc_ok and bil1 == len(cocycles1) and two and set(types_B) == {(2, False), (6, False)} and all(k[1] for k in types_free)
print(('PASS' if ok else 'FAIL') + ' at one place, records that read only meanings and do not depend on bracketing, and that register the comparison,'
      ' give exactly the dihedral or the quaternion group; without the comparison condition only commutative groups come out')
