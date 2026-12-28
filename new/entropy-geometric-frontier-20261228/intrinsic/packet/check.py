"""Independent exhaustive check. Standard Python, integer and rational arithmetic."""
import sys
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
print("Python", sys.version.split()[0])

# Counter hits, by packet identifier. Repeated triples have distinct identifiers.
family = [(0, 1, 2)] * 269 + [(3, 4, 5)] + [(0, 1, 5)] * 17 + [(2, 3, 4), (6, 7, 8)]
triples = {f"x{i}": t for i, t in enumerate(family)}
packets = {x: tuple(("E", i) for i in t) for x, t in triples.items()}
z = [f"z{i}" for i in range(9)]
c = [f"c{i}" for i in range(3)]
early = set(z + c)
for i in range(9):
    packets[z[i]] = (("R", i), ("S", (i-1) % 9), ("E", i))
    packets[f"b{i}"] = (("R", i), ("S", i), ("T", i))
for i in range(3):
    packets[c[i]] = tuple(("T", 3*i+j) for j in range(3))
register = {(k, i): (i+offset) % 3 for k, offset in zip("RSET", (1, 0, 0, 2)) for i in range(9)}
assert Counter(register.values()) == {0: 12, 1: 12, 2: 12}
assert all({register[hit] for hit in row} == {0, 1, 2} for row in packets.values())
assert all(len(row) == len(set(row)) == 3 for row in packets.values())
print("Indexed candidates", len(triples), "packets", len(packets),
      "counters", len(register), "register sizes", list(Counter(register.values()).values()))

# Pick one uncovered counter. Every completion contains exactly one packet hitting
# it. Branch over all such packets with no already covered hit. No use of the
# z/b propagation theorem, expected number of covers, or assumed number of hits.
incident = {hit: [p for p, row in packets.items() if hit in row] for hit in register}
def enumerate_histories(remaining, fired):
    if not remaining:
        yield fired
        return
    hit = min(remaining, key=lambda h: (len(incident[h]), h))
    for p in incident[hit]:
        covered = set(packets[p])
        if covered <= remaining:
            yield from enumerate_histories(remaining-covered, fired | {p})

