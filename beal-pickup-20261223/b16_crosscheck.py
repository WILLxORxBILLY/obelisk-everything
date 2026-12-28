"""Rigor check of the lattice method (b16_lattice.py): for symmetric short lists at p = 7, compare its
answers with the direct exact model on the counts (b16_p7_fixedA.partners), an independent formulation.
Same box (|b| <= V from the sixth moment).  A disagreement on a decided case would be a bug."""
import itertools, math, random
from b16_lattice import solve
from b16_p7_fixedA import partners
random.seed(1)
shapes = []
for a0 in (1, 3, 5):
    kk = (7 - a0) // 2
    for half in itertools.combinations_with_replacement(range(1, 6), kk):
        if kk and 1 + 2 * len(set(half)) >= 4 and math.gcd(*half) == 1:
            shapes.append((a0, list(half)))
cases = [(m, s) for m in (26, 32, 33, 39, 40, 45, 48, 55, 59, 61) for s in shapes]
random.shuffle(cases)
agree = dis = undec = 0
for m, (a0, half) in cases[:120]:
    A = sorted([0] * a0 + [s * 7 * u for u in half for s in (1, -1)])
    V = int((m / 7 * sum(x ** 6 for x in A)) ** (1 / 6)) + 1
    s1, B1 = solve(7, m, V, a0, half, 20)
    s2, B2 = partners(half, a0, m, V, 20)
    r1 = "found" if B1 else s1; r2 = "found" if B2 else s2
    if "UNKNOWN" in (r1, r2): undec += 1
    elif r1 == r2: agree += 1
    else:
        dis += 1; print("DISAGREE", m, A, r1, r2, flush=True)
print(f"120 random (short list, length) cases: {agree} agree, {dis} disagree, {undec} undecided by one method")
