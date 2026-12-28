#!/usr/bin/env python3
"""tracker #233 (TC-047): move ended pictures out of the formal companion pages, restate current lines, mark the rest.

Agent-written (alpha-trion subagent of the head session b7231f99). Reads each page as it stood at the base commit
(BASE), applies exact replacements (each old text must be found exactly once), writes the page, and writes every
passage it takes out, word for word, into theory/history/FORMAL-PAGES-history-20261114.md under the page and the
heading it came from. GAPS.md and STATUS.md are rewritten by hand; this script only moves their old text.
Run from the repository root: python3 records/runs/20261114-formal-pages/tools/apply.py
"""
import json
import re
import subprocess
import sys
from pathlib import Path

BASE = "5ad45be9"
F = "theory/formalization/"
HIST = Path("theory/history/FORMAL-PAGES-history-20261114.md")
LOG = Path("records/runs/20261114-formal-pages/evidence/apply-log.txt")
HP = "../history/FORMAL-PAGES-history-20261114.md"
TC = "../changes/TC-047-formal-pages-state-the-current-model.md"
CUR = "[theory/current.md](../current.md)"
CP = "[theory/CURRENT-POSITION.md](../CURRENT-POSITION.md)"
W091 = "\"the angle test from A has no meaning. it does not belong in the theory.\""

log = []
history = {}  # page -> list of (heading, text)


def base(path):
    return subprocess.run(["git", "show", f"{BASE}:{path}"], capture_output=True, text=True, check=True).stdout


def lines_of(text, a, b):
    """1-based inclusive line range, joined with newlines (no trailing newline)."""
    return "\n".join(text.split("\n")[a - 1:b])


def demote(text):
    # headings inside a moved passage go two levels down, so that they sit under the page's and the passage's headings
    out, fence = [], False
    for line in text.split("\n"):
        if line.lstrip().startswith("```"):
            fence = not fence
        m = None if fence else re.match(r"^(#{1,6}) ", line)
        out.append(("#" * min(6, len(m.group(1)) + 2)) + line[len(m.group(1)):] if m else line)
    return "\n".join(out)


def fix_links(text):
    # a passage moved from theory/formalization/ to theory/history/: same-folder links get the folder
    text = demote(text)
    return re.sub(r"\]\((?!\.\./|https?:|#)([A-Za-z0-9_.-]+\.(?:md|json))", r"](../formalization/\1", text)


def keep(page, heading, text):
    history.setdefault(page, []).append((heading, text))


def rep(page, text, old, new, how, heading=None, moved=None, why=""):
    n = text.count(old)
    if n != 1:
        sys.exit(f"{page}: expected one occurrence, found {n}: {old[:90]!r}")
    if how == "removed":
        keep(page, heading, moved if moved is not None else old)
    log.append(f"{page}\t{how}\t{why}\tOLD: {old.strip()[:160]}\tNEW: {new.strip()[:160]}")
    return text.replace(old, new)


def write(path, text):
    # round 2 (after review-233): further replacements on the page as round 1 left it; see round2.py
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import round2
    text = round2.apply(str(path), text, rep, keep)
    Path(path).write_text(text, encoding="utf-8")


