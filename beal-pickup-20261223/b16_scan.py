"""B16: symmetric collisions for prime p by the exhaustive lattice method (b16_lattice.py).
Every symmetric short list A = p*{0, +-u} with u <= UMAX (gcd 1, enough distinct values) against
every length m in [MMIN, MMAX] that 7-style tests leave open (p does not divide m, parity test).
V is the exact bound on |b| from the (p-1)-th moment, and lambda bounds are exact, so INFEASIBLE
means: no symmetric integer partner of A at length m.  Usage: b16_scan.py p UMAX MMIN MMAX secs out.json [m1,m2,..]"""
import sys, itertools, json, math
from b16_lattice import solve, check
from b16_general_sym import parity_open
p, UMAX, MMIN, MMAX, secs = map(int, sys.argv[1:6]); out = sys.argv[6]
shapes = []
for a0 in range(1, p + 1, 2):
    kk = (p - a0) // 2
    for half in itertools.combinations_with_replacement(range(1, UMAX + 1), kk):
        if kk and 1 + 2 * len(set(half)) >= (p + 1) // 2 and math.gcd(*half) == 1:
            shapes.append((a0, list(half)))
found, undecided, done = [], [], 0
MS = [int(t) for t in sys.argv[7].split(',')] if len(sys.argv) > 7 else range(MMIN, MMAX + 1)
SYM = True   # symmetric pairs obey the stronger congruence mod 2^(p+1) (section 16c)
for m in [m for m in MS if m % p and parity_open(p, m, p + 1 if SYM else p)]:
    for a0, half in shapes:
        A = sorted([0] * a0 + [s * p * u for u in half for s in (1, -1)])
        V = int((m / p * sum(x ** (p - 1) for x in A)) ** (1 / (p - 1))) + 1
        st, B = solve(p, m, V, a0, half, secs)
        done += 1
        if B:
            assert len(B) == m and check(A, B, p - 1)
            found.append({"m": m, "A": A, "B": B}); print(f"m={m} ({m % p} mod {p}) A={A}: found", flush=True)
        elif st != "INFEASIBLE":
            undecided.append((m, A, st)); print(f"m={m} A={A}: {st}", flush=True)
    json.dump({"p": p, "UMAX": UMAX, "range": [MMIN, MMAX], "shapes": len(shapes), "runs": done,
               "found": found, "undecided": undecided}, open(out, "w"))
print(f"done: {done} runs, {len(shapes)} short lists, {len(found)} found, {len(undecided)} undecided", flush=True)