histories = list(enumerate_histories(set(register), frozenset()))
assert len(histories) == len(set(histories)) == 287
classification = {}
for fired in histories:
    assert len(fired) == 12
    assert Counter(hit for p in fired for hit in packets[p]) == Counter(register.keys())
    count = len(fired & early)
    assert all(12*int(p in fired) == count for p in c)
    bit = int(c[0] in fired)
    assert 12*Q(count, 18)**2 == Q(16, 3)*bit
    selected = [triples[x] for x in fired if x in triples]
    if bit:
        assert fired == early
    else:
        assert Counter(i for t in selected for i in t) == Counter(range(9))
        assert len(selected) == 3
    mixed = int(any(len({i//3 for i in t}) > 1 for t in selected))
    classification[fired] = (bit, mixed)
assert Counter(classification.values()) == {(1, 0): 1, (0, 0): 269, (0, 1): 17}
print("Exact histories", len(histories), "early", 1, "aligned", 269, "mixed", 17,
      "all 36 hits equal one and all three c bits agree in each history")

# Bit 1 is a negative internal glide. This is independent of any packet label.
names = z + c
words = range(1 << len(names))
def mask(group):
    return sum(1 << names.index(x) for x in group)
def parity(word, selector):
    return (word & selector).bit_count() % 2
visible = [mask(z[j::3]) for j in range(3)]
hidden = mask(c)
assert sum(visible) + hidden == 4095
def view(w, selectors=visible):
    return tuple(parity(w, s) for s in selectors)
groups = defaultdict(Counter)
by_command = defaultdict(set)
for w in words:
    h = parity(w, hidden)
    v = view(w)
    answer = w.bit_count() % 2
    endpoint = 12-2*w.bit_count()
    assert answer == (endpoint//2) % 2
    assert answer == (sum(v)+h) % 2
    groups[v][h] += 1
    by_command[v, h].add(answer)
    # Any single c flip exchanges the two command fibres bijectively.
    for slot in c:
        other = w ^ mask([slot])
        assert view(other) == v and parity(other, hidden) != h
        assert other.bit_count() % 2 != answer
assert len(groups) == 8 and all(g == {0:256, 1:256} for g in groups.values())
assert all(len(ys)==1 for ys in by_command.values())
print("4096 sign words, 8 visible triples, 512 words per triple, 256 per command")
print("Any of 3 c sign flips pairs commands at fixed visible triple and reverses the answer")

# Exact integer Walsh sums by the fast transform of each fibre indicator.
def sums(selectors):
    fibres = defaultdict(lambda: [0] * len(words))
    for w in words:
        fibres[view(w, selectors)][w] = 1
    for v, vec in sorted(fibres.items()):
        for k in range(len(names)):
            step = 1 << k
            for i in range(0, len(words), 2*step):
                for a in range(i, i+step):
                    b = a+step
                    vec[a], vec[b] = vec[a]+vec[b], vec[a]-vec[b]
        yield v, vec

degrees = (1, 2, 4)
tests = [i for i in words if i.bit_count() in degrees]
assert len(tests) == 573
for selectors in (visible, visible+[hidden]):
    n = 0
    for v, vec in sums(selectors):
        n += 1
        # Independent spectrum check, including higher nonzero moments.
        support = {sum(s for s, bit in zip(selectors, use) if bit):
                   (-1)**sum(x*y for x,y in zip(use, v))*vec[0]
                   for use in product(range(2), repeat=len(selectors))}
        assert {i:x for i,x in enumerate(vec) if x} == support
        assert all(vec[i] == 0 for i in tests)
    assert n == 2**len(selectors)
    print("Zero moments of orders 1,2,4 in", n, "fibres:", n*len(tests), "checks")
for group in ([z[0]], [z[0],z[3]], [z[0],z[3],z[6],c[0]]):
    s = mask(group)
    failures = 0
    for v, vec in sums([s]+visible[1:]):
        assert vec[s] == (-1)**v[0]*vec[0] and s in tests
        failures += 1
    assert failures == 8
    print("Control", group, "exposes order", len(group), "moment of magnitude one in all 8 fibres")

# Context keeps the history. No early sign is present on a flat history.
# Commands there are both admitted, inert settings, not early packets.
table = {}
for f, (bit, mixed) in classification.items():
    for v in groups if bit else [()]:
        table[f, v] = tuple(mixed ^ (next(iter(by_command[v,h])) if bit else 0)
                            for h in range(2))
assert len(table) == 294
assert Counter(table.values()) == {(0,0):269, (1,1):17, (0,1):4, (1,0):4}
def diagnostics(rows, weights):
    assert sum(weights.values()) == 1
    bias = {k:1-a-b for k,(a,b) in rows.items()}
    mu = sum(weights[k]*m for k,m in bias.items())
    u = sum(weights[k]*(1-m*m) for k,m in bias.items())
    v = sum(weights[k]*(m-mu)**2 for k,m in bias.items())
    assert mu*mu+u+v == 1
    return abs(mu), u, v, mu*mu+u
def mismatches(rows):
    return sum((a^b) != classification[f][0] for (f,_),(a,b) in rows.items())
uniform = dict.fromkeys(table, Q(1,len(table)))
d,u,v,t = diagnostics(table, uniform)
assert (d,u,v,t) == (Q(6,7), Q(4,147), Q(5,21), Q(16,21))
assert mismatches(table) == 0 and Q(16,3)*u == (t/2)**2 == Q(64,441)
print("Equal contexts", sorted(Counter(table.values()).items()), "local mismatches", mismatches(table))
print("d, U, V, r^2, E[curvature]", d,u,v,t,Q(16,3)*u)
# Independent signed input product. In signed coordinates M has zero
# diagonal and ones off the diagonal. There is no renormalization.
p = (Q(1), Q(0), Q(0))
q = (Q(20,21), Q(5,21), Q(-4,21))
assert all(sum(x) == sum(a*a for a in x) == 1 for x in (p,q))
a, b = [[sum(x)-y for y in x] for x in (p,q)]
out = tuple(2*(a[i]*b[j]-a[j]*b[i]) for i,j in ((1,2),(2,0),(0,1)))
assert out == (Q(6,7),Q(2,21),Q(-2,21)) and sum(out) == d
x, z = (2*out[0]-out[1]-out[2])/2, (out[2]-out[1])/2
assert x*x+3*z*z == t and t-d*d == u
print("Signed product", *out, "matches depth and squared radius")
# Each context is either fair or deterministic, so H(X|context) = U bits.
for label, weights in (
    ("equal histories", {k:Q(1,287*(8 if k[1] else 1)) for k in table}),
    ("equal early sign paths", {k:Q(512 if k[1] else 1,4096+286) for k in table})):
    D,U,_,T = diagnostics(table, weights)
    assert 64*U != 3*T*T
    print("Control", label, "d, U, r^2", D,U,T, "off shell")

# A current answer ignoring the c signs is not pivotal, with identical inputs.
changed = {k: (ys[0],ys[0]) for k,ys in table.items()}
assert mismatches(changed) == 8 and diagnostics(changed,uniform)[1] == 0
print("Ignoring c signs loses all 8 pivots")
# Reassign the pivots from the early history to eight designated flat cases.
# This requires reading the external command on flats. It tests identifiability
# from scalar summaries when arbitrary responses to that command are allowed.
for bit in (0,1):
    keys = [k for k,ys in table.items() if ys==(bit,bit)]
    for k in keys[:4]:
        changed[k] = (bit,1-bit)
assert Counter(changed.values()) == Counter(table.values())
assert diagnostics(changed, uniform) == (d,u,v,t) and mismatches(changed) == 16
print("Swapped pivots preserve all answer-pair counts, d,U,V,r^2, but fail at 16 contexts")
print("PASS")
