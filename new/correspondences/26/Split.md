# Two live histories cannot repair a split by pulsing longer

The fixed six-slot formula has a larger obstruction behind it. Here is an all-length dichotomy for a family of schedules. It applies with unknown independent updates and no extra probe in the middle.

**Word theorem.** There are two binary alternatives x and y. A word is read in chronological order, with later matrices on the left. Each position has a fixed sector and chooses the first or second matrix in it by a Boolean function of the alternatives available there.

1. Open x using sector zero. Permit an arbitrarily long nonempty initial word $P_x$ over its two letters A,B, with $P_0,P_1$ different as strings.
2. Open y using sector one, selecting $C_y$, where $C_0,C_1$ are two new letters.
3. Append **any** finite schedule of the stated type. Either sector, any length, repetitions, constants, switching sectors and even arbitrary Boolean selectors are permitted. No new variables enter. The output has four ordered products $H_{xy}$.

There is no nontrivial constant complex linear relation among these four matrix polynomials on all independent qubit unitaries. In particular no sign or other fixed projection can universally erase a component of this four-history expansion. In contrast, when both openings use the same sector there is a four-term relation in six contacts by [Construction](Construction.md). Thus the obstruction is to the split opening itself in this grammar, not to a particular placement of the last pulses.

## Proof

As in [Mask](Mask.md), any universal relation would hold on arbitrary matrices. Cancel the maximal common trailing string in time order while the matrices are invertible and extend again to singular matrices. The last remaining selector is nonconstant. The y opening has not been removed.

Take invertible positive real A,B acting on positive column slopes $z=v_1/v_2$ by $z+1$ and $z/(z+1)$ respectively. Their images are disjoint and both maps are injective. Distinct equal-length strings therefore give distinct final lines on the same positive input m by peeling off shared last letters. Write $p_i=P_i m$ for these two independent vectors. Also, the two products at fixed x and different y can never be proportional as formal functions. To see it for four letters, assign each letter one of the four length-two strings of these two matrices and use the same argument.

Put $C_j=u_j c_j$ with a column $u_j$ and a row $c_j$. We choose nonzero rows first. Each first y opening now multiplies by $c_y p_x$. Every later use of sector one resets the output direction to its column, with scalar factor $c_j T u_k$ for some invertible A,B product T, possibly empty. These finitely many factors are nonzero for generic independent positive columns. We only avoid finitely many proper linear zero sets. After the last such reset the direction has the form $T u_k$.

* If the last selector differs between the two y values at some fixed $x=i$, choose both rows to annihilate $p_{1-i}$. Only the two terms in row i survive on m. Their outputs are independent for generic positive columns. Indeed if the last position is in sector one they use different columns. If in sector zero, they end in the disjoint slope images, independent of any intermediate common scalar signs. Both coefficients must be zero. The remaining pair is independent by the four-letter argument.
* Otherwise the last selector separates x. Take $c_0$ killing $p_0$ and $c_1$ killing $p_1$. Exactly the off-diagonal terms survive, with independent outputs by the same last-letter argument. Interchanging the rows isolates the diagonal pair. All four coefficients vanish.

The rank-one substitution is a test of a necessary polynomial identity. It is never a physical operation on the hidden system.

## One common adversarial device for every finite schedule

For every nonzero **real** signed combination H of the four products, even its determinant is a nonzero polynomial. Group by letter multidegrees. Choose a degree exposed by a generic linear weight among the contributing degrees. The sum in this group is nonzero by the word theorem. On special unitary inputs each word is a unit quaternion and the real sum is a quaternion. It is nonzero somewhere there, since any unitary is a scalar phase times a special unitary and the group is homogeneous. It is then invertible. Rescale the four matrices by separate powers of a scalar according to the chosen integral weight. The unique leading degree in the determinant is twice the exposed weight and has this nonzero determinant as coefficient. Negative weights just give Laurent polynomials. This proves the assertion, including for unbalanced schedules.

Consequently for almost every fixed quadruple of unitaries **all** such schedules have four invertible Walsh coefficients simultaneously. Each determinant cuts out a proper real analytic zero set on the connected unitary group product. There are countably many finite words and sign patterns. Haar measure here gives a mathematical genericity statement, with no distributional assumption on the hardware. One can instead use the Baire theorem.

## Deadline consequence

Use the two fresh live openings from [Construction](Construction.md) with first-sector-only visits until the second opening. Both opening reports are fair conditional on the past. Allow either length and arbitrary report-dependent word suffixes as above, with known real sign corrections. Keep the sign blocks and allow the injective reads, signed flips and retained comparisons from that proof. Acquire any finite number of such packets, even adaptively. For a common generic device choose crossed openings every time. Each sign pair has invertible coefficient on memory. Products along any surviving assignment remain invertible. Thus every sign string is present. The injective operations preserve full support on every surviving cube and cannot leave a known sign. For any finite deadline the selected path has positive probability. With controller coins this failure persists by averaging. The conclusion is a no-go for preparing a known sign by these operations at any fixed cap. No constant lower bound on the failure weight as the cap grows is asserted.

The theorem also excludes turning a **single** such crossed word directly into a universal successful cat by any subsequent free paired circuit with no more contacts. Refine a proposed success. Each history is a paired occupation ket and stays paired under that refinement. Applying a forbidden output bra gives a constant linear relation, so each history separately must already give the cat or zero. Only zero is possible.

The proof does not treat a second sector used before opening y, an extra coherent variable, unrestricted coherent processing of many packets, or selective measurements inside a word. Those are real changes of grammar. The nine-call obstruction covers those changes only at bounded depth.
