# Results: his surface statement and the accounting behind it (tracker #158)

Agent-written 2026-11-11 by alpha-trion (Opus 5.5 subagent) for the Claude Code session `e13cf057`. Owner alpha-trion, reviewer starscream. Reworked after the review's hold (`review.md`). Nothing is adopted, nothing is committed, nothing in `theory/` text, approvals or the claims list is changed. **No line of the approved text is being put to Will.**

## Findings first

1. **His sentence is not ready to be approved text, and the default needs nothing from him.** It is a statement he hedged ("i think, just broadly speaking ... something like"), and his own condition for this work was "if proven and validated". The approved text has no place for a sentence he has not ruled on: the claims register binds every block of every section to that section's approval, so a line added anywhere is minted as approved (the reviewer's scratch test: a new row, status approved, under S30). A yes or no on such a line would settle a law of energy dynamics by ruling, which the approved text lists as open work (line 269). So the sentence stays out of the approved text. It is his recorded statement (the ledger row); what agents have and have not established about it is in the record. Nothing is conferred on it. All of this is in `SURFACE-RULE-RECORD.md`, which supersedes `CHANGE-DRAFT.md` (now a two-line pointer).
2. **What is established is the agents' accounting, not his sentence.** The Lean (`Obelisk.SurfaceBook`, 96 declarations, axioms only `propext`, `Classical.choice`, `Quot.sound`, no `sorry`) shows the book is consistent, and its conservation is put in by construction: the balance is the definitions summed with his surface clause, and "a closed run never gains" follows from hypotheses that jointly say no part of the book creates energy. The one result with content beyond construction is that the surface clause alone bounds nothing (an exact witness).
3. **Eight collisions are stated side by side, none resolved**: line 15 and R-16; the approved text's open work on laws of change (lines 269, 187, 126, 195); section 5's other sentences and line 65; line 73 (the surface as approachable); his held statement on the third reading (named as held and untouched); activation; "the edges never really meet"; the candidate Lean fields that act through space.
4. **Nothing is testable on real records yet**: no measure of energy, of what arrives or comes back, or of the interior structure is approved. The theorem-backed items are checks an implementation of the encoding must pass, not tests of his sentence. The record says what a real test would need.
5. **Encoding choices his sentence does not make** are listed in the record and in a comment-only note in the module's header: one store per patch; no exchange inside the cone; nothing passing through or lost at the surface; the inside's own output, leaving only through the surface; shares not constrained to be non-negative (and a negative absorbed amount not excluded).

## What was proved (Lean, `theory/proofs/lean/Obelisk/SurfaceBook.lean`)

Unchanged in its declarations since the review; only a header comment was added. Every definition is an ADDED candidate encoding and adopts nothing.

