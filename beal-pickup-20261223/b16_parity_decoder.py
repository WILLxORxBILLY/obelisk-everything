"""B16, parity range: a partial decoder that reads the moment record only.

Assumption that is NOT read from the record here: the list is an integer list in lowest
form for the prime 2 (its entries are not all of one parity).  Both candidate lengths odd,
no common factor, 2*n*m <= 2^J.
From the means M_1..M_J compute the moments of the difference d of two independent draws,
then  g = sum_{j<=J} (-2)^j E[C(d,j)].  For an integer list this is (E/L)^2 modulo 2^(J+1),
E = (#even) - (#odd).  The true length L is the only candidate for which g*L^2 is the
square of an odd integer smaller than L in size.
"""
from fractions import Fraction as Fr
from math import comb, factorial
import random

def diff_moments(M, J):
    Mx = [Fr(1)] + list(M)
    return [sum(comb(j, i) * (-1) ** (j - i) * Mx[i] * Mx[j - i] for i in range(j + 1)) for j in range(J + 1)]

def stirling_binomial(j):
    """coefficients c with C(d,j) = sum_k c[k] d^k."""
    poly = [Fr(1)]
    for r in range(j):
        new = [Fr(0)] * (len(poly) + 1)
        for k, c in enumerate(poly):
            new[k + 1] += c; new[k] -= r * c
        poly = new
    return [c / factorial(j) for c in poly]

def decode(M, J, lengths):
    dm = diff_moments(M, J)
    g = sum((-2) ** j * sum(c * dm[k] for k, c in enumerate(stirling_binomial(j))) for j in range(J + 1))
    mod = 2 ** (J + 1)
    if g.denominator % 2 == 0: return None
    answers = []
    for L in lengths:
        t = (g * L * L)
        t = t.numerator * pow(t.denominator, -1, mod) % mod
        if any((E * E - t) % mod == 0 for E in range(-L + 2, L - 1, 2)):
            answers.append(L)
    return answers

if __name__ == "__main__":
    rng = random.Random(7); bad = 0; total = 0
    for n, m, J in ((3, 5, 5), (5, 3, 5), (5, 7, 7), (7, 5, 7), (3, 7, 6), (7, 9, 7), (9, 7, 7), (5, 11, 7), (11, 5, 7), (5, 9, 7)):
        assert 2 * n * m <= 2 ** J
        for _ in range(4000):
            L = rng.choice((n, m))
            x = [rng.randint(-40, 40) for _ in range(L)]
            if len({v % 2 for v in x}) == 1: continue
            M = [Fr(sum(v ** j for v in x), L) for j in range(1, J + 1)]
            total += 1
            if decode(M, J, (n, m)) != [L]: bad += 1
    print(f"partial parity decoder: {total} random integer lists in lowest form, wrong answers: {bad}")
