#!/usr/bin/env python3
"""Track 3, Part B (T3b, revised after review): rotational amplification by a turning absorber
(Zel'dovich) and whether it can govern the switch.

Candidate mathematics only; nothing here is adopted theory.
Picture throughout: a scalar field moving like a wave (wave equation, speed 1) outside a round
body that absorbs in its own rest frame and turns at rate Omega about the axis.
"Absorbs" here means heat made in the body's own (turning) frame.
Mode convention: psi = Re[ u(r,t) exp(i m phi) ], monochromatic u = U(r) exp(-i omega t).
Outgoing wave = H^(1)_m(omega r), incoming = H^(2)_m(omega r) (omega > 0).

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track3_partB_rotation.py
Deterministic; standard library, numpy, scipy only.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import time
from math import factorial, pi

import numpy as np
from scipy import special as sp
from scipy.integrate import solve_ivp

T0 = time.time()
RESULTS = []


def report(cid, desc, ok, nums):
    RESULTS.append(bool(ok))
    print(f"[{cid}] {desc}: {'PASS' if ok else 'FAIL'} ({nums})", flush=True)


def neg(cid, desc, confirmed, nums):
    RESULTS.append(bool(confirmed))
    print(f"[{cid}] {desc}: {'CONFIRMED' if confirmed else 'FAIL'} ({nums})", flush=True)


# ----------------------------------------------------------------------------------------------
# Z1, model (i): impedance boundary condition on r = a
#   d psi/dr = beta * (d/dt + Omega d/dphi) psi    (time domain, beta > 0)
#   for the mode:  U'(a) = -i beta (omega - m Omega) U(a)
# ----------------------------------------------------------------------------------------------

def H(m, x):
    return sp.hankel1(m, x), sp.hankel2(m, x), sp.h1vp(m, x), sp.h2vp(m, x)


def R_bc_direct(m, w, Om, beta, a=1.0, sgn=-1.0):
    """Solve k (H2' + R H1') = c (H2 + R H1), c = sgn * i * beta * (w - m Om), directly."""
    x = w * a
    H1, H2, d1, d2 = H(m, x)
    c = sgn * 1j * beta * (w - m * Om)
    k = w
    return -(k * d2 - c * H2) / (k * d1 - c * H1)


def R2_closed(m, w, Om, beta, a=1.0):
    """Closed form from the Wronskian: |R|^2 = (A - 4g/(pi x)) / (A + 4g/(pi x))."""
    x = w * a
    H1 = sp.hankel1(m, x)
    d1 = sp.h1vp(m, x)
    g = beta * (1.0 - m * Om / w)
    A = abs(d1) ** 2 + g ** 2 * abs(H1) ** 2
    return (A - 4 * g / (pi * x)) / (A + 4 * g / (pi * x))


def R2m1_closed(m, w, Om, beta, a=1.0):
    """|R|^2 - 1 = -(8 g/(pi x)) / |H1' + i g H1|^2, the same closed form written without cancellation."""
    x = w * a
    H1 = sp.hankel1(m, x)
    d1 = sp.h1vp(m, x)
    g = beta * (1.0 - m * Om / w)
    return -(8 * g / (pi * x)) / abs(d1 + 1j * g * H1) ** 2


