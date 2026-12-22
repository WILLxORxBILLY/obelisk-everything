#!/usr/bin/env python3
"""Builds package/ERAS.json and puts the era label at the top of each module docstring (tracker #231).

Agent-written by ratchet, 2026-11-14 (rewritten the same day after starscream's review.md: every quotation is now a
listed `quotes` item with its source key, checked by package/tests/test_eras.py against that key's row in
theory/APPROVALS.jsonl or against theory/CURRENT-POSITION.md). Nothing here judges the theory.

    python3 records/runs/20261114-software-eras/build_eras.py write     # writes package/ERAS.json
    python3 records/runs/20261114-software-eras/build_eras.py inject    # puts or replaces each label in its docstring
"""
from __future__ import annotations

import ast
import json
import re
import sys
import textwrap
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DATE = "2026-11-14"
CP = "theory/CURRENT-POSITION.md"
AT = "as of main 5b0c7141"

# Words of his, copied from theory/APPROVALS.jsonl (verbatim, scope, binding or topic of the row of that key).
RUL = {
    "W-090": ("2026-11-10", 'yes, cell is "a fixed place".'),
    "W-091": ("2026-11-10", "the angle test from A has no meaning. it does not belong in the theory."),
    "W-085": ("2026-11-10", "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature."),
    "W-086": ("2026-11-10", "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"),
    "W-092": ("2026-11-11", "No cylinder. No need for it"),
    "W-028": ("2026-10-22", "no i don't believe so"),
    "W-020": ("2026-10-22", "In theory, sliding straight out would constitute another A altogether"),
}
SHORT = {
    "W-090": 'W-090 (2026-11-10, "a fixed place")',
    "W-091": 'W-091 (2026-11-10, "the angle test from A has no meaning")',
    "W-085": 'W-085 (2026-11-10, "the tent is dead")',
    "W-086": 'W-086 (2026-11-10, "archive it. no longer part of the theory")',
    "W-092": 'W-092 (2026-11-11, "No cylinder")',
    "W-028": "W-028 (2026-10-22, the hull's bridge is not gap)",
    "W-020": "W-020 (2026-10-22, the cell domain is height below 1)",
}


def rq(key):
    return {"source": key, "text": RUL[key][1]}


def cq(text):
    return {"source": CP, "text": text}


W090_OPEN = "what a fixed place carries; what, if anything, changes between moments; how cells are identified across records"
W082_VERB = ("how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial "
             "to the system, recognized as being a guiding reference for co-actors withing the same system")
W082_BIND = ("Mere mentions, endorsement or agreement, compliance or rule use, effort or resources, and successful effects do "
             "not by themselves establish activation")

THEORY_SENTENCE = ("Citations below to theory/THEORY.md are to it as it stood when the module was written; the approved text "
                   "is theory/CURRENT-POSITION.md.")

