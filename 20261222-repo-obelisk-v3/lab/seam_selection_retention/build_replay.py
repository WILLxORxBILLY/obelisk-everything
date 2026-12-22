"""Rebuild the offline 3D projection from the first held-out episode of each preparation."""
import json
import math

import numpy as np

from lab.seam_selection_retention.run import HERE, RETENTION, TEST_SEED, EPISODES, WAIT
from lab.seam_selection_retention.run import new_system, ports, positive_probability, verify_seal


def main():
    result = json.loads((HERE / "results.json").read_text())
    if result["protocol_seal"] != verify_seal():
        raise RuntimeError("result and protocol seal differ")
    rng = np.random.default_rng(TEST_SEED)
    labels = rng.choice((-1, 1), EPISODES)
    innovations = rng.standard_normal((EPISODES, 3))
    phase = result["selected"]["phase"]
    system = new_system()
    u, v = ports(system)
    traces = []
    for sign in (-1, 1):
        episode = int(np.flatnonzero(labels == sign)[0])
        system.set_pure_state((u + sign * 1j * v) / math.sqrt(2))
        frames = []

        def record(stage, observed=None, forecast=None):
            a, b = np.vdot(u, system.mean), np.vdot(v, system.mean)
            frames.append({
                "stage": stage, "xyz": [a.real, b.real, b.imag],
                "eta": system.eta, "observed": observed, "forecast": forecast,
                "omitted_energy": max(0.0, system.eta - a.real**2 - abs(b)**2),
            })

        record("Preparation")
        for index, angle in enumerate((math.pi / 4, phase)):
            law = system.predict_port_reading(v, RETENTION, phase=angle)
            observed = law["y_pred"] + math.sqrt(law["predictive_var"]) * innovations[episode, index]
            system.passive_port_observe(v, observed, RETENTION, phase=angle)
            record(f"Acquisition read {index + 1}", observed=observed)
        system.evolve(WAIT)
        law = system.predict_port_reading(v, RETENTION)
        record("After Apex wait", forecast=positive_probability(law))
        observed = law["y_pred"] + math.sqrt(law["predictive_var"]) * innovations[episode, 2]
        system.passive_port_observe(v, observed, RETENTION)
        record("Scoring probe", observed=observed)
        traces.append({"sign": sign, "episode": episode + 1, "frames": frames})
    payload = json.dumps(traces, allow_nan=False)
    template = (HERE / "replay.template.html").read_text()
    (HERE / "replay.html").write_text(template.replace("/*DATA*/", payload))


if __name__ == "__main__":
    main()
