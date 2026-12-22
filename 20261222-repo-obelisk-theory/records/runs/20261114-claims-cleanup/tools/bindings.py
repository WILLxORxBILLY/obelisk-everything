"""tracker #224 part B (TC-046): the bindings changes and the retirement declarations.

Agent-written by an alpha-trion subagent of the head session b7231f99, 2026-11-14. Reads theory/claims-bindings.json
and theory/CLAIMS.jsonl as they stand at the base 5ad45be9, writes theory/claims-bindings.json (bindings changes and
the `retirements` key) and records/runs/20261114-claims-cleanup/retirements.json (the same declarations, plus every
binding entry removed or changed, verbatim). Checks that each declared row's complete statement occurs, whitespace
collapsed, in its moved_to file. Run from the repository root.
"""
import json
import re
import subprocess
from pathlib import Path

BASE = "5ad45be9"
ROOT = Path(__file__).resolve().parents[4]
RUN = ROOT / "records/runs/20261114-claims-cleanup"
E = "theory/history/RULES-section-E-archived-20261114.md"
NOTES = "theory/history/RULES-notes-20261114.md"
TH8 = "theory/history/THEORY-section-8-archived-20261114.md"
THN = "theory/history/THEORY-history-notes-20261114.md"


def base(path):
    return subprocess.run(["git", "show", f"{BASE}:{path}"], cwd=ROOT, check=True, capture_output=True,
                          text=True).stdout


def collapse(s):
    return re.sub(r"\s+", " ", s).strip()


register = {r["id"]: r for r in map(json.loads, base("theory/CLAIMS.jsonl").splitlines())}
bindings = json.loads(base("theory/claims-bindings.json"))

AT = "the angle test from A and the interior built on it (section E of RULES.md), ended by W-091"
decl = []


def retire(rid, ruling, moved_to, reason):
    decl.append({"id": rid, "ruling": ruling, "tc": "TC-046", "moved_to": moved_to, "reason": reason})


for rid in ["CL-145", "CL-146", "CL-147", "CL-148", "CL-149"]:
    retire(rid, "W-091", E, f"Plain words of {AT}." + (" Its second half has its counterpart in the approved text, "
           "\"Measure height and horizontal distance in one unit.\" (CL-212)." if rid == "CL-145" else ""))
for rid in ["CL-150", "CL-151", "CL-152", "CL-153", "CL-154", "CL-155"]:
    retire(rid, "W-091", E, f"Definition {register[rid]['carriers'][0]['section'].split()[-1]} of {AT}. "
           "The Lean definition stays as mathematics.")
retire("CL-156", "W-091", E, "Encoding choice of section E's bookkeeping words (appeared, ceased, persists, moved in, "
       "moved out, outermost, and \"finitely many expressions per state\"): the words serve the routes theorems of "
       "section E (T23, T24, and T27 under the drawing rules), which left the theory with the angle test from A (W-091) "
       "and, for E3, with the drawing rules (W-085 to W-087, TC-032). Will's revised wording of 2026-10-15 (W-009) is "
       "set aside on that ground and kept verbatim in the history file.")
for rid in ["CL-157", "CL-158", "CL-159", "CL-160", "CL-161", "CL-162", "CL-163", "CL-164", "CL-165"]:
    retire(rid, "W-091", E, f"Theorem {register[rid]['carriers'][0]['section'].split()[-1]} of {AT}. The Lean "
           "theorem stays as mathematics.")
retire("CL-174", "W-091", E, f"Limit of {AT}: the share ι is defined through the pairing measured from A.")
retire("CL-175", "W-091", E, f"Limit of {AT}: the share ι is defined through the pairing measured from A.")
retire("CL-177", "W-091", E, f"Limit of {AT}. The approved text still carries its first sentence's counterpart, \"The "
       "meaning of the 45° angles remains open.\" (CL-213). Its second sentence rests on the pairing; for that one "
       "self-duality point W-103 item 5 restores the condition in the approved text (\"for this one point it sets "
       "aside his ruling\" W-091), which THEORY.md section 8 now quotes.")
retire("CL-178", "W-105", E, "Limit of section E: it names content (\"there is no more \"content\"\", W-105). Its "
       "counterpart in the approved text is \"Each application declares cell identity across records.\" (CL-213).")
retire("CL-179", "W-091", E, f"Limit of {AT}: a list of what section E left unchanged; the items it names stand in "
       "RULES.md sections A to D and in the approved text, and its parenthesis on the pairing has no object.")
retire("CL-180", "W-091", E, "Section E5, the angle test from A applied to the poles. Will's revised wording of "
       "2026-10-15 (W-004) is kept verbatim in the history file.")