# ------------------------------------------------------------------------------------------------------- SYNTAX.md
def syntax():
    p = F + "SYNTAX.md"
    t = base(p)
    L = t.split("\n")
    old3 = L[2]
    new3 = ("**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the "
            "encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a rule here restates a RULES.md item, "
            "that item's status is RULES.md's. This page adds no theory. The current model is stated in plain words "
            f"in {CUR} and, as approved, in {CP}. Passages of earlier pictures once on this page are kept word for "
            f"word in [the history file]({HP}), section \"SYNTAX.md\" ([TC-047]({TC}), tracker #233).")
    t = rep(p, t, old3, new3, "removed", "Header (the status paragraph as it stood)", why="header stack")
    t = rep(p, t, " *History:* `Content` (no content, W-018, W-105); TC-020's reading of `Expression` as a superseded "
            "unit and D4's open referent.", "", "removed", "1. Sorts (types): the history clause of the sort list",
            why="inline history")
    t = rep(p, t, " *History:* TC-020's form `place c s`, with a moment argument, let a cell's point vary between "
            "moments; the Lean `Cells` structure still has that form (LEAN.md §8).",
            " The Lean `Cells` structure gives a place per label and moment, an encoding older than W-090 (LEAN.md §8).",
            "removed", "2. Terms: the history clause of T-Pl", why="inline history; Lean gap restated")
    tray = [l for l in L if l.startswith("| T-Ray |")][0]
    t = rep(p, t, tray + "\n", "", "removed", "2. Terms: the T-Ray row", why="withdrawn row (W-017; W-090; W-105)")
    i0 = next(i for i, l in enumerate(L) if l.startswith("**Interior terms (G32, G33):**"))
    i1 = next(i for i, l in enumerate(L) if l.startswith("| T-Iota |"))
    block = "\n".join(L[i0:i1 + 1])
    newblock = ("**Interior terms.** The rules T-Pair, T-Opp, T-Int and T-Iota typed the angle test from A, which "
                f"W-091 ended (Will: {W091}); they are kept word for word in the history file, and their Lean names "
                "stay as mathematics. No rule of them is restored.")
    t = rep(p, t, block, newblock, "removed", "2. Terms: \"Interior terms (G32, G33)\" and its table",
            why="archived block (W-091)")
    t = rep(p, t, ": the cell is the unit of space, one fixed spot (W-093); an expression is what sits at a cell (W-093);",
            ": the cell is the unit of space, one fixed spot (W-093); expression and content are no longer units "
            "(W-018, W-093), and an expression is what sits at a cell;", "restated",
            why="approved words (line 26: \"expression and content are no longer units\")")
    t = rep(p, t, " *History:* G27's reading, \"the expressions of agent g's content together form a pattern\" (no "
            "content, W-105), and TC-026's \"agent g moves cells\" (reworded by TC-044).", "", "removed",
            "3. Formulas: the history clause of the `GoalDirected` gloss", why="inline history")
    write(p, t)


