"""tracker #224 part B (TC-046): move history out of RULES.md and THEORY.md, verbatim, into theory/history/.

Agent-written by an alpha-trion subagent of the head session b7231f99, 2026-11-14. Reads both pages as they stand at
the base commit 5ad45be9 (git show), so it can be re-run; every passage it takes out of a current page is asserted
to occur exactly once and is written, unchanged, inside a ```text block of a history file. It then writes the new
pages. Run from the repository root: python3 records/runs/20261114-claims-cleanup/tools/cleanup.py
"""
import json
import subprocess
from pathlib import Path

BASE = "5ad45be9"
ROOT = Path(__file__).resolve().parents[4]
RULES = "theory/formalization/RULES.md"
THEORY = "theory/THEORY.md"
H_NOTES = "theory/history/RULES-notes-20261114.md"
H_E = "theory/history/RULES-section-E-archived-20261114.md"
H_TH = "theory/history/THEORY-history-notes-20261114.md"
H_TH8 = "theory/history/THEORY-section-8-archived-20261114.md"


def base(path):
    return subprocess.run(["git", "show", f"{BASE}:{path}"], cwd=ROOT, check=True, capture_output=True,
                          text=True).stdout


def take(text, old, new=""):
    assert text.count(old) == 1, (text.count(old), old[:120])
    return text.replace(old, new)


def block(s):
    assert "```" not in s
    return "```text\n" + s.rstrip("\n") + "\n```\n"


HEAD = ("> **History, not current.** {what} Taken out of {page} on 2026-11-14 by "
        "[TC-046](../changes/TC-046-history-out-of-the-active-pages.md) (tracker #224); the rulings that ended "
        "it are {rulings}. The current statement is [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md), the approved "
        "text; [theory/current.md](../current.md) says where everything else stands.\n\n"
        "Agent-written frame (alpha-trion subagent of the head session `b7231f99`). Every passage below is copied "
        "word for word from `{page}` at commit `{base}`, inside a text block, so its links and formulas are kept as "
        "they stood and are not live here. Nothing here is theory.\n")

# ---------------------------------------------------------------- RULES.md
r = base(RULES)
lines = r.split("\n")
line3, line5 = lines[2], lines[4]
assert line3.startswith("Axioms, definitions,") and line5.startswith("**2026-11-14 ([TC-045]")
row = {l.split("|")[1].strip(): l for l in lines if l.startswith("| ")}
e_start = r.index("## E. The interior accounted from outside")
section_e = r[e_start:]
not_axiom_note = next(l for l in lines if l.startswith("*Note 2026-11-14 ([TC-045]") and "the list stands" in l)

new_top = (
    "Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. "
    "**R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers (GAPS.md, 2026-10-11). "
    "**ADDED** means no ruling supplies it. Will approved the encoding in five items (S52, 2026-10-11): \"I approved the "
    "formal encoding (RULES.md) in five items: A, space and windows; the State Law as a calculation; the geometry; "
    "states and the gap; what is left out and the encoding choices.\" Approved, not ratified ([STATUS.md](STATUS.md)).\n\n"
    "*Reading, 2026-11-14 (TC-046; agent-written):* the type and function names in the rows below (`Expression`, "
    "`place`, `config`, `expresses`) are the Lean's names from October (an expression as a unit is history, W-018, W-093), and the Lean does not link `Expression` to a "
    "cell (its `Placement` maps an expression to a content and to a place; see [LEAN.md](LEAN.md), the reading note at "
    "its top, gap (1)); the approved text ([CURRENT-POSITION.md](../CURRENT-POSITION.md)) says that the cell is the unit "
    "of space, one fixed spot, the same point at every moment at which it is present (W-093, W-018, W-090), with Will's "
    "caution: \"i want to err on the side of caution calling cells \"fixed\". in the physics sense yes we are doing "
    "coordinate transformation which i want to make clear.\" (W-101); that expression is what sits at a cell (W-093); "
    "that there is no content (W-105) and no cylinder (W-092); and that the angle test from A is not part of the "
    "theory (W-091). The dated notes that stood here, the rows taken out of sections A, B and D, and section E are "
    "history: [RULES-notes-20261114.md](../history/RULES-notes-20261114.md) and "
    "[RULES-section-E-archived-20261114.md](../history/RULES-section-E-archived-20261114.md)."
)
r2 = take(r, line3 + "\n\n" + line5, new_top)
r2 = take(r2, section_e, "")

