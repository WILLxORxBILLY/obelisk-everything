#!/usr/bin/env python3
"""Track 5. Predictive sufficiency of the shadow image, and disagreement near a bifurcation.

The ~2.95 figure from the other session is NOT assumed to be this script's threshold.
A shadow reimplementation of the store/reply map is reported separately, as floats.
"""
import json
import math
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common_num import (  # noqa: E402
    angular_weights,
    apply_weights,
    matvec_ST,
    norm,
    places,
    power_largest,
    twopoint_weights,
)

OUT = os.path.dirname(os.path.abspath(__file__))
FAIL = []


def shadow_fn(i, j, n):
    return angular_weights(i, j, n)


def check_sufficiency():
    """Place update e |-> Φ(S^T A), A = S e, makes the band image autonomous.
    The place fields are evolved. A map that ignores A can pull the images apart,
    so the agreement check is able to fail.
    """
    from common_num import kernel_vector
    n = 5
    P = len(places(n))
    rng = random.Random(5)
    e = [rng.random() for _ in range(P)]
    ker = kernel_vector(n, 4, 0, angular_weights)
    e2 = [e[i] + 2.5 * ker[i] for i in range(P)]
    A = apply_weights(e, n, angular_weights)
    A2 = apply_weights(e2, n, angular_weights)
    if norm([a - b for a, b in zip(A, A2)]) > 1e-8:
        FAIL.append("kernel leaked into A")

    def step_place(field, gamma):
        landed = apply_weights(field, n, angular_weights)
        h = matvec_ST(landed, n, angular_weights)
        return [gamma * x / (abs(x) + 1.0) for x in h]

    g = 1.7
    fa, fb = e[:], e2[:]
    gap = 0.0
    for _ in range(12):
        fa, fb = step_place(fa, g), step_place(fb, g)
        gap = norm([a - b for a, b in zip(apply_weights(fa, n, angular_weights),
                                          apply_weights(fb, n, angular_weights))])
        if gap > 1e-8:
            FAIL.append("futures of place fields diverged")
            break
    # A pointwise map of the place field does not factor through A.
    def bad(field, gamma):
        return [gamma * x / (abs(x) + 1.0) for x in field]
    ba, bb = bad(e, g), bad(e2, g)
    bad_gap = norm([a - b for a, b in zip(apply_weights(ba, n, angular_weights),
                                          apply_weights(bb, n, angular_weights))])
    if bad_gap < 1e-4:
        FAIL.append("control that ignores the band image did not separate")
    # The same kernel vector is not null for the volume-weighted landing of the
    # store/reply scan. This demo is the unweighted round trip only.
    vol = []
    for i, j in places(n):
        tri = 1.0 if j < i else 0.5
        vol.append(tri * (i + 0.5) / n / n ** 2)
    Av = [0.0] * n
    for x, (i, j) in enumerate(places(n)):
        for k, w in angular_weights(i, j, n).items():
            Av[k] += vol[x] * ker[x] * w
    vkn = norm(Av)
    if vkn < 1e-6:
        FAIL.append("expected the unweighted kernel to be visible under volume weights")
    return {"future_image_gap": gap, "lags": 12, "bad_update_gap": bad_gap,
            "volume_weighted_kernel_norm": vkn,
            "class": "unweighted round trip"}


