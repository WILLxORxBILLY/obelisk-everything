"""B16 at p = 11: symmetric collisions by the lattice method, every small short list against every
length the parity test leaves open.  V is the exact bound on |b| from the tenth moment, so INFEASIBLE
means no integer symmetric partner (with lambda within the bound used)."""
import sys, itertools
from b16_lattice import solve, check
from b16_general_sym import parity_open
p = 11; secs = int(sys.argv[1]); MMAX = int(sys.argv[2]); UMAX = int(sys.argv[3])
shapes = []
for a0 in (1, 3):
    kk = (p - a0) // 2
    for half in itertools.combinations_with_replacement(range(1, UMAX + 1), kk):
        if 1 + 2 * len(set(half)) >= (p + 1) // 2 and __import__("math").gcd(*half) == 1:
            shapes.append((a0, list(half)))
for m in [m for m in range(94, MMAX + 1) if m % p and parity_open(p, m, p)]:
    for a0, half in shapes:
        A = sorted([0] * a0 + [s * p * u for u in half for s in (1, -1)])
        V = int((m / p * sum(x ** 10 for x in A)) ** 0.1) + 1
        st, B = solve(p, m, V, a0, half, secs)
        print(f"m={m} A={A} V={V}: {st}", flush=True)
        if B:
            print("B =", B); print("check means 1..10:", check(A, B, 10), "len", len(B), flush=True)
            sys.exit()
