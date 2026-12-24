"""The digit law: what else the moment record forces.

Lists a (length n) and b (length m) of integers with equal power means 1..J.
Then n*sum X^(b_i) - m*sum X^(a_i) is divisible by (X-1)^(J+1).  Read at a root of unity of
order l^e (l prime):  if (2*n*m)^(phi(l^e)) < l^(J+1) then for every class r modulo l^e
      n * #{b_i = r} = m * #{a_i = r}.
(For equal lengths L the length cancels and the condition is (2L)^(phi(l^e)) < l^(J+1).)
So the record forces the share of entries in each class modulo small prime powers.
Tests: (1) brute force, same length; (2) the parity count of an integer list read from its
means; (3) its counts modulo 4 read from its means.
"""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
from math import comb, factorial
import random

def hist(lst, N): return tuple(sum(1 for x in lst if x % N == r) for r in range(N))

def brute(L, J, R, mods):
    groups = {}
    for lst in cwr(range(R + 1), L):
        groups.setdefault(tuple(sum(x**j for x in lst) for j in range(1, J + 1)), []).append(lst)
    multi = [g for g in groups.values() if len(g) > 1]
    res = {}
    for N, phi, l in mods:
        applies = (2 * L) ** phi < l ** (J + 1)      # same length: the length cancels
        bad = sum(1 for g in multi if len({hist(x, N) for x in g}) > 1)
        res[N] = (applies, bad)
    return len(multi), res

def binom_sums(x, J): return [sum(comb(v, j) for v in x) for j in range(J + 1)]

def parity_from_means(S, L, J):
    mod = 2 ** (J + 1)
    E = sum((-2) ** j * S[j] for j in range(J + 1)) % mod
    return E - mod if E > mod // 2 else E

def div_1mi(x, y, t):
    """is x + iy divisible by (1 - i)^t ?"""
    s = t // 2
    if x % 2**s or y % 2**s: return False
    return t % 2 == 0 or ((x >> s) + (y >> s)) % 2 == 0

def mod4_from_means(S, L, J):
    E = parity_from_means(S, L, J)
    ne, no = (L + E) // 2, (L - E) // 2
    # G = sum_j (i-1)^j S_j  in Z[i]
    gx, gy, px, py = 0, 0, 1, 0
    for j in range(J + 1):
        gx += px * S[j]; gy += py * S[j]
        px, py = -px - py, px - py                    # multiply by (i - 1)
    sols = []
    for c0 in range(ne + 1):
        for c1 in range(no + 1):
            c2, c3 = ne - c0, no - c1
            if div_1mi((c0 - c2) - gx, (c1 - c3) - gy, J + 1): sols.append((c0, c1, c2, c3))
    return sols

if __name__ == "__main__":
    print("== 1. every pair of integer lists of one length with equal means, in a box")
    for L, J, R in ((4, 2, 14), (4, 3, 24), (5, 3, 14), (6, 4, 12), (6, 5, 24), (7, 4, 9)):
        nm, res = brute(L, J, R, ((2, 1, 2), (4, 2, 2), (3, 2, 3), (5, 4, 5)))
        print(f"  length {L}, means 1..{J}, entries 0..{R}: {nm} records shared by 2 or more lists; "
              + "; ".join(f"mod {N}: {'law applies' if ap else 'law does not apply'}, different histograms in {bad}"
                          for N, (ap, bad) in res.items()))
    rng = random.Random(3)
    print("== 2. number of even entries of an integer list, read from its means (needs 2L < 2^(J+1))")
    bad = tot = 0
    for L, J in ((7, 3), (15, 4), (31, 5), (63, 6), (12, 4), (20, 5), (100, 7)):
        assert 2 * L < 2 ** (J + 1)
        for _ in range(1500):
            x = [rng.randint(0, 10**6) for _ in range(L)]
            S = binom_sums(x, J); tot += 1
            E = sum(1 if v % 2 == 0 else -1 for v in x)
            if parity_from_means(S, L, J) != E: bad += 1
    print(f"  {tot} random lists (lengths 7 to 100, 3 to 7 means), wrong parity counts: {bad}")
    print("== 3. counts modulo 4, read from the means (needs (2L)^2 < 2^(J+1))")
    bad = tot = 0
    for L, J in ((5, 6), (9, 8), (15, 9), (22, 10), (40, 12)):
        assert (2 * L) ** 2 < 2 ** (J + 1)
        for _ in range(400):
            x = [rng.randint(0, 10**6) for _ in range(L)]
            S = binom_sums(x, J); tot += 1
            if mod4_from_means(S, L, J) != [hist(x, 4)]: bad += 1
    print(f"  {tot} random lists (lengths 5 to 40, 6 to 12 means), wrong or not unique: {bad}")
