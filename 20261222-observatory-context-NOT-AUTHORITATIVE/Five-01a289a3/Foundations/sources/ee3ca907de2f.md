# Two fields can calibrate each other against their interaction

[Lean proofs](Paired.lean) · [Lean log](lean.log) · [Executable experiment](check.py) · [Results](check.log)

Two previously unreadable bits become computable by cancelling the unknown contribution of the other field. This works for the reference defined by a shared cyclic action. It gives the original v7 coordinates when the action is induced by relabeling marked histories. With only the visible part of the action specified, external coordinates are underdetermined.

## What is being described?

Use the [three-lift problem](../triangle/README.md) in the [v7 product](../../../obelisk-v7/core/ObeliskV6/Bridges/QuaternionFourClass.lean). Each field carries three operations with visible labels A, B, C = A+B, one per nonzero vector of the binary plane. Each also has an arbitrary quaternion sign and a hidden extra bit. Write the latter three bits as x = (a,b,c) on the left and y = (d,e,f) on the right. These names are for the proof. The detector gets group products and equality only.

The local triangle test t(x) asks whether neither AB nor BA equals C, using the actual lifts. The two products have opposite signs and identical extra bits. Thus t(x) = a XOR b XOR c. If t = 1, the projection already fills the three-space. If t = 0, the projection is the graph of the linear form with coefficients (a,b). The latter are the two missing bits. These four planes and the full space determine all responses to adjoining projected controls and testing completion. This is the five-profile family. We do not claim to recover the quaternion signs, an arbitrary history, or all possible physical information.

## A precise separation of capabilities

Every recovery, collision and minimum below uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). A reading r recovers T exactly when r(s) = r(s') implies T(s) = T(s'). A collision is a violation of that implication. If one fibre carries N different targets, every sufficient appended record needs at least N values on that fibre. The Lean statements named below apply the theorem to the specified readings. Paired.lower is the generic finite-alphabet consequence.

* **Alone.** Read t and target the five profiles. The graphs 000 and 101 both read zero and differ on adding the first calibrated axis. The same collision survives aligned comparison of two fields. Change both from 000 to 101 and their coordinatewise differences remain zero. See Paired.alone_fails and Paired.aligned_fails.
* **Even granting arbitrary word equalities.** The simultaneous shear (q,p) ↦ (q,p XOR linear(visible(q))) preserves multiplication, equality, and visible labels. It therefore preserves any transcript constructed from these operations, including adaptive branches. Changing both fields by the same shear changes their original graph profiles. Ports.automorphism verifies a witness and Ports.no_unmarked applies the fibre theorem to every invariant reader. Two unmarked fields alone cannot determine the original coordinates.
* **Joint port.** Allow one signal to be cyclically relabeled on its way to the opposite field, and compare the arriving history to the other history modulo quaternion sign. Only unlike visible inputs use this port. The fields do not have this comparison against their own rerouted histories. Giving them that capability locally would change the question. The port is the additional interaction law, not an assumption that either field is known.

## How to realize the port

In the [delayed comparison model](../../../obelisk-v7/research/v7/routed-history/README.md), the visible row S_t swaps the other two active labels. Two distinct rows composed in either order realize the two three-cycles. The chosen visible source and destination determine which cycle to use. Relabel each primitive letter of a marked history by that cycle. On the v7 encoding the marks are 9, 10 and 11. The cyclic action permutes i,j,k and fixes the quaternion sign and extra bit. Ports.rotateProduct, rotateMarks, twoTurns, reroute and all_reachable prove compatibility with every word and coverage of all 16 elements. Equivalently in the even delayed menu the cycle commutes with all three readers, so applying it to every letter rotates the visible total and leaves the three accumulated answers unchanged.

When z arrives opposite an active history h of the same visible label, compare z with h and with h³. Since h² is the quaternion sign, exactly these two possibilities have the same extra bit as h. Output one if neither comparison matches. This uses no query for the extra bit, no fixed reference lift as an operand, no external reset and no prepared copy of a field. It requires reusable operations, routing and equality of the resulting operations. A single state readout need not implement operation equality. The proof does not derive that interface from binary comparison alone.

## Cancellation

