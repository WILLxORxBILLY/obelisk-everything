# A memory passed between disjoint exchanges

The current comparison graph can encode the next instruction, even when consecutive contacts share no participant. The construction needs a law translating the graph into permitted actions. Bare charge and otherness do not compel that law or even a first action. If a new group sees only its own unchanged comparisons, it cannot read a signal written elsewhere.

## Model and observation

Use the [serial preparation](Serial.md) in a nondegenerate binary alternating space of even dimension d ≥ 4. Initially each nonzero charge occurs once. An actor x positive to y changes only the target to x+y. First a acts on b giving c=a+b. Preserve P=span(a,b) as a subspace of current comparison rows. In this study no inputs from earlier snapshots are passed to the decoder. Charge labels in the calculations describe the proof only.

A hole is an absent nonzero row, a double a row carried twice. With at most three holes the support exceeds half the ambient space even after omitting zero. Therefore it spans, distinct charges give distinct rows, and any absent row is an XOR of two present rows (the support intersects its translate). Compare a missing row to a present carrier by reading its bit. Compare two missing rows by decomposing one into two present rows and taking the XOR of their readings. Thus the graph alone gives all patterns below. This involves global relational access. No physical search procedure is derived.

## Both original participants can leave

Remove the two participants in the seed encounter together. This is a separate preparation choice, not a legal exchange. The holes are now a,b. The other carrier of c was never in that encounter. P is readable immediately before and after departure. The following rule covers all subsequent steps. Put Q=P perpendicular.

1. **Two holes and no double.** Choose any r,s in Q with B(r,s)=1. Let r act on s. Write t=r+s. The holes are now a,b,s and t is doubled.
2. **The moving hole is silent to both old holes.** The sole hole positive to t is s. The other two holes identify the unordered pair a,b. Choose either one as p. Let p+t act on p+r, where r=s+t. The result is s. The new moving hole is h=p+r.
3. **The moving hole is positive to one old hole.** Again h is the unique hole positive to the double t. Now h+t acts on either carrier of t, giving h. This restores the two-hole population.

All three contacts are positive by bilinearity. At step two both operands have nonzero components in each sector and are present. The last actor is p+s. The two positions used by step one finish at r,t. Step two begins at p+t,p+r and finishes at p+t,s. Step three begins at p+s,t and finishes at p+s,p+r. Those last two are mixed, while every possible next first pair is pure Q. Thus every permitted continuation is disjoint at consecutive steps, including across the return. The same positions may reappear later. All three snapshots differ up to graph isomorphism. No clock, stored phase, directed reference or identity comparison across snapshots is used.

This preparation would be the same if the two originals had simply left before acting. It establishes survival after departure. It cannot certify that the initial exchange happened.

## Keeping the population closed

The second construction uses only legal individual exchanges, including startup. The two original positions remain passive, never identified or used again as operands. At the seed the missing and doubled rows recover P. Pick any ordered positive pair r,s in Q. For the proof write b=1, a=2, s=4, r=8 in a paired basis. Thus c=3. Act by r on b+s, i.e. 8 on 5. From here on recover the frame anew from the holes and doubles.

| State | Holes | Doubles | Actor on target | Result |
|---|---|---|---|---|
| A | 1,5 | 3,13 | 4 on 11 | 15 |
| D | 1,5,11 | 3,13,15 | 12 on 7 | 11 |
| E | 1,5,7 | 3,13,15 | 8 on 15 | 7 |

After E the pattern is A. Either carrier of 15 works. No contact immediately reuses either of the preceding positions. The old pair's charges 2 and 3 never participate in this cycle.

**Why the numbers are recoverable.** Each pattern's exceptional rows span the entire four-dimensional frame. For A, 1 and 3 give 2, while 1+5 gives 4 and 13+5 gives 8. D contains those rows. E does too. The frame is nondegenerate. All 720 paired changes of basis were tested in Lean. Only identity carries any listed pattern to any listed pattern, and then only to itself. Therefore the pattern and coordinates within this subspace are intrinsic. This argument applies unchanged in higher dimensions because the exceptional rows themselves determine the subspace. The rest of the population can be ignored once the exceptional rows are known.

In both constructions, directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), equality of current graphs implies equality of P and the permitted menu under the stated rule. The graph does not identify which identical carrier was changed, the number of cycles completed or an absolute coordinate system.

## Why an isolated fresh group cannot read the instruction

An exchange affects only comparisons incident to its target. If the next group's input contains only comparisons among unchanged positions, it is identical before and after. For example 4 on 11 is enabled in A and disabled just before startup, while those two positions' mutual comparison is unchanged. Directly by Obelisk.recovery_iff_constant_on_fibres the changed permission cannot be recovered on that input. At least one extra binary distinction is necessary for that two-case decision. One comparison suffices for those two alternatives if the changed target and an appropriate probe are accessible. For example its comparison to 4 flips under 8 on 5. Locating that target is an extra resource.

A stronger obstruction applies already at the seed. Allow any offered ordered group of k distinct positions, including a nominated positive contact. The rule sees the induced comparisons alone and must be safe on every offer. If k ≤ d/2+1, **every** possible such view occurs with the nominated contact equal to the destructive inverse a on c. To realize a view choose the projection of each extra charge onto P to give its two prescribed endpoint bits. In Q take independent paired axes e_i,f_i for the k−2 extras. Add to projection i the vector e_i plus a sum of f_j for j<i. Choose the coefficient of f_j to correct exactly the requested comparison with earlier extra j. The e_i ensure distinct available charges outside P. The inverse restores uniformity, whose symmetries move P. Transforming the history and matching final carriers gives the same final graph with different historical row planes. By Obelisk.recovery_iff_constant_on_fibres no nonempty such rule guarantees recovery. This is a lower bound for an isolated offered group, not a sharp threshold or a bound on protocols examining several groups.

## Verification and limits

[Lean](Renewal.lean) checks frame rigidity, transition tables, disjointness in the representative frame and general fibre implications. The geometric reductions are written arguments. [Graph decoder](relay_check.py) reads back the menus from unlabeled comparisons in representative coordinates for every initial perpendicular pair at both sizes, with both choices of p. [Results](relay.log) · [Lean version](renewal-lean.log). [Template search](small_renewal.py) found the closed cycle up to a basis change. The independent [four-state experiment](renewal.py) and [log](renewal.log) record a different rule that succeeded at 63 and stalled at 15, superseded here by the three-state cycles.

What remains is a way to address the changed comparison without scanning the population or holding a reference. The cycles prove that memory can be stored and overwritten in the graph. They do not prove automatic readout, compelled activity, or unbounded accumulation of history.
