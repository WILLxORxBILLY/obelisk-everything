"""Read-only extraction from the repository record (no writes to the repository).

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python -I extract.py
Writes, in this folder only: decisions_1109_1111.txt, approvals_tail20.txt, unrecorded_words.txt.
"""
import json, pathlib
REPO = pathlib.Path("/Users/will/Developer/obelisk")
dec = (REPO / "research/history/decisions.jsonl").read_text().splitlines()
app = (REPO / "theory/APPROVALS.jsonl").read_text().splitlines()

with open("decisions_1109_1111.txt", "w") as f:
    for i, l in enumerate(dec, 1):
        d = json.loads(l)
        if str(d.get("event_date", "")) >= "2026-11-09":
            f.write(f"LINE {i} {d['id']} {d['kind']} {d['event_date']}\n")
            for e in d.get("evidence") or []:
                if e.get("quote"):
                    f.write("  EQ: " + e["quote"] + "\n")
            f.write("  S: " + (d.get("statement") or "") + "\n")
            f.write("  D: " + str(d.get("disposition")) + "\n")

with open("approvals_tail20.txt", "w") as f:
    for i, l in enumerate(app[-20:], start=len(app) - 19):
        d = json.loads(l)
        f.write(f"{i} {d.get('key')} {d.get('date')} | {d.get('topic')}\n  V: {d.get('verbatim')}\n  TC: {d.get('tc')}\n")

phrases = ["reflected projection", "persuasion is simply", "low energy state", "pulsating",
           "energy equivalence", "combustible", "counteract diffusion", "says nothign",
           "less surface area", "two fields meeting", "whatever energy the cone doesn",
           "points in expressionspace are cones", "gradients of energy", "diffusion gradient",
           "feedback mechanism"]
texts = {"decisions.jsonl": "\n".join(dec), "APPROVALS.jsonl": "\n".join(app),
         "CURRENT-POSITION.md": (REPO / "theory/CURRENT-POSITION.md").read_text()}
with open("unrecorded_words.txt", "w") as f:
    for p in phrases:
        f.write(f"{p!r}: " + ", ".join(f"{k}={v.count(p)}" for k, v in texts.items()) + "\n")
print(open("unrecorded_words.txt").read())
