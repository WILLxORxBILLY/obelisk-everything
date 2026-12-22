#!/usr/bin/env python3
"""Track 2. Epstein reflection, Stokes split, feedback sign, hysteresis contrast.

Candidate constitutive laws are named as such. Adopts nothing.
"""
import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common_num import angular_weights, apply_weights, kernel_vector, norm, places  # noqa: E402

OUT = os.path.dirname(os.path.abspath(__file__))
FAIL = []


def epstein_R(k1, k2, L):
    """Amplitude-magnitude reflection for the tanh layer of thickness L.
    |R| = |sinh(pi L (k1-k2)) / sinh(pi L (k1+k2))|.
    """
    a = math.pi * L * (k1 - k2)
    b = math.pi * L * (k1 + k2)
    return abs(math.sinh(a) / math.sinh(b))


def dRdk1_closed(k1, k2, L):
    """Derivative of r = sinh(u δ)/sinh(u σ), u=pi L, then ρ=r^2.
    ∂r/∂k1 = u sinh(2 u k2) / sinh(u σ)^2 > 0 when k1>k2>0, L>0.
    ∂ρ/∂k1 = 2 r ∂r/∂k1.
    """
    u = math.pi * L
    delta = k1 - k2
    sigma = k1 + k2
    r = math.sinh(u * delta) / math.sinh(u * sigma)
    dr = u * math.sinh(2 * u * k2) / (math.sinh(u * sigma) ** 2)
    return 2 * r * dr, dr


def check_sign():
    rows = []
    for k1, k2, L in [(1.4, 1.0, 0.3), (2.0, 0.5, 0.8), (1.1, 1.0, 2.0), (3.0, 2.5, 0.05)]:
        deriv, dr = dRdk1_closed(k1, k2, L)
        if not (dr > 0 and deriv > 0):
            FAIL.append(f"sign {k1,k2,L} {deriv}")
        # finite difference on ρ = R^2
        eps = 1e-6
        rho = epstein_R(k1, k2, L) ** 2
        rho2 = epstein_R(k1 + eps, k2, L) ** 2
        fd = (rho2 - rho) / eps
        if abs(fd - deriv) / max(deriv, 1e-12) > 1e-4:
            FAIL.append(f"fd mismatch {fd} {deriv}")
        # opposite direction: raising the lower wavenumber toward a match lowers R
        if k1 > k2:
            deriv_low, _ = dRdk1_closed(k2, k1, L)  # swap: now first arg is the smaller one
            # function uses signed sinh; epstein_R takes abs so magnitude falls as k_small increases
            mag = epstein_R(k2, k1, L)
            mag2 = epstein_R(k2 + 1e-4, k1, L)
            if not (mag2 < mag):
                FAIL.append("mismatch-reducing shift did not lower |R|")
        rows.append({"k1": k1, "k2": k2, "L": L, "R": epstein_R(k1, k2, L), "dR2_dk1": deriv})
    # sharp-layer limit
    k1, k2 = 1.7, 0.9
    sharp = epstein_R(k1, k2, 1e-4)
    fresnel = abs(k1 - k2) / abs(k1 + k2)
    if abs(sharp - fresnel) > 1e-3:
        FAIL.append(f"sharp limit {sharp} {fresnel}")
    # gradual layer reflects less
    if not (epstein_R(k1, k2, 2.0) < epstein_R(k1, k2, 0.2) < fresnel + 1e-6):
        FAIL.append("thicker layer did not reflect less")
    return {"samples": rows, "sharp": sharp, "fresnel": fresnel}


def k2_profile(z, k1, k2, L):
    t = math.tanh(z / (2 * L))
    return 0.5 * (k1 * k1 + k2 * k2) + 0.5 * (k2 * k2 - k1 * k1) * t


