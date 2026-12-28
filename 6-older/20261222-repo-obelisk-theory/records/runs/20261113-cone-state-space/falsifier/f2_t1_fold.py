"""f2: try to break T1 under C-072 item 5's conditions (tracker #203).

Law: halfRate p q on the cone's region (surface places half cells, one profile on both kinds of
link), positive rational rates. H = shared information of the normalised unfolding.
(a) continuous time: v(t) = exp(t M) v0, floats; rises of H on a fine early grid and a long grid;
    late decay rate of H fitted and divided by the one-walker gap lam1 (gap of nbRate p q);
    compared with the mode prediction 2 min{lam_a + lam_b : d_ab != 0}.
(b) the records' own discrete step flowStep tau (exact rationals for monotonicity; floats for the
    late decay), at step sizes where the step matrix is nonnegative (tau <= tau0 = 1/max out-rate)
    and where it is not (1.5 tau0, 3 tau0).
Adopts nothing.
"""
import math
import random
import sys
import time
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cone_lib import *
print("tracker #203 falsifier: " + __file__.rsplit("/", 1)[-1] + " (agent-written 2026-11-13, adopts nothing)")

random.seed(203)
TOL = 1e-12
t_start = time.time()


def rr(lo=1, hi=6):
    return F(random.randint(lo, hi), random.randint(lo, hi))


def folded_product(m, n):
    """The pattern whose unfolding is m (x) m: v = m_k^2 on the surface, 2 m_d m_a below it."""
    return [m[d] * m[a] * (1 if d == a else 2) for (d, a) in places(n)]


def patterns(n, p, q, symmetric_rates):
    P = places(n)
    out = []
    out.append(('random', [F(random.randint(1, 99)) for _ in P]))
    out.append(('wall-heavy', [F(1000 * random.randint(1, 9)) if d == a else F(random.randint(1, 9)) for (d, a) in P]))
    out.append(('wall-light', [F(random.randint(1, 9), 1000) if d == a else F(random.randint(1, 9)) for (d, a) in P]))
    m = [F(random.randint(1, 20)) for _ in range(n)]
    fp = folded_product(m, n)
    out.append(('folded product', fp))
    for eps in [F(1, 1000), F(1, 10 ** 6)]:
        out.append((f'near folded product eps={eps}', [x * (1 + eps * F(random.randint(-500, 500), 500)) for x in fp]))
    out.append(('edge of positivity', [F(1, 10 ** 9) if random.random() < 0.35 else F(random.randint(1, 9)) for _ in P]))
    # stationary law of the one-line law (rational)
    pi = [F(1)]
    for i in range(n - 1):
        pi.append(pi[-1] * p[i] / q[i])
    out.append(('stationary folded product', folded_product(pi, n)))
    out.append(('cone product f(d)g(a)', cone_product(n)))
    out.append(('point mass below surface', [F(1) if (d, a) == (n - 1, 0) else F(1, 10 ** 6) for (d, a) in P]))
    if symmetric_rates:
        # unfolding invariant under the reflection i -> n-1-i of one coordinate (hence both)
        S = square(n)
        Ui = {}
        base = {}
        for (i, j) in S:
            if (j, i) in base:
                base[(i, j)] = base[(j, i)]
            else:
                base[(i, j)] = F(random.randint(1, 50))
        for (i, j) in S:
            r = n - 1
            Ui[(i, j)] = (base[(i, j)] + base[(r - i, j)] + base[(i, r - j)] + base[(r - i, r - j)]) / 4
        out.append(('reflection-symmetric start', unfold_inv([Ui[z] for z in S], n)))
    return out


def cone_product(n):
    f = [F(random.randint(1, 9)) for _ in range(n)]
    g = [F(random.randint(1, 9)) for _ in range(n)]
    return [f[d] * g[a] for (d, a) in places(n)]


def continuous(M, v0, n, lam, phi_, A):
    lam1 = lam[1]
    out_max = -np.diag(M).min()
    U0 = A @ v0
    H0 = H_from_U(U0, n)
    pred, mode = predicted_H_rate(list(U0), n, lam, phi_)
    # early fine grid
    E = expm((0.002 / out_max) * M)
    v = v0.copy()
    Hs = [H0]
    for _ in range(500):
        v = E @ v
        Hs.append(H_from_U(A @ v, n))
    early_rise = max([b - a for a, b in zip(Hs, Hs[1:])] + [-1.0])
    # long grid: H falls by about e^-0.05 per step at the predicted late rate; run until H is
    # 22 decades below its start (or 1e-24), fit the last four decades
    rate_for_T = pred if pred else 4 * lam1
    dt = 0.05 / rate_for_T
    E = expm(dt * M)
    v = v0.copy()
    ts, Hl = [0.0], [H0]
    lo = max(1e-24, H0 * 1e-22)
    for k in range(8000):
        v = E @ v
        ts.append((k + 1) * dt)
        Hl.append(H_from_U(A @ v, n))
        if H0 > 1e-28 and Hl[-1] < lo:
            break
    long_rise = max([b - a for a, b in zip(Hl, Hl[1:])] + [-1.0])
    fit, npts = (None, 0)
    if H0 > 1e-28:
        fit, npts = fit_rate(ts, Hl, lo=lo, hi=lo * 1e4)
    return H0, early_rise, long_rise, fit, npts, pred, mode


