#!/usr/bin/env python3
"""Track 4. J orthogonal to holonomy; fixed-place target flow; spatial hysteresis.

Candidate readings of W-054 and W-082. No formula for L2 is adopted (W-055).
"""
import json
import math
import os
import sys

OUT = os.path.dirname(os.path.abspath(__file__))
FAIL = []


def check_orthogonal():
    # mean coupling J and holonomy scalar C = 1 - cos(Φ), Φ = θ12+θ23+θ31.
    # ∂(mean J)/∂θ = 0, ∂C/∂J = 0. A coordinate change can vary either alone.
    J = [0.2, 0.5, 1.1]
    theta = [0.3, -0.7, 0.2]
    Phi = sum(theta)
    C = 1 - math.cos(Phi)
    # finite differences
    eps = 1e-6
    meanJ = sum(J) / 3

    def pack(Jv, th):
        Phi = sum(th)
        return sum(Jv) / 3, 1 - math.cos(Phi)

    dJ = (pack([J[0] + eps, J[1], J[2]], theta)[0] - meanJ) / eps
    dC_dJ = (pack([J[0] + eps, J[1], J[2]], theta)[1] - C) / eps
    dJ_dth = (pack(J, [theta[0] + eps, theta[1], theta[2]])[0] - meanJ) / eps
    dC_dth = (pack(J, [theta[0] + eps, theta[1], theta[2]])[1] - C) / eps
    if abs(dC_dJ) > 1e-8 or abs(dJ_dth) > 1e-8:
        FAIL.append(f"cross derivatives {dC_dJ} {dJ_dth}")
    if abs(dJ - 1 / 3) > 1e-8:
        FAIL.append("d meanJ")
    # dC/dθ12 = sin(Φ)
    if abs(dC_dth - math.sin(Phi)) > 1e-5:
        FAIL.append(f"dC {dC_dth} {math.sin(Phi)}")
    # high coupling together with large holonomy is representable: opposition without
    # turning the coupling off. Identifying salience with (1-C) would forbid that pair.
    high_J_high_C = pack([3, 3, 3], [1.2, 1.0, 0.9])
    high_J_low_C = pack([3, 3, 3], [0.0, 0.0, 0.0])
    if not (high_J_high_C[0] == high_J_low_C[0] and high_J_high_C[1] > 0.5 and high_J_low_C[1] < 1e-12):
        FAIL.append("opposition pair missing")
    return {"dMeanJ_dJ12": dJ, "dC_dJ12": dC_dJ, "dMeanJ_dtheta12": dJ_dth,
            "dC_dtheta12": dC_dth, "sin_Phi": math.sin(Phi),
            "highJ_highC": high_J_high_C, "highJ_lowC": high_J_low_C}


def sqdist(p, sigma):
    return sum((a - b) ** 2 for a, b in zip(p, sigma))


def check_agent_flow():
    """Gradient flow of a target potential. φ(t)-σ = (φ0-σ) e^{-t}.

    Positions are not variables of this state, so 'sites unmoved' is not a result.
    σ is the agent's reference pattern, an argument of the potential, not a
    register inside a cell. A disturbance is a second initial condition.
    """
    sigma = [0.2, -0.4, 0.7, 0.0, 1.1]
    phi0 = [1.0, 0.5, -0.2, 0.3, -0.6]
    t = 1.4
    phi = [s + (p - s) * math.exp(-t) for s, p in zip(sigma, phi0)]
    dt = 0.01
    steps = int(round(t / dt))
    cur = phi0[:]
    for _ in range(steps):
        cur = [x + dt * (-(x - s)) for x, s in zip(cur, sigma)]
    err = math.sqrt(sqdist(cur, phi))
    if err > 5e-3:
        FAIL.append(f"euler drifted {err}")
    if not (sqdist(cur, sigma) < sqdist(phi0, sigma)):
        FAIL.append("squared distance did not fall")
    # disturb a state that has already arrived, and require the squared distance to fall again
    disturbed = [s + 0.8 for s in sigma]
    back = disturbed[:]
    for _ in range(steps):
        back = [x + dt * (-(x - s)) for x, s in zip(back, sigma)]
    if not (sqdist(back, sigma) < 0.1 * sqdist(disturbed, sigma)):
        FAIL.append("disturbance did not decay")
    return {"euler_l2_err_vs_exact": err,
            "sqdist0": sqdist(phi0, sigma), "sqdist_t": sqdist(cur, sigma),
            "l2_0": math.sqrt(sqdist(phi0, sigma)), "l2_t": math.sqrt(sqdist(cur, sigma)),
            "disturbance_sqdist0": sqdist(disturbed, sigma),
            "disturbance_sqdist_t": sqdist(back, sigma),
            "exact_decay": "e^{-t}",
            "positions_are_not_state": True}


def wall_count(phi):
    """Periodic sign changes. Zero means the chain is uniform in sign."""
    n = len(phi)
    return sum(1 for i in range(n) if phi[i] * phi[(i + 1) % n] < 0)


