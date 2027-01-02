# A signed slot implementation of the joint carry

The [three-turn product](registry/THEOREMS.md#c35) writes an AND into a fresh slot. Its sign can depend on both operands. The [six-quarter product](registry/THEOREMS.md#c36) gives a different solution with a calibrated trit. Both suffice for the following **clean signed XOR oracle**. The crucial step is to tolerate an arbitrary product sign on transfer, then undo the product. The input bits must already have physical or symbolic representatives.

## Interface

Choose E or U as the **carrier** throughout. Use its eight original reference actors of fixed positive orientation and its binary alternating table B. Each step has an addressed, unchanged actor and a distinct addressed recipient. Equal grades in different slots are allowed. The controller has the chronological schedule and true inverse quarters. Supply 48 data slots (16 shared lows and two sets of 16 highs), 64 answer slots and three temporary slots, in addition to the eight reference slots. These are 123 roles. The two setup productions 64 with 128 and 16 with 32 give 192 and 48. The first temporary starts at grade 1. This counts prepared roles, with no assertion of free copies, autonomous scheduling, physical availability or a minimum.

Represent a binary value by **A** = (1,2) in a data or answer slot. Allow an arbitrary sign in every such slot. **B₀** = (192,8) is the second operand encoding, **R** = (48,58) the three-turn product encoding, **T** = (48,49) the trit restricted to its first two grades. Use the ordered skew-word multiplication in XXXVI. On a hit, actor (a,α) sends (b,β) to (a XOR b, β XOR α XOR η(a,b) XOR inverse). Here η is the diagonal dot product plus the strictly lower triangular part of B evaluated on a,b. A miss leaves everything unchanged. The inverse bit reverses the actor's orientation. The two signs really do cancel under reversal because η(a,a)=1 for the charged actor. Every prepared grade is charged and adding another charged grade on a hit preserves charge.

For each axis let F be the pair of mod-four outputs in the two charts. The shared low vector is transformed separately by the two matrices in [joint.py](tools/joint.py). Each high vector already uses its own chart coordinates. Pack the sixteen low then sixteen high output bits of E before those of U. For all encoded input and answer values x,y the circuit acts by

    (x, y, temporary, references) ↦ (x, y XOR F(x), temporary, references).

All surviving signs are preserved. Reversing the chronological sequence and flipping every inverse bit restores the entire input. Carrier choice does not change which pair F is computed.

## Derivation and proof

For a control pair s and a target pair t, the four target grades start as (t₀,t₁,t₀,t₁). The two control values must induce the identity and the swap. Require zero change in every target sign for either control sign. An unmodified record of the target alone collides on the two control values. Using the control as an actor can separate them while retaining it. Each hit adds a sign affine in the unknown control sign, so retain its constant and coefficient in each of the four cases. A target's initial sign is merely carried along. Breadth-first search from both ends of this finite system gives the following witnesses. This is an external synthesis procedure under the specified menu.

Each number is a chronological instruction. Numbers 0 through 7 select reference grades 1 through 128 in powers of two. Number 8 uses the variable control. Adding 9 switches to the true inverse. In every instruction the only recipient is the target.

Carrier | Transfer | Word
---|---|---
E | A to A | 0 8 0 2 5 8 10 17 11 8 14
U | A to A | 0 8 0 3 7 8 1 7 17 10 12
E | A to B₀ | 6 7 8 3 17 12 8 16 15
U | A to B₀ | 2 7 6 8 3 17 12 8 15 16 11
both | R to A | 9 17 1 17 10 17 10 9
both | T to A | 9 2 17 1 17 10 17 11 10 9

[The signed replay](tools/signed.py) evaluates each transfer for all sixteen choices of the two bits and two signs. The resulting target is exactly (t indexed by p XOR q, β). The actor is read only. This finite check proves the local truth tables, including arbitrary preloaded answer bits.

1. For each output, XOR the selected linear input terms into it by A to A transfers. Obtain the masks by expanding the 64 outputs over the constant, singleton and low-pair evaluation points. Each mod-four output has degree at most two in low bits, linear high part and no mixed high products. Equality at those 169 points proves equality everywhere within this class. Wedge elimination supplies the 255 products across the sixteen axes. A diagonal product of a bit with itself must be restored to the linear part.
2. For a selected product, accumulate its two linear forms from the original low slots into the first two temporary slots with A to A and A to B₀. The transfer identity ensures these folds are XORs with no residual sign change. The third slot is still at grade 48.
3. Use either the three steps with **inverse** last step, or the six quarters of XXXVI. The fresh product slot now has grade R or T indexed by the product. In R its sign includes the operand parity when both are true. Each R to A transfer cancels this unknown sign. The same holds for T to A. Apply the selected transfers to every output using this product.
4. The product is still present, and no data or operand has been altered by transfer. Apply the true inverse of the preparation including the product write. This restores all three temporary slots. Induction over products proves the displayed map and cleanup. It also proves independence of the answer preload. A second forward quarter in place of the inverse fails even on the single hit between actors 1 and 2, where two forward quarters return the grade and negate the sign.

## Costs and scope

One unit is one attempted signed quarter, including misses and inverse attempts. Let L count linear input-to-output contributions, a,b count selected bits across left and right operands, g count products and d count product-to-answer contributions. The price is

    11L + 2(11a + cb + kg) + wd

where c is 9 for E or 11 for U. Use (k,w) = (3,8) for R or (6,10) for T. This includes cleanup. It excludes preparation, selecting an axis, routing, readout and a final inverse of the whole oracle. Summing one forward invocation of each of the sixteen different axes gives the following upper bounds.

Carrier | Grade-only | Signed via R | Signed via T
---|---:|---:|---:
E | 122950 | 141426 | 144808
U | 111334 | 148286 | 151668

[Grade-only search](tools/slots.py) uses the same architecture with different words. [Expanded path checks](tools/pathcheck.py) run actual Rust grade turns, including the inverse path, for one nonzero input and preload per axis and implementation. The signed all-input argument uses the local checks and polynomial identity above. Python simulates the signed schedules on the separating set. The Rust semantics used here discard signs.

Under an additional ideal **permutation** implementation on orthogonal signed labels, linear extension gives a coherent XOR oracle with unit amplitudes on each basis transition. That premise is substantial. A diagonal sign on the first input followed by that permutation has identical basis records and can flip the relative phase of a superposition. The word-sign calculation alone cannot exclude it. Also the oracle is for one known lift, with duplicated chart outputs. Implementing the unknown residual oracle of XXXI requires composing the actual chronological lifts from a persistent source, aligning output coordinates between steps, and removing implementation phases and all history. See [the phase lower bound](MIXED.md).

## Comparison with the common NAND compiler

[Core XXXVII](registry/THEOREMS.md#c37) transports a **single** T-encoded slot by a fixed word, overwriting it and then restoring it. Our transfer uses a **separate** input to toggle an arbitrarily preloaded target. The shortest-word claims have different domains. The common compiler produces extra constant actors and works in both charts with one word. The carry programs choose a carrier at compile time and use the eight original reference actors directly. For an all-T external interface, use the three-quarter W_A on each input and answer before the signed circuit and its inverse on all those slots afterwards. This adds 2 × 3 × (48 + 64) = 672 signed attempts per invocation and requires the calibrated grade 48 actor. W_A preserves the sign for each bit. Hence this adapter and the signed transfer proof compose without resetting signs, including when an answer slot holds one on entry.