new_rows = {
    "A6": "| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. "
          "Containment of every cell is not settled: asked \"must the envelope contain every cell?\", Will: \"Idk "
          "yet\" (W-029). Lean's `StateSpace` never encoded it (`drawn` does). | G08; D2 open | R (not settled) |",
    "A9": "| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | The configuration projection holds the expressions "
          "present at its moment, each at its position; each sits at a cell, the same point at every moment (W-090, "
          "W-093). | G07, G21; TC-020 | R |",
    "A13": "| A13 | `place e` is on or beyond the reference surface and is not the apex (by type); **for cells (TC-020, "
           "W-018, W-020): and `height (place e) < 1`** | Cells lie on or outside the cone (S13; G07; W-018), and "
           "expression sits at cells (W-093); the apex is reserved for A; a point level with A is not an occupant of "
           "A's space (\"sliding straight out would constitute another A altogether\", clarified \"I thought you meant "
           "level with A\"). This is an exclusion from the occupant domain, never a relation from an occupant to an "
           "Axiom (I02). `Cells.height_lt_one` encodes it; `Place.Outside` (the old encoding) still admits height 1 "
           "off the axis. | S13; S39; G07; review item 3 (Will 2026-10-11); TC-020 R1, R5 | R |",
}
for rid in ("A6", "A9", "A13"):
    r2 = take(r2, row[rid], new_rows[rid])
for rid in ("A10", "D9", "D10"):
    r2 = take(r2, row[rid] + "\n", "")
# T10 stays (review S3): its statement cell word for word; its plain-words cell restated as a History cell.
t10_cells = row["T10"].split(" | ")
assert t10_cells[2].startswith("History. This row read")
t10_cells[2] = ("History: the cylinder clauses are history (W-092: \"No cylinder. No need for it\"); no normalization "
                "built on the cylinder is a candidate and no formula is selected (S45). The cone's volume, `vol cone = "
                "π/3`, stands, and the Lean theorem stands as mathematics.")
r2 = take(r2, row["T10"], " | ".join(t10_cells))
r2 = take(r2, not_axiom_note,
          "Nor, in the approved text, is any of these an axiom: the drawing rule of the state space (\"Its drawing "
          "rule stays open\"); a cylinder (\"No cylinder. No need for it\", W-092); a law of either field or of the "
          "boundary (\"No law of either field or of the boundary is chosen.\", W-105); a formula for activation (L2 "
          "stays given from outside: \"Keep it given from outside\", W-055).")
r2 = r2.rstrip("\n") + "\n\n## History (not current)\n\nThe notes of 2026-10-22 to 2026-11-14 and the rows A10, D9, " \
     "D10 as they stood are in [RULES-notes-20261114.md](../history/RULES-notes-20261114.md); section E, " \
     "the interior accounted from outside, ended by W-091 (TC-036), W-085 to W-087 (TC-032) and W-090, is in " \
     "[RULES-section-E-archived-20261114.md](../history/RULES-section-E-archived-20261114.md).\n"

notes = ["# RULES.md: the dated notes and withdrawn rows, as they stood before 2026-11-14\n",
         HEAD.format(what="The ruling-by-ruling notes at the top of RULES.md, the note under its \"Deliberately not "
                     "axioms\" list, and the rows of sections A, B and D that were withdrawn, ended or reworded.",
                     page=RULES, base=BASE,
                     rulings="W-016 to W-029 (TC-020), W-085 to W-088 (TC-032, TC-033), W-089 (TC-034), W-090 "
                     "(TC-035), W-091 (TC-036), W-092 (TC-037), W-093 (TC-038) and W-105 (TC-044, TC-045)"),
         "\n## The two paragraphs at the top of the file (its lines 3 and 5)\n\n", block(line3), "\n", block(line5),
         "\n## The note under \"Deliberately not axioms\"\n\n", block(not_axiom_note),
         "\n## Rows of sections A, B and D as they stood\n\n"
         "A10, D9 and D10 were withdrawn on 2026-10-22 (TC-020; their register rows were retired then). A6, A9, A13 and "
         "T10 were kept and their plain words restated, A13's statement cell without \", i.e. tilt from A in [45°, "
         "90°)\" (the measures from A are quantities only, W-091); the rows are copied here as they stood.\n\n"]
