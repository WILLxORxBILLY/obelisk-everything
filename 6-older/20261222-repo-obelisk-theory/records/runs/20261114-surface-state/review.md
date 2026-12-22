# Review record

**tracker #226.** Agent-written, 2026-11-14, by the owner (the worker session). This file lists
the independent reviews of this run and what was done about each finding. The reviewers' own
reports are in `reviews/`; they are the authority on what was found. The owner did not review
its own work.

## 1. Blind refutation of the statements

`reviews/blind_refutation.md`, by starscream (Opus), on `STATEMENTS.md` at commit `96190e23`.
The reviewer read only the statements and the brief, wrote its own exact code
(`reviews/blind/`), and tried to break each statement. Verdict: **pass with changes (5
findings)**. S1, S2, S3, S4, S5, S6, S7, S9, S10, S11 hold as stated; S8 holds except one formula.

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | S8(iii): the Two-points graph formula is false for an uneven split (n = 4, w = 1/3, a four-cycle of places at one pace: true dimension 2, formula 3) | The formula is now stated for the even split only, in `STATEMENTS.md`, the derivation (2.3) and the result. The reviewer's counterexample is recorded in `FAILURE_BOUNDARIES.md`. The reviewer's suggested formula for uneven splits is not proved and not claimed. The owner's checker had tested the formula at the even split only, which is why it passed. |
| 2 | low | S6: "strictly increasing" is sufficient, not the boundary; explicit failures without it; sampled pattern beyond it | Said in `STATEMENTS.md` S6, the derivation (1.5) and `FAILURE_BOUNDARIES.md`, with the reviewer's examples, marked as sampled. |
| 3 | low | S8(ii), second sentence, needs the summary's own law to fix its future | Reworded: "every summary of the full state whose value at one time fixes its value at every later time". |
| 4 | low | S4(b): "the rate at which its two cast points would meet" was undefined | Replaced by the definition in terms of the two ends of the stretch on the cut points. |
| 5 | low | S5: q̂, κ̂ undefined; no law given for the mirror statement | Defined; the law for dn added. |

Reviewer's observations acted on: the detailed-balance clause of S2 is what needs n ≥ 3 (said in
the derivation). The owner adds that the "only if" of S2's first clause also fails at n = 2
(whole cells, every rate one, even split is a state), which the reviewer's near-miss tests did not
hit.

What the blind review did not cover (its own list): S7's first part beyond polynomial responses of
degree four on n = 3, 4; S8(ii) by simulation; S10 without symmetry round the axis and for d ≥ 3;
S6 at n = 7; S9 exactly; novelty. The owner's suite covers S10 for d = 3 and without symmetry
(floats), S6 to n = 8, and S8(ii) by exact power series.

## 2. Prior art

`reviews/prior_art.md`, by skyfire (Opus). Each source marked as opened or from memory. Its
conclusions are carried into `BREAKTHROUGH_RESULT.md` section 4 and into the "What is known and
what is not" paragraphs of the derivation. The main ones:

- S4's "if" half, for the main member, is the voter model (bands copying a neighbour's
  condition; annihilating walkers at the ends of a run). Not new. The "only if" was not found.
- S1's known members are independent walkers, symmetric exclusion and symmetric inclusion. The
  full list was not found.
- S7's core is exact aggregation (Gorman; Nataf), the Li and Rabitz criterion and a known fact
  about diagonal maps and matroid components. The case with dependence on the summary, and the
  rich against single-circuit split, were not found.
- S8, S5, S10 are textbook or direct corollaries. S9 is an instance of the Hopfield and
  Cohen–Grossberg recipe.
- Its list "Overclaims to avoid" was used as a checklist for the result file.

Its two lapses (a PDF stored in the session's tool-results cache; arXiv's crawl delay broken
twice) are recorded in `BREAKTHROUGH_RESULT.md` section 8.

## 3. Added after the blind review, and so not covered by it

S1b (Two points with removal allowed), S12 (the unfolded table), section 1.6 (rates that depend
on the reading), section 1.8 and `check_wider_moves.py` (wider moves), `probe_two_sides.py`. These
are covered by the owner's suite and by the second review below.

## 4. Second review: the proofs and the wording