def z1_bc_checks():
    rng = np.random.default_rng(1)
    n = 4000
    ms = rng.integers(0, 6, n)
    ws = rng.uniform(0.05, 8.0, n)
    Oms = rng.uniform(0.0, 6.0, n)
    betas = rng.uniform(0.05, 4.0, n)
    as_ = rng.uniform(0.1, 3.0, n)
    maxdiff = 0.0
    sign_ok = 0
    tested = 0
    flux_max = 0.0
    excluded = 0
    for m, w, Om, b, a in zip(ms, ws, Oms, betas, as_):
        R = R_bc_direct(m, w, Om, b, a)
        r2c = R2_closed(m, w, Om, b, a)
        maxdiff = max(maxdiff, abs(abs(R) ** 2 - r2c) / max(1.0, r2c))
        dlt = w - m * Om
        if abs(R2m1_closed(m, w, Om, b, a)) < 1e-10:
            excluded += 1   # |R|^2 - 1 below what double precision resolves from a direct solve
            continue
        if abs(dlt) > 1e-6:
            tested += 1
            if np.sign(abs(R) ** 2 - 1.0) == np.sign(m * Om - w):
                sign_ok += 1
        # flux identity  1 - |R|^2 = (pi a beta / 2) (w - m Om) |H2(wa) + R H1(wa)|^2
        H1, H2, _, _ = H(m, w * a)
        lhs = 1 - abs(R) ** 2
        rhs = 0.5 * pi * a * b * dlt * abs(H2 + R * H1) ** 2
        if abs(lhs) > 1e-6:
            flux_max = max(flux_max, abs(lhs - rhs) / abs(lhs))
    report("Z1-BC-a", "closed-form |R_m|^2 (Wronskian) equals |R_m|^2 from the direct complex solve, "
           "4000 random (m<=5, omega, Omega, beta, a)", maxdiff < 1e-9, f"max rel diff {maxdiff:.2e}, tol=1e-9")
    report("Z1-BC-b", "sign(|R_m|^2 - 1) from the direct solve = sign(m Omega - omega) for omega > 0, same points "
           "where | |R|^2 - 1 | > 1e-10", sign_ok == tested,
           f"{sign_ok}/{tested} agree; {excluded} points with | |R|^2-1 | < 1e-10 left out (small omega a, high m)")
    # the cancellation-free form agrees with the direct solve where both are resolved, and fixes the sign everywhere
    rng2 = np.random.default_rng(2)
    worst2, sgn_all = 0.0, True
    for _ in range(3000):
        m, w, Om, b, a = int(rng2.integers(0, 6)), rng2.uniform(0.05, 8), rng2.uniform(0, 6), rng2.uniform(0.05, 4), rng2.uniform(0.1, 3)
        d = R2m1_closed(m, w, Om, b, a)
        if abs(w - m * Om) > 1e-9:
            sgn_all &= bool(np.sign(d) == np.sign(m * Om - w))
        if abs(d) > 1e-6:
            worst2 = max(worst2, abs((abs(R_bc_direct(m, w, Om, b, a)) ** 2 - 1) - d) / abs(d))
    report("Z1-BC-b2", "cancellation-free form |R|^2-1 = -(8g/(pi x))/|H1'+i g H1|^2 matches the direct solve "
           "(where |R|^2-1 > 1e-6) and its sign is sign(m Omega - omega) at all 3000 points", worst2 < 1e-8 and sgn_all,
           f"max rel diff {worst2:.1e}, tol=1e-8")
    report("Z1-BC-c", "energy-flux identity 1-|R|^2 = (pi a beta/2)(omega - m Omega)|psi(a)|^2 "
           "(lab-frame power into the body), points with |1-|R|^2| > 1e-6", flux_max < 1e-8, f"max rel diff {flux_max:.2e}, tol=1e-8")
    # threshold exactly at omega = m Omega: total reflection
    r_at = [abs(R_bc_direct(m, m * 1.3, 1.3, 1.0)) ** 2 for m in (1, 2, 3)]
    report("Z1-BC-d", "at omega = m Omega exactly, |R_m|^2 = 1 (m=1,2,3, Omega=1.3, beta=1)",
           max(abs(v - 1) for v in r_at) < 1e-12, f"|R|^2-1 = {[f'{v-1:.1e}' for v in r_at]}, tol=1e-12")
    # m = 0 never amplifies
    vals = [R2_closed(0, w, Om, 1.0) for w in np.linspace(0.1, 6, 40) for Om in (0, 2, 10)]
    report("Z1-BC-e", "m = 0: |R_0|^2 < 1 for every omega > 0 and every Omega (Omega drops out)",
           max(vals) < 1.0, f"max |R_0|^2 = {max(vals):.4f} over 120 points")
    # Nicholson: |H1_m(x)|^2 strictly decreasing => denominators never vanish
    xs = np.linspace(0.02, 30, 20000)
    mono = all(np.all(np.diff(abs(sp.hankel1(m, xs)) ** 2) < 0) for m in range(0, 7))
    report("Z1-BC-f", "|H^(1)_m(x)|^2 strictly decreasing on (0.02,30), m=0..6 (Nicholson; so H1' + i g H1 != 0 "
           "and |R_m| is finite at every real omega > 0)", mono, "20000-point grid each m")
    # NEG: the brief's sign "+i" under exp(i(m phi - omega t)) makes a body at rest emit
    rr = [abs(R_bc_direct(m, w, 0.0, 1.0, sgn=+1.0)) ** 2 for m in (0, 1, 2) for w in (0.5, 1.5, 3.0)]
    neg("Z1-BC-NEG", "the boundary condition U'(a) = +i beta (omega - m Omega) U(a) is absorbing under "
        "exp(i(m phi - omega t)) is false: at Omega = 0 it gives |R|^2 > 1 (it emits); the absorbing sign is -i",
        min(rr) > 1.0, f"min |R|^2 at Omega=0 with +i = {min(rr):.4f} over m=0,1,2, omega=0.5,1.5,3")
    # review note 8: with beta = 1 the "+i" condition is worse than emitting: its reflected share is unbounded in
    # frequency (the denominator H1' - i H1 tends to 0 for large x, since H1' ~ i H1), the signature of an ill-posed
    # boundary condition (the reviewer's time-domain runs blow up faster on finer grids).
    ru = [abs(R_bc_direct(1, x, 0.0, 1.0, sgn=+1.0)) ** 2 for x in (1.0, 10.0, 100.0, 1000.0)]
    neg("Z1-BC-NEG-UNB", "with beta=1 and '+i', the reflected share at rest grows without bound with frequency (about 16 x^2): ill-posed, not merely emitting",
        all(b > 50 * a for a, b in zip(ru[1:], ru[2:])) and ru[-1] > 1e7, "|R_1|^2 at x = 1, 10, 100, 1000: " + ", ".join(f"{v:.3g}" for v in ru))


# ----------------------------------------------------------------------------------------------
# Z1, model (ii): thin damped layer   psi_tt + sigma(r)(psi_t + Omega psi_phi) = Laplacian psi
#   layer on [RW, A_EDGE], hard wall (psi = 0) at RW; sigma smooth, zero for r >= A_EDGE.
# ----------------------------------------------------------------------------------------------
RW, A_EDGE, SIG0 = 0.5, 1.0, 1.0


def sigma(r):
    r = np.asarray(r, dtype=float)
    s = np.where(r <= 0.8, SIG0, SIG0 * np.cos(pi * (r - 0.8) / 0.4) ** 2)
    return np.where(r >= A_EDGE, 0.0, np.where(r < RW, 0.0, s))


def layer_shoot(m, w, Om, rmatch=1.2):
    def f(r, y):
        U, P = y[0], y[1]
        k2 = w * w - m * m / r ** 2 + 1j * float(sigma(r)) * (w - m * Om)
        return [P, -P / r - k2 * U]
    sol = solve_ivp(f, (RW, rmatch), [0j, 1 + 0j], rtol=1e-11, atol=1e-13, method="DOP853",
                    dense_output=True)
    U, P = sol.y[0, -1], sol.y[1, -1]
    x = w * rmatch
    H1, H2, d1, d2 = H(m, x)
    p = P / (w * U)
    R = (d2 - p * H2) / (p * H1 - d1)
    c = U / (H2 + R * H1)
    return R, sol, c


def layer_flux_identity(m, w, Om):
    R, sol, c = layer_shoot(m, w, Om)
    rr = np.linspace(RW, A_EDGE, 4001)
    Uv = sol.sol(rr)[0] / c
    integ = np.trapezoid(sigma(rr) * abs(Uv) ** 2 * rr, rr)
    return 1 - abs(R) ** 2, 0.5 * pi * (w - m * Om) * integ, R


