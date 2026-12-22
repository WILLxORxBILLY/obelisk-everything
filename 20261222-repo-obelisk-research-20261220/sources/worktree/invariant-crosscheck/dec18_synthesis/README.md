# What the other sessions change

**Recommendation for December 18, 2026.** Keep the anonymous graph as the record. Ask whether a touching exchange and its true reflection can have a third or fourth vertex with exactly the same pattern of common neighbors among the fixed neighbors of the center. This requires no selected anchor in the data. The target is static recoverability of the agreement relation. Whether something actually makes a move is a separate question.

[Proof and assumptions](Proof.md) · [Graph reduction](Probe.lean) · [Algebraic checks](Algebra.lean) · [Graph proof log](probe.log) · [Algebra proof log](algebra.log) · [Session census](screen.log) · [Supplement](projected.log)

## How the investigations fit

| Local source | What it establishes under its hypotheses | What carries over here |
|---|---|---|
| [The foundational thread](codex://threads/01a267ee-2449-7160-a1e8-b336bef780db) and [selection proof](../../minimum-recovery/repo/Selection.lean) | The information required depends on which geometric or quantum question is being asked. | The target here is the entire agreement relation, including all pairs. An answer for one disputed pair would be cheaper. |
| [The unique middle](../../minimum-recovery/factorization/README.md) and [the missing frame](../../minimum-recovery/review-dec18/README.md) | A factorization through a unique middle and the occurrence of an event are different targets. Skipping a frame can reintroduce an ambiguity under the specified update. | A two-edge path supplies a fact about a static graph. It makes no assertion about traversal, measurement or time. |
| [The mirror trap](../../witness-encounter/boundary/enforcement/Probe.lean#L323) | An equivariant transition rule carries any closed target to another closed target under the symmetry. | A proposed answer cannot arbitrarily choose between two images indistinguishable under the allowed renamings. Test which vertices each symmetry is already required to fix. |
| [Internal references](../../higher-frontier-dec18/reference/Four.md) | With identifiable crossing occurrences and the specified subset operation, width four suffices in the written braid argument. Pooled intensities can collide. | Use the actual identities of the fixed neighbors *inside the graph*. The analogy suggests an experiment. No braid theorem, phase or marked crossing enters this proof. |
| [Three moving returns](../../exchange-visibility/review-20261218/Review.md) and [asymmetry threshold](../../exchange-visibility/return-feedback/Results.md) | Under specified common frames, permissions and wiring, relative responses can distinguish a sign or force asymmetry. A reversible circuit can also avoid asymmetry indefinitely. | Seek a reference internal to each graph. The extra controls in the moving experiment would be new assumptions here. |
| [Restart ambiguity](../../admissible-operations/dec18-synthesis/RESULT.md) and [completion at five contacts](../../frontier-compositional/research/first-return/probes/free/feedback/compose/crosscheck/registration/internal/decision/anonymity/coupling/locality/memory/autonomy/reflex/clock/succession/synthesis/Findings.md) | The present input can determine the next action and still fail to identify whether an earlier action finished. Changing the realization can change the answer. | A graph decoder cannot be promoted to a theory of execution without specifying histories, admissible starts and how they are read. |
| [The earlier division-ring example](../../forcing/consequences/Countermodel.md) and [anonymous rational ports](../port_graph/README.md) | Distinct roots defeat one incidence argument. The two-mark triangle test has an explicit failure. | These examples rule out shortcuts. The new fixed-neighbor test still proves rigidity in that very division-ring model. |

These investigations agree on a methodological point. First specify the retained comparisons and allowed changes of names. Then ask what can vary while those comparisons stay exactly the same. The common formal statement is [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). No physical persistence, next event, common clock, projective coordinates for arbitrary models or resolution of P versus NP follows from that statement.

## The decisive test

For fixed X record exactly which neighboring vertices W admit a common neighbor with Y. A candidate at X fixes every such W separately. The common neighbor itself can move. This distinguishes the test from asking the candidate to preserve a port or to send a witness to a prescribed place.

In the rational demonstration X has ports ∞,0. Test the three opposite pairs at 3,4,16 in that order. Y has ports ∞,5 and its true image Y′ has ∞,−5. The trial rival R has 4,11. The three scores are 110,110,101. Thus all three totals are two, yet a candidate cannot send Y to R. The negative entries hold in the full rational graph, since the required quadratic has either no rational roots or a repeated root. The displayed paths are only an example. The theorem uses every fixed neighbor. [Exact calculation](example.py) · [Output](example.log)

## The next attack

The new [Fixed Neighbor Theorem](Proof.md) proves the projective division-ring case, including the noncommutative rival, by a written argument with kernel-checked portions. The [Fourfold Obstruction Theorem](Proof.md#the-fourfold-obstruction-theorem) applies to every port model. A failure requires infinitely many touching vertices at every center each with at least four vertices in its profile fibre. The profile itself only asks a graph question. Touching is used to prove the criterion in the hidden model.

The sharp next experiment is the following.

1. For X and Y sharing a port, try to construct three further distinct vertices with the same profile as Y, using only the guarded operation. For a positive theorem, it is enough to exclude all but finitely many such Y at one X. Proving that fibres have size at most two is stronger than we need.
2. Attack the part of the coordinate proof that excludes a proposed image disjoint from X. There the explicit projective symmetry sending t to a t⁻¹ b transports all tests of the rival. An arbitrary exchange table has no supplied multiplication, and the existence of that symmetry needs proof. Try to derive just the two transported witnesses in the proof using the gap law and reciprocal fourth points. Also check the same-end scale step and the opposite-end case without assuming coordinates.
3. If the profile bound fails, require one simultaneous permutation respecting all adjacencies and involutivity. Four matching profiles can defeat this test while failing to extend to any automorphism. A negative answer to universal recovery requires a genuine extendible rival.

The absolute question remains open for general port models. The precise change of regime since the earlier negative result is the choice of observable. The earlier triangle criterion forbade exactly two marks on the three sides for any test exchange. Here we compare two columns of answers on the neighbors of a single center. We never assert that a triangle forbids two marks. The earlier solver returned unknown again, with all its adversarial and control outcomes preserved.

## Scope and replay

The reconciled scan keyed by terminal rollout IDs covered 723 files, including 329 compressed and 30 archived. They covered all 714 state IDs at the snapshot, including 581 with a subagent source, the 698 projected-history IDs and 181 desktop index IDs. Nine segments were outside the main state list. There were 666 segments with non-commentary assistant text in the rollout scan. The projected history supplied 29 further segments, leaving 28 without such answers. The text screen deduplicated 4,738 messages down to 3,952 distinct texts. Forks can repeat the same mathematics in different words. The topic counts guide selection only. The first pass using inherited metadata collapsed distinct branches. All counts above use the corrected filename-based pass. The supplemental file records projected answers separately from the raw counts in the census.

This was a screen of local answers with selected source and log inspection. It does not cover other machines or certify all the proofs in those threads. No private reasoning was used. [Coverage by segment](coverage.tsv) · [Supplement by segment](supplement.tsv) · [Queries](queries.log)

The previous study's archive, graph examples, solver controls, incidence witness, and root-collision lemma were replayed from copies here. The [prior receipt](receipt.log) counts prior declarations, not newly compiled ones. The two new files were checked separately under Lean 4.36.0 with one worker, warnings as errors, and no Lake builds. Run `sh verify.sh` with the existing sibling caches. [New checks](audit.log) · [Adversarial replay](replay.log) · [Sharper solver replay](local.log) · [Earlier solver replay](separate.log)

All work is in this study. The surrounding repositories and the sibling studies were read only.
