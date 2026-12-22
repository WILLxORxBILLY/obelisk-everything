# Elementary admission at the fusion boundary

[Interactive cut experiment](index.html) · [Kernel proofs](Probe.lean) · [Native checks](native/log) · [Language experiment](Cut.obl) · [Verification](Evidence.md)

## Answer

The static primitives and reciprocal wiring do not force ShareLevel or preservation of the fixed-lead F19 ordered total at every cut. The obstruction already occurs inside two reciprocal F18 turns. The two turns reproduce the complete F19 crossing on the live plane, with no change to the final pair. A generated third probe witnesses the intermediate difference.

A positive result survives. Among active one-turn interactions with two retained factors, the largest relation invisible to a particular through-going probe is exactly the two orientations of F19. A stronger operational question about a single bit available on one arm forces both the total and a shared setpoint, even without choosing an arm in advance. The additional use of the port must be justified by the application.

## 1. Which rules are given?

[Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) imposes the two-setpoint condition on exterior sites. [CellTouching](../../obelisk-v7/core/Obelisk/Readings/CellTouching.lean) studies different possible rules for adjacency. ShareLevel requires two cells with equal radial depths or equal vertical depths. A level changing roles does not count. [PortAxiom](../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) supplies a separate exchange structure with reciprocal responses. Its theorem reverses a relation on port names. It specifies no successor rule for two encoded cells. The [earlier four-state proof](../action-01a290db/Report.md) derived an operation from reciprocity together with a specific recovery obligation in that model.

In the author's spec, [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) gives symmetric comparison and self-silence, [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) gives profile fusion and [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) extends the comparison bilinearly. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) supplies the involutive turn. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) proves a factor-preserving rewrite. For an actual F19 action the ordered total is preserved by definition and theorem. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md), [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) and [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) distinguish the permitted interactions A1 from the choice A2. The [project status](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) still leaves A1 open. The countermodels below are explicit alternative completions of that opening. They do not invalidate F19.

For the counterexample require symmetric comparison, current-state updates, the same turn used from both ends, exact inverse traversal of the wiring, no external controller, two live factors throughout and the same completed map on every pair. We also analyze the stronger requirement of an undirected admission relation. A specific alternative imposing an elementary F19 action by fiat has fewer allowed cuts.

## 2. A crossing factors into two reciprocal turns

Let a,b be live profiles with B(a,b)=1, h=a+b their F7 fusion, T_a(x)=x+B(a,x)a and D(a,b)=T_a T_b. Products act rightmost first. B(a,h)=B(b,h)=1. Therefore T_a b=T_b a=h, T_h b=a and T_h a=b.

Use S for lead exchange. The four elementary candidates that keep the actor, update the other factor by one positive turn, and retain both results in either order are

| Name | Rule | Active result | Ordered total |
|---|---|---|---|
| A | (T_b a,b) | (h,b) | D⁻¹ |
| B₁ | (a,T_a b) | (a,h) | D⁻¹ |
| C | S B₁ | (h,a) | D |
| H | S A | (b,h) | D |

The letter B₁ names a gate and B(·,·) is the comparison. The code calls the gate B. The menu is exhaustive under the stated one-turn and two-output restrictions. A1 in general could admit other operations.

The identity T_(T_b a)=T_b T_a T_b gives D(Ap)=T_b T_a=D(p)⁻¹. The other identities follow by exchanging the two leads. A²=B₁²=1, B₁=S A S and H=C⁻¹. Starting from an active pair, the two routes are

    (a,b) → (b,h) → (h,a)        H followed by H
    (a,b) → (h,b) → (h,a)        A followed by B₁.

Both finish at C(a,b). They also agree on equal live inputs, where all steps are idle. This proves the factorization on the full three-profile carrier. For distinct silent pairs in a larger space the turn path is idle and C swaps, so the factorization is not extended to them. All 120 positive pairs of the ambient mixed star passed, evaluating the total on all 16 targets. The inverse-total identities themselves hold even for silent inputs.

The generated spectator h resolves the equality question without matrix coordinates.

    D(a,b) h = a,             D(a,b)⁻¹ h = b.

Pass h through the two factors by two actual F19 crossings. Passing before or after the candidate update gives the same answer exactly for C and H. In the other two cases comparison against b changes from 1 to 0. This calculation uses a derived query. A live auxiliary register carrying h is required only for a physical realization of the test. On the two paths, h is the probe generated at entry and held fixed during comparison.

