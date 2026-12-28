# Self-review of the uniqueness claim

**Claim.** On the fixed anonymous three-position exchange, a normalized, nonnegative, coherent real law, positive on each legal finite prefix, is uniquely determined by the full family of finite return cuts, erasing any such cut before any suffix, and reusing the original suffix law after every completed return.

**Verdict — refuted, with the smallest valid counterexample.** Two laws suffice. Take probabilities of change 1/4 and 1/2 at the branching state. Each law satisfies all three requirements. The one-event probability differs, and the zero-event mass is one for both. Thus the first event already witnesses failure. The statement, its scope and its evidence are formalized in [Probe.lean](Probe.lean), especially `consistent`, `sameRecord` and `minimumRepair`. This is a self-review of the version identified by [SHA-256](sources.sha256).

## Dependency graph

1. [Native exchange](../actual/Native.lean) and [future language](../future/Futures.lean) give the observable states. The restrictions on contacts and the 0/1 readout are supplied. `ObeliskSearch.memory_iff` is applied to an irredundant family of singleton suffix questions in `guardedReturn`.
2. `nativeMenu` and `returnCuts` establish the complete finite menus using no numerical weights. `memorylessReturn` separately imposes a deterministic stopping rule given the last bit and new shape. The tree itself is a specification of possibilities, not a scheduler.
3. `Law` and `faithful` are the [prior definitions](../future/Weights.lean). `localDifference` and `eraseIff` establish insertion at arbitrary leaves. `eraseExactly` identifies precisely the swap equations. `recomposeGroup` includes all Boolean groups of leaves and all raw suffixes. A return after the empty history is admitted. Ignoring an unfinished triangle while treating it as a path would be an invalid splice.
4. `reuseIff` classifies the closed interval, and `consistent` gives the open interval when every legal word must be positive. `poolingWithoutReuse` rules out silently inferring reuse from erasure. `minimumRepair` and `countRepair` both directly invoke Obelisk.recovery_iff_constant_on_fibres and include attaining decoders.
5. The separate conditional theorem `contactSelection` drops reuse and positivity on legal histories. Its additional premise is a finite bound on comparisons one contact apart. `adjacentEnough`, `dominate`, `squareGain`, `noGrowth`, `rigid`, `determined` and `orderedIff` prove both directions. The earlier equality hypothesis from Weights.characterization is unused. The only imported numerical ingredient specific to the golden value is Weights.root, a real root calculation.

## Obligations

| Obligation | Status | Evidence |
| --- | --- | --- |
| Arbitrary legal finite paths and pending triangles | Passed | Native language, parse, forced departure and reconstruction |
| Exhaustive, prefix-free, bounded cuts in both directions | Passed | generatedIff, nativeMenu, returnCuts |
| Availability of arbitrary stopping instructions from the current shape and last bit | Failed | memorylessReturn classifies positive bounded stops at P |
| Associativity, refinement conservation, and erasure with arbitrary future tests | Passed | compositionAssoc, rawConservation, eraseExactly |
| Unique full-support law from composition, erasure and reuse | Failed | All p in (0,1) survive |
| Unique law without equal weights under the adjacent bound | Passed | contactSelection, both directions |
| The adjacent bound follows from the interactions | Failed | oneExtra gives unbounded ratios in a consistent model |
| Selecting duration in place of number of returns | Conditional | grades, events, forks, incompatible |
| Agent has internal access to the contact count after erasure | Failed | countRepair gives a countably infinite minimum range |
| Infinite stopping times, named probes, arbitrary alternative physical dynamics | Out of scope | No such operations occur in this record |

## Checks and provenance

The local [canon receipt](canon.log) and [guarded signatures](signatures.log) include future equivalence, prefix tests, probability and equal weights. The prior failed invisible-copy argument in [Sharing](../sharing/Probe.lean) allowed arbitrary surjections. This investigation allows only histories enabled by the exchange. No duplicated label is a new branch. The geometric cylinder matches are unrelated to prefix cylinders. The probability matches about causal action and six-site leakage do not provide a path law. The equal-weights graph example changes a two-sheet sensor. Its [exact rank fixture](joint.log) and the [memory fixture](action.log) were replayed. The leakage entry has no executable listed.

[Replay inputs](replay-inputs.sh) checks earlier matching and support calculations and recompiles local study sources sequentially. The erased, physical and sharing study receipts agree with their saved outputs. [Replay](replay.sh) uses the read-only v7 cache and Lean 4.36.0 with `lean -j1 -DwarningAsError=true`. The axiom audit compares the output with every theorem declaration and requires only propext, Classical.choice and Quot.sound or a subset. No Lake build or native decision is used. These are formal proofs and independent finite arithmetic replays. They do not certify an implementation of a physical selection mechanism.

[Finite enumeration](check.py) reconstructs legal branches directly from labelled undirected edges. It checks every bit word through length eight, all 2,048 subsets of legal words through depth three, 677 binary return trees of height at most four with 15 suffixes, and all 16 deterministic rules on the current shape and last bit. The fourth input of such a rule, triangle with no change, is never attained and is deliberately included. Ratios at longer lengths are computed on the specified pairs only. These samples do not support the all-depth inference on their own.

**Remaining implication.** A physical derivation would need an independently justified restriction excluding arbitrarily large mass reversals across unrelated histories, or a different selection principle. Full access to every permitted structural question cannot supply one, since `sameRecord` equates the answers throughout the one-parameter family. One exact numerical reading u(1) is sufficient, and an injective supplement is necessary if arbitrary p remains allowed. There is no priority claim for the mathematical results.
