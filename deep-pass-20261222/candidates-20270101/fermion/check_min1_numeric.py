"""min(M_A,M_B,M_C)=1 partitions beyond (1,1,1): numeric attack (own code; floating point, so this is
evidence, not proof).
  T1  determinant formula (Thm 1) and Schur ratio vs direct qubit contraction, random Gaussian states.
  T4  bounds 0 <= GM2 <= (1/2)log(125/81): Haar sampling + adversarial optimisation, both parity sectors.
  K   party-reordering (Koszul) invariance for random parity-definite NON-Gaussian states;
      JW-ordering control: interleaved (non-contiguous) orders give a different spin value.
  NG  the (2,1,1) witness is non-Gaussian (Gam Gam^T != I) and parity-definite.
Run: python3 check_min1_numeric.py | tee check_min1_numeric.log   (about 10-20 min)"""
import sys, os, json, time, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize
from fm_core import (majoranas, covariance, gaussian_state_from_cov, random_gaussian, vacuum_cov,
                     rhoAB_np, z2_np, z2_np_direct, purities_np, gm2_np, thm1_det_Z, thm1_schur_ratio,
                     purity_from_cov, haar_orthogonal)

GMAX = 0.5 * math.log(125 / 81)
rng = np.random.default_rng(20270101)
PARTS = [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (2, 1, 2), (1, 2, 2), (3, 1, 1), (1, 3, 1), (1, 1, 3)]
out = {}
GAM = {}
def gam(M):
    if M not in GAM:
        GAM[M] = majoranas(M)
    return GAM[M]

# ------------------------------------------------------------------ T1: determinant formula
print("== T1: Theorem 1 determinant / Schur formulas vs direct contraction (Gam in manuscript convention) ==")
t1 = {}
for (MA, MB, MC) in PARTS:
    M = MA + MB + MC
    worst = dict(det=0.0, schur=0.0, direct_vs_realign=0.0, cov_roundtrip=0.0, purity=0.0)
    for sector in (+1, -1):
        for trial in range(12):
            G = random_gaussian(MA, MB, MC, rng, sector)
            psi = gaussian_state_from_cov(G, gam(M))
            Gback = covariance(psi, gam(M))
            worst['cov_roundtrip'] = max(worst['cov_roundtrip'], np.max(np.abs(Gback - G)))
            rho = rhoAB_np(psi, MA, MB, MC)
            dA, dB = 2 ** MA, 2 ** MB
            Z = z2_np(rho, dA, dB); Zd = z2_np_direct(rho, dA, dB)
            EA, EB, EC = purities_np(rho, dA, dB)
            Zdet = thm1_det_Z(Gback, MA, MB)
            ratio = thm1_schur_ratio(Gback, MA, MB)
            EAc = purity_from_cov(Gback, list(range(2 * MA)))
            EBc = purity_from_cov(Gback, list(range(2 * MA, 2 * MA + 2 * MB)))
            ECc = purity_from_cov(Gback, list(range(2 * MA + 2 * MB, 2 * M)))
            worst['direct_vs_realign'] = max(worst['direct_vs_realign'], abs(Z - Zd) / Z)
            worst['det'] = max(worst['det'], abs(Zdet - Z) / Z)
            worst['schur'] = max(worst['schur'], abs(ratio - Z / (EA * EB * EC)))
            worst['purity'] = max(worst['purity'], abs(EAc - EA), abs(EBc - EB), abs(ECc - EC))
    t1[str((MA, MB, MC))] = worst
    print(f"  {(MA,MB,MC)}: max rel err det-Z {worst['det']:.2e} | Schur ratio abs err {worst['schur']:.2e} | "
          f"direct vs realign {worst['direct_vs_realign']:.1e} | purities {worst['purity']:.1e} | cov roundtrip {worst['cov_roundtrip']:.1e}")
out['T1'] = t1

# sign-convention control: the same determinant with the OPPOSITE covariance sign convention
G = random_gaussian(2, 1, 1, rng, +1); psi = gaussian_state_from_cov(G, gam(4))
rho = rhoAB_np(psi, 2, 1, 1); Z = z2_np(rho, 4, 2)
print(f"  control: det formula with Gam -> -Gam (other sign convention) gives rel err {abs(thm1_det_Z(-G,2,1)-Z)/Z:.3e} "
      f"(convention-dependent? {'yes' if abs(thm1_det_Z(-G,2,1)-Z)/Z > 1e-8 else 'no'})")