CURRENT = [
    dict(path="package/src/obelisk/__init__.py",
         says="Names the package and its one job: apply the State Law to one window of supplied records; it picks no axiom, drawing rule, normalization or reader.",
         lines=f"{CP} section 4, the State Law (lines 166 to 189, {AT})",
         what="the State Law over one window",
         quotes=[cq("Reading(W) is defined **if and only if** all four conditions hold"),
                 cq("V(W) = L2(W) · L3(W) ∈ [−1, 1], and V(W) = 0 ⇔ L3(W) = 0.")]),
    dict(path="package/src/obelisk/__main__.py",
         says="Lets `python -m obelisk` run the command-line entry point.",
         lines=f"{CP} section 4, the State Law (lines 166 to 189, {AT}), through obelisk.cli",
         what="the command that runs the State Law",
         quotes=[cq("Reading(W) is defined **if and only if** all four conditions hold")]),
    dict(path="package/src/obelisk/cli.py",
         says="Reads one window as JSON, runs the State Law on it and writes JSON; it measures nothing.",
         lines=f"{CP} section 4, the State Law (lines 166 to 189, {AT}) and line 126",
         what="the State Law over one window, read from JSON",
         quotes=[cq("the theory receives L2 as one value per window, or missing, and never computes it.")]),
    dict(path="package/src/obelisk/window.py",
         says="Validates one invocation and two endpoint records and applies the State Law: Absent, Inoperative, Unsigned, contradictory data, or V = L2 times L3, with a supplied gap or state volume (gap = volume minus pi/3).",
         lines=f"{CP} section 4, lines 130 to 191 ({AT}): L3 and V, the incompatible pairing (line 150), the State Law (lines 166 to 189), zero net change (line 191); section 2 line 77 for the gap",
         what="the State Law and the gap from a supplied volume",
         quotes=[cq("L3(W) = n(gap at t′ − gap at t)."),
                 cq("is contradictory data. It gets no verdict and is flagged"),
                 cq("The residual volume is volume(state space) − volume(cone).")]),
    dict(path="package/src/obelisk/normalize.py",
         says="Two caller-named maps from a raw gap change to [-1, 1]; neither is a default and neither is claimed by the theory.",
         lines=f"{CP} section 4, line 138 ({AT})",
         what="the conditions any normalization must meet, with no formula selected",
         quotes=[cq("every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected.")]),
    dict(path="package/src/obelisk/geometry.py",
         says="The reference cone (unit height, base radius 1, volume pi/3), departure from the surface at a cell's height, the cell domain (outside the cone, below A) and the gap from a supplied volume; it also keeps three older functions (see parts).",
         lines=f"{CP} section 2, lines 25, 67, 73 and 77 ({AT})",
         what="the reference cone, departure and the residual volume",
         quotes=[cq("the cone has unit height, base radius 1 and 45° sides, the same for every A."),
                 cq("A cell is located at a point outside the cone"),
                 cq("Departure is measured from the surface at the cell's height (d = r − (1 − h))")],
         parts=[
             dict(names=["pairing_b"], group="history", rulings=["W-091"],
                  says="The pairing of a cone point with a cell, measured from A (the angle test's quantity).",
                  quotes=[rq("W-091")]),
             dict(names=["opposes"], group="history", rulings=["W-091"],
                  says="Says a cell 'opposes' a cone point when the pairing from A is negative.",
                  quotes=[rq("W-091")]),
             dict(names=["is_expression_position"], group="history", rulings=["W-020"],
                  says="The package's own occupant domain from before TC-020, kept for the viewer and the worlds: it still admits a point at height 1 off the axis. No ruling ended a picture here: the approved text's domain (W-020) is implemented by is_cell_position, and this function was never brought up to it.",
                  quotes=[rq("W-020"),
                          {"source": "W-020", "text": "the cell domain is 45° ≤ tilt < 90°, i.e. height < 1 for every cell"},
                          cq("The cell domain is height < 1.")]),
         ]),
    dict(path="package/src/obelisk/examples/synthetic-window.json",
         says="The packaged example window for the command: made-up records, a fixed made-up axiom, no domain.",
         lines=f"{CP} section 4, the State Law (lines 166 to 189, {AT})",
         what="one window for the State Law",
         quotes=[cq("A window lies inside one invocation.")], label=False),
]