def z1_layer_freq_checks():
    cases = []
    worst = 0.0
    sign_ok = True
    for m, Om in ((0, 3.0), (1, 1.5), (1, 6.0), (2, 0.75), (2, 3.0)):
        for w in (1.0, 2.5, 3.0, 3.5, 5.0):
            lhs, rhs, R = layer_flux_identity(m, w, Om)
            worst = max(worst, abs(lhs - rhs) / max(abs(lhs), 1e-3))
            d = w - m * Om
            if abs(d) > 1e-9 and np.sign(abs(R) ** 2 - 1) != np.sign(-d):
                sign_ok = False
            cases.append((m, Om, w, abs(R) ** 2))
    report("Z1-L-a", "damped layer, frequency domain: 1-|R|^2 = (pi/2)(omega - m Omega) * integral sigma |U|^2 r dr "
           "(ODE shooting, 25 cases)", worst < 1e-4, f"max rel diff {worst:.2e}, tol=1e-4 (trapezoid on 4001 pts)")
    report("Z1-L-b", "damped layer: sign(|R|^2-1) = sign(m Omega - omega) for m=0,1,2 on both sides of threshold",
           sign_ok, "; ".join(f"m{m} Om{Om} w{w}:{r2:.3f}" for m, Om, w, r2 in cases if w == 3.0))
    return cases


# ---------------------------- time-domain radial solver, damped layer ---------------------------

def td_layer(m, Om, h, w0=3.0, rc=50.0, wid=6.0, rp=25.0, Rout=100.0, T=100.0, cfl=0.5):
    r = RW + h * np.arange(int(round((Rout - RW) / h)) + 1)
    N = len(r) - 1
    sg = sigma(r)
    rph = 0.5 * (r[1:] + r[:-1])
    s = r - rc
    G = np.exp(-(s / wid) ** 2) * np.exp(-1j * w0 * s)
    dG = (-2 * s / wid ** 2 - 1j * w0) * G
    u = G / np.sqrt(r)
    v = (dG / np.sqrt(r))  # incoming: u = G(r + t - rc)/sqrt(r)  =>  u_t = G'/sqrt(r)
    u[0] = u[-1] = 0
    v[0] = v[-1] = 0
    imO = 1j * m * Om
    m2 = m * m
    ri = r[1:-1]

    def acc(u, v):
        a = np.zeros_like(u)
        a[1:-1] = ((u[2:] - 2 * u[1:-1] + u[:-2]) / h ** 2 + (u[2:] - u[:-2]) / (2 * h * ri)
                   - m2 * u[1:-1] / ri ** 2 - sg[1:-1] * (v[1:-1] + imO * u[1:-1]))
        return a

    def energy(u, v):
        ur = (u[1:] - u[:-1]) / h
        um = 0.5 * (u[1:] + u[:-1])
        vm = 0.5 * (v[1:] + v[:-1])
        E = 0.5 * pi * h * np.sum((abs(vm) ** 2 + abs(ur) ** 2 + m2 * abs(um) ** 2 / rph ** 2) * rph)
        L = -pi * m * h * np.sum(np.imag(v * np.conj(u)) * r)
        Q = pi * h * np.sum(sg * abs(v + imO * u) ** 2 * r)
        Plab = pi * h * np.sum(sg * np.real(np.conj(v) * (v + imO * u)) * r)
        return E, L, Q, Plab

    dt = cfl * h
    nst = int(round(T / dt))
    jp = int(round((rp - RW) / h))
    probe = np.empty(nst + 1, complex)
    probe[0] = u[jp]
    E0, L0, Q0, P0 = energy(u, v)
    Qint = 0.0
    Pint = 0.0
    Qprev, Pprev = Q0, P0
    for n in range(nst):
        k1u, k1v = v, acc(u, v)
        k2u, k2v = v + 0.5 * dt * k1v, acc(u + 0.5 * dt * k1u, v + 0.5 * dt * k1v)
        k3u, k3v = v + 0.5 * dt * k2v, acc(u + 0.5 * dt * k2u, v + 0.5 * dt * k2v)
        k4u, k4v = v + dt * k3v, acc(u + dt * k3u, v + dt * k3v)
        u = u + dt / 6 * (k1u + 2 * k2u + 2 * k3u + k4u)
        v = v + dt / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
        probe[n + 1] = u[jp]
        if True:
            E, L, Q, P = energy(u, v) if (n % 1 == 0) else (None,) * 4
            Qint += 0.5 * dt * (Q + Qprev)
            Pint += 0.5 * dt * (P + Pprev)
            Qprev, Pprev = Q, P
    E1, L1, _, _ = energy(u, v)
    t = dt * np.arange(nst + 1)
    return dict(t=t, probe=probe, E0=E0, L0=L0, E1=E1, L1=L1, Qint=Qint, Pint=Pint, dt=dt)


def spectrum(t, s, ws):
    dt = t[1] - t[0]
    return np.array([np.sum(s * np.exp(1j * w * t)) * dt for w in ws])


