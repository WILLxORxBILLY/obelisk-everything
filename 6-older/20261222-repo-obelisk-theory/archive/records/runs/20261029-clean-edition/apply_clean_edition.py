# tracker #106: TC-029, the clean edition of theory/CURRENT-POSITION.md (W-067, Will, 2026-10-29, "Yes, both").
#
# Reads the committed carrier (it must be byte-identical to commit 1b25041, sha256 27eb5bfe...), writes the clean
# edition in place and writes theory/history/CURRENT-POSITION-superseded.md, which holds every changed or removed
# line verbatim with its original line number, its date and the ruling that superseded it.
#
# Layout rule: lines 1-270 keep their numbers (a removed line becomes an empty line, so no line before 271 moves:
# the register's claim successions, the claim-map binding "CP L73" and the comparison table cite these numbers).
# Old line 271 is split into five paragraphs (new lines 271-279); old lines 272-285 move down by 8 (new 280-293).
#
# Review fixes (tracker #106, review.md findings 1, 3 and 7; the head's brief of 2026-10-29): line 98 and line 100 no
# longer point at the results moved to history; at line 277 the clauses "and a test on real motion is to decide" and
# ", so a test built on the package now could choose only among three" move to history under W-051 ("Favored only");
# W-055's two sentences from the old line-120 note stand again, at line 273, after the sentence recording W-055.
#
# W-069 (Will, 2026-10-29: "i approve the organizational cleanup separately from any changed mathematical claims."):
# the edition is made purely organizational. The results of the 12 October adoption proved for the fixed-ray encoding
# (old lines 96, 97 and the two outside-link sentences of line 100) stand again in the current text, word for word,
# each after the lead-in "Fixed-ray encoding, inapplicable to cells (...):" in words the old lines already use; line 77
# keeps "except where a bullet is marked inapplicable to cells"; lines 97 and 100 keep their cell sentences and point
# back at the restored results as before; the §2a list returns to the old layout (96, 97, 98). Every other rewrite was
# classified; the one that changed a claim's scope (line 35's "Nothing here says how cells move (W-050) or whether
# agents persist across moments.", dropped) is reverted and held as a question for Will in MATH-CHANGES-HELD.md.
#
# Usage: python3 -I apply_clean_edition.py <repository root>
# Refuses to run on any other input, and refuses to overwrite an existing history file.
import hashlib
import sys
from pathlib import Path

ROOT = Path(sys.argv[1])
CP = ROOT / "theory/CURRENT-POSITION.md"
HIST = ROOT / "theory/history/CURRENT-POSITION-superseded.md"
BASE = "1b2504149110723d1c25275c20bf64f3aeb21770"
OLD_SHA = "27eb5bfe3e2312f51277e3c731a936bbc8eda64c22d03790f4248b107fdd9452"

raw = CP.read_bytes()
assert hashlib.sha256(raw).hexdigest() == OLD_SHA, "CURRENT-POSITION.md is not the committed text at 1b25041"
assert not HIST.exists(), "history file already exists"
old = raw.decode("utf-8").split("\n")
assert old[-1] == "" and len(old) == 286, len(old)  # 285 lines and a final newline
L = lambda n: old[n - 1]

TC018 = "([TC-018](changes/TC-018-trace-enters-transition-law-only.md)) [W-014]"
TC020_LINK = "[TC-020](changes/TC-020-cells-are-the-fundamental-units.md)"

# ----------------------------------------------------------------------------------------------- the new lines
NEW = {}

NEW[5] = (
    "This edition incorporates the S53 prose, the later interior adoption, and the bounded state/reference/observation "
    "clarification in [TC-017](changes/TC-017-state-reference-observation-clarification.md). Will's cell rulings of "
    f"2026-10-22 ({TC020_LINK}; W-016 to W-029) and his later rulings are applied in the text; every superseded "
    "sentence is moved to [theory/history/CURRENT-POSITION-superseded.md](history/CURRENT-POSITION-superseded.md) "
    "with its date and the ruling that replaced it ([TC-029](changes/TC-029-clean-edition.md); W-067), and nothing "
    "TC-020 lists as open is decided here. The original [S53 prose](current-source/s53/CURRENT-POSITION.md) is "
    "unchanged. [SOURCE-MAP.json](current-source/SOURCE-MAP.json) binds the claims and rulings to their source "
    "records. The companion APPLICATIONS-AND-SOURCE-HISTORY.md (file not in this repository) separates applications "
    "and history. [Formalization status](formalization/STATUS.md) limits the proof claims.")