HISTORY = [
    dict(path="package/src/obelisk/cells.py",
         says="Labelled cells that change height and azimuth between moments, read in place or in polar form at A, with a per-cell route (drew in or out, tilt rose or fell, turned, along its A-ray).",
         rulings=["W-090", "W-091"],
         picture="cells whose height and azimuth change between moments and keep one identity by label (W-024, W-025, W-026), and measures from A (tilt, fan, A-dominance) that belong to the angle test",
         parts=[dict(names=["Cell", "Configuration"], group="not-settled",
                     says="Holds one labelled place and its supplied activation, and a set of them.",
                     unsettled="what a fixed place carries and how cells are identified across records (W-090's open list); the text says only that each application declares cell identity.",
                     quotes=[{"source": "W-090", "text": W090_OPEN}, cq("Each application declares cell identity across records.")])]),
    dict(path="package/src/obelisk/polar.py",
         says="Readings in polar coordinates at A: the sector drawing's gap, the interior share, one-cell closed forms and point-membership tests for the tent, fan and sector; RuleVolume carries a drawing rule's volume (the rule's own, not the cone's) with its error.",
         rulings=["W-091", "W-085", "W-086", "W-028"],
         picture="the sector and tent drawings of the region around the cone (W-085, W-086), the fan from A and the interior share, which are the angle test (W-091), and the hull as an L3 candidate (W-028); RuleVolume carries the shadow, sector and hull rule names and takes its gap from the rule's own empty volume, not from pi/3",
         parts=[dict(names=["in_cone"], group="current",
                     says="A closed-cone membership test (tolerance 1e-12).",
                     lines=f"{CP} section 2, line 73 ({AT})",
                     quotes=[cq("the cone has unit height, base radius 1 and 45° sides, the same for every A.")])]),
    dict(path="package/src/obelisk/regions.py",
         says="Three drawings of the region a configuration carves around the cone (tent, sector, sweep): membership, volumes, the reach function from A and the direction-wise split of a window.",
         rulings=["W-085", "W-086", "W-091"],
         picture="the tent, sector and sweep drawings, with the tent as the default for testing, which W-085 and W-086 archived, and the reach from A, a measure along lines from A (W-091)"),
    dict(path="package/src/obelisk/drawing.py",
         says="Candidate drawing rules (hull as a reference, shadow, sector) for the gap, computed side by side with numpy and scipy.",
         rulings=["W-085", "W-086", "W-028"],
         picture="the list of drawing rules for the region around the cone, the tent (shadow) and the hull among them (W-085, W-086, W-028)"),
    dict(path="package/src/obelisk/flow.py",
         says="A made-up law of motion in which each cell moves in the direction that shrinks its drawn region fastest, with landing maps; for test worlds only.",
         rulings=["W-090", "W-085", "W-086"],
         picture="cells that travel through space (W-090: a cell is a fixed place) and a drawn region taken from the archived tent, sector and sweep (W-085, W-086)",
         note="W-030 is not withdrawn; the drawings it was paired with (its scope names the tent as the default for testing) are archived by W-085 and W-086.",
         quotes_extra=[{"source": "W-030", "text": "ONLY as a declared synthetic law for driving test worlds and experiments"},
                       {"source": "W-030", "text": "it is labelled ours and is not a claim about real systems"}]),
    dict(path="package/src/obelisk/worlds/__init__.py",
         says="Names the synthetic worlds: a planted world of moving cells, a self-sorting-array world and the reading chain.",
         rulings=["W-090", "W-091", "W-085"],
         picture="worlds built from moving cells and the archived drawing rules (see each world below)"),
    dict(path="package/src/obelisk/worlds/flow_world.py",
         says="A planted world whose cells follow the shrink-fastest flow and are read end to end through a drawing and the State Law.",
         rulings=["W-090", "W-085", "W-086"],
         picture="cells that travel under the made-up flow (W-090) and the archived drawings (W-085, W-086)",
         note="W-030 is not withdrawn; the drawings it was paired with are archived by W-085 and W-086.",
         quotes_extra=[{"source": "W-030", "text": "it is labelled ours and is not a claim about real systems"}]),
    dict(path="package/src/obelisk/worlds/planted.py",
         says="Planted worlds with known truth: cells moved by declared kinds (depart, rise, turn, along the A-ray, tilt) and the planted direction of each drawing's gap and of the interior share.",
         rulings=["W-090", "W-091", "W-085", "W-086"],
         picture="cells moved between moments (W-090), planted truth for the shadow, sector and hull drawings (W-085, W-086, W-028) and the interior share (W-091)"),
    dict(path="package/src/obelisk/worlds/reading.py",
         says="The reading chain: cells, a drawing rule, a gap, then the State Law; reported side by side for the tent, sector, sweep and hull, with per-cell routes and the interior share.",
         rulings=["W-085", "W-086", "W-091", "W-090"],
         picture="reading the gap through the archived drawing rules (W-085, W-086), the interior share (W-091) and per-cell routes of moving cells (W-090)"),
    dict(path="package/src/obelisk/worlds/rivals.py",
         says="Made-up rival dynamics (shrink fastest, its reverse, bounded confidence mapped into the cone, null drift, shuffled time) for the rival-dynamics loop.",
         rulings=["W-090", "W-085", "W-086"],
         picture="cells that travel under made-up laws (W-090) with the gap taken from the archived drawings (W-085, W-086)"),
    dict(path="package/src/obelisk/worlds/rival_scoring.py",
         says="Scores the rival dynamics: readings, observables, an excess-disagreement estimate, verdicts and checks fixed by the rival-dynamics protocol.",
         rulings=["W-090", "W-085", "W-086"],
         picture="scoring the motion of travelling cells (W-090) against the gap of the archived drawings (W-085, W-086)"),
    dict(path="package/src/obelisk/worlds/sorting.py",
         says="Self-sorting arrays as an application: each element is placed as a labelled cell by a declared mapping, read through the shadow and sector drawings, with MEG as L2.",
         rulings=["W-090", "W-085", "W-086"],
         picture="elements placed as labelled cells whose place changes between records (W-090) and read through the archived drawings (W-085, W-086)",
         parts=[dict(names=["ArrayWorld", "Trajectory", "enumerate_states", "build_mdp", "simulate", "random_world"], group="not-settled",
                     says="The self-sorting array and the finite decision process it gives; no drawing is used here.",
                     unsettled="no ruling speaks of the sorting dynamics or the decision process; they do not depend on the October picture, and whether the MEG instrument run on them measures activation is the open point of meg.py.",
                     quotes=[])]),
    dict(path="package/viewer", kind="viewer",
         says="A browser viewer of scenarios and a Cells tab and Flow page, drawn on the October picture: points that move from moment to moment, an opposition layer, an envelope, the tent, sector and sweep, and the shrink-fastest flow.",
         rulings=["W-090", "W-091", "W-085", "W-086", "W-092"],
         picture="points and cells that move between moments (W-090), an opposition layer and interior share from the angle test (W-091), the archived tent, sector and sweep and the envelope measure (W-085, W-086) and a cylinder candidate (W-092)",
         parts=[
             dict(names=["package/viewer/src/reading.js", "package/viewer/tests/reading.test.mjs"], group="current",
                  says="A bounded signed-tanh adapter of the State Law, checked against obelisk.window by a test.",
                  lines=f"{CP} section 4, the State Law (lines 166 to 189, {AT})",
                  quotes=[cq("Reading(W) is defined **if and only if** all four conditions hold"),
                          cq("V(W) = L2(W) · L3(W) ∈ [−1, 1]")]),
             dict(names=["package/viewer/src/stage.js", "package/viewer/src/workbench.js", "package/viewer/src/view-state.ts",
                         "package/viewer/src/style.css", "package/viewer/index.html"], group="not-settled",
                  says="The Three.js stage shell, the inspection and saved-view code and the page: they draw whatever the scenario code supplies.",
                  unsettled="no ruling speaks of the shell; it is neutral, and what it shows is the picture the scenario code feeds it. It was imported from a design project (package/viewer/PROVENANCE.md) and its upstream provenance is not established.",
                  quotes=[]),
             dict(names=["package/viewer/baseline"], group="history", rulings=["W-090", "W-085"],
                  says="The original imported HTML and stage, byte-preserved; not served or built.",
                  quotes=[rq("W-090"), rq("W-085")]),
             dict(names=["package/viewer/scripts", "package/viewer/tests/cells.test.mjs", "package/viewer/tests/flow.test.mjs",
                         "package/viewer/tests/entry.test.mjs", "package/viewer/tests/test_export_disposition.py",
                         "package/viewer/public", "package/viewer/flow.html"], group="history", rulings=["W-090", "W-085"],
                  says="The export and browser checks, the parity tests of the cells and flow ports, the licence file and the flow page: they follow what app.js and the ports draw.",
                  quotes=[rq("W-090"), rq("W-085")]),
         ],
         files=["package/viewer/src/app.js", "package/viewer/src/cells.js", "package/viewer/src/flow.js", "package/viewer/src/flow-view.js",
                "package/viewer/flow.html", "package/viewer/src/reading.js", "package/viewer/src/stage.js", "package/viewer/src/workbench.js",
                "package/viewer/src/view-state.ts", "package/viewer/src/style.css", "package/viewer/index.html", "package/viewer/baseline",
                "package/viewer/scripts", "package/viewer/tests", "package/viewer/public", "package/viewer/README.md"]),
]