def z1z2_time_domain():
    tsplit = 49.0
    ws_band = np.linspace(2.75, 3.25, 11)
    ws_all = np.linspace(0.8, 5.2, 221)
    out = {}
    runs = [(0, 3.0), (1, 1.5), (1, 6.0), (2, 0.75), (2, 3.0)]
    for (m, Om) in runs:
        for h in ((0.04, 0.02) if (m, Om) == (2, 3.0) else (0.02,)):
            d = td_layer(m, Om, h)
            t, s = d["t"], d["probe"]
            s1 = np.where(t < tsplit, s, 0)
            s2 = np.where(t >= tsplit, s, 0)
            S1, S2 = spectrum(t, s1, ws_band), spectrum(t, s2, ws_band)
            Rth = np.array([abs(layer_shoot(m, w, Om)[0]) ** 2 for w in ws_band])
            ratio = abs(S2) ** 2 / abs(S1) ** 2
            err = np.max(abs(ratio - Rth) / Rth)
            A1, A2 = spectrum(t, s1, ws_all), spectrum(t, s2, ws_all)
            Rall = np.array([abs(layer_shoot(m, w, Om)[0]) ** 2 for w in ws_all])
            wt = ws_all ** 2 * abs(A1) ** 2
            pred = np.trapezoid(Rall * wt, ws_all) / np.trapezoid(wt, ws_all)
            probe_ratio = np.trapezoid(ws_all ** 2 * abs(A2) ** 2, ws_all) / np.trapezoid(wt, ws_all)
            Lpred = m * np.trapezoid(ws_all * abs(A1) ** 2, ws_all) / np.trapezoid(wt, ws_all)
            out[(m, Om, h)] = dict(err=err, ratio_mid=ratio[5], Rth_mid=Rth[5], Eratio=d["E1"] / d["E0"],
                                   pred=pred, probe_ratio=probe_ratio,
                                   budget=(d["E1"] - d["E0"] - Om * (d["L1"] - d["L0"]) + d["Qint"]) / d["E0"],
                                   LE=d["L0"] / d["E0"], Lpred=Lpred, Qint=d["Qint"] / d["E0"],
                                   Pint=d["Pint"] / d["E0"], edge=max(abs(s[np.argmin(abs(t - tsplit))]), 0) /
                                   np.max(abs(s)))
    # --- Z1 time-domain checks
    hi = out[(2, 3.0, 0.02)]
    lo = out[(2, 3.0, 0.04)]
    report("Z1-TD-a", "time-domain damped layer, m=2 Omega=3 (amplifying): per-frequency |out/in|^2 at r=25 "
           "matches |R(omega)|^2 from ODE shooting, omega in [2.75,3.25]", hi["err"] < 1e-2,
           f"max rel err {hi['err']:.2e} at h=0.02, tol=1e-2; |out/in|^2={hi['ratio_mid']:.4f} vs "
           f"|R|^2={hi['Rth_mid']:.4f} at omega=3")
    report("Z1-TD-b", "convergence of Z1-TD-a under refinement h=0.04 -> 0.02 (second-order scheme: error "
           "should fall by about 4)", hi["err"] < lo["err"] / 2.5,
           f"err h=0.04 {lo['err']:.2e}, h=0.02 {hi['err']:.2e}, ratio {lo['err']/hi['err']:.2f}, need > 2.5")
    for (m, Om) in runs:
        o = out[(m, Om, 0.02)]
        amp = m * Om > 3.0
        sides = "amplifying (m Omega > omega0)" if amp else "absorbing (m Omega < omega0)"
        ok = (o["Eratio"] > 1.0) == amp and abs(o["Eratio"] - o["pred"]) / o["pred"] < 1e-2 and o["err"] < 1e-2
        report(f"Z1-TD-m{m}-Om{Om}", f"wave packet energy out/in, m={m}, Omega={Om}, omega0=3: {sides}; equals the "
               f"spectrally weighted |R|^2; per-frequency ratio matches", ok,
               f"E_out/E_in={o['Eratio']:.4f}, weighted |R|^2={o['pred']:.4f}, probe-flux ratio={o['probe_ratio']:.4f},"
               f" per-freq err {o['err']:.1e}, tol=1e-2")
    # --- Z2 time-domain budget
    worst = max(abs(out[(m, Om, 0.02)]["budget"]) for (m, Om) in runs)
    report("Z2-TD-a", "budget dE = Omega dL - (heat in the body's frame) over the whole run, 5 runs, h=0.02",
           worst < 2e-3, f"max |residual|/E_in = {worst:.2e}, tol=2e-3")
    report("Z2-TD-b", "budget residual converges under refinement (m=2, Omega=3)",
           abs(hi["budget"]) < abs(lo["budget"]) / 2.5 or abs(hi["budget"]) < 1e-6,
           f"h=0.04 {lo['budget']:.2e}, h=0.02 {hi['budget']:.2e}")
    worstLE = max(abs(out[(m, Om, 0.02)]["LE"] - out[(m, Om, 0.02)]["Lpred"]) /
                  max(out[(m, Om, 0.02)]["Lpred"], 1e-12) for (m, Om) in runs if m > 0)
    l0 = out[(0, 3.0, 0.02)]["LE"]
    report("Z2-TD-c", "angular momentum / energy of the incoming packet = m * <1/omega> (energy-weighted), "
           "about m/omega0; zero for m = 0", worstLE < 1e-2 and abs(l0) < 1e-12,
           "; ".join(f"m{m}: L/E={out[(m, Om, 0.02)]['LE']:.4f} pred {out[(m, Om, 0.02)]['Lpred']:.4f}"
                     for (m, Om) in runs) + ", tol=1e-2")
    amp_runs = [(m, Om) for (m, Om) in runs if m * Om > 3]
    ok = all(out[(m, Om, 0.02)]["Qint"] > 0 and out[(m, Om, 0.02)]["Pint"] < 0 for (m, Om) in amp_runs) and \
        all(out[(m, Om, 0.02)]["Pint"] > 0 for (m, Om) in runs if m * Om < 3)
    report("Z2-TD-d", "in amplifying runs the body still heats in its own frame (integral Q > 0) while the lab-frame "
           "power into the body is negative (the wave gains); in absorbing runs the lab-frame power is positive", ok,
           "; ".join(f"m{m} Om{Om}: heat {out[(m, Om, 0.02)]['Qint']:.3f}, lab {out[(m, Om, 0.02)]['Pint']:.3f}"
                     for (m, Om) in runs) + " (in units of E_in)")
    report("Z1-TD-c", "time windows separate: probe signal at the split time is small relative to its peak",
           max(o["edge"] for o in out.values()) < 1e-3, f"max edge/peak {max(o['edge'] for o in out.values()):.1e}")
    return out


