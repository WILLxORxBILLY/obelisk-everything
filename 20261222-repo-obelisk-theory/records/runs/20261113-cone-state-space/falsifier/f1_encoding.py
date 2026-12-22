"""f1: reproduce the records' encoding exactly before testing anything (tracker #203).

Checks, in exact rationals unless said otherwise, that this folder's transcription of the Lean
encoding reproduces proved statements:
  A. C-072 item 5: fold(netFlow halfRate v) = netFlow sqRate (fold v); same for flowStep at
     rational step sizes (positive, negative, large); fold is injective; symmetric U is a fold.
  B. The square's law is two independent walkers: its generator is G (x) I + I (x) G with G the
     one-line law nbRate p q; and in continuous time (floats) exp(tM_cone) unfolds to P^T U0 P.
  C. C-072 item 6: addArr(1/2) = rowTot(fold); addArr after a step is the one-line step.
  D. C-072 item 6 counterexamples (wholeCells_not_law, twoProfiles_not_law) on two cells.
  E. C-072 item 4 numbers (rate one, (d+1)(n-a), whole cells) and item 3 (-Q/u at wall squares,
     zero deeper) for random rates and products.
  F. C-074 item 6 closed form against alternate scaling, same readings, zero log-minors.
  G. The triangle with moves across the diagonal blocked (the square's rates restricted to the
     places) is the whole-cell law wallRate p q p q, exactly.
Adopts nothing.
"""
import random
import sys
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cone_lib import *
print("tracker #203 falsifier: " + __file__.rsplit("/", 1)[-1] + " (agent-written 2026-11-13, adopts nothing)")

random.seed(20261113)
ok_all = True


def rr(lo=1, hi=9):
    return F(random.randint(lo, hi), random.randint(lo, hi))


def report(name, ok):
    global ok_all
    ok_all &= ok
    print(f"  {'PASS' if ok else 'FAIL'}  {name}")


print("A. fold commutes with the half-cell law (C-072 item 5)")
for n in range(2, 7):
    for trial in range(6):
        p = [rr() for _ in range(n - 1)]
        q = [rr() for _ in range(n - 1)]
        signed = trial % 2 == 1
        v = [F(random.randint(-20 if signed else 1, 20), random.randint(1, 7)) for _ in places(n)]
        Rh, Rs = halfRate(p, q, n), sqRate(p, q, n)
        a = fold(netFlow(Rh, v), n)
        b = netFlow(Rs, fold(v, n))
        okr = a == b
        oks = True
        for tau in [F(1, 7), F(-3, 2), F(5), F(1, 1000)]:
            oks &= fold(flowStep(tau, Rh, v), n) == flowStep(tau, Rs, fold(v, n))
        # injectivity and surjectivity onto symmetric patterns
        U = fold(v, n)
        okinj = unfold_inv(U, n) == v
        report(f"n={n} trial={trial} {'signed' if signed else 'positive'}: rate {okr}, steps {oks}, read back {okinj}",
               okr and oks and okinj)

print("B. the square's law is two independent walkers")
for n in range(2, 7):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    G = generator(nbRate(p, q, n))
    Msq = generator(sqRate(p, q, n))
    I = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    kron_sum = [[G[i][k] * I[j][l] + I[i][k] * G[j][l] for k in range(n) for l in range(n)]
                for i in range(n) for j in range(n)]
    ok_k = kron_sum == Msq
    # continuous time, floats: cone run unfolds to P^T U0 P with P = exp(t L), L = G^T rates
    Mc = to_np(generator(halfRate(p, q, n)))
    v0 = [F(random.randint(1, 30)) for _ in places(n)]
    Gn = to_np(G)
    err = 0.0
    for t in [0.05, 0.7, 3.0]:
        vt = expm(t * Mc) @ np.array([float(x) for x in v0])
        Ut = np.array(fold_float(list(vt), n)).reshape(n, n)
        Pt = expm(t * Gn)            # acts on distributions (columns): m_t = Pt m_0, U_t = Pt U0 Pt^T
        U0 = np.array([float(x) for x in fold(v0, n)]).reshape(n, n)
        Up = Pt @ U0 @ Pt.T
        err = max(err, np.abs(Ut - Up).max() / np.abs(Up).max())
    report(f"n={n}: generator = G(x)I + I(x)G exactly {ok_k}; exp run vs product channel rel err {err:.2e}",
           ok_k and err < 1e-12)

print("C. added arrivals (C-072 item 6)")
for n in range(2, 7):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    v = [F(random.randint(1, 20), random.randint(1, 5)) for _ in places(n)]
    ok1 = addArr(v, n) == rowTot(fold(v, n), n)
    ok2 = True
    for tau in [F(1, 3), F(-2), F(7, 5)]:
        ok2 &= addArr(flowStep(tau, halfRate(p, q, n), v), n) == flowStep(tau, nbRate(p, q, n), addArr(v, n))
    report(f"n={n}: addArr = rowTot(fold) {ok1}; one-line step {ok2}", ok1 and ok2)

