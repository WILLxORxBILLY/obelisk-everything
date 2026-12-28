# Two rows can start safely. Three rows per test can continue.

## Interface and quantifiers

Use the [serial model](Serial.md) after one encounter in an even-dimensional nondegenerate alternating binary space of size N≥16. There is one carrier of every nonzero charge except b is missing and c=a+b is doubled, with B(a,b)=1. P=span(a,b) must be recoverable from the current graph, expressed in comparison rows. The same anonymous memoryless rule permits directed positive contacts at every step. Require at least one permitted contact at each reachable graph and safety for **every** permitted serial continuation, including every prefix. No clock, phase input, saved state, preferred coordinates or external veto.

Measure width by the number of full comparison rows jointly inspected in one test. At width two the endpoints see their aligned rows with the endpoints distinguished. Other positions are anonymous. At width three they can ask existence or absence questions over third participants, one extra row at a time, combining the answers. Counts within rows are allowed. This is a bound on simultaneous relational access, not the total number of participants queried. Scanning other participants is unavailable at width two. Unary and binary endpoint information alone includes any count computed from those two rows.

## Two-row classification

Put H=N/2 and M=N/4. For actor x and target y let the signature be

    (degree(x)−H, degree(y)−H, common positive neighbors−M).

It determines the four column counts of their two-row matrix including the two fixed endpoint columns. It therefore determines their complete anonymous observation. In the initial uniform population the counts are H,H,M by independence. After the seed the changes are

    (u'−u, v'−v, u'v'−uv)
    (u,v) = (B(x,b), B(y,b)),  (u',v') = (B(x,c), B(y,c)).

The four equal choices give zero and the twelve ordered unequal choices give twelve distinct nonzero signatures. All occur already in four dimensions.

Exactly four signatures are uniformly safe for one additional exchange from the seed.

| Signature | First contact example | Second contact with identical signature that loses P |
|---|---|---|
| (0,1,0) | 4 on 10 | 5 on 8 |
| (0,−1,0) | 4 on 11 | 5 on 9 |
| (1,1,1) | 6 on 10 | 5 on 8 |
| (−1,0,0) | 7 on 8 | 5 on 9 |

Here 1,2 and 4,8 are paired coordinates, a=1, b=2. To prove the positive claim, write z=x+y. In these cases the projections of (x,y) on P are respectively (0,b), (0,c), (b,b), (c,0). Positivity forces their perpendicular components to pair positively. Hence b,y,c,z are distinct with two holes b,y and two doubles c,z. The matrix of comparisons from holes to doubles has diagonal ones and exactly one off-diagonal one. The location of that extra one is fixed by the chosen signature. Choose **one** signature as the rule. The row sums and column sums then distinguish b and c within their respective classes. For the first signature, for instance, b is the hole positive to just one double, c the double positive to both holes.

All missing comparison rows can be reconstructed by taking the binary span of present rows and deleting present rows and zero. More than half the charges remain so they span. To evaluate a missing row against a present double, read its bit at either carrier. Directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), the same graph gives the same recovered plane for this one-step rule. The seed has a different number of doubles. Mixing signatures of opposite orientation is not required.

## Lower bound for indefinite safety

The [certificate table](joint.log) gives one path for each of the 13 signatures. Nine fail immediately. For the other four the second contact has exactly the same signature as the first. A stationary two-row rule permitting that signature must therefore permit the entire displayed path.

The last four numbers of each certificate are the images of the basis 1,2,4,8 under a linear comparison symmetry. It preserves final charge multiplicities and moves P. For example after 4 on 10 then 5 on 8 the holes are 2,10,8 and doubles 3,14,13. The map with images 4,10,5,2 cycles the holes 2→10→8→2 and the doubles 3→14→13→3, and takes P to span(4,10).

Apply this symmetry to the whole history and match final carriers by a permutation. The final adjacency matrices agree. Their historical planes in row coordinates differ because the remaining support spans. The transformed history is also admitted, since the seed encounter is unnamed and observations are invariant. **Directly by Obelisk.recovery_iff_constant_on_fibres, every nonempty stationary endpoint-only rule fails recovery.** Extending the maps by the identity on the complementary paired coordinates preserves multiplicities. The added uniform population contributes exactly the change in the baselines H,H,M, so the certificates work in all stated dimensions.

## Width three suffices

For endpoints x,y with positive comparison, require x to have degree H−1 and y degree H. Inspect other participants one at a time. Require a second carrier of x's row. Also require either of the following.

* Some other participant has y's row.
* Some other participant has the XOR of the two endpoint rows, and no participant has degree H+2.

These are Boolean flags from separate third-row tests. An endpoint cannot have degree H+2 here. Use a consistent current snapshot. The rule does not alter a charge while reading.

At the seed only c has a twin. Its positive neighbors of degree H are a and a+q for nonzero q in Q=P perpendicular. No high degree H+2 occurs. The XOR test excludes a because b is missing. Exactly c on a+q is permitted.

After that exchange b+q is doubled and a+q missing. The two doubled charges c and b+q have degrees H−1 and H respectively. To check this, the degree change from the extra exchange at any w is B(w,b+q)−B(w,a+q). Choose r in Q with B(q,r)=1. The present charge b+r had degree H+1 and now has degree H+2. Thus only the first branch can fire. Exactly c on either carrier of b+q is allowed. This restores a seed up to carrier permutation. Every step changes the number of repeated rows. Each return can recruit a different q.

Both kinds of state lie in the [serial family](Serial.md). The repeated row whose silent rows are XOR-closed is c. Its unique single positive neighbor lacking a c-shift is a. Directly by Obelisk.recovery_iff_constant_on_fibres the plane is constant on graph fibres at every prefix. Together with the lower bound this proves **minimum width three** for the stated interface. It does not show that one fixed third participant suffices, that counting is necessary, or that the access mechanism is forced by charge and otherness.

## Verification

[Joint.lean](Joint.lean) checks coverage and all 13 paths and basis maps by native decision in four dimensions, plus general fibre implications. The extension, one-step classification and width-three invariant are written proofs. [joint.py](joint.py) checks the certificates at 15 and 63 participants and independently compares all permitted contacts with the rule's predicted transitions at the seed and every one-pair modification in canonical coordinates. Carrier permutations do not change the tests. [Output](joint.log) · [Lean version](joint-lean.log).