def check_pitchfork_disagreement():
    """Normal form dx = (γ-1) x - x^3 + σ ξ.

    Two different functionals, both computed, neither assumed:
    - sample variance of x about the trajectory mean. On this noise it is not
      required to peak at γ=1; the run records where it peaks.
    - D_sigmoid: variance across three noisy readings passed through a steep
      sigmoid. That one is largest where x sits near 0, which is the subcritical
      side, so it is not an early-warning of the threshold.
    """
    gammas = [-0.5, 0.0, 0.2, 0.4, 0.7, 0.85, 1.0, 1.15, 1.4, 2.0]
    sigma = 0.35
    dt = 0.01
    steps = 6000
    burn = 2000
    rows = []
    for g in gammas:
        sus = []
        Ds = []
        for seed in range(16):
            rng = random.Random(1000 + seed * 17 + int(g * 1000))
            x = 0.0
            xs = []
            accD = 0.0
            for t in range(steps):
                x += dt * ((g - 1.0) * x - x ** 3) + math.sqrt(dt) * sigma * rng.gauss(0, 1)
                if t < burn:
                    continue
                xs.append(x)
                readings = [x + 0.02 * rng.gauss(0, 1) for _ in range(3)]
                ps = [1 / (1 + math.exp(-8 * r)) for r in readings]
                mean = sum(ps) / 3
                accD += sum((p - mean) ** 2 for p in ps) / 3
            meanx = sum(xs) / len(xs)
            var = sum((z - meanx) ** 2 for z in xs) / len(xs)
            sus.append(var)
            Ds.append(accD / len(xs))
        rows.append({"gamma": g,
                     "susceptibility": sum(sus) / len(sus),
                     "D_sigmoid": sum(Ds) / len(Ds)})
    k_sus = max(range(len(rows)), key=lambda i: rows[i]["susceptibility"])
    k_D = max(range(len(rows)), key=lambda i: rows[i]["D_sigmoid"])
    # Stationary variance by quadrature of P ∝ exp((a x^2 - x^4/2)/σ^2), a=γ-1.
    # Symmetric mixture: mean 0. This is exact for the SDE, up to the grid.
    quad = []
    sig2 = sigma * sigma
    for g in gammas:
        a = g - 1.0
        xs = [(-4 + 8 * i / 800) for i in range(801)]
        ws = [math.exp((a * x * x - 0.5 * x ** 4) / sig2) for x in xs]
        z = sum(ws)
        var = sum(x * x * w for x, w in zip(xs, ws)) / z
        quad.append({"gamma": g, "stationary_var_about_0": var})
    # Subcritical branch of the linear OU: var = σ^2 / (2|a|), increasing as a→0-.
    ou = []
    for g in (0.4, 0.7, 0.85):
        ou.append({"gamma": g, "ou_var": (sigma * sigma) / (2 * (1 - g))})
    if not (ou[0]["ou_var"] < ou[1]["ou_var"] < ou[2]["ou_var"]):
        FAIL.append(f"subcritical OU variance did not rise toward threshold {ou}")
    # The sigmoid disagreement on this sample is largest at the lowest gamma.
    if rows[k_D]["gamma"] != gammas[0]:
        FAIL.append(f"expected D_sigmoid to peak subcritically, got {rows[k_D]}")
    rows.append({"peak_susceptibility_gamma": rows[k_sus]["gamma"],
                 "peak_D_sigmoid_gamma": rows[k_D]["gamma"],
                 "stationary_variance": quad,
                 "subcritical_ou_variance": ou,
                 "reading": "D_sigmoid peaks below threshold; unconditional variance is not a spike pinned at γ=1 on this noise level"})
    return rows


def _scan_parts(n, kind, maxit):
    pls = places(n)
    P = len(pls)
    # their index convention: place (i,j) with j<=i, down band i, across band j
    vol = []
    for i, j in pls:
        tri = 1.0 if j < i else 0.5
        mid = (i + 0.5) / n
        vol.append(tri * mid / n ** 2)
    def weights(i, j):
        if kind == "shadow":
            return angular_weights(i, j, n)
        return twopoint_weights(i, j, 0.5)
    cast = [list(weights(i, j).items()) for i, j in pls]
    area = [(k + 0.5) / n / n for k in range(n)]  # their area is mid/n ; mid=(k+0.5)/n so mid/n
    # Wait, least_gain.py: area = [mid(k)/n for k in range(n)] and mid=(k+0.5)/n,
    # so area = (k+0.5)/n^2. Yes.
    reach = [0.0] * n
    for x, c in enumerate(cast):
        for k, w in c:
            reach[k] += vol[x] * w

    def classify(gamma):
        e = [gamma] * P
        for _ in range(maxit):
            A = [0.0] * n
            for x in range(P):
                ex = vol[x] * e[x]
                for k, w in cast[x]:
                    A[k] += ex * w
            s = []
            for k in range(n):
                I = A[k] / area[k] if area[k] else 0.0
                s.append(I / (I + 1.0) if I > 0 else 0.0)
            r = [s[k] * A[k] / reach[k] if reach[k] else 0.0 for k in range(n)]
            dmax = 0.0
            emax = 0.0
            for x in range(P):
                h = 0.0
                for k, w in cast[x]:
                    h += w * r[k]
                v = gamma * h / (h + 1.0)
                dmax = max(dmax, abs(v - e[x]))
                emax = max(emax, v)
                e[x] = v
            if emax < 1e-8:
                return "dark", e, s
            if dmax < 1e-10:
                return ("lit" if emax > 1e-6 else "dark"), e, s
        return "undecided", e, s

    return pls, classify


