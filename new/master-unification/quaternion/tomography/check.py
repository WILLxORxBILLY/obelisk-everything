"""Exact tomography on the Master III comparison bank. Run here with Python 3.12 and g++."""
import itertools as it
import json
from collections import Counter
from pathlib import Path
import subprocess
import tempfile
import sys

assert __debug__
M = json.loads(Path('../../recorder/data/machine.json').read_text())
actors = tuple(M['grades'])
basis = tuple(1 << i for i in range(8))

def B(a, b):
    return sum((r & b).bit_count() for j, r in enumerate(M['B']) if a >> j & 1) % 2

def eta(a, b):
    return sum((b & ((1 << j) | (r & ((1 << j)-1)))).bit_count()
               for j, r in enumerate(M['B']) if a >> j & 1) % 2

def T(a, x):
    return x ^ (a * B(a, x))

def span(L):
    v = [0]
    for i in L:
        v.extend([i ^ x for x in v])
    return sorted(v)

assert [x for x in range(256) if eta(x, x)] == list(actors)
A, C = span((1, 2, 6, 33)), span((9, 18, 97, 134))
assert all(B(a, c) == 0 for a in A for c in C)
U, V = [sorted(x for x in L if x in actors) for L in [A, C]]
hidden = [a ^ c for a in U for c in V]
base = bytes(sorted(a ^ c for a in A if a not in U for c in C if c not in V and a ^ c))
assert len(U) == len(V) == 10 and len(base) == 35
assert len(set(tuple(base) + tuple(hidden) + actors)) == 255
bits = {x: 1 << i for i, x in enumerate(hidden)}
full = (1 << 100) - 1

def mask(p):
    return sum(bits.get(x, 0) for x in p)

# Chronological order of conjugations on the test. Reverse it on input states
# with R^-1 instead of R. Hermitian grades are transported as signed labels.
def flow(start, word, inverse=False):
    s = 1
    for a in word:
        if B(a, start):
            if eta(a, start) ^ inverse:
                s = -s
            start ^= a
    return start, s

def signed_panel(w):
    out = []
    for x in base:
        y, s = flow(x, w)
        z, t = flow(y, reversed(w), True)
        assert (z, s*t) == (x, 1)
        if y in bits:
            out.append((y, x, s))
    out.sort()
    return dict(word=w, visible=[y for y,x,s in out], local=[x for y,x,s in out],
                signs=[s for y,x,s in out])

witness = {
    'five': [(8,64,128),(10,49,178),(13,21,207),(63,84),(91,172)],
    'six': [(8,128),(53,141),(13,48),(11,188),(50,),(140,)],
    'ten': [(a,) for a in (167,136,13,184,53,138,128,42,113,229)],
}
schemes = {}
for name, words in witness.items():
    assert all(a in actors for w in words for a in w)
    panels = schemes[name] = [signed_panel(w) for w in words]
    counts = Counter(y for p in panels for y in p['visible'])
    assert set(counts) == set(hidden)
    # Adversary for omission of *any* single panel. Positive pair I ± J_g/2.
    unique = [min(y for y in p['visible'] if counts[y] == 1) for p in panels]
    assert any(-1 in p['signs'] for p in panels)
    print(name, 'panel sizes', [len(p['visible']) for p in panels],
          'cost', sum(map(len, words)), 'omission witnesses', unique)

payload = dict(hidden=hidden, rows=U, columns=V, base=list(base), schemes=schemes)
dump = json.dumps(payload, indent=1) + '\n'
if '--write' in sys.argv:
    Path('panels.json').write_text(dump)
else:
    assert Path('panels.json').read_text() == dump

# For any charged a and singular x, T_a is a signed permutation.
# The forward-forward path disagrees with forward-inverse on every hit.
turns = {a: bytes(T(a, x) for x in range(256)) for a in actors}
assert all(flow(x, [a,a]) == (x, (-1)**B(a,x)) for a in actors for x in range(256))
elementary = [signed_panel([a]) for a in actors]
assert Counter(len(p['visible']) for p in elementary) == {0:20,16:100}
for p in elementary:
    if not p['visible']:
        continue
    coords = {divmod(hidden.index(g), 10) for g in p['visible']}
    assert len({i for i,j in coords}) == len({j for i,j in coords}) == 4
assert set(Counter(y for p in elementary for y in p['visible']).values()) == {16}
print('120 actors, 100 elementary rectangles, 20 local panels, signed inverse checks PASS')

def orbit(gens):
    words = {base: ()}
    queue = [base]
    for p in queue:
        for a in gens:
            q = bytes(sorted(p.translate(turns[a])))
            if q not in words:
                words[q] = words[p] + (a,)
                queue.append(q)
    return words

