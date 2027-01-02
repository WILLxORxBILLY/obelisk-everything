# My own check of the Finster session's count after run 108: acts keep the charge, so made and not-made things never meet by acts;
# each made writer c is other to 12 things that are not made, in two sixes, each six each two other and adding up to c, the one
# six the other plus c; and each not-made thing is in the twelve of 16 writers.
import itertools
adj = {(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)}
n = 6
def B(u, v):
    s = 0
    for i, j in adj:
        s ^= ((u >> i) & 1) & ((v >> j) & 1) ^ ((u >> j) & 1) & ((v >> i) & 1)
    return s
def q(u):
    bits = [i for i in range(n) if u >> i & 1]
    return (len(bits) + sum(1 for a, b in itertools.combinations(bits, 2) if (a, b) in adj or (b, a) in adj)) % 2
made = [u for u in range(1, 64) if q(u) == 1]; unmade = [u for u in range(1, 64) if q(u) == 0]
print("made", len(made), "not made", len(unmade))
print("an act by a made thing keeps the charge of all it moves:", all(q(x ^ a) == q(x) for a in made for x in range(1, 64) if B(x, a)))
# orbit from a not-made thing under acts by made things
def orbit(x):
    seen = {x}; todo = [x]
    while todo:
        y = todo.pop()
        for a in made:
            if B(y, a) and (y ^ a) not in seen: seen.add(y ^ a); todo.append(y ^ a)
    return seen
print("reached from a not-made thing:", len(orbit(unmade[0])), "; from a made one:", len(orbit(made[0])))
ok = True; cover = {u: 0 for u in unmade}
for c in made:
    twelve = [u for u in unmade if B(u, c)]
    ok &= len(twelve) == 12
    sixes = [s for s in itertools.combinations(twelve, 6) if all(B(a, b) for a, b in itertools.combinations(s, 2))]
    ok &= len(sixes) == 2
    for s in sixes:
        t = 0
        for a in s: t ^= a
        ok &= (t == c)
    ok &= set(sixes[1]) == {a ^ c for a in sixes[0]}
    for u in twelve: cover[u] += 1
print("for every writer: 12 not made other to it, two sixes each two other, each adding up to the writer, one the other plus the writer:", ok)
print("each not-made thing is among the twelve of", sorted(set(cover.values())), "writers")