Two reviewers, each on commit `b95632d1`, neither the owner, neither shown the other's report.

### 4.1 Line-by-line audit of the proofs

`reviews/proof_review.md`, by alpha-trion (Opus), with its own exact solver in `reviews/proof/`
(not the owner's). Verdict: **pass with changes (9 findings)**. "No step was found that makes any
theorem's main statement false. All dimension claims I recomputed … agree."

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | Proposition 9(i) had no proof for general n in the text (it cited a finite check and a record) | The proof is written out (derivation, section 4): with no contact term and the even split the medium is two walkers that move independently, read without labels; the labelled pair obeys dP/dt = 𝓛P + P𝓛ᵀ, and the table is (P + Pᵀ)/2. |
| 2 | medium | Theorem 7's consequences and the picture of 2.4 claimed more than was proved (reaching one resting state; "cannot make one unstable"; "move the divide and nothing else") | The paragraph is now "Consequences, and what is and is not proved", in four numbered parts: the set is kept, with bounds free of the paces; with paces between two positive bounds every run approaches the set of resting states (the upper bound is used for uniform continuity, then Barbalat's lemma); the resting states do not involve the paces; and, newly proved, whether an isolated resting state is stable does not depend on the paces. Convergence to one resting state and anything about the divide between basins are listed as not proved. The picture of 2.4, the result file (item 10, section 5) and `FAILURE_BOUNDARIES.md` section 3 say the same. |
| 3 | low to medium | Four rows of the summary table overstated (S4, S5, S6, S12); S11's range differed between files | The four rows are rewritten with their hypotheses (non-negative rates and the zero law for S4 and S6; the full condition for S5; "the last for small times" for S12). The picture of 1.3 says "Apart from the law in which nothing moves, no law with non-negative rates that keeps the total can do it". S11 reads n ≤ 8 everywhere. |
| 4 | low | Theorem 6(ii) "if" used uniqueness for the closed system, not assumed; Consequence (a) lacked the definition added to the statements after the blind review | The hypothesis is in the theorem, with the reviewer's argument that it follows from uniqueness for the full law; Consequence (a) carries the definition. |
| 5 | low | Wrong number: the two-band whole-cell case closes with θ_0 = 1, not 1/2 | Corrected in the derivation (1.2) and in `FAILURE_BOUNDARIES.md` section 2, with p_0 = q_1 = 1/2 stated. |
| 6 | low | Proposition 8's remark "same fold, different c gives different rates" is false in a flat slice; "never a state" needed an explicit pair | The inference is removed. An explicit polynomial δ on the cone is given whose column sums vanish, which meets both wall conditions, and whose surface values give a non-zero change of rate; `check_fold_identity.py` checks all four facts exactly (one more check, one more planted error). The flat-slice case is stated as it is. |
| 7 | low | Section 1.6 and Theorem 1's remark (3) did not state the hypothesis on the set of patterns | Stated in both places (the patterns considered must fill a neighbourhood within each set of equal reading), with what "a state" means for a closed law that is not linear; a row is added to `FAILURE_BOUNDARIES.md` section 3. |
| 8 | low | Imprecisions: Lemma A(1)'s first sentence; Theorem 5(i) used silently that no circuit's support contains another's; Theorem 1b skipped one line; Proposition 9(ii)'s limit needs positive rates | Lemma A(1) is now the induction alone; Theorem 5(i) has the sentence; Theorem 1b has the line; Proposition 9(ii) says the limit needs every p_k and q_k positive. |
| 9 | low | An unproved remark in 1.5 (closing laws at rest on the level count form a family of dimension n−1) | Marked computed, not proved, for n = 3..6; `check_exchange.py` now asserts both the dimension and that members with non-negative rates exist. |

What the audit did not check (its own list): the records cited (C-072, C-081, C-083, C-085 and the
overnight files); the admissibility claims of 1.8 and of the remark in 1.5; the paragraph "the
same proof gives more" after Theorem 7, which remains a sketch; the prior-art attributions; the
owner's scripts (its counts come from its own solver); Lean.

### 4.2 Premise and wording

