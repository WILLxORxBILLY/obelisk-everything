# Can two networks need each other and still move together?

[Interactive three-dimensional view](mutual.html) · [Lean](Mutual.lean) · [Verification](mutual.log) · [Exact tests](mutual.py) · [Counts](mutual-check.log)

**Yes, for mutual dependence defined by guaranteed correction of one unknown fault.** A fault can force a comparison to change without leaving a persistent change in the repaired data. The exchange axiom supplies the algebra. Wiring, repeated updates, replica layout and fault tolerance are explicit model choices. None is a deduction that the universe implements this protocol.

## The Mutual Repair Theorem

Take an injective [closed quartet](Closure.md) $p=(u,b,y,x)$ with $S_{ub}$ exchanging $y,x$ and $S_{yx}$ exchanging $u,b$. Keep two copies of each role, in rows $a,b'$ of four slots. Left sees both copies of roles 0,1,2. Right sees both copies of 0,1,3. Roles 0 and 1 genuinely overlap. There is no protected slot. The input promise is at most one arbitrary value replacement in the eight slots before a round, with unknown position and unknown healthy quartet. The loss of partner access is a separate test of what each side could infer. The model does not promise simultaneous correction of two faults or an arbitrary failure of a whole network.

For role $i$, use the first row's other three roles to predict $t_i$ by the closed equation for that role. For example, $t_2=S_{a_0,a_1}a_3$. Compute the [exchange vote](Maintenance.md) on $a_i,b'_i,t_i$ with witnesses $a_{i+1},a_{i+2}$ modulo four. If the copies agree, they are correct. If either is wrong, the other copy and the prediction are correct. In the case where the first copy is wrong, both witnesses are intact. The exchange word therefore returns $p_i$ in all cases. The next tuple is written in duplicate. The same rule handles shared roles. See predict and correct.

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** Target the original value of the side's private role. Read the six local slots, with even their raw values available. In the harmonic example the shared roles are $\infty,0$. The two possible left views are identical.

| Healthy private values (left, right) | Left copies seen | Right copies hidden | Required left answer |
|---|---|---|---|
| $(-1,+1)$ | $(-1,+1)$ | $(+1,+1)$ | $-1$ |
| $(+1,-1)$ | $(-1,+1)$ | $(-1,-1)$ | $+1$ |

Reflect the construction for the right. No local computation can guarantee recovery in either direction. One joint binary comparison $t_i=a_i$ suffices. If true take the first copy, otherwise take the second. This is the minimum number of binary answers for this target. Computing the comparison can require joint access. It is not a bound on one-way message length. Lean proves fork, alone, lower and upper for either private role in every permitted quartet. The determination here is from the current damaged slots. A trusted prior record could change the problem.

## The Common Motion Theorem

After correction apply [the relay](Relay.md) using roles 0,1 as anchors then the current 2,3 as anchors. Every slot changes on a healthy round. Two healthy rounds return exactly to the initial data. No copy stays behind carrying the old value of a moved role in its original slot.

Each step acts by one common bijection on both rows. Every predicate invariant under a simultaneous exchange of all eight values stays fixed, including every equality between arbitrary mixed exchange words, with the slot labels retained. Thus even a reader with both networks' combined diagram sees no deformation between healthy rounds. The intermediate relay steps also preserve it. Healthy joint values determine all word-valued computations by equivariance. This says nothing about an external recorder comparing asynchronous stages or a stored intermediate held across a move.

## The Repair Visibility Theorem

Lean's visibleRepair gives an exact equivalence on the promised domain. All simultaneous-exchange-invariant predicates agree before and after the corrective round **if and only if** both input rows were already healthy. A genuine fault breaks copy equality. The repaired rows agree. That single relational witness suffices. The corrected output is exactly the same as the healthy output for that starting quartet, so none of the fault history survives in these data alone.

This model needs the partner for guaranteed repair. Healthy operation alone need not require access to the partner at each step. The shared copies provide redundancy during damage, never a compulsory stationary register during common motion. The definition differs from [static dependence of comparison rows](../continuation-readout/dependence/README.md).

## Reversibility and gravity

The healthy round is reversible on its healthy domain. Fault correction as a data update is many-to-one, even though its output expressions use exchanges. A reversible full implementation would have to keep distinct damage histories distinct somewhere. The model does not derive a blank, an unlimited supply of fault storage, or a cyclic reversible eraser. Treating the eight repaired slots as the entire state of a reversible fault-correcting universe would be incorrect.

One equality being restored does not specify closed-path transport, a metric response, or a gravitational source. The next test is to retain the reversible fault record explicitly and ask whether its joint relations with the next healthy exchange must change any closed-path observable. Compare a reference that moves in common with one held fixed across the round. The [held-reference criterion](Relay.md) predicts visibility for the latter precisely when the old value moves.

Run bash mutual.sh with the local Relay and Maintenance dependencies and Lean 4.36.0. Run python3 -B mutual.py for the harmonic checks and to regenerate the visualization. Depth marks copy number and height indexes stages. These are display axes.