def rk4_helmholtz(k1, k2, L, Z=None, steps=20000):
    if Z is None:
        Z = max(12.0 * L, 6.0)
    h = (2 * Z) / steps
    # integrate from +Z down to -Z so the transmitted wave is the initial datum
    z = Z
    # ψ = exp(i k2 z), ψ' = i k2 exp(i k2 z)
    c, s = math.cos(k2 * z), math.sin(k2 * z)  # real, imag of ψ
    # ψ' = i k2 ψ = i k2 (c+ i s) = i k2 c - k2 s = -k2 s + i k2 c
    pr, pi = -k2 * s, k2 * c

    def deriv(z, cr, ci, pr, pi):
        kk = k2_profile(z, k1, k2, L)
        # ψ'' = -kk ψ
        return pr, pi, -kk * cr, -kk * ci

    for _ in range(steps):
        z_mid = z - 0.5 * h
        z_next = z - h
        k1r, k1i, k1pr, k1pi = deriv(z, c, s, pr, pi)
        c2 = c - 0.5 * h * k1r
        s2 = s - 0.5 * h * k1i
        pr2 = pr - 0.5 * h * k1pr
        pi2 = pi - 0.5 * h * k1pi
        k2r, k2i, k2pr, k2pi = deriv(z_mid, c2, s2, pr2, pi2)
        c3 = c - 0.5 * h * k2r
        s3 = s - 0.5 * h * k2i
        pr3 = pr - 0.5 * h * k2pr
        pi3 = pi - 0.5 * h * k2pi
        k3r, k3i, k3pr, k3pi = deriv(z_mid, c3, s3, pr3, pi3)
        c4 = c - h * k3r
        s4 = s - h * k3i
        pr4 = pr - h * k3pr
        pi4 = pi - h * k3pi
        k4r, k4i, k4pr, k4pi = deriv(z_next, c4, s4, pr4, pi4)
        c -= h * (k1r + 2 * k2r + 2 * k3r + k4r) / 6
        s -= h * (k1i + 2 * k2i + 2 * k3i + k4i) / 6
        pr -= h * (k1pr + 2 * k2pr + 2 * k3pr + k4pr) / 6
        pi -= h * (k1pi + 2 * k2pi + 2 * k3pi + k4pi) / 6
        z = z_next
    # decompose ψ = A e^{i k1 z} + B e^{-i k1 z}
    # A e1 = (ψ + ψ'/(i k1))/2, ψ'/(i k) = -i ψ'/k
    # i = (0,1), 1/i = -i
    # ψ'/(i k) = -i ψ' / k = -i (pr+i pi)/k = (pi - i pr)/k
    zr = z
    er, ei = math.cos(k1 * zr), math.sin(k1 * zr)       # e^{i k1 z}
    fr, fi = math.cos(-k1 * zr), math.sin(-k1 * zr)     # e^{-i k1 z}
    # ψ'/(i k1) real/imag:
    q_r = pi / k1
    q_i = -pr / k1
    sum_r, sum_i = c + q_r, s + q_i
    dif_r, dif_i = c - q_r, s - q_i
    # divide by 2 e^{i k z}: multiply by e^{-i k z}/2
    def div_exp(pr_, pi_, er_, ei_):
        # (p) * conj(e) / |e|^2, |e|=1, conj = (er, -ei)
        return (pr_ * er_ + pi_ * ei_), (pi_ * er_ - pr_ * ei_)
    Ar, Ai = div_exp(sum_r, sum_i, er, -ei)
    Br, Bi = div_exp(dif_r, dif_i, fr, -fi)
    Ar *= 0.5
    Ai *= 0.5
    Br *= 0.5
    Bi *= 0.5
    A2 = Ar * Ar + Ai * Ai
    B2 = Br * Br + Bi * Bi
    R = math.sqrt(B2 / A2)
    # transmitted coefficient is 1 in this normalization, physical T = 1/A
    T = 1.0 / math.sqrt(A2)
    flux_resid = k1 * (A2 - B2) - k2 * 1.0
    # relative to A2: k1(1-|R|^2) - k2 |T|^2 = (k1(A2-B2) - k2)/A2
    return {"R": R, "T": T, "flux_resid_over_A2": flux_resid / A2, "A2": A2}


def check_helmholtz():
    rows = []
    for k1, k2, L, steps in [(1.6, 1.0, 0.35, 24000), (1.4, 0.8, 0.15, 24000)]:
        num = rk4_helmholtz(k1, k2, L, steps=steps)
        ana = epstein_R(k1, k2, L)
        rel = abs(num["R"] - ana) / ana
        if rel > 0.03:
            FAIL.append(f"helmholtz vs epstein {num['R']} {ana} rel {rel}")
        if abs(num["flux_resid_over_A2"]) > 0.03:
            FAIL.append(f"stokes flux {num}")
        rows.append({"k1": k1, "k2": k2, "L": L, "R_num": num["R"], "R_epstein": ana,
                     "rel": rel, "flux_resid": num["flux_resid_over_A2"], "T_num": num["T"]})
    return rows


