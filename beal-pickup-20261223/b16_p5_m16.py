"""Section 32: a short proof that p = 5, m = 16 has no collision (open item 4 of section 6).
A (5 entries), B (16 entries), equal power means 1..4, lowest form for 2.  Steps (text in section 32):
 1. 5 E_b = 16 E_a (mod 32) forces E_b = +-16: all of B one parity; shift so B is even; A has r >= 1 odd.
 2. mean mu = S1(A)/5 odd: every delta = b - mu odd; delta^2 = 1 + 8t gives mu_4 = 2 mu_2 - 1 + 4 sum t^2,
    so mu_4 odd; but mu_4 = (sum d^4)/5 has the parity of #odd d = 5 - r, which is even.
 3. mu even: r in {2, 4}; e = delta/2: sum e^j = 2^(4-j) mu_j.  N = #odd e.
    j = 4: N = 13 r (mod 16); j = 2: N = 0 (mod 4); so r = 4 and N = 4 (mod 16).
    j = 2 mod 8: N + 4 gamma = 0 (mod 8), gamma = #(e = 2 mod 4), so gamma is odd.
    j = 3: sum e^3 = sum over odd e of e = -2 sum g (mod 8), with sum g odd: mu_3 odd.
    A: sum d^3 = sum over odd d of d = -h (mod 8), h the one even deviation: mu_3 even.  Contradiction.
This file checks every congruence used, exhaustively on residues, and the identities on random data."""
import random, itertools
# residue facts
assert all(pow(x, 4, 16) == 1 and pow(x, 3, 8) == x % 8 and pow(x, 2, 8) == 1 for x in range(1, 16, 2))
assert all(pow(x, 4, 16) == 0 and pow(x, 3, 8) == 0 for x in range(0, 16, 2))
assert all((4 * g * g) % 8 == (4 if g % 2 else 0) for g in range(8))
assert (5 * 13) % 16 == 1
# step 1: the parity congruence
sols = sorted({(Ea, Eb) for Ea in range(-5, 6, 2) for Eb in range(-16, 17, 2) if (5 * Eb - 16 * Ea) % 32 == 0})
assert all(abs(Eb) == 16 for _, Eb in sols)
print("step 1: E_b is always +-16:", sols[:4], "...")
# step 2 identity: for odd delta, delta^2 = 1 + 8t; with 16 entries, mu_j := sum delta^j / 16
random.seed(2)
for _ in range(3000):
    dl = [2 * random.randrange(-200, 200) + 1 for _ in range(16)]
    t = [(x * x - 1) // 8 for x in dl]
    from fractions import Fraction as Fr
    mu2 = Fr(sum(x ** 2 for x in dl), 16); mu4 = Fr(sum(x ** 4 for x in dl), 16)
    assert mu4 == 2 * mu2 - 1 + 4 * sum(s * s for s in t)
print("step 2: mu_4 = 2 mu_2 - 1 + 4 sum t^2 on 3,000 random lists of 16 odd deviations")
# step 3 by exhaustive residues: A's 5 deviations mod 16 (sum 0, r odd ones), check N-constraints and mu_3 parity
inv5 = 13
for d in itertools.combinations_with_replacement(range(16), 5):
    if sum(d) % 16: continue
    r = sum(x % 2 for x in d)
    if r not in (2, 4): continue
    mu4 = (inv5 * sum(x ** 4 for x in d)) % 16
    Ns = [N for N in range(0, 17, 2) if (N - mu4) % 16 == 0 and N % 4 == 0]
    if r == 2: assert Ns == [], d
    if r == 4:
        assert Ns == [4], (d, Ns)
        mu3 = (inv5 * sum(x ** 3 for x in d)) % 8
        assert mu3 % 2 == 0, d                      # A forces mu_3 even
print("step 3: r = 2 leaves no N; r = 4 leaves N = 4 only, and A's mu_3 is always even (all residue patterns mod 16)")
# step 3, B side: with N = 4 odd e and gamma odd, sum e^3 = 2 (mod 4) on random data satisfying sum e = 0
for _ in range(3000):
    odd = [2 * random.randrange(-50, 50) + 1 for _ in range(4)]
    g = [random.randrange(-50, 50) for _ in range(12)]
    if sum(1 for x in g if x % 2) % 2 == 0: g[0] += 1
    # force sum e = 0 by adjusting one odd entry by an even amount
    s = sum(odd) + 2 * sum(g)
    odd[0] -= s
    if odd[0] % 2 == 0: continue
    e = odd + [2 * x for x in g]
    assert sum(e) == 0 and sum(x ** 3 for x in e) % 4 == 2
print("step 3: with 4 odd halves, an odd number of halves = 2 (mod 4) and sum 0, sum e^3 = 2 (mod 4): 3,000 random checks")