# ----------------------------------------------------------------------------------------------
# Z3: cavity between the turning body (impedance BC at a) and a partial reflector at b
#   at b:  psi_r = -eta psi_t   (eta = 1 is a locally matched absorber; eta -> 0 a hard reflector)
# ----------------------------------------------------------------------------------------------
A_IN, B_OUT, BETA = 1.0, 6.0, 1.0


def Dchar(w, m, Om, eta, a=A_IN, b=B_OUT, beta=BETA):
    g = beta * (1.0 - m * Om / w)
    xa, xb = w * a, w * b
    H1a, H2a, d1a, d2a = H(m, xa)
    H1b, H2b, d1b, d2b = H(m, xb)
    return (d1a + 1j * g * H1a) * (d2b - 1j * eta * H2b) - (d2a + 1j * g * H2a) * (d1b - 1j * eta * H1b)


def round_trip(w, m, Om, eta, a=A_IN, b=B_OUT, beta=BETA):
    g = beta * (1.0 - m * Om / w)
    H1a, H2a, d1a, d2a = H(m, w * a)
    H1b, H2b, d1b, d2b = H(m, w * b)
    R = -(d2a + 1j * g * H2a) / (d1a + 1j * g * H1a)
    rho = -(d1b - 1j * eta * H1b) / (d2b - 1j * eta * H2b)
    return R, rho


def find_roots(m, Om, eta, wr=(0.15, 9.0), nre=70):
    roots = []
    for x0 in np.linspace(wr[0], wr[1], nre):
        for y0 in (0.0, -0.3):
            z0, z1 = complex(x0, y0), complex(x0 + 0.01, y0 + 0.005)
            f0, f1 = Dchar(z0, m, Om, eta), Dchar(z1, m, Om, eta)
            ok = False
            for _ in range(80):
                if f1 == f0:
                    break
                z2 = z1 - f1 * (z1 - z0) / (f1 - f0)
                if not np.isfinite(z2) or z2.real <= 0.05 or z2.imag < -3 or z2.imag > 3:
                    break
                z0, f0, z1 = z1, f1, z2
                f1 = Dchar(z1, m, Om, eta)
                if abs(z1 - z0) < 1e-13:
                    ok = True
                    break
            if ok and all(abs(z1 - q) > 1e-7 for q in roots):
                roots.append(z1)
    return sorted(roots, key=lambda z: -z.imag)


def top_root(m, Om, eta):
    rts = find_roots(m, Om, eta)
    return rts[0], rts


def td_cavity(m, Om0, eta, h=0.02, T=150.0, cfl=0.4, inertia=None, amp=1.0, seed=3, ring_r=None):
    """Time domain on [a,b]; u_r(a) = beta (u_t + i m Omega u), u_r(b) = -eta u_t (ghost points).
    If inertia is given, the rotor obeys I dOmega/dt = -tau_on_wave."""
    a, b, beta = A_IN, B_OUT, BETA
    r = a + h * np.arange(int(round((b - a) / h)) + 1)
    rng = np.random.default_rng(seed)
    c = rng.normal(size=6) + 1j * rng.normal(size=6)
    xi = (r - a) / (b - a)
    u = amp * sum(c[j] * np.sin((j + 1) * pi * xi) * np.exp(-((xi - 0.5) / 0.3) ** 2) for j in range(6))
    v = np.zeros_like(u)
    m2 = m * m
    Om = Om0

    def acc(u, v, Om):
        gl = u[1] - 2 * h * beta * (v[0] + 1j * m * Om * u[0])
        gr = u[-2] - 2 * h * eta * v[-1]
        ue = np.concatenate(([gl], u, [gr]))
        return (ue[2:] - 2 * ue[1:-1] + ue[:-2]) / h ** 2 + (ue[2:] - ue[:-2]) / (2 * h * r) - m2 * u / r ** 2

    def torque(u, v, Om):
        return pi * a * beta * m * (np.imag(v[0] * np.conj(u[0])) + m * Om * abs(u[0]) ** 2)

    def norm(u, v):
        ur = np.gradient(u, h)
        return 0.5 * pi * np.trapezoid((abs(v) ** 2 + abs(ur) ** 2 + m2 * abs(u) ** 2 / r ** 2) * r, r)

    dt = cfl * h
    nst = int(round(T / dt))
    rec_every = max(1, int(round(0.5 / dt)))
    ts, Es, Oms, rings = [], [], [], []
    jr = None if ring_r is None else int(round((ring_r - a) / h))
    for n in range(nst + 1):
        if n % rec_every == 0:
            ts.append(n * dt)
            Es.append(norm(u, v))
            Oms.append(Om)
            if jr is not None:
                rings.append(ring_total_sq(u[jr], m))
        if n == nst:
            break
        if inertia is None:
            k1u, k1v = v, acc(u, v, Om)
            k2u, k2v = v + 0.5 * dt * k1v, acc(u + 0.5 * dt * k1u, v + 0.5 * dt * k1v, Om)
            k3u, k3v = v + 0.5 * dt * k2v, acc(u + 0.5 * dt * k2u, v + 0.5 * dt * k2v, Om)
            k4u, k4v = v + dt * k3v, acc(u + dt * k3u, v + dt * k3v, Om)
            u = u + dt / 6 * (k1u + 2 * k2u + 2 * k3u + k4u)
            v = v + dt / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
        else:
            def F(u, v, Om):
                return v, acc(u, v, Om), -torque(u, v, Om) / inertia
            k1 = F(u, v, Om)
            k2 = F(u + 0.5 * dt * k1[0], v + 0.5 * dt * k1[1], Om + 0.5 * dt * k1[2])
            k3 = F(u + 0.5 * dt * k2[0], v + 0.5 * dt * k2[1], Om + 0.5 * dt * k2[2])
            k4 = F(u + dt * k3[0], v + dt * k3[1], Om + dt * k3[2])
            u = u + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
            v = v + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
            Om = Om + dt / 6 * (k1[2] + 2 * k2[2] + 2 * k3[2] + k4[2])
    if jr is not None:
        return np.array(ts), np.array(Es), np.array(Oms), np.array(rings)
    return np.array(ts), np.array(Es), np.array(Oms)


