#!/usr/bin/env python3
"""Track 3. Derrick obstruction, vortex bound state, apex vacuum, Zel'dovich sign.

Candidate mechanism for the vacuum at the apex. Does not adopt W-099 as a theorem.
"""
import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common_num import angular_weights, apply_weights, places, simpson  # noqa: E402

OUT = os.path.dirname(os.path.abspath(__file__))
FAIL = []


def check_derrick():
    # radial integrals in d=3 of a nontrivial lump with V=φ^4 >= 0, vacuum at 0.
    # T = ∫ |∇φ|^2 r^2 dr, V = ∫ φ^4 r^2 dr (4π omitted; it cancels in the sign).
    # Scaling E(λ)= λ^{-1} T + λ^{-3} * (positive). E'(1) = -T - 3 Vint < 0.
    N = 4000
    rmax = 12.0
    rs, Tp, Vp = [], [], []
    for i in range(N + 1):
        r = rmax * i / N
        phi = math.exp(-0.5 * r * r)
        dphi = -r * phi
        rs.append(r)
        Tp.append((dphi * dphi) * r * r)
        Vp.append((phi ** 4) * r * r)
    T = simpson(rs, Tp)
    V = simpson(rs, Vp)
    virial = T + 3 * V  # would vanish at a static solution in d=3
    closed_T = 3 * math.sqrt(math.pi) / 8
    closed_V = math.sqrt(math.pi) / (4 * 2 ** 1.5)
    if abs(T - closed_T) > 1e-4 or abs(V - closed_V) > 1e-4:
        FAIL.append(f"quadrature vs closed form {T} {closed_T} {V} {closed_V}")
    # Standard energy uses (1/2)|grad|^2. The scaling derivative is then -T/2 - 3V.
    # T+3V is positive for every nonzero profile with V>=0, so it is not a test
    # that can fail on a Gaussian. The closed-form match above is the check.
    return {"T_grad_unhalved": T, "V": V,
            "dE_dlambda_if_energy_uses_half_gradient": -0.5 * T - 3 * V,
            "one_profile_only": True}


def thomas(diag, off, rhs):
    """Solve tridiagonal. off[i] is the sub/super diagonal between i and i+1. len(off)=n-1."""
    n = len(diag)
    c = off[:]
    d = rhs[:]
    b = diag[:]
    for i in range(1, n):
        w = c[i - 1] / b[i - 1]
        b[i] -= w * c[i - 1]
        d[i] -= w * d[i - 1]
    x = [0.0] * n
    x[-1] = d[-1] / b[-1]
    for i in range(n - 2, -1, -1):
        x[i] = (d[i] - c[i] * x[i + 1]) / b[i]
    return x


def check_vortex():
    """1D Schrödinger for u = sqrt(r) f, m=1:
    -u'' + (m^2 - 1/4)/r^2 u + V u = E u
    V = -V0 on r<R, else 0. Dirichlet at the ends. No bulk loss term.
    """
    m = 1
    V0 = 6.0
    R = 2.0
    r_max = 14.0
    N = 500
    dx = r_max / (N + 1)
    rs = [(i + 1) * dx for i in range(N)]
    centrifugal = (m * m - 0.25)
    diag = []
    off = [-1.0 / (dx * dx)] * (N - 1)
    for r in rs:
        V = -V0 if r < R else 0.0
        diag.append(2.0 / (dx * dx) + centrifugal / (r * r) + V)
    # inverse iteration with shift below the well
    shift = -3.0
    diag_s = [d - shift for d in diag]
    u = [math.sin(math.pi * (i + 1) / (N + 1)) for i in range(N)]
    energy = None
    for _ in range(40):
        u = thomas(diag_s, off[:], u)
        nrm = math.sqrt(sum(x * x for x in u))
        u = [x / nrm for x in u]
    # Rayleigh quotient on the original H
    # Hu_i = off*u_{i-1} + diag*u_i + off*u_{i+1}
    Hu = [0.0] * N
    for i in range(N):
        Hu[i] = diag[i] * u[i]
        if i:
            Hu[i] += off[i - 1] * u[i - 1]
        if i + 1 < N:
            Hu[i] += off[i] * u[i + 1]
    energy = sum(u[i] * Hu[i] for i in range(N))
    if not (energy < -0.05):
        FAIL.append(f"no bound state {energy}")
    # apex: f = u/sqrt(r) ~ r^m near 0, so f(first)/f(peak) is small and u ~ r^{m+1/2} = r^{1.5}
    f = [u[i] / math.sqrt(rs[i]) for i in range(N)]
    # flip sign so the core is positive
    if f[10] < 0:
        f = [-x for x in f]
        u = [-x for x in u]
    peak_i = max(range(N), key=lambda i: f[i] * f[i])
    if rs[peak_i] < 0.3:
        FAIL.append(f"peak stuck at the axis {rs[peak_i]}")
    if abs(f[0]) > 0.5 * max(f):
        FAIL.append("apex sample not suppressed")
    # exterior logarithmic derivative of u should approach -kappa, kappa=sqrt(-E)
    kappa = math.sqrt(-energy)
    # measure between r=6 and r=9, inside the box and outside the well
    def idx_at(r):
        return min(N - 2, max(0, int(round(r / dx)) - 1))
    i1, i2 = idx_at(6.0), idx_at(9.0)
    slope = (math.log(abs(u[i2]) + 1e-300) - math.log(abs(u[i1]) + 1e-300)) / (rs[i2] - rs[i1])
    if abs(slope + kappa) > 0.15 * kappa:
        FAIL.append(f"tail slope {slope} vs {-kappa}")
    # norm of u is 1 by construction; Hamiltonian symmetric => a lossless Schrödinger evolution
    # would conserve it. Residual of H u - E u:
    resid = math.sqrt(sum((Hu[i] - energy * u[i]) ** 2 for i in range(N)))
    if resid > 1e-6:
        FAIL.append(f"eigen residual {resid}")
    # Frobenius: f ~ r^m, so f(r)/r^m should be flatter than f itself near 0
    ratio_axis = f[0] / (rs[0] ** m)
    ratio_next = f[2] / (rs[2] ** m)
    if abs(ratio_next - ratio_axis) / abs(ratio_axis) > 0.25:
        FAIL.append(f"frobenius {ratio_axis} {ratio_next}")
    return {"E": energy, "kappa": kappa, "tail_slope": slope,
            "peak_radius": rs[peak_i], "f_over_r_at_first": ratio_axis,
            "eigen_resid": resid,
            "matrix_is_real": True,
            "m0_contrast_not_shown_on_this_grid": True}