`reviews/premise_review.md`, by starscream (Opus), with scratch in `reviews/premise/`. It ran the
suite, planted two errors of its own in copies of `check_exchange.py` (both caught), reproduced
the whole-board numbers, and checked both ledger quotations. Verdict: **pass with changes (13
findings)**: "The mathematics I reran holds … Everything that needs changing is wording."

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium to high | "a state at two ends and nowhere between" is not proved, and reversed S4's direction | The sentence is gone. In its place the result file says, for the readings classified and moves along the records' links, what each needs, and that other readings were not classified. |
| 2 | medium to high | "Complete answer" and "every law" left out the class | The opening paragraph, the before and after paragraph and section 5 say "within stated classes of laws" and "for the readings and laws classified"; section 6 lists what is not classified. |
| 3 | medium | Round the axis: the zero law and four hypotheses dropped; "first theorem" and "the theory's own count" false | Item 5 and the section 5 bullet state three bands or more, non-negative rates, the zero law and a count that grows outward; the approved text's own Lean theorems round the axis are named; the count is called the records' encoding. |
| 4 | medium | The Shadow item left out two freedoms and the zero law | Item 2 names the removal equal everywhere and the contact numbers, and ends "Apart from the law in which nothing moves, no law with non-negative rates that keeps the total can do it". |
| 5 | medium | The fold item was true only on the mirror board, which the section had not set up | Item 3 is the reviewer's replacement: the reading's own cell never moves toward the other; the mirror is named, with the approved text's "gives the inside no meaning". The derivation's picture in 1.4 says the same. |
| 6 | medium | "any one fails without the others" was wrong | Item 4: if Two points is a state both arms use one rule; then the even split, half cells and balance each imply the other two; three bands or more; "with height and horizontal distance in one unit". |
| 7 | medium | The rigidity item held only on rich components, under a heading "any landing" | Item 8 is stated for the records' lattice with three bands or more and both landings, and for other landings on each tied group that is not a single loop, one pace per group. |
| 8 | medium | "Two open choices turn out to be one": unconditional heading; "only if the place is kept" false as worded; "open choice" not in the records | The heading is the conditional sentence; "kept" is replaced by "loses no more than every other place does" (six bands or more); the small-band examples are in `FAILURE_BOUNDARIES.md` section 2; section 5 there says the framing is this run's own. |
| 9 | medium | The next step built on Will's picture of 2026-11-14: gave "quasi boundary" a meaning, placed W-095, and modelled the inside as cells that hold and trade | `NEXT_DECISIVE_STEP.md` is rewritten. The obstacle is conditional ("If the surface is to have something on each side, which this run does not decide"); what "quasi boundary" means is said to be his; the mirror's lack of meaning and W-090 are stated; W-095 appears only as "one possible place for a reading of it, not chosen here". W-090 is named in the result file (sections 1 and 6), in the derivation (section 5) and in `FAILURE_BOUNDARIES.md` section 5. |
| 10 | medium to low | Novelty table: three entries claimed more than the prior-art pass found; one claimed Lean work not on any branch | S8 and S5 read "new to the records only"; S3 reads "a corollary, not a fifth condition"; the S6 row says it is a different statement from approved item 3 and does not prove that item's computed range; the criterion reads "being formalised under tracker #225 (not committed or built when this was written)". |
| 11 | low to medium | The trunk: "forced" and "end at rest" said more than Theorem 7 | The heading is conditional; the text says "approach the resting states" with paces between two positive bounds. The statement about isolated resting states is now proved (4.1, finding 2). |
| 12 | low | "A test with a number in it" stated a prediction of the model as if about data | "Under that model …"; the application tests the model's prediction. |
| 13 | low | Counts and slips: 267 against 270 checks; README counts; S11's range; θ_0; the brief misquoted in the lapses; "exactly what the fold is missing" | Counts corrected and then updated for the checks added since (at the commit the recheck saw: 290 checks, 23 planted errors; 291 with the optional path); the README corrected; the lapses reworded (and corrected once more after the recheck, section 5.2 finding 8); item 11 says "all the fold is missing". |

Its table of the plain items is answered by the rows above; item 1 now says "for laws that keep
the total". Its paragraph on "is it a breakthrough" is followed: the result file's opening is its
suggested wording.

What it did not check (its own list): the proofs line by line (4.1 did); whether the extra laws
of S1b at five bands or fewer can have non-negative rates; S9 beyond floats; any literature; Lean.