NEW[7] = "The closeout register, ideate-closeout-669/OBLIGATIONS.md (file not in this repository), tracks unfinished"

NEW[23] = (
    "Will: \"expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. "
    "it's \"cells\" and those are the fundamental units.\" The cell is the one unit; expression and content are no "
    "longer units. [W-018]")

NEW[25] = (
    "A cell is both what persists and what is placed; it is located at a point outside the cone with coordinates on "
    "the three axes, one point per moment at which it is present. \"no, nothing can be placed inside the cone.\" "
    "(W-016): the interior is an accounted region (§2a), not a place cells are. [W-016; W-018]")

NEW[27] = (
    "- cells may sit exactly on the surface, except at the apex, which is A itself and reserved for A. [S49] A cell "
    "is never level with A: an off-axis point at height 1 is not an occupant of A's space (Will, 2026-10-22: \"In "
    "theory, sliding straight out would constitute another A altogether\", clarified \"Wait I thought you meant level "
    "with A\"). The cell domain is height < 1. This is an exclusion from the occupant domain, not a relation from an "
    "occupant to an Axiom. [W-020]")

assert L(31).count('; "expressions" before TC-020') == 1
NEW[31] = L(31).replace('; "expressions" before TC-020', "")

NEW[35] = (
    "- an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a "
    "cell. Its reference configuration is an attractor: the target pattern toward which the cells it moves tend and "
    "return when disturbed. The reference configuration is distinct from the present configuration and from A. An "
    "agent is not one cell and not a cluster of cells. History-dependent response does not itself establish target "
    "change. If an application gives a target its own dynamics, those dynamics and their evidence must be explicit "
    "in its state model; no universal target-adaptation law is selected, and the fixed-target case remains. "
    "[S48; S54] Will answered \"3\" on 2026-10-29, choosing this reading (W-054). The reading put to Will does not "
    "mention the clause \"to some varying degree, that content is expressed\" of the earlier definition; whether it "
    "has a cell counterpart is not yet said. Nothing here says how cells move (W-050) or whether agents persist across "
    "moments.")

NEW[37] = (
    "Agents may contain smaller agents. [S48] Since an agent is not a set of cells (W-054), one agent containing "
    "another cannot be read as one set of cells inside another; what it does mean is not yet said.")

NEW[49] = (
    "- direction around the axis gives the local/global and input/output mix. Distance beyond the cone's surface is "
    "the cell's departure. [S49] A cell's direction may change between moments (\"Can change\", W-024). [W-024]")

NEW[59] = ("- height is a true scale from 0 (material end) to 1 (A); equal steps are equal amounts. Where expressions "
           "land on it is the application's mapping. [S49]")

NEW[61] = (
    "Will: \"we're ditching the fixity of the height when measuring the departure ray.\", read with his answer "
    "\"Different heights at different moments\" and, for azimuth, \"Can change\". A cell's height and direction may "
    "both differ between moments. Departure is still measured from the surface at the cell's current height "
    "(d = r − (1 − h)); the measuring frame is A (\"We can still measure distance from the surface even if that isn't "
    "the reference point\", W-023; \"We can use distance from A as the way to measure and then triangulate our way to "
    "\"3\", W-022, message cut off). Departure measures compatibility: zero departure is full, and greater departure "
    "is lower. A cell is compatible with A when it can be placed in A's space at all. Whether departure should be "
    "read along the ray from A through the cell (reading (c)) is not ruled. [S51; W-017; W-022; W-023; W-024; W-025]")