def check_feedback():
    """Candidate closure, not an approved law:
    k_in(E) = k_out + beta * E, beta>0, so mismatch grows with absorbed work.
    A = alpha * (1 - R(E)^2), T = (1-alpha)*(1-R^2), R_power = R^2.
    dE/dt = A * I - gamma * E.
    """
    k_out = 1.0
    beta = 1.0
    L = 0.02
    alpha = 0.5
    gamma = 0.2
    I = 1.0

    def rho(E):
        return epstein_R(k_out + beta * E, k_out, L) ** 2

    def rhs(E):
        A = alpha * (1.0 - rho(E))
        return A * I - gamma * E

    # rho increases with E
    if not (rho(0.4) > rho(0.0)):
        FAIL.append("rho did not rise with E under mismatch-increasing closure")
    # uniqueness: rhs strictly decreasing, one positive root
    Es = [i * 0.25 for i in range(0, 80)]
    vals = [rhs(E) for E in Es]
    for a, b in zip(vals, vals[1:]):
        if not (b < a):
            FAIL.append("rhs not strictly decreasing")
    if not (vals[0] > 0 and vals[-1] < 0):
        FAIL.append(f"root bracket {vals[0]} {vals[-1]}")
    # bisection
    lo, hi = 0.0, Es[-1]
    for _ in range(60):
        mid = 0.5 * (lo + hi)
        if rhs(mid) > 0:
            lo = mid
        else:
            hi = mid
    E_star = 0.5 * (lo + hi)
    # linear stability: derivative of rhs is -alpha I rho' - gamma < 0
    d_rho = (rho(E_star + 1e-5) - rho(E_star - 1e-5)) / 2e-5
    slope = -alpha * I * d_rho - gamma
    if not (slope < 0 and d_rho > 0):
        FAIL.append(f"stability {slope} {d_rho}")
    # Dynamic sweep: carry E, do not re-solve a state function. The old up/down
    # comparison of a single-valued root was identically zero for any closure.
    def sweep_area(rho_of, T=80.0, dt=0.01, I_lo=0.3, I_hi=1.6):
        E = 0.0
        steps = int(T / dt)
        area = 0.0
        prev_I, prev_E = I_lo, E
        for s in range(steps):
            phase = s / steps
            if phase < 0.5:
                I_now = I_lo + (I_hi - I_lo) * (2 * phase)
            else:
                I_now = I_hi - (I_hi - I_lo) * (2 * (phase - 0.5))
            E += dt * (alpha * (1.0 - rho_of(E)) * I_now - gamma * E)
            if E < 0.0:
                E = 0.0
            area += 0.5 * (E + prev_E) * (I_now - prev_I)
            prev_I, prev_E = I_now, E
        return area

    dyn = sweep_area(rho, T=80.0)
    dyn_slow = sweep_area(rho, T=640.0, dt=0.02)
    # Lag area of a unique branch falls when the sweep slows. A state-function
    # comparison would have given zero at both speeds.
    if not (abs(dyn_slow) < abs(dyn) / 3):
        FAIL.append(f"monotone dynamic area did not fall {dyn} {dyn_slow}")
    # Gap-closing closure: k_in falls toward k_out as E grows. Steep enough
    # to have three roots. No nonconvex on-site potential.
    def rho_close(E):
        return epstein_R(k_out + 30.0 / (1.0 + E ** 8), k_out, L) ** 2
    grid = [i * 0.02 for i in range(0, 200)]
    signs = []
    for E in grid:
        val = alpha * (1.0 - rho_close(E)) * I - gamma * E
        signs.append(1 if val > 0 else -1)
    flips = sum(1 for a, b in zip(signs, signs[1:]) if a != b)
    if flips < 3:
        FAIL.append(f"gap-closing closure did not change sign three times ({flips})")
    dyn_close = sweep_area(rho_close, T=200.0, dt=0.005)
    if abs(dyn_close) < 0.2:
        FAIL.append(f"gap-closing dynamic loop small {dyn_close}")
    no_reflection_root = alpha * I / gamma
    return {"E_star": E_star, "rho_star": rho(E_star), "d_rho": d_rho, "slope": slope,
            "dynamic_loop_T80": dyn, "dynamic_loop_T640": dyn_slow,
            "gap_closing_sign_changes": flips, "gap_closing_dynamic_loop": dyn_close,
            "root_if_rho_were_zero": no_reflection_root,
            "R": rho(E_star), "T": (1 - alpha) * (1 - rho(E_star)),
            "A": alpha * (1 - rho(E_star))}


