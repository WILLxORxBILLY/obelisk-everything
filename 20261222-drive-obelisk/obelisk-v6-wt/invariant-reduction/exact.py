"""Exact checks for one new block with M = [2, 1] and old sizes d = [1, 2].

Run in this directory with the Python standard library:
    python3 -B exact.py > exact.log

All amplitudes are powers of z = exp(2 pi i / (4 K)) divided by sqrt(K).
Store only exponents. Every quadratic expression is therefore an integer
polynomial in z divided by K. For odd prime K the cyclotomic polynomial
Phi_(4K)(x) is 1 - x^2 + x^4 - ... + x^(2K-2). Reduce by this monic
polynomial using integers only. No floating-point values enter these tests.
"""

from itertools import combinations, product
from math import isqrt, prod


def verify(copies, ref, expected):
    """Build the states, then evaluate their Gram and reduced density matrices."""
    labels = list(product((0, 1), repeat=copies))
    blocks = [(prod((2, 1)[a] for a in word),
               ref * prod((1, 2)[a] for a in word)) for word in labels]
    count = sum(L * min(L, D) for L, D in blocks)
    if count != expected or count % 2 == 0 or count < 3 or any(
            count % p == 0 for p in range(2, isqrt(count) + 1)):
        raise ValueError("Expected the specified odd prime number of messages")
    order = 4 * count
    degree = 2 * (count - 1)

    def check_sum(exponents, numerator, where):
        # Evaluate sum(z**e) == numerator in Z[z] before division by K.
        coeff = [0] * order
        for e in exponents:
            coeff[e % order] += 1
        coeff[0] -= numerator
        for high in range(order - 1, degree - 1, -1):
            lead = coeff[high]
            if lead:
                for i in range(count):
                    coeff[high - degree + 2 * i] -= lead * (-1) ** i
        if any(coeff):
            raise AssertionError((where, coeff))

    states = []
    for j in range(count):
        amplitudes = {}
        offset = 0
        for a, (L, D) in enumerate(blocks):
            if order % L:
                raise ValueError("Fourier phase outside the chosen root group")
            s = min(L, D)
            for q, p in product(range(s), range(L)):
                # q labels the old system and reference, p the multiplicity.
                tone = offset + p * s + q
                amplitudes[a, q, p] = ((order // L) * p * q + 4 * j * tone) % order
            offset += L * s
        states.append(amplitudes)

    pairs = 0
    for j, k in combinations(range(count), 2):
        check_sum((states[k][x] - v for x, v in states[j].items() if x in states[k]),
                  0, ("Gram", j, k))
        pairs += 1

    entries = 0
    for j, state in enumerate(states):
        check_sum((v - v for v in state.values()), count, ("state trace", j))
        diagonal = []
        for a, (L, D) in enumerate(blocks):
            for q, t in product(range(D), repeat=2):
                # Restriction removes cross-block entries and traces out p.
                terms = [state[a, q, p] - state[a, t, p] for p in range(L)
                         if (a, q, p) in state and (a, t, p) in state]
                target = L if q == t and q < min(L, D) else 0
                check_sum(terms, target, ("restricted entry", j, a, q, t))
                entries += 1
                if q == t:
                    diagonal.extend(terms)
        check_sum(diagonal, count, ("restricted trace", j))
    print(f"copies={copies}  ref={ref}  K={count}  cyclotomic order={order}")
    print(f"  (multiplicity, old dimension including reference) = {blocks}")
    print(f"  {pairs} orthogonal pairs, {entries} restricted entries,"
          f" {count} state traces and {count} restricted traces equal to 1")


if __name__ == "__main__":
    verify(copies=1, ref=1, expected=3)
    verify(copies=2, ref=1, expected=13)
    verify(copies=1, ref=2, expected=5)
    print("All exact checks passed.")