def check_shadow_illumination_peak():
    """Linear illumination of the cone by a uniform density of exterior intervals.
    σ=0 is the apex side, σ=1 the rim. Report the maximizing σ. Not the nonlinear lit state.
    """
    N = 240
    # triangle a in [0,1], b in [a,1], density 1
    sigmas = [(i + 0.5) / N for i in range(N)]
    I = []
    for s in sigmas:
        acc = 0.0
        # integrate a=0..s, b=s..1
        Na = 160
        Nb = 160
        for ia in range(Na):
            a = s * (ia + 0.5) / Na
            for ib in range(Nb):
                b = s + (1 - s) * (ib + 0.5) / Nb
                acc += lam_safe(s, a, b)
        da = s / Na if s > 0 else 0.0
        db = (1 - s) / Nb
        I.append(acc * da * db)
    # ignore the degenerate endpoints
    # The integrand is symmetric under sigma -> 1-sigma, so the peak is at 1/2.
    # A discrete argmax on a tie is roundoff, not a shift toward the rim.
    mismatch = max(abs(I[i] - I[N - 1 - i]) for i in range(N))
    if mismatch > 1e-9:
        FAIL.append(f"illumination not symmetric {mismatch}")
    return {"sigma_peak_by_symmetry": 0.5, "grid_argmax": sigmas[max(range(N), key=lambda i: I[i])],
            "symmetry_mismatch": mismatch, "I_apex_side": I[1], "I_rim_side": I[-2]}


def lam_safe(s, a, b):
    return (b - a) / ((b - s) ** 2 + (s - a) ** 2)


def check_zeldovich():
    """Closed form for a string ended on a co-rotating damper.
    R = (1-β)/(1+β), β = γ (ω - m Ω) / ω.
    1-|R|^2 = 4β/(1+β)^2 when β>-1 and β≠-1, which is positive iff β>0 iff ω>mΩ
    (γ>0, ω>0).
    """
    gamma = 0.7
    m = 1
    rows = []
    # The reflection (1-beta)/(1+beta) solves psi' = +i gamma (omega - m Omega) psi,
    # not the minus-i condition. beta in (-1, 0) is the amplifying row with R>1.
    for omega, Omega in [(1.2, 0.4), (0.5, 0.4), (0.4, 0.4), (0.5, 0.8), (0.3, 1.0), (2.0, 0.2)]:
        beta = gamma * (omega - m * Omega) / omega
        R = (1 - beta) / (1 + beta)
        absorbed = 1 - R * R
        closed = 4 * beta / (1 + beta) ** 2
        if abs(absorbed - closed) > 1e-12:
            FAIL.append("algebra")
        superradiant = omega < m * Omega
        if superradiant and not (absorbed < 0 and abs(R) > 1):
            FAIL.append(f"expected amplification {omega, Omega, R, absorbed}")
        if (not superradiant) and omega != m * Omega and not (absorbed > 0 and abs(R) < 1):
            FAIL.append(f"expected absorption {omega, Omega, R, absorbed}")
        if abs(omega - m * Omega) < 1e-15 and abs(absorbed) > 1e-12:
            FAIL.append("threshold not dark")
        rows.append({"omega": omega, "mOmega": m * Omega, "R": R, "absorbed_fraction": absorbed,
                     "superradiant": superradiant})
    return rows


def main():
    result = {
        "status": "candidate",
        "adopts": False,
        "derrick": check_derrick(),
        "vortex": check_vortex(),
        "linear_shadow_peak": check_shadow_illumination_peak(),
        "zeldovich": check_zeldovich(),
        "failures": FAIL,
    }
    with open(os.path.join(OUT, "track3_results.json"), "w") as f:
        json.dump(result, f, indent=2)
    print(json.dumps({"failures": FAIL, "derrick": result["derrick"], "vortex": result["vortex"],
                      "peak": result["linear_shadow_peak"], "zeldovich": result["zeldovich"]},
                     indent=2))
    if FAIL:
        sys.exit(1)


if __name__ == "__main__":
    main()
