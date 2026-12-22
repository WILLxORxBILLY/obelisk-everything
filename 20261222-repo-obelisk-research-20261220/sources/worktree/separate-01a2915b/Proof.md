# One shared setpoint and the ordered transformation

[Interactive experiment](index.html) · [Kernel proofs](Probe.lean) · [Checks and receipts](Evidence.md) · [Previous reduction](../order-01a2915b/Proof.md)

## The result in physical terms

The two-setpoint rule admits both the cancelling gate and a reversible rival that never cancels opposite live inputs. Contact during an update is stronger. If each update of the nine-cell carrier preserves at least one of its two setpoint depths in the same role, and repeating that same update gives the crossing, then **cancellation is necessary and sufficient for such an implementation** among the 24 calibrated tables. The preserved role can vary. No port was declared autonomous.

A single update shared by both lead placements leaves two possible tables. They agree on isolated inputs and cancellation. One reverses the ordered transformation partway through the return. One comparison using the existing transverse distinction selects the other table. Independently, requiring reuse on adjacent pairs with the braid relation eliminates the reversal, even with an unknown number of repetitions.

This is conditional mathematics about a specified retained carrier. It identifies what an actual boundary would have to supply. There is no assumed phase, clock, metric, amplitude rule or additive merger.

## 1 · Record, hypotheses and primitives

The source distinction is decisive. [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) defines site and setpoint admissibility. [Pairs](../../obelisk-v7/core/Obelisk/Pairs.lean) gives the point of depths (a,b) on meridian θ as (r,θ,h)=(b,θ,1−a). It is a cell exactly if 0<a≤b≤1. [CellTouching](../../obelisk-v7/core/Obelisk/Readings/CellTouching.lean) studies alternatives for contact. Its actual ShareLevel definition is

    IsCell(p) ∧ IsCell(q) ∧ (x(p)=x(q) ∨ y(p)=y(q)).

The disjunction keeps the roles. A radial depth appearing later as a vertical depth is insufficient. The same source explicitly leaves the choice of touching rule open. Requiring ShareLevel of consecutive encoded states is a supplied dynamical test. It differs from the fact that the actor in [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) becomes the second factor. That retention changes slots in the input presentation.

Use the [mixed star](../reference-01a2915b/Boundary.md) and the [preceding gate and rival](../confluence-01a2915b/Proof.md). The generated profiles r=23, t=13, s=12 satisfy t+s=r in binary fusion. On this plane a live [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) fixes its actor and swaps the other two live profiles. J=Tᵣ. E(x)=Jx+r exchanges 0 and r while fixing t,s. Externally use K={0,t,s}, internally E(K)={r,t,s}. In particular the external symbol 0 tests a live reference inside the crossing. The generated binary comparison B(t,·) distinguishes s from t.

    C(x,y)=(E(T_E(x)(E(y))),x)       L(x,y)=(x,Jy)       C′=L C L

Here T_E(x) denotes the turn whose actor is E(x). Reflection of the second lead changes the placement. C′ is different from C inverse. The two nontrivial C cycles and the fixed inputs are

    A   ts → 0t → s0 → ts
    B   st → 0s → t0 → st
    F   00, tt, ss.

The device U=(M,N) is a bijection K²→K² with U(x,0)=(x,x) and U(0,x)=(x,Jx). All nine inputs are admitted. Calibration fixes five rows, leaving the permutations of 0t,0s,t0,s0 over the other four. Numbers follow [the previous enumeration](../order-01a2915b/native/data.json). A table in the enumeration is an abstract completion unless a wiring word is given. A reusable reading here means that its own next value is determined from its present value under the named continuation, in the sense of [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md).

Use a single meridian and represent each output by one cell (a_M,b_N), with each list injective. The nine cells are the whole retained state space unless explicitly extended. Extra meridians or a latch at the same cell would change the resource count. This pair of charts is a supplied reading. The problem has no primitive identification of a profile with a depth.

## 2 · Why static admissibility fails to select a law

All nine output pairs occur. All are exterior cells exactly when 0 < min a, max a ≤ min b and max b ≤ 1. Thus five distinct depths suffice if one equality at the boundary is allowed. Six are needed with strict separation. A common three-depth chart for both outputs cannot encode nine exterior cells, since it gives only six admissible ordered pairs. Every cell interval contains the same cut, every pair passes Overlap and all crossed endpoint exchanges are legal. These facts are independent of U. Every endpoint on either side occurs three times.

A concrete witness uses a=(1,2,3)/14, b=(4,5,6)/14. The numerical spacings have no effect. Three distinct admissible devices on exactly these cells are

| input | 00 | 0t | 0s | t0 | tt | ts | s0 | st | ss |
|---|---|---|---|---|---|---|---|---|---|
| 12 | 00 | ts | st | tt | 0s | s0 | ss | t0 | 0t |
| 13 | 00 | ts | st | tt | t0 | 0t | ss | 0s | s0 |
| 21 | 00 | ts | st | tt | s0 | 0s | ss | 0t | t0 |