def discrete_exact(Sp, v0, n, tau, steps):
    v = list(v0)
    H = [H_unfold(v, n)]
    neg_at = None
    for k in range(steps):
        v = step_sparse(tau, Sp, v)
        if any(x <= 0 for x in v):
            neg_at = k + 1
            break
        H.append(H_unfold(v, n))
    rises = [b - a for a, b in zip(H, H[1:])]
    return H, max(rises + [-1.0]), neg_at


def discrete_float(M, v0, n, tau, A, pf=None, every=3000, maxsamples=12000):
    """Every step for the first `every` steps (rises checked step by step), then in strides of
    j steps (S^j) chosen so that H falls by about e^-0.05 per stride at the predicted rate;
    stops 22 decades below the start (or 1e-24). Returns H samples, the step index of each, the
    largest rise between consecutive samples, the step at which positivity failed (if any), and
    the per-step late decay rate fitted on the last four decades."""
    S = np.eye(M.shape[0]) + tau * M
    v = v0.copy()
    H0 = H_from_U(A @ v, n)
    Hs, ks = [H0], [0]
    neg = None
    lo = max(1e-24, H0 * 1e-22)
    j = 1
    if pf and 0 < pf < 1:
        j = max(1, int(0.05 / -math.log(pf)))
    Sj = np.linalg.matrix_power(S, j)
    k = 0
    while len(Hs) < every + maxsamples:
        if k < every:
            v = S @ v
            k += 1
        else:
            v = Sj @ v
            k += j
        h = H_from_U(A @ v, n)
        if math.isnan(h) or not np.isfinite(v).all() or np.abs(v).max() > 1e200:
            neg = k
            break
        Hs.append(h)
        ks.append(k)
        if H0 > 1e-28 and h < lo:
            break
        if H0 <= 1e-28 and k >= every:
            break
    rise = max([b - a for a, b in zip(Hs, Hs[1:])] + [-1.0])
    fit = None
    if H0 > 1e-28 and neg is None:
        fit, _ = fit_rate(ks, Hs, lo=lo, hi=lo * 1e4)
    return Hs, rise, neg, fit


rows = []
print("T1 under C-072 item 5's conditions: halfRate p q, positive rational rates")
print("columns: n | rates | pattern | H0 | max rise early | max rise long | fitted late rate/lam1 | predicted/lam1 (mode)")
for n in range(3, 9):
    A = fold_matrix(n)
    for draw in range(3):
        sym = draw == 2
        if sym:
            p = [rr() for _ in range(n - 1)]
            q = [p[n - 2 - i] for i in range(n - 1)]  # rate i->i+1 = rate (n-1-i)->(n-2-i)
        else:
            p = [rr() for _ in range(n - 1)]
            q = [rr() for _ in range(n - 1)]
        lam, phi_, pi_f, L = line_spectrum(p, q, n)
        Rh = halfRate(p, q, n)
        M = to_np(generator(Rh))
        Sp = sparse(Rh)
        outmax = max(sum(Rh[i][j] for j in range(len(Rh)) if j != i) for i in range(len(Rh)))
        tau0 = 1 / outmax
        rates_s = f"p={[str(x) for x in p]} q={[str(x) for x in q]}{' (reflection-symmetric)' if sym else ''}"
        print(f"\n n={n} draw={draw} {rates_s}  lam1={lam[1]:.6g} lam2={lam[2]:.6g}  tau0=1/max out-rate={tau0}")
        for name, v0 in patterns(n, p, q, sym):
            v0f = np.array([float(x) for x in v0])
            H0, er, lr, fit, npts, pred, mode = continuous(M, v0f, n, lam, phi_, A)
            fr = f"{fit / lam[1]:.4f}" if fit else "n/a"
            pr = f"{pred / lam[1]:.4f} {mode}" if pred else "n/a (no dependence mode)"
            print(f"   cont | {name:38s} | H0={H0:.3e} | rise early {er:+.1e} | rise long {lr:+.1e} | fit {fr} ({npts} pts) | pred {pr}")
            rows.append(dict(kind='cont', n=n, draw=draw, sym=sym, name=name, H0=H0, rise=max(er, lr),
                             fit=fit / lam[1] if fit else None, pred=pred / lam[1] if pred else None))
            # discrete, the records' own step
            for fac in [F(1, 10), F(1, 2), F(1), F(3, 2), F(3)]:
                tau = tau0 * fac
                steps = 30 if n <= 5 else 15
                Hx, rx, negx = discrete_exact(Sp, v0, n, tau, steps)
                pf, pmode = predicted_H_factor_discrete(list(A @ v0f), n, lam, phi_, float(tau))
                Hs, rf, negf, fitd = discrete_float(M, v0f, n, float(tau), A, pf=pf)
                gam = -math.log(abs(1 - float(tau) * lam[1])) / float(tau) if abs(1 - float(tau) * lam[1]) > 0 else float('inf')
                fitr = f"{fitd / float(tau) / lam[1]:.4f}" if fitd else "n/a"
                gr = f"{4 * gam / lam[1]:.4f}"
                prate = (-math.log(pf) / float(tau) / lam[1]) if 0 < pf < 1 else None
                prs = f"{prate:.4f} {pmode}" if prate else f"none (factor {pf:.4g})"
                first = (Hx[1] - Hx[0]) if len(Hx) > 1 else float('nan')
                print(f"   disc tau={str(fac):>4s}*tau0 | rise exact({len(Hx)-1} steps) {rx:+.3e} first-step dH {first:+.3e}"
                      f"{' NEG at step ' + str(negx) if negx else ''} | rise float {rf:+.3e}{' NEG/blow-up at ' + str(negf) if negf else ''}"
                      f" | late rate/lam1 {fitr} (mode prediction {prs}; 4*discrete gap/lam1 {gr})")
                rows.append(dict(kind='disc', fac=fac, n=n, draw=draw, sym=sym, name=name, H0=H0, rise=max(rx, rf),
                                 rise_exact=rx, first=first, negx=negx, negf=negf,
                                 fit=(fitd / float(tau) / lam[1]) if fitd else None, g4=4 * gam / lam[1],
                                 prate=prate, pmode=pmode))