for rid in ("A6", "A9", "A10", "A13", "D9", "D10", "T10"):
    notes += [f"**{rid}**\n\n", block(row[rid]), "\n"]

e_hist = ["# RULES.md section E: the interior accounted from outside, as it stood\n",
          HEAD.format(what="Section E of RULES.md (E1 to E6), the interior built on the angle test from A.",
                      page=RULES, base=BASE,
                      rulings="W-091 (TC-036: \"the angle test from A has no meaning. it does not belong in the "
                      "theory.\"), W-085 to W-087 (TC-032, for E3) and W-090 (TC-035, for the rows that move cells); "
                      "one condition built on the pairing is in the approved text's proved results (W-103, item 5), "
                      "and no row below is restored by it"),
          "\n", block(section_e),
          "\n## The register's words for one row above\n\nThe claims register (`theory/CLAIMS.jsonl`) records the "
          "E4 item \"Unchanged\" (CL-179) by its approved words, without the amendment the line carried; those words, "
          "copied from the register at `" + BASE + "`:\n\n",
          block(next(json.loads(l)["statement"] for l in base("theory/CLAIMS.jsonl").splitlines()
                     if json.loads(l)["id"] == "CL-179"))]

# ---------------------------------------------------------------- THEORY.md
t = base(THEORY)
paras = t.split("\n\n")


def para(start):
    found = [p for p in paras if p.startswith(start)]
    assert len(found) == 1, (start, len(found))
    return found[0]


th = {}  # section heading -> list of verbatim passages
t2 = t


def move(section, passage, replacement=""):
    global t2
    th.setdefault(section, []).append(passage)
    t2 = take(t2, passage, replacement)


s1 = "## 1. What the model represents"
s3 = "## 3. Cells, state, and observation"
s4 = "## 4. The reference geometry, \"Cone and departure\""
s5 = "## 5. Activation: L2"
s10 = "## 10. What an application must supply"
s11a = "## 11. Results, hypotheses, and open questions, \"The asymptotic hypothesis\""
s11b = "## 11. Results, hypotheses, and open questions, \"Other open work\""

move(s1, "\n\n" + para("*History.* On 2026-10-22 Will ruled"))
move(s3, "\n\n" + para("*History (TC-020, W-017, W-024, W-025, W-026; ended by W-090).*"))
move(s3, "\n\n" + para("*History (TC-020, TC-023; ended by W-093 and W-105).*"))
move(s3, "\n\n" + para("*History (W-008; TC-020, TC-026).*"))
move(s3, " *History:* \"at the level of the theory, identity is by label\" (TC-020, W-026) was withdrawn with W-026 by "
         "W-090.")
move(s4, "\n\n" + para("*History ([TC-033]"))
move(s4, "\n\n" + para("*History (TC-020, W-017, W-024, W-025; ended by W-090).*"))
move(s5, "\n\n" + para("*History (TC-020, W-019).*"))
move(s5, " *History:* from 2026-10-22 to 2026-10-29 whether $L2$ might be computed from cells by a declared aggregation "
         "was open (TC-020, D5: \"Unsure\").")
move(s5, " *History:* from 2026-10-22 to 2026-10-29 what an agent is was open (TC-020, D4).")

# Section 10: the bound list (CL-188) and the note on it.
lst = para("An application must declare, as applicable to the result it seeks:") + "\n\n" + \
      "\n".join(l for l in t.split("\n") if l.startswith(("1. **Scope", "2. **Objects", "3. **Coordinates",
                                                             "4. **State space", "5. **Records", "6. **Activation",
                                                             "7. **Normalization", "8. **Evidence"))) + "\n\n"
# Review M1: the list (CL-188, W-010) stays word for word; one dated reading sentence follows it.
reading10 = ("*Reading, 2026-11-14 (TC-046; agent-written):* item 2 is read with Will's \"there is no more "
             "\"content\"\" (W-105) and the approved text's \"Each application declares cell identity across "
             "records.\"; item 4's drawing rule is read with the approved text's \"Its drawing rule stays open\" "
             "(TC-032).\n\n")