| theorem | says | assumes |
|---|---|---|
| `surfaceLine_of_share` | the share form (another assistant's) is one case of the surface line | share between 0 and 1, arrival ≥ 0 |
| `store_changes_by_taken` | with no own output and no dissipation at a patch, the store changes at arriving minus reflected (true by the store's definition) | the surface line |
| `book_balance` | rate of change of everything held = supply − losses (the definitions summed) | the surface line at every patch |
| `losses_nonneg`, `rate_le_supply` | losses ≥ 0; rate ≤ supply | budgets both ways; casts, reflected-plus-own, dissipations ≥ 0 |
| `loss_ge_fraction` | losses ≥ λ·min(κ, φ)·total | each crossing loses at least λ; cast ≥ κ·held; own ≥ φ·store; reflected ≥ 0; amounts ≥ 0 |
| `closed_never_gains` | with no supply the total never rises | as above, at all times |
| `closed_each_le_start` | each amount ≤ starting total, t ≥ 0 | as above, plus every amount ≥ 0 (a hypothesis) |
| `supplied_le_start_add` | total(t) ≤ total(0) + P̄·t | supply ≤ P̄, budgets, non-negative flows |
| `bound_for_all_time` | total(t) ≤ max(total(0), E₁) | whenever total ≥ E₁, losses ≥ supply |
| `bound_for_all_time_of_fraction` | total(t) ≤ max(total(0), P̄/δ) | supply ≤ P̄, losses ≥ δ·total, δ > 0 |
| `surface_line_alone_bounds_nothing` | an exact run obeying the surface line (99 in 100 reflected), with no supply and non-negative amounts and flows, grows without bound; its inward budget fails | explicit witness |

Build, axiom report and hashes: `BUILD-RECEIPT.md`. Check with `cd theory/proofs/lean && lake build Obelisk.SurfaceBook && lake env lean check/SurfaceBookAxioms.lean`.

## What was not proved, and why

- Non-negativity of amounts along a run (a hypothesis wherever used; the hand-over cites it from memory).
- Existence of runs for given rates (only the witness is constructed).
- The hand-over's R1d, the bargain statements (including `bargain_quadratic_le`), T3, T4, R2: outside the brief's list.
- Necessity of any condition for a bound for all time.

## Corrections to the hand-over's statements

1. The README's summary ("With the medium delivering no more than was cast ... total energy changes exactly by supply minus losses"): the exact identity needs no budget; the budget only makes losses non-negative, and it is needed in both directions; the README drops the outward one (the package states both).
2. R1a ("No extra assumption"): non-negativity of amounts is an assumption.
3. R1c: the weaker condition (losses keep up with supply above some level) suffices, as their checker said; the concrete form δ = λ·min(κ, φ) also needs reflected ≥ 0 and κ, φ, λ ≥ 0.
4. Candidate Part 1.2's picture ("takes in eight ... which grows") holds only if the inside's own output plus dissipation at that patch is below eight.
5. The runaway with a good surface (their B6, numerical) holds exactly with one place and one patch.
6. `bargain_quadratic_le` needs `0 ≤ c` (their checker's finding; recorded, not re-verified).
7. The hand-over's label for its cast law (the name of the held third reading) is dropped; that law is not used.

## His sentences without a ledger row (for the lead; not recorded here)

- The hand-over's W17, ending "i really do not know how and do not want to make leaps that are quacky" (his caution on absorbed work changing the structure; relayed by paste).
- The sentence about "a rule about the surface, where the two fields meet": first appears in a paste of his thread with another assistant sent on 2026-11-11, speakers unlabelled; not in the uploaded 10 November transcript; date of its original turn unknown. Not used.
- The hand-over's W6 (cited by the review; not relied on here) and "Yes, hand it over" (possibly a click).

All other quotations are checked by `tests/quote_check.py` (output `tests/quote_check.out`: 33 checks, 0 failures; the three sentences above confirmed absent from the ledger and present in the hand-over's `BRIEF.md`).

## Questions that arise for him (listed, not asked)

- When you said the edges never really meet, which edges did you mean?

Dropped after recheck: the question on what the interior structure is. His recorded words already bear on it: "whereas the inside is the space of order?" and "definitely cell memory." (ledger `dec-20261108-09-gemini-thread-his-statements`, which describes them as his own statements to a Gemini agent, 2026-11-08 to 2026-11-09, not rulings, each quote a verbatim substring of the filed transcript `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, machine-checked 2026-11-10). What they leave open is how absorbed work changes that order, which is a law of dynamics and is not to be put to him as a choice; so nothing remains to ask.

Dropped after review: the question on which sentences go into the text (no line is proposed), and the question on whether the inside sends energy back out (his recorded words "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics." and "the field it generates (as in physics) is very much determined by its innards" already bear on it, and what they leave open is the law of dynamics itself, which is not to be put to him as a choice).

## What was not checked

- The claims-register numbers are the reviewer's (scratch copy, `review.md` findings 1 and 9), not re-run here.
- The sources the hand-over cites (not opened); its scripts (not re-run); any transcript (not opened).

## Files

- `records/runs/20261111-surface-rule-change/SURFACE-RULE-RECORD.md` (the record), `CHANGE-DRAFT.md` (pointer), `RESULTS.md`, `BUILD-RECEIPT.md`, `review.md` (the reviewer's)
- `records/runs/20261111-surface-rule-change/tests/` (`env_scan.lean`, `env_scan.out`, `build_SurfaceBook.log`, `ax_SurfaceBook.log`, `quote_check.py`, `quote_check.out`)
- `theory/proofs/lean/Obelisk/SurfaceBook.lean`, `theory/proofs/lean/check/SurfaceBookAxioms.lean` (new, uncommitted, unregistered)

STATUS: done, not run: claims_register check (reviewer's numbers used); starscream recheck of the reworked record pending
