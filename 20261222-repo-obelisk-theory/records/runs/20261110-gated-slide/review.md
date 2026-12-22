# Review: the persuadability gate on the slide (work item 3)

Reviewer: Starscream (independent), session 62d1a55c, 2026-11-10. No tracker issue (per instruction). Reviewed the uncommitted working tree on `main` at `ce12dcf`; files untracked, so no commit is named. Read-only review; only this file written.

## Verdict: pass with changes (no blocking findings)

Reran: `lake build Obelisk.SlideLaw Obelisk.GatedSlide` (Build completed, 8945 jobs, no warning from the new files); `lake env lean check/GatedSlideAxioms.lean` (74 lines, all `[propext, Classical.choice, Quot.sound]`, none containing `sorryAx`, none axiom-free so no genuineness question); `grep` for `sorry|admit|native_decide|^axiom` in `GatedSlide.lean`: nothing. Theorem/def counts (34 / 11) match my line grep. No existing theorem or hypothesis was touched (new files; `CandidateLawFacts.lean` only imported).

## What checks out

- Order: `gatedLaw` (GatedSlide.lean:101-105) updates persuadability first for every label (`π l (n+1) = piNext …`), then slides each present cell at `productGate (π l (n+1)) (u l n)`: pi first, then slide, as RESULTS says. `toSlide` (:128) really exhibits the joined law as `SlideLaw.slideLaw` at `gateRate G π`.
- "Unpersuadable does not move": `unpersuadable_no_move` (:223) is stated with exactly the hypothesis it proves, `π l (n+1) = 0` (the updated value the slide reads), plus presence at `n`. RESULTS qualification 1 and the header (:26-31) say that `π l n = 0` is not enough, and `unpersuadable_not_invariant` (:416) gives an explicit run (cell at persuadability 0 at moment 0, positive at 1, departure falls). I read the witness: `witnessInputs` is admissible, `lam = 1`, `π₀ = 1/2`, `u = 1/2`; the proof goes through `moves_after_unpersuadable`; it is not vacuous. `never_moves_of_closed` (:256) needs `π₀ l = 0`, `π l 0 = 0` and `E l n = 0` for all n, as claimed.
- `piStep` faithfulness: `piStep` (CandidateLawFacts.lean:71-74) matches `integrated_law.py:174-177` (`close_then_open`) line for line, for one cell with `F = F_M + F_K`. The Python docstring (`research/handoffs/cone-dynamics-20261109/py/integrated_law.py:160-166`) itself marks the order "Billy, 14:13; the law, and the default since 15:00" and open-then-close as "13:56; the record only". The brief and RESULTS state the provenance honestly: the order is Gemini's wording (transcript around line 2100-2108, a Gemini reply) forwarded by Will.
- No coupling: `u`, `F`, `E` are given inputs per (label, moment) in `GateInputs`; no place or persuadability of another cell enters. In the Python `E` depends on other cells (`excitation(i, s, new_all)`), so what is encoded is the single-cell step with excitation supplied from outside; header (:33-36) and RESULTS "not shown" say that the "persuasive must be persuadeABLE" statement is not represented. Accurate.
- Never reaches the surface: `departure_pos` (:160) requires `∀ i, G.u l i < 1` and start departure > 0; `departure_pos_of_rate_lt` requires the rate below 1. Both are in the RESULTS table with those hypotheses. `H1` (:197) carries admissibility, start range, finite present set, a present cell with uptake below 1 and positive departure: matches RESULTS.
- Every def/structure (GateInputs, Admissible, piNext, GSt, gateRate, gatedLaw, gatedHistory, FollowsGated, piRun, witnessInputs, witnessPlace) is labelled "ADDED candidate encoding, adopts nothing".
- Will's three quotes ("it is only through persuasion that they are activated to orient around an updated projection of order or factspace"; "a cell can be highly excited and still not update its priors"; "a cell that is very persuasive of other cells must itself be persuadeABLE") are verbatim substrings of `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` lines 604 and 661 (the first with an ellipsis-free join of one sentence; I read the full line). They are Will's words to a Gemini agent, filed under the ledger row marked "not rulings", and the docs say so.

## Findings

1. (non-blocking) GatedSlide.lean:28 and RESULTS "Order choice": `"before any cell decides"` is in quotation marks with no source. The words come from agent-written text (`research/handoffs/cone-dynamics-20261109/DYNAMICS-SPECIFICATION.md:60`, "At each moment s, before any cell decides:"), not from Will. Given Will's rule about what is attributed to him, attribute the quote to that file or drop the quotation marks.
2. (non-blocking) GatedSlide.lean:19 and RESULTS "Not his": "faithful to the Python" is true (verified above) but the sentence reads as a reason to prefer the order. The Python marks the choice as an agent-selected default (15:00) and the older order as a record; the brief's wording "his order names it" (brief.md, bullet 2, last clause) contradicts its own sentence that the order is an agent's wording he forwarded. Fix in the brief; RESULTS already says "the brief names it".
3. (non-blocking) RESULTS "Statements in the briefs that needed qualification", item 1, says the open-then-close order was "not examined". Fine, but note that `piStepOpenThenClose` exists in `CandidateLawFacts.lean:102` with its range theorem, so the same joined law could be built by swapping `piNext`; the results `pi_mem` etc. would transfer, `unpersuadable_no_move` as stated (on the updated value) would too. Not required.
4. (non-blocking) Rate wording in GatedSlide header (:21-24): "the choice that the slide's rate is persuadability times uptake" is attributed to the agent, but the brief and NEXT-SESSION-BRIEF item 3 ("persuadability times uptake") gave it; item 3 is the head's, not Will's. No attribution error; mention only so nobody reads it as his.
5. (non-blocking) Persuadability for non-present labels is updated and its range is proved for all labels (`pi_mem` for every `l`), though non-present cells play no role; stated in RESULTS. No issue.

## What I did not check

The sha256 receipts and the scratchpad logs; correctness of `CandidateLawFacts` lemmas used (`piStep_mem_Icc'`, `productGate_*`) beyond their statements; whether other Python elements (refractory counter, `calendar_relax`, `kappa_MK` coupling) belong in a faithful joined law (they are not claimed); `reproduce.sh`.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked working tree over `ce12dcf`. The fixes are in the `GatedSlide.lean` header and in `brief.md`, first committed in `6dc5ee22`. RESULTS says "findings 1 and 4 applied; finding 2 fixed by the coordinator in brief.md; finding 3 noted, not built".

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "before any cell decides" unsourced | closed | Lean lines 56–58 attribute it to `DYNAMICS-SPECIFICATION.md` line 60, "not Will's". RESULTS says the same. |
| 2. "his order names it" | closed | `brief.md` line 8 now says that his order of 2026-11-10 names the Lean step, and that the close-then-open order is "an agent's wording that he forwarded … not his own". |
| 3. Open-then-close not built | noted, optional | It was "not required". |
| 4. "persuadability times uptake" | closed | Lean line 50: "the words … are the head's, in `NEXT-SESSION-BRIEF.md` item 3, not Will's". |
| 5 | no issue raised | — |

RECHECK: 0 open
