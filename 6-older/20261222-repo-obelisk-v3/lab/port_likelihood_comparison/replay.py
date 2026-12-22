"""Export the saved three-mode trial estimates as a rotating Hilbert-space replay."""
import json

import numpy as np

from engine.coherent_bridge.coactivity_overhead import stationary_pair, three_mode_family
from lab.port_likelihood_comparison.run import C0, HERE, K0


def main():
    results = json.loads((HERE / "execution/engine_results.json").read_text())
    levels, e, f = three_mode_family(4., .35)

    def point(g):
        _, C, _ = stationary_pair(np.diag(levels), g, e, f, k0=K0, c=C0)
        return (np.diag(C).real - C0).tolist()

    data = results["fixtures"]["three_mode"]
    methods = data["methods"]
    frames = []
    for i, (u, v) in enumerate(zip(data["U"], data["V"])):
        estimates = [methods[m]["records"][i]["estimate"] for m in ("pair", "contrast", "frozen_best")]
        frames.append({"u": u, "v": v, "g": estimates, "points": [point(g) for g in estimates]})
    replay = {"truth": point(results["true_g"]),
              "curve": [point(g) for g in np.linspace(*results["domain"], 121)], "frames": frames}
    page = (HERE / "replay.template.html").read_text()
    (HERE / "replay.html").write_text(page.replace("/*DATA*/", json.dumps(replay, separators=(",", ":"))))


if __name__ == "__main__":
    main()
