# My own check (framework session, Jan 2, 2027): E6 mod 2 has 36 charged meanings and none silent to all;
# keep one charged J: how many charged are silent to J, how many other, and is the place beside J the complete two-cell place?
import itertools
adj = {(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)}   # E6: a row of five with a branch at the middle
n = 6
def B(u, v):
    s = 0
    for i, j in adj:
        s ^= ((u >> i) & 1) & ((v >> j) & 1) ^ ((u >> j) & 1) & ((v >> i) & 1)
    return s
def q(u):
    bits = [i for i in range(n) if u >> i & 1]
    return (len(bits) + sum(1 for a, b in itertools.combinations(bits, 2) if (a, b) in adj or (b, a) in adj)) % 2
charged = [u for u in range(1, 64) if q(u) == 1]
rad = [u for u in range(1, 64) if all(B(u, v) == 0 for v in range(64))]
print("charged", len(charged), "silent to all", len(rad))
J = charged[0]
sil = [u for u in charged if u != J and B(u, J) == 0]
oth = [u for u in charged if B(u, J) == 1]
print("keep one:", len(sil), "charged silent to it,", len(oth), "other")
perp = [u for u in range(1, 64) if B(u, J) == 0 and u != J]
classes = {min(u, u ^ J) for u in perp}
print("classes beside it:", len(classes), "each with exactly one charged lift:", all((q(c) + q(c ^ J)) == 1 for c in classes))
print("five each two other among them:", any(all(B(a, b) == 1 for a, b in itertools.combinations(c, 2)) for c in itertools.combinations(sil, 5)))