S69 = L(69).split(" **Containment of every cell reopened")[0]
assert S69.endswith("Its drawing rule stays open (§12). [S50; S54]")
NEW[69] = (S69 + " Containment of every cell is not settled: asked \"must the envelope contain every cell?\", Will: "
           "\"Idk yet\". His three earlier approvals of the condition (Q14, REVIEW item 4, W-010) stand as history, and "
           "Lean's `StateSpace` never encoded it. [W-029]")

assert L(77).count("Since 2026-10-22 (TC-020) the occupant is the cell; \"expression\" below is the adoption's own wording "
                   "and reads \"cell\" except where a bullet is marked inapplicable to cells.") == 1
NEW[77] = L(77).replace(
    "Since 2026-10-22 (TC-020) the occupant is the cell; \"expression\" below is the adoption's own wording and reads "
    "\"cell\" except where a bullet is marked inapplicable to cells.",
    "The occupant is the cell (TC-020); \"expression\" below is the adoption's own wording and reads \"cell\" except "
    "where a bullet is marked inapplicable to cells.")

assert L(95).count("*For cells (TC-020):* the ordering") == 1
NEW[95] = L(95).replace("*For cells (TC-020):* the ordering", "For cells (TC-020) the ordering")
# W-069: the fixed-ray results stand again, word for word, each after a lead-in in the old lines' own words.
MARK = "Fixed-ray encoding, inapplicable to cells"
R96 = "For a finite state with fixed content rays, only each content's outermost expression affects the interior."
assert L(96) == f"- {R96} *Inapplicable to cells (TC-020, W-017, W-025):* a cell has one position per moment."
NEW[96] = f"- {MARK} (TC-020, W-017, W-025): {R96}"
R97 = ("A rise in interior residual requires some content to appear or move out. A fall requires some content to cease "
       "or move in. These are necessary conditions, not sufficient conditions for a strict change.")
C97 = ("with height and azimuth free this is not a complete route list; a single cell moving inward can raise the "
       "interior residual, and a turn raises it with no appearance, cessation or tilt change (witnesses in "
       "Obelisk/Cells.lean). The Lean theorems stand for the fixed-ray encoding.")
assert L(97) == f"- {R97} *Inapplicable to cells (TC-020, W-017, W-024, W-025):* {C97}"
NEW[97] = (f"- {MARK} (TC-020, W-017, W-024, W-025): {R97} For cells (TC-020, W-017, W-024, W-025), with height and "
           "azimuth free, this is not a complete route list: a single cell moving inward can raise the interior "
           "residual, and a turn raises it with no appearance, cessation or tilt change (witnesses in "
           "Obelisk/Cells.lean). The Lean theorems stand for the fixed-ray encoding.")
assert L(98).endswith(" *For cells this is the ordering that survives.*")
NEW[98] = L(98).replace(" *For cells this is the ordering that survives.*", " For cells this is the ordering that survives.")

R100A = ("With the same dominance-respecting drawing rule at both records, the outside gap has the corresponding "
         "necessary event conditions.")
R100B = "Strict opposite changes of the two residuals require a mixed window."
assert L(100).startswith(f"The outside links retain their conditions. {R100A} {R100B} Under the hull or shadow rule")
NEW[100] = (
    f"The outside links retain their conditions. {MARK} (TC-020): {R100A} {MARK} (TC-020): {R100B} Under the hull or "
    "shadow rule, the zero sets agree. The formal "
    "never-zero encoding of H1 then has an equivalent interior form. These statements retain their finiteness, "
    "measurability and volume conditions. They do not prove the approach part of the asymptotic hypothesis. For cells "
    "(TC-020), the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules: one cell "
    "moving from (3,0,0) to (0.05,0,0.99) raises the interior share while the hull gap falls, with "
    "no appearance or cessation (Obelisk/Cells.lean). The zero-set agreement and the H1 equivalence stand as positional "
    "facts. The hull is no longer a candidate for the rule L3 is built on (Will: \"no i don't believe so\" to counting "
    "the space bridged between two cells as gap, W-028); it stays as mathematics and as the witness for the zero-set "
    "results. The shadow rule remains a candidate; no rule is selected. [W-028]")

