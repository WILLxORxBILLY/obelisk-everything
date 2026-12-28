# The same obstruction at a receiver and a turn

[Whole argument](Map.md) · [Inspect every route](Read.html#routes) · [Native runs](native/join.log) · [Square and exhaustive controls](native/strict.log) · [Lean](proof/Probe.lean) · [Dependencies](proof/check.log)

**What is assembled here.** The [wiring study](../wiring-01a290db/Report.md) already gave the detour and an arbitrary bit repair. The [retained-square study](../retain-01a2915b/Report.md) already gave the nested commutator. Here I compose their actual operations, prove when the resulting record suffices, and give a label-preserving realization. I use three named sites. Each of the three two-edge graphs has one center c. Site 2 is always the requested receiving position. It need not be c. The graph is known and fixed.

## A. Two requests on the same run

Write y = 1 or 3 for the duplicated label and e = 0 or 2 for the original unmatched label. Start from O(1,e) = (1,1,e) or O(3,e) = (e,3,3) with auxiliary bit zero. D(y,e) = (y,e,y). Let e′ = e XOR 2. If there is a direct edge from the unmatched site to site 2, use the old cycle O(e), D(e′), O(e′), D(e), O(e). Otherwise move the unmatched label along the unique path to 2 and back, using a crossing at each move. Moving left uses B, moving right uses its inverse on the pair ordered by site number. Thus the even label flips on each detour move. Omit steps with no change.

At each state, before the next change, request both the next triple and the truth of “this is D(y,e) for the original preparation.” No origin label or step count is an input to the controller. Compare the two runs from 110.

| Graph | Current triples in order, including return | Original charge differs | Seam before change | Ready |
|---|---|---|---|---|
| 12, 23 | 110 → 121 → 112 → 101 → 110 | 01100 | 00110 | 00010 |
| 12, 13 | 110 → 211 → 101 → 211 → 110 | 01010 | 00110 | 00100 |

On the direct path 121 is early from 110 and correct from 112. Its successor is 112 either way. On the detour 211 goes to 101 once and to 110 once. Both visits are unready. Even the original charge agrees. This is the exchange between movement and recognition.

| Native target, given graph and current triple | Direct, 32 rows | Detour, 16 rows |
|---|---|---|
| Next triple | [0 bits](native/directMove.result.json) | [1 bit](native/detourTurn.result.json) |
| Ready | [1 bit](native/directRecognize.result.json) | [0 bits](native/detourRecognize.result.json) |
| Does accumulated charge difference solve the missing task? | [Yes](native/directDebt.result.json) | [No](native/detourDebt.result.json) |

Across all 48 rows there are 28 visible graph/triple records. One bit suffices on each. The script extracts a single partial controller from current records and runs it to first return from all twelve starts, checking the chosen primitive, next state and receipt. There is no running index in that controller. The four-position lists specify and audit its behavior. The initialization and access to the named sites are supplied.

## B. Why two links can pay for one bit

Use the common FourStates chart. Write λ(i,j) = 1 on opposite surface parities. Under the assigned excitation reading this equals the interior-cross test, and under the toric reading it equals the mutual linking test. In local graph order (leaf, center, leaf), let

    C(p) = λ(left,c) λ(c,right).

On the copied sector there is exactly one even site. Thus C is one exactly when that site is the graph center. Each effective change moves it between center and leaf. Hence C alternates regardless of which leaf is used. Accumulate s′ = s XOR C(p) using the pre-change triple. On any two consecutive changes s is complemented, and on four it returns. This is a local consequence of incidence. The lengths describe the orbit. They are never consulted to choose a move.

On detours, the same triple occurs twice with two moves between the visits. On direct routes from opposite preparations the common triple occurs with the two initializations offset by two changes. The center indicator has the same initial value in those two preparations. Consequently the seam separates exactly the visits needed in both arguments. For a direct path the charge difference bit equals s XOR C(p) XOR C(O), with C(O) fixed by graph and y. For a detour that identity fails. Initializing once and advancing s as above preserves the full augmented starting state on return.

**Exact classification for the supplied routes.** Allow any toggle w(i,j) on the ordered mixed pair about to move, center first, leaf second. There are eight inputs. Keep the same zero initialization, deterministic current decoder and exact reset. The joint task is possible precisely when

    w(y,e) XOR w(e′,y) = 1     for each of the four (y,e).

Necessity follows already on the detours. The two identical intermediate triples require different successors. The two increments between them are w(e′,y) and w(y,e). For sufficiency these equations give a flip across the two halves starting at stable outputs on direct paths for either center placement, and across the repeated visits on detours. On direct paths each half starts at zero or one respectively, and the final single move into a given D from its unique preceding O adds the same increment for either origin. All four increments sum to zero. Different y values never share a triple. This proves the criterion.

The equations pair disjoint entries, leaving four free binary choices. Exactly **16 of 256** tables work. If only the two surface types are read there are two, toggling on the even center or on the odd center. They differ by changing the current bit convention by C(p) XOR C(O). This last expression is available from the graph and triple. No claim of a unique wiring follows. [Exhaustive test](native/strict.py) · [Lean factorization](proof/Probe.lean)

## C. Two implementations and a failed identification

**First implementation, at completed words.** Load the earlier [square and crossing implementation](../retain-01a2915b/native/wire.py). On an ordered pair i,j use B² and the square with first lead the second rail of j and charge the second rail of its rail fusion with i, injected into the square. Call the two lifted edge operations F and G. Use left-to-right commutators [A,B] = A B A⁻¹ B⁻¹. The earlier calculation gives [F,[G,F]] adding λ₁₂λ₂₃ and returning the labels. In detail, if a,b are those links and x,m,z the three second rails, [G,F] adds b(1+x)+az in binary arithmetic. F translates x by a, giving ab on the next commutator. Our run checks return and sign on all 64 triples, with 16 flips. It also checks both leaf orderings on every route. Using the whole fused charge in that one-lead implementation gives zero nested flips and fails even together with the charge difference record. [Control](native/wholePlusDebt.result.json)

**The failure inside the word matters.** The nested word leaves the two-copy sector during all 48 tested moves. In one local frame 011 becomes 231 before returning. Counting the complete ten lifted letters as a single primitive would change the preservation requirement. The visible half-crossing braid completion has yet another contract and [larger exact memory costs](../retain-01a2915b/Strict.md).

**Second implementation, preserving the labels.** Use the actual [PortRecovery.square_law](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean#L51). The two rails a,b of the center have XOR one exactly on an even label. The active pair is mixed, so its whole rail fusion q is nonzero. Holding the labels fixed, pass the same bit through two square relations with that q and first inputs a then b. By the square law,

    (a,s) ↦ (a,s XOR a),    (b,s XOR a) ↦ (b,s XOR a XOR b).

The second component is precisely s XOR C(p). Then apply the chosen original pair move. The controller selects the pair from the old bit and triple before the square evaluation. The two evaluations and move are one prescribed update with no interleaving. These are auxiliary read and carry connections. They are additional to the bare B, inverse B and R menu. The relations leave all three labels fixed even between evaluations. The statement concerns label multiplicity, with no assertion of microscopic strand identity or separate charge conservation.

Both implementations submit identical attained recovery data to Obelisk and give [the same](native/jointControl.receipt.json) [checked digest](native/squarePair.receipt.json). This equality concerns the compiled question. It cannot certify equality of the internal processes. Individually accumulating either rail misses the target and can fail to reset. Offering both separate accumulators requires both probes. Their running XOR needs only one bit and resets. [Probe control](native/separateRails.result.json)

## D. Verification boundary

[Probe.lean](proof/Probe.lean) proves the two-square identity, two- and four-step identities, the two-visit decoder criterion via the frozen recovery theorem, and free-table parameterization. The graph argument and the identification of the two constructions above are written proofs with finite enumeration. The native finite operation judges supplied record, target and probe columns. Python constructs those columns from the operations and checks the controller. No physical interior register, privileged graph or compulsory encounter is inferred by the algorithm.

## E. The same bit from the six response classes

The [continuing Γ calculation](../gamma-logic-01a2913b/Report.md) uses u = x−y, v = y−z in Z/4, identifying (u,v) with (−u,−v). In this paragraph x,y,z are the three labels in local graph order. Put a = u mod 2 and b = v mod 2. The inverse right and left crossings T,U act by (u+v,v) and (u,v−u). Their squares K,L toggle the high bits by (b,0) and (0,a). Simultaneous negation toggles them by (a,b). Therefore KL fixes the response class exactly when (b,a) is zero or equals (a,b). K fixes it exactly when b is zero.

    Increment of the retained nested word
      = ab
      = 1 if KL fixes the response class and K moves it, else 0.

This is a comparison of actions on the quotient. The nested word acts on a separate lifted state carrying the seam. On the mixed sector, KL alone fixes exactly the two classes [1,1] and [1,3], called e,f in the Γ calculation. Outside that sector all four same-parity classes are also fixed. The subtraction of the K-fixed classes is essential. On the copy sector, the same event means the two leaves agree. Outside the copy sector the leaves can differ, as 103 and 101 demonstrate. These two triples give the same increment and distinct equality futures.

**The exact smallest record for all future increments.** Supply arbitrary future adjacent crossings, with the ability to query the increment at the current triple. The empty continuation and one use of U or T give

    (ab, a(a XOR b), (a XOR b)b).

This tuple is 000, 010, 001 or 100 for ab interpreted as the two digits 00, 10, 01 or 11 respectively. Thus the three responses recover (a,b). The crossing action on low bits closes on this pair, so it predicts every later increment. These are exactly the same classes as the record for future surface equality. Three states suffice and are necessary on mixed triples, four on all triples. The current increment alone needs respectively one or two additional binary probes from these two offered continuations. This concerns predicting increments. Predicting an absolute seam value also requires its initialization or current value.

The other studies now fit in one sequence of refinements. Across all triples, surface comparison needs 4 classes, equality under crossings needs 10, and equality after allowing ordered meet/join needs 34. On mixed triples the first two counts are 3 and 6. The 34-class menu can leave the mixed sector. [Actual crossings, stable partitions and native collisions](native/fixed.py) · [Results](native/fixed.log) · [Kernel identities](proof/Probe.lean#L60)

The three-state quotient already predicts the sign increment. It lacks which member of an opposite pair is present. The six-state equality observer knows that extra distinction. Neither can tell two visits to precisely the same triple apart without an accumulated record. This is why sign production, observation, and retention belong in one comparison and have different minima.

## F. Independent cross-check on reusable words

A concurrent [composition calculation](../composition-01a2915b/native/compare.py) arrived during the audit. I saved and ran [the exact comparison code used here](native/compare_snapshot.py). It constructs 128 directed word actions, takes one representative word per action, checks the generator maps, and compares their partitions. It uses F,C for the left and right lifted contacts, in execution order. Rotation means substituting F ↦ C and C ↦ (FC)⁻¹. It is a change of available context, with no claim of physical spatial rotation.

1. Restricting the single-rail action to its four marked triples leaves 32 word classes. FFF and CFC agree there. In the [cyclic handoff chart](../whole-map-1220/Bridge.md), the quaternion sign is (c + floor(a/2) + floor(b/2)) mod 2. It gives 1 and 0 respectively. The restricted action together with that single sign determines exactly the full 64-class rail action. The sign already belongs to the 64-class data.
2. FCCF and CFFC agree even as 64-class rail actions. After the substitution above, initialize 010 and the seam at zero and read just the terminal seam. This distinguishes them. The same single additional test resolves *all* such ambiguity across the 128 directed representatives. Access to the substituted word is supplied. It cannot be computed from the 64-class record alone.

[Native one-bit repairs](native/frame-check.log) · [Sign](native/sectorSign.result.json) · [Terminal](native/rotatedTerminal.result.json) · [Independent probe search](native/frames.py)

The 32, 64 and 128 counts are sizes of classes of operations under increasing use, distinct from live trajectory memory. This is the quantitative connection between the quaternion and seam studies. It also specifies where they stop being interchangeable.

## G. Three response states and four successful phases give six together

The [parallel atlas](../atlas-3e80-cross/Join.md) read the seam result above and matched it to the [successful middle-pivot stream](../context-1220/Cycle.md). The following is my direct check on the original triples, counting this as a shared calculation. For each mixed triple p let m indicate any equal pair. Permit an edge exactly when its double crossing would move its pair. Cross with the central site as pivot. If the minority parity is at an end, moving it to the center leaves the agreement of the other two unchanged. If it is at the center, either permitted move flips exactly one of the two majority labels by 2. Hence

    C(p) = λ₁₂ λ₂₃ = m(p) XOR m(next pivot state).

Along successful pivot moves, a carried bit s that adds the retained increment therefore has invariant s XOR m. Starting the bit at the initial agreement makes s track agreement exactly. This implication is conditional on the mode of update. Under continuous copy preservation m stays one. There the increment records information agreement cannot carry. Applying the middle-pivot rule at a center-minority copy would immediately break it. This is a concrete reason to distinguish the two transition laws even when their increments match.

The seam future names the minority site j in three ways. The successful agreement stream names the phase (m,m′) in four ways. Exactly those pairs satisfying [j is center] = m XOR m′ occur. Two end choices each permit 00 or 11 and the center permits 01 or 10. That is six jointly feasible states, each represented eight times. Their fibres coincide exactly with (u,v) modulo simultaneous sign. The seam future needs one equality bit to obtain the six. The successful stream needs one endpoint test. Their joint reading needs zero further bits. These are experiments on the same preparation, with no promise of undisturbed sequential access. [Fresh three-way comparison](native/paired.log) · [Code](native/paired.py) · [Parallel formal table](../atlas-3e80-cross/Crosswalk.lean)

For example 102 and 021 have the same successful stream. Only 102 allows the left edge. Conversely 013 and 011 have the same minority location and opposite agreement. A permission-sensitive observer separates both pairs. The identity for s XOR m is checked algebraically in [Probe.lean](proof/Probe.lean). The transition premise is checked on both possible branches whenever both are legal.