## 5. The recheck of what was added after the second review

What neither second reviewer had seen: S13 and S14 (the whole board: `STATEMENTS.md`, derivation
5.1 and 5.2, `VERIFICATION/check_whole_board.py`); `VERIFICATION/SurfaceStateLemmas.lean` and
`leanc.sh`; the explicit pair in Proposition 8; part (4) of Theorem 7's consequences; the proof
of Proposition 9(i); the rewritten `BREAKTHROUGH_RESULT.md` and `NEXT_DECISIVE_STEP.md`, and the
edits to `FAILURE_BOUNDARIES.md`. Two reviewers, neither the owner, rechecked these on commit
`48db34a6`, in parallel and without seeing each other's report.

### 5.1 Proofs and Lean

`reviews/recheck_proofs.md`, by alpha-trion (Opus), own exact code in `reviews/recheck_proofs/`.
Verdict: **pass with changes (6 findings)**. "No step was found that makes a theorem false. Every
exact claim I was asked to check holds in my own computation." It confirmed with its own solver
that S13 holds for n = 3..6 and fails at n = 2 as stated, and that S14 holds for n = 2..6; the
explicit pair of Proposition 8; Proposition 9(i) and (iv) for n = 2..6; Theorem 1b's dimensions
for n = 2..7; and it compiled the Lean file (eight lines, the three standard axioms, exit code
0) and read each Lean statement against the step of the text it stands for.

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | "The two sides must follow one rule" is false for S14 as worded: the contact numbers of the two halves are independent (θ_0 = 3 and −1/2 is a state for n = 2..6) | Derivation 5.2, "What it says", now reads: the same p and q away from the cells next to the diagonal; free: the surface cell's share, and a contact number for each half. The result file (item 7, the S14 row, section 5) and `NEXT_DECISIVE_STEP.md` say the same. The counterexample is in `FAILURE_BOUNDARIES.md` section 2. |
| 2 | medium | "An edge and a surface that makes no difference are the two cases in which readings of this kind forecast themselves" is not a theorem, and Theorem 11 contradicts it | Removed. Derivation 5.1, "What it says", states only what Theorem 10 gives for the one pair of readings, and that a reading which ignores one index is a state whatever that index's moves do. |
| 3 | low to medium | The picture of 2.4 dropped the hypothesis that part (4) needs | "as long as they stay between two positive bounds" added. |
| 4 | low | The Lean coverage was described more widely than the Lean statements (`diag_const_on_circuit` is constancy on the support of a circuit, not on components; `whole_board_rows` is the row half) | Corrected in the derivation (2.1, the head of section 5, the table), in the Lean file's own header comment (only that comment changed; new sha256 in `VERIFICATION/README.md`; recompiled, same eight lines, exit code 0), in the README, in the result file section 3 and in `FAILURE_BOUNDARIES.md` section 4. |
| 5 | low | The recheck was cited as done, at a file that did not exist | Every citation now names `reviews/recheck_proofs.md` and `reviews/recheck_wording.md`. |
| 6 | low | (a) "the only circuit in C" is true up to a factor; (b) the dimension 4(n−1) of S13 was not argued in the derivation | Both added. |

Not checked by it (its own list): n ≥ 7 for S13 and S14; whether members of S14's family whose
halves differ can have non-negative rates (the wording recheck found one with every rate
positive); the owner's scripts; the prior art; whether the main checkout's prebuilt library is
the pinned one. Its remark that stability can depend on the paces when they are not bounded is
an argument, not a constructed example.

### 5.2 Wording, counts, and an attack on S13 and S14

