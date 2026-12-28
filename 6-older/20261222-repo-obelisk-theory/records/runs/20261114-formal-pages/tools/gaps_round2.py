#!/usr/bin/env python3
"""tracker #233, round 2 (after review-233): rebuild GAPS.md's opening, status line and table with every condition,
caveat, reopening and instruction of Will's that still holds, and a G27 section holding his words of 2026-10-11 as he
asked ("log my words in GAPS under G27"). Agent-written (alpha-trion subagent of the head session b7231f99).
The status line's counts are computed from the table's "Standing" column. Keeps the section "Open in the approved
text" byte for byte. Run from the repository root.
"""
from pathlib import Path

P = Path("theory/formalization/GAPS.md")
G27_WORDS = Path("records/runs/20261114-formal-pages/tools/g27-words.txt")
HP = "../history/FORMAL-PAGES-history-20261114.md"

# (id, gap, ruled, standing, as it stands now)
ROWS = [
    ("G01", "A fixed, L1 = 0 on the window, but L2 known and positive: no report type fits.", "2026-10-11 (Q1, Q1a)",
     "ruled",
     "\"a known positive L2 means the window's A is operative. With S28: wherever L2 is known, L1 = 1 exactly when "
     "L2 > 0.\" Formally: Incompatible(W) ⇔ (L1 = 1 on W ∧ L2(W) = 0) ∨ (L1 = 0 on W ∧ L2(W) > 0). \"Corresponding A\" "
     "in his answer means the window's own A. The State Law's wording is unchanged; this adds the missing direction."),
    ("G02", "The incompatible pairing has no report type.", "2026-10-11 (Q2; \"i suppose that means option 1\")",
     "ruled",
     "\"an incompatible pairing (L1 = 1 with known L2 = 0, or L1 = 0 with known L2 > 0) is contradictory data. It gets "
     "no verdict and is flagged; this is checked first.\" One of the two observations is wrong; the window gets no "
     "verdict until it is corrected. Formally: WellFormed(W) ⇔ ¬Incompatible(W), and the outcome is defined on "
     "well-formed windows only. His qualification \"i suppose\" is kept."),
    ("G03", "V ∈ [−1, 1] needs L2 ≤ 1, and no ruling bounded L2 above.", "2026-10-11 (Q3)", "ruled",
     "\"known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1.\" So L1 = 1 on W and L2(W) known give "
     "0 < L2(W) ≤ 1, that is L2 ∈ (0, 1], and with the State Law's V(W) = L2(W) · L3(W) ∈ [−1, 1] the bound "
     "V ∈ [−1, 1] is provable. Each application declares how its measurement maps onto that scale (S28 item 3). A "
     "known L2 = 0 with L1 = 0 is consistent and is Inoperative; a known 0 is incompatible only with L1 = 1."),
    ("G12", "The sign of L3.", "2026-10-11 (Q4, Q4a)", "ruled",
     "\"if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t).\" (S45) The raw change is the "
     "residual volume at t′ minus the residual volume at t. The sign is a direction, not an evaluation (§3)."),
    ("G11", "What any normalization must do.", "2026-10-11 (Q5, Q5a); the cylinder part ended 2026-11-11 (W-092)",
     "ruled, part ended",
     "\"every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected.\" "
     "(S45) In the State Law, V(W) = 0 ⇔ L3(W) = 0. Will: \"No cylinder. No need for it\" (W-092): the cylinder he "
     "proposed in Q5 is no candidate. Lean proves the cylinder construction's properties as mathematics only."),
    ("G16", "Which records make L3 readable.", "2026-10-11 (Q6)", "ruled",
     "\"L3 is read from the record at the start and the record at the end of the window only.\" (S44) L3(W) = "
     "n(gap at t′ − gap at t), each gap read from the record at that end. Records in between do not enter L3, though "
     "they remain available to applications and to the governing dynamics; a missing or unreadable end record means "
     "Unsigned."),
    ("G05", "Whether the window's conditions include its start time t′.", "2026-10-11 (Q7)", "ruled",
     "\"W = (t′, t] as written. The conditions hold after t′ up to and including t, and the record at t′ supplies only "
     "the starting gap.\" Windows chain end to end: each moment lies in exactly one window, and a shared end record "
     "closes one window and opens the next."),
    ("G06", "What an invocation is.", "2026-10-11 (Q8)", "ruled",
     "\"an invocation is one use of the model on one A's space over a stretch of moments. It names that A, or none "
     "(Absent).\" (S44) Every window lies inside one invocation, so A cannot change inside a window; a different A means "
     "a different invocation and a different space. Absent means the invocation names no A; whether the named A is "
     "observed remains L1's job."),
    ("G14", "What L2 is a function of.", "2026-10-11 (Q9); asked again 2026-10-22 (D5, \"Unsure\"), answered "
     "2026-10-29 (W-055)", "answered again",
     "\"the theory receives L2 as one value per window, or missing, and never computes it.\" (S44) Will: \"Keep it given "
     "from outside\" (W-055). Each application declares the measurement; no measurement method, actor unit, "
     "aggregation or formula is approved. His words of Q9, \"degree of possible expression\", are recorded as his "
     "explanation, not as theory wording."),
    ("G13", "Whether a record's residual volume is the true one.", "2026-10-11 (Q11)", "ruled",
     "\"L3 is read from what the two records show; record accuracy is each application's measurement matter.\" "
     "L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it. Theorem form: if the records are "
     "accurate, L3 equals the normalized true change."),
    ("G04", "What time is mathematically.", "2026-10-11 (Q12)", "ruled",
     "\"The general theory uses moments in order and nothing more; each application chooses continuous or "
     "step-by-step. Moments are not a fourth axis.\" (S46) The identifier `Time` is renamed `Moment`, following his "
     "words."),
    ("G07", "What an expression is mathematically.", "2026-10-11 (Q13, Q13a); that ruling ended by W-018 (2026-10-22) "
     "and W-093 (2026-11-11), which answer it now", "answered again",
     "Will: \"i'm pretty sure that expression is still the word for what sits in the space. \"cell\" is the unit of "
     "space.\" (W-093) \"A cell is located at a point outside the cone with coordinates on the three axes, the same "
     "point at every moment at which it is present.\" (W-018, W-090) Open, in his words: two cells at one point "
     "(\"unclear\") and cell size (\"i don't know these things.\") (approved §12; O7)."),
    ("G08", "How the residual space is fixed.", "2026-10-11 (Q14); its containment condition reopened 2026-10-22 "
     "(W-029)", "ruled, part reopened",
     "\"the residual space is the state space minus the cone. The residual volume is volume(state space) − "
     "volume(cone).\" The state space \"surrounds the cone and the configuration's expressions, stays between base and "
     "apex levels, and has finite volume\"; \"Its drawing rule stays open\". **Not settled:** containment of every "
     "cell: asked \"must the envelope contain every cell?\", Will: \"Idk yet\" (W-029); his earlier approvals of the "
     "condition stand as history (O7). Lean states results for any rule meeting the conditions and proves that at "
     "least one rule exists."),
    ("G09", "How local/global and input/output sit in the cone's geometry.", "2026-10-11 (Q15)", "ruled",
     "\"direction around the axis gives the local/global and input/output mix. Distance beyond the cone's surface is "
     "the cell's departure.\" (S49) The aggregate residual volume stays distinct from any single cell's departure "
     "(S26). Which compass direction is labelled \"global\" or \"output\" is a labelling convention with no effect "
     "(ADDED)."),
    ("G10", "The cone's dimensions.", "2026-10-11 (Q16)", "ruled",
     "\"the cone has unit height, base radius 1 and 45° sides, the same for every A.\" (S49) \"The meaning of the 45° "
     "angles remains open.\" His remark that the angles carry a meaning not yet known is recorded as an open remark, "
     "not theory (O6). Cross-axiom comparison stays deferred."),
    ("G18", "Whether height is a number or only an order.", "2026-10-11 (Q17, Q17a)", "ruled",
     "\"height is a true scale from 0 (material end) to 1 (A); equal steps are equal amounts. Where expressions land "
     "on it is the application's mapping.\" (S49)"),
    ("G21", "What a state contains.", "2026-10-11 (Q19)", "ruled",
     "\"A state at a moment is what the next moment depends on\"; \"Configuration (the expressions present at the "
     "moment, each at its position) and trace (what earlier moments leave behind) are named, readable parts, not an "
     "exhaustive definition\". \"Agents, L1 and L2 are not part of a configuration. Whether agents persist across "
     "moments is empirical.\" (S47, S54) No detector is supplied; whether a given system shows such a pattern is each "
     "application's empirical question."),
    ("G24", "Compatibility and entailment.", "2026-10-11 (Q20b, Q20c); lines P1 to P3 of Q20c are history since "
     "TC-020 (W-090, W-105)", "ruled, part ended",
     "\"Compatibility is not entailment (S31); the geometry supplies no entailment.\" \"Departure measures "
     "compatibility: zero departure is full, and greater departure is lower. A cell is compatible with A when it can "
     "be placed in A's space at all. Whether departure should be read along the ray from A through the cell (reading "
     "(c)) is not ruled.\" Placeability is all or nothing; compatibility falls strictly with departure, with no "
     "formula selected. His explanations with Q20c are explanation, not theory wording."),
    ("G25", "Whether the residual volume can reach zero.", "2026-10-11 (Q21)", "ruled",
     "\"no rule on whether the gap reaches zero. H1 (hypothesis): \"the surface is an asymptotic limit.\"\" (S50) The "
     "residual volume is at least 0; zero is neither excluded nor assumed. H1 is used only in results that state it "
     "as an assumption."),
    ("G26", "Installing Lean (a download).", "2026-10-11 (Q22)", "approved (install)",
     "**APPROVED**: a user-local install of elan, Lean 4 v4.34.0 and the matching Mathlib."),
    ("G29", "Whether direction and distance from the axis are true scales.", "2026-10-11 (Q18)", "ruled",
     "\"direction and departure are true scales too. The poles sit a quarter-turn apart: global 0°, output 90°, local "
     "180°, input 270°. This is a placement, not a claim of independence.\" (S49) The quarter-turn placement is his "
     "choice."),
    ("G28", "Whether L1 can switch infinitely often in a finite stretch.", "Closed without a ruling (reported to Will "
     "2026-10-11; to be reopened if he objects)", "closed without a ruling",
     "The State Law works window by window and needs no assumption on how often L1 switches. Only the theorem \"the "
     "cut windows cover every moment\" needs finitely many switches in a bounded stretch, and it is stated with that "
     "as its condition. If L1 switches at a moment with no record, the piece before it has no end record and is "
     "Unsigned (if L1 = 1 on it); the piece after it with L1 = 0 is Inoperative."),
    ("G27", "What an agent is.", "2026-10-11 (Q10, Q10a, Q10b); that ruling ended by W-018 (2026-10-22); answered "
     "2026-10-29 (W-054)", "answered again",
     "\"an agent is whatever drives what is expressed across cells toward a target pattern and back to it when "
     "disturbed, and is not itself a cell.\" \"An agent is not one cell and not a cluster of cells.\" \"Agents may "
     "contain smaller agents. [S48] Since an agent is not a set of cells (W-054), one agent containing another cannot "
     "be read as one set of cells inside another; what it does mean is not yet said.\" \"Agents are where an "
     "application may break L2 down and measure it; L2 is never computed from agents in the theory.\" **Not yet "
     "said** (approved §2): whether the earlier definition's clause on the degree of expression, which W-105 ended, "
     "has a cell counterpart; and \"Nothing here says how what is expressed at cells changes (W-050) or whether agents "
     "persist across moments.\" The identifier `GoalDirected` is kept; by his instruction the word \"feedback\" is not "
     "used. His words of 2026-10-11 are logged below under G27, as he asked."),
]