def ring_total_sq(c, m, nphi=64):
    """total of psi^2 round one ring, psi = Re[c e^(i m phi)], summed on nphi points (times 2 pi / nphi): a
    non-negative amount counted all the way round the axis, quadratic in the field"""
    phi = 2 * pi * np.arange(nphi) / nphi
    return float(np.sum(np.real(c * np.exp(1j * m * phi)) ** 2) * 2 * pi / nphi)


def growth_rate(ts, Es, frac=0.5):
    sel = ts >= ts[-1] * frac
    p = np.polyfit(ts[sel], np.log(Es[sel]), 1)
    return 0.5 * p[0]


def z3_checks():
    eta = 0.2
    info = {}
    # (a) passive: Omega = 0
    worst = -1e9
    for m in (0, 1, 2):
        top, rts = top_root(m, 0.0, eta)
        worst = max(worst, top.imag)
    report("Z3-a", "Omega = 0 (body at rest), m=0,1,2, eta=0.2: every cavity frequency found has Im omega < 0",
           worst < 0, f"largest Im omega = {worst:.4f}")
    # (b) m = 0: Omega drops out
    t0, _ = top_root(0, 0.0, eta)
    t5, _ = top_root(0, 5.0, eta)
    report("Z3-b", "m = 0: the cavity frequencies do not depend on Omega (top root at Omega=0 and Omega=5)",
           abs(t0 - t5) < 1e-10 and t0.imag < 0, f"{t0:.6f} vs {t5:.6f}")
    # (c) onset by bisection, m = 1 and m = 2
    for m in (1, 2):
        lo, hi = 0.0, 4.0 / m
        while top_root(m, hi, eta)[0].imag <= 0:
            hi *= 1.5
        for _ in range(40):
            mid = 0.5 * (lo + hi)
            if top_root(m, mid, eta)[0].imag > 0:
                hi = mid
            else:
                lo = mid
        Oc = 0.5 * (lo + hi)
        wc = top_root(m, Oc, eta)[0]
        R, rho = round_trip(wc.real, m, Oc, eta)
        info[m] = (Oc, wc)
        ph = np.angle(R * rho)
        report(f"Z3-c-m{m}", f"onset for m={m}, eta=0.2: at the critical rotation the growing cavity frequency is real, "
               f"lies below m Omega_c, and there |R_m| |rho_b| = 1 with the phase of R_m rho_b a multiple of 2 pi",
               abs(wc.imag) < 1e-8 and wc.real < m * Oc and abs(abs(R * rho) - 1) < 1e-6 and abs(ph) < 1e-6,
               f"Omega_c={Oc:.6f}, omega_c={wc.real:.6f}, m Omega_c={m*Oc:.4f}, |R|={abs(R):.4f}, "
               f"|rho|={abs(rho):.4f}, |R rho|-1={abs(R*rho)-1:.1e}, phase={ph:.1e}")
        # |rho_b| < 1 closed form (same Wronskian identity) and |R|>1 needed
    # (d) time-domain growth rate vs characteristic equation, above onset, with convergence
    m = 1
    Oc, wc = info[1]
    Om = 1.25 * Oc
    top, _ = top_root(m, Om, eta)
    rates = {}
    for h in (0.04, 0.02):
        ts, Es, _ = td_cavity(m, Om, eta, h=h, T=150.0)
        rates[h] = growth_rate(ts, Es)
    e1 = abs(rates[0.04] - top.imag) / abs(top.imag)
    e2 = abs(rates[0.02] - top.imag) / abs(top.imag)
    report("Z3-d", "time-domain cavity (m=1, Omega=1.25 Omega_c): growth rate equals Im omega of the top root of "
           "the characteristic equation", e2 < 2e-2 and top.imag > 0,
           f"Im omega={top.imag:.5f}, td h=0.04 {rates[0.04]:.5f}, h=0.02 {rates[0.02]:.5f}, rel err {e2:.1e}, tol=2e-2")
    report("Z3-d-conv", "growth-rate error falls under refinement h=0.04 -> 0.02", e2 < e1 or e2 < 2e-3,
           f"rel err {e1:.2e} -> {e2:.2e}")
    # (e) below / above onset in time domain
    ts, Es, _ = td_cavity(m, 0.95 * Oc, eta, h=0.04, T=200.0)
    rb = growth_rate(ts, Es)
    ts, Es, _ = td_cavity(m, 1.05 * Oc, eta, h=0.04, T=200.0)
    ra = growth_rate(ts, Es)
    tb = top_root(m, 0.95 * Oc, eta)[0].imag
    ta = top_root(m, 1.05 * Oc, eta)[0].imag
    report("Z3-e", "time domain, m=1: decays at 0.95 Omega_c and grows at 1.05 Omega_c (onset seen without the "
           "characteristic equation)", rb < 0 < ra, f"rates {rb:.5f} (root {tb:.5f}), {ra:.5f} (root {ta:.5f})")
    # (f) more return lowers the onset
    ocs = []
    for et in (0.5, 0.2, 0.1, 0.05):
        lo, hi = 0.0, 8.0
        for _ in range(30):
            mid = 0.5 * (lo + hi)
            if top_root(1, mid, et)[0].imag > 0:
                hi = mid
            else:
                lo = mid
        ocs.append(0.5 * (lo + hi))
    report("Z3-f", "m=1: the onset rotation falls as the reflector returns more (eta = 0.5, 0.2, 0.1, 0.05); "
           "onset surface speed Omega_c a compared with the wave speed 1 (the slow-rotation reading of 'its own frame' "
           "needs it well below 1)", ocs[0] > ocs[1] > ocs[2] > ocs[3],
           f"Omega_c a = {ocs[0]:.4f}, {ocs[1]:.4f}, {ocs[2]:.4f}, {ocs[3]:.4f} (a = 1): above the wave speed for "
           f"eta >= 0.2, below it for eta <= 0.1")
    # (g) rotor with finite inertia: spin-down stops the growth
    Om0 = 1.3 * Oc
    ts, Es, Oms = td_cavity(1, Om0, eta, h=0.04, T=900.0, inertia=50.0, amp=1e-3)
    imax = int(np.argmax(Es))
    Ofin = Oms[-1]
    late_decay = Es[-1] < 0.5 * Es[imax]
    pk = Oms[imax] / Oc - 1
    ok = (abs(pk) < 2e-2 and Ofin < Oc and Ofin > wc.real and late_decay and np.max(np.diff(Oms)) < 1e-6
          and Es[imax] > 1e3 * Es[0])
    report("Z3-g", "ONE run, a free rotor of finite inertia with nothing driving its spin (I=50, m=1, start 1.3 Omega_c, "
           "small seed; a driven rotation was not studied): the wave grows, the rotor "
           "spins down, the wave energy peaks when the rotation passes Omega_c, then decays; the rotation ends between "
           "omega_c and Omega_c; no lasting lit state in this one run", ok,
           f"Omega: {Om0:.4f} -> {Ofin:.4f} (omega_c={wc.real:.4f}, Omega_c={Oc:.4f}); Omega at the energy peak / "
           f"Omega_c - 1 = {pk:.1e} (tol 2e-2); E: start {Es[0]:.2e}, peak {Es[imax]:.2e} at t={ts[imax]:.0f}, "
           f"end {Es[-1]:.2e}; largest rise of Omega in a record step {np.max(np.diff(Oms)):.1e}")
    return info