This is also the exact condition for commuting a right spectator traversal past the local replacement. The traversal maps (a,b,z) to (D(a,b)z,a,b). Applying the replacement on the pair before traversal or on the trailing pair after traversal leaves the same updated pair. The remaining equality is D(p)z=D(q)z. The single choice z=h settles it for all four candidates and all other targets. Thus **spectator consistency derives the maximal active admission relation {C,H}**. It is an extra operational condition.

## 3. No global clock and no silent change of order

Take two physical wire locations e and m, entry and intermediate. In both machines the current record is the ordered pair and which location is occupied. The location is explicit structure. The update of the turn circuit is (p,e)↦(Ap,m) and (p,m)↦(B₁p,e). Its inverse uses B₁ at e and A at m. The other machine uses H in both locations and C on reverse traversal. These are autonomous permutations. Equivalently connect the two named interaction sites by reciprocal wires and include each inverse edge in A1. A directional request selects the traversal, or fix forward traversal once as A2. Neither machine needs a count of elapsed interactions. The first return to e is C for both, and reverse first return is H. [Admission.closed and Admission.reverses](Probe.lean) verify the forward returns and the inverse of the turn circuit. The two-location realization is distinct from insisting on a single homogeneous root on just nine states in the [preceding theorem](../separate-01a2915b/Roots.md).

The intermediate physical order matters. If incoming lead names stay fixed, A exposes (h,b). If the readout exchanges the leads precisely there, it exposes (b,h)=H(a,b). This converts both records along the path to those of the inverse-crossing realization. Whether the observer is attached to named wires or follows the actor is a physical incidence question. The definition of reciprocity does not choose it.

More generally any word in A,B₁,C,H changes the ordered total by inversion exactly once for each A or B₁ on the active plane. The parity of those turns is the exact correction for a fixed-lead observer. To recover the entry total from the current pair, invert the current total when the parity is odd. Equivalently exchange the lead names then. At an active cut this order is unique among the two possible lead orders because the two totals differ. This is permutation parity, with no phase postulate.

The current pair alone cannot give that correction for an unidentified cut and arbitrary input. For example external s0 arises from an idle reading at s0 and from A applied to t0. Their incoming totals are opposite. One bit suffices and zero fail. This is a record lower bound for that observer. The physical location can already supply the bit in a known circuit. For an individual input, the completed pair also fails to determine whether the middle reversed. The [native cut receipt](native/cut.receipt.json) and [parity receipt](native/parity.receipt.json) check the two different recovery problems.

## 4. Evaluate the actual encoded setpoints

Use the [generated live plane](../reference-01a2915b/Boundary.md) r=23, t=13, s=12 from 14,15,16 and the transverse port 24. J=T_r and E(x)=Jx+r exchange the external blank 0 with r while fixing t,s. Internal factors are E(x),E(y). The previous fold reads the calibrated responses of D(a,Jb) and D(a,b) on r, applying JE to each response. [Probe.lean](Probe.lean) constructs these with binary turns and the frozen plusR operation. Its encoded cell is the point with depths (1+index M)/7 and (4+index N)/7 for the two responses. The index order is 0,t,s. All nine satisfy actual IsCell. The proof of ShareLevel uses the actual frozen predicate. The choice of distinct depths within each role has no effect on equality.

At external t0, the live input is (t,r), h=s. The complete comparison at the fixed cuts is

| | Entry | Middle H | Middle A | Common exit |
|---|---|---|---|---|
| Factor labels | t0 | 0s | s0 | st |
| Fold output | tt | st | ss | 0t |
| Depth numerators over 7 | (2,5) | (3,5) | (3,6) | (1,5) |
| D(h) | t | t | r | t |
| B(t,D(r)) | 1 | 1 | 0 | 1 |

Both edges through H share a same-role setpoint. Neither edge through A does. In fact this separation holds for every active pair. A raw slot surviving a turn does not imply that an encoded setpoint survives. Conversely S alone preserves the first fold output while inverting the active total. It is a wire exchange, outside the four active one-turn choices.

For another failure with no internal turn exposed, use [the earlier rival 12](../confluence-01a2915b/Proof.md). The genuine F19 step ts→0t gives encoded s0→ts. Both depths change while the ordered total is preserved. Even with F19 given as elementary, the encoding obligation is independent. In the other direction table 1, an abstract calibrated completion, has 0t→st under A and encoded ts→t0, sharing a depth while reversing the total. The [enumeration](native/summary.json) includes examples of all four truth-value combinations.

## 5. Exactly what reciprocity buys

On the six active ordered pairs the one-turn menu gives twelve undirected edges. Each pair has four possible neighbors. Six edges preserve D and form two triangles. The other six reverse D. Symmetric admission alone permits every subset of these twelve edges. In the [exhaustion](native/check.py) of 4,096 relations, 2,672 can reach C(p) from each p along admitted paths. Only 16 of these conserve D at every cut. Here reachability makes no claim about a deterministic routing policy. The explicit machines above separately implement deterministic forward and reverse returns.