OLD_ID = ("Each application declares content identity across records (for cells: the application declares how it "
          "identifies the same cell across records; at the level of the theory identity is by label, \"same cell\", "
          "W-026).")
assert L(102).count(OLD_ID) == 1
NEW[102] = L(102).replace(OLD_ID, "Each application declares cell identity across records; at the level of the theory "
                                  "identity is by label (\"same cell\", W-026).")

NEW[108] = (
    "Will: \"activation is what L2 is measuring.\" and \"L2 is a degree\": a system of identical cells at activation x "
    "has L2 = x whatever their number. Whether a cell with activation 0 is present in the configuration is open "
    "(D13). [W-019; W-027]")

NEW[110] = L(110).split(" **The bold S24 sentence above is superseded")[0]
assert NEW[110].endswith("[C07; S34; the L2 source check identified in `current-source/SOURCE-MAP.json`]")
NEW[120] = L(120).split(" Whether L2 may instead be computed")[0]
assert NEW[120] == "- the theory receives L2 as one value per window, or missing, and never computes it. [S44]"
NEW[122] = L(122).split(" (The agent's referent is open")[0]
assert NEW[122] == ("Agents are where an application may break L2 down and measure it; L2 is never computed from agents "
                    "in the theory. [S48]")

NEW[140] = ("A reading belongs to its stretch and is never added to another; there is no additivity "
            "requirement on readings (Will: \"No\"). [W-038]")

DUPLICATES = {140: 33, 146: 118, 150: 19, 154: 120, 245: 152, 247: 122}  # removed line -> kept line
for gone, kept in DUPLICATES.items():
    # The same words; a copy may differ only by its list marker "- " and its trailing ruling tag.
    strip = lambda t: t.removeprefix("- ").replace(" [S44]", "").replace(" [S46]", "").replace(" [S48]", "")
    assert strip(L(gone)) == strip(NEW.get(kept, L(kept))), (gone, kept)  # the kept line as it now stands
    if gone != 140:
        NEW[gone] = ""

# Old line 271 becomes five paragraphs.
assert L(271).count(TC018) == 1
P1 = L(271).split(TC018)[0] + TC018
P2 = (
    f"The cell rulings of 2026-10-22 ({TC020_LINK}) settle the unit (the cell), the withdrawal of height and azimuth "
    "fixity, the occupant domain (height below 1), the measuring frame (A, with surface distance derived), L2 as "
    "activation and as a degree, and cell identity by label. They leave open, in Will's words, containment of every "
    "cell (\"Idk yet\"), two cells at one point (\"unclear\"), coverage beside L2 (\"i'm not sure on 2\"), and the "
    "presence of an activation-0 cell and cell size (\"i don't know these things.\"). Of the items they left open, "
    "what an agent is and agent form are answered (Will, \"3\", W-054), and whether L2 may be computed from cells is "
    "answered (Will, \"Keep it given from outside\", W-055). An application may measure activation, or break it down, "
    "as it declares; the theory's L2 is the value it supplies. The aggregation characterization filed in TC-020 stays "
    "evidence only and does not apply. [W-016–W-029]")
P_W050 = ("The theory itself does not say how cells move. That cells move down the slope of the extra room around the "
          "cone is a hypothesis under test, not a claim of the theory (Will: \"The second\"). [W-050]")
P3 = (
    "The drawing rule stays unselected: the fan or conic rule is excluded because its gap is constant along rays from "
    "A (\"Well yes L3 will have measurably changed but that's the point\", W-021), and the convex hull is dropped as an "
    "L3 candidate (W-028). Will, to which drawings stay in play: \"The four\" (W-040). The candidates are shadow, "
    "sector, Minkowski and fin; the reach (a straight-down 45° cone below each place), which the register had listed "
    "beside the shadow, is not a candidate and stays as a witness inside the proofs (its drawing lies inside the "
    "Minkowski drawing for places in the slab, Lean `drawn_reach_subset_sweep`). Nothing is chosen among the four; "
    "the tent stays the working default (W-031). The package draws three of the four (tent, sector, sweep); the fin "
    "is not built. [W-021; W-028; W-031; W-040]")