print("\n================ SUMMARY ================")
cont = [r for r in rows if r['kind'] == 'cont']
print(f"continuous time: {len(cont)} runs; largest rise of H over all grids: {max(r['rise'] for r in cont):.3e} (tolerance {TOL})")
print(f"  runs with a rise above tolerance: {sum(r['rise'] > TOL for r in cont)}")
fits = [r for r in cont if r['fit'] is not None]
gen = [r for r in fits if r['name'] != 'reflection-symmetric start']
print(f"  late-decay ratio rate/lam1, generic starts: min {min(r['fit'] for r in gen):.4f} max {max(r['fit'] for r in gen):.4f} over {len(gen)} fits")
off = [r for r in fits if abs(r['fit'] - 4) > 0.05]
for r in off:
    print(f"   ratio far from 4: n={r['n']} draw={r['draw']} {r['name']}: fit {r['fit']:.4f}, mode prediction {r['pred']:.4f}")
agree = [abs(r['fit'] - r['pred']) / r['pred'] for r in fits if r['pred']]
print(f"  fitted vs mode prediction: largest relative difference {max(agree):.2e}")
for fac in [F(1, 10), F(1, 2), F(1), F(3, 2), F(3)]:
    d = [r for r in rows if r['kind'] == 'disc' and r['fac'] == fac]
    nr = sum(r['rise'] > TOL for r in d)
    big = max(d, key=lambda r: r['rise'])
    negs = sum(1 for r in d if r['negx'] or r['negf'])
    fp = [r for r in d if r['name'] == 'folded product']
    print(f"discrete step tau={fac}*tau0: {len(d)} runs, {nr} with a rise above tolerance; largest rise {big['rise']:.3e} "
          f"(n={big['n']}, {big['name']}); runs that left positivity or blew up: {negs}")
    print(f"   from exact folded products (H0 = 0): first-step H = {', '.join(f'{r['first']:.2e}' for r in fp)}")
    fd = [r for r in d if r['fit'] is not None and r['name'] != 'reflection-symmetric start']
    if fd:
        print(f"   late rate/lam1 (per unit time), generic starts: min {min(r['fit'] for r in fd):.4f} max {max(r['fit'] for r in fd):.4f};"
              f" 4*discrete-gap/lam1 range {min(r['g4'] for r in fd):.4f}..{max(r['g4'] for r in fd):.4f}")
        dif = [abs(r['fit'] - r['prate']) / r['prate'] for r in fd if r['prate']]
        print(f"   fitted vs exact mode prediction: largest relative difference {max(dif):.2e}")
        notgap = [r for r in fd if r['pmode'] and not (r['pmode'][0] == 1 and r['pmode'][1] == 1)]
        print(f"   runs whose late decay is NOT set by the gap mode (1,1): {len(notgap)} of {len(fd)}"
              + (f"; e.g. n={notgap[0]['n']} {notgap[0]['name']} mode {notgap[0]['pmode']} rate/lam1 {notgap[0]['prate']:.4f}" if notgap else ''))
    # rises from starts that are not exact products
    nonprod = [r for r in d if r['name'] not in ('folded product', 'stationary folded product')]
    print(f"   rises from starts that are not folded products: {sum(r['rise'] > TOL for r in nonprod)} of {len(nonprod)};"
          f" by start: " + ', '.join(sorted(set(r['name'] for r in nonprod if r['rise'] > TOL))))
print(f"elapsed {time.time() - t_start:.1f}s")