W8 = orbit(basis)
W = orbit(actors)
assert W.keys() == W8.keys() and len(W) == 12096
cl = {mask(p): w for p, w in W.items()}
assert len(cl) == len(W)
print('all panels', len(W), 'using only eight, maximum depth', max(map(len,W8.values())))
print('all 120 actors, (minimum depth,hidden gains,count)',
      sorted((*pair,v) for pair,v in Counter((len(w),p.bit_count()) for p,w in cl.items()).items()))

# Symmetry reduction of the first selected panel by local transvections
# and a factor swap. Verify that every action preserves minimal length.
P = {i ^ j: i for i in A for j in C}
s = [x for x in A if x and x not in U]
t = [x for x in C if x and x not in V]
pair = {x ^ y: t[i] ^ t[j] for i,x in enumerate(s) for j,y in enumerate(s)}
pair.update({x ^ y: s[i] ^ s[j] for i,x in enumerate(t) for j,y in enumerate(t)})
pair.update(dict(zip(s,t)))
pair.update(dict(zip(t,s)))
swap = [pair[P[g]] ^ pair[g ^ P[g]] for g in range(256)]
assert all(swap[x^y] == swap[x]^swap[y] for x in range(256) for y in range(256))
assert {swap[x] for x in base} == set(base) and {swap[x] for x in actors} == set(actors)
perms = [[hidden.index(g[x]) for x in hidden] for g in [turns[a] for a in U+V]+[swap]]

def positions(m):
    while m:
        lo = m & -m
        yield lo.bit_length()-1
        m ^= lo

reps = {}
remaining = set(cl)
for x in cl:
    if x not in remaining:
        continue
    remaining.remove(x)
    queue = [x]
    for p in queue:
        for g in perms:
            y = sum(1 << g[i] for i in positions(p))
            assert len(cl[y]) == len(cl[x])
            if y in remaining:
                remaining.remove(y)
                queue.append(y)
    reps[x] = len(queue)
assert len(reps) == 13 and not remaining
print('orbit triples (depth,gain,size)', sorted((len(cl[x]), x.bit_count(), n) for x,n in reps.items()))

# No four words, even without any bound on lengths.
M4 = list(cl)
I4 = [sum(1 << i for i,p in enumerate(M4) if p >> h & 1) for h in range(100)]
n2 = n3 = 0
for x in reps:
    if x.bit_count() < 25:
        continue
    Y = [p & ~x for p in M4 if p.bit_count() <= x.bit_count()]
    for y in Y:
        if y.bit_count()*3 + x.bit_count() < 100:
            continue
        n2 += 1
        for z in Y:
            if z.bit_count() > y.bit_count():
                continue
            if (z & ~y).bit_count()*2 + (x | y).bit_count() < 100:
                continue
            n3 += 1
            holes = full ^ (x | y | z)
            I = -1
            for h in positions(holes):
                I &= I4[h]
                if not I:
                    break
            assert not I
print('no four panels, retained ordered pairs and triples', n2, n3)
assert (n2,n3) == (394,70)

# Exhaust only undominated weighted profiles. Removing repeated/base panels
# strictly improves any solution, so use shortest words for each panel.
cap = {k:max(m.bit_count() for m,w in cl.items() if len(w)==k) for k in range(1,5)}
assert list(cap.values()) == [16,24,28,30]
profiles = []
for n in range(5,10):
    for cs in it.combinations_with_replacement(range(1,5), n):
        if sum(cs) > (12 if n == 5 else 9):
            continue
        if sum(cap[c] for c in cs) >= 100:
            profiles.append(''.join(map(str,reversed(cs))))

panels = [p for p in cl if p]
lines = [f'{p & ((1<<64)-1)} {p>>64} {len(cl[p])} {int(p in reps)}' for p in panels]
# Optional fresh search with output witnesses. Normal replay checks stored
# positive words above, with every negative profile exhaustively searched.
requests = profiles + (['33322','222211','1111111111'] if '--search' in sys.argv else [])
with tempfile.TemporaryDirectory() as d:
    exe = d + '/profiles'
    subprocess.run(['g++','-std=c++17','-O3','-march=native','profiles.cpp','-o',exe],check=True)
    output = subprocess.check_output([exe],input='\n'.join(lines+requests)+'\n',text=True)
assert len(output.splitlines()) == len(requests)
for cs,line in zip(requests,output.splitlines()):
    fields = line.split()
    assert fields[0] == cs
    if cs in profiles:
        assert fields[1] == 'NO'
        print(line)
    else:
        assert fields[1] == 'YES'
        m = 0
        answers = []
        for i in map(int,fields[2+len(cs):]):
            assert i >= 0
            m |= panels[i]
            answers.append(cl[panels[i]])
        assert m == full and sorted(map(len,answers)) == sorted(map(int,cs))
        print(cs, 'found', answers)
print(len(profiles), 'negative profiles exhausted, Pareto triples (10,10,1), (6,10,2), (5,13,3) PASS')
