# Deep pass: where things stand (start here)

Agent-written, 2026-12-25 (UTC). Keep this page current: update it whenever a decision is adopted, a result is added or withdrawn, or an open item closes. `WRITE-UP.md` is the full record (65 versions, quotes Q1 to Q368). This page is the short map.

## Billy's decisions (2026-12-24 to 26)

1. **F2 read as witnessed.** "Adopt that reading": at least one comparison with outcome 1 was actually performed. Source: `open-questions/WHY-A-STEP.md`, section 7.
2. **Reading I.** "Adopt reading I": a performed trace is a new item, a derivation with an old meaning, compared through its profile. Source: branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md`, section 11.
3. **No priority in the bare frame (P2)**, adopted on his condition: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The second audit showed the argument given does not meet that condition: limiting a law to the pair's own anchors is the premise itself (`audit-20261225/E.jsonl`). Billy then said (2026-12-25): "Idk, just follow the math and logic and all the theorems and proofs that have existed before you". Every earlier policy theorem assumes anonymity, so P2 stands as their working premise. Source: `open-questions/SYMMETRY-PREMISE.md`, last section.
4. **Selection reads the present state only (P1)** (2026-12-26, in the other session): "Present state only". Earlier work uses both kinds (Echo and Seventh Participant: present state; the fork study: history), and does not pick between them; Billy did. Source: `beal-pickup-20261223/NEW-RESULTS.md` 14o, branch `claude/charming-lamport-jwhw0a`; memory note.

His standing guidance on this work (memory notes): follow logic, maths and elegance, not authorship; there is no clock in Obelisk (order is the order of what each step needs); the collection files are not changed.

## The current chain

Each line says whether it is derived, decided, or my reading, and where it is checked. Scripts are in `tools/`; each has a `.log` beside it.

| Step | Status | Where | Check |
|---|---|---|---|
| Nothing static forces a step (frozen and full worlds have one table) | settled in the sources | `open-questions/WHY-A-STEP.md` | `step_check.py` |
| A step has happened | decision 1 | same | `step_check.py` |
| A witness: a positive comparison turns its target, which becomes other to its former self by exactly that bit (a case of Q331, already in the collection). The turn undoes itself, so "fired" and "frozen" with one final state are an F15 witness that the state cannot answer "did it fire"; one kept bit (with the actor known) removes it, and the trace (F20) is that record | derived from F2, F8, F15, F18, F20 | `open-questions/HOW-A-WITNESS-HAPPENS.md`, `open-questions/ROOTS.md` | `witness_check.py`, `roots_check.py` |
| The comparison space is non-degenerate because of F7 and F8, not by assumption | derived | `open-questions/ROOTS.md` | `roots_check.py` |
| Traces are items | decision 2 | other branch, section 11 | `continuation.py` (other branch) |
| Given P1 and P2, the only law meeting decision 1 performs every positive comparison | derived given P1 and P2 (the grammar classifies laws with no third anchor; it does not exclude a third anchor) | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |
| No last step: every step forces a later one | derived from decisions 1 to 4, with the register's first option (perform the whole invariant set, Q317). Under history-reading selection a stop would be consistent, but decision 4 excludes it. The other session states it in Lean (`no_last_step`, not rerun here) | `open-questions/SYMMETRY-PREMISE.md` | `symmetry_premise_check.py` |
| Weights: from a connected start whose span is nondegenerate, the process reaches one of the five classified families (full space, edges on d+1 or d+2 marks, two quadratic sets). From one item per member it stays uniform on that family, and a single reading by a member is a property of the family (rank 6: 32/63, 5/9, 3/7, 10/21). From other starts whose reach hangs together and has more than 3 meanings, the shares end at equal weight (checked up to 9 items, `whole_fibre_check.py`); at one qubit and between tied silent pieces the imbalance is kept | derived, plus my reading of Q316 for weights; classification written, not Lean | `open-questions/MEASURE-FROM-THE-PROCESS.md` | `measure_check.py`, `start_memory_check.py`, `families_check.py` |
| Inside one action: if the action adds the actor to some targets and leaves the rest, as one map on all targets that keeps every comparison, the targets changed are none or every positive partner, for any selector | theorem under those premises (A1 rigidity, Lean; checked over all selectors). Applying it to the bare process, which adds items instead of rewriting, is my reading | `open-questions/SYMMETRY-PREMISE.md` | `rigidity_check.py` |
| A priority or a stop needs a third anchor or a derivation-reading law; F12 places anchors and the execution law in a formulation | derived (third anchor) plus F12; the .obl `model`/`case` link is my reading | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |

Earlier results that stand: the 29-class counts (`twentynine_check.py`); in Beal's model with a two-reading record, the quarter turn is the one rule with both readings recurring in runs of at least two (`one_premise_check.py`); the fair law reproduces itself under the supplied pair reader (`weights_check.py`); the quarter turn read several ways, with what each reading supplies (`quarter_turn_check.py`).

## Withdrawn

- The one-premise chain of versions 31 to 34. The premise was my relabel, and the record size did the work (`audit-20261224/`).
- Version 39's "continuation must come from A1". It held only under reading E, which Billy did not adopt.
- Version 42's "the symmetry premise is a theorem of the grammar". It is two premises, P1 and P2.
- Version 43's "with the constant 1, nothing takes over". It needed silent comparisons to leave zero-meaning items, which conflicts with the turned-target definition of a trace.

## The chain at its foundation

`open-questions/FROM-OTHERNESS-TO-LIE-ALGEBRAS.md`: otherness gives a binary symplectic space (F7, F8); its one irreducible operator form with other = anticommute is the Paulis (standard; the register only proposes this reading, F8, F4 OF.3; the Core supplies it); every .obl word of the bare frame is an operator fact, with turn = quarter-rotation conjugation and produce = commutator (`foundations_operator_check.py`); the process is repeated commutation of performed anticommuting pairs; reach is the Lie algebra the start generates (checked); the five families are the Pauli Lie algebras (arXiv 2408.00081); when the reach hangs together and is larger than one qubit, the process ends at each algebra's one symmetric weighting (checked, not proved).
The operator form is the collection's own: the Dec 13 Core's signed words (phase rule Q156, AND crossing Q45) are the Pauli group, with other = anticommute and the words squaring to -1 = the so family (`signed_words_check.py`); this settles Q158. The F5 "both" of an other pair squares to -1: it is a quarter turn, and the four distinctions are the basis 1, e1, e2, e1e2 of the plane's Clifford algebra.
What the sign is (`sign_record_check.py`): moving one word past another flips its sign exactly when they are other, so conjugating and reading the sign is comparing; the signs are the centre, beside the meanings (my reading: the record-beside-comparison finding). Forced: the swap sign (-1)^B, once a sign is kept and records comparison. Chosen: the square sign, one of 4^n quadratic forms in two Arf classes; the Core's AND crossing picks Arf 0 (so family), Arf 1 gives sp.
Why keep a record (`record_group_check.py`): decision 1 (witnessed) already keeps one; reading I puts it beside the meanings. If it composes with `other` as one bit whose commutator is the comparison, every such rule gives one of exactly two groups (the extraspecial types: dihedral or quaternion at one place, i j = k being "both"); the Core's quarter-turn phase holds both, the Pauli group. That premise reduced (`record_premise_check.py`, all 512 corrections at one place): records that read only meanings (decision 4), do not depend on bracketing (my reading: the groupings are the same query), and register the comparison (decision 1) give exactly the dihedral or quaternion group; without the comparison condition only commutative groups.

## Open


- The overnight record's open boundaries: 121 now, by the recovery's v11 scope note (Q366); the ledger in this repo is the v10 snapshot (177 of 891). Every v10 member is in this repo, including the 3,766 full-rate frames for the 62 intervals unregistered at v9; the later frame work (sprints 30l to 30n) that closed 56 more is only in v11 on the Drive. The Mac mini's Codex rollout files may close some of the rest, not certainly all: a rollout's folder is dated by session start (look under Dec 20 as well as Dec 21), the Mini was recorded "asleep/offline" at 03:45 CT on Dec 21 (Q367), and some work ran as Codex Cloud tasks (`recovery-check/README.md`, last section, corrected after audit H). Billy's go-ahead (2026-12-26, "Yes"): when the Mac mini is back, read its Codex session files and check them against the open boundaries. Using it from a cloud session needs his trust confirmation in the Claude app.

- (Closed by decision 4.) Selection reads the present state. A history-reading policy would belong to a formulation.
- The start. Over every starting otherness table up to 6 items (202; `whole_fibre_check.py`, MEASURE-FROM-THE-PROCESS.md last sections), a step and no last step are forced. Whenever the reached family hangs together and has more than 3 meanings, the shares ended at exactly equal weight from every start checked; equal weight contracts there (ratio 2^(1-k) for full families, max(d-4,2)/(d-2) for edges on d marks, both proved; `contraction_ratio_check.py`). The start is then remembered only through which family it reaches. Exceptions: the one-qubit family swings for ever between a split and its reciprocal, centred on exactly 1/3 (`one_qubit_check.py`); in split reaches the leading piece takes all. Random tables of 7 to 9 items agree (`larger_tables_check.py`). Still open: convergence from every start is checked, not proved. Four quantities moved one way at every step in every connected reach tested: entropy, the largest/smallest share ratio, the sum of log shares and the sum of squares (`monotone_check.py`); the ratio is exactly conserved at one qubit. From arbitrary shares, on 11 families up to rank 8, every start ended at equal weight; but each of those quantities moves the wrong way from some extremely lopsided shares (the best, the two-step sum of logs, even from a largest/smallest ratio of 44: `region_counterexample_check.py`), so none is a universal proof quantity (`two_step_log_check.py`). Near equal weight (`two_step_region_check.py`): where the geometric mean of the shares is at least about 55% of the equal share, a search found no double step that widens the gap on 7 families; but on edges with 11 marks that region is left (exact, `region_counterexample_check.py`), so the safe region depends on the family. Not a proof. Far from equal weight (`far_region_check.py`): the largest-term (max-plus) skeleton of the map does not reliably pull shares in, yet the real map comes in from every start tested (log-spreads up to 10,000), in a number of steps growing with the starting spread; the count of contributing pairs is what pulls. Not proved. The families are the Pauli Lie algebras (`operator_reading_check.py`, explicit matrices): full = su(2^n) Paulis, edges = the combinatorics of Majorana pairs (so(d), free fermions), hyperbolic and elliptic quadratic sets = so(2^n) and sp(2^n) bases; comparison = anticommutation, sum = product. The types agree with the published classification of Pauli Lie algebras (arXiv 2408.00081, Theorem 2); the classifications differ in objects and scope. The process is then repeated commutators of random basis elements; equal weight attracts fast in the exponential algebras and ever more slowly in the free-fermion one. (The earlier "two unrecorded things" was wrong: the comparison table is the start's own, F7 and F8.)

- Joint readings: worked out for pairs (`MEASURE-FROM-THE-PROCESS.md`, section "Two readings at once"; `joint_check.py`). In the full family the covariance of two probes' readings does not depend on how the probes compare (the readings are orthogonal characters, up to the missing zero); in every other family it does. For many readings in the full family (`many_readings_check.py`): every pattern of k independent readings is equally likely except "silent to every probe", which is one short; the weight knows only that what is read is not nothing. In every family, the joint law of two or three readings is fixed by how the probes compare and whether one is the sum of the others; in the full family only the sums matter (`probe_relations_check.py`). For the Born-rule tie route (`born_weights_check.py`): its sampling weights 1/3 come out of the process's own weight at rank 2 from a full start; its link from pooled comparison to direct rate is still the tie requirement, which the study shows is equivalent to the Born rule. Open: the same at higher rank, and a non-circular source for that link.
- How a formulation adds priorities and stops. Tested for one anchor (`open-questions/FORMULATIONS.md`, `anchored_laws_check.py`, N = 4, 16, 64): of the laws that meet decision 1, all but one never stop at N = 16 and 64. The one that stops admits only items other to the anchor; what they produce is silent to it, so it stops after one round. The anchor mostly shapes where the growth goes. With two anchors (`two_anchor_check.py`), stops can take two rounds; within the same kind of law they are rarer than with one anchor (14% with one anchor, 6.1% and 3.0% with two). The one-anchor counts depend on whether a selected silent pair leaves a copy (1 of 120 stop) or produces nothing (8 of 120). Proved (the loop theorem, `open-questions/FORMULATIONS.md`, `loop_theorem_check.py`): for any law that reads profiles only, from a full start, the process never stops exactly when the arrows from its first products reach a loop, and otherwise stops within the longest arrow path plus one. From any start too (`loop_theorem_any_start_check.py`, 10,780 law-and-start pairs, bound exact on all 1,143 that stop): take the arrows on the closure S* of the start; the proof is the same.
- Whether the process weights meet the finite-law fair law (2^−length) as the rank grows, and what the missing zero meaning means there.
- The Beal route and the operator route to a quarter turn (Q258). Tested in `open-questions/BRIDGE.md`: with the current reading as record, the operator route's condition holds under Beal's stationary law and both give a right angle, but they are different, non-conjugate operators on different planes. Of the 15 records, 3 meet the condition; with the trivial record (nothing recorded) the two are conjugate.
- The Born-rule routes rest on their own premises; the tie requirement is equivalent to the rule (q3-008).

## How to check everything

`tools/rebuild_and_check.sh SCRATCH [DRIVE_DIR]` does all of this from a fresh checkout:
- rejoins the split files;
- unzips and indexes every top folder (about 7 GB, about 3 minutes once unzipped);
- re-verifies every quote word for word;
- reruns every check script and compares its output with its log.

Last run, 2026-12-26, after the fifth audit's fixes: all 27 check scripts with a log beside them reproduce it exactly (`v10_members_check.py` needs the Drive receipts and is run by hand). Write-up quotes: 368 exact. Quotes: 457 exact, plus 2 "loose", which match once the JavaScript escapes in their source files are undone.

Quotes from Billy's Drive files need copies of them. `DRIVE-SOURCES-FOR-QUOTES.tsv` lists every one with its Drive file id and checksum, and the local folder name for archives. Copies are now in the collection on branch `claude/charming-lamport-jwhw0a`, folder `5-conversations/20261223-drive-recovery-syntheses/` with a checksum file (added by the other session, 2026-12-25), not yet on this branch. `tools/build_labels.py` expects the archives unzipped under the local names in the manifest.

## Working rules this pass learned

- Audit every new section with independent checkers who read the sources, not my conclusions. The first audit found 77 problems; the second found more, including that I had called a premise a theorem.
- Before concluding, check the memory notes and the other working branches. A decision taken in another session changed a result here.
- Mark every join that is mine as "my reading". Say "supplied" for anything a source supplies.
- A check script must compute what its PASS line says, never set a flag by hand.

## Notes on the other branch

- Its claim that "each performance is a turn (`Boundary.rigidity`)" has the premise the third audit flagged here (F-01): the rigidity theorem is about one map that rewrites every target, while the process adds new items.
- Its Lean theorem `witnessed_performs_every_positive` (`beal-pickup-20261223/lean/PairLaw.lean`) is proved for laws that "use only the four anchored leaves". That restriction is the no-priority premise (audit E-01), so it proves the classification, not that there is no priority.

## Branches

- `claude/modest-ramanujan-xt1cwm`: this folder.
- `claude/charming-lamport-jwhw0a`: `beal-pickup-20261223/` (Beal pick-up, reading I, the Dec 23 Drive corrections).
- `claude/obl-language-walkthrough`: the .obl walkthrough.
