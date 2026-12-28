"""Section 21: length 32 is forced at p = 7 (a 2-adic proof), with an exhaustive finite check of the step
that carries the proof.

Setting.  A (7 entries) and B (32 entries) with equal power means 1..6, in lowest form for the prime 2
(not every entry of both lists has one parity; else shift and halve).  2a's congruence 7*E_b = 32*E_a
(mod 128) forces all of B to one parity; a shift by 1 makes B even, and then A has 2, 4 or 6 odd
entries.  The common mean mu = S1(A)/7 is a 2-adic integer, and even.  Put d = a - mu (A's deviations;
their parities are those of a) and e = (b - mu)/2 (B's half-deviations, 2-adic integers).  Equal central
moments give, for j = 1..6,
        sum over B of e^j = 2^(5-j) * mu_j,    mu_j = (sum over A of d^j) / 7.
Let N = number of odd e.  Then
        sum e   = 0           =>  N even;
        sum e^4 = 2 mu_4      and  sum e^4 = N (mod 16)   (odd e: e^4 = 1 mod 16; even e: 0);
        sum e^6 = mu_6 / 2    and  sum e^6 = N (mod 8)    (odd e: e^6 = 1 mod 8; even e: 0).
These need A's deviations only modulo 16 (mu_4 mod 8, mu_6 mod 16).  The check below runs over every
multiset of 7 residues of d modulo 16 with sum 0 mod 16 and 2, 4 or 6 odd entries, and every N from 0
to 32, and finds no case where all three hold."""
import itertools
inv7 = pow(7, -1, 16)
cases = sols = 0
for d in itertools.combinations_with_replacement(range(16), 7):
    if sum(d) % 16: continue
    odd = sum(x % 2 for x in d)
    if odd not in (2, 4, 6): continue
    cases += 1
    mu4 = (inv7 * sum(x ** 4 for x in d)) % 16
    mu6 = (inv7 * sum(x ** 6 for x in d)) % 16
    if mu6 % 2: continue                                  # mu_6/2 must be a 2-adic integer
    for N in range(0, 33, 2):
        if (N - 2 * mu4) % 16 == 0 and (N - mu6 // 2) % 8 == 0:
            sols += 1; print("survivor:", d, N)
print(f"residue patterns of A's deviations checked: {cases}; surviving (pattern, N) pairs: {sols}")
# control: the same test at the collision length 39 must not exclude (B there is mixed parity, so the
# test does not apply); and at length 32 the parity step itself:
inv = pow(7, -1, 128)
print("parity step at 32: allowed (E_a mod 4, E_b):",
      sorted({(Ea % 4, Eb) for Ea in range(-7, 8, 2) for Eb in range(-32, 33, 2) if (7 * Eb - 32 * Ea) % 128 == 0}))