Rows 12 and 21 witness opposite answers to cancellation. Row 13 is a stronger rival for uniqueness. All three have actual finite wiring words. Let S swap the two leads and K₁(x,y)=(x,T_(Jx+x)(y)), where + here is binary profile fusion. In execution order, 12 is C S K₁ S C, 13 is C L C K₁ S K₁, 21 is C S L C C. [The word checker](native/experiment.py) computes all rows directly. [Steps.obl](Steps.obl) also realizes 12 and 21 using the earlier wiring before and after the crossing. The word identities specify transformations. They grant no permission to enact a word or treat its internal gates as one elementary physical event.

## 3 · A shared setpoint forces an autonomous port

For any U, let b(U,G) count the inputs p where U(p) and U(Gp) change both coordinates. One count is a mismatch of the actual same-role depths, another is the number of transitions outside row and column adjacency, and a third is half the minimum extra cell count in §7.

**Theorem.** For any bijection U of the nine pairs, b(U,C)=0 iff at least one projection q of U can predict its own value after C from its current value. In that case q is unchanged by C.

Each moving triple is a triangle. If three distinct points pairwise share a row or column, they all lie in one row or one column. For instance, two in a row and different columns force the third into that row. [Incidence.triangle](Probe.lean) checks this for the actual ShareLevel predicate. Each triple fills an entire line. The two disjoint triples cannot be perpendicular because their lines would intersect. The remaining three fixed cells fill the remaining parallel line. This gives a single conserved projection. Conversely q∘C=k∘q implies k³=id on three values. A fixed input gives a fixed value, so k=id. The identity decoder attains reuse. This is the [recovery](../../obelisk-v7/core/Obelisk/Recovery.lean) test applied to the requested continuation.

Calibration pins the direction. A contains ts and ss as **outputs** of 0t and s0, forcing N=s on A. B contains st and tt as outputs, forcing N=t on B. Hence U(ts)=0s and U(st)=0t. The unused cells force the remaining two joint readings to be t0 and s0 in either order. This gives 15 and 21. Applying the same argument to S U L restores the calibration and exchanges the roles. For C′ the two choices are 19 and 21. Both placements together force 21.

After the turn table has been derived, use the names 0,t,s ↔ 0,1,2 modulo three. Then C(x,y)=(2x−y,x). In these coordinates table 21 is (x+y,x−y). This displayed addition is a conclusion on the calibrated labels. It differs from binary profile fusion. The counts across all 362,880 bijections are 2,592 for C and 72 for both. There are 3,360 distinct conjugated C permutations and 24 of them pass directly.

## 4 · Removing the assumption that one update is one crossing

Let R be an arbitrary update on the nine factor pairs. Its encoded action is U R U⁻¹. Suppose Rᵏ=C for some positive integer k. This is equality of a wiring word, with no clock in the state update. ShareLevel is required of every individual R edge. If the word ends need to be signalled autonomously, that signal needs a separate construction. The first-return problem in §7 has no such supplied word length.

**Theorem.** A calibrated U admits such a local update iff M(ts)=M(st)=0. These four tables are precisely 13,15,19,21. They also have symmetric M. By the [previous support calculation](../confluence-01a2915b/Proof.md), these are exactly the tables passing both active three-defect support tests in that experiment.

*Proof.* R is a permutation commuting with C. On the moving six it either preserves the two cycles or swaps them. In the first case it rotates each nontrivially, so §3 applies. In the second it must be a single six-cycle alternating between A and B, because a power acts transitively on each triple. Each of the three pairs of A vertices has a B vertex between them. The two calibrated A vertices ts and ss in output coordinates have only one possible third common neighbor, 0s. It belongs to B, so U(st)=0s. Similarly U(ts)=0t. This leaves two assignments of the fixed diagonal readings. Conversely for those two tables the following cycle of **input** labels fixes the other three and squares to C.

    0t → st → s0 → 0s → ts → t0 → 0t

Its successive output labels are ts,0s,ss,st,0t,tt. Every adjacent pair shares a coordinate. Together with the direct cases this gives all four. The same proof applies to the reflected placement. ∎

There is an important distinction between two separately chosen updates and one shared update. Require the same normalized R in both placements, so the physical updates are U R U⁻¹ and U L R L U⁻¹. The assignment of tt and ss in one placement constrains the opposite readings in the reflected one. Equivalently S U L exchanges 15 and 19 and fixes 13,21. The same R must be of the same cycle type in both. This leaves exactly **13 and 21**. Table 13 works with the displayed six-cycle in both, table 21 with C in both. The six-cycle on the outputs of 13 has the word C L C K₁ C C. It is a candidate at the stated level of observation. Internal wire cuts are not assumed to satisfy ShareLevel.

## 5 · The one-bit test using the actual F19 total

Let D(p)=T_E(x) T_E(y) with the rightmost turn acting first. F19 conserves D. On A, D(r)=t. On B, D(r)=s. On the fixed inputs it is r. The six-cycle swaps A and B at every step. The direct cases preserve them. Consequently, for **any** moving p, the single bit

    β(Rp) = B(t,D(Rp)(r))