`reviews/recheck_wording.md`, by starscream (Opus), scratch in `reviews/recheck_wording/`. Verdict:
**pass with changes (10 findings)**. "S13 and S14 hold exactly as stated in `STATEMENTS.md`. … The
counts are right. The Lean file compiles with only the standard axioms. The suite catches all
four errors I planted. All 22 findings of the second review were applied, and in all but three
the replacement is now true as worded." It checked every quotation against its source (W-090,
W-095, the approved text's sentence on the mirror, both ledger rows) and found each exact and
correctly described.

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | "The same on both sides" is false as worded for S14 and undefined for S13 (the row rule and the column rule may differ, so a place and its mirror image need not move alike) | Every place named is rewritten. S13: "the rate of a row move depends on the row alone, and of a column move on the column alone … The row rule and the column rule may differ from each other". S14: one profile away from the diagonal, a contact number for each half, a free share. The two sentences "a difference … is exactly what cannot be had" and "… is not allowed" are deleted. |
| 2 | medium | `NEXT_DECISIVE_STEP.md` (a) posed a problem whose answer was already "yes" (the lumped count with unequal contact numbers; row sums alone) | The file is rewritten. The question that was meant, whether an amount can cross while the count tells the halves apart, was then run as the first test; it became S15 (section 6 below). `FAILURE_BOUNDARIES.md` section 1 records the mistake. |
| 3 | medium to low | Derivation section 5 brought back an unproved two-case claim | Removed (5.1, finding 2). |
| 4 | low to medium | Wording that gave the mirror cells content or echoed W-095 ("with something on each side of it"; "passes a share and returns a share"; "a first step toward a surface with something on each side") | Replaced by the reviewer's wordings: "the diagonal is the surface row, now with cells on both sides of it"; "the surface cell may send any share … to either half"; "This asks what changes when the board has a second half; whether the surface is to have something on each side is not decided here". |
| 5 | low | "The new direction of S13" claimed more than `whole_board_rows` proves | "The row half of the new direction", everywhere (5.1, finding 4). |
| 6 | low | Item 8 of the result file dropped "two or more places" and implied a positive pace | Item 8 now speaks of a straight-line function "all with one slope" (settling when the slope is negative), of tied groups "of two or more places", and of responses differentiable in the place's own sending. |
| 7 | low | "The sufficiency halves were known" was no longer true | "most sufficiency halves were known … this run adds chiefly the necessity halves … and some sufficiency cases", which are named. |
| 8 | low | The lapses section put words into the agent's report | "The brief forbade this ("no PDFs saved to disk")". Section 4.2 row 13 above is corrected by this. |
| 9 | low | A dropped hypothesis in the class header; item 5's title; "The surface does not see the board" stated as fact | All three replaced as the reviewer wrote them. |
| 10 | low | "Sending everything to one side is Theorem 1" holds only on patterns empty on the other half | "Restricted to patterns that are zero on the inside, …". |

The three earlier findings it found only partly fixed (premise 7; premise 13; and the patterns of
premise 1 and 9 returning in new places) are its findings 6, 8 and 1 to 4.

Not checked by it (its own list): the Lean proofs beyond compiling; Theorems 7(4), 10 and 11 line
by line (5.1 did); n ≥ 6 for S13 and S14 with its own code; the prior art.

Its four generated copies of the suite with planted errors (`reviews/recheck_wording/plants/`,
about 600 kB) are not committed; `reviews/recheck_wording/plant.py` regenerates them. They were
not deleted.

## 6. Added after the recheck, and the closing check

The first test named in the second version of `NEXT_DECISIVE_STEP.md` was run while the recheck
was in progress, in scratch, and gave two statements. Neither recheck saw them:

- **S15** (a count with a tally for each half): Lemma B, Theorem 12, the computed closing laws
  and the corner cells; derivation 5.3; `VERIFICATION/check_sides_apart.py`.
- **S16** (trade and answer together): Theorem 13 and its corollaries (a) to (e); derivation 6;
  `VERIFICATION/check_trade_and_answer.py`.
- With them: the third version of `NEXT_DECISIVE_STEP.md`; items 12 and 13 and the matching rows
  and bullets of `BREAKTHROUGH_RESULT.md`; the new rows of `FAILURE_BOUNDARIES.md`; and every
  correction listed in section 5.

These were given a closing check by two reviewers, neither the owner, on commit `986a23ff`, in
parallel and without seeing each other's report.

### 6.1 The proofs of S15 and S16

