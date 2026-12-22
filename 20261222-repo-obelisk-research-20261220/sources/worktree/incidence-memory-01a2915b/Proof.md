# Can the wire carry orientation?

[Interactive experiment](index.html) · [Lean proofs](Probe.lean) · [Native run](native/log) · [Evidence and reproduction](Evidence.md) · [Earlier admission study](../admission-01a2915b/Proof.md)

**Verdict.** Immediate recovery from either single arm is false as a consequence of two fields, shared incidence and reciprocal fusion. A position in the strict fields can carry one independent binary distinction relative to an unordered pair of setpoints. A single interface point cannot carry a binary value that changes sign under the field exchange. Even removing the distinction between sides does not make either individual arm sufficient. There is a positive delayed recovery theorem and a separate condition forcing immediate recovery.

## 1. Specify the observer before counting memory

On one meridian, write P(u,v) for [ofPair](../../obelisk-v7/core/Obelisk/Pairs.lean) with coordinates (r,θ,h)=(v,θ,1−u). Write R and V for [the primitive setpoints](../../obelisk-v7/core/Obelisk/Primitives.lean). Their depths are u and v. Write Φ for the [field exchange](../../obelisk-v7/core/Obelisk/Geometry.lean). Then

    Φ P(u,v) = P(v,u),     R Φ = V,     V Φ = R.

Two ordered setpoints determine exactly one point. An unordered pair of full setpoints has at most two realizations, p and Φp. For 0<u<v≤1 these are a strict exterior cell and a strict interior point. Among exterior cells alone only one order is admissible. At u=v the two realizations coincide on Γ₀. Consequently no function of a single interface point can obey b(Φp)=¬b(p). These are [Location.pairOnly, unordered, exteriorOnly and boundary](Probe.lean), using the frozen [EdgeParity obstruction](../../obelisk-v7/core/Obelisk/Readings/EdgeParity.lean).

There is a precise difference between the same point on Γ₀, the same unordered wire, and the same position in the two fields. Call a distinction independent of the wire reading if two reachable positions give the same unordered pair yet a required target or authorized continuation separates them. This is an [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) collision. It does not assert probabilistic independence.

The exterior excitation formalism adds another check. For the explicit chart w(d)=(d,1), distinct depths give different [port directions](../../obelisk-v7/core/Obelisk/ExteriorField.lean). Associate the unordered pair of endpoint directions to a wire, using its exterior representative. The interior partner presents those directions in reverse order. The [form_flip theorem](../../obelisk-v7/core/Obelisk/ExteriorField.lean) makes the entire excitation form identical on the two presentations. A shared endpoint gives the actual [SharedPorts.Shares](../../obelisk-v7/core/Obelisk/SharedPorts.lean) relation, including on the inverse traversal. Location.sameForm and Location.joined prove these assertions. This chart is supplied. It does not assign the interior field an exterior excitation of its own. The geometric setpoint argument needs no such chart.