# ---------------------------------------------------------------------------------------------------- SIGNATURE.md
def signature():
    p = F + "SIGNATURE.md"
    t = base(p)
    L = t.split("\n")
    new3 = ("**Status: every item in this file is PROPOSED.** Only Will's words change a status. S52 approved the "
            "encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a row here restates a RULES.md item, "
            "that item's status is RULES.md's. Items marked **ADDED** stay added: no ruling supplies them. This file "
            "restates the approved text and adds precision, not theory. The current model is stated in plain words "
            f"in {CUR} and, as approved, in {CP}. Passages of earlier pictures once in this file are kept word for "
            f"word in [the history file]({HP}), section \"SIGNATURE.md\" ([TC-047]({TC}), tracker #233).")
    t = rep(p, t, L[2], new3, "removed", "Header (the status paragraph as it stood)", why="header stack")
    t = rep(p, t, " *History:* W-008's \"What works on content such that, to some varying degree, that content is "
            "expressed\" (no referent after TC-020; D4 answered by W-054, whose reading said \"moves cells\"; reworded "
            "by TC-044 under W-105).", "", "removed", "1. Sorts: the history clause of Σ-S8a `Agent`", why="inline history")
    t = rep(p, t, " *History:* from 2026-10-22 to W-090, a cell was a label whose height and direction might differ "
            "between moments (W-017, W-024, W-025), a turned cell the same cell (W-026); expression was then read as "
            "\"cell\" (TC-020).", "", "removed", "1. Sorts: the history clause of Σ-S9 `Expression`", why="inline history")
    old = (" *History:* Will's fixed cylinder was recorded on 2026-10-11 as the first candidate normalization (GAPS G11); "
           "`cylinderNorm` stays in Lean as mathematics. The TC-037 note that stood here (agent-written by the Claude "
           "Code session `62d1a55c`) is kept word for word in [the carriers' history file]"
           "(../history/CARRIERS-superseded-20261114.md).")
    t = rep(p, t, old, " Its Lean construction, `cylinderNorm`, stays in Lean as mathematics.", "removed",
            "1. Sorts: the history clause of Σ-S15 `Normalization`", why="inline history; Lean fact kept")
    old = (" *History:* from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088); no symbol of "
           "this file encoded it. The two dated notes that stood here (agent-written by the Claude Code session "
           "`62d1a55c`) are kept word for word in [the carriers' history file](../history/CARRIERS-superseded-20261114.md).")
    t = rep(p, t, old, "", "removed", "2. Constants: the history clause of Σ-C1 `cone`", why="inline history")
    t = rep(p, t, "| Σ-S9 | `Expression` | What sits at a cell: \"i'm pretty sure",
            "| Σ-S9 | `Expression` | What sits at a cell; expression and content are no longer units (W-018, W-093). "
            "Will: \"i'm pretty sure", "restated", why="approved words (line 26)")
    t = rep(p, t, "- **No interior quantity.** No symbol here stands for the inside of the cone.",
            "- **The inside of the cone has no symbol here.**", "restated",
            why="the encoding fact without the ended 'no modelled interior' wording (W-089, W-105)")
    c5 = [l for l in L if l.startswith("| Σ-C5 |")][0]
    t = rep(p, t, c5, "| Σ-C5 | `exterior : Region := Point \\ interior(cone)` | The space outside the theoretical cone: "
            "\"the exterior is the expressionspace with its own dynamics.\" (W-105); no law of it is chosen. | §2; "
            "W-105 | R |", "removed", "2. Constants: the Σ-C5 row as it stood",
            why="restated: S13's 'being filled' (W-105)")
    i0 = next(i for i, l in enumerate(L) if l.startswith("(Σ-F28 `ray"))
    i1 = next(i for i, l in enumerate(L) if i > i0 + 2 and l.startswith("*TC-030"))
    block = "\n".join(L[i0:i1 + 1])
    newblock = ("Σ-F26 (`cluster`) and Σ-F28 (`ray`) encoded content, its ray and an agent's associated content; there "
                "is no content (W-105), and both are kept word for word in the history file with their two TC-030 "
                "lines. Σ-F27 and Σ-P14 are stated in the tables below.")
    t = rep(p, t, block, newblock, "removed", "3. Function symbols: Σ-F28, Σ-F26 (with Σ-F27, Σ-P14) and their TC-030 lines",
            why="history paragraphs")
    t = rep(p, t, " *History:* TC-020's \"the cells present, one point each\" (`Cells.present`, `Cells.placesAt`) read "
            "cells as the things present.", "", "removed", "3. Function symbols: the history clause of Σ-F7 `config`",
            why="inline history")
    f8 = [l for l in L if l.startswith("| Σ-F8 |")][0]
    t = rep(p, t, f8, "| Σ-F8 | `exprMoment : Expression → Moment` | The moment at which an expression is present. | "
            "G07 (Will, 2026-10-11) | R |", "removed", "3. Function symbols: the Σ-F8 row as it stood (with `expresses`)",
            why="`expresses` history (W-105); `exprMoment` kept")
    t = rep(p, t, " *History:* from 2026-10-22 to 2026-10-29 whether it might be computed from cells was open (D5, "
            "\"Unsure\").", "", "removed", "3. Function symbols: the history clause of Σ-F18 `L2`", why="inline history")
    f25 = [l for l in L if l.startswith("| Σ-F25 |")][0]
    t = rep(p, t, f25, f25 + "\n| Σ-F27 | `subAgent : Agent → Agent → Prop` | One agent lies within another: \"Agents "
            "may contain smaller agents.\" Since an agent is not a set of cells, \"what it does mean is not yet said.\" | "
            "S48; W-054 | R; its meaning open |", "restated", why="Σ-F27 out of the moved paragraph, approved words")
    t = rep(p, t, "| Σ-P11 | `Applicable c` (content placeable on a trajectory in A's space);",
            "| Σ-P11 | `Applicable` (placeable in A's space at all);", "restated", why="gloss in approved words (S51)")
    t = rep(p, t, " *History:* \"Content is compatible with A iff Applicable\" (no content, W-105).", "", "removed",
            "4. Predicates: history clauses of Σ-P11 (1 of 2)", why="inline history")
    t = rep(p, t, " *History:* \"Candidate cutoff: Will's cylinder (explanation, not theory)\"; there is no cylinder "
            "(W-092).", "", "removed", "4. Predicates: history clauses of Σ-P11 (2 of 2)", why="inline history")
    p12 = [l for l in L if l.startswith("| Σ-P12 |")][0]
    t = rep(p, t, p12, p12 + "\n| Σ-P14 | `GoalDirected : Agent → Prop` | The agent drives what is expressed across "
            "cells toward its reference configuration, an attractor (\"the target pattern toward which what it drives "
            "tends and returns when disturbed\"). It is primitive; no detector is supplied. | S48; W-054; W-105 (TC-044) "
            "| R; no universal dynamics or agent detector is selected |", "restated",
            why="Σ-P14 out of the moved paragraph, approved words")
    i = next(i for i, l in enumerate(L) if l.startswith("- **No interior quantity.**"))
    bl = L[i]
    cut = bl.index(" *History:* \"No modeled interior")
    t = rep(p, t, bl[cut:], "", "removed", "5. What the signature leaves out: the history clause of \"No interior quantity\"",
            why="inline history and TC-036 note")
    i0 = next(i for i, l in enumerate(L) if l.startswith("## 6. The interior accounted from outside"))
    i1 = next(i for i, l in enumerate(L) if l.startswith("## 7."))
    block = "\n".join(L[i0:i1])
    f29 = [l for l in L if l.startswith("| Σ-F29 |")][0]
    newblock = ("## 6. Measured from A: a quantity only\n\n"
                "Σ-F29 stays as a quantity only. On the measures along lines from A Will said: \"what are the measures? "
                "are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean "
                "anything or that they impose any constraints?\" (ledger `dec-20261110-measures-from-a-kept-no-meaning`); "
                "no meaning and no constraint is attached to it here.\n\n"
                "| ID | Symbol : type | Plain reading | Source | Basis |\n|---|---|---|---|---|\n" + f29 + "\n\n"
                "Σ-F30 to Σ-F33 and Σ-P15 encoded the angle test from A, which W-091 ended (Will: " + W091 + "); "
                "Σ-F34 encoded the drawing rules, which W-086 ended; Σ-P16 encoded events of content. All are kept "
                "word for word in the history file, and their Lean names stay as mathematics. For one point W-103 sets "
                "W-091 aside: among the proved results, the cone, continued without end below A, is its own dual under "
                "the pairing that weights depth by one, exactly at 45°; \"no meaning is given here to the pairing\". "
                "No symbol computes A (§5).\n\n")
    t = rep(p, t, block, newblock, "removed", "6. The interior accounted from outside (the whole section)",
            why="archived section (W-091, W-086); Σ-F29 kept")
    write(p, t)


