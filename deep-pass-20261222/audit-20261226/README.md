# Third audit: versions 46 to 50 (Dec 26)

Agent-written, 2026-12-26 (UTC). One independent checker read the sections added in versions 46 to 50 against their sources (`BRIEF.md`, same error kinds as the second audit). It found 25 problems: 5 high, 11 medium, 9 low (`F.jsonl`). I re-checked the math ones by script: the trivial-record conjugacy, the reach of every basis, and the degenerate start. The fixes are in write-up version 52, `open-questions/SYMMETRY-PREMISE.md` (last section rewritten), `open-questions/BRIDGE.md` (rewritten), `open-questions/MEASURE-FROM-THE-PROCESS.md`, `STATE.md` and the check scripts.

The main kinds this time:
1. A theorem cited without its premises (A1 rigidity).
2. A class of policies said to force continuation when its members can stop (Echo, Seventh Participant).
3. A Lean limit result described as a history-reading selector (`memorylessReturn`).
4. "Not conjugate for any record" when one record (the trivial one) is conjugate.
5. Claims from one start stated for all starts (bases, uniform starts, the classification's span condition).
6. A decision of Billy's (2026-12-26) taken in another session and not yet recorded here.

## Fourth audit: versions 51 to 55 (Dec 26)

One more independent checker read versions 51 to 55 (`G.jsonl`, 14 findings: 1 high, 4 medium, 9 low). The fixes are in version 57.
- **High:** "two anchors make stops less rare" compared different kinds of law. Within the same kind, stops are rarer with two anchors.
- **Medium:** covariances were called correlations; the one-anchor counts depend on how a selected silent pair is counted; "the usual effect of a priority" was stated beyond what was tested; and the loop theorem needed the hypothesis that the law is a fixed function of the two profiles.

## Audit H (versions 56 to 64), 2026-12-26

`H.jsonl`: 32 findings (9 high, 12 medium, 11 low). All were checked against the files and scripts; all were accepted. How each was handled (version 65):
- **H-01 to H-07, H-31 (piling-up):** the limit 1/2 needs 0 < r < 1. Every basis start, the minimal start included, has a probe whose reading alternates 1, 0. `construction_check.py` now tests both bounds. MEASURE, WRITE-UP and STATE were corrected. The equal count per term size is marked as supplied.
- **H-08 to H-13 (algorithm on itself):** the two start bits do not generalise. Three counterexample starts were added (`obelisk_on_itself_check.py`, renamed so the rebuild reruns it). `covers` now returns the dictionary's least pair, and the empty rank-2 line was removed. "One unrecorded thing" became two: the start and the comparison table.
- **H-14 to H-16 (Born):** the weights are an output of the tie, so the process's 1/3 shows consistency and removes no premise. The second phase of the minimal-start cycle is 0.23, 0.23, 0.54.
- **H-17 to H-28 (recovery):** the current count is 121 (Q366); 177 was the v10 snapshot. Post-v10 frame work closed 56, and it is only in v11. The v10 frames cover the 62 intervals unregistered at v9. "Preferred" is now quoted in full. Rollout folders are dated by session start. The Mini was asleep at 03:45 CT on Dec 21 (Q367), and the supplement makes no claim that work continued there (Q368). The rollouts "may close some", not every gap. Q354 comes from the oldest layer of the v9 README; later versions agree.
- **H-29, H-30, H-32 (state and precision):** STATE's counts, quote range and pointers were updated. The rank-6 sampling was stated exactly. `v10_members_check.py` needs arguments (Drive receipts), so the rebuild script does not run it; run it by hand as its docstring says.

## Audit I (versions 66 and 67), 2026-12-26

`I.jsonl`: 17 findings (8 medium, 9 low). All were checked and accepted. The audit confirmed the method: the newest-items map is a valid account of the limit, the counts (202, 149, 36/5) are right, tables with repeated rows are covered, the full-family ratio proof holds, and two traces per pair equals a doubled start. Handled in version 68:
- **I-01, I-09, I-10 (split reaches):** between silent pieces the leading piece takes all, unless the pieces are exactly tied. Checked in `whole_fibre_check.py`.
- **I-02:** every group of the record is now checked; two groups fail to settle the limit (3 meanings, and split 6).
- **I-03, I-04:** the edges ratio is max(d−4, 2)/(d−2), proved from the triangular graph and checked in `contraction_ratio_check.py`; it rises toward 1. "More strongly with rank" now holds only for full and quadratic families.
- **I-05:** quadratic sets are named by the form (elliptic: 10, 36, 136; hyperbolic: 28, 120).
- **I-06, I-07, I-17:** the process choices are stated (one trace per pair, counts by round, each pair once, finite start), and the one-qubit swing depends on the trace count. "A measure" is defined as the limiting share of item counts.
- **I-08:** the comparison comes from F8.
- **I-11, I-12, I-13, I-16:** "any table" and "settled" are limited to the starts checked. "Period at most 2" is restored. "No zero" is marked as true by the alternating form, not tested. The one-qubit involution is stated for the map, not the start. The cross-check is described as two starts.
- **I-14:** the one-qubit check now prints the exact size of the differences (about 10^−10000), not a float that underflows.
- **I-15:** STATE now has one "The start" item, and the table row is corrected.

## Audit J (versions 69 to 74), 2026-12-26

`J.jsonl`: 25 findings (5 high, 12 medium, 8 low), all accepted. The two exact counterexamples were rerun here, and they now live in `../tools/region_counterexample_check.py`, with the audit's saved shares in `../tools/data/`. Handled in version 76:
- **J-01, J-02 (Pauli reading):** relabelled *register proposal* (F8 "not yet source-checked", F4 OF.3, the phrase is F18's). The Core's signed words supply it from the collection's side.
- **J-03, J-24:** the uniqueness of the operator form needs irreducibility and other = anticommute, now stated. The trace argument gives evenness and doubling, not 2n.
- **J-04:** a step happens because a positive comparison is performed (decision 1), not because the start holds one.
- **J-05, J-06, J-25:** produce's 0 is the zero operator. The claim is limited to the bare-frame words in the table. F2, not D2, gives self-silence.
- **J-07, J-08, J-09, J-10:** the classifications agree on types, not as the same classification. The edges are matched only in combinatorics (the Jordan–Wigner pairs have a radical). The real form of sp is noted.
- **J-11, J-12, J-13, J-23:** the two-step sum of logs falls from ratio 44 (exact). The "about 10,000" and "exact" claims are withdrawn, and none of the four quantities can serve as a general proof.
- **J-14, J-17, J-19:** numbers with no check behind them are removed or marked as exploratory. The medians are corrected to 4% to 17%.
- **J-15, J-16:** the region near equal weight holds only on the families searched; edges with 11 marks leave it (exact). The 4/N figure was an artifact of a weak search.
- **J-18, J-20:** grid starts keep at least (not twice) their spread, or collapse. The skeleton does not reliably pull shares in. Proportional growth is not shown.
- **J-21:** the free-fermion "do not thermalize" echo is withdrawn.
- **J-22:** "ends at the symmetric weighting" now requires that the reach hangs together.

## Audit K (versions 75 to 80), 2026-12-26

`K.jsonl`: 20 findings (3 high, 11 medium, 6 low), all accepted. The scripts reproduce, and `signed_words_check.py` follows the Core rule exactly as written. Handled in version 83:
- **K-01, K-02, K-03, K-20 (high):** withdrawn are the claims that decision 1 requires a record (WHY-A-STEP says it adds no record size), that the Pauli group is the least group keeping a witnessed comparison (a one-bit record gives the order-8 extraspecial groups; the Pauli group adds the independent scalar i), and that the chain rests on decisions 1, 2, 4 plus one reading.
- **K-08, K-09, K-10:** the Core builds the operator form from its own moves X and Z and states the Pauli group and J² = −I itself. The check is a reproduction. Q158 agreeing with the Core is consistency, not a source-check.
- **K-04, K-05, K-06, K-07:** the grouping ground was false (the groupings compare different pairs). Swap = comparison is a reading, not decision 1. Decision 4 concerns selection. Grouping = bilinearity holds only at one place.
- **K-11, K-12, K-13, K-14, K-16:** the square-sign statements are limited to real words. "Both" as a quarter turn depends on the lift (F8's Y squares to +1). The premise a² = b² = +1 is restated. A frame swap reverses the rotation.
- **K-15, K-17:** "forced" is by definition. The sign encodes the comparison's value, not its occurrence, so the link to the record-beside-comparison finding is withdrawn.
- **K-18, K-19:** the enumeration is of bilinear rules, with the standard classification for general n. Associativity is now checked on every triple for one and two places.

## The Dec 28 thorough pass (audits L1 to L5)

Billy: "big deep insanely thorough pass over everything make sure all is up to par". Five independent auditors covered the whole record, followed by four fixers working on separate files, from one shared facts sheet (`FACTS-20261228.md`):
- **L1** (`L1.jsonl`, 54): the foundations documents;
- **L2** (`L2.jsonl`, 45): measure and formulations;
- **L3** (`L3.jsonl`, 31): the newest work, meaning the chain, the sequential traces, the premise ledger and the self-test;
- **L4** (`L4.jsonl`, 53): the write-up and STATE, for coherence;
- **L5** (`L5.jsonl`, 18): claims about the collection, plus privacy.

Every finding was checked against its source before it was applied. All were applied except three: L2-37 (its reason was checked and rejected, with 67,016 tests), L5-15 and L5-18 (handled by the main session, or needing no change) (corrected Dec 28, audit M3-57). A later audit confirmed the rejection of L2-37 in general: starts with the same closure give the same verdict and stopping round. But the any-start loop theorem fails for some lopsided laws that select a pair of items with the same meaning. At N = 4, the law that selects only (1, 2) and (3, 3) stops after one round from {1, 2} and never stops from {1, 2, 3}, and both starts have closure {1, 2, 3} (corrected Dec 28, audit M4b-20).

Main corrections:
- **The register defines no process.** Results about the session-built round process are scoped to it everywhere.
- **D7, line 39, requires any admitted selection to have "a fixed, specified tie-break".** That is a priority, so "no priority" and "no last step" (in the sense "never stops") are not theorems of the register (corrected Dec 28, audit M3-56).
- **The Blueprint's rule needs "an accepted obligation".** Read literally, nothing is forced in the bare frame.
- **Rounds of produce acts commute.** The "rounds merge orders" objection holds only for turns.
- **Decision 3 is not standing, and P2 is a premise.** The operator reading is not adopted.
- **Later (versions 90 and 91) the pass claimed otherwise:** "no last step" (in the sense "never stops") proved with .obl's tie-break, and the act, a step, new items and present-state selection forced by the sources (`open-questions/OBL-TIEBREAK.md`, `open-questions/NO-ADOPTED-LAW.md`). Audit M withdrew those claims (version 92). They rest on readings of .obl, on an obligation to act that was not marked, and on Jacobi, an added law. With nothing adopted, every question about what happens is Free (the register's D6 amendment; the Settlement). Since Dec 28 nothing rests on adoption: decisions 1, 2 and 4 are reading W, reading I and premise P1. (corrected Dec 28, audit M3-56)
- **Stale statements were corrected where they first appear.** Vacuous checks were made real, except the interchange check in `sequential_forcing_check.py`, which could not fail (corrected Dec 28, audit M5-09). The Drive table got its checksums. The quote file was brought back in step.

Privacy: no credential or sign-in code anywhere in the pass, and no collected file changed.
