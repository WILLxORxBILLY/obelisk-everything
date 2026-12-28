# OB-RECUR-2: Lean files of 3-studies/memory-and-records/continuation-readout

15 Lean files, no .obl programs, so no Obelisk words or paid steps to report. All 15 read in full (5,453 lines). By text search: 0 `sorry`, 0 `axiom` declarations, 0 `native_decide` in every one. `#print axioms` lines are commands; their output was not produced or checked here. Nothing was run. Below, "the recovery theorem" is `Obelisk.recovery_iff_constant_on_fibres` (imported, not in this list): a target is recoverable from a reading exactly when equal readings give equal targets.

The study's top README (learning a subgroup from completion tests) has no Lean file in this list. Its `Scaling.md` says a Lean proof remains open. Section 4 of the Drive note rests on that text and Python, not on these files.

## 3-studies/memory-and-records/continuation-readout/arrow
- **Programs:** `Record.lean` (imports `imprint/Imprint.lean`), `Read.lean` (imports Record).
- **Declared:** 12 positions, a 144-bit table, the seed with links at circle distance 1, 2, 4, 6. All 144 ordered pairs, live or not. Two named moves, (0,1) then (1,4).
- **Built:** the exchange `turn` with no permission rule; "uniform" (all degrees equal); "outlier" (degree below 6 or above 8).
- **Judged / in Lean:** after any live move from the seed the table is irregular, only the recipient is an outlier, and exactly one move returns to a regular table: that same pair, restoring the seed [001]. Hence the move is recoverable from the result. From the two-step table only the reverse of the second move leads near regularity [003]. Whether the previous table was regular is not recoverable from the middle table [002].
- **Report:** `README.md` says the same ("after performing p the list contains exactly p").
- **Beyond / against:** nothing against. The README's general "ABA swaps a and b" proof is in `Arrow.lean`, not in this list.
- **Not read:** `Arrow.lean`.