# -------------------------------------------------------------------------------------------------------- TRACE.md
def trace():
    p = F + "TRACE.md"
    t = base(p)
    L = t.split("\n")
    old = L[2] + "\n\n" + L[4]
    new = ("This page maps each settled statement to the formal item that encodes it, and each formal item to its "
           "source. It adds no theory. The current model is stated in plain words in " + CUR + " and, as approved, in "
           + CP + ". Rows state the current statement; where the Lean is older than it, the row says so. The coverage "
           "rows of pictures that W-090, W-091 and W-105 ended, and the reading notes that stood "
           f"here, are kept word for word in [the history file]({HP}), section \"TRACE.md\" ([TC-047]({TC}), tracker "
           "#233). No Lean check is retracted. The existing Lean checks do not prove predictive sufficiency, target "
           "adaptation or a trace mechanism (TC-016, S54); the trace enters the governing transition law only (TC-018, W-014).")
    t = rep(p, t, old, new, "removed", "Header (the two reading notes)", why="header stack")

    def row(prefix):
        return [l for l in L if l.startswith(prefix)][0]

    r5 = row("| 5 |")
    t = rep(p, t, r5, "| 5 | \"The cone and its interior are theoretical reference geometry.\" | §2 (C05) | "
            "`Geometry.cone`; nothing is defined on the inside | Lean ✓. The approved text says what the inside is, in "
            "Will's words, the interior field of notional factspace with its own dynamics, and chooses no law of it "
            "(W-105); nothing of it is encoded. The constructions of `Interior.lean` are mathematics, not theory |",
            "removed", "Part 1 A: row 5 as it stood", why="restated (C05, W-105)")
    r11 = row("| 11 |")
    t = rep(p, t, r11, "| 11 | The cell is the one unit; expression and content are no longer units; expression is what "
            "sits at a cell | W-018, W-093 | `Cells` (Obelisk/Cells.lean), height < 1 (W-020) | Lean ✓ for the domain. "
            "`Cells` gives a place per label and moment, an encoding older than W-090 (LEAN.md §8) |", "removed",
            "Part 1 A: row 11 as it stood", why="restated (W-018, W-093)")
    r12 = row("| 12 |")
    t = rep(p, t, r12, "| 12 | A state at a moment is what the next moment depends on; configuration (the expressions "
            "present at the moment, each at its position) and trace are named, readable parts | S47, S54 | "
            "`Configurations.config` (the configuration) | Lean ✓ for the configuration; predictive sufficiency is not "
            "proved |", "removed", "Part 1 A: row 12 as it stood", why="restated (S47, S54)")
    r15 = row("| 15 |")
    t = rep(p, t, r15, "| 15 | L2: system-level scalar; activation is its magnitude; > 0 while A operative; given from "
            "outside; each application declares the measurement; no population named | S19, S24, S28 item 3, S34; "
            "W-019, W-027; W-055 | `WindowData.L2 : Option L2Val` (received); `Incompatible`; no agent computation | "
            "Lean ✓ |", "removed", "Part 1 A: row 15 as it stood", why="restated (W-055)")
    g07 = row("| G07 |")
    t = rep(p, t, g07, "| G07 | Expression is what sits at a cell; a cell is located at a point outside the cone, the "
            "same point at every moment at which it is present (W-018, W-090, W-093) | `Placement`, "
            "`Configurations.moment`; `Cells` | Lean ✓ for the point outside the cone; `Cells` is older than W-090 "
            "(LEAN.md §8) |", "removed", "Part 1 B: row G07 as it stood", why="restated (W-093, W-090)")
    g11 = row("| G11 |")
    t = rep(p, t, g11, "| G11 | Normalization: n(0)=0, strictly increasing, bounded in [−1, 1]; no formula is selected "
            "(S45); Will: \"No cylinder. No need for it\" (W-092) | `Normalization`; the cylinder lemmas "
            "`cylinderNorm_props`, `change_within_room`, `volume_room` stay as mathematics | Lean ✓ |", "removed",
            "Part 1 B: row G11 as it stood", why="restated (S45, W-092)")
    g21 = row("| G21 |")
    t = rep(p, t, g21, "| G21 | Configuration is the expressions present at the moment, each at its position; agents, "
            "L1 and L2 are not part of a configuration | `Configurations.config`, `config_moment` | Lean ✓ |",
            "restated", why="approved words (S47, S54)")
    i = next(i for i, l in enumerate(L) if l.startswith("| G24 |"))
    old = L[i] + "\n" + L[i + 1]
    t = rep(p, t, old, "| G24 | Compatibility is not entailment; departure measures compatibility: zero departure is "
            "full, and greater departure is lower; a cell is compatible with A when it can be placed in A's space at "
            "all (S31, S51) | `CompatFn`, `more_compatible` (T12), `applicable_of_height` | Lean ✓. Whether departure "
            "is read along the ray from A through the cell (reading (c)) is not ruled |", "removed",
            "Part 1 B: row G24 and its TC-030 line as they stood", why="restated (S51)")
    i = next(i for i, l in enumerate(L) if l.startswith("| G27 |"))
    old = L[i] + "\n" + L[i + 1]
    t = rep(p, t, old, "| G27 | An agent is whatever drives what is expressed across cells toward a target pattern and "
            "back to it when disturbed, and is not itself a cell; agents may contain smaller agents; L2 is never "
            "computed from agents (S48, W-054) | `Agents` (Obelisk/Core.lean); no function from agents to L2 | Lean ✓ "
            "for \"never computed from agents\"; `Agents` encodes the reading put to Will on 2026-10-29, older than the "
            "approved wording of TC-044 |", "removed", "Part 1 B: row G27 and its TC-030 line as they stood",
            why="restated (S48, W-054, TC-044)")
    i0 = next(i for i, l in enumerate(L) if l.startswith("### C. The interior"))
    i1 = next(i for i, l in enumerate(L) if l.startswith("## Part 2"))
    block = "\n".join(L[i0:i1])
    t = rep(p, t, block, "### C. The interior construction (G32, G33)\n\nWill ended it on 2026-11-10: " + W091 +
            " (W-091). Its coverage table is kept word for word in the history file; the Lean items it traced stay as "
            "mathematics. \"The meaning of the 45° angles remains open.\"\n\n", "removed",
            "Part 1 C: \"The interior (G32, G33: research session, 2026-10-12)\" (the whole section)",
            why="archived section (W-091)")
    i = next(i for i, l in enumerate(L) if l.startswith("| Core.lean |"))
    t = rep(p, t, "\n" + L[i + 1], "", "removed", "Part 2: the TC-030 line under the Core.lean row", why="history line")
    r = row("| Residual.lean |")
    t = rep(p, t, r, "| Residual.lean | `StateSpace`, `residual`, `residualVolume`; `cylinderNorm` (kept as mathematics: "
            "Will, \"No cylinder. No need for it\", W-092) | S26; G08, G11, G25 |", "restated",
            why="cylinderNorm named as mathematics (W-092)")
    write(p, t)