`reviews/closing_proofs.md`, by alpha-trion (Opus), own exact code in `reviews/closing_proofs/`.
Verdict: **pass with changes (5 findings)**, all low. "No step I checked makes a theorem false.
Lemma B, Theorem 12 and Theorem 13 hold as stated, with their proofs, and corollaries (a) to (e)
hold. Every computed claim I tested reproduced exactly with my own code." It tried to refute
Lemma B on 1485 random instances (781,703 conclusions tested, none failed; with the hypothesis
dropped, 135 of 300 instances fail). It recomputed the closing spaces of the three counts for
n = 3 to 6 with and without removal, the three descriptions of the closing laws, the corner
cells, corollaries (a), (b), (d) and (e), and compiled the Lean file.

| # | Finding | What was done |
|---|---|---|
| 1 | Corollary (a): "the trade may keep the total (κ = 0): then both ends … one pace κ₀" also needs θ = 0; the parenthesis was ambiguous | Rewritten as the reviewer wrote it: "If also θ = 0, …; with θ ≠ 0 the place (j+1, j) settles at κ₀ − θ_j." The result file says "(with no contact number)" at each place it speaks of this. |
| 2 | Corollary (e): "their signs were not examined" left open something immediate (adding one constant to every τ_x keeps the summary closed, so the three-band failure holds with every pace positive) | Replaced by that remark, in the derivation, in `STATEMENTS.md` S16 and in `FAILURE_BOUNDARIES.md` section 2, which cites the reviewers' exact instance. |
| 3 | 5.3, row and column sums: "can arrive" did not say where; the crossing sentence left out count A, under which an amount can cross from the inside to the outside only | Both corrected in the derivation and in `FAILURE_BOUNDARIES.md` section 2. |
| 4 | 5.1: "a reading that ignores one index is a state whatever the moves of that index do" read as if unconditional | "… is a state, when the rates of the other index's moves depend on that index alone, whatever the moves of the ignored index do." |
| 5 | The Lean header did not list `answer_sign_eq_zero` | Listed. Only the header comment changed; recompiled (the same eight lines, exit code 0); new sha256 in `VERIFICATION/README.md`. |

Not checked by it (its own list): n ≥ 7 for the computed claims of S15 (the owner ran n = 7 for
the three counts by two points afterwards: the same conclusions and dimensions 6, 36, 24; not
part of the suite); whether laws that cross through a corner can have non-negative rates;
corollary (d) at n other than 5; Theorem 13 on other landings; the prior art.

### 6.2 Wording, counts, and an attack on S15 and S16 from the statement sheet

