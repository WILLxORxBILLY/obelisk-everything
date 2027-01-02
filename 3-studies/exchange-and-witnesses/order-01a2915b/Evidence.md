# Proof and computation record

[Derivation](Proof.md) · [3D explorer](index.html) · [Rendered preview](preview.png) · [Verification log](check.log) · [Hashes](revision.sha256)

**Verdict.** Unconditional symmetry of a first output fails for the earlier primitive rival. A single output that can predict its own value after F19 forces instantaneous symmetry on the first output of a calibrated lossless three-symbol device. Under that very crossing the first output cannot retain the equality of the two histories at all subsequent cuts. The hypotheses are consistent, as witnessed by the paired ordered transformations. This is a self-review.

## Local sources and choices

The [frozen interface](../../obelisk-v7/core/Obelisk/Primitives.lean), [preservation](../../obelisk-v7/core/Obelisk/Recovery.lean), [two-port compatibility](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) and [central word](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean) distinguish site admissibility, information retention and laws of the chosen reading. The frozen [field exchange rival](../../obelisk-v7/OPEN.md#L4059) warns against inferring a sign from field symmetry alone. [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md), [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md), [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) set the equality, transformation and continuation conventions.

This uses the [mixed star](../reference-01a2915b/Boundary.md), [prior calibrated gate and rival](../confluence-01a2915b/Proof.md), [three-color closure](../encounter-to-closure-dec18/Bridge.md), [four-state encounter](../encounter-01a2915b/Report.md) and [frozen four-state law](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123). The [participation study](../action-01a290db/Report.md) illustrates a different observer whose available continuations cannot convert one hidden distinction. The [incidence study](../incidence-01a290db/Report.md) requires a specified comparison across the interface. None of these alone gives a local update on one projection of the present device.

The three-symbol restriction uses the nonzero internal plane, a supplied incidence and the reference from the original three demands. The output pair is assumed complete. The test on a single arm is a falsifiable additional constraint. The independent turns and enacted crossing are named continuation menus. The cyclic and product groups are a mathematical extension of the crossing law. No clock, probability postulate, physical implementation or literature novelty is claimed.

## Verification scope

- [Probe.lean](Probe.lean) and [axiom output](proof/lean.log) cover 16 new results and three imported checks. Placement.forced and Placement.inhabit give the conditional theorem and a realization on the same restricted domain. Placement.exposed, noDecode and refine check the crossing witness and two-reading separation. Placement.stable, maximal, twoReads and twoCost use Lean.Grind.IntModule, an additive commutative group with integer multiples. Placement.fourState uses the original Bq. The global fibre counts, uniqueness by cycle structure, subgroup argument and finite cardinality inequalities are written proofs. The permitted axiom list is propext, Classical.choice and Quot.sound.
- [Contacts.obl](Contacts.obl) computes raw ordered and one-lead exchanged products at r for all nine inputs, including their action after crossing. The [certificate](Contacts.cert.json) checks six judgments and 212 generated kernel statements. The compiler's covers relation checks determinability. [Direct checks](native/run.py) compare values including the final label reversal, test all 16 targets of the four-dimensional generated star, and recover both columns of the previous Fold.obl table. The nonzero witness restriction in the compatibility argument is material.
- [Native batch log](native/run.log) records all 24 calibrated tables under four action menus. [Finite sweep](native/sweep.log) independently checks all 21,147 partitions of nine states, the 280 balanced partitions and all 362,880 reversible maps in fixed label order. The latter count includes all abstract completions irrespective of synthesis by the primitive language. Independent partition refinement is matched to Core state IDs up to name on the 280 balanced partitions and every calibrated device. The [sweep source](native/sweep.py) records the four stable partitions under the pair of crossings alone and the two under both crossings plus independent rotations. Those two menus are distinct.
- [Group data](native/groups.json) rows give factors, order, maximum order-blind class count, ambiguity per attained sum-and-difference pair, and minimum memory for sum. Direct congruence closure and future partition refinement check cyclic sizes 2 through 32 and six product groups. Ten small cases are [native checked](native/smallgroups.receipt.json). Finite enumeration supports the proofs and does not supply their universal quantifiers.
- [Launcher](native/launch.py) checked 17 requests by repeating each with its returned digest. Five also use Obelisk Local for matching state IDs and repair costs. The [earlier fixtures](proof/replays) contain 457 replayed requests identified by [this selection](replay.py). The [preflight queries](canon.sh) cover the route and nearby rivals. This is a targeted audit.
- [Visualization tests](test.cjs) verify 1,728 table, arm, continuation and edge selections, 768 cut views and 31 cyclic sizes. The displayed levels represent symbol labels. Projected marks can coincide when rotated. The exact transition list and table are retained for that reason.

## Reproduction

The standard check reruns the Lean proof, native computations, full partition and gate sweeps, and visualization tests. Full mode also regenerates the canon queries, predecessor replays and compiler certificate. The last optional command renders the preview with mock keychain and a temporary profile. The scripts use the installed caches without a Lake build.

~~~sh
bash verify.sh
bash verify.sh full
bash inspect.sh
~~~

[Reproduction script](verify.sh) · [Compiler](compile.sh) · [Audit](audit.py)