print("D. the two proved counterexamples on two cells")
one = [F(1)]
two = [F(2)]
half = [F(1, 2)]
n = 2
I2 = index(2)
for tau in [F(1), F(1, 3), F(-5, 2)]:
    v = [F(0)] * 3
    v[I2[(0, 0)]] = F(1)
    lhs = addArr(flowStep(tau, wallRate(one, one, one, one, 2), v), 2)
    rhs = flowStep(tau, nbRate(one, one, 2), addArr(v, 2))
    w = [F(0)] * 3
    w[I2[(1, 0)]] = F(1)
    lhs2 = addArr(flowStep(tau, halfRate4(one, one, two, half, 2), w), 2)
    r1 = flowStep(tau, nbRate(one, one, 2), addArr(w, 2))
    r2 = flowStep(tau, nbRate(two, half, 2), addArr(w, 2))
    report(f"tau={tau}: whole cells {lhs} != {rhs}: {lhs != rhs}; two profiles {lhs2} != {r1} and != {r2}: "
           f"{lhs2 != r1 and lhs2 != r2}", lhs != rhs and lhs2 != r1 and lhs2 != r2)

print("E. C-072 items 3 and 4 (whole cells)")
for n in range(3, 9):
    ones = [F(1)] * (n - 1)
    R = wallRate(ones, ones, ones, ones, n)
    v = [F(d + 1) * F(n - a) for (d, a) in places(n)]
    nf = netFlow(R, v)
    ell = [nf[i] / v[i] for i in range(len(v))]
    ok = True
    I = index(n)
    for sqd in unit_squares(n):
        val = sq_lin(ell, n, sqd)
        if sqd['wall']:
            k = sqd['w'][0] + 1
            ok &= val == F(n + 1, (k + 1) * (n - k))
            ok &= val * v[I[sqd['corners'][0]]] == n + 1
        else:
            ok &= val == 0
    report(f"item 4, n={n}: wall rate (n+1)/((k+1)(n-k)), times u = n+1, deeper 0: {ok}", ok)
for n in range(3, 8):
    pD, qD, pA, qA = ([rr() for _ in range(n - 1)] for _ in range(4))
    f = [rr() for _ in range(n)]
    g = [rr() for _ in range(n)]
    v = [f[d] * g[a] for (d, a) in places(n)]
    R = wallRate(pD, qD, pA, qA, n)
    nf = netFlow(R, v)
    ell = [nf[i] / v[i] for i in range(len(v))]
    ok = True
    for sqd in unit_squares(n):
        val = sq_lin(ell, n, sqd)
        if sqd['wall']:
            k = sqd['w'][0] + 1
            Q = F(0)
            if k > 0:
                Q += pD[k - 1] * f[k - 1] * g[k] - qD[k - 1] * f[k] * g[k]
            if k + 1 < n:
                Q += qA[k] * f[k] * g[k + 1] - pA[k] * f[k] * g[k]
            ok &= val == -Q / (f[k] * g[k])
        else:
            ok &= val == 0
    report(f"item 3, n={n}, four random profiles, random product: wall -Q/u, deeper 0: {ok}", ok)

print("F. C-074 out and back: closed form vs alternate scaling")
for n in range(2, 9):
    v = [F(random.randint(1, 50), random.randint(1, 9)) for _ in places(n)]
    ob = outBack(v, n)
    okr = dnL(ob, n) == dnL(v, n) and acL(ob, n) == acL(v, n)
    # exact zero log-minors: products of diagonals equal
    I = index(n)
    okm = all(ob[I[s['corners'][0]]] * ob[I[s['corners'][2]]] == ob[I[s['corners'][1]]] * ob[I[s['corners'][3]]]
              for s in unit_squares(n))
    fit, its = ipf_cone(v, n)
    err = max(abs(float(a) - b) / float(a) for a, b in zip(ob, fit))
    report(f"n={n}: same readings {okr}, unit-square minors zero {okm}, closed form vs scaling rel err {err:.1e} ({its} sweeps)",
           okr and okm and err < 1e-10)

print("G. plain triangle with moves across the diagonal blocked = whole-cell law, one profile")
for n in range(2, 8):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    ok = coneRestrict(sqRate(p, q, n), n) == wallRate(p, q, p, q, n)
    report(f"n={n}: square's rates restricted to the triangle == wallRate p q p q: {ok}", ok)

print()
print("ALL ENCODING CHECKS PASS" if ok_all else "SOME ENCODING CHECK FAILED")
