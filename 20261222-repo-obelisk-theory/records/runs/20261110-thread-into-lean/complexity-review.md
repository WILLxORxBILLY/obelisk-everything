# Review: OutsideComplexity (T4 follow-on)

Reviewer: Starscream (independent; did not write the work). 2026-11-10, session 62d1a55c. No tracker issue (per Will's rules for this work). Reviewed the uncommitted working-tree files as named in the brief, not a commit: `theory/proofs/lean/Obelisk/OutsideComplexity.lean`, `check/OutsideComplexityAxioms.lean`, `complexity-RESULTS.md`.

## Verdict: pass with changes (no blocking findings)

The Lean says what the code says, on Obelisk's own objects (PersuasionLaw, StaleFactspace, standModel inside the cylinder). The wording problems are about what the contrast shows, not about what is proved.

## Reproduced

- `lake build Obelisk.OutsideComplexity`: "Build completed successfully (8953 jobs)". Warnings only from upstream modules.
- `lake env lean check/OutsideComplexityAxioms.lean`: 141 `#print axioms` lines, which matches the 141 `#print axioms` entries in the check file. Tally confirmed: 40 standard three, 26 propext+Quot.sound, 25 propext, 3 Quot.sound, 47 none; 0 mention sorry. Nothing beyond the allowed three.
- `grep sorry|admit|native_decide|^axiom` in the module: no hits. Witnesses close by `decide`.
- Coverage: I counted the check lines against the file's declaration count only coarsely (75 theorem/def lines, 141 constants including auto-generated ones); the check file claims it was generated from the constant table, which I did not regenerate.
- Words: T4 quote is verbatim from `TRANSCRIPT.md:337`. Not claimed anywhere as chaos, exponential divergence, irreducibility or "inevitable" except in the quotation and in explicit negations (Lean header lines 91-92, RESULTS line 55-56). No tent or drawing used.

## Findings

1. **Not blocking. The inside-side contrasts hold by construction.** `OutsideComplexity.lean:399-401` defines the inside as a join fold, so `accum_perm` (411), `accum_idem` (447), monotonicity (432) and `inside_outcomes_encard` (463) follow from the semilattice laws alone, not from anything about the cone's inside. Standing check: the expected result follows from the definition. RESULTS (lines 13, 42, 43) presents the contrasts as results about the two spaces without saying that the inside's order is the agent's chosen encoding. Reword: "order-freeness of the inside is a consequence of encoding it as a join".

2. **Not blocking. The contrast is not outside vs inside but reads vs no reads.** `newer_chain_order_dependent` (351) shows a join-like rule (max) is order-dependent once cells read each other, so an inside with cell-to-cell propagation would be too. RESULTS line 23 half-says this ("who reads whom and when") but the table and "worked" lists (lines 29-43) still attribute the difference to the two spaces. Say once, in the headline, that the encodings differ in whether additions read cells.

3. **Not blocking. `outside_outcomes_ge` is a lower bound only, and RESULTS says more.** `OutsideComplexity.lean:545` proves `n ≤ encard`. RESULTS line 56 says "the outcome count is linear in the chain" and the table says "at least n" in one place and "grows with the chain" in another. No upper bound is proved (from unitStart the reachable outcomes look like contiguous prefixes, i.e. n+1, but that is my guess, not in the file). Say "at least n; exact count not computed". The same applies to `star_reachable_encard` (707) and `inside_reachable_encard` (723): both are `2^n ≤ encard`, and RESULTS line 37 and header lines 82-84 write "2^n". The "no contrast" conclusion is between two lower bounds; it is fair but should say so.

4. **Not blocking. The spread result is order-conditional and the docs omit it.** `outside_spread` (577) is for `chainAsc`, the ascending order only. In the descending order the same start difference does not spread (that is the point of `orderM`). The docstring of `T4_spread_contrast` (640-642) and the RESULTS table (line 35) do not say "in ascending order". The picture (RESULTS line 19) does. Also the two sides' units differ (differing cells vs differing facts via `symmDiff`, 622), so "spread vs no spread" is not one measure applied twice. Add the order and the unit mismatch.

5. **Not blocking. Row (e) claims a contrast direction with no inside value.** RESULTS line 38 marks "The other way" and line 45 "Gave the opposite", but the file defines no inside diversity measure (the Inside column says "one current record", with no theorem). The outside half (`held_versions_never_grow`, 747) is proved and honestly reported as the negative result, not buried (lines 44-45 and the Lean header 85-87). Change "The other way" to "no inside comparator defined".

6. **Not blocking. `schedule_realized` (282) does not state that the schedule is a PersuasionLaw run.** Its conclusion is cylinder membership, `held = applyAll`, and the start value (285-288). The PersuasionLaw structure is carried by the type of `schedP` (256) and, for adopt, `schedP_adopts` (268, which I checked: reaches give `take = held j`, so it is sound). For `newerComb`, `take` is a free parameter of `PersuasionLaw` (`PersuasionCoupling.lean:260-267`), so a newer-rule "run" is a law only trivially; no theorem says `schedP newerComb` satisfies any named choice. Docstring and RESULTS line 31 should say the law content is in the construction, and that only adopt gets a named choice property.

7. **Not blocking. Small docstring/statement gaps.**
   - `applyEv_comm` (129): condition `i ≠ i'`, `j ≠ i'`, `j' ≠ i` is sufficient only. RESULTS line 33 ("commute unless one writes what the other reads or writes") reads as an iff; it is one direction. (The theorem and its own docstring at 127 are right.)
   - `two_cell_order_dependent` (321-324) states only the value of cell `a`; the docstring says "both on version 0 or both on version 1". True by evaluation but not in the statement.
   - `single_event_moment` (296): correct, and the hypothesis `honly` is exactly one event at the moment; fine. `chain_order_dependent` (329) is correct: `a→b, b→c` gives c = 1, reversed gives 0, as the docstring says.

8. **Not blocking. "His T7 word" is a question.** RESULTS line 47 and Lean header line 47 call the inside-as-accumulating-record the agent's reading of T7, which is correctly labelled. But the source (`TRANSCRIPT.md:535`) is Will asking "is it that they just occupy the same inner cone cells ... those cells don't move but they update with new content?", a question, not a statement, and "T7" also names an unrelated item in the same transcript (lines 2976, 3014). Add "(his question, line 535)" so it is not read as his claim.

## Checked and fine

Cells inside the cylinder (`standModel`, `toPoint_mem_cylinder`); all at one place, said so (RESULTS line 50). Measures labelled candidates chosen by the agent (header 31-33, RESULTS 13, 47-50). Negative results (b') and (e) reported in their own rows and section, not buried. `applyAll_newer_ge` and `newer_pair_comm` match their prose. No adoption language; "agent-written", "nothing adopted" stated. Adversarial case tried in the head: swap the relay order on `newerComb` with `triStart`; `newer_chain_order_dependent` already covers it and holds. A bad input that would pass: a non-capped rule is excluded by `Capped` in `schedule_realized`, so the realization claim does not extend to arbitrary rules, and the docs say "capped idempotent".

## Not checked

Did not regenerate the check file from the constant table; did not inspect upstream `PersuasionCoupling`, `StaleFactspace`, `CylinderModel` beyond the definitions cited above; did not diff for weakened existing theorems (the module is new and imports only `PersuasionCoupling`); did not verify the SHA-256 values or the unrelated uncommitted changes by other sessions; did not check that `reproduce.sh` is unchanged (RESULTS says it is).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `OutsideComplexity.lean` over `ce12dcf`. The fixes are in `complexity-RESULTS.md` and in the Lean header and docstrings ("Rebuilt after the review edits"), first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Inside contrasts by construction | closed | Line 15: "its order … holds by construction, from the join laws alone". The table rows say "(by construction: a join)". |
| 2. Reads against no reads | closed | Lines 15 and 44: "where cells read each other, the outcome depends on the order …; where updates read nothing …". |
| 3. Lower bounds only | closed | "(lower bound; exact count not computed)" (line 36). The (b') row and line 46 say "the comparison is between two equal lower bounds". |
| 4. Spread is order-conditional; units differ | closed | Line 37: "In the ascending order … units differ (cells outside, facts inside), so not one measure applied twice". |
| 5. Row (e) has no inside value | closed | "**No inside comparator defined**" (line 40). |
| 6. `schedule_realized` law content | closed | Line 33: "under newer, `take` is a free field, so the law holds only trivially and no named choice is proved". |
| 7. Docstring gaps | closed | `applyEv_comm` is "a sufficient condition only". The `two_cell_order_dependent` docstring says "(Only cell `a` is stated …)". |
| 8. T7 is a question | closed | Line 23: "his turn-7 question, a question and not a statement (`TRANSCRIPT.md` line 535 …)". |

RECHECK: 0 open
