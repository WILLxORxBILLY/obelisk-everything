"""Section 21: length 64 is forced at p = 7, with exhaustive finite checks of each step.
Lowest form for 2 as in b16_m32.py.  7*E_b = 64*E_a (mod 128) forces E_b = +-64: all of B one parity;
shift so B is even.  mu = S1(A)/7 (a 2-adic integer); its parity is that of the number of odd entries
of A.  delta = b - mu (64 of them), d = a - mu (7 of them), and  sum delta^j = 64 * mu_j,
mu_j = (sum d^j)/7, j = 1..6.
Case mu even: A has 2, 4 or 6 odd entries (0 would make every entry even); e = delta/2 gives
  sum e^j = 2^(6-j) mu_j;  N = #odd e is even;  sum e^4 = 4 mu_4 = N (mod 16);  sum e^6 = mu_6 = N (mod 8).
Case mu odd: every delta is odd; write delta^2 = 1 + 8t.  From j = 2 and 4:
  sum t = 8(mu_2 - 1),  sum t^2 = mu_4 - 2 mu_2 + 1;  t and t^2 have one parity, so mu_4 must be odd.
  But d is odd exactly where a is even, so A has an even number of odd d, and mu_4 = (sum d^4)/7 is even."""
import itertools, random
inv7 = pow(7, -1, 16)
# case mu even
surv = cases = 0
for d in itertools.combinations_with_replacement(range(16), 7):
    if sum(d) % 16: continue
    k = sum(x % 2 for x in d)
    if k not in (2, 4, 6): continue
    cases += 1
    mu4 = (inv7 * sum(x ** 4 for x in d)) % 16; mu6 = (inv7 * sum(x ** 6 for x in d)) % 16
    for N in range(0, 65, 2):
        if (N - 4 * mu4) % 16 == 0 and (N - mu6) % 8 == 0: surv += 1
print(f"case mu even: {cases} residue patterns of A's deviations, surviving (pattern, N): {surv}")
# case mu odd: A's deviations have an even number of odd entries -> mu_4 even
odd_mu4 = sum(1 for d in itertools.combinations_with_replacement(range(16), 7)
              if sum(d) % 16 == 0 and sum(x % 2 for x in d) % 2 == 0 and (inv7 * sum(x ** 4 for x in d)) % 2 == 1)
print(f"case mu odd: patterns with an even number of odd deviations and mu_4 odd: {odd_mu4}")
# the two identities of the odd case, checked on random odd lists of 64
for _ in range(1000):
    dl = [random.randrange(-999, 1000) * 2 + 1 for _ in range(64)]
    t = [(x * x - 1) // 8 for x in dl]
    s2, s4 = sum(x ** 2 for x in dl), sum(x ** 4 for x in dl)
    assert 64 * s2 == 64 * 64 + 8 * 64 * sum(t)                       # sum delta^2 = 64 + 8 sum t
    assert s4 == 64 + 16 * sum(t) + 64 * sum(x * x for x in t)       # sum delta^4 = 64 + 16 sum t + 64 sum t^2
print("identities of the odd case: hold on 1000 random lists of 64 odd numbers")
inv = pow(7, -1, 128)
print("parity step at 64: allowed E_b:", sorted({Eb for Ea in range(-7, 8, 2) for Eb in range(-64, 65, 2) if (7 * Eb - 64 * Ea) % 128 == 0}))
