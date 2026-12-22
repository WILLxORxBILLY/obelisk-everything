"""Create the offline 3D projection from the actual held-out replay snapshots."""

import json

from lab.hysteretic_relation.run import HERE, SCHEDULE, verify_seal


def projection(trace):
    states = []
    for state in trace:
        re, im = state["re"], state["im"]
        states.append({
            "xyz": [re[0], im[0], re[1]],
            "omitted": state["omitted_mean_intensity"] + im[1]**2 + re[2]**2 + im[2]**2,
            "z": state["z"][0],
            "weights": state["weights"],
        })
    return states


def main():
    result = json.loads((HERE / "results.json").read_text())
    if result["protocol_seal"] != verify_seal():
        raise ValueError("the result belongs to a different experiment seal")
    replicates = []
    for group in result["replicates"]:
        episodes = []
        for episode in group["episodes"]:
            arms = {name: projection(episode["arms"][name]["trace"]) for name in ("OB", "OB_frozen")}
            if any(len(states) != len(SCHEDULE) + 1 for states in arms.values()):
                raise ValueError("a replay trace must contain the initial state and one state per probe")
            episodes.append({"amplitude": episode["amplitude"], "arms": arms})
        replicates.append({"replicate": group["replicate"], "episodes": episodes})
    payload = {"schedule": SCHEDULE, "summary": result["summary"], "replicates": replicates}
    template = (HERE / "replay.template.html").read_text()
    data = json.dumps(payload, separators=(",", ":"), allow_nan=False).replace("<", "\\u003c")
    (HERE / "replay.html").write_text(template.replace("/*DATA*/", data))


if __name__ == "__main__":
    main()
