# Can every preserving step create a new distinction?

[Lean](Motion.lean) · [Literal movements](Motion.py) · [Irreversible progress](Crossing.md)

**Yes, conditionally, even when each action has an immediate inverse.** This separates gaining a distinction from the impossibility of going back. The [crossing model](Crossing.md) showed the reverse separation. Here we keep using equality of complete F22 futures on the original legal alphabet to compare the outcomes of two proposed experiments. The physical law and the observation below are explicit auxiliary hypotheses. The binary storage extends without a fixed bound. Compare the archived [escaping record](../../../3-studies/exchange-and-witnesses/future-encounter/README.md) and [growth example](../../../3-studies/exchange-and-witnesses/gamma-growth-01a2913b/growth/Report.md).

## The reversible example

Put one bit at each integer site, initially off. A head starts at 0. Each action moves by one site left or right and may optionally toggle the bit at the larger endpoint of the crossed edge. There are four commands. A move in the opposite direction with the same toggle choice is an exact inverse. The only display asks whether the current site is both nonnegative and on. The sign boundary is part of the supplied observation. A site can carry this one fixed readable flag.

If the head is at n, a finite experiment has an integer displacement d and a finite set U of relative sites toggled an odd number of times. Both depend only on the word. Every such pair (d,U) can be made. To toggle exactly relative site j, walk to j, move left with the toggle, move right without it and retrace the approach with no toggles. Finish with any requested displacement.

Two endpoints have identical complete futures iff they have the same head position and agree on all nonnegative sites. Distinct positions can be sent by the same displacement to one readable and one unreadable site. The two tests leaving the bit alone or toggling it cannot both agree across that boundary. Equal positions with unequal readable bits can be distinguished by walking to a differing bit. Off the readable half-line no difference ever affects a display from equal positions.

Consequently, from n two words are equivalent exactly when

    their displacements agree, and
    their toggle sets agree at all relative sites j ≥ −n.

The common initial lights cancel. A right move increases the set of relative sites that matter by the one site −n−1. Witness the new distinction by choosing two equal-length words taking the same walk, one of which toggles there and the other does not. A left move loses the previous site −n. Thus **both right moves preserve and strictly increase distinguishability, and both left moves fail**. This is true at every state and on every step of any continuing preserving path. Each step still has a physical undo. Undoing requires sacrificing the new distinction.

All physically available further experiments count here, including walking back to a readable bit. If further experiments were restricted to right moves the proof would fail. For example, from the initial empty tape after walking only right, the only current bit that matters is the one at the head. Untouched sites to the right are off and no old site can be revisited. The difference is material. [Menu](Menu.md) resolves that stronger consistency test for the separate five-command crossing example.

## General condition for any pattern of readable sites

Work in relative coordinates. Let V be the readable positions, L the currently lit positions, and N the **new** lit positions in coordinates relative to the new head after a displacement d. The new readable set is V−d. Lamps lit at a finite stage form a finite set.

**Theorem.** The step preserves every F22 word distinction exactly when both of the following hold.

1. V+d is contained in V.
2. At readable sites, membership in the symmetric difference of L and N agrees at any two sites differing by a translation period of V.

The second condition matters. With every site readable, every displacement preserves the readable set but a change of the relative lamp pattern can lose a distinction.

**Proof.** Two words ending at displacements a,b have the same futures exactly if the translated readable masks agree at each offset j from their endpoints and, where readable, the resulting lamp bits agree. To test any offset, read it and alternatively toggle it before reading. Every further observation has one of these forms at its final offset. This proves the criterion for endpoint equality.

A toggle versus no toggle witnesses necessity of the first condition at each site. For the second, compare words with the same set of toggles N ending at a,b where b−a is a period. After the step these clear all lights and give identical futures. Before the step the remaining lights are L symmetric difference N. They must agree on readable offsets. Conversely, if two words agree after the step, their endpoint displacements differ by a period of the new mask and therefore of the old one. Every previously readable offset is still readable by condition 1. On that offset the change of background bit is identical at both endpoints by condition 2. Cancelling it preserves equality before the step. ∎

For a mask with no nonzero translation period, condition 2 is automatic. One-step right motion then preserves iff the readable sites are closed under moving one site right. The nonempty proper possibilities on the integers are precisely right half-lines. Neither left nor right need pass for an arbitrary mask. With all sites readable the second condition says the relative change is constant. With finite lamp sets this forces L=N.

## Four logically separate outcomes

All entries below use full physically available futures and condition on a next step. “Gain” means a pair of continuation words previously having identical futures now has different futures. “Irreversible” means no word restores the original F22 state, even with preservation suspended.

| Every preserving step | No new pair | Strict gain |
|---|---|---|
| Has an undo | [F19 crossing alone with visible factors](../preserve/Turns.md) | Readable half-line |
| Has no undo | [Crossing with retained products](Crossing.md) | Synchronized product below |

For the last cell, as a logical construction, take independent copies of the five-command crossing and the four-command bit system. A letter is any pair of commands applied simultaneously. Display both answers. Equality of full futures is exactly equality in each factor, since any experiment in one can be accompanied by arbitrary commands in the other of the same length. A pair of preserving commands preserves. If the crossing command X is taken, the P versus fixed-product witness has equal word lengths, so accompany both words by the identical bit walk. A left motion likewise has an equal-length loss witness with identical product commands. Hence precisely the combinations of one append and one right move preserve. They have no undo by the first factor, and each gains a distinction by the second using the equal-length toggle witness. A physically returning alternative existed throughout. Six crossings accompanied by three opposite pairs of untoggled moves return exactly.

This last example assumes synchronized operation and the joint view. It establishes logical compatibility. It supplies no reason to adopt that law.

## Verification

[Motion.lean](Motion.lean) checks endpoint equality, both directions of the general criterion, and the half-line preservation and strict gain statements on normalized words with arbitrary relative lamps. The general iff assumes finite support for the new lights. The half-line results need no such bound. Realization and reduction of literal words to displacements and toggle lists, and the product argument, are written proofs. [Motion.py](Motion.py) tests 16,383 literal walk and inverse cases through length six and 104 gains or losses. [Replay](replay.log).