# ----------------------------------------------------------------------------------------------
# Z4: the cone as a stack of discs of radius a(h) = 1 - h; small-argument behaviour near A
# ----------------------------------------------------------------------------------------------

def z4_checks():
    beta = 1.0
    errs = []
    for m in (0, 1, 2, 3):
        w, Om = 1.0, 3.0  # m Omega > omega for m >= 1
        g = beta * (1 - m * Om / w)
        res = []
        for x in ((1e-2, 1e-3) if m else (1e-3, 1e-5)):
            val = R2m1_closed(m, w, Om, beta, a=x / w)
            lead = -2 * pi * g * x if m == 0 else -8 * pi * g * x ** (2 * m + 1) / (factorial(m) ** 2 * 4 ** m)
            res.append(val / lead - 1)
        errs.append((m, res))
    # review finding 3: for m = 0 the correction is about -pi x, so at x = 1e-3 a 0.5% wrong constant hid under the
    # tolerance. m = 0 is now tested at x = 1e-5 with tol 1e-3, and the size of its O(x) correction is checked too.
    ok = all(abs(r[1]) < 1e-2 and abs(r[1]) < abs(r[0]) for m, r in errs if m) and abs(errs[0][1][1]) < 1e-3 \
        and 0.9 < errs[0][1][1] / (-pi * 1e-5) < 1.1
    report("Z4-a", "near A (disc radius -> 0): |R_m|^2 - 1 -> -2 pi g x (m=0), -8 pi g x^(2m+1)/((m!)^2 4^m) (m>=1), "
           "x = omega a, g = beta(1 - m Omega/omega)", ok,
           "; ".join((f"m{m}: rel err {abs(r[0]):.1e} (x=1e-2), {abs(r[1]):.1e} (x=1e-3)" if m else
                      f"m0: rel err {abs(r[0]):.1e} (x=1e-3), {abs(r[1]):.1e} (x=1e-5), correction/(-pi x) = {r[1] / (-pi * 1e-5):.3f}")
                     for m, r in errs) + ", tol: m>=1 1e-2 and falling; m=0 1e-3 at x=1e-5 and correction -pi x within 10%")
    # Z4.1 is a corollary of Z1.3 (the sign does not depend on a). Review finding 4: the first check tested the closed
    # form against its own sign; it now uses the direct complex solve at each height.
    hs = np.linspace(0.0, 0.999, 300)
    okh = True; nres = 0; nunres = 0
    for m, w, Om in ((1, 1.0, 2.0), (2, 3.0, 1.0), (2, 1.0, 1.0), (3, 2.0, 1.0)):
        for hh in hs:
            d = abs(R_bc_direct(m, w, Om, beta, a=1 - hh)) ** 2 - 1
            if abs(d) < 1e-10:
                nunres += 1; continue
            nres += 1
            okh &= bool(np.sign(d) == np.sign(m * Om - w))
    report("Z4-b", "stack of discs (corollary of Z1.3), Omega the same at every height: by the direct solve, a mode (m, omega) is amplified at every height or "
           "at none (sign fixed by m Omega - omega), 300 heights, 4 modes", okh and nres > 900,
           f"{nres} resolved heights agree; {nunres} with | |R|^2-1 | < 1e-10 (near A, high m) not resolvable in double precision")
    # size of the effect vs surface speed Omega*a (illustration, checked numbers)
    def best_gain(m, V):
        # a = 1, Omega = V; maximise |R|^2 - 1 over 0 < omega < m Omega (golden-section on a fine grid then refine)
        ws = np.linspace(1e-4, 1 - 1e-4, 4000) * m * V
        vals = np.array([R2m1_closed(m, w, V, beta, a=1.0) for w in ws])
        return vals.max()

    def lead_gain(m, V):
        xs = 2 * m * m * V / (2 * m + 1)
        return 8 * pi * beta * (m * V - xs) * xs ** (2 * m) / (factorial(m) ** 2 * 4 ** m)

    rows = []
    ok = True
    for m, Vs in ((1, (0.1, 0.03)), (2, (0.1, 0.03))):
        e = [abs(best_gain(m, V) / lead_gain(m, V) - 1) for V in Vs]
        rows.append(f"m{m}: rel err {e[0]:.1e} (Omega a={Vs[0]}), {e[1]:.1e} (Omega a={Vs[1]})")
        ok &= e[1] < 1e-2 and e[1] < e[0]
    big = [best_gain(1, V) for V in (1.0, 2.0)]
    report("Z4-c", "slow turning: the largest gain over omega < m Omega tends to "
           "8 pi beta (m V - x*) x*^(2m)/((m!)^2 4^m), x* = 2 m^2 V/(2m+1), V = Omega a (so it grows like V^(2m+1)); "
           "for m=1 that is (8 pi/27) beta V^3", ok,
           "; ".join(rows) + f"; tol=1e-2 and falling; for comparison m=1 gains at V=1, 2: {big[0]:.3f}, {big[1]:.3f}")