# ------------------------------------------------------------------ T4: bounds, sampling
print("== T4: Haar sampling of GM2 (both sectors) ==")
t4 = {}
for (MA, MB, MC) in PARTS:
    M = MA + MB + MC
    vals = {+1: [], -1: []}
    nsamp = 1500 if M <= 4 else 600
    for sector in (+1, -1):
        for trial in range(nsamp):
            G = random_gaussian(MA, MB, MC, rng, sector)
            psi = gaussian_state_from_cov(G, gam(M))
            g2, _, _ = gm2_np(psi, MA, MB, MC)
            vals[sector].append(g2)
    allv = vals[+1] + vals[-1]
    t4[str((MA, MB, MC))] = dict(min=min(allv), max=max(allv), n=len(allv))
    print(f"  {(MA,MB,MC)}: n={len(allv)} min GM2={min(allv):+.3e} max GM2={max(allv):.6f} (bound {GMAX:.6f})")
out['T4_sampling'] = t4

# ------------------------------------------------------------------ K: Koszul invariance and JW controls
print("== K: party-reordering invariance (parity-definite, generic NON-Gaussian states) ==")
def reorder_np(psi, M, order):
    out_ = np.zeros_like(psi)
    for idx in range(2 ** M):
        amp = psi[idx]
        if amp == 0:
            continue
        occ = [(idx >> (M - 1 - m)) & 1 for m in range(M)]
        occ_new = [order[k] for k in range(M) if occ[order[k]]]
        inv = sum(1 for i in range(len(occ_new)) for j in range(i + 1, len(occ_new)) if occ_new[i] > occ_new[j])
        nidx = sum(occ[order[k]] << (M - 1 - k) for k in range(M))
        out_[nidx] = -amp if inv % 2 else amp
    return out_
def z2_positions(psi, M, posA, posB, posC):
    """SPIN (qubit) contraction with arbitrary qubit position sets; no fermionic signs."""
    T = psi.reshape([2] * M).transpose(posA + posB + posC).reshape(2 ** (len(posA) + len(posB)), 2 ** len(posC))
    rho = T @ T.conj().T
    dA, dB = 2 ** len(posA), 2 ** len(posB)
    Z = z2_np(rho, dA, dB); EA, EB, EC = purities_np(rho, dA, dB)
    return Z, (EA, EB, EC)
def random_parity_state(M, parity):
    v = (rng.normal(size=2 ** M) + 1j * rng.normal(size=2 ** M))
    for i in range(2 ** M):
        if bin(i).count('1') % 2 != parity:
            v[i] = 0
    return v / np.linalg.norm(v)
