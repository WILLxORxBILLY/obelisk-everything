#!/usr/bin/env python3
"""Executable witness for the composed Obelisk model.

Uses Decimal for reported endpoint calculations and float only for plotting.
No empirical claim is encoded by this illustrative parameter choice.
"""
from __future__ import annotations

import csv
import json
import math
from decimal import Decimal, getcontext
from pathlib import Path

getcontext().prec = 60
D = Decimal
OUT = Path(__file__).resolve().parent


def sigmoid(x: Decimal) -> Decimal:
    return D(1) / (D(1) + (-x).exp())


def allocation(return_a: Decimal, return_b: Decimal = D("0.4")) -> Decimal:
    """Aggregate A share for two equally weighted heterogeneous types."""
    delta = return_a - return_b
    return (sigmoid(D(8) * delta) + sigmoid(D(2) * delta)) / D(2)


def endpoint(q: Decimal, allocation_a: Decimal, kappa: Decimal,
             delta: Decimal = D("0.3"), tau: Decimal = D(3)) -> Decimal:
    """Exact constant-epoch solution q(t+tau)."""
    return q * ((delta - allocation_a / kappa) * tau).exp()


def main() -> None:
    delta, tau, rb = D("0.3"), D(3), D("0.4")
    q0, k0 = D(1), D(1)
    a0 = allocation(q0 / k0, rb)
    q1 = endpoint(q0, a0, k0, delta, tau)

    # Bayesian selection leaves the harder tranche: kappa doubles.
    k1 = D(2)
    a1 = allocation(q1 / k1, rb)
    q2 = endpoint(q1, a1, k1, delta, tau)
    a2 = allocation(q2 / k1, rb)

    # Finite nonrejection witness: A = p or q; individual satisfiability
    # does not imply joint consistency.
    vals = [(False, False), (False, True), (True, False), (True, True)]
    axiom = lambda p, q: p or q
    beliefs = [
        lambda p, q: p,
        lambda p, q: not p,
        lambda p, q: q,
        lambda p, q: not q,
        lambda p, q: p == q,
    ]
    nonrejected = [any(axiom(p, q) and b(p, q) for p, q in vals) for b in beliefs]
    jointly_b1_b2 = any(axiom(p, q) and beliefs[0](p, q) and beliefs[1](p, q)
                        for p, q in vals)
    labels = ["A", "A", "B", None, "B"]
    assert nonrejected == [True] * 5
    assert not jointly_b1_b2
    assert labels[3] is None

    # Exact homothetic volume identity checked numerically at the witness gaps.
    # V=pi/3 for the unit right cone and lambda=(1+q/V)^(1/3).
    V = math.pi / 3
    volume_errors = []
    for qd in (q0, q1, q2):
        qf = float(qd)
        lam = (1 + qf / V) ** (1 / 3)
        volume_errors.append(abs((lam**3 * V - V) - qf))
    assert max(volume_errors) < 2e-15

    # Bayes witness: prior odds exp(-2), unit log-LR tempered by receptivity.
    receptivities = [D(2), D(1), D(1), D("0.5"), D("0.25")]
    thresholds = [D(2) / r for r in receptivities]
    adopted_at_z2 = [z <= D(2) for z in thresholds]

    # Exact structural and dynamical checks.
    assert a0 > delta                         # first epoch contracts
    assert q1 < q0 and q1 > 0
    assert a1 < a0                           # effort reallocates away from A
    assert a1 / k1 < delta                   # second epoch expands
    assert q2 > q1 and q2 > 0
    assert a2 > a1                           # enlarged gap raises desired A share
    assert thresholds == [D(1), D(2), D(2), D(4), D(8)]
    assert adopted_at_z2 == [True, True, True, False, False]

    # Antipodal rotating contacts: k(theta)+k(theta+pi)=1.
    contact_error = max(
        abs(((1 + math.cos(t)) / 2 + (1 + math.cos(t + math.pi)) / 2) - 1)
        for t in [i * 0.01 for i in range(629)]
    )
    assert contact_error < 1e-14

    summary = {
        "parameters": {
            "delta": str(delta), "tau": str(tau), "return_B": str(rb),
            "lambdas": ["8", "2"], "kappa_epochs": ["1", "2"]
        },
        "bayes": {
            "prior_log_odds": "-2",
            "tempered_log_likelihood_gain_per_evidence_unit": [str(x) for x in receptivities],
            "adoption_thresholds": [str(x) for x in thresholds],
            "adopted_at_evidence_2": adopted_at_z2,
            "remaining_incremental_threshold_costs": ["2", "4"],
            "normalized_kappa_sequence": ["1", "2"]
        },
        "epochs": [
            {"n": 0, "q_start": str(q0), "kappa": str(k0), "allocation_A": str(a0),
             "allocation_B": str(1-a0), "net_log_rate": str(delta-a0/k0), "q_end": str(q1)},
            {"n": 1, "q_start": str(q1), "kappa": str(k1), "allocation_A": str(a1),
             "allocation_B": str(1-a1), "net_log_rate": str(delta-a1/k1), "q_end": str(q2)},
            {"n": 2, "q_start": str(q2), "kappa": str(k1), "desired_allocation_A": str(a2),
             "desired_allocation_B": str(1-a2)}
        ],
        "structure": {
            "beliefs_individually_nonrejected": nonrejected,
            "b1_and_b2_jointly_satisfiable": jointly_b1_b2,
            "partial_school_labels": labels,
            "max_homothetic_gap_volume_abs_error": max(volume_errors)
        },
        "claims_checked": {
            "initial_progress_q1_lt_q0": q1 < q0,
            "reallocation_away_a1_lt_a0": a1 < a0,
            "later_gap_expansion_q2_gt_q1": q2 > q1,
            "allocation_response_after_expansion_a2_gt_a1": a2 > a1,
            "all_endpoint_gaps_positive": min(q0, q1, q2) > 0,
            "antipodal_contact_max_abs_error": contact_error
        }
    }
    (OUT / "witness-output.json").write_text(json.dumps(summary, indent=2) + "\n")

    # Sample the exact piecewise trajectory for independent plotting/reuse.
    rows = []
    for i in range(301):
        t = 2 * float(tau) * i / 300
        if t <= float(tau):
            q = float(q0) * math.exp(float(delta-a0/k0) * t)
            a, k = float(a0), float(k0)
        else:
            q = float(q1) * math.exp(float(delta-a1/k1) * (t-float(tau)))
            a, k = float(a1), float(k1)
        rows.append((t, q, a, k, float(delta)-a/k))
    with (OUT / "trajectory.csv").open("w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["time", "gap_volume_q", "allocation_A", "kappa", "net_log_gap_rate"])
        w.writerows(rows)

    plot_status = "not attempted"
    ts = [r[0] for r in rows]
    qs = [r[1] for r in rows]
    aa = [r[2] for r in rows]
    try:
        import matplotlib.pyplot as plt
        fig, ax1 = plt.subplots(figsize=(7.2, 4.3))
        ax1.plot(ts, qs, color="#225ea8", lw=2.4, label="gap volume q")
        ax1.axvline(float(tau), color="#555", ls="--", lw=1, label="selection/review")
        ax1.set_xlabel("time")
        ax1.set_ylabel("positive residual gap q", color="#225ea8")
        ax1.tick_params(axis="y", labelcolor="#225ea8")
        ax2 = ax1.twinx()
        ax2.step(ts, aa, where="post", color="#d95f0e", lw=2, label="A allocation")
        ax2.set_ylabel("actual allocation to A", color="#d95f0e")
        ax2.tick_params(axis="y", labelcolor="#d95f0e")
        ax1.set_title("Exact witness: progress, reallocation, then expansion")
        fig.tight_layout()
        fig.savefig(OUT / "trajectory.png", dpi=170)
        plt.close(fig)
        plot_status = "trajectory.png written"
    except Exception as exc:  # dependency-free SVG fallback
        width, height, pad = 760, 440, 55
        qmax = max(qs) * 1.05
        def xy(t: float, q: float) -> tuple[float, float]:
            x = pad + (width - 2*pad) * t / max(ts)
            y = height - pad - (height - 2*pad) * q / qmax
            return x, y
        points = " ".join(f"{x:.2f},{y:.2f}" for x, y in (xy(t, q) for t, q in zip(ts, qs)))
        switch_x, _ = xy(float(tau), 0)
        svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">
<rect width="100%" height="100%" fill="white"/>
<text x="{width/2}" y="25" text-anchor="middle" font-family="sans-serif" font-size="17">Exact witness: progress, reallocation, then expansion</text>
<line x1="{pad}" y1="{height-pad}" x2="{width-pad}" y2="{height-pad}" stroke="#222"/>
<line x1="{pad}" y1="{pad}" x2="{pad}" y2="{height-pad}" stroke="#222"/>
<line x1="{switch_x:.2f}" y1="{pad}" x2="{switch_x:.2f}" y2="{height-pad}" stroke="#666" stroke-dasharray="6,5"/>
<polyline points="{points}" fill="none" stroke="#225ea8" stroke-width="3"/>
<text x="{width/2}" y="{height-12}" text-anchor="middle" font-family="sans-serif" font-size="14">time</text>
<text x="18" y="{height/2}" transform="rotate(-90 18 {height/2})" text-anchor="middle" font-family="sans-serif" font-size="14">positive residual gap q</text>
<text x="{switch_x+5:.2f}" y="{pad+18}" font-family="sans-serif" font-size="12">selection/review; κ: 1→2, A share: {float(a0):.3f}→{float(a1):.3f}</text>
<circle cx="{xy(0, float(q0))[0]:.2f}" cy="{xy(0, float(q0))[1]:.2f}" r="4" fill="#225ea8"/>
<circle cx="{xy(float(tau), float(q1))[0]:.2f}" cy="{xy(float(tau), float(q1))[1]:.2f}" r="4" fill="#225ea8"/>
<circle cx="{xy(2*float(tau), float(q2))[0]:.2f}" cy="{xy(2*float(tau), float(q2))[1]:.2f}" r="4" fill="#225ea8"/>
</svg>'''
        (OUT / "trajectory.svg").write_text(svg)
        plot_status = f"trajectory.svg written (matplotlib fallback after {type(exc).__name__})"

    print(json.dumps({
        "q0": str(q0), "a0": str(a0), "q1": str(q1),
        "a1": str(a1), "q2": str(q2), "a2": str(a2),
        "contact_error": contact_error, "plot": plot_status,
        "assertions": "all passed"
    }, indent=2))


if __name__ == "__main__":
    main()
