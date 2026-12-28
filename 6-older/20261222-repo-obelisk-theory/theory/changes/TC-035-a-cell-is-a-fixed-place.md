# TC-035 A cell is a fixed place: W-024, W-025 and W-026 withdrawn

```text
id: TC-035
status: applied
from: [TC-020, TC-029, TC-034]
touches: [CURRENT-POSITION.md lines 25 (his words appended), 49 (sentence and tag), 61 (clause, sentence, two tag entries), 98 (citation), 99 (citation and sentence), 100 (sentence), 102 (clause and tag entry), 273 (clause); history/CURRENT-POSITION-superseded.md (appended block)]
level: core
ruling: W-090 (Will, 2026-11-10, typed in the Claude Code session cee128fc, relayed), verbatim below
```

**Applied** (status: applied; see the frontmatter above and the index row in `theory/changes/README.md`; committed in `6dc5ee2`). Note agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132: the draft paragraph below, which says "Nothing applied", is kept as written.

Draft, agent-written 2026-11-10 by the Claude Code session `62d1a55c` in `records/runs/20261110-fixed-cells/`. No tracker issue (the brief opens none). Nothing applied, nothing committed. When applied, this file becomes `theory/changes/TC-035-a-cell-is-a-fixed-place.md` and gets an index row in `theory/changes/README.md` (a TC file missing from the index fails `claims_register.py check`); its `status` becomes `applied`.

## Context

On 2026-10-22, in the Fable research session, Will gave three short answers about cells across moments: asked whether a cell's direction around the axis is fixed, "Can change" (W-024); asked how to read "we're ditching the fixity of the height when measuring the departure ray." (W-017), "Different heights at different moments" (W-025); asked whether a turned cell is the same cell, "same cell" (W-026). TC-020 carried them into the text as: a cell's direction may change between moments; a cell's height may differ between moments, departure measured at its current height; identity is by label at the level of the theory.

On 2026-11-10 the cylinder-talk session (Claude Code session `cee128fc`) asked him, naming those three answers in the text before the question, whether to withdraw them. He answered that a cell is "a fixed place", and objected to one word of the question (W-090, below). That session relayed his message word for word to this one; this session did not see it first-hand (ledger `dec-20261110-cell-is-a-fixed-place`).

### The picture, before and after

Draw the cone with A at its top point and one cell outside it, a dot at some height and some direction around the axis.

- **Before**, the text let the dot drift between moments: up or down the cone (W-025, with W-017), around the axis (W-024), and it stayed "the same cell" wherever it went because the theory tracks it by its label (W-026). Two results of the 12 October interior adoption were marked as not holding for cells because of that drift, with witnesses: a cell rising from the floor to near A's level, and two cells whose directions turn apart.
- **After**, the text carries his words, a cell is "a fixed place", and no longer says that a cell's direction or height may change between moments, or that identity is by label. The witness sentence and the "ordering that survives" sentence, which hold only with drift, leave the text. Nothing new is said about what a fixed place carries, or about what, if anything, changes between moments.