Write E_ij for the mismatch between left i and right j after routing. It equals x_i XOR y_j for the marked action. The four contacts AB, AC, BA, CA suffice. Using ⊕ for XOR,

    a = t(x) ⊕ E_BA ⊕ E_CA
    d = t(y) ⊕ E_AB ⊕ E_AC
    b = d ⊕ E_BA             c = d ⊕ E_CA
    e = a ⊕ E_AB             f = a ⊕ E_AC

For example, the first line cancels d twice. No value of d is assumed. Taking all six unlike contacts instead treats every axis alike. Each left coordinate is its triangle bit XOR the two incoming comparisons sharing the opposite coordinate. Exchange the two roles for the right field. XOR accumulation needs no priority between the two readings. The formulas work with arbitrary signs and without an agreement promise between the fields.

In the executable example the fields are (9,2,11) and (1,10,11). Both local triangles give zero. The four contacts return 0001 and the decoder gives 101 and 011. Therefore the missing pairs are 10 and 01.

## Which calibration is supplied by the interaction itself?

Drop the marked-letter convention. Modulo sign the space is V = F₂² ⊕ F₂ with central direction t. Any linear lift fixing t of the visible rotation R has the form

    L(v,p) = (Rv,p ⊕ k(v))

for an arbitrary linear form k. Since I + R + R² = 0 on visible vectors, L³ = I. Form N = I + L + L². Its visible part is zero and its central component is p ⊕ k(Rv). This is the interaction's intrinsic bit. N fixes t and is a projection. It is unchanged by swapping L and L². Its kernel is the unique invariant complementary plane. Indeed any invariant linear bit agreeing on t must agree on N since three copies of a bit sum to itself. Equivalently the three routed versions of an input have a well-defined total central bit.

Two inputs routed into the same visible position have mismatch equal to the XOR of their intrinsic bits. This follows since N is invariant under routing and the inputs then differ only centrally in the projected space. The local triangle parity is unchanged since k is linear. Thus the same six Boolean readings recover both intrinsic triples without knowing k. Lifted.actual_relative applies the recovery theorem directly to operation equality in the 16-element group for all four k. Intrinsic.relative proves the coordinate version.

With k = 0 this intrinsic bit is precisely the repository bit. Ports.self_description applies the recovery theorem to the marked port. A route that merely transports the visible labels does not justify setting k = 0. Conjugating the whole experiment by a simultaneous shear changes the lift while preserving every operation equality. Even giving the full six-contact transcript cannot break that symmetry. As an explicit family, take both fields' original bits equal to the offset (k(B), k(C), k(A)). All intrinsic bits are then zero for all four k. All local triangles and all routed mismatches vanish. The original profiles differ four ways. By Obelisk.recovery_iff_constant_on_fibres the absolute target needs at least four additional values and specifying k attains four. See Intrinsic.no_absolute, absolute_min and absolute_sufficient. This is a limit on matching an external frame, not a shortfall in the internal decoder.

## Exact costs against Obelisk.recovery_iff_constant_on_fibres

| Base record and target | Lower bound from its fibre | Sufficient record | Lean |
|---|---|---|---|
| Two local triangle bits, one profile | Four alternatives on 00 | Two decoded bits | Paired.left_min, left_sufficient |
| Two local triangle bits, both profiles | Sixteen alternatives on 00 | Four contact bits | Paired.joint_min, sufficient |
| Local triangles plus a subset of six unlike contacts, even for just the left profile | Every subset of size below four has a collision with the all-zero world | AB, AC, BA, CA recover both | Menu.four_needed, four_enough |
| Unknown lift, routed readings, both original profiles | Four alternatives at the zero transcript | Two bits specifying k | Intrinsic.absolute_min, absolute_sufficient |

A contact counts one sign-insensitive mismatch, which may require two group equalities. These are logical costs. The minimum of four contacts also holds for adaptive exact protocols using this menu. Follow the all-zero transcript. The collision for its queried subset follows the same branch. This last extension is a written application of the fibre theorem.

## Replay

Run bash replay.sh from this directory. The script uses Lean 4.36.0 with lean -j1 -DwarningAsError=true and the existing v7 object files read-only. It does not run Lake. The finite checker runs through 64 × 64 signed field pairs with four route lifts and enumerates all 64 cross-contact menus. The group implementation, decoder, intrinsic transport, collision witnesses and stated minimum results have Lean proofs. The interpretation in terms of arbitrary adaptive protocols, uniqueness of the invariant plane and physical realizability boundaries above are written arguments. This is an algebraic model of a possible interaction. No physical occurrence or literature priority is asserted.
