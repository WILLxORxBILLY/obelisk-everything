# Brief: Perplexity triage desk for the L3 drawing rule

**Tracker:** issue #16 (feeds decision #8; follows the method of #10). **Owner:** pplx-triage (this session). **Reviewer:** starscream.

## Question

Decision #8 leaves the drawing rule unselected among shadow, sector, Minkowski and the fin family (fan excluded by R6, hull by D16). Will runs an out-of-context Perplexity deep researcher himself. This desk drafts one bounded question per round, triages what comes back against the repo, and keeps the questions that only Will can answer.

## Method

Each round: (1) a prompt, one bounded question in plain text, no set symbols, at most five lines, self-contained, asking for one property, one proof or one worked example; (2) triage of the paste, every claim binned as (a) reproduces and is new to the record, (b) reproduces but already proved or recorded (file and section cited), (c) wrong or unsupported with the counter-computation, (d) not checkable here and why; every number recomputed with the closed forms in `package/src/obelisk/polar.py` and `monte_carlo_gap`, framing checked against TC-020's rulings and what `CellRules.lean` proves; (3) one line on what to ask next and what only Will can answer. S54 is flagged wherever a paste presents a rule as adopted or leans on convenience.

Lessons carried from #10: Perplexity failed on a prompt that asked for literature, characterization and proof at once; it worked on one bounded question in plain text; its numbers were right but its framing was one-sided until checked against what the repo already proves.

## Boundaries

No theory file, carrier or Lean change. No rule is selected or recommended. External text is evidence, not a source of definitions (CLAUDE.md principle 2). Pastes are saved verbatim.

## Inputs

- `records/runs/20261022-drawing-rule-straight-line/` (branch `claude/drawing-rule-straight-line`): `brief.md`, `RESULTS.md`, `review.md`, `verify.py`.
- `records/runs/20261022-what-occupies/FINDINGS.md` §10–§12 and `evidence/envelope-rules-characterization.md`.
- `theory/changes/TC-020-cells-are-the-fundamental-units.md`; `theory/proofs/lean/Obelisk/CellRules.lean`.
- Main at `1a773e1`.

## Deliverable

`external/round-N.md` (verbatim pastes), `check_round_N.py` with its output, and a running `PACKET.md` with, per round, the prompt sent, the bins, the numbers verified and the open questions for Will.