retire("CL-205", "W-091", E, "The circle-segment formula is stated on the share ι, defined through the pairing "
       "measured from A. Its proof-status correction (W-015) is kept verbatim in the history file; the proofs "
       "stay as mathematics.")
retire("CL-186", "W-091", TH8, "THEORY.md section 8's construction of the interior from the pairing measured from A. "
       "Will's approval of the sentence (W-002) is kept with it in the history file. One condition on the pairing is "
       "in the approved text's proved results (W-103, item 5), which section 8 now quotes.")
retire("interior-core", "W-091", E, "Claim-map row adopted under the October interior adoption (INTERIOR), bound to "
       "RULES T18 and T20 to T25, all retired above under W-091; its statement is T18's. Declared retired: the claim id "
       "stays in theory/proofs/claim-map.json, whose Lean status \"proved\" is untouched (the theorems stand as "
       "mathematics); its binding is a reason, so no row is minted for it.")

# Check: each declared row's complete statement is in its moved_to file.
problems = []
for d in decl:
    text = collapse((ROOT / d["moved_to"]).read_text(encoding="utf-8"))
    if collapse(register[d["id"]]["statement"]) not in text:
        problems.append(d["id"])
    assert register[d["id"]]["status"] == "approved", d["id"]
print("declared", len(decl), "statement not found verbatim in moved_to:", problems)

changed = []
new = json.loads(json.dumps(bindings))
for ref in ("TH L284 (comparison E2, K2)",):
    entry = next(e for e in new["unapproved_editorial"] if e["ref"] == ref)
    new["unapproved_editorial"].remove(entry)
    changed.append({"where": "unapproved_editorial", "removed": entry})
cm = new["claim_map"]


def set_cm(cid, value):
    changed.append({"where": f"claim_map.{cid}", "before": cm[cid], "after": value})
    cm[cid] = value


set_cm("interior-core", {"reason": "Retired by TC-046 (2026-11-14, tracker #224) under W-091 (\"the angle test from A "
                                    "has no meaning. it does not belong in the theory.\"): adopted under the October "
                                    "interior adoption, it was bound to RULES T18 and T20 to T25, which left RULES.md with "
                                    "section E and are kept verbatim in "
                                    "theory/history/RULES-section-E-archived-20261114.md. No row is minted for it; the "
                                    "register row is retired. Its Lean status in claim-map.json is untouched."})
fc = dict(cm["full-cone-versus-bounded-solid"])
fc["bound_to"] = []
fc["note"] = ("Corrected 2026-11-14 by TC-046 (tracker #224; agent-written). The row is approved by Will's per-claim "
              "ruling W-001 (\"1. approve\"). Its first sentence, that the full round cone of slope 1 is self-dual, "
              "is in the approved text as the fourth condition of the proved results (W-103, item 5, with c = 1), where "
              "W-103 sets aside W-091 for that one point. Its sentences on the truncation are kept under W-001 and have "
              "no counterpart in the approved text. The earlier note named an approved line and RULES section E as its "
              "wording; that line left the approved text with W-091 (TC-036) and section E is history "
              "(theory/history/RULES-section-E-archived-20261114.md). The note as it stood: " + fc["note"])
set_cm("full-cone-versus-bounded-solid", fc)
set_cm("exterior-links", {"reason": "Retired in the register by TC-032 (2026-11-10, W-085 to W-087). TC-046 "
                                    "(2026-11-14, tracker #224): the section E3 lines it was bound to left RULES.md with "
                                    "section E (theory/history/RULES-section-E-archived-20261114.md), so no row is minted "
                                    "for it and the retired row stays as recorded."})
h1 = dict(cm["h1"]); h1["bound_to"] = [b for b in h1["bound_to"] if b != "RULES T31"]
set_cm("h1", h1)
succ = next(s for s in new["claim_successions"] if s["from"] == "CL-176")
new["claim_successions"].remove(succ)
changed.append({"where": "claim_successions", "removed": succ,
                "why": "its successor CL-205 is retired by TC-046; CL-176 stays retired as recorded, with the "
                       "successor fields the register holds"})
new["retirements"] = decl
(ROOT / "theory/claims-bindings.json").write_text(json.dumps(new, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")
(RUN / "retirements.json").write_text(json.dumps(
    {"tracker": "#224", "tc": "TC-046", "note": "Agent-written (alpha-trion subagent of the head session b7231f99). "
     "`retirements` is the form part A's builder is to read from theory/claims-bindings.json; `bindings_changed` lists, "
     "verbatim, every binding entry TC-046 removed or changed. CL-209 (RULES E6, unapproved pending text) also leaves "
     "RULES.md with section E; it is unapproved, and TC-046 gives it its own section.",
     "retirements": decl, "bindings_changed": changed}, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print("bindings changes", len(changed))