P_W052 = ("The thin standing drawing (the fin) stays among the drawings in play as listed but unbuilt; no shape is "
          "picked for it and no build is scheduled. Will does not yet say what should be true of the extra room around "
          "a point that would make one drawing right and the others wrong; no purpose for the drawing is adopted "
          "(Will: \"Leave it, and I do not know yet\"). [W-052]")
assert L(275).endswith(" (Containment of every cell is reopened, W-029.)")
NEW275 = L(275).replace(" (Containment of every cell is reopened, W-029.)",
                        " Containment of every cell is not settled (W-029).")

# ----------------------------------------------------------------------------------------------- assemble
new = []
for n in range(1, 286):
    if n == 271:
        new += [P1, "", P2, "", P_W050, "", P3, "", P_W052]
    elif n == 275:
        new.append(NEW275)
    else:
        new.append(NEW.get(n, L(n)))
new.append("")
CP.write_text("\n".join(new), encoding="utf-8")

# ----------------------------------------------------------------------------------------------- history file
W = {  # Will's verbatim words, as theory/APPROVALS.jsonl records them
    "W-014": "1", "W-016": "no, nothing can be placed inside the cone.",
    "W-017": "we're ditching the fixity of the height when measuring the departure ray.",
    "W-018": "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. "
             "it's \"cells\" and those are the fundamental units.",
    "W-019": "activation is what L2 is measuring.",
    "W-020": "In theory, sliding straight out would constitute another A altogether",
    "W-024": "Can change", "W-025": "Different heights at different moments", "W-026": "same cell",
    "W-027": "L2 is a degree", "W-028": "no i don't believe so", "W-029": "Idk yet", "W-040": "The four",
    "W-051": "Favored only",
    "W-050": "The second", "W-054": "3", "W-055": "Keep it given from outside", "W-067": "Yes, both",
    "W-069": "i approve the organizational cleanup separately from any changed mathematical claims.",
}
def rulings(*keys):
    return "; ".join(f"{k} (Will: \"{W[k]}\")" for k in keys)

