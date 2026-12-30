"""Section 29: a complete hand proof that length 27 is forced at p = 7; this file checks its identities.
Setting: 22a puts all of B in one class mod 3; shift so B lies in 3Z; lowest form: A does not.  mu (the
common mean) is a 3-adic integer; delta = b - mu, d = a - mu;  sum_B delta^j = 27 mu_j,  mu_j = sum_A d^j / 7.
Case mu = 0 (mod 3): delta = 3e, so sum e^6 = mu_6 / 27; units d have d^6 = 1 (mod 9), so 27 | sum d^6
forces no unit d: every entry of both lists in 3Z, not lowest form.
Case mu != 0 (mod 3): every delta = eps (1 + 3y), eps = +-1 the same for all 27.  Then
   sum y = -9,   sum y^2 = 3 mu_2 + 3,   sum y^3 = eps mu_3 - 1 - 3 mu_2   (j = 1, 2, 3),
and sum y^3 = sum y (mod 3) gives mu_3 = eps (mod 3).  But sum d^3 = sum d = 0 (mod 3), so mu_3 = 0
(mod 3).  Contradiction.  Below: the three identities on random data, and both residue facts."""
import random
from fractions import Fraction as Fr
random.seed(5)
for trial in range(2000):
    eps = random.choice((1, -1))
    y = [random.randrange(-50, 50) for _ in range(27)]
    delta = [eps * (1 + 3 * t) for t in y]
    S = [sum(x ** j for x in delta) for j in range(4)]
    # define mu_j from B as if the relations held: mu_j = S_j / 27
    mu2, mu3 = Fr(S[2], 27), Fr(S[3], 27)
    # identity j = 1: sum delta = eps(27 + 3 sum y)
    assert S[1] == eps * (27 + 3 * sum(y))
    # identities j = 2, 3 in the form used (with sum y kept general)
    assert S[2] == 27 + 6 * sum(y) + 9 * sum(t * t for t in y)
    assert S[3] == eps * (27 + 9 * sum(y) + 27 * sum(t * t for t in y) + 27 * sum(t ** 3 for t in y))
# with sum y = -9: sum y^2 = 3 mu_2 + 3 and sum y^3 = eps mu_3 - 1 - 3 mu_2
for trial in range(2000):
    eps = random.choice((1, -1))
    y = [random.randrange(-50, 50) for _ in range(26)]; y.append(-9 - sum(y))
    delta = [eps * (1 + 3 * t) for t in y]
    mu2 = Fr(sum(x ** 2 for x in delta), 27); mu3 = Fr(sum(x ** 3 for x in delta), 27)
    assert sum(t * t for t in y) == 3 * mu2 + 3
    assert sum(t ** 3 for t in y) == eps * mu3 - 1 - 3 * mu2
print("identities: hold on 4000 random lists of 27 deviations")
print("x^3 = x (mod 3) for all residues:", all((x ** 3 - x) % 3 == 0 for x in range(3)))
print("units mod 9 have sixth power 1:", all(pow(x, 6, 9) == 1 for x in range(9) if x % 3))