# ----------------------------------------------------------------------------------------------------- ONTOLOGY.md
def ontology_md():
    p = F + "ONTOLOGY.md"
    t = base(p)
    L = t.split("\n")
    old = L[2] + "\n\n" + L[4] + "\n\n" + L[6]
    new = ("**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the "
           "encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an item here restates a RULES.md item, "
           "that item's status is RULES.md's. This page restates the approved text and adds no theory. The current "
           f"model is stated in plain words in {CUR} and, as approved, in {CP}.\n\n"
           "The machine-readable version is `ONTOLOGY.json`: 42 node types, 54 edge types and 34 invariants, each with "
           "its source and basis. The JSON keeps, marked as history, the entries of earlier pictures that other entries "
           "reference (content, the interior construction, the drawing-rule candidates); the diagram below shows only "
           "what holds now, and it has three nodes (IF, ES, QB: the interior field, the expressionspace, the quasi "
           "boundary of W-105) and four edges (sitsAt, insideOf, boundaryOf, \"is the exterior\") that the JSON does not "
           "hold. This page is the diagram and a plain-English walk-through. Passages of earlier pictures once on this "
           f"page, and the diagram's history nodes and edges, are kept word for word in [the history file]({HP}), "
           f"section \"ONTOLOGY.md\" ([TC-047]({TC}), tracker #233).")
    t = rep(p, t, old, new, "removed", "Header (the status note, the JSON note and the 2026-10-22 note)", why="header stack")
    diag_lines = []
    for prefix in ["  CT[Content", "  CT -. \"fills", "  AGT -. \"associated content", "  E -. \"locatedIn",
                   "  E -. \"expresses"]:
        l = next(x for x in L if x.startswith(prefix))
        diag_lines.append(l)
        t = rep(p, t, l + "\n", "", "logged", why="diagram history line")
    i0 = next(i for i, l in enumerate(L) if l.startswith("  %% interior layer"))
    i1 = next(i for i, l in enumerate(L) if l.startswith("  DRC -. "))
    blk = "\n".join(L[i0:i1 + 1])
    t = rep(p, t, blk + "\n\n", "", "logged", why="diagram interior layer")
    keep(p, "Diagram: the history nodes and edges, and the interior layer (mermaid lines, in their order)",
         "```mermaid\n" + "\n".join(diag_lines) + "\n\n" + blk + "\n```")
    t = rep(p, t, "  %% filling layer\n", "  %% cell layer\n", "restated", why="layer named for what it holds (W-105)")
    t = rep(p, t, "**Filling layer.** (The name is kept for the layer; nothing fills a cell.) ", "**Cell layer.** ",
            "removed", "Walk-through: the opening of the filling layer as it stood",
            moved="**Filling layer.** (The name is kept for the layer; nothing fills a cell.)",
            why="layer renamed; nothing fills a cell (W-090, W-105)")
    n136 = next(l for l in L if l.startswith("*Note 2026-11-14 (TC-045; agent-written):* this replaces a note"))
    t = rep(p, t, n136 + "\n\n", "", "removed", "Diagram: the note beneath it", why="dated note")
    fl = next(l for l in L if l.startswith("**Filling layer.**"))
    cut = fl.index(" *History (TC-020, W-008")
    t = rep(p, t, fl[cut:], "", "removed", "Walk-through: the history clause of the filling layer", why="inline history")
    i0 = next(i for i, l in enumerate(L) if l.startswith("**Interior layer (G32, G33"))
    i1 = next(i for i, l in enumerate(L) if i > i0 and l.startswith("- Will's working ontology"))
    blk = "\n".join(L[i0:i1 + 1])
    t = rep(p, t, blk, "**Inside the cone.** The approved text says what the inside is, in Will's words (the cell "
            "layer above), and chooses no law of it (W-105). The interior layer of 2026-10-12 built on the angle test "
            f"from A, which W-091 ended (Will: {W091}); it is kept word for word in the history file, with Will's "
            "working ontology of that time, and its Lean names stay as mathematics.", "removed",
            "Walk-through: \"Interior layer (G32, G33, research session, 2026-10-12)\" (the paragraph and its bullets)",
            why="archived layer (W-091, W-086)")
    write(p, t)