ENTRIES = [
    # (old line, section, what happened (date, ruling keys), where the current content now stands)
    (5, "opening", "2026-10-29", ("W-067",),
     "The sentence saying the rulings are applied as dated notes beside the old sentences no longer describes the "
     "text: this edition moves superseded sentences and dated notes here instead (W-067). The link to the companion "
     "APPLICATIONS-AND-SOURCE-HISTORY.md pointed at a file not in this repository; it is now named, not linked.",
     "line 5"),
    (7, "opening", "2026-10-29", ("W-067",),
     "The link to the closeout register pointed at ../ideate-closeout-669/OBLIGATIONS.md, a file not in this "
     "repository; it is now named, not linked. Lines 8 and 9 are unchanged.", "line 7"),
    (23, "2", "2026-10-22", ("W-018",),
     "Expression is no longer the unit: the cell is. This paragraph was superseded on 2026-10-22; the line-25 note "
     "\"The preceding paragraph is superseded\" referred to it (the register row CL-005 carries W-018's words as its "
     "statement, revised from this text).", "line 23 (Will's words and the sentence \"The cell is the one unit; "
     "expression and content are no longer units.\")"),
    (25, "2", "2026-10-22", ("W-016", "W-018"),
     "S47's two sentences (content occupies the space through its expressions; an expression is how content "
     "manifests) were superseded on 2026-10-22. The two dated notes of TC-020 on this line are moved here; their "
     "current sentences stand at lines 23 and 25.", "lines 23 and 25"),
    (27, "2", "2026-10-22", ("W-018", "W-020"),
     "\"expressions may sit exactly on the surface\" now reads \"cells may sit exactly on the surface\" (the TC-020 note "
     "\"for cells the same holds\"); the note's words on the occupant domain stand at line 27 without the framing "
     "\"for cells the same holds, and in addition\".", "line 27"),
    (31, "2", "2026-10-22", ("W-018",),
     "The dated aside '; \"expressions\" before TC-020' is moved here; the sentence otherwise stands unchanged.",
     "line 31"),
    (35, "2", "2026-10-22 and 2026-10-29", ("W-018", "W-054", "W-069"),
     "The definition \"an agent is what works on content such that, to some varying degree, that content is "
     "expressed\" and \"its expression pattern\" lost their referent on 2026-10-22 (W-018: content and expression are "
     "no longer units; the TC-020 referent note, Will \"Unsure\" on D4). On 2026-10-29 Will chose the reading that an "
     "agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell "
     "(W-054, TC-026). The definition now stands in that form, with cells in place of content and expression as the "
     "things worked on; the sentences TC-026's note added are at lines 35 and 37. The note's last sentence, \"Nothing "
     "here says how cells move (W-050) or whether agents persist across moments.\", stands word for word at the end "
     "of line 35: it limits what the definition says, so under W-069 it stays (it had been dropped in the first "
     "edition; see records/runs/20261029-clean-edition/MATH-CHANGES-HELD.md).", "lines 35, 37, 275"),
    (37, "2", "2026-10-22 and 2026-10-29", ("W-018", "W-054"),
     "The second sentence, \"The theory names no smallest unit of content.\", was reversed on 2026-10-22 (W-018: cells "
     "are the fundamental units, line 23). The TC-020 note (first sentence pending D4) was answered on 2026-10-29 "
     "(W-054); TC-026's note is moved here and its last sentence stands at line 37.", "lines 23 and 37"),
    (49, "2", "2026-10-22", ("W-018", "W-024"),
     "\"the expression's departure\" now reads \"the cell's departure\" (the TC-020 note \"For cells (TC-020) the same "
     "two readings hold\"); the note's sentence on direction stands at line 49.", "line 49"),
    (59, "2", "2026-10-22", ("W-017", "W-024", "W-025"),
     "The TC-020 note on this line concerned the ray paragraph below it (line 61), not this bullet. It is moved here; "
     "its current sentences stand at line 61. The bullet itself is unchanged, as it was before the note.", "line 61"),
    (61, "2", "2026-10-22", ("W-017", "W-024", "W-025"),
     "\"Content fixes the ray (height and direction) at every moment; its expressions differ only in departure along "
     "it.\" was superseded on 2026-10-22 (fixity of height and azimuth withdrawn). \"Content is compatible with A when "
     "it can be placed in A's space at all.\" now reads for cells (the line-59 note: \"a cell is compatible with A when "
     "it can be placed in A's space at all\"). The second sentence stands unchanged at line 61.", "line 61"),
    (69, "2", "2026-10-22", ("W-029",),
     "The dated framing \"**Containment of every cell reopened 2026-10-22 (TC-020, W-029).**\" and \"the condition is "
     "not settled while this stands\" are moved here; the note's content stands at line 69.", "line 69"),
    (77, "2a", "2026-10-22", ("W-018", "W-069"),
     "\"Since 2026-10-22\" is moved here. The clause \"except where a bullet is marked inapplicable to cells\" stays: "
     "the results of old lines 96 and 97 stand in the text, marked inapplicable to cells (W-069).", "line 77"),
    (95, "2a", "2026-10-22", ("W-017", "W-024", "W-025"),
     "The note's italic framing \"*For cells (TC-020):*\" is moved here; the note's sentence stands at line 95.",
     "line 95"),
    (96, "2a", "2026-10-22", ("W-017", "W-025", "W-069"),
     "The italic note \"*Inapplicable to cells (TC-020, W-017, W-025):* a cell has one position per moment.\" is moved "
     "here. The result, from the 12 October interior adoption, stands at line 96 word for word after the lead-in "
     "\"Fixed-ray encoding, inapplicable to cells (TC-020, W-017, W-025):\": it is proved for the fixed-ray encoding "
     "and does not hold for cells, since a cell has one point per moment (line 25). Under W-069 it is not removed from "
     "the current text.", "line 96"),
    (97, "2a", "2026-10-22", ("W-017", "W-024", "W-025", "W-069"),
     "The italic note framing \"*Inapplicable to cells (TC-020, W-017, W-024, W-025):*\" is moved here. The three "
     "result sentences, from the 12 October interior adoption, stand at line 97 word for word after the lead-in "
     "\"Fixed-ray encoding, inapplicable to cells (TC-020, W-017, W-024, W-025):\". The note's sentences follow them as "
     "\"For cells (TC-020, W-017, W-024, W-025), with height and azimuth free, this is not a complete route list: "
     "...\" and \"The Lean theorems stand for the fixed-ray encoding.\" Under W-069 none of this is removed from the "
     "current text.", "line 97"),
    (98, "2a", "2026-10-22", ("W-017", "W-024", "W-025"),
     "The italic framing of \"*For cells this is the ordering that survives.*\" is moved here; the sentence stands at "
     "line 98 in plain type.", "line 98"),
    (100, "2a", "2026-10-22 and 2026-10-27", ("W-017", "W-024", "W-025", "W-028", "W-040", "W-069"),
     "\"With the same dominance-respecting drawing rule at both records, the outside gap has the corresponding "
     "necessary event conditions.\" and \"Strict opposite changes of the two residuals require a mixed window.\" fail "
     "as claims for cells (TC-020) and are proved for the fixed-ray encoding; under W-069 each stands at line 100 word "
     "for word after the lead-in \"Fixed-ray encoding; for cells the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules (TC-020):\". The note's date framing "
     "\"**For cells, 2026-10-22 (TC-020):**\" is moved here; its sentence stands as \"For cells (TC-020), the "
     "necessary-event and mixed-window sentences fail as claims under the hull and shadow rules: one cell moving "
     "...\". \"The hull and shadow rules remain candidates.\" was superseded on 2026-10-22 "
     "(W-028: the hull is dropped). \"the field is recorded in TC-020 and\" was superseded on 2026-10-27 by W-040 (the "
     "four drawings, line 277). The note's other sentences stand at line 100.", "lines 100 and 277"),
    (102, "2a", "2026-10-22", ("W-018", "W-026"),
     "\"Each application declares content identity across records (for cells: ...)\" now reads \"cell identity\" "
     "(the TC-020 aside); the aside's words stand at line 102.", "line 102"),
    (108, "3", "2026-10-22", ("W-019", "W-027"),
     "S24's bold gloss was superseded on 2026-10-22: it rested on content and expression as units and is withdrawn as "
     "a gloss (the line-110 note). Will's words now stand at line 108 (the register row CL-038 carries W-019's words "
     "as its statement, revised from this text).", "line 108"),
    (110, "3", "2026-10-22", ("W-019", "W-027"),
     "The TC-020 note on this line is moved here; its current sentences stand at line 108. The paragraph itself is "
     "unchanged, as it was before the note.", "lines 108 and 110"),
    (120, "3", "2026-10-22 and 2026-10-29", ("W-055",),
     "The TC-020 note (D5, Will \"Unsure\") was answered on 2026-10-29 (W-055); both notes are moved here. The bullet "
     "stands unchanged, as Will ruled. The answered note's last two sentences, W-055's own binding (\"An application "
     "may measure activation, or break it down, as it declares; the theory's L2 is the value it supplies. The "
     "aggregation characterization filed in TC-020 stays evidence only and does not apply.\"), are current and stand "
     "at line 273, after the sentence that records W-055.", "lines 120 and 273"),
    (122, "3", "2026-10-22 and 2026-10-29", ("W-054",),
     "The TC-020 aside (the agent's referent open, D4) was answered on 2026-10-29 (W-054); both asides are moved here. "
     "The sentence stands unchanged.", "line 122"),
    (140, "4", "2026-10-29", ("W-067",), "Exact duplicate of line 33 (kept there). The freed line now holds the "
     "statement of Will's ruling W-038.", "line 33"),
    (146, "4", "2026-10-29", ("W-067",), "Exact duplicate of line 118 (kept there).", "line 118"),
    (150, "4", "2026-10-29", ("W-067",), "Exact duplicate of line 19 (kept there).", "line 19"),
    (154, "4", "2026-10-29", ("W-067",), "Exact duplicate of line 120 (kept there).", "line 120"),
    (245, "8", "2026-10-29", ("W-067",), "Exact duplicate of line 152 (kept there).", "line 152"),
    (247, "8", "2026-10-29", ("W-067",), "Exact duplicate of line 122 (kept there).", "line 122"),
    (271, "12", "2026-10-22, 2026-10-27 and 2026-10-29", ("W-040", "W-051", "W-054", "W-055"),
     "One paragraph split into four (lines 271, 273, 277, 279 with Will's W-050 ruling at line 275). The trace "
     "paragraph stands unchanged at line 271. In TC-020's summary, \"what an agent is (\"Unsure\")\", \"whether L2 may be "
     "computed from cells (\"Unsure\")\" and \"agent form\" were answered on 2026-10-29 (W-054, W-055); \"and shadow, "
     "sector, Minkowski and fin remain; the sector rule is a third candidate beside shadow, not a selection\" was "
     "superseded on 2026-10-27 by W-040 (\"The four\"). In the TC-025 note, \"and a test on real motion is to decide\" "
     "and \", so a test built on the package now could choose only among three\" were superseded on 2026-10-29 by "
     "W-051 (\"Favored only\": no test, synthetic or on real motion, selects the drawing; a result that favours one is "
     "recorded as favoured on that evidence, and the choice remains Will's; the tent stays the working default). The "
     "TC-025, TC-026 and TC-027 notes are moved here; their current sentences stand at lines 273 and 277.",
     "lines 271, 273, 277"),
    (275, "12", "2026-10-22", ("W-029",),
     "The parenthesis \"(Containment of every cell is reopened, W-029.)\" is moved here; it now reads \"Containment of "
     "every cell is not settled (W-029).\"", "line 283"),
]

