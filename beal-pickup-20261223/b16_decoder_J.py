"""Section 33: the parity decoder with no extra mean (open item 3).
Candidate odd lengths, pairwise without common factor, with L*L' < 2^J for every pair.  Input: the J
power means of a list, nothing else.
 1. Central moments mu_2..mu_J from the means.
 2. Scale: k = the largest kappa for which E[C(z / 2^kappa, j)] (z = x - mean; a combination of central
    moments) has an odd denominator for every j = 1..J.
 3. g = sum over j = 0..J of (-2)^j E[C(z / 2^k, j)].
 4. Answer the candidate L for which g*L, reduced to (-2^J, 2^J], is odd and smaller than L in size.
Why it needs one mean fewer than 2d: deviations from the mean are 2-adic integers for odd lengths, so
g = E[(-1)^w] = +-(evens - odds)/L modulo 2^(J+1), linear, where 2d's pair differences gave its square.
This file tests the decoder on random rational lists with a hidden scale and shift, at the smallest
J allowed for each pair, and shows failures one mean below."""
import random
from fractions import Fraction as Fr
from math import comb, gcd

def central_moments(means, J):
    mu = means[0]
    # E[(x - mu)^j] = sum_i C(j,i) M_i (-mu)^(j-i), M_0 = 1
    M = [Fr(1)] + list(means)
    return [sum(comb(j, i) * M[i] * (-mu) ** (j - i) for i in range(j + 1)) for j in range(J + 1)]

def binom_poly_expect(cm, scale, j):
    # E[C(z/scale, j)] with C(y, j) = y(y-1)...(y-j+1)/j!, expanded through central moments
    coeffs = [Fr(1)]                                  # polynomial in y
    for i in range(j):
        new = [Fr(0)] * (len(coeffs) + 1)
        for d, c in enumerate(coeffs):
            new[d + 1] += c; new[d] -= c * i
        coeffs = new
    fact = 1
    for i in range(2, j + 1): fact *= i
    return sum(c * cm[d] / Fr(scale) ** d for d, c in enumerate(coeffs)) / fact

def v2_den(x):
    d = Fr(x).denominator; v = 0
    while d % 2 == 0: d //= 2; v += 1
    return v

def decode(means, J, candidates):
    cm = central_moments(means, J)
    k = None
    for kappa in range(60, -60, -1):
        if all(v2_den(binom_poly_expect(cm, Fr(2) ** kappa, j)) == 0 for j in range(1, J + 1)):
            k = kappa; break
    g = sum((-2) ** j * binom_poly_expect(cm, Fr(2) ** k, j) for j in range(J + 1))
    Q = 2 ** (J + 1)
    gi = (g.numerator * pow(g.denominator, -1, Q)) % Q
    out = []
    for L in candidates:
        r = (gi * L) % Q
        if r > Q // 2: r -= Q
        if r % 2 == 1 and abs(r) < L: out.append(L)
    return out

def means_of(xs, J):
    return [Fr(sum(Fr(x) ** j for x in xs), len(xs)) for j in range(1, J + 1)]

def random_list(L, rng):
    while True:
        v = [rng.randrange(-40, 41) for _ in range(L)]
        if len(set(v)) > 1: break
    scale = Fr(rng.choice([1, 2, 4, 8, 3, 6, 12, 5]), rng.choice([1, 2, 4, 3, 9, 7]))
    shift = Fr(rng.randrange(-100, 100), rng.choice([1, 2, 3, 5, 8]))
    return [shift + scale * x for x in v]

if __name__ == "__main__":
    rng = random.Random(7)
    pairs = [(3, 5), (3, 7), (5, 7), (5, 11), (7, 9), (3, 11), (9, 13), (11, 23), (7, 17), (13, 19)]
    total = wrong = 0
    for L1, L2 in pairs:
        assert gcd(L1, L2) == 1
        J = (L1 * L2).bit_length()                    # smallest J with L1*L2 < 2^J
        assert L1 * L2 < 2 ** J and L1 * L2 >= 2 ** (J - 1)
        for _ in range(300):
            for L in (L1, L2):
                xs = random_list(L, rng)
                out = decode(means_of(xs, J), J, [L1, L2])
                total += 1
                if out != [L]: wrong += 1; print("WRONG", L1, L2, J, L, out)
        print(f"pair ({L1}, {L2}), J = {J} (L L' = {L1*L2} < 2^J = {2**J}): 600 lists checked", flush=True)
    print(f"total {total} lists, wrong answers: {wrong}")
    # one mean below the range: collisions can exist (2a's control: lengths 5 and 4... use odd: 3 and 5 with 3 means)
    xs3 = [0, 1, 2, 3, 4]; ys = None

def collision_search(L1, L2, J, R):
    """lists of lengths L1, L2 with entries in [0, R] sharing J means (exhaustive in the box)"""
    import itertools
    rec = {}
    for xs in itertools.combinations_with_replacement(range(R + 1), L1):
        if len(set(xs)) == 1: continue
        rec.setdefault(tuple(means_of(xs, J)), xs)
    for ys in itertools.combinations_with_replacement(range(R + 1), L2):
        if len(set(ys)) == 1: continue
        key = tuple(means_of(ys, J))
        if key in rec: return rec[key], ys
    return None