# ------------------------------------------------------------------------------------------------------- REVIEW.md
def review():
    p = F + "REVIEW.md"
    t = base(p)
    L = t.split("\n")
    old = L[2]
    t = rep(p, t, old, "This page records Will's review of the formal encoding (RULES.md) on 2026-10-11, item by item, "
            "with his words verbatim; S52 records the approval. It adds no theory. The current model is stated in plain "
            f"words in {CUR} and, as approved, in {CP}. Passages moved out of this page are kept word for word in "
            f"[the history file]({HP}), section \"REVIEW.md\" ([TC-047]({TC}), tracker #233).\n\n" + old,
            "restated", why="opening added; the started line kept")
    i0 = next(i for i, l in enumerate(L) if l.startswith("## Item 3 notes"))
    i1 = next(i for i, l in enumerate(L) if l.startswith("## Review complete"))
    blk = "\n".join(L[i0:i1])
    t = rep(p, t, blk, "## Item 3: the Lean\n\n- `Place.Outside` excludes the apex point; the theorem `Place.not_apex` "
            "says no expression sits at A.\n\n", "removed", "Item 3 notes (the whole section)",
            why="review reasoning in the old picture (content, the cylinder)")
    i0 = next(i for i, l in enumerate(L) if l.startswith("## Items 3 and 4 reopened in part"))
    blk = "\n".join(L[i0:]).rstrip("\n")
    t = rep(p, t, blk, "## Items 3 and 4 now\n\n"
            "Items 1, 2 and 5 are untouched by later rulings. In items 3 and 4, as the approved text now has them: "
            "\"A cell is never level with A\"; \"The cell domain is height < 1\" (W-020). \"A cell is located at a point "
            "outside the cone with coordinates on the three axes, the same point at every moment at which it is "
            "present.\" (W-018, W-090) \"Containment of every cell is not settled: asked \"must the envelope contain every "
            "cell?\", Will: \"Idk yet\". His three earlier approvals of the condition (Q14, REVIEW item 4, W-010) stand as "
            "history\" (W-029). The approvals in the table stand as the record of 2026-10-11; how RULES.md marks the "
            "affected items is RULES.md's.", "removed", "Items 3 and 4 reopened in part (2026-10-22) (the whole section)",
            why="ended picture (W-090); current statement restated")
    write(p, t)