t2 = take(t2, lst, lst + reading10)
sec10_note = t[t.index(" The list above is Will's approved wording (W-010)"):]
sec10_note = sec10_note[:sec10_note.index("\n")]
move(s10, sec10_note)

move(s11a, "\n\n" + para("*Archived 2026-11-10 ([TC-032](changes/TC-032-archive-tent-and-envelope-measure.md); W-086, "
                         "W-087), note by the Claude Code session"))
move(s11b, "\n" + next(l for l in t.split("\n") if l.startswith("- selection and evaluation of exterior drawing rules;")))
move(s11b, "\n\n" + para("The circle-segment formula is Lean-proved for one occupant point"))

# Section 8 whole, replaced by what the approved text says now.
s8_start = t2.index("## 8. The interior accounted for by cells")
s8_end = t2.index("## 9. Work and governing dynamics")
section8 = t2[s8_start:s8_end]
new8 = (
    "## 8. The inside of the cone\n\n"
    "The cone and its interior are theoretical reference geometry. What is spread over the system is, in Will's words, "
    "\"an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring "
    "to as surface).\" (W-105; §3). How the two fields and the boundary behave is not stated in the approved text: it is "
    "to be derived from how such things work in the natural world and then tested. No law of either field or of the "
    "boundary is chosen (W-105). Beyond what the inside is, what it holds and how it moves are open: TC-044 lists \"How the inside moves, and how "
    "the outside moves.\" as open (TC-044, \"What stays open\", item 3).\n\n"
    "Will: \"the angle test from A has no meaning. it does not belong in the theory.\" (W-091). Measure height and "
    "horizontal distance in one unit. The meaning of the 45° angles remains open. A remains the apex and is not "
    "computed from the expressions. Among the proved results, item 5 states one condition on the cone and the pairing: \"the cone, continued "
    "without end below A, is its own dual under the pairing that weights depth by c\", and \"With height and "
    "horizontal distance in one unit (c = 1), all four hold exactly at 45°.\" For that one point Will's yes "
    "\"sets aside his ruling \"the angle test from A has no meaning. it does not belong in the theory.\" (W-091); no "
    "meaning is given here to the pairing.\" (W-103, item 5).\n\n"
    "The construction of the interior that stood in this section is history, ended by W-091 (TC-036): "
    "[THEORY-section-8-archived-20261114.md](history/THEORY-section-8-archived-20261114.md).\n\n"
)
t2 = take(t2, section8, new8)

th_hist = ["# THEORY.md: the history paragraphs of its active sections, as they stood\n",
           HEAD.format(what="The History paragraphs and sentences of the active sections of THEORY.md, the note "
                       "beside section 10's list (the list itself stays on the page), and the archived passages of section 11.",
                       page=THEORY, base=BASE,
                       rulings="W-090, W-092, W-093 and W-105 for the History paragraphs (each names its own), and W-086, W-087 and W-091 for the "
                       "archived passages of section 11"),
           "\nEach passage is listed under the heading of the section it came from, in the order it stood.\n"]
for section, items in th.items():
    th_hist.append(f"\n## {section}\n\n")
    for item in items:
        th_hist += [block(item.strip("\n")), "\n"]

th8_hist = ["# THEORY.md section 8: the interior accounted for by cells, as it stood\n",
            HEAD.format(what="Section 8 of THEORY.md, the construction of the interior from the angle test from A, "
                        "with its notes of 2026-11-10 and 2026-11-14.", page=THEORY, base=BASE,
                        rulings="W-091 (TC-036: \"the angle test from A has no meaning. it does not belong in the "
                        "theory.\"), W-085 to W-087 (TC-032, for its subsection on the exterior) and W-090 (TC-035, "
                        "for the cells that move along rays and turn); one condition built on the pairing is in the "
                        "approved text's proved results (W-103, item 5)"),
            "\n", block(section8)]

out = {RULES: r2, THEORY: t2, H_NOTES: "".join(notes), H_E: "".join(e_hist), H_TH: "".join(th_hist),
       H_TH8: "".join(th8_hist)}
for path, text in out.items():
    (ROOT / path).write_text(text, encoding="utf-8")
    print("wrote", path, len(text.split()), "words")
print("RULES words", len(r.split()), "->", len(r2.split()), "; THEORY words", len(t.split()), "->", len(t2.split()))
