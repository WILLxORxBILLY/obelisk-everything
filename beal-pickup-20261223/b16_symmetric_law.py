"""The symmetric law (section 16c).  If A (length n) and B (length m) are symmetric about one centre c,
then D(e^t) = e^(ct) * (n * sum e^((b-c)t) - m * sum e^((a-c)t)) and the bracket is an even function of t.
Its Taylor coefficients are n*m*(M_j(B) - M_j(A))/j! about c.  An even function vanishes at t = 0 to an
even order.  So: equal means 1..J with J even forces equal means 1..J+1, and (X-1)^(J+2) divides D.
At X = -1 this gives  n*E_b = m*E_a (mod 2^(J+2)),  one power of 2 more than section 2a.
Checks: (1) the order of D at X = 1 for every collision found; (2) the stronger parity exclusions;
(3) exhaustive small boxes of symmetric lists: the stronger law is never violated."""
import json, itertools
from fractions import Fraction as Fr
from b16_general_sym import parity_open

def order_at_one(A, B):
    n, m = len(A), len(B); lo = min(A + B)
    coeff = {}
    for b in B: coeff[b - lo] = coeff.get(b - lo, 0) + n
    for a in A: coeff[a - lo] = coeff.get(a - lo, 0) - m
    poly = [coeff.get(i, 0) for i in range(max(coeff) + 1)]
    k = 0
    while all(c == 0 for c in poly) is False:
        if sum(poly) != 0: return k
        # divide by (X - 1): synthetic division
        q, acc = [], 0
        for c in reversed(poly):
            acc = acc + c; q.append(acc)
        poly = list(reversed(q[:-1])); k += 1
    return k

cols = []
for f in ("b16_p7_collisions.json",):
    cols += [(c["A"], c["B"]) for c in json.load(open(f))]
for f in ("b16_p7_lattice_part1.json", "b16_p7_lattice_part2.json"):
    cols += [(c["A"], c["B"]) for c in json.load(open(f))["found"]]
orders = [order_at_one(A, B) for A, B in cols]
print(f"(1) {len(cols)} symmetric collisions at p = 7: order of D at X = 1:", sorted(set(orders)),
      "(8 = means 1..7 equal, the 8th differs)")

print("(2) symmetric pairs: no collision when n*m < 2^p (lengths coprime); finer congruence mod 2^(p+1):")
for p, top in ((7, 160), (11, 1000), (13, 2000)):
    weak = [m for m in range(p + 1, top) if m % p and parity_open(p, m, p)]
    strong = [m for m in range(p + 1, top) if m % p and parity_open(p, m, p + 1)]
    print(f"  p={p}: bound n*m < 2^{p} gives m <= {(2 ** p - 1) // p}; first lengths left open for "
          f"symmetric pairs: {strong[:12]}; open below {top}: {len(strong)} (general pairs: {len(weak)})")

# (3) exhaustive check of the stronger law in small boxes of symmetric integer lists
def sym_lists(n, R):
    k = n // 2
    for c0 in range(n % 2, n + 1, 2):
        kk = (n - c0) // 2
        for half in itertools.combinations_with_replacement(range(1, R + 1), kk):
            yield tuple(sorted([0] * c0 + [s * h for h in half for s in (1, -1)]))
viol = checked = 0
for n, m, J, R in ((3, 4, 2, 6), (3, 5, 2, 6), (5, 2, 2, 8), (5, 3, 2, 7), (3, 8, 2, 5), (5, 4, 4, 5)):
    rec = {}
    for B in sym_lists(m, R):
        rec.setdefault(tuple(Fr(sum(x ** j for x in B), m) for j in range(1, J + 1)), []).append(B)
    for A in sym_lists(n, R):
        key = tuple(Fr(sum(x ** j for x in A), n) for j in range(1, J + 1))
        for B in rec.get(key, []):
            checked += 1
            if len(set(A)) > 1 and n * m < 2 ** (J + 1): viol += 1
print(f"(3) symmetric pairs with equal means, small boxes: {checked} found; nonconstant ones with "
      f"n*m < 2^(J+1): {viol}")