def least_gain_shadow(n, kind="shadow", lo=1.0, hi=4.2, steps=18, maxit=12000):
    """Float scan in the family of records/runs/20261113-reply-conservation/least_gain.py,
    with either two-point weights or angular shadow weights. Not a proof.
    Fewer iterations, a wider fixed-point tolerance, and fewer bisection steps
    than that script. An undecided step is counted as not yet lit.
    """
    pls, classify = _scan_parts(n, kind, maxit)
    # ensure hi is lit; if not, raise it
    st, _, _ = classify(hi)
    bumps = 0
    while st != "lit" and bumps < 4:
        hi += 1.0
        st, _, _ = classify(hi)
        bumps += 1
    und = 0
    for _ in range(steps):
        mid = 0.5 * (lo + hi)
        st, _, _ = classify(mid)
        if st == "undecided":
            und += 1
            lo = mid  # original scan: not yet lit, so the threshold is still above mid
        elif st == "lit":
            hi = mid
        else:
            lo = mid
    st, e, s = classify(hi)
    peak = max(range(n), key=lambda k: s[k]) if s else None
    # mean sending of places whose down-arm index is k (same summary as lit_shape.py)
    send = []
    for k in range(n):
        group = [e[t] for t, (i, j) in enumerate(pls) if i == k]
        send.append(sum(group) / len(group) if group else 0.0)
    send_peak = max(range(n), key=lambda k: send[k])
    return {"n": n, "kind": kind, "least_gain": hi, "lo": lo, "undecided_steps": und,
            "status": st, "share_peak_band": peak,
            "share_peak_fraction": (None if peak is None else (peak + 0.5) / n),
            "sending_peak_band": send_peak,
            "sending_peak_fraction": (send_peak + 0.5) / n,
            "sending_by_down_band": send,
            "shares": s}


def probe_gains(n, kind, gains, maxit=8000):
    """One classification per gain. No bisection."""
    pls, classify = _scan_parts(n, kind, maxit)
    out = []
    for g in gains:
        st, e, s = classify(g)
        send = []
        for k in range(n):
            group = [e[t] for t, (i, j) in enumerate(pls) if i == k]
            send.append(sum(group) / len(group) if group else 0.0)
        peak = max(range(n), key=lambda k: send[k])
        out.append({"n": n, "kind": kind, "gamma": g, "status": st,
                    "sending_peak_band": peak})
    return out


def check_spectral_threshold():
    n = 6
    lam = power_largest(n, angular_weights, iters=60)
    if lam <= 0:
        FAIL.append("spectral radius")
    gamma_c = 1.0 / lam
    return {"n": n, "lambda_max_SST": lam, "linear_gamma_c": gamma_c}


def main():
    suff = check_sufficiency()
    pitch = check_pitchfork_disagreement()
    spectral = check_spectral_threshold()
    scans = []
    for n in (4, 6, 8):
        scans.append(least_gain_shadow(n, "twopoint"))
        scans.append(least_gain_shadow(n, "shadow"))
    # Past n=8 the two-point family itself enters the 2.9s. Bracket, do not bisect.
    probes = []
    probes += probe_gains(16, "twopoint", [2.95, 3.0])
    probes += probe_gains(12, "shadow", [3.15, 3.25])
    probes += probe_gains(16, "shadow", [3.15, 3.25])
    probes += probe_gains(24, "shadow", [3.2, 3.3])
    for row in probes:
        if row["status"] == "lit" and row["sending_peak_band"] != 0:
            FAIL.append(f"sending peak left band 0 {row}")
    result = {
        "status": "candidate",
        "adopts": False,
        "sufficiency": suff,
        "pitchfork_D": pitch,
        "spectral": spectral,
        "least_gain_floats": scans,
        "large_n_probes": probes,
        "failures": FAIL,
        "limits": [
            "Pitchfork D(t) is the normal form, not a derivation of the other session's 2.92-3.06.",
            "least_gain_floats reimplements that session's store/reply scan with a different landing weight. Floats, not a proof. The n<=8 table cannot by itself rule out 2.95; the two-point family enters that range at larger n.",
        ],
    }
    with open(os.path.join(OUT, "track5_results.json"), "w") as f:
        json.dump(result, f, indent=2)
    print(json.dumps({"failures": FAIL, "spectral": spectral,
                      "scans": [{k: v for k, v in row.items() if k != "shares"} for row in scans],
                      "probes": probes,
                      "sufficiency": suff,
                      "D_peak": next(r for r in pitch if "peak_D_sigmoid_gamma" in r)}, indent=2))
    if FAIL:
        sys.exit(1)


if __name__ == "__main__":
    main()