# ---------------------------------------------------------------------------------------------- GAPS.md, STATUS.md
def gaps_status():
    p = F + "GAPS.md"
    t = base(p)
    L = t.split("\n")
    i1 = next(i for i, l in enumerate(L) if l.startswith("## Open in the approved text"))
    keep(p, "Everything above \"Open in the approved text\": the status paragraph, the table and every gap's section, "
         "as they stood", "\n".join(L[2:i1]).rstrip("\n"))
    log.append(f"{p}\tremoved\tpage rewritten by hand (current table); old body moved\tlines 3-{i1}")
    p = F + "STATUS.md"
    t = base(p)
    keep(p, "The whole page as it stood (title included)", t.rstrip("\n"))
    log.append(f"{p}\tremoved\tpage rewritten by hand; old page moved\tall lines")


# --------------------------------------------------------------------------------------------------- ONTOLOGY.json
def ontology_json():
    p = F + "ONTOLOGY.json"
    t = base(p)
    d = json.loads(t)
    page = p

    def ent(sec, i):
        return next(e for e in d[sec] if e["id"] == i)

    def js(s):
        return json.dumps(s, ensure_ascii=False)

    def field(sec, i, k, new, how, why):
        nonlocal t
        old = ent(sec, i)[k]
        if how == "removed":
            keep(page, f"{sec} {i}: `{k}` as it stood", js(old))
        t = rep(page, t, f"\"{k}\": " + js(old), f"\"{k}\": " + js(new), "logged" if how == "removed" else how,
                why=f"{sec}.{i}.{k}: {why}")

    def mark(sec, i, k, why):
        old = ent(sec, i)[k]
        field(sec, i, k, "History: " + old, "marked", why)

    # Normalization: the cylinder candidate list goes to history
    n = ent("node_types", "Normalization")
    cand = n["candidates"]
    raw_i0 = t.index("      \"candidates\": [")
    raw_i1 = t.index("      ]\n", raw_i0) + len("      ]\n")
    blk = t[raw_i0:raw_i1]
    keep(page, "node_types Normalization: `candidates` as it stood (raw JSON)", "```json\n" + blk.rstrip("\n") + "\n```")
    prev = t.rfind(",\n", 0, raw_i0)
    t = t[:prev] + "\n" + t[raw_i1:]
    log.append(f"{page}\tremoved\tnode_types.Normalization.candidates (fixedCylinder; W-092)\tOLD: {js(cand)[:120]}")
    field("node_types", "Compatibility", "plain", "A cell's compatibility with A. \"Departure measures compatibility: "
          "zero departure is full, and greater departure is lower.\" No formula is selected. \"A cell is compatible with "
          "A when it can be placed in A's space at all.\"", "removed", "restated (S51, W-017)")
    for i in ["DualInterior", "InteriorResidual", "IRV", "Iota"]:
        mark("node_types", i, "plain", "angle test from A (W-091); node referenced by edges and invariants")
    mark("node_types", "DrawingRuleCandidate", "status_note", "drawing rules (W-086); node referenced by conditionFor")
    field("edge_types", "locatedIn", "status_note", "History: TC-020 withdrew the content ray (W-017), and since W-105 "
          "there is no content. Expression is what sits at a cell (W-093); for the cell's point see placedAt.",
          "removed", "restated as history; edge kept (Expression node)")
    field("edge_types", "mayDisaggregate", "status_note", "L2 stays given from outside: Will, \"Keep it given from "
          "outside\" (W-055). \"Agents are where an application may break L2 down and measure it; L2 is never computed "
          "from agents in the theory.\" (S48) An application may measure activation, or break it down, as it declares.",
          "removed", "restated (W-055, S48)")
    mark("edge_types", "clusterOf", "plain", "old unit (W-105, W-054); edge to the Content node kept")
    mark("edge_types", "clusterOf", "status_note", "old unit (W-054, W-090)")
    field("edge_types", "compatibilityOf", "plain", "Read from the departure of the cell at which the expression sits: "
          "\"Departure measures compatibility\".", "removed", "restated (S51)")
    field("edge_types", "compatibilityOf", "status_note", "\"Departure is measured from the surface at the cell's height "
          "(d = r − (1 − h))\". \"Whether departure should be read along the ray from A through the cell (reading (c)) "
          "is not ruled.\"", "removed", "restated (S51, W-017, W-022, W-023)")
    for i in ["insideOf", "accountedBy", "opposes", "shareOf"]:
        mark("edge_types", i, "plain", "angle test from A (W-091); edge kept, ids stable")
    for i in ["accountedBy", "opposes"]:
        mark("edge_types", i, "status_note", "angle test from A (W-091)")
    field("invariants", "I20", "status_note", "Containment of every cell is not settled: asked \"must the envelope "
          "contain every cell?\", Will: \"Idk yet\" (W-029). The clause ∀ e ∈ config σ, place e ∈ stateSpace σ is that "
          "condition; the other clauses stand (approved §2).", "removed", "restated (W-029)")
    field("invariants", "I23", "formal", "L3 W = n(gap at t′ − gap at t)", "removed",
          "restated in the approved names (CURRENT-POSITION: \"L3(W) = n(gap at t′ − gap at t)\"); tracker #220's guard")
    field("invariants", "I24", "status_note", "L2 is activation and a degree (W-019, W-027), given from outside: Will, "
          "\"Keep it given from outside\" (W-055). The theory never computes L2, from cells, agents or anything else; an "
          "application may break activation down as it declares.", "removed", "restated (W-055)")
    mark("invariants", "I25", "plain", "withdrawn invariant (W-017; W-090; W-105); id kept")
    mark("invariants", "I25", "status_note", "withdrawn invariant; the reason given then is itself ended by W-090")
    mark("invariants", "I27", "plain", "angle test from A (W-091)")
    mark("invariants", "I31", "status_note", "drawing rules (W-086)")
    mark("invariants", "I32", "plain", "angle test from A (W-091)")
    json.loads(t)  # still valid
    write(p, t)