out = [
    "# CURRENT-POSITION.md: superseded sentences and dated notes",
    "",
    "tracker #106. Change record [TC-029](../changes/TC-029-clean-edition.md). Authority: W-067, Will's \"Yes, both\" "
    "of 2026-10-29, a button whose message, drafted by the head, read in part: \"clean up the approved text so every "
    "current sentence stands alone, old sentences moved to a dated history.\"",
    "",
    "This file keeps, word for word, every line of `theory/CURRENT-POSITION.md` that the clean edition changed or "
    f"removed, as the line stood at commit `{BASE[:7]}` (sha256 `{OLD_SHA[:16]}…`). Each entry gives the line's "
    "original number, the date, the ruling that superseded it (key and Will's verbatim words, as "
    "`theory/APPROVALS.jsonl` records them), what moved, and where the current content now stands. The text of each "
    "line is in a code block so that it is kept byte for byte and its old links are not read as links. Nothing in "
    "this file is current theory. The line numbers under \"Now\" are those of the clean edition: lines 1 to 270 kept "
    "their numbers; the old line 271 became lines 271 to 279, so old lines 272 to 285 are now lines 280 to 293.",
    "",
    "Lines not listed here are unchanged in the clean edition.",
    "",
]
for n, section, date, keys, what, now in ENTRIES:
    out += [f"## Line {n} (§{section})", "",
            f"- **Date:** {date}.",
            f"- **Ruling:** {rulings(*keys)}.",
            f"- **What moved:** {what}",
            f"- **Now:** {now}.",
            "- **The line as it stood:**", "", "```text", L(n), "```", ""]
HIST.parent.mkdir(parents=True, exist_ok=True)
HIST.write_text("\n".join(out), encoding="utf-8")
print("clean edition written:", CP, hashlib.sha256(CP.read_bytes()).hexdigest())
print("history written:", HIST, hashlib.sha256(HIST.read_bytes()).hexdigest())