def check_hysteresis():
    """Same cells, two free energies. The cubic has a loop; the convex quadratic does not,
    on a slow sweep. Memory is the state itself, not an extra register.
    """
    def sweep(cubic, T=400.0, dt=0.02, h_amp=0.6):
        m = 0.0
        steps = int(T / dt)
        hs, ms = [], []
        for s in range(steps):
            # one full up-down of a triangle wave over the window
            phase = s / steps
            if phase < 0.5:
                h = -h_amp + 4 * h_amp * phase
            else:
                h = h_amp - 4 * h_amp * (phase - 0.5)
            if cubic:
                dm = -m ** 3 + m + h
            else:
                dm = -m + h
            m += dt * dm
            hs.append(h)
            ms.append(m)
        # loop area ∮ m dh ≈ sum m * dh
        area = 0.0
        for i in range(1, len(hs)):
            area += 0.5 * (ms[i] + ms[i - 1]) * (hs[i] - hs[i - 1])
        return area, ms[-1]

    area_c, _ = sweep(True, T=400.0)
    area_q, _ = sweep(False, T=400.0)
    area_c_slow, _ = sweep(True, T=1600.0, dt=0.05)
    area_q_slow, _ = sweep(False, T=1600.0, dt=0.05)
    if abs(area_c) < 1.0 or abs(area_c_slow) < 1.0:
        FAIL.append(f"cubic loop collapsed {area_c} {area_c_slow}")
    # convex area is lag and falls when the sweep is slowed; cubic does not
    if not (abs(area_q_slow) < abs(area_q) / 2):
        FAIL.append(f"convex area did not fall {area_q} {area_q_slow}")
    return {"cubic_loop_T400": area_c, "convex_loop_T400": area_q,
            "cubic_loop_T1600": area_c_slow, "convex_loop_T1600": area_q_slow}


def check_projection_sectors():
    """Projection onto the diagonal places along ker(S). It is idempotent.
    It is not the orthogonal projector, and it is not an Ising fusion rule.
    """
    n = 4
    P = len(places(n))
    # Π v = v - sum_{i>j} v_ij * basis_ij
    pls = places(n)
    off = [(i, j) for i, j in pls if i != j]
    bases = [kernel_vector(n, i, j, angular_weights) for i, j in off]
    killed = 0
    kept_energy = 0.0
    # random vector
    v = [math.sin(k + 0.3) for k in range(P)]
    proj = v[:]
    for (i, j), b in zip(off, bases):
        coef = v[pls.index((i, j))]  # pivot is 1
        for t in range(P):
            proj[t] -= coef * b[t]
        killed += 1
    # proj supported on diagonal, and S proj = S v
    Av = apply_weights(v, n, angular_weights)
    Ap = apply_weights(proj, n, angular_weights)
    if norm([a - b for a, b in zip(Av, Ap)]) > 1e-8:
        FAIL.append("projection changed the shadow")
    for i, j in off:
        if abs(proj[pls.index((i, j))]) > 1e-8:
            FAIL.append("projection left an off-diagonal")
    # Π^2 = Π
    proj2 = proj[:]
    for (i, j), b in zip(off, bases):
        coef = proj[pls.index((i, j))]
        for t in range(P):
            proj2[t] -= coef * b[t]
    if norm([a - b for a, b in zip(proj, proj2)]) > 1e-8:
        FAIL.append("not a projection")
    if norm([a - b for a, b in zip(proj, v)]) < 1e-6:
        FAIL.append("projection was the identity")
    # quantum dimension of the Ising duality defect is a separate identity
    if abs(math.sqrt(2) ** 2 - 2.0) > 1e-15:
        FAIL.append("sqrt2")
    kept_energy = sum(x * x for x in proj)
    return {"n": n, "killed_sector_dim": killed, "kept_sector_dim": n,
            "proj_norm2": kept_energy, "ising_dimension_identity": 2.0,
            "note": "killed⊕kept is a linear projection, not the fusion rule D⊗D=1⊕η"}


def main():
    result = {
        "status": "candidate",
        "adopts": False,
        "sign": check_sign(),
        "helmholtz": check_helmholtz(),
        "feedback": check_feedback(),
        "hysteresis": check_hysteresis(),
        "projection": check_projection_sectors(),
        "failures": FAIL,
    }
    with open(os.path.join(OUT, "track2_results.json"), "w") as f:
        json.dump(result, f, indent=2)
    print(json.dumps({"failures": FAIL, "helmholtz": result["helmholtz"],
                      "feedback": result["feedback"], "hysteresis": result["hysteresis"],
                      "projection": result["projection"]}, indent=2))
    if FAIL:
        sys.exit(1)


if __name__ == "__main__":
    main()
