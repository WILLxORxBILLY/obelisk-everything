# Can an evaluator recognize its own return?

[Lean proof](Recognition.lean) · [Finite checks](test.py) · [Results](check.log) · [Obelisk trials](recovery.json)

Continued evaluation does not require recognition of an earlier evaluator. We test one operational meaning of sameness. Does the present relationship give exactly the same answers as the initial one to every fixed probe? In the nondegenerate binary model this is equality of their charges. An uninterrupted physical lineage is a separate question. Two realizations identical in all accessible records cannot certify which bearer persisted. See [identity across reports](../../identity-arrow/README.md).

## Two histories, one continuing device

Let a positive pair (x,y) have relationship r=x+y. Each arriving charge q produces a verdict B(r,q). Apply the turn about q to both constituents, so the next relationship is r+B(r,q)q by [linearity](../reference/README.md). The evaluator can run on the current pair indefinitely. It has no copy of the original pair, and past probe identities depart. We even grant access to the entire verdict sequence.

Choose A,B positive and Z=A+B. Both histories have verdicts 11.

| Initial pair | First probe | Intermediate pair | Second probe | Final pair | Original relationship restored? |
|---|---|---|---|---|---|
| (A,B) | B | (Z,B) | B | (A,B) | Yes |
| (Z,A) | Z | (Z,B) | B | (A,B) | No |

The histories coincide after just one step. All further common inputs produce identical outputs. The device can even use the first verdict to choose the second probe, for example B on one and A on zero. The surviving information cannot answer the return question. In both rows the same physical process can run continuously.

## Two positive encounters connect every origin to every present

For nonzero charges s,t choose z with B(s,z)=B(z,t)=1 using the [common partner lemma](../../charge-persistence/Cone.lean). Probes s+z and z+t give two positive verdicts, taking s through z to t. If the final constituent pair is fixed, apply those same turns to it in reverse order to construct an initial pair with sum s. Each turn is an involutive isometry. Holding the current pair fixed therefore does not reduce the possible nonzero origins when earlier probes are unavailable. In particular even an invariant identity label read solely from the current sum at all times would have to be constant.

## The exact cost of a delayed yes or no

Assume all starting nonzero charges and probes are admitted. Require a deterministic exact answer after two more encounters. At the common present t, choose one arriving history for each origin. If two distinct origins s,w have the same extra record, give both a common two-hit continuation from t to w. One must say yes and the other no. Hence all origins must have different records. This is the separation theorem in Lean. In dimension d the record must distinguish at least 2^d−1 values at the same current pair, costing d fixed-length classical bits for d≥2. The endpoints and future probes may be revealed to the decoder.

A matching register starts at zero. On a positive verdict XOR in the acting probe, otherwise leave the register unchanged. Induction gives register = initial relationship XOR current relationship. A zero test detects return at any later time. This assumes initialization, update access to q, a protected register and a zero test. It proves sufficiency of d bits. If the only task is to answer immediately and discard the result, the delayed lower bound does not apply.

This example also corrects the proposed link to [continuity of judgment](../continuity/README.md). Recognition can be maintained in a separate trace while judgments change. If the act of recognition must instead use only a single shared verdict, the earlier obstruction applies. Neither continued agency nor return detection requires choosing preservation over transformation.

Run ./check.sh with a built v6 checkout as optional argument. Lean verifies reachability, the missing decoder from the present relationship, separation of records, and the trace identities. Python tests every origin and endpoint in dimensions 2,4,6, fixing an endpoint pair for each target and checking delayed continuations. Obelisk tests the delayed answer on the plane with and without the trace or an early answer bit.
