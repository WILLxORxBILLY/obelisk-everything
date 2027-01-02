"""Section 53, window 0 for every m: exact part.
In the integer scale U = 2^(m+1) x the Newton form of A is, up to the positive factor 2^(-m(m-1)/2),
    At(U) = sum_i 2^C(m-i, 2) prod_{s<i} (U - y_s),   y_s = u_{m-s},  u_s = 2^(m+1-s) - 2^s + 1 (s >= 1),  u_0 = 2^(m+1),
and [x^j] A = 2^(-m(m-1)/2) 2^((m+1) j) [U^j] At, so signs agree.  Checks, in exact integers:
 (1) every coefficient of A is non-zero with sign (-1)^C(m-j+1, 2);
 (2) the top pair identity: 2^C(0,2) prod_{s<m} + 2^C(1,2) prod_{s<m-1} = (U - 2^(m+1) w_1) prod_{s=2..m}(U - u_s),
     w_1 = 1/2 - 2^-m, i.e. 2^(m+1) w_1 = 2^m - 2;
 (3) the domination that the written proof uses: |[U^j] top pair| > sum over i <= m-2 of |[U^j] 2^C(m-i,2) prod_{s<i}|.
Usage: f18_window0_signs.py M1 M2"""
import sys, math
def pmul_lin(P, r):            # P(U) * (U - r), coefficients low -> high
    out = [0] * (len(P) + 1)
    for j, a in enumerate(P):
        out[j + 1] += a; out[j] -= r * a
    return out
def check(m):
    u = [2**(m + 1)] + [2**(m + 1 - s) - 2**s + 1 for s in range(1, m + 1)]
    y = [u[m - s] for s in range(m + 1)]
    prods = [[1]]
    for i in range(1, m + 1): prods.append(pmul_lin(prods[-1], y[i - 1]))
    terms = [[2**math.comb(m - i, 2) * a for a in prods[i]] for i in range(m + 1)]
    At = [sum(terms[i][j] for i in range(m + 1) if j < len(terms[i])) for j in range(m + 1)]
    ok1 = all(At[j] != 0 and (At[j] > 0) == ((-1)**math.comb(m - j + 1, 2) > 0) for j in range(m + 1))
    top = [terms[m][j] + (terms[m - 1][j] if j < len(terms[m - 1]) else 0) for j in range(m + 1)]
    R = [1]
    for s in range(2, m + 1): R = pmul_lin(R, u[s])
    R = pmul_lin(R, 2**m - 2)
    ok2 = top == R
    ok3 = True; worst = 0.0
    for j in range(m + 1):
        rest = sum(abs(terms[i][j]) for i in range(m - 1) if j < len(terms[i]))
        ok3 &= rest < abs(top[j])
        if top[j]: worst = max(worst, rest / abs(top[j]))
    return ok1, ok2, ok3, worst
if __name__ == "__main__":
    M1, M2 = int(sys.argv[1]), int(sys.argv[2]); allok = True
    for m in range(M1, M2 + 1):
        ok1, ok2, ok3, worst = check(m); allok &= ok1 and ok2 and ok3
        if m <= 12 or m % 20 == 0 or not (ok1 and ok2 and ok3):
            print(f"m={m}: signs {ok1}; top-pair identity {ok2}; domination {ok3} (largest rest/top ratio {worst:.3g})", flush=True)
    print(f"m={M1}..{M2}: all three checks pass: {allok}")