NOT_SETTLED = [
    dict(path="package/src/obelisk/meg.py",
         says="The maximum-entropy goal-directedness (MEG) measure for a finite decision process: an instrument an application may declare for L2, with declared choices.",
         unsettled="whether goal-directedness toward a declared utility is activation as the record defines it: W-082 defines activation by how strongly the actors across the system recognize or observe A as a guiding reference, W-083 says it is system-general and that coupling, regulation or rule use is not thereby activation, W-077 approves no particular measurement method, and L2 stays supplied (W-055). No ruling says MEG is, or is not, a measure of that.",
         quotes=[{"source": "W-082", "text": W082_VERB},
                 {"source": "W-082", "text": W082_BIND},
                 {"source": "W-083", "text": "coupling, regulation or rule use is not thereby activation"},
                 {"source": "W-077", "text": "This approves no particular measurement method"},
                 {"source": "W-055", "text": "Keep it given from outside"}]),
    dict(path="package/src/obelisk/worlds/planted_agents.py",
         says="Planted agents with a known pull toward A (a myopic softmax mixed with noise) on the sorting decision process, to test whether MEG recovers the order of the pull.",
         unsettled="the same as meg.py (whether MEG measures activation as W-082 defines it), and what an agent is in the fixed-place picture: the text says an agent drives what is expressed across cells and is not itself a cell, and does not yet say what one agent containing another means; this module's agent acts on the sorting array, which the sorting world maps to moving cells.",
         quotes=[{"source": "W-082", "text": W082_VERB},
                 cq("an agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell."),
                 cq("what it does mean is not yet said.")]),
]


