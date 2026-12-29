# What would make the evidence inevitable?

Use the accumulating record of [OnlyThoseTwo](../access/OnlyThoseTwo.lean). A ready ordered pair consists of two present constructions with a positive comparison and permission, whose ordered product has not yet been made. Each act adds one such product and retains its operands. Every step therefore contributes a new construction. Finite traces are the objects of [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md). An infinite run here simply requires that every finite prefix follows that rule.

For a particular run compare the following properties.

1. Every ready ordered pair of **constructions** eventually fires.
2. Every makeable construction eventually occurs.
3. The union of all finite records contains the product of any two of its members for which the act is positive and permitted.

[Fair.lean](Fair.lean) proves their equivalence under the original pair-only permission condition (`OnlyTwo`). A ready pair remains ready until its product appears. Conversely every finite derivation can be followed in the union of such a run since at each step both operands are eventually present together and permission persists. The stronger `cofinal` says the entire contents of any finite alternative continuation eventually occur together. This does not prescribe an order of appearance.

The property is achievable. The proof of `schedule` enumerates pairs of positions from the old end of the record, revisiting each pair without bound. If the designated pair is ready it is served, otherwise some ready act is used. This constructs an existence witness, never a new permission rule. Under pair-only permission such an infinite run exists exactly when every finite continuation has a further act. Under the [four framework premises](../access/FIRING.md) it exists exactly when the initial record has a positive pair.

## What follows for the bit

[Record.recognize](../access/Record.lean) supplied a fixed positive tree for any connected comparison table with an edge. `Fair.recognize` proves that a wrong table excludes that tree at every stage, while the matching table makes the tree permanently present after some finite stage **if** the run serves all ready construction pairs. Thus the [two families of evidence](../access/POSITIVE.md) for the intrinsic bit become decisive in the limit whenever the relation promise and ambient assumptions there hold. No answer has to be inferred from an elapsed timeout.

Fairness here is a necessary and sufficient condition for **all** possible constructions. Much less might suffice for one particular test. Nor does the presence of a tree compel a participant to interpret it. The claim concerns positive evidence in the accumulating record.

## Source comparison

[The eight branch tips](BRANCHES.tsv) were checked against the previous study. [Step 90 and step 93](https://github.com/WILLxORxBILLY/obelisk-everything/blob/93e202458d2d869278b6cd419b1ac2d5a94e0fc1/framework-20261223/CHAIN.md) distinguish the things fixed by depth, permission from the pair alone, and the events actually enacted. `OnlyThoseTwo.can_be_put_off` already proves arbitrarily long delay. Its source at this pin has the [same digest](../access/FIRING.md) as the checked port. [Past.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/93e202458d2d869278b6cd419b1ac2d5a94e0fc1/framework-20261223/checks/lincoln/past/Past.lean) supplies an exhaustive example on a bare pair and studies how much history is needed. We use arbitrary starts and the actual permission predicates. The language branch update concerns [what follows on asking and retaining a reply](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0c427f292f9d83be8e2b71b089941946192f7c7a/obl-20261223/checks/Law.lean). [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) keeps the judgment of recovery external.

The later pin check also includes the [algorithm walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e8ab650d84a0c37ff9d373b9d6f3866673fd6a2e/algorithm-20261223/checks/lean/Chain.lean#L9718), where `turn_forced` and `production_forced` concern the form of operations under specified invariance conditions. Here the positive product is already fixed and the question concerns its occurrence. The [power sums search](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e5ff643504b9eaa00ef048303459b4607248f7c/beal-pickup-20261223/lean/Collision23.lean) concerns a different problem.

[The corrected deep-pass audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12d4219bfc239ed085a4c3f38200dcbac9b9b1e6/deep-pass-20261222/open-questions/CURIE.md) withdraws an inference from the absence of adopted laws to a specific symmetry requirement. This study treats the four premises as conditional and does not use a symmetry restriction on histories. `Ten.witness` instantiates the existing definition with every positive act permitted. It is a countermodel to inevitability even with that much permission. No law is claimed to be mandated by a historical quotation.

At [the subsequent algorithm pin](https://github.com/WILLxORxBILLY/obelisk-everything/blob/326fc2a311645a8141545f5d17f18fdbda370840/algorithm-20261223/checks/lean/Chain.lean#L10340), `braid_forced` proves uniqueness under effect preservation and separation. Its [companion finite calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/326fc2a311645a8141545f5d17f18fdbda370840/algorithm-20261223/checks/braid_q8.log) reports an order-24 group with a normal quaternion subgroup for that register. Neither result selects the next pair of constructions. These are source comparisons, separate from our replay.

The [closing update to the power sums branch](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c295cee66630854bc0f27c3ddb146538fd1ad28d/beal-pickup-20261223/lean/B16SevenFinal.lean) supplies thresholds for collisions of integer power sums modulo seven. It is independent of the interaction problem.