# ----------------------------------------------------------------------------------------------
# Z5: the trunk's ring encoding is the axisymmetric sector
# ----------------------------------------------------------------------------------------------

def dphi_spectral(f):
    nphi = f.shape[-1]
    return np.real(np.fft.ifft(1j * np.fft.fftfreq(nphi, 1 / nphi) * np.fft.fft(f, axis=-1), axis=-1))


def z5_checks(info):
    rng = np.random.default_rng(7)
    nphi = 64
    phi = 2 * pi * np.arange(nphi) / nphi
    # (i) the body-frame rate of change d/dt + Omega d/dphi, built from the angle derivative used below, acting on a
    # mode Re[U e^(i(m phi - omega t))] gives Re[-i (omega - m Omega) U e^(...)], the factor the whole model uses.
    # This can fail (review mutant 13 replaced d/dphi by d2/dphi2 and passed the first version's identity).
    worst = 0.0
    for m in (1, 2, 3, 5):
        U = complex(rng.normal(), rng.normal()); w, Om, t, dt = 1.7, 0.9, 0.4, 1e-5
        mode = lambda tt: np.real(U * np.exp(1j * (m * phi - w * tt)))
        lhs = (mode(t + dt) - mode(t - dt)) / (2 * dt) + Om * dphi_spectral(mode(t))
        rhs = np.real(-1j * (w - m * Om) * U * np.exp(1j * (m * phi - w * t)))
        worst = max(worst, np.max(abs(lhs - rhs)) / np.max(abs(rhs)))
    report("Z5-OP", "the rotation operator: (d/dt + Omega d/dphi) on a winding-m mode equals the factor -i(omega - m Omega) "
           "used throughout (m = 1, 2, 3, 5)", worst < 1e-7, f"max rel dev {worst:.1e}, tol 1e-7")
    # (ii) identities, labelled as such: they cannot fail unless the arithmetic library is broken
    f = rng.normal(size=(5, nphi))
    ringavg = f.mean(axis=1)
    m0 = np.real(np.fft.fft(f, axis=1)[:, 0]) / nphi
    dphi = dphi_spectral(f)
    ok = np.max(abs(ringavg - m0)) < 1e-12 and np.max(abs(dphi.mean(axis=1))) < 1e-12
    report("Z5-a", "[identity] the ring average of a field keeps exactly its m = 0 part, and the average of Omega d/dphi "
           "round a ring is zero (linear in the field)", ok, f"max |avg d/dphi| = {np.max(abs(dphi.mean(axis=1))):.1e}")
    R0 = [layer_shoot(0, w, 0.0)[0] for w in (1.0, 2.0, 3.0)]
    R5 = [layer_shoot(0, w, 7.0)[0] for w in (1.0, 2.0, 3.0)]
    neg("Z5-NEG", "[identity of the model code] the m = 0 (level round the axis) part of the field reflects the same at "
        "Omega = 0 and Omega = 7 and below one",
        max(abs(x - y) for x, y in zip(R0, R5)) == 0.0 and max(abs(x) for x in R0) < 1,
        f"|R_0| = {[float(round(abs(x), 4)) for x in R0]}")
    # (iii) review finding 1 (both reviews): a ring TOTAL of a non-negative quantity (here psi^2, quadratic) collects
    # every winding and does respond to rotation. Same cavity, m = 1, ring at r = 3: the ring total decays with the
    # body at rest and grows above onset, at the rate Im(omega) of the top cavity frequency (half the slope of log).
    Oc = info[1][0]
    out = []
    for Om in (0.0, 1.25 * Oc):
        ts, Es, _, rings = td_cavity(1, Om, 0.2, h=0.04, T=300.0, ring_r=3.0)
        out.append((growth_rate(ts, rings), top_root(1, Om, 0.2)[0].imag))
    ok = out[0][0] < 0 < out[1][0] and all(abs(a - b) < 2e-2 * abs(b) for a, b in out)
    neg("Z5-RING", "the first version's step 'counting round the axis keeps only the level part, so rotation cannot act "
        "on counts made round the axis' fails for non-negative amounts: the ring total of psi^2 of a winding-1 pattern "
        "decays with the body at rest and grows above onset, at the rate of the top cavity frequency", ok,
        f"rate at Omega=0: {out[0][0]:+.5f} (Im omega {out[0][1]:+.5f}); at 1.25 Omega_c: {out[1][0]:+.5f} "
        f"(Im omega {out[1][1]:+.5f}); tol 2% relative")


if __name__ == "__main__":
    z1_bc_checks()
    z1_layer_freq_checks()
    z1z2_time_domain()
    print(f"(elapsed {time.time()-T0:.0f} s)", flush=True)
    info = z3_checks()
    print(f"(elapsed {time.time()-T0:.0f} s)", flush=True)
    z4_checks()
    z5_checks(info)
    npass = sum(RESULTS)
    print(f"(runtime {time.time()-T0:.1f} s)")
    print(f"SUMMARY Track 3 Part B: {npass}/{len(RESULTS)} checks passed")
    sys.exit(0 if npass == len(RESULTS) else 1)