The known [closed route on geometry and memory](../../obelisk-v7/OPEN.md#L3993) remains valid. Geometry gives the size of the fibre, while a specified operation and observer determine whether the difference matters. No static condition forces occupancy, a dynamic rule, an arrow of time or a quantum phase.

## 2. Put the previous orientation repair inside the two fields

Use the [generated mixed star](../reference-01a2915b/Boundary.md) with internal r=23, t=13, s=12. Binary + is [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md). J=T_r and E(x)=Jx+r exchange the external blank 0 with r while E fixes t,s. Here T is the [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md). The three external names K={0,t,s} are indexed by 0,1,2. For input p=(x,y) use a=E(x), b=E(y). Set

    D(p) = T_a T_b,          β(p) = B(t,D(p)r),
    C(p) = (E(T_a b), x).

Products act rightmost first. C is [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) in this chart. D has three values. Active means x≠y. On active inputs C consists of two cycles, ts→0t→s0→ts and st→0s→t0→st. Their β values are 0 and 1 respectively. Equal inputs are silent, with D the identity.

Use two separated depth banks ℓ_i=(1+i)/7 and h_j=(4+j)/7. Define e(i,j)=P(ℓ_i,h_j) and i⁎(i,j)=Φ e(i,j). These eighteen positions are all distinct. The rational chart is for exact witnesses. Any strictly separated injective banks in the admissible range work. The letters e and i⁎ are determined by the order of depths. There is no Boolean register attached to a position.

First put the **raw factors** on the two banks. Let A update x by actor b, and B₁ update y by actor a, leaving the respective actor on its original lead. The [previous factorization](../admission-01a2915b/Probe.lean#L30) gives A²=B₁²=id, B₁A=C on the live carrier, and both A and B₁ invert D. Define a single map

    e(p)  → i⁎(A p),             i⁎(p) → e(B₁ p).

Each transition shares one actual setpoint. Its old vertical setpoint is the new radial one. The first return to the exterior is C. Field exchange conjugates the update to its inverse. Only current location and the current two profiles enter the rule.

The incoming total on e(p) is D(p). On i⁎(p) it is D(p)⁻¹, because the unique exterior predecessor is e(Ap). Hence the field side is exactly the orientation correction required in the earlier study. For example, e(0t) and i⁎(0t) have the same two unordered setpoints. The first has incoming β=0. The second was reached from e(st) and has incoming β=1. All eighteen states are reachable from the nine exterior preparations.

For any implementation preserving both the visible raw pair and the incoming answer at these cuts, the six active visible pairs each require at least two states. The silent three need at least one each. Thus at least 15 distinguishable states are required. These 15 suffice because the two silent copies have identical visible futures. The [native receipt](native/raw.receipt.json) reports 15 states, a collision and exactly one field bit of repair. This realizes the earlier location variable with actual strict-field positions. It does not represent the raw factors as calibrated fusion outputs.

## 3. A stronger rival on the calibrated outputs

We now require the calibrated U(x,0)=(x,x), U(0,y)=(y,Jy), losslessness, a common merger after reflecting the second lead, exact reciprocity, actual shared incidence and continued use of the incoming total. The arm names are the low and high banks. The two fields exchange their radial and vertical roles.

Use [the previous table 12](../confluence-01a2915b/Proof.md), generated directly in [Wire.obl](Wire.obl). The outputs are

| p | 00 | 0t | 0s | t0 | tt | ts | s0 | st | ss |
|---|---|---|---|---|---|---|---|---|---|
| U(p) | 00 | ts | st | tt | 0s | s0 | ss | t0 | 0t |
| β(p) | 1 | 0 | 1 | 1 | 1 | 0 | 0 | 1 | 1 |

In particular U(x,Jy) interchanges the two outputs of U(x,y). Opposite inputs do not cancel. The following two operations are constructed using turns and profile fusion on the **current output pair** (m,n).

    F(m,n) = (m, E(T_(Jm)(E n)))
    G(m,n) = (T_(n+Jn)(m), n).

F fixes m. For m=t it exchanges 0 and t in the second arm. For m=s it exchanges 0 and s. For m=0 it is idle. G fixes n and exchanges t,s in the first arm precisely when n is nonzero. Direct calculation gives

    F² = G² = id,       F G F = G F G,       G F U = U C.

No additivity of the merger or supplied phase is used. The [Lean proofs](Probe.lean#L62) compute these identities from the binary operations. The internal F18 turns here act on encoded leads. They are not asserted to be the four raw elementary choices in the preceding study.

The full ordered transformation remains readable jointly. Define

    δ(m,n) = 0 if m=0, otherwise m if n=0, otherwise n.
    D(p)   = T_(E δ(U(p))) T_r.

The second identity holds on the full sixteen-profile star, as [checked independently](native/wire.py). Both F and G preserve δ, hence preserve the incoming ordered total at **every** elementary cut. As moves between canonical exterior cells they each satisfy the actual same-role ShareLevel predicate. Even if the fields are suppressed and only these two reversible actions are authorized on the nine exterior cells, neither single arm can recover β.

* The first arm sees t at both tt and ts. Their incoming answers are 1 and 0.
* The second arm sees 0 at both t0 and s0. Their incoming answers are 1 and 0.

Here these are output pairs. They are simultaneous collisions within the same field. Knowing the side cannot help. These collisions are formalized by Location.neither. This is the second falsification. Removing any independent orientation record does not distribute the information into one arm.

### Physical location supplies the update choice

Use the same eighteen strict positions, now encoding the calibrated outputs. Set

    W e(q)  = i⁎(F q),             W i⁎(q) = e(G q).

The geometry determines which rule applies by comparing the present setpoint depths. Location.noTag proves the coordinates alone identify the state. Location.reciprocal, forward and mirrorReverse give

    W⁻¹ = Φ W Φ,                  W² e(U p) = e(U C p).

Every forward transition satisfies R(s)=V(Ws). Each inverse uses the reverse incidence. Thus one boundary point is literally the same point on the two sides. The relation here exchanges roles. ShareLevel is defined only between exterior cells. It would be a type error to apply it to a strict interior point. Its separate same-role statement above concerns the canonical exterior representatives.

For example with depths in sevenths, e(tt)=P(2,5) and i⁎(tt)=P(5,2) have the same unordered ports and the same β. Their next visible pairs are t0 and st respectively. They differ in **what the wire does next**. On the active six, Fq≠Gq. On the silent three both operations are idle on the visible pair. Under observation of unordered pairs, [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) therefore give exactly 6×2+3=15 states again. The [successor query](native/next.receipt.json) costs one bit beyond the unordered pair, while the [incoming comparison](native/charge.receipt.json) costs zero beyond that pair. The two costs refer to different targets.

F and G are a supplied wiring on the permitted sites. The example is a countermodel to necessity, not a claim that static predicates select the dynamics. Treating the intermediate Γ₀ point as an isolated complete Markov state would be a different formulation. The construction retains the incident wire during the handoff. An isolated point by itself cannot choose among its multiple incident wires.

## 4. A positive one-port theorem with an exact delay

Let s be a complete state, p(s) its position, and W an authorized update. Assume s↦p(Ws) is injective and the same shared-incidence identity holds throughout the route.

    R(p(s)) = V(p(Ws)).

Two answers **from the same radial sensor** at s and Ws are the vertical and radial setpoints of the successor. Those determine that site uniquely by the primitive pair identity. Injectivity recovers the prior state. This is [Location.delayed](Probe.lean#L172). It has no finiteness assumption, no ternary algebra and no global clock. If the orientation of incidence is reversed, use the same vertical sensor twice instead. The weaker statement that some unspecified endpoint is shared does not give this argument.

For the calibrated example a single radial reading can give both answers even within one field. One authorized continuation is therefore necessary and sufficient. There are six single radial readings and 18 distinct consecutive pairs. In contrast, always measuring the low bank or always measuring the high bank gives a different question. In this wiring each of those fixed-bank streams first determines β after four forward updates. The distinction is visible in the [refinement counts](native/log).

A receiver required to process the two radial replies sequentially must retain some distinction between them. The three low-bank first symbols have three different response rows over the possible high-bank second symbols. Indeed each successor pair is possible and β on the successor is

| low / high | 0 | t | s |
|---|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| t | 1 | 1 | 0 |
| s | 0 | 1 | 0 |

The columns are distinct as well. Thus at least three memory values are necessary if the first observation must be compressed before seeing the second. Store the index of its depth within its bank. The next reading identifies the opposite bank, which reconstructs both readings. This attains three values. Exhaustion gives zero valid binary memories and 36 ternary encoders. [The native repair](native/delay.receipt.json) needs two binary equality tests of the first index given the second reading. Three values of streaming memory and one extra bit given the entire unordered pair are different accounting problems.

## 5. When does one arm suffice immediately?

There is a stronger condition on incidence which forces the previous result in the calibrated population. Suppose a change from U(p)=(M,N) to U(Cp)=(M′,N′) must be realizable reversibly in either order, each arm written once, no other record at the intermediate cut. The two possible intermediate pairs are then forced.

    N first    (M,N′)           M first    (M′,N).

Each intermediate map must be injective, by [Location.mixedForced](Probe.lean#L208). Conversely, within the finite two-arm update model, injectivity makes each a permutation, with one coordinate unchanged on each side of the bridge. It therefore gives reversible single-coordinate updates. This sufficiency allows arbitrary conditional permutations. It does not guarantee each is one F18 turn.

**The two-order theorem.** Among the 24 calibrated tables, both maps are injective exactly for 15 and 21. Both have the same conserved second output, which determines β.

To prove it, put P=U(ts), Q=U(st). The moving triples in output coordinates are P→ts→ss and Q→st→tt, closing back on themselves. Available values for P and Q are 0t,0s,t0,s0. The ordered pair of first and next second coordinates on ts→ss is (t,s). If P starts with t, P→ts collides with this. If P starts with s, using the other order makes ss→P collide with ts→ss. Thus P starts with 0. Symmetrically Q starts with 0. If P ends with t, then ss→P collides with st→tt in the first order. Therefore P=0s and Q=0t. The two diagonal assignments now give 15 and 21. Conversely N is conserved in each, so the two mixed maps equal the original and final permutations in some order. Requiring the same merger on both leads after reflection, or testing both orders again on the reflected placement, singles out 21.

Ordinary reciprocal traversal does **not** supply both orders for the same forward target. The reverse of G F targets C⁻¹. For 12 the N-first cut has nine distinct records and the M-first cut has seven. Inputs 0s and t0 merge at tt, while 0t and s0 merge at ss. A single extra binary test repairs the lost input in this finite menu. [Native repair](native/otherorder.receipt.json). If each single-coordinate permutation must itself be involutive, only 6 and 12 work N-first, only 4 and 10 work M-first, and none works both ways. This is a genuine obstruction to conflating the two update models.

The calibration matters. Of 362,880 unrestricted label permutations, 6,480 preserve both mixed maps. Of those, 3,888 still change both coordinates on four direct crossing edges. Thus the implication does not follow from bare invertibility of the two mixed cuts.

## Conclusion

There are three separate questions. The point fixed by Φ cannot carry a field-odd bit. The strict positions sharing the same unordered wire can. A single receiver's instantaneous comparison requirement is an additional operational condition even in a record with no separate orientation bit. A shared oriented handoff with a reversible successor does force delayed recovery. The remaining distinction for immediate recovery is whether the actual boundary must support both orders of the same forward exchange without retaining an additional distinction at their intermediate cuts.