This record moves words; it adds none of its own to the theory. Everything else in the text that pictures cells moving (W-017's quotation, an agent as what moves cells, "how cells move", the answer "A.") stays as it is and is listed for reconciliation (`LINE-TABLE.md`, `records/runs/20261110-reconciliation/REGISTER.md` item R-13).

## Routing evidence

Read before drafting:

- `theory/CURRENT-POSITION.md` in the working tree (293 lines, sha256 `aa7c6485d2077e585c27d6700c8f0524e69507daa67b6890fea704e4b6d820c2`): `ce12dcf` with TC-032, TC-033 and TC-034 applied, uncommitted. Every line that cites or assumes W-024, W-025, W-026, "one point per moment", a cell changing place, height or direction, or identity by label is in `LINE-TABLE.md` with its disposition.
- `theory/APPROVALS.jsonl` rows W-016 to W-029 (W-024, W-025 and W-026 for what the moved text carries; W-017's scope says the 12 October routes are superseded "for cells"; W-024's scope says the certificate T25 is what orders the interior residual) and W-085 to W-089 (house form of the 2026-11-10 rows). Last key W-089, order 2450; W-090 occurs nowhere in the repository.
- `theory/changes/TC-020`, `TC-032`, `TC-033`, `TC-034`, `README.md`, `TEMPLATE.md`; `theory/history/CURRENT-POSITION-superseded.md` (466 lines, sha256 `a61a8e487963fede…`): its TC-029 entries for lines 49, 59, 61, 95 to 98 and 102 show where each moved piece came from.
- `records/runs/20261110-archive-envelope/LINE-TABLE.md` and `DOWNSTREAM.md` (how TC-032 and TC-033 were drafted).
- Ledger `research/history/decisions.jsonl` row `dec-20261110-cell-is-a-fixed-place`; also `dec-20261110-move-question-answer-A` and `dec-20261110-l3-is-a-reading-hold`.
- `theory/proofs/lean/Obelisk/Cells.lean` lines 1–45, 109–113, 600–640, 739–811: the witnesses of line 99 are `moveModel` (one cell from `(3,0,0)`, height 0, to `(0.05,0,0.99)`, height 0.99) and `turnModel` (a change of azimuth at fixed height and departure); both need height or direction to change between moments.
- `.github/scripts/claims_register.py` (the build, the refusal guard and `apply_rulings`) and `tools/verify_repository.py`, for what the register and the repository checks would see (`DOWNSTREAM.md` §3).

## The change

Whole sentences, clauses and citation entries only, each moved word for word to `SUPERSEDED-ADDITIONS.md`; no sentence of Will's and no approved sentence is reworded; the only new theory words are his.

| line | what moves | what stays | why |
|---|---|---|---|
| 25 | nothing | the line, with his words appended: `Will: "cell is "a fixed place"." [W-090]` | the ruling, in his words, beside the sentence that says what a cell is and where it is located (W-018) |
| 49 | `A cell's direction may change between moments ("Can change", W-024).` and `[W-024]` | the bullet's two S49 sentences and `[S49]` | rests on W-024 alone |
| 61 | the clause `, read with his answer "Different heights at different moments" and, for azimuth, "Can change".` (with the closing full stop); the sentence `A cell's height and direction may both differ between moments.`; `W-024; W-025` from the tag | W-017's quotation; the departure, frame, compatibility and reading (c) sentences; `[S51; W-017; W-022; W-023]` | the clause and the sentence are W-025's reading of W-017 and W-024; W-017, W-022 and W-023 are not withdrawn |
| 98 | `W-025` from the lead-in | the lead-in `(TC-020, W-017)` and the 12 October result | the citation of a withdrawn answer |
| 99 | `W-024, W-025` from the lead-in; the sentence `For cells (TC-020, W-017, W-024, W-025), with height and azimuth free, ... (witnesses in Obelisk/Cells.lean).` | the lead-in `(TC-020, W-017)`, the three 12 October result sentences, `The Lean theorems stand for the fixed-ray encoding.` | the sentence's premise is height and azimuth free, and both witnesses need them; its W-017 is cited because W-025 is W-017's reading, and nothing in it holds on W-017 alone (see "Held for the head") |
| 100 | `For cells this is the ordering that survives.` | the adopted result sentence | W-024's scope states it; it holds only while the two-routes list fails, which needs height or azimuth to change |
| 102 | `; at the level of the theory identity is by label ("same cell", W-026)` and `; W-026` from the tag | `Each application declares cell identity across records.` and the rest | rests on W-026 alone |
| 273 | `, and cell identity by label` | the rest of the list and the paragraph, `[W-016–W-029]` | rests on W-026 alone |

Counts: **8 lines change; 1 line gains his words; 4 whole sentences move (lines 49, 61, 99, 100); 3 clauses move (lines 61, 102, 273); 4 citation or tag entries move (lines 61, 98, 99, 102; line 49's tag goes with its sentence); 0 sentences reworded; 0 notes added; no line number changes.** `LINE-TABLE.md` gives the full count by disposition.

The file stays at 293 lines. The words "fill" and "fills" appear nowhere in the proposed text, and neither do "charge" nor any new use of "expression".

### Held for the head

1. **Line 99's fourth sentence and line 100's second sentence** are moved whole although the first cites W-017 and both rest, through W-017's own scope, on the 2026-10-22 picture. The rule for this change keeps a sentence that mixes a withdrawn answer with another ruling unless the withdrawn part is separable. The session's reading is that here the withdrawn part is the whole sentence: the premise "with height and azimuth free" is W-025's reading of W-017 plus W-024, the two witnesses need exactly that (a rise from height 0 to 0.99; a turn), and W-017 alone has three readings, two of which move nothing (TC-020, "Binding readings"). Keeping them would leave the text saying, without a citation, that azimuth is free. Option 3 below keeps both whole instead.
2. **Line 61**: after the clause moves, the quotation of W-017 stands alone. It was given its meaning (reading (a), a cell's height may differ between moments) by W-025, which this ruling withdraws; with W-025 gone, which reading of W-017 holds is open again, and the sentence after it ("Departure is still measured from the surface at the cell's current height") pictures a height that changes. Both kept; both listed for his word.
3. **Line 273**: the list item "the withdrawal of height and azimuth fixity" is W-017 for height and W-024 for azimuth. It cannot be cut to "height fixity" without rewording; kept and listed for his word.
4. **Line 273's list** loses its closing "and" with the clause; it now ends "the measuring frame (A, with surface distance derived), L2 as activation and as a degree." No word is added to restore it.
5. **Where his words go.** Line 25 already mixes nothing but W-018; his words follow its tag the way line 27 follows `[S49]` with W-020. Option 2 gives them their own paragraph at the cost of moving lines.

## New prediction

None. No reading, region, gap or proved statement changes. The text stops saying that cells drift and that identity is by label.

## Options

1. **Apply as drafted** (recommended): his words appended to line 25; the pieces in the table move; no line number changes.
2. As 1, but his words as their own paragraph after line 25 (the form of lines 23 and 69). A paragraph needs a blank line on each side, so lines 26 to 293 move down by two, or lines 26 to 145 if two of the three empty lines 145 to 147 are dropped; every register pointer into the moved range goes stale (`DOWNSTREAM.md` §3).
3. As 1, but keep line 99's fourth sentence and line 100's second sentence whole, with their citations, and list them for his word (the strict reading of the mixing rule; the text then keeps "with height and azimuth free" citing withdrawn answers until he speaks).

## Recommendation

Option 1. It puts only his words in the theory, takes out exactly what rests on the three withdrawn answers, keeps every line number, and lists, rather than changes, everything that rests on other rulings.

## Will's ruling (verbatim)

The question put to him, in the cylinder-talk session's next-step box (that session's wording, not his), with the three October answers named in the text before it as "Can change", "Different heights at different moments" and "same cell":

> Withdraw your October answers, so a cell is a fixed place and only what fills it changes?

His answer:

- W-090 (2026-11-10, typed in session `cee128fc`, relayed word for word): "yes, cell is "a fixed place". "fills it" .... who ever said fills? where is that coming from?"

It withdraws W-024 ("Can change"), W-025 ("Different heights at different moments") and W-026 ("same cell"), all of 2026-10-22. Their rows in `APPROVALS.jsonl` stay: they record that he said them. The word he objected to is the question's, not his; it is not his model word, it is not written as his anywhere in this change, and the proposed text does not use it. His words for what a place carries, given the same day as statements and not rulings, are not added either.

W-090 is the next free key after W-089 (TC-034). Its row, with the session's binding marked as the session's, is in `APPROVALS-DRAFT.jsonl`.

## What this record does not decide

- **What a fixed place carries**, and what, if anything, changes between moments.
- **How cells are identified across records.** "Each application declares cell identity across records." stays (line 102); whether, with fixed places, identity is the place is not said.
- **W-017** ("we're ditching the fixity of the height when measuring the departure ray."): not withdrawn; its quotation stays at line 61. Which reading of it holds, now that W-025's reading is withdrawn, is his (REGISTER.md R-13).
- **The answer "A."** of 2026-11-10 (a cell that comes to fit A better slides straight in; ledger `dec-20261110-move-question-answer-A`, not in `APPROVALS.jsonl` and not in the text), **an agent as what moves cells** (line 35, W-054), **"The theory itself does not say how cells move."** (line 275, W-050), and **every motion law built on 2026-11-10**: listed for reconciliation, not withdrawn.
- **Whether the fixed-ray results apply to cells again.** Lines 98 and 99 still say "inapplicable to cells (TC-020, W-017)". The reason given for that in 2026-10 was drift (W-025, W-024) and one point per moment; with a fixed place a cell sits on one ray at every moment, so the reason may lapse. Listed, not changed.
- **L3, V, the State Law and H1**: held, untouched (ledger `dec-20261110-l3-is-a-reading-hold`).
- The other carriers that still state drift or identity by label (`DOWNSTREAM.md`): a later step.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: 8 lines change (25, 49, 61, 98, 99, 100, 102, 273); 293 lines before and after; no line number changes.
- **History.** The block in `SUPERSEDED-ADDITIONS.md` is appended to `theory/history/CURRENT-POSITION-superseded.md`: seven entries (lines 49, 61, 98, 99, 100, 102, 273), each with the line as it stood. The earlier TC-029 entries that cite W-024, W-025 or W-026 are history and are not edited.
- **Approvals.** One row, W-090.
- **Register.** No line pointer moves. Two things a rebuild sees (`DOWNSTREAM.md` §3): CL-022's match key is pinned to the whole text of line 61, so changing line 61 retires it in a rebuild and W-017's ruling on CL-022 then reports an error (the statement check goes from FAIL to INCOMPLETE) unless CL-022's `key` is re-pinned to the new text (`10706e49759d33e8`) in the same step; and line 49, which loses its only W- tag, is no longer refused, so a rebuild mints a new row there (S49, "the cell's departure") beside CL-016, whose stored text still says "the expression's departure". The refused-line fingerprints of lines 25, 93 to 100, 102 and 273 change.
- **Ledger.** `dec-20261110-cell-is-a-fixed-place` names TC-035 as its open work; on application its disposition and `current_paths` follow.

## Applied 2026-11-10

Applied by the Claude Code session `62d1a55c` on 2026-11-10 as drafted, uncommitted. The judgement calls flagged in the draft (lines 99 and 100 moved whole) are listed on STATUS.md as decided for him, each undoable.
