"""The critical binary exponential in B16 (section 17).  For symmetric pairs, k equations in w = x^2
mean that the power means 1..2k agree (so 1..2k+1, section 16c), and the parity law holds modulo
2^(2k+2): no collision while n*m < 2^(2k+1).  Each further equation multiplies the barrier by 4.
Test: p = 7 with k = 3 (six means; first collision 39) and k = 4 (eight means).  The search is
exhaustive per short list (b16_lattice.py).  Usage: b16_exponential.py k UMAX MMIN MMAX secs"""
import sys, itertools, math, json
from fractions import Fraction as Fr
from b16_lattice import solve
from b16_general_sym import parity_open
k, UMAX, MMIN, MMAX, secs = map(int, sys.argv[1:6]); p = 7
shapes = []
for a0 in (1, 3, 5):
    kk = (p - a0) // 2
    for half in itertools.combinations_with_replacement(range(1, UMAX + 1), kk):
        if 1 + 2 * len(set(half)) >= k + 1 and math.gcd(*half) == 1:     # Gauss: need > k distinct w-atoms
            shapes.append((a0, list(half)))
print(f"k={k}: means 1..{2*k} (hence {2*k+1}) must agree; barrier n*m < 2^{2*k+1}: m <= {(2**(2*k+1)-1)//7}; "
      f"{len(shapes)} short lists", flush=True)
found = []
for m in range(MMIN, MMAX + 1):
    if m % 7 == 0 or not parity_open(7, m, 2 * k + 2): continue
    und = 0
    for a0, half in shapes:
        A = sorted([0] * a0 + [s * 7 * u for u in half for s in (1, -1)])
        V = int((m / 7 * sum(x ** (2 * k) for x in A)) ** (1 / (2 * k))) + 1
        st, B = solve(p, m, V, a0, half, secs, keq=k)
        if B:
            eq = [Fr(sum(x ** j for x in A), 7) == Fr(sum(y ** j for y in B), m) for j in range(1, 2 * k + 4)]
            first = eq.index(False) + 1
            print(f"m={m} ({m % 7} mod 7) A={A}: collision, means 1..{first-1} equal, first differing: {first}", flush=True)
            found.append({"m": m, "A": A, "B": B, "first_differing_mean": first}); break
        if st != "INFEASIBLE": und += 1
    else:
        print(f"m={m}: none ({und} short lists undecided)", flush=True)
    if found: break
json.dump(found, open(f"b16_exponential_k{k}.json", "w"))
