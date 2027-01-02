# The price of knowing a relation

[Interactive counterexample](pattern.html) · [General game and proof](PATTERN-GAME.md) · [Six-prime policies](PATTERN-BANK.md) · [Evidence ledger](PATTERN-SOURCES.md)

**A one-bit separation.** Both possible lists below cost exactly twelve F18 turns when the controller knows which relation holds. If it learns the relation only at read four, the exact deterministic worst-case price is fourteen. Revealing just that bit before read three restores twelve. The sensor, number of observations, data axes and restoration requirement stay fixed.

This statement holds for every n≥3. No spare coordinate helps. The missing information is one coefficient of one linear relation. All physical generators have already been disclosed when the controller commits to its third answer.

## The two histories

Work on the [clean F18 plane](ORDER.md). The initial state is (0,s) for arbitrary n-bit s. The fixed sensor b returns bᵀy at a clean boundary. Require exact pointwise restoration. Disclose x before read one and y before read two, with b,x,y independent. In this section x,y denote **question masks**, distinct from the two halves of the carrier. The list is

    x,  y,  b+x,  b+y+θx,  x+y.

Addition is binary XOR. The bit θ can be disclosed in advance, just before read three, or by announcing the fourth mask when it is due. The controller can use earlier public announcements but cannot condition its actors on s or its answers. It owes the actual ordered read boundaries even when an answer is logically recoverable. The maximization is over physical masks and the allowed choice of θ.

![The third move and its correction](pattern.svg)

## Lower bound for every ambient dimension

There are six obligatory changes, including return. The [frame metric](ORDER.md) implies that any total below fourteen requires all six frame differences to have rank one. Write the update as v dᵀ, with d the question difference and b·v=1. The prepared frame F changes to F+v dᵀ. Invertibility requires dᵀF⁻¹v=0. The physical pair implementing the change is (F⁻ᵀd,0) followed by (F⁻ᵀd,v).

Record each physical v by its three evaluations (b·v,x·v,y·v) in low-bit-first order. This compression loses no necessary condition. Every frame is the identity on the common kernel of b,x,y. It induces an invertible three-dimensional frame on the quotient. Each induced update still has rank one because b·v=1. Thus an impossibility in these three coordinates holds in all larger planes.

Use masks b=1, x=2, y=4 on the quotient. Let u,v,w denote the first three compressed update directions. u hits b and x, so u is 3 or 7. The others lie in {1,3,5,7}. The first three differences are 3,6,7. The last three are a basis in either history, forcing the suffix by closure.

|θ|Last three differences|Forced suffix directions|All feasible prefixes (u,v,w)|
|---|---|---|---|
|0|6,3,7|v,u,w|(3,5,3), (3,5,5), (3,7,5), (7,1,3)|
|1|4,1,7|u,v,u+v+w|(3,7,1), (7,1,3), (7,7,5)|

For the second row use 3=4+7 and 6=1+7. [Pattern.lean](Pattern.lean) checks both entire tables by testing all 32 prefixes for full rank at each boundary and exact return. The intersection is exactly (7,1,3).

The adversary can prevent that common prefix. After the first read the physical first direction is fixed, with b·u=x·u=1. Pick y outside span{b,x} with y·u=0. Such a y exists since the annihilator has dimension n−1 and meets that span in dimension one. The compressed first direction is then 3. Both histories agree through read three, so no late controller can realize both in twelve or thirteen turns. For a deterministic policy this adversary can be simulated before the run.

## Matching policy

Choose any physical first direction hitting b and x. After y arrives, evaluate it on that direction. If the compressed direction is 7 use the common prefix and the appropriate forced suffix. If it is 3 choose second direction 7. Before the third read, if θ is known, choose third direction 5 for θ=0 and 1 for θ=1. Otherwise commit to 5. Late disclosure of θ=1 then requires the single extra rank-one update

    direction 4, difference row 7.

It changes the third frame from the θ=0 prefix to the θ=1 prefix, preserving the current sensor row because b evaluates to zero on direction 4. Both frames are invertible. It adds two F18 turns and no read. Continue with the θ=1 suffix. Skipping this repair and forcing that branch's closure instead produces a singular fifth frame. The [native negative control](pattern-native/Collision.obl) exhibits a dual residual on four of the eight inputs at the attempted fifth read.

For larger n use a single linear section of evaluation onto the three-bit space, chosen after y arrives and constrained to map the first direction's code to the physical vector already used. A nonzero vector extends to a basis, so this section exists. Lifting the displayed vectors by that section preserves closure and invertibility. Equivalently [fork.py](fork.py) chooses physical second and third directions by linear solves, takes the correction when needed, and forms the suffix from the same physical vectors by XOR. In the common-prefix case it uses direction w again on the left branch. The rank-one correction calculation stays exact on the full plane.

Hence knowing the fourth answer's **formula** before read three matters even though its value is never requested early. The maximum of the two optimal prices for known formulas is strictly smaller than the optimal price for their union. This is a statement about the reversible interface. An ordinary Boolean implementation with free direct access to s has no such obligation.

## How broad is the effect?

[check_pattern.py](check_pattern.py) independently minimizes over literal three-bit frames, including nonminimal intermediate choices. Among all 116 unordered pairs of inequivalent templates with two through four distinct requests excluding b, in dimension three with one-at-a-time disclosure, no pair shows a premium. Equivalence is by change of basis fixing b. This example attains the first possible length in that restricted census. There is no general shortest-example claim for other calendars or repeated masks.

The [general solver](PATTERN-GAME.md) covers arbitrary finite menus. Its exponent depends on the number of requested positions. A remaining question is how the largest premium scales when only a small number of relation coefficients are hidden. This example proves a two-turn lower bound for one such coefficient.

## A bound for local changes

Suppose two lists differ at only one observation, all other announcements agree, and the controller can infer the alternative mask by that deadline. A policy for a designated branch can always be simulated on either. When the actual request differs, reach the designated frame F, postpone measurement, make a two-turn excursion to the actual row and undo that excursion in two turns. To see this, in the current coordinates the requested row is aᵀF⁻¹. It is nonzero, and one direction can hit it and b. Apply the [two-turn construction](SYNTHESIS.md) there. No extra sensor call is needed. The original policy can resume because it never branches on response values.

Under these common-history hypotheses the premium over the more expensive named branch is at most four turns, and the example proves two can be necessary. If the coefficient changes many obligations or future disclosure rules, the one-excursion bound need not apply. The exact supremum under the local hypotheses is left open here.