def write_history():
    order = ["GAPS.md", "ONTOLOGY.json", "ONTOLOGY.md", "TRACE.md", "SIGNATURE.md", "SYNTAX.md", "REVIEW.md", "STATUS.md"]
    out = ["# Formal companion pages: passages moved out on 14 November 2026", "",
           "> **History, not current.** As these pages stood on 2026-11-14 at `" + BASE + "`; moved out by TC-047 "
           "(tracker #233) under W-105 and Will's direction of 2026-11-14 (ledger `dec-20261114-b7231f99-msg-9637`). "
           "The current statement is [theory/current.md](../current.md) and the approved text, "
           "[theory/CURRENT-POSITION.md](../CURRENT-POSITION.md).", "",
           "Agent-written header (alpha-trion subagent of the head session `b7231f99`). Each passage below is copied "
           "word for word from the page named, under the heading it came from; only links to files in the same "
           "folder as that page were given the folder (`../formalization/`) so that they still resolve from here, and "
           "headings inside a passage were moved two levels down so that they sit under its heading. "
           "Formulas stand as they stood; this file is not a carrier of the formula guard. The change record is "
           "[TC-047](../changes/TC-047-formal-pages-state-the-current-model.md); the script that moved them is "
           "`records/runs/20261114-formal-pages/tools/apply.py`.", ""]
    words = {}
    for page in order:
        key = F + page
        items = history.get(key, [])
        if not items:
            continue
        out += [f"## {page}", ""]
        n = 0
        for heading, text in items:
            out += [f"### {heading}", "", fix_links(text), ""]
            n += len(re.findall(r"\S+", text))
        words[page] = n
    HIST.parent.mkdir(parents=True, exist_ok=True)
    write(HIST, "\n".join(out).rstrip("\n") + "\n")
    return words


def main():
    syntax()
    signature()
    trace()
    ontology_md()
    review()
    gaps_status()
    ontology_json()
    words = write_history()
    LOG.parent.mkdir(parents=True, exist_ok=True)
    LOG.write_text("\n".join(log) + "\n\nwords moved to history per page: " + json.dumps(words) + "\n", encoding="utf-8")
    print(json.dumps(words))
    print(len(log), "operations")


if __name__ == "__main__":
    main()
