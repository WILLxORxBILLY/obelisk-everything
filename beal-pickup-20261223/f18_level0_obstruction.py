"""Section 47: every exact attaining law under the 7:43 contract uses the top of the budget.
Chain (record B05, 7:43 AM passage): J on {0..m} from J_0 = m; from j: down 1 - 2^-j, stay (2^-j + 2^-m)/2, up (2^-j - 2^-m)/2.
pi_j = C / prod_{i<=j} (2^i - 1), C = pi_0 = 1/prod_{r>=1} (1 + 2^-r).  An independent count law w on {0..T} attains
d = pi(J > m) iff sum_t w_t P_t(j) >= pi_j for every j <= m (domination).
Theorem: (a) P_t(0) is nondecreasing in t (stochastic monotonicity: down(j+1) + up(j) = 1 - 2^-(m+1) <= 1).
(b) P_{2m-2}(0) < pi_0 for every m >= 2, and P_{2m-1}(0) < pi_0 for every even m >= 6.
Hence exact attainment needs a count >= 2m-1 with positive weight for every m >= 2, and the count 2m itself (the 7:43 cap)
for every even m >= 6.  Proof of (b): exact rational check for m <= 7 (and controls to 60); for m >= 8 the explicit bound
P_t(0) - pi_0 <= E0 + C 2^-m + term_1 + term_m + mid, with E0 <= C 4^-m, term_1 <= -C 2^(m-1-t) (1 - (t+1) 2^-m),
term_m = (-1)^(m+t) B |L_m|^t, mid <= 2.01 K 4^-m (K = prod (1-2^-j)^-1), written out in NEW-RESULTS section 47.
Usage: f18_level0_obstruction.py [M]"""
import sys, math, json
sys.set_int_max_str_digits(0)
from fractions import Fraction as Fr
from f18_process import laws_int, pi_bounds
def qbin(n, k):
    num = den = 1
    for i in range(k): num *= 2 ** (n - i) - 1; den *= 2 ** (i + 1) - 1
    return num // den
def Dmk(m, k):
    d = 1
    for i in range(k): d *= 1 + 2 ** i
    for i in range(1, m - k + 1): d *= 1 + 2 ** i
    return d
