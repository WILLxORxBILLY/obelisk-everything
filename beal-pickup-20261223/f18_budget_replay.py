"""Independent replay (own chain code, exact rationals) of the Codex lane's budget obstruction
(new/open-exploration-20261228/beal/Budget.md at 001d6062b): for m >= 6, with M = 2^m, q = 1/M, a = (1-q)/2, b = (1-3q)/2,
N = 2m-2, beta = (a/b)^N/3, F(j) = 2^j (1 - beta (-1)^(j-m)):
  (i) F <= M on j <= m and F >= M on j > m;  (ii) E_pi F = 2;  (iii) E_t F > 2 for every count t <= 2m-1.
Then no independent count law on {0..2m-1} dominates pi on {0..m}.  Also their closed form E_t F = s + (M-s)(a^t - D(-b)^t)."""
import sys
sys.set_int_max_str_digits(0)
from fractions import Fraction as Fr
from f18_process import laws_int, pi_bounds
M1, M2 = int(sys.argv[1]), int(sys.argv[2])
lo, hi = pi_bounds(90)
res = {}
for m in range(M1, M2 + 1):
    Mq = 2 ** m; q = Fr(1, Mq); a = (1 - q) / 2; b = (1 - 3 * q) / 2; N = 2 * m - 2
    beta = (a / b) ** N / 3; D = beta * (1 + q) / (1 - q); s = 2 / (1 + q)
    F = lambda j: Fr(2) ** j * (1 - beta * (1 if (j - m) % 2 == 0 else -1))
    i_ok = all(F(j) <= Mq for j in range(m + 1)) and all(F(j) >= Mq for j in range(m + 1, m + 60))
    # E_pi F = 2: pi_j = C / prod_{i<=j}(2^i - 1); bracket with lo/hi and a tail bound
    # bracket E_pi F over j <= 80; the tail j > 80 adds at most sum 2^j pi_j (1 + beta) < 2^-3000
    Epi_lo = sum((lo[j] if F(j) > 0 else hi[j]) * F(j) for j in range(81)); Epi_hi = sum((hi[j] if F(j) > 0 else lo[j]) * F(j) for j in range(81))
    width = Epi_hi - Epi_lo
    ii_ok = Epi_lo - Fr(1, 2 ** 3000) <= 2 <= Epi_hi + Fr(1, 2 ** 3000) and width < Fr(1, 10 ** 20)
    L = laws_int(m, 2 * m - 1)
    E = [sum(Fr(L[t][j], 2 ** ((m + 1) * t)) * F(j) for j in range(m + 1)) for t in range(2 * m)]
    iii_ok = all(e > 2 for e in E)
    closed = all(E[t] == s + (Mq - s) * (a ** t - D * (-b) ** t) for t in range(2 * m))
    res[m] = (i_ok, ii_ok, iii_ok, closed, float(min(E) - 2))
    print(f"m={m}: F<=M below, >=M above: {i_ok} | E_pi F = 2: {ii_ok} | E_t F > 2 for t <= 2m-1: {iii_ok} | closed form: {closed} | least margin {float(min(E) - 2):.3e}", flush=True)
print("all hold:", all(all(v[:4]) for v in res.values()))