agrees with β(p) exactly for the direct type. For p=t0 the prescribed bit is 1. A change to 0 selects the interleaved type. The before value is known from calibration and the generated turns. No external phase reference is used.

The shared-placement model has 16 admissible (U,R) pairs, eight of each table. With no intermediate comparison, knowledge of C, calibration, locality, both placements and cancellation leaves both answers. With this bit the decoder is 1→21 and 0→13 at t0. Each of the six moving probes works, and all three fixed probes fail. This proves the minimum within the menu of single comparisons of the total on the generated reference. Observing the entire table is another experiment. The bit identifies the table but cannot detect every permutation of the fixed inputs.

If each update must itself preserve the two live factors' ordered transformation, interleaving is already forbidden. If the update is specifically F19 on those same factors, its actor retention fixes C directly. F19's identity for the completed rewrite does not impose either premise on an arbitrary intermediate internal update.

## 6 · Independent reduction by adjacent reuse

[General theorem with proof](Roots.md) · [Lean necessity and sufficiency](Probe.lean)

Reuse R on slots 12 and 23 in the **normalized input chart**. If the braid equation holds and Rᵏ=C on the ternary pairs, R=C or C⁻¹. Thus ShareLevel forces exactly the direct answer of §3 even for arbitrary word length. For the reflected test one first undoes the lead reflection. No braid law for C′ on unnormalized triples was assumed.

There are 32 candidate R with a positive power C. To see completeness, commute with C. A permutation of the three fixed inputs must have order dividing k. A 3-cycle is impossible since a power giving C requires 3∤k. Thus four fixed-set actions remain. On the moving inputs there are two possible equal nonzero rotations, or six alternating cycles (three alignments and two orientations). Any of the eight choices combines with any of the four fixed-set actions by choosing an appropriate exponent modulo six. [Exhaustion](native/roots.py) checks every permutation and all 27 triples.

Among the locally implementable calibrated rivals, a pass on **t0t alone** excludes every alternating cycle. This is sufficient to select the direct tables, and some direct-type updates can still fail it. To decide the whole braid law among all 32 roots, one Boolean triple test can reject at most 24 of the 30 false candidates. Two suffice. There are 33 optimal unordered pairs, including 0t0 and t0t. For the displayed six-cycle the latter gives

    LRL    t0t → 0tt → 0tt → stt
    RLR    t0t → tst → t0t → tst

Here L and R in the trace mean the left and right adjacent actions, respectively. Only 13 of 27 triples agree. The two paths test equal final factors. Their traces remain distinct in [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md).

## 7 · Exact cost when the only observable event is first return

Let P be any finite rectangle of occupied cells on one meridian, with all rows and columns distinct within each role. Let G permute P. Allow extra cells on the same meridian, no duplicate states at a cell, deterministic ShareLevel transitions and enough fresh admissible vertical depths above every row. Require the first subsequent visit to P from p to be Gp. Let b count transitions changing both depths.

**The minimum number of extra cells is 2b.** For any broken edge (a,b₀)→(c,d) a single intermediate cell would be (a,d) or (c,b₀), by [Incidence.bridge](Probe.lean). Both already belong to P and cause an early return. At least two private cells are required. Paths for different sources cannot share an intermediate state, since determinism would give them the same first destination, contradicting injectivity. Conversely choose a fresh depth z for each broken edge and insert (a,z),(c,z). All transitions now share a depth. The extended update is itself a permutation. There is no clock or external controller.

For 12 under C, the two failed edges start at ts and st. Four extra cells are necessary and sufficient. For 13 there are four failed edges and eight extra cells. This is consistent with its zero-extra-cell square root, since that root crosses the observed rectangle before the word ends. If intermediate cells all give a common blank observation, their futures distinguish them by first public target and number of transitions until it appears. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) therefore require exactly |P|+2b states with the individual update available. A sensor restricted to completed returns loses those distinctions. All 48 constructed extensions were checked by the native engine.

The frozen two-step reachability result allows a public intermediate cell. The first-return condition rules it out. This change of hypothesis explains the different bound. Hidden tags or additional meridians with duplicated depths would change the bound too.

## 8 · What remains at the boundary

The original impossibility of inferring the merger from static admissibility survives. The next physical question is whether an admitted elementary continuation on the actual retained carrier shares a same-role setpoint and keeps the ordered total readable on the live reference **at that cut**. In the common-update nine-cell model, checking the bit at t0 settles the choice. If only completed returns are available, the hidden-cell construction gives an explicit obstruction. Additional work is required to infer the available cut from the admissibility and execution law of [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md).

At table 21, the current first output cancels on both opposite orders. The next C steps still give 0t and 0s as input pairs, so the first readings become t and s. This preserves the earlier distinction between an instantaneous zero and equality of all futures. Nothing in the finite support argument establishes coherent amplitudes or complete physical reference restoration.