def main():
    t = P.read_text(encoding="utf-8")
    keep_from = t.index("## Open in the approved text")
    tail = t[keep_from:]
    counts = {}
    for r in ROWS:
        counts[r[3]] = counts.get(r[3], 0) + 1
    order = ["ruled", "ruled, part reopened", "ruled, part ended", "answered again", "approved (install)",
             "closed without a ruling"]
    assert set(counts) <= set(order), counts
    parts = [f"{counts[k]} {k}" for k in order if k in counts]
    status = (f"**Status.** The table has {len(ROWS)} rows, counted from its \"Standing\" column: " + ", ".join(parts) +
              ". Every ruling is RULED, not ratified. \"Ruled, part reopened\" means a later ruling reopened part of the "
              "answer (G08: containment of every cell, W-029, \"Idk yet\"); \"ruled, part ended\" means a later ruling "
              "ended part of it (G11: the cylinder, W-092; G24: lines P1 to P3); \"answered again\" means the "
              "2026-10-11 answer was ended or left open by a later ruling and a later answer of Will's stands "
              "(G07: W-018, W-093; G14: W-055; G27: W-054). A recommendation became a ruling only on Will's words. What "
              "the approved text leaves open today is listed in the last section, \"Open in the approved text\".")
    head = (
        "# Gaps: choices no ruling makes\n\n"
        "This page lists each point where formalizing the theory needed a choice that no ruling supplied, and the "
        "answer that stands now, in the approved text's words wherever it has them, with the conditions, reopenings "
        "and open parts that still hold. It adds no theory. The current model is stated in plain words in "
        "[theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md). "
        "The question-by-question record of 2026-10-11 (Will's words verbatim, the recommendations, the assessments, "
        f"and the dated notes added later) is kept word for word in [the history file]({HP}), section \"GAPS.md\" "
        "(moved there by [TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233); his words "
        "on G27 are also kept on this page, as he asked.\n\n" + status + "\n\n"
        "| ID | Gap | Ruled | Standing | As it stands now |\n|---|---|---|---|---|\n")
    rows = "".join(f"| {a} | {b} | {c} | {d} | {e} |\n" for a, b, c, d, e in ROWS)
    interior = (
        "\n**The interior construction (G32, G33).** It was adopted on 2026-10-12 and is recorded in APPROVALS.jsonl "
        "(INTERIOR, INTERIOR-SCOPE), RULES.md §E and the header of `Obelisk/Interior.lean`. Will ended it on "
        "2026-11-10: \"the angle test from A has no meaning. it does not belong in the theory.\" (W-091). Its Lean "
        "results stay as mathematics. For one point W-103 sets W-091 aside: among the proved results, the cone, "
        "continued without end below A, is its own dual under the pairing measured from A exactly at 45°, and \"no "
        "meaning is given here to the pairing\".\n\n")
    words = G27_WORDS.read_text(encoding="utf-8").strip()
    g27 = (
        "## G27: Will's words of 2026-10-11, logged here as he asked (history)\n\n"
        "His formal wording of 2026-10-11 ends \"log my words in GAPS under G27.\" These are his words on G27 of that "
        "day, verbatim, as they stood in this page's G27 section. They describe agents through content, which W-105 "
        "ended (\"there is no more \"content\"\"), and the definition they give was answered again by W-054; the "
        "current statement is the G27 row above. The agents' rulings and the session's assessments around them are in "
        f"[the history file]({HP}), section \"GAPS.md\".\n\n" + words + "\n\n")
    P.write_text(head + rows + interior + g27 + tail, encoding="utf-8")
    print(counts)


if __name__ == "__main__":
    main()
