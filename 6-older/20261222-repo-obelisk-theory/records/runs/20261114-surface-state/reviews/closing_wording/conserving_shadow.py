"""Witness: a conserving trade (rates of both signs, not all zero) for which the flat Shadow is a state (S4, kappa0 = theta = 0, Q_{j+1} = -P_j)."""
from fractions import Fraction as Fr
from mylin import kernel, mv
exec(open('s16.py').read().split('def rhs(')[0])
for n in (3, 4, 5):
    P = [Fr(k + 2, 3) for k in range(n)]; Q = [None] + [-P[j] for j in range(n)]
    rate = s4_rate(P, Q, [Fr(0)] * (n - 1))
    A = gen(n, rate)
    K = shadow(n); N = kernel(K, len(places(n)))
    cons = all(sum(A[r][c] for r in range(len(A))) == 0 for c in range(len(A)))
    st = all(all(v == 0 for v in mv(K, mv(A, c))) for c in N)
    neg = sum(1 for x in places(n) for lab, y in moves(n, x) if rate(x, lab) < 0)
    s = f"n={n}: conserving={cons}; Shadow a state={st}; negative rates={neg}"
    print(s); open('conserving_shadow_output.txt', 'a').write(s + '\n')
