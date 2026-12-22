"""Identifiability gate (source only, before any model is built).

Question: after conditioning and a passive settle, do small probes reveal the hidden loading history
beyond sensor noise? And does the history change the *response* (the probe-driven part), not only the
static rest offset? If either fails, the experiment stops here.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import source as S  # noqa: E402

HERE = Path(__file__).resolve().parent
U = 1.0
WINDOW = 10
AMP = 4.0


def responses(state, p):
    """Noiseless probe-driven response: probe trajectory minus the unprobed trajectory, for 4 probes."""
    out = {}
    base, _ = S.probe_response(state, p, 0, 0.0, WINDOW)
    for d in (0, 1):
        for sgn in (+1, -1):
            r, _ = S.probe_response(state, p, d, sgn * U, WINDOW)
            out[(d, sgn)] = r - base
    return out, base


def main():
    p = S.Params()
    classes = {"none": (0.0, 0), "push_left": (AMP, 0), "pull_left": (-AMP, 0)}
    rows = {}
    for name, (amp, side) in classes.items():
        st = S.condition(S.State(), p, amp, side) if amp != 0 else S.State()
        resp, base = responses(st, p)
        rows[name] = {"h": st.h, "rest_offset": base[0].tolist(), "resp": resp,
                      "residual_speed": float(np.abs(st.v).max())}
    # noise scale of one probe's 5x4 readings, compared with response differences between classes
    noise = S.SIGMA * np.sqrt(WINDOW * len(S.SENSORS))
    report = {"h_after_conditioning": {k: v["h"] for k, v in rows.items()},
              "residual_speed_after_settle": {k: v["residual_speed"] for k, v in rows.items()},
              "rest_offset": {k: v["rest_offset"] for k, v in rows.items()},
              "probe_noise_norm": float(noise), "response_difference_over_noise": {}}
    names = list(rows)
    for i in range(len(names)):
        for j in range(i + 1, len(names)):
            a, b = rows[names[i]]["resp"], rows[names[j]]["resp"]
            diffs = {f"drive{d}_{'+' if s > 0 else '-'}": float(np.linalg.norm(a[(d, s)] - b[(d, s)]) / noise)
                     for (d, s) in a}
            report["response_difference_over_noise"][f"{names[i]} vs {names[j]}"] = diffs
    # asymmetry within a class: + and - probes are mirror images only if the link is linear here
    report["sign_asymmetry_over_noise"] = {
        k: {f"drive{d}": float(np.linalg.norm(v["resp"][(d, 1)] + v["resp"][(d, -1)]) / noise) for d in (0, 1)}
        for k, v in rows.items()}
    # does a single probe itself rewrite the memory? (probes are writes too)
    st = S.condition(S.State(), p, AMP, 0)
    _, after = S.probe_response(st, p, 0, U, WINDOW)
    report["h_before_after_one_probe"] = [st.h, after.h]
    best = max(max(v.values()) for v in report["response_difference_over_noise"].values())
    report["gate_pass"] = bool(best > 3.0)
    (HERE / "gate.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
