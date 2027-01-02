# A common return word and its signed circuit

[Core XXIX](registry/THEOREMS.md#c29) · [Signed cells](SLOTS.md) · [Acquisition](MIXED.md) · [Replay](REPLAY.md)

Two separate lists of loops do not, by themselves, provide one list of words that works in both charts. The following construction gives actual common chronological witnesses and compiles their action on a query. The matrices, access to the actors and choice of word are inputs.

## Joint basis

Write the mod-four product G with later factors on the left. Test that its low plane is I in both charts. For a successful test write G = I + 2N. In that case the high plane gives exactly N over the binary field. In chart c use F whose columns are the sixteen images of the common input basis in [transform](tools/joint.py), and let J exchange the two eight-bit halves. The returned matrix is M = Fᵀ J N F. The [construction](tools/synchronized.py) checks exact reconstruction from the upper triangle of each M and the two supplied norm constraints, one per chart.

1. For the first rank-increasing witness of each chart in the [receipt](concordance/core29-receipt.json), expand path p as reverse(p), axis 1, p. Concatenate the expansions for B then A. The 44-step E word returns both grades and has nonzero E residue and zero U residue. The 42-step U word alone fails the joint grade test.
2. Every given mod-four axis squares to identity. Concatenate the U word, axis 10, the reversed U word and axis 10. This 86-step word returns both grades and has a nonzero U component. Both statements are checked by exact matrix multiplication with carries.
3. Conjugate retained words by each of the sixteen axes, keeping a word precisely when its concatenated upper triangles increase binary rank. The resulting 238 words have length at most 94. Direct replay from the original factors checks each cached product. Every vector lies in the product of the two constrained spaces. Each space has dimension 119, so the rank certifies a basis of that product.

Concatenation adds the two residues because the cross term 4N₂N₁ vanishes. Thus every pair in this product is attained by a single word. The reverse containment for **arbitrary** returning words uses the invariants of XXIX. No enumeration of all words is implied.

## Native reconstruction

Use the fourteen synthesized settings of [the hyperplane construction](MIXED.md). For a fixed setting x the two replies are Mₑx and Mᵤx. Each of their bits is a binary linear form on an upper triangle. Reduce these rows with the norm constraint as a known zero. In each chart the rank is 120 and elimination supplies an XOR formula for each output. The formula is computed without inspecting the requested outputs.

The generated Shared.obl uses the identity and the 238 words as cases. All 240 outputs agree and each has a collision against the constant grade record. Rust confirms 480 judgments and rejects their joint inversion. Agreement on a basis extends to the entire allowed space by linearity. The Rust cases contain supplied observations. How they are obtained matters.

## Computing those observations

The [word compiler](tools/wordslots.py) uses a single calibrated carrier E or U to run both chart calculations in succession. Slots 0–15 hold the query, 16–47 and 48–79 are zeroed work banks, 80–111 are two preloaded answers, 112–114 are prepared scratch and 115–122 are references. Input and answer bits use A. Signs of those bits do not encode data.

For each chart prepare (Fx,0) in the first bank. The XXXIV low and high masks implement the next mod-four axis g by the signed transfers in [the cell proof](SLOTS.md). The masks are checked on 153 inputs per axis, enough by the quadratic low-bit and linear high-bit expansion. From (a,0) compute (a,g(a)), then XOR g(g(a)) into the first bank. The result is (0,g(a)). Alternate roles with no data movement. This induction works for a known word of any length. After grade return the second plane is NFx. Transfer FᵀJ times that plane into the appropriate answer. Reverse the entire work schedule, including the preparation, with true inverse quarters. This leaves exactly the answer toggle. The reference and scratch roles are reused.

For each carrier the replay expands **both** seed words through both charts and applies every signed quarter to sixteen simultaneous basis inputs with varied signs and preloads. It checks all final slots against the independent matrix result. Other basis words use the composition proof and the cost calculation. Per chart the count is three times the number of ones in F times the transfer length, plus four times the sum of the axis cell lengths.

Carrier | 44-step seed | 86-step seed | Maximum among 238
---|---:|---:|---:
E | 1,445,728 | 2,291,648 | 2,586,112
U | 1,530,976 | 2,415,392 | 2,727,680

These are attempted signed quarters for one two-chart query. They exclude acquisition of the word, routing, initialization and physical timing. A program given the word can compute its matrix directly. The result supplies a clean symbolic implementation under the stated access contract. It leaves [U04](registry/THEOREMS.md#u04) open for an unknown persistent source with an actual phase and reuse guarantee.
