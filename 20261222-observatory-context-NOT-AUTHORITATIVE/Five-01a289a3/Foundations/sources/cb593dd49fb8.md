# What two encounters force

[Lean proofs](Crossing.lean) · [Lean output](lean.log) · [Independent check](verify.py) · [Results](verify.log) · [Preceding routed experiment](../paired/README.md)

The earlier reader was given a cyclic transport. Here we construct one from ordinary history products triggered by visible otherness. We can also recover its intrinsic description without transporting any history. Bare otherness cannot require either experiment to happen.

## 1. A response, an update and a route are different claims

Grant three active labels, with otherness meaning inequality. Even this is stronger than generic otherness. A deterministic two-slot update sees only the two unlike labels, returns two unlike labels, respects every renaming and treats exchange of the two fields as exchange of its outputs. At (A,B) let its output be (u,v). Swapping names A and B has the same effect on this input as exchanging the fields. Consequently the name swap must exchange u and v. The third label is fixed by the swap. Thus the output is (A,B) or (B,A). Renaming transports the same rule everywhere. The swap is a nontrivial reversible interaction, and arbitrarily many swaps never produce C. See Visible.twoSlots. This refutes necessity. It does not prohibit an asymmetric update, hidden contexts, a relation with several outcomes, or a larger carrier.

For a *single shared active response* invariant under exchanging the two inputs, the very same swap must fix the output. Only C qualifies (Visible.shared). If a new encounter retains the second participant and substitutes the shared result for the first, the ordered consecutive pairs run AB → BC → CA → AB (Orbit.hinge). Otherness does not mandate a single output, sharing it, or this continuation. On the three active labels the operation that returns the common input on equal arguments and the third label on unequal ones agrees with the active part of [F](../../../obelisk-v7/research/v7/topological-twist/Circuit.lean). Two distinct rows give a cycle (Visible.rotated). The two-slot theorem is not violated since the consecutive roles now differ.

## 2. Construct the cyclic operation on histories

Use [v7's history group](../../../obelisk-v7/core/ObeliskV6/Bridges/QuaternionFourClass.lean) G = Q₈ × C₂. Write v(g) for the quaternion label modulo sign. Let p(g) be its extra bit, used in the proof only. Define a contact with control t on history x as follows.

    Step(t,x) = tx   if v(t), v(x) are distinct and nonzero
              = x    otherwise.

This grants comparison, conditional multiplication, reuse of the output and retained controls. It grants no rotation or external lift. The visible update is exactly the active mixed row with silent input fixed. The product is the history product. This update is a proposed realization, not an assertion that the visible F gate by itself acts on group histories.

Take any left history a at A and right history b at B. Apply b and then a. The visible result cycles A → B → C → A. Made.stepProduct and Made.generated check product preservation and third power identity on the complete group, with every sign and extra bit of both controls. Separately, the simple pair evolution (g,h) ↦ (h,gh) returns even the signed pair after three unlike encounters (Orbit.movable).

There is an intrinsic calibration. Let ℓ be the unique binary linear functional with ℓ(A) = p(a), ℓ(B) = p(b). Define n(x) = p(x) ⊕ ℓ(v(x)). Each of the two controls has n = 0. Therefore each permitted multiplication preserves n by additivity. The three visible positions in the cycle sum to zero. Consequently for R = Step(a,Step(b,·)),

    n(x) = p(x) ⊕ p(Rx) ⊕ p(R²x).

This identity characterizes the reference; it is not a request to observe p. The controls themselves set its two origins. A different unlike pair can select another frame. No choice of a privileged pair is inferred.

## 3. Read the result without applying a route

Let left extra bits be (a,b,c), right extra bits (d,e,f), with A,B,C in that order. Here letters denote bits instead of group elements. Define M(x,y;z) to be one if neither xy nor yx equals z. Each test below multiplies one history from each field in both orders. With three distinct visible labels the products have opposite signs, so M is the XOR of the three extra bits. This uses full operation equality. Testing visible inequality alone is insufficient.

| Test | Operands | Result |
|---|---|---|
| i | right A, left B, left C | d ⊕ b ⊕ c |
| j | left A, right B, left C | a ⊕ e ⊕ c |
| k | left A, right C, left B | a ⊕ f ⊕ b |
| l | left A, right B, right C | a ⊕ e ⊕ f |

Write tL, tR for the two triangle parities and u,v for the differences at A,B. Direct cancellation yields

    tR = i ⊕ j ⊕ k
    tL = tR ⊕ i ⊕ l
    u  = tL ⊕ i
    v  = tL ⊕ j.

The two intrinsic triples in the frame of left A and right B are exactly

    (0, v, tL ⊕ v)     and     (u, 0, tR ⊕ u).

Thus the comparisons suffice without installing R. Their order is immaterial. This does not supply an autonomous trigger to execute them. With the two local parities available, only i and j are needed.

## 4. Sharp recovery claims

Each row below is an application of [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). For reading r and target T, recovery holds exactly when equal r implies equal T. A fibre with k target values requires at least k distinct repair values. No statement about energy or physical gate counts follows.

| Reading and target | Fibre proof and exact cost | Lean statements |
|---|---|---|
| Mixed tests to intrinsic triples | Decoder above is constant on every reading fibre. There are 16 attainable summaries, and either summary or intrinsic triples recovers the other by inspection. Four bits are necessary and sufficient from scratch. | Cross.jointRead, Cross.bound, Made.internal |
| Local triangles to the same summary | Even on the 00 fibre all four (u,v) occur. Tests i,j distinguish them. Two extra bits are necessary and sufficient. | Cross.few_min, Cross.few_enough |
| Mixed tests to the two original five-way profiles | Give both fields identical triples (r,s,r⊕s). All four readings vanish for each of the four choices of r,s, but the original graph profiles differ. Two calibrated bits, the absolute left coefficients, suffice by the decoder and are necessary in the worst case. | Cross.noAbsolute, Cross.extra_min, Cross.extra_enough |

**Completeness.** The fibres on the six hidden bits are exactly the orbits of adding (r,s,r⊕s) to both fields. This preserves the two parities and both differences. Conversely equality of those four values fixes the shift from the first two left entries and forces all other entries. Therefore the fibre theorem gives recovery of an arbitrary hidden-bit target exactly when it is invariant under the common shift (Cross.complete). The common shift is a group automorphism preserving visibility, multiplication and equality (Orbit.aut). The conditional step also commutes with it. By induction a protocol built solely out of those operations and branching on invariant readings has invariant transcripts. Orbit.upper proves that any such transcript's recoverable extra-bit targets are already recoverable by the four comparisons. This includes the case of repeated exact three-cycles. It excludes calibrated constants that break the symmetry and makes no claim about recovering quaternion signs.

## Replay

Use bash replay.sh here. It builds only the local prerequisite Paired.olean with Lean 4.36.0 and checks Crossing.lean with the same lean -j1 -DwarningAsError=true settings. It reads v7's prebuilt modules. Run python3 -B verify.py for an independent check. There are 4,096 signed field pairs and six choices of unlike axes. The script also checks all unlike raw group pairs against the three-step law and all 16 possible input histories against the constructed rotation. Neither the two controls nor the reference comparison law is derived from a bare binary predicate.