def public_names(path: Path) -> list[str]:
    tree = ast.parse(path.read_text(encoding="utf-8"))
    return [n.name for n in tree.body if isinstance(n, (ast.FunctionDef, ast.ClassDef)) and not n.name.startswith("_")]


def cite(q: dict) -> str:
    key = q["source"]
    if key == CP:
        return f'{CP}: "{q["text"]}"'
    date = RUL.get(key, ("", ""))[0]
    return f'{key}{" (" + date + ")" if date else ""}: "{q["text"]}"'


def evidence_of(e: dict, quotes: list[dict]) -> str:
    out = " | ".join(cite(q) for q in quotes)
    if e.get("note"):
        out += (" | " if out else "") + e["note"]
    return out or e.get("unsettled", "")


def parts_text(parts, group) -> str:
    return "; ".join(f"{', '.join(p['names'])} ({p['group']})" for p in parts if p["group"] != group)


def label_for(group: str, e: dict) -> str:
    tail = (f"The current model is stated in {CP} (theory/current.md opens with it in plain words); "
            "this module's group and evidence are in package/ERAS.json.")
    if group == "current":
        s = (f"ERA: current. Implements what the approved text states today: {e['what']}, {e['lines']}. "
             f"Agent-written {DATE} (tracker #231); it adopts and retires nothing. {THEORY_SENTENCE} {tail}")
    elif group == "history":
        rs = "; ".join(SHORT[r] for r in e["rulings"])
        s = (f"ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling ended: {e['picture']}. "
             f"Rulings: {rs}. Agent-written {DATE} (tracker #231); it adopts and retires nothing. {tail}")
    else:
        s = (f"ERA: not-settled. The record does not settle what this module rests on: {e['unsettled']} "
             f"Agent-written {DATE} (tracker #231); it adopts and retires nothing. {tail}")
    pt = parts_text(e.get("parts", []), group)
    if pt and e.get("kind") != "viewer":
        s += f" Parts in another group: {pt}. Every other public name here is {group}."
    return s


