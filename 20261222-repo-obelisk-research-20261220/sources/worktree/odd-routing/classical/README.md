# One classical state behind all reductions

[Compare all views interactively](Joint.html) · [General proof](Global.lean) · [Full enumeration](joint.log) · [Kernel audit](Probe.log)

For deterministic reductions of a single reversible boundary, every history has a simultaneous assignment of all the answers. The classical simulation is exact. A one-view restriction changes which preparations can be distinguished. It does not change the existence of the simulation.

## What was wrong with the inference from incompatible reductions?

A reduction f maps the full state X into its retained record and commutes with the named updates. A comparison is made using the same preparation, commands and history. For any family fᵢ the record

    J(x) = (fᵢ(x))ᵢ

updates component by component, even for different output types. Projecting J onto any collection of views returns their answers. Every common test on overlaps agrees. Sampling x once and then evaluating the views gives a joint distribution with all the specified marginals. [Global](Global.lean) proves this for arbitrary words. [Marginals](Marginals.lean) checks the marginal identity for finite samples. For arbitrary weights the identical pointwise assignments give the same pushforward argument. This supplies a global assignment in the sense relevant to [Abramsky and Brandenburger](https://arxiv.org/abs/1102.0264).

The tuple is also the least information sufficient to answer every view exactly. Equality of tuples is the intersection of the views' equality relations. If two words must remain distinct in a component they remain distinct in the tuple. On attained tuples the fourth-power rule and visible output are inherited from the components of a nonempty family.

The earlier [conflict theorem](../dispensable/Conflict.lean) asked for a record derivable separately from either view. That forces every identification made by either view. Its finest possible partition is the equivalence closure of their union. This can erase a required comparison. That conflict is real. It says nothing against a common refinement.

## All reductions of the 64-state example

Start with the [previous 64-state machine](../dispensable/Silent.lean). Write its state as (v,s,d), with visible label v, two-bit quaternion slot s and a counter d modulo four. Keep all contacts, visible labels, repeat, order, triangle, alternating loop and triangle-versus-repeat tests. Count records up to renaming their attained outputs.

* There are 27 stable visible-preserving partitions. Counts by number of classes are 1 at 4, 7 at 8, 11 at 16, 7 at 32 and 1 at 64.
* Six preserve all tests. They are the full state, Q = (v,s), and four records Tₘ = (v, s XOR (m times floor(d/2)), d mod 2), for m = 0,1,2,3.
* Of the ten distinct pairs of proper reductions, Q with T₀ retains 32 states jointly and has a valid common 16-state reduction. The remaining nine pairs separate all 64 states jointly. None of those nine has a common reduction passing the tests.

For Q and T₁ specifically, Q gives v and s. T₁ gives the low bit of d. Its slot differs from s exactly when the high bit of d is one. [recovered and exactCost](Global.lean) prove the inverse and lower bound against any deterministic exact simultaneous record. Six binary digits suffice and are necessary. The conclusion applies to proper reductions alone even if full-state readout is never offered as an individual measurement.

[The first enumeration](enumerate_maps.py) starts with the identity and closes candidate pairs under all updates. All commands are permutations with inverses implemented by three repeats. The machine is transitive, so every congruence follows from pairs containing the origin. [The second check](certificate.py) independently scans all 32,768 subsets of the blank fibre containing the origin. Closed words implement every translation of the slot and counter. The origin class must therefore be a subgroup of the two binary slot coordinates times the cyclic four-coordinate, and it determines the other classes by translation. The two searches agree. Exhaustiveness of these counts is computational. The global theorem and parity statements do not rely on enumeration.

## What changes with one proper view per preparation?

Supply an extra access rule. Choose one view that merges at least two states. Keep that view fixed for the entire trial. Permit arbitrary further commands, including observation of that view after each. No lossless joint read, second copy of the same prepared state, view switching, preparation transcript or other full-state signal is supplied. Also allow random mixtures of preparations.

Encode two bits x and y with an independent fair coin c by preparing

    v = 0,  s = x + 2c,  d = 2(x XOR y).

All eight underlying states are reachable by the original commands. The low slot bit of Q gives x. The low slot bit of T₁ gives y. Both answers are exact. For each fixed parity draw x and c uniformly. In either parity mixture s runs over all four slots. Any single Tₘ permutes these slots, and Q ignores d. Thus the even and odd mixtures give identical statistics for any one proper view.

[Proper](Proper.lean) proves a stronger matching result directly for every proper strong reduction, independently of the list of six. Move a collision back to the origin using inverse writes. A collision in the same counter position would erase a repeat or triangle. A collision with odd counter difference can be doubled to produce difference two. Translate the resulting pair over the four slots. This pairs the even and odd samples by a permutation that works for every continuation. It persists also for adaptive commands chosen from the same view, by induction on the observed transcript.

[Bits](Bits.lean) verifies the two answers, the matching of random seeds, the impossibility of recovering parity from a single proper response profile and the exact one-bit repair for Q. Combining Q and T₁ reveals parity immediately. Nothing in the interaction law alone enforces single-view access.

## Which meaning of contextuality?

This restricted experiment is preparation contextual. In a preparation-noncontextual model two preparations with identical statistics for every allowed measurement must have the same hidden distribution. Perfect readout of either bit forces every supported hidden state to fix both answers, hence the parity. Hidden distributions for the two parity mixtures would have to be disjoint. Our explicit classical implementation stores that parity in d. It violates the extra demand of preparation noncontextuality while simulating the restricted experiment exactly.

For uniform bit pairs and a uniform choice of requested bit, [Marginals](Marginals.lean) checks the sharp 3/4 preparation-noncontextual bound for finite rational weights by clearing denominators. Each hidden state's four weights satisfy w00+w11 = w01+w10. Any two deterministic guesses score at most 3/2 correct answers out of two on average. Random guesses obey the same bound by convexity. The general task and bound are due to [Spekkens et al.](https://arxiv.org/abs/0805.1463).

A perfect restricted score is no evidence of quantum dynamics. When parity is hidden from all quantum measurements, the [optimal quantum worst-case success probability](https://arxiv.org/abs/1404.5153) for two bits is (1+1/√2)/2. Here parity is present in the classical message. Access restrictions hide it. The hypotheses differ.

## Verification

Run `sh verify.sh` in this folder. Add `--controls` to replay the prior fixtures. The native and local Obelisk engines agree on all future partition sizes and offered parity probe minima in [the receipt](joint.log). [Native data](joint-core.json) and [local results](joint-local.json). Four new modules use the preceding side study as an import. Both audits checked 33 declarations with Lean 4.36.0, one job and warnings as errors. All dependencies lie within the three permitted standard axioms. The Node display check covers all 75 view and access combinations. This is an isolated study with v7 read-only.
