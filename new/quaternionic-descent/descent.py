"""Exact finite parts of SIGNED-DESCENT.md. Run with assertions enabled."""
from collections import Counter
from itertools import combinations
import re

from bank import B, V, actors, axes, eta, here, planes, profile, q, rows, settings

assert __debug__, "Do not use python -O"
lean = (here / "SignedDescent.lean").read_text()
assert 'def rows : List V := [' + ','.join(map(str, rows)) + ']' in lean


def turn(a,x):
    return x ^ (a if B(a,x) else 0)


def closure(base):
    s = set(base)
    layers = [len(s)]
    while True:
        nxt = {turn(a,b) for a,b in combinations(s,2) if B(a,b)} - s
        if not nxt:
            return s, layers
        layers.append(len(nxt))
        s |= nxt


for name, menu in [('original',axes), ('acquisition',settings)]:
    match = re.search(r'def ' + name + r' : Fork := ⟨([\d,]+)⟩',lean)
    a,b,c,d,x,r,s,t = map(int,match[1].split(','))
    assert {a,b,c,x} <= set(menu)
    assert d == turn(x,turn(c,turn(b,turn(a,x))))
    assert {a,b,c,d,x,r,s,t} <= set(actors)
    generated, layers = closure(menu)
    assert generated == set(actors)
    print(name,"closure by fresh generations",layers)


def rank(words):
    basis = {}
    for w in words:
        while w:
            i = w.bit_length()
            if i not in basis:
                basis[i] = w
                break
            w ^= basis[i]
    return len(basis)


def term(a,b):
    """Coefficient row for B(t_a,b) with consecutive 8-bit blocks."""
    return profile(b) << (8*actors.index(a))


def quadratic(x):
    return sum(int(bool((x&a) and (x&b))) << i for i,(a,b) in
               enumerate((a,b) for a in axes for b in axes if a<=b))


silent = [(a,b) for a,b in combinations(actors,2) if not B(a,b)]
positive = [(a,b) for a,b in combinations(actors,2) if B(a,b)]
rows_lift = [term(a,a) for a in actors] + [term(a,b)^term(b,a) for a,b in silent]
assert len(silent) == 3780 and len(positive) == 3360
assert rank(rows_lift) == 813 and rank(map(quadratic,actors)) == 36
print("GF(2) ranks: square + reciprocity 813/960, quadratic evaluation 36/36")

# Check local directed count and probe weights for every assignment to one actor.
counts = Counter()
for a in actors:
    others = [b for b in actors if a != b and not B(a,b)]
    for t in V:
        if B(a,t):
            n = sum(B(t,b) for b in others)
            counts[q(t),n] += 1
assert counts == {(0,35):8640, (1,27):6720}
for t in V:
    if t:
        assert sum(B(t,x) for x in actors) == (56 if q(t) else 64)
print("Directed defects by (charge, count):",sorted(counts.items()))


# Find four orthogonal anisotropic planes by direct search.
def decomposition(remaining):
    if not remaining:
        return []
    for a,b in combinations(remaining,2):
        if B(a,b):
            sub = [x for x in remaining if not (B(a,x) or B(b,x))]
            rest = decomposition(sub)
            if rest is not None:
                return [(a,b)] + rest
    return None


pairs = decomposition(actors)
P = {0:0}
admissible = actors
for i,(u,v) in enumerate(pairs):
    assert len(admissible) == [120,36,6,3][i]
    assert {sum(B(a,b) for b in admissible) for a in admissible} == [{56},{20},{2},{2}][i]
    admissible = [a for a in admissible if not (B(a,u) or B(a,v))]
    for a,b in list(P.items()):
        P[a^u],P[a^v],P[a^u^v] = b^v,b^u^v,b^u
assert len(P)==256
assert all(q(P[a])==q(a)==B(a,P[a]) and P[P[a]]==P[a]^a for a in V)
assert all(P[a^b]==P[a]^P[b] for a in V for b in V)
print("Orthogonal anisotropic pairs",pairs)

# Apply the attaining signed lifts to every charged input and compare words.
def sign(a,x):
    return (B(a,x) & eta(a,x)) ^ B(P[a],x)


L = {a:{x:(turn(a,x),sign(a,x)) for x in actors} for a in actors}
for a in actors:
    for x,(y,z) in L[a].items():
        assert L[a][y] == (x,z)
    for b,x in positive:
        lb,sb = L[a][b]
        lx,sx = L[a][x]
        assert L[a][b^x] == (lb^lx,sb^sx^eta(b,x)^eta(lb,lx))


def failures(left,right):
    def run(word,x):
        z = 0
        for a in word:
            x,s = L[a][x]
            z ^= s
        return x,z
    n = 0
    for x in actors:
        y,s = run(left,x)
        u,t = run(right,x)
        assert y == u
        n += s^t
    return n


on_silent = Counter(failures((a,b),(b,a)) for a,b in silent)
assert on_silent == {0:2160,64:1620}
passed = Counter()
for plane in planes:
    n = sum(not failures((a,b,a),(b,a,b)) for a,b in combinations(plane,2))
    assert n == (3 if P[plane[0]] in plane else 0)
    passed[n] += 1
assert passed == {0:1080,3:40}
print("Silent failure histogram (probes per pair)",sorted(on_silent.items()))
print("Braid success histogram (pairs per plane)",sorted(passed.items()))