def build() -> dict:
    out = {
        "tracker": 231, "written": DATE, "agent_written": True,
        "authority": "Will's typed direction of 2026-11-14 to the head session, tracker #231: \"we need the whole repo to be on the same page and not regressive and entropic\". Bookkeeping: it adopts nothing, retires nothing, deletes nothing.",
        "current_model": [CP, "theory/current.md", "theory/APPROVALS.jsonl"],
        "rules": {
            "current": "implements what the approved text states today; the entry says which lines of theory/CURRENT-POSITION.md.",
            "history": "rests on a picture a ruling ended, or on the package's own earlier choice that the approved text has since narrowed (said in the entry); kept runnable and tested as software; not the model. The entry names the ruling and quotes it.",
            "not-settled": "the record does not settle it, or no ruling speaks of it; the entry says exactly what. Nothing is guessed: when in doubt, an entry is here.",
        },
        "how_to_read": "Each path is listed in exactly one group, the group of its docstring label. A module with parts in another group lists them under `parts` (by public function or class name) and every other public name of the module is in the module's group (`other_names`). `quotes` lists every quotation with its source: a key of theory/APPROVALS.jsonl (found in that row) or theory/CURRENT-POSITION.md (found in it). Line numbers are as of main 5b0c7141 and drift; the quoted words are what binds. The test cannot judge whether a ruling bears on a module: that is a classification, read by a person.",
        "groups": {"current": [], "history": [], "not-settled": []},
        "readmes": {},
    }
    for group, items in (("current", CURRENT), ("history", HISTORY), ("not-settled", NOT_SETTLED)):
        for e in items:
            ent: dict = {"path": e["path"], "says": e["says"]}
            if e.get("kind"):
                ent["kind"] = e["kind"]
            quotes = list(e.get("quotes", []))
            if group == "history":
                ent["rulings"] = e["rulings"]
                quotes = [rq(r) for r in e["rulings"]] + list(e.get("quotes_extra", []))
            if group == "current":
                ent["lines"] = e["lines"]
            if group == "not-settled":
                ent["unsettled"] = e["unsettled"]
            if e.get("note"):
                ent["note"] = e["note"]
            ent["quotes"] = quotes
            ent["evidence"] = evidence_of(e, quotes)
            if e.get("files"):
                ent["files"] = e["files"]
            if e.get("parts"):
                ps = []
                for p in e["parts"]:
                    pq = list(p.get("quotes", []))
                    pe = {"names": p["names"], "group": p["group"], "says": p["says"]}
                    if p["group"] == "history":
                        pe["rulings"] = p["rulings"]
                    if p["group"] == "current":
                        pe["lines"] = p["lines"]
                    if p["group"] == "not-settled":
                        pe["unsettled"] = p["unsettled"]
                    pe["quotes"] = pq
                    pe["evidence"] = evidence_of(p, pq) or p.get("unsettled", "")
                    ps.append(pe)
                ent["parts"] = ps
                if e["path"].endswith(".py"):
                    named = {n for p in e["parts"] for n in p["names"]}
                    ent["other_names"] = [n for n in public_names(ROOT / e["path"]) if n not in named]
            if e.get("label", True) and e["path"].endswith(".py"):
                ent["label"] = label_for(group, e)
            out["groups"][group].append(ent)
    for rel in ("package/src/README.md", "package/tests/README.md", "package/viewer/README.md"):
        text = (ROOT / rel).read_text(encoding="utf-8")
        out["readmes"][rel] = text.split("\n\n", 1)[0].strip()
    return out


LABEL_RE = re.compile(r'("""ERA: .*?)(\n\n|\n""")', re.S)


def inject() -> None:
    data = build()
    for group, items in data["groups"].items():
        for e in items:
            label = e.get("label")
            if not label:
                continue
            path = ROOT / e["path"]
            src = path.read_text(encoding="utf-8")
            wrapped = "\n".join(textwrap.wrap(label, 110, break_long_words=False, break_on_hyphens=False))
            m = LABEL_RE.search(src)
            if m and src[:m.start()].strip().startswith(("#", "")) and m.start() < 200:
                new = src[:m.start()] + '"""' + wrapped + m.group(2) + src[m.end():]
            else:
                tree = ast.parse(src)
                body0 = tree.body[0] if tree.body else None
                has_doc = (isinstance(body0, ast.Expr) and isinstance(getattr(body0, "value", None), ast.Constant)
                           and isinstance(body0.value.value, str))
                assert has_doc, e["path"]
                lines = src.split("\n")
                ln = body0.value.lineno - 1
                col = body0.value.col_offset
                head = lines[ln]
                assert head[col:col + 3] == '"""', (e["path"], head[:40])
                lines[ln] = head[:col + 3] + wrapped + "\n\n" + head[col + 3:]
                new = "\n".join(lines)
            if new != src:
                path.write_text(new, encoding="utf-8")
                print("labelled", e["path"])


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "check"
    if cmd == "write":
        (ROOT / "package/ERAS.json").write_text(json.dumps(build(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    elif cmd == "inject":
        inject()
    else:
        d = build()
        print({g: len(v) for g, v in d["groups"].items()})