def ck(m, k): return Fr(qbin(m, k) * (2 ** (m + 1 - k) + 2 ** k), (2 ** (m + 1 - k) + 1) * Dmk(m, k))
def Lk(m, k): return Fr(1, 2 ** k) - Fr(2 ** k - 1, 2 ** (m + 1))
def R0(m, k): return (-1) ** k * 2 ** (k * (k - 1) // 2 + (m - k) * (m - k + 1) // 2)
def P0(m, t): return sum(ck(m, k) * Lk(m, k) ** t * R0(m, k) for k in range(m + 1))
def mid_abs(m, t): return sum(abs(ck(m, k) * Lk(m, k) ** t * R0(m, k)) for k in range(2, m))
if __name__ == "__main__":
    M = int(sys.argv[1]) if len(sys.argv) > 1 else 40
    lo, hi = pi_bounds(3); C_lo, C_hi = lo[0], hi[0]
    out = {}
    # 0. closed form against the chain
    ok0 = all(Fr(L[t][0], 2 ** ((m + 1) * t)) == P0(m, t) for m in range(1, 13) for L in [laws_int(m, 3 * m + 2)] for t in range(3 * m + 3))
    # (a) monotonicity condition, exactly, and P_t(0) nondecreasing numerically
    cond = all(Fr(2 ** (j + 1) - 1, 2 ** (j + 1)) + Fr(2 ** (m - j) - 1, 2 ** (m + 1)) == 1 - Fr(1, 2 ** (m + 1)) for m in range(1, 60) for j in range(m))
    mono = all(P0(m, t + 1) >= P0(m, t) for m in range(1, 31) for t in range(3 * m))
    print("closed form = chain (m <= 12):", ok0, "| down(j+1) + up(j) = 1 - 2^-(m+1):", cond, "| P_t(0) nondecreasing (m <= 30, t < 3m):", mono, flush=True)
    # (b) exact: first count reaching pi_0, and the two statements, m = 2..M
    first = {}
    for m in range(1, M + 1):
        first[m] = next(t for t in range(4 * m + 4) if P0(m, t) >= C_hi or (P0(m, t) > C_lo and None))
    pat = all(first[m] == (2 * m if (m % 2 == 0 and m >= 6) else 2 * m - 1) for m in range(1, M + 1))
    b1 = all(P0(m, 2 * m - 2) < C_lo for m in range(2, M + 1))
    b2 = all(P0(m, 2 * m - 1) < C_lo for m in range(6, M + 1, 2))
    print(f"first count with P_t(0) >= pi_0 is 2m for even m >= 6 and 2m-1 otherwise (m = 1..{M}):", pat, "| (b) exact to", M, ":", b1, b2, flush=True)
    # analytic part for m >= 8: the two threshold inequalities, and each component bound checked against the truth
    K = 1.0
    for j in range(1, 200): K /= 1 - 2.0 ** -j
    thr1 = all(2 ** m > 12 * m + 31.5 / float(C_lo) for m in range(8, 400)) and (2 ** 8 > 12 * 8 + 31.5 / float(C_lo))
    thr2 = all(2 ** m > 12 * m + 5 + 24 * 2.0 ** -m + 21 / float(C_lo) for m in range(8, 400))
    comp = True
    for m in range(8, min(M, 40) + 1):
        Cm = C_lo; pim = Fr(1); pim1 = Fr(1)
        for i in range(1, m + 1): pim /= 1 + Fr(1, 2 ** i)
        for i in range(1, m): pim1 /= 1 + Fr(1, 2 ** i)
        E0 = pim - C_hi - C_lo * Fr(1, 2 ** m)
        comp &= E0 <= C_hi * Fr(1, 4 ** m)
        for t in (2 * m - 2, 2 * m - 1):
            t1 = ck(m, 1) * Lk(m, 1) ** t * R0(m, 1); tm = ck(m, m) * Lk(m, m) ** t * R0(m, m)
            comp &= t1 <= -C_lo * Fr(2) ** (m - 1 - t) * (1 - Fr(t + 1, 2 ** m))
            comp &= float(mid_abs(m, t) * 4 ** m) <= 2.01 * K
            if (m + t) % 2: comp &= -tm >= C_lo * Fr(2 ** m, 6) * Fr(1, 2 ** t) * (1 - Fr(3 * t, 2 ** m))
            else: comp &= tm <= C_hi * Fr(2 ** m + 2, 6) * (1 + Fr(2, 2 ** m) + Fr(4, 4 ** m)) * Fr(1, 2 ** t)
    print("thresholds 2^m > 12m + 31.5/C and 2^m > 12m + 5 + 24*2^-m + 21/C for m >= 8:", thr1, thr2, "| component bounds hold for m = 8..40:", comp, flush=True)
    # limit profile: 2^m (P_{2m+s}(0) - pi_0) -> C (1 - 2^(-s+d)/3), d = [t and m of different parity]
    prof = {}
    for m in (M - 1, M):
        prof[m] = [round(float((P0(m, 2 * m + s) - (C_lo + C_hi) / 2) * 2 ** m / ((C_lo + C_hi) / 2)), 6) for s in range(-4, 3)]
    pred = {m: [round(1 - 2.0 ** (-s + (1 if s % 2 else 0)) / 3, 6) for s in range(-4, 3)] for m in prof}
    print("2^m (P_{2m+s}(0) - pi_0)/C, s = -4..2:", prof, "| predicted:", pred[M], flush=True)
    json.dump({"closed_form": ok0, "monotone_condition": cond, "monotone_numeric": mono, "first_count": first, "pattern": pat,
               "b_exact": [b1, b2], "thresholds": [thr1, thr2], "components_8_40": comp, "profile": prof, "K": K}, open("f18_level0_obstruction.json", "w"), indent=1)