## 3-studies/memory-and-records/continuation-readout/closure-verdict
- **Programs:** `Closure.lean` (imports `Storage`, the recursive-storage module).
- **Declared:** all finite words in two letters; the pass C (AB emits A, BA emits B, equal pairs nothing).
- **In Lean:** every word empties within its length; C has a right inverse; for any nonconstant test there is a word seen at delay i and at no later delay [004]; no formula in later replies gives reply i; delayed real tests are linearly independent [005]; any bit list is built into a word and read back; all builds of length n end at AA; for any test D obeying the unfolding law, suffix answers plus a tag recover the trace iff the tag is injective [006]; a one-step extension criterion.
- **Report:** `README.md`, "every nonconstant real-valued comparison has linearly independent delays". Same statement.
- **Less than the report:** `traceRepair` ranges over bit lists of all lengths; the fixed-n minimum of 2^n tags, the dimension table (value N), the length 4·2^n−2 and the sharper bound 2^j>m are written only.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/collective
- **Programs:** `Collective.lean` (imports `imprint/Proof.lean`).
- **Declared:** 2n+1 positions; a nested family cut(n,i), 0≤i≤n; "covered by k" (k positions touch every missing link).
- **In Lean:** one exchange changes the needed cover by at most one each way; cut(n,i) needs exactly i; for i≤j≤n the distance is j−i [007]; with r and s unknown moves, the start is recoverable iff i+r+s<j, from that predicate or from the whole table [008]; on three positions each of three links needs both others; any readout monotone in an antisymmetric order along legal walks is constant [009].
- **Report:** `README.md`, "The complete record recovers which alternative occurred exactly when i + r + s < j." Same.
- **Less:** the reset cost on all reachable tables (tree encoding, maximum m−2) and the counts d(d−1) of outward moves are written proofs only.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/crossing
- **Programs:** `Crossing.lean` (imports `paired/Paired.lean`).
- **Declared:** three labels; two history triples (six hidden bits); four mixed product tests; group of history products (Q8 with a bit, imported).
- **In Lean:** a two-slot, renaming-respecting update with unlike outputs can only keep or swap the pair; a single shared symmetric response must be the third label; the four tests recover two parities and two differences [010]; a hidden-bit target is recoverable iff invariant under the common shift [011]; at least 16 summary values [012]; at least 4 extra values beyond local parities, and 4 for the original profiles; conditional multiplication has order three and preserves a bit.
- **Report:** `README.md`, "Four bits are necessary and sufficient from scratch." Same.
- **Less:** the induction that any invariant protocol has invariant transcripts is written; Lean has only the step `Orbit.upper` for a reading that respects the shift.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/dependence
- **Programs:** `Dependence.lean` (imports `emergence/Third.lean`).
- **Declared:** any symmetric yes/no table with silent diagonal and distinct rows. "Joint consequence" c of a, b: fixed when both are fixed, and able to vary with either one fixed.
- **In Lean:** every interacting pair then has a common neighbour; a consequence with a link back forces the disagreement position; well-founded or finite tables close; on finite tables pair dependence iff the loss-and-repair test [013]; in any size, reciprocal dependence iff the same [014]; the consequence answers by disagreement and is unique [015]; two actions, a shared third and FGF=GFG follow. Counterexamples: four positions with global dependence and failed repair; an infinite disjointness table with joint consequences everywhere and no finite repair.
- **Report:** `README.md`, "in a finite table, dependence at each interacting pair is necessary and sufficient". Same.
- **Beyond:** nothing found. **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/elapsed
- **Programs:** `Probe.lean` (imports `Obelisk`, `Refinements`; identical copies at `recursive/Elapsed.lean`, `order-memory/Elapsed.lean`).
- **Declared:** two shapes (path, triangle), change bits, return letters A=0 and B=11; candidate laws with erasure.
- **In Lean:** strict mass drop marks a branching event; equal weight in all erasure laws iff equal contact and branch counts [016]; every additive real clock is fixed by two increments; neither count alone repairs; the rate needs an injective tag; orientations of m ticks each have conditional probability 2^−m; the odds premise holds iff p=1/2 [017]; ticks are eventually certain for 0<p<1; no finite return tree gives a fair bit at every rate; a half mixture keeps all-direct prefixes at mass at least 1/2; a three-state pair reader needs all three states.
- **Report:** `README.md`, "Verdict — refuted" for unique law selection, with a unique conditional order law. Same.
- **Beyond:** nothing found. **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/refinements
- **Programs:** `Probe.lean` (imports `Obelisk`, `Weights`; identical copies named `Refinements.lean` in `recursive`, `elapsed`, `order-memory`). 61 theorems.
- **Declared:** finite exhaustive return trees; laws on raw change words; costs 1 and d.
- **In Lean:** complete menus are exactly generated menus; return cuts are binary trees; erasing all cuts iff one local swap [020]; full support, reuse and erasure leave one free p in (0,1) [019]; adding a finite bound between weights one contact apart, with erasure and lawfulness, gives only change probability (3−√5)/2 [018]; counting returns gives 1/2; the two bounds are incompatible; each premise has a counter-law; only the one-fork cut can be stopped by a memoryless rule; contact count needs an infinite repair range.
- **Report:** `README.md`, "The only law has change probability (3−√5)/2 at the path"; `Audit.md` refutes uniqueness without the bound. Same.
- **Beyond:** `orderedIff` covers any d≥1 with a root r+r^d=1.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/emergence
- **Programs:** `Third.lean` (imports `Obelisk.Recovery`).
- **Declared:** the same kind of table; "exposed", "critical", "live action"; examples on 5 and 6 positions (rows 46,45,27,23,12,3).
- **In Lean:** critical plus live forces the action as a transvection, with no permutation assumed; two adjacent critical actors share a third; closure under disagreement iff exposed and critical everywhere [021], or iff every active position is critical with a live action; the third is critical and FGF is its only live action [022]; no word of length up to two exchanges a and b. Negative examples: five positions where a repair fails; six where one tag repairs but any responding probe does not.
- **Report:** `README.md`, "Two actors a,b can force both a shared third profile c and the unique action of c." Same, under the stated hypotheses.
- **Beyond:** nothing. **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/erased
- **Programs:** `Probe.lean` (imports `Obelisk`, `Weights`). No report in the folder.
- **Declared:** two cases; a constant reading (the future of history 00); a hand-set target, 3/4 or 1/2.
- **In Lean:** 00 and 11 have the same future; laws at p=1/2 and 3/4 give 00 and 11 the listed masses; a tag repairs the target iff its two values differ [023].
- **Report:** `whole-theory/H.md`, H22: "One bit distinguishes the two exhibited probability laws." Same size of result.
- **Less:** the target is the mass of 11 typed in as numbers; only the separate `witnesses` theorem ties it to the laws.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/finite-reach
- **Programs:** `Temporal.lean` (imports nothing).
- **In Lean:** for any map with two backward histories merging in one step, a separating test cannot be predicted from all strictly later readings [024]; if every distinct pair has a test with such a formula, the endpoints are equal [025]; a repeat of two delays also suffices; a list model that drops one bit per step realizes every finite block with a common future.
- **Report:** `README.md`, "Every test seeing a merger has infinitely many linearly independent delays."
- **Less:** Lean has no linear algebra. The rank claim, and the corollary from finite-dimensional delay span to injectivity, are written; Lean assumes a later-reading formula instead. The finite connected graph rule is not in Lean; `FiniteSnapshots` is a plain list.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/identity
- **Programs:** `Probe.lean` (imports `Obelisk`, `Unresolved`).
- **Declared:** any set with a comparison and an operation; a six-point model (3 hues × 1 bit); then the word model.
- **In Lean:** the profile over all expressions works and is the coarsest; on the six points every working code is injective or has three classes [026]; one tag bit per pair repairs; reversibility gives no lift of the three classes; words equal under all admissible tests are literally equal [027]; two interactions recover the point iff g splits a twin pair [028].
- **Report:** `README.md`, "The question has two different answers." Same.
- **Less:** the unique bijection between two coarsest codes is not stated in Lean. The counts 2/6/56 of 64 answers come from the native compiler; Lean proves the general criterion.
- **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/unresolved
- **Programs:** `Probe.lean` (imports `Obelisk`, `Address`; copy at `identity/Unresolved.lean`).
- **Declared:** tests that are nonconstant, reversal-invariant and unchanged by reduction on even words.
- **In Lean:** equal profiles force equal length parity and B parity; forced equal remainders at every depth; the closure test is the common minimum [029]; recovering d remainders after one letter needs exactly d+1 tag values [030]; all levels need one natural number and no finite tag; capacity at least 3^d; a stricter test loses one bit on A against AAA.
- **Report:** `README.md`, "Exactly d+1 tag values are necessary and sufficient". Same.
- **Beyond:** nothing. **Not read:** nothing.

## 3-studies/memory-and-records/continuation-readout/imprint
- **Programs:** `Imprint.lean`, `Proof.lean` (imports Imprint).
- **Declared:** 12 positions, the same seed (all degree 7), a supplied permission rule with three degree and common-neighbour cases; six candidate tables per first move.
- **In Lean:** only distance-2 pairs may start; the finite check over all 144 pairs [031]; on every later run each position's degree says whether it received the first move [032]; moves stay reversible and depend on the recipient's links; without permission, exchange twice erases the choice; no symmetric deterministic choice of endpoint; a persistent record forbids any return after the first move [033].
- **Report:** `README.md`, "selfRead recovers each slot's own first-recipient predicate from its present degree". Same.
- **Beyond:** nothing. **Not read:** nothing.