The 16 count also follows by hand. Each of the two triangles must be connected. A connected subgraph on its three vertices uses any two of its three edges, or all three. This gives 4² choices. The full conservative relation is uniquely maximal under inclusion. If all simultaneous permutations of the three live names must preserve admission, the twelve edges have three orbits, the six passing edges together and the two sets of three stationary-actor edges. There are then eight admission relations. Five allow all required paths and only one of the five preserves the total. The available relabelings here are generated on the live plane by the three turn permutations. Requiring the admission law itself to respect all of them is additional when the wiring has distinguished references.

## 6. Deriving both conditions from one use of a port

Consider the following obligation, phrased as [F15 recovery](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md). A receiver given just one fixed output q, without an indication of which admitted cut it sees, must be able to answer the incoming bit

    β(p) = B(t,D(p)r).

Use external U(x,0)=(x,x), U(0,y)=(y,Jy). Allow every input and the unchanged reading, as well as every admitted step. The chosen output can be either projection. Assume it commutes with simultaneous J on both inputs. This holds for profile expressions made from the two inputs, r, zero, F7, F18, comparison and wiring that respect those operations. Indeed J fixes r and zero, preserves comparison and distributes through fusion and turns. [Admission.generated](Probe.lean) checks the identities. A distinguished oriented constant used inside the gate may break the hypothesis. The external test at t does not presume the gate has such a constant.

**Theorem.** In the one-turn menu this obligation forces both D preservation and ShareLevel at every admitted cut. The largest active relation consists of C and H. Applying the same obligation in both calibrated lead placements forces the fold.

*Proof.* For any input p and admitted successor u, the receiver can see q(u) after p→u, or at u with no move. Therefore β(p)=β(u). On the active pairs β distinguishes the two inverse totals, so A and B₁ are excluded. Conversely all passing steps preserve the bit. This first part needs no J covariance on the one-turn menu.

Unchanged readings require q to determine β. Covariance also gives the answer for simultaneously reflected inputs, by applying the same decoder to Jq. The pair of bits distinguishes the three totals. On internal live inputs, the three cases are

| D(r) | β | β on the reflected pair |
|---|---:|---:|
| r | 1 | 1 |
| t | 0 | 1 |
| s | 1 | 0 |

Thus q determines the full ordered total. Each of the three q values occurs at an isolated input (x,0), where the calibration fixes its name. The totals at those three inputs are distinct. It follows that q equals the calibrated total reading N everywhere. In particular q is unchanged under every admitted transition, which is exactly enough to share a same-role setpoint. The proof never chose the conserved arm. [Admission.unreported, single and law](Probe.lean) check the recovery argument, the calibration step, and the more general version for any J-covariant live relation including the unchanged observations.

The second placement changes y to Jy. In normalized input coordinates the other target is the calibrated total of (a,Jb). It differs from the original target on isolated second inputs, so for the same device the two projections must serve different placements. Calibration fixes the first as M and second as N. The resulting pair has, in the derived three-symbol chart, the description (x+y,x−y) modulo three. Thus the earlier cancellation and complementary orientation follow. Conversely these two readings and the passing edges fulfill the obligation in each placement. An unreported path of arbitrary length follows by induction on its edges. ∎

**Sharpness.** Removing J covariance while keeping the single bit in both placements leaves tables 21 and 22. Table 22 assigns st→t0 and ss→0t where 21 assigns st→0t and ss→t0. The bit alone does not see this reassignment. Under the genuine crossing st→0s, table 22 gives t0→st, so both depths change. Requiring recovery of the full total on one arm in each placement also selects 21 without covariance. The native calculation checks both placements, both possible observing arms, every calibrated table and two cut menus.

A further distinction is essential. If a known elementary turn is always reported, its inverse recovers the input perfectly. This is compatible with a changed total. The unreported-cut requirement is doing actual work. It follows neither from abstract reversibility nor from [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) defining the query of a trace relative to authorized continuations.

## 7. Remaining physical question

Does the receiving side have to answer the pre-interaction comparison from one present arm, even at a cut where no interaction label or independent orientation record reaches it? If yes under the stated covariance, the largest admissible one-turn relation is now determined. The choice between forward and reverse remains A2. If the wire location or an extra record is accessible, one bit can repair the fixed-lead ambiguity. If only the complete return is observed, the two explicit machines are indistinguishable there.

The result is about what an elementary port must deliver. It supplies no dynamical postulate of coherent superposition or rule for physical selection beyond the stated tasks.
