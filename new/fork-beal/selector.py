"""Independent checks of the G00550/G00549 selector counts."""
from itertools import product, permutations, combinations
from collections import Counter

full = (1 << 64) - 1
x = [sum(1 << a for a in range(64) if a >> j & 1) for j in range(6)]
y = [x[2*i] & x[2*i+1] for i in range(3)]
fibres = [sum(1 << a for a in range(64)
              if all((y[i] >> a & 1) == (w >> i & 1) for i in range(3)))
          for w in range(8)]
linear = {0}
for a in x:
    linear |= {v ^ a for v in linear}
# All representatives vanish at zero. Operand offsets add only affine terms.
panels = {a ^ (u & v) for a in linear for u,v in combinations(linear,2)}
sizes = Counter(max(sum(bool(f & r) for f in fibres) for r in [p, full ^ p]) for p in panels)
assert sizes == {8:30556,7:10647,6:522,4:3}
assert all(max(sum(bool(f & r) for f in fibres) for r in [p, full ^ p]) == 4 for p in y)
print("one gate up to complement",len(panels),"maximum support",sorted(sizes.items()))


def highest(pair):
    return [a for a in (3, 5, 6) if sum((i & a) == i for i in pair) % 2]


# All balanced, labelled maps of eight words onto four records.
counts = Counter()
for a in permutations(range(8)):
    if not all(a[i] < a[i+1] for i in range(0,8,2)):
        continue
    pairs = [a[i:i+2] for i in range(0,8,2)]
    heads = [highest(p) for p in pairs]
    single = all(len(h)==1 for h in heads)
    common = single and all(h == heads[0] for h in heads)
    counts['balanced'] += 1
    counts['single'] += single
    counts['common'] += common
    fixed = any(all((u & i) == (v & i) for u,v in pairs) for i in (3,5,6))
    assert common == fixed
assert counts == {'balanced':2520,'single':216,'common':72}
print("two-bit optimality filters",dict(counts))
print("PASS")