`reviews/closing_wording.md`, by starscream (Opus), scratch in `reviews/closing_wording/`. Verdict:
**pass with changes (12 findings)**. "S15 and S16 hold as worded on the statement sheet in every
case I could test with my own exact code. … The counts in the documents match what the suite
prints … I planted five errors of my own in copies of the suite, and every one made its checker
fail. Of the 16 recheck findings, 15 were applied as `review.md` says. … The quotations are exact."

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | The "cheapest first test" of `NEXT_DECISIVE_STEP.md` got its own logic backwards: it cannot show the question false; and the fact it rests on was stated without proof | The section is rewritten ("what it can and cannot do"): it can strike out replies, which is support and no more; the fact is given as a sketch, with its conditions (twice differentiable; a sign condition in every coordinate, which for the surface's holdings is part of the definition; not flat to second order), and marked not proved. |
| 2 | medium to low | "No trade that keeps the total lets the Shadow forecast itself" dropped "with non-negative rates" and the zero law, in three places | All three now read "no trade with non-negative rates that keeps the total, other than the one in which nothing moves"; the row of `FAILURE_BOUNDARIES.md` also says "(with no contact number)". |
| 3 | medium to low | `NEXT_DECISIVE_STEP.md`: "one slope for each tied group" is contradicted by S16 when places trade, and "rich" was left out; the picture dropped its conditions; "pinned down" went too far | Bullet 1 is the reviewer's replacement; the picture begins "if the summary is to be a state, on the records' lattice with three bands or more and with no trade"; the heading sentence names the records' links and six bands for Two points with removal. |
| 4 | low to medium | The result file dropped the hypothesis of corollary (d) (false for the count that shares the surface cells); corollaries (c) and (d) were cited as S16 but were not on the statement sheet | The bullet and item 13 now carry the condition and "together with what the surface holds"; (c) and (d) are on the sheet as the last two bullets of S16, the second as an exact "if and only if" (constant pace on each component). |
| 5 | low to medium | S16 on the sheet was not quite complete enough to test from the sheet alone (four gaps) | All four filled: what a medium on a general X is; "e ∈ U"; in what sense the answers are straight lines; "any split w". |
| 6 | low | "Nothing gets from one half to the other" was said of every tally for each half, but is false for row and column sums (the corners) | Both places now say "a tally by two points for each half (three ways of counting the surface cells; five bands or more)". |
| 7 | low | Two exact quotations were attached to the wrong subject | Both sentences are the reviewer's replacements: the reply "is not his choice"; the condition under which it is the only one is "a session's reading of W-095"; the store law and the answer law are "neither his choice". |
| 8 | low | `NEXT_DECISIVE_STEP.md` dropped two hypotheses (the holdings' law must be in the summary and the holdings alone; S11's scope) | Both stated. |
| 9 | low | The same as 6.1 finding 2 | See there. |
| 10 | low | The S16 row of the result file's table: the surface paces exceed "the others" only with no contact number | "(with no contact number)" added. |
| 11 | low | The Lean file's S9 theorems were counted inconsistently ("the two sign facts" against three theorems) | The derivation says "three theorems"; the Lean header lists all three (6.1, finding 5). |
| 12 | low | The fault of the recheck's wording finding 9 was still in the derivation's opening picture | Replaced: "In the records' encoding the surface reads a short list of numbers off the board, one number per band (C-072 item 1)." |

It also noted that the result file's section 6 named six bands only for the Two-points case of
S16; the round-the-axis case is added there.

Not checked by it (its own list): the Lean file (it did not compile it; 6.1 did); the proofs line
by line (6.1 did); the corner-cell claims and the spans of the closing laws for the three counts
(6.1 did); S16 on other landings; the prior-art rows for S15 and S16; whether its three-band
leftover trade, found by a float programme, is exact (6.1 has an exact instance).

Its five generated copies of the suite with planted errors (`reviews/closing_wording/plants/`,
under 1 MB) are not committed; `reviews/closing_wording/plant.py` regenerates them. They were not
deleted.

## 7. After the closing check, and the last look

Changed after the closing check, and so not seen by either closing reviewer:

- the seventeen corrections listed in section 6, in the derivation (seven passages and the S15
  row of its summary table), the result file, `NEXT_DECISIVE_STEP.md`, `FAILURE_BOUNDARIES.md`
  (a new row of its section 1 on the first test; rows of section 2; a sentence of section 5 on
  the probe) and the Lean file's header comment;
- `STATEMENTS.md`: S16 completed, its last two bullets added, and the version note;
- items 6 and 7 of the result file's section 3;
- one addition: the outcome of the next step's first test, `VERIFICATION/probe_reply_tables.py`
  (floats; not part of the suite), the section "What the first test gave" in
  `NEXT_DECISIVE_STEP.md`, and the paragraph on the probe and the reviewers' folders in
  `VERIFICATION/README.md`.

These were given one last look by two reviewers, neither the owner, on commit `44e8de6a`, in
parallel.

### 7.1 The mathematics of the last additions

`reviews/last_look_math.md`, by alpha-trion (Opus), own exact code in `reviews/last_look_math/`.
Verdict: **pass with changes (5 findings)**. "None of the findings touches a theorem's
conclusion." It confirmed with its own code the two new bullets of S16 (the components of the
three counts for n = 4, 5, 6; closure with paces constant on components and failure otherwise;
the rates S15 names, with removal free); each changed passage of the derivation; the direction
in which an amount can cross under the row-and-column count that puts the surface cells with the
outside; the probe's numbers, and by an analytic matrix of slopes of its own that the complex
pairs are real effects; the owner's remark on a reply multiplied by a factor for each place,
which it derived by hand; and the Lean file (comment-only change, eight lines, exit code 0, the
recorded sha256).

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium | The sketch said "at a resting state every rate is zero, so every slope … is zero", which does not follow from the sign condition derived for the places; and it used, unsaid, that the law is differentiable there and that the conditions hold nearby | The kind of quantity is now defined by "the product of slope and rate is never negative"; the step is argued for a coordinate whose rate is not flat to first order; the two assumptions are stated. |
| 2 | medium to low | The test strikes out a reply only from having a quantity of the stated kind, which asks more than question (a) does (the sign condition in the surface's holdings) | The section says so in its first paragraph and again in its definition; the outcome ends "It says nothing about quantities that are not of S9's kind". |
| 3 | low | "(none that is not flat there in some coordinate)" could be read too strongly | "(none whose slope has a non-zero first-order part in every coordinate there)". |
| 4 | low | The remark on a multiplied reply is right only with the drive added after the factor; the feeds may be any positive numbers used alike in the reply and in V | Both stated. |
| 5 | low | S16's whole-board bullet: "are zero" is false at values of (y, z, t) that no pattern reaches, where the trade is never used | Stated for the values with y = K e for some e ∈ U; the same convention is now at the head of S16 and of Theorem 13. |

### 7.2 The wording of the last corrections

`reviews/last_look_wording.md`, by starscream (Opus), scratch in `reviews/last_look_wording/`.
Verdict: **pass with changes (9 findings)**. "All 17 closing-check findings were applied as
`review.md` section 6 says, and each replacement is true as worded in the current files. The six
quotations named in the brief are exact and attached to the right subject. The suite prints 385
checks and 27 planted errors caught without the path, 386 with it; the probe prints the numbers
`NEXT_DECISIVE_STEP.md` gives." It reran the owner's seven-band run of S15 (dimensions 6, 36, 24)
and computed the tied groups of the three counts for three to seven bands.

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | medium to low | The same as 7.1 finding 2; and question (a) did not say "for any choice of positive paces", which the step for the places needs | (a) now says it; see 7.1. |
| 2 | low to medium | "This reply does have such a quantity" was stated as fact, though it rests on an argument of the owner's that is not in the derivation | Stated as the owner's argument, not in the derivation; that both last reviewers derived it by hand; and what the probe checks. |
| 3 | low | The struck-out replies and "the landing table is doing real work" dropped qualifiers (floats, one state, one set of constants) | Both sentences are the reviewer's replacements. |
| 4 | low | Result file, item 13: "the trade of item 1 and one pace for all" is right only when the trade keeps the total | "with each place's pace and taking away adding to one number (one pace for all when the trade keeps the total)". |
| 5 | low | "One pace is needed for both halves" was given without its range; no row for S16's whole-board bullets in `FAILURE_BOUNDARIES.md` section 3 | "(computed, four to seven bands)" added in the result file and the derivation; the statement sheet names who computed what; two rows added. |
| 6 | low | Result file, section 3 item 6: the closing check saw the statement sheet before S16 was completed | "at that commit (S16 was then completed and given two more bullets …)". |
| 7 | low | This section did not list everything changed after the closing check | The list above is now complete. |
| 8 | low | A paraphrase in quotation marks in `FAILURE_BOUNDARIES.md` section 1 | The words quoted are now the words that were written: "can show (b) false in seconds". |
| 9 | very low | The opening of `NEXT_DECISIVE_STEP.md` left finding 4 out of its list | Added. |

Not checked by either (their own lists): a proof of the sketched argument; any reply table beyond
the four the probe tries; tied groups beyond seven bands; whether laws that cross through a
corner can have non-negative rates; the prior art; and whether record C-072 item 1 supports the
sentence "In the records' encoding the surface reads one number for each band (C-072 item 1)",
which an earlier reviewer had proposed. The owner then read the record: its item 1 ("The
readings hear only the surface row") is about what the readings' rates of change depend on, not
about what the surface reads. The citation now reads "the readings of record C-072", and the
sentence "the surface is read as one number for each band", in the result file and in the
derivation's opening picture.

**Where the reviewing stops.** The fourteen corrections of this section were made by the owner
and have been looked at by no one else. They are all in prose, as is the change of citation just described; none changes a statement
on the statement sheet except the convention added at the head of S16 (the values of (y, z, t)
at which it speaks) and the note of who computed the tied groups. The suite was rerun after them: 385
checks, 27 planted errors caught (386 with the optional path); the Lean file was not changed
again.

The reviewers' generated copies of the suite with planted errors are not committed and were not
deleted (`reviews/recheck_wording/plants/`, `reviews/closing_wording/plants/`; each `plant.py`
regenerates them).