def check_spatial_hysteresis():
    """The above-spinodal loop is on-site bistability. A sub-spinodal loop that
    needs κ and a wall is recorded, and a slower sweep is recorded beside it.
    Spinodal field of m - m^3 + h = 0 is 2/(3*sqrt(3)) ≈ 0.3849.
    """
    N = 32
    dx = 1.0
    dt = 0.02
    spinodal = 2.0 / (3.0 * math.sqrt(3.0))

    def run(h_amp, T, kappa, cubic, initial):
        if initial == "step":
            phi = [-1.0 if i < N // 2 else 1.0 for i in range(N)]
        else:
            phi = [-1.0] * N
        steps = int(T / dt)
        hs, means = [], []
        for s in range(steps):
            phase = s / steps
            if phase < 0.5:
                h = -h_amp + 4 * h_amp * phase
            else:
                h = h_amp - 4 * h_amp * (phase - 0.5)
            nxt = [0.0] * N
            for i in range(N):
                lap = (phi[(i + 1) % N] - 2 * phi[i] + phi[(i - 1) % N]) / (dx * dx)
                local = (-phi[i] ** 3 + phi[i]) if cubic else (-phi[i])
                nxt[i] = phi[i] + dt * (kappa * lap + local + h)
            phi = nxt
            hs.append(h)
            means.append(sum(phi) / N)
        area = 0.0
        for i in range(1, len(hs)):
            area += 0.5 * (means[i] + means[i - 1]) * (hs[i] - hs[i - 1])
        return area, wall_count(phi)

    # Above the spinodal the loop survives with the sites decoupled.
    above_c, walls_c = run(0.55, 240.0, 0.15, True, "step")
    above_0, walls_0 = run(0.55, 240.0, 0.0, True, "step")
    above_u, _ = run(0.55, 240.0, 0.0, True, "uniform")
    if abs(above_c) < 1.0 or abs(above_0) < 1.0 or abs(above_u) < 1.0:
        FAIL.append(f"above-spinodal areas {above_c} {above_0} {above_u}")
    if abs(above_c - above_0) / abs(above_c) > 0.05:
        FAIL.append(f"above-spinodal loop depended on kappa {above_c} {above_0}")
    if walls_c != 0:
        FAIL.append(f"above-spinodal interface did not annihilate, walls={walls_c}")

    # Below the spinodal, at this sweep rate, the loop needs both a wall and κ.
    sub_c, walls_sub = run(0.3, 240.0, 0.15, True, "step")
    sub_0, _ = run(0.3, 240.0, 0.0, True, "step")
    sub_u, _ = run(0.3, 240.0, 0.15, True, "uniform")
    if abs(sub_c) < 0.15:
        FAIL.append(f"sub-spinodal coupled area small {sub_c}")
    if abs(sub_0) > 0.02 or abs(sub_u) > 0.02:
        FAIL.append(f"sub-spinodal controls not small {sub_0} {sub_u}")
    if walls_sub < 1:
        FAIL.append("sub-spinodal wall missing at the end of the sweep")
    # Slowing the sweep changes the area. This is not a stable loop claim.
    sub_slow, _ = run(0.3, 960.0, 0.15, True, "step")
    if abs(sub_slow - sub_c) < 0.05:
        FAIL.append(f"slow sweep reproduced the same area {sub_slow} {sub_c}")
    return {"spinodal_field": spinodal,
            "above_coupled": above_c, "above_kappa0": above_0, "above_uniform_kappa0": above_u,
            "above_walls_at_end": walls_c, "above_walls_kappa0": walls_0,
            "sub_coupled_T240": sub_c, "sub_kappa0": sub_0, "sub_uniform": sub_u,
            "sub_walls_at_end": walls_sub, "sub_coupled_T960": sub_slow}


def main():
    result = {
        "status": "candidate",
        "adopts": False,
        "orthogonal": check_orthogonal(),
        "agent_flow": check_agent_flow(),
        "spatial_hysteresis": check_spatial_hysteresis(),
        "failures": FAIL,
        "limits": [
            "Cross derivatives vanish because mean J depends only on J and C only on the phases. That is not a test of W-082.",
            "W-055: L2 is given from outside and is not computed from cells. A coupling defined on cells would be that computation. W-082 also excludes effort, resources, and capacity as activation by themselves.",
            "W-054 still says an agent moves cells. The fixed-site field flow is one open reading, not a decision of what that verb means.",
            "Above the spinodal the Allen-Cahn loop survives at kappa 0. It is on-site bistability. The sub-spinodal area changes when the sweep is slowed, so it is not claimed as stable interface memory.",
        ],
    }
    with open(os.path.join(OUT, "track4_results.json"), "w") as f:
        json.dump(result, f, indent=2)
    print(json.dumps({"failures": FAIL, "orthogonal": result["orthogonal"],
                      "agent": result["agent_flow"], "hysteresis": result["spatial_hysteresis"]},
                     indent=2))
    if FAIL:
        sys.exit(1)


if __name__ == "__main__":
    main()