kres = {}
for (MA, MB, MC) in [(2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (2, 1, 2)]:
    M = MA + MB + MC
    A = list(range(MA)); B = list(range(MA, MA + MB)); C = list(range(MA + MB, M))
    worst_blocks, best_inter = 0.0, 0.0
    for parity in (0, 1):
        for trial in range(20):
            psi = random_parity_state(M, parity)
            Z0, E0 = z2_positions(psi, M, A, B, C)
            # all 6 block orders (contiguous blocks, fermionic reordering signs applied)
            for blocks in [(A, B, C), (B, A, C), (A, C, B), (C, B, A), (B, C, A), (C, A, B)]:
                order = [m for blk in blocks for m in blk]
                psi2 = reorder_np(psi, M, order)
                pos = {m: k for k, m in enumerate(order)}
                Z1, _ = z2_positions(psi2, M, [pos[m] for m in A], [pos[m] for m in B], [pos[m] for m in C])
                worst_blocks = max(worst_blocks, abs(Z1 - Z0) / Z0)
            # interleaved orders: fermionic state expressed in an interleaved JW order, then SPIN contraction
            if MA >= 2 or MB >= 2 or MC >= 2:
                big = A if MA >= 2 else (B if MB >= 2 else C)
                others = [m for m in range(M) if m not in big]
                order = [big[0]] + others[:1] + big[1:] + others[1:]
                psi2 = reorder_np(psi, M, order)
                pos = {m: k for k, m in enumerate(order)}
                Z1, _ = z2_positions(psi2, M, sorted(pos[m] for m in A), sorted(pos[m] for m in B), sorted(pos[m] for m in C))
                best_inter = max(best_inter, abs(Z1 - Z0) / Z0)
    kres[str((MA, MB, MC))] = dict(block_orders_max_rel_diff=worst_blocks, interleaved_max_rel_diff=best_inter)
    print(f"  {(MA,MB,MC)}: 6 contiguous block orders agree to {worst_blocks:.1e}; "
          f"interleaved JW order (spin contraction) differs by up to {best_inter:.3f} (relative)")
out['Koszul'] = kres
# parity-MIXING control: block reordering is not even well defined as a fermionic operation; spin values differ
psi = rng.normal(size=16) + 1j * rng.normal(size=16); psi /= np.linalg.norm(psi)
A, B, C = [0, 1], [2], [3]
Z0, _ = z2_positions(psi, 4, A, B, C)
order = B + A + C; psi2 = reorder_np(psi, 4, order); pos = {m: k for k, m in enumerate(order)}
Z1, _ = z2_positions(psi2, 4, [pos[m] for m in A], [pos[m] for m in B], [pos[m] for m in C])
print(f"  CONTROL parity-mixing state on (2,1,1): B<->A block swap changes Z by {abs(Z1-Z0)/Z0:.3f} (relative)")
out['Koszul_control_parity_mixing'] = abs(Z1 - Z0) / Z0

# ------------------------------------------------------------------ NG: non-Gaussian witness
print("== NG: the (2,1,1) witness ==")
psi = np.zeros(16, dtype=complex)
for bits, amp in [('0000', 2), ('0110', 1), ('1001', 1), ('1111', -1)]:
    psi[int(bits, 2)] = amp
psi /= np.linalg.norm(psi)
Gw = covariance(psi, gam(4))
sv = np.linalg.svd(Gw, compute_uv=False)
print(f"  singular values of Gam (all 1 iff pure Gaussian): {np.round(sv, 6)}")
print(f"  ||Gam Gam^T - I|| = {np.linalg.norm(Gw @ Gw.T - np.eye(8)):.4f}  -> non-Gaussian: {np.linalg.norm(Gw @ Gw.T - np.eye(8)) > 1e-6}")
g2, Z, E = gm2_np(psi, 2, 1, 1)
print(f"  GM2 = {g2:.6f} (exact value -(1/2)log(16807/15979) = {-0.5*math.log(16807/15979):.6f})")
out['nonGaussian_witness'] = dict(cov_singular_values=sv.tolist(), GM2=g2)
# how negative can parity-definite (2,1,1) states go? (context only)
best = 0.0
for parity in (0, 1):
    for trial in range(3000):
        v = random_parity_state(4, parity)
        best = min(best, gm2_np(v, 2, 1, 1)[0])
print(f"  random parity-definite (2,1,1) states: most negative GM2 seen in 6000 samples = {best:.4f}")
out['random_parity_211_min'] = best

# ------------------------------------------------------------------ T4: adversarial optimisation (parallel)
def make_objective(MA, MB, MC, sector, sign):
    M = MA + MB + MC; n = 2 * M
    iu = np.triu_indices(n, 1)
    R0 = np.eye(n)
    if sector == -1:
        R0[0, 0] = -1.0
    G0 = vacuum_cov(M)
    gm = majoranas(M)
    def f(theta):
        K = np.zeros((n, n)); K[iu] = theta; K = K - K.T
        O = R0 @ expm(K)
        G = O @ G0 @ O.T
        psi = gaussian_state_from_cov(G, gm)
        return sign * gm2_np(psi, MA, MB, MC)[0]
    return f, len(iu[0])
def adversarial(part):
    MA, MB, MC = part
    M = MA + MB + MC
    r = np.random.default_rng(hash(part) % (2**32))
    best_max, best_min = -1.0, 1.0
    starts, iters = (6, 300) if M <= 4 else (3, 120)
    for sector in (+1, -1):
        for sign in (-1, +1):
            f, npar = make_objective(MA, MB, MC, sector, sign)
            for s in range(starts):
                res = minimize(f, r.normal(size=npar), method='L-BFGS-B', options={'maxiter': iters})
                v = sign * res.fun
                if sign == -1: best_max = max(best_max, v)
                else: best_min = min(best_min, v)
    return part, best_max, best_min
if __name__ == '__main__':
    import multiprocessing as mp
    print("== T4: adversarial optimisation over Gaussian states (both sectors; L-BFGS-B from random starts) ==", flush=True)
    with mp.Pool(min(len(PARTS), os.cpu_count() or 2)) as pool:
        advres = pool.map(adversarial, PARTS)
    adv = {}
    for part, mx, mn in advres:
        adv[str(part)] = dict(max=mx, min=mn)
        print(f"  {part}: adversarial max GM2={mx:.8f} (bound {GMAX:.8f}, gap {GMAX-mx:+.2e}); adversarial min GM2={mn:+.2e}")
    out['T4_adversarial'] = adv
    json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_min1_numeric.json'), 'w'), indent=1, default=float)
    print("DONE")
