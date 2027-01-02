# 40.5 · Which distinctions the message implements

## What is forced

The following conservative floors use **actual** message support. Rank columns refer to linear response maps. The first column after $Q$ is binary retained support span. The last column counts nonzero double-skew words.

| $Q$ | Span | Local rank | Joint rank | Joint words |
|---:|---:|---:|---:|---:|
|26|11|5|43|51|
|27|12|5|40|46|
|28|10|4|37|42|
|29|12|4|34|38|
|30|11|3|32|35|
|31|12|3|29|33|
|32|9|3|27|31|

The nonmonotonicity comes from counting actual support. For a budget take the minimum across possible actual dimensions up to that budget. For example, an active response span of nine forces all 32 transmitted levels.

## What is supplied

Use [algorithm §4.1](inputs/Algorithm4.1.md) and its [dictionary](inputs/Dictionary.md) on the [D and F chain](inputs/spec). The [source frame](words.py) reconstructs the four hyperbolic pairs from the F8 polar form and verifies every signed matrix product against the ten-case source. The figures count the resulting signed words. The full optional F18 language enters the common chart theorem. No physical Pauli gate or measurement is supplied by the native logic.

## Minimum repair and proof

**Physical composition.** Let $W=H^\perp$ as in §40.1, $w=\dim W$, $z$ the radical dimension of the restricted polar form and $d=2^{(w-z)/2}$. The message representatives preserve products, phases and commutation because their action is fixed on all partial contractions of $V$, spanning the active message. The $z$ central generators have all $2^z$ sign sectors on input by trace orthogonality of distinct words. The intertwining and injectivity give all these sectors on the message too. Split the remaining generators into polar pairs. Inside each central sector the first members have joint eigenspaces of equal size by flipping with the second members. Thus $d\mid Q$ and $2^z d\le Q$. Optimizing over $w\le7$ gives the span column. For $w=7$ one needs $z=1$ or 3, leaving only 32 in range. The other columns apply §40.3 with $k\ge256/Q,h\le Q,t\ge-1$. For the word cap use
$$
 e\ge(64-Q-Q^2/64)/512,\qquad
 L=128(1-e\cdot 2)
$$
with $e$ **set to the displayed floor** when forming the upper bound on either eigenvalue-sign mass. Fill to level $Q$ and square as in §40.3. [rates.py](rates.py) computes each ceiling by exact rational arithmetic.

**Ground, formulate, strip.** On a seven-space use the two charges, their XOR as the initial reading, and simultaneous vanishing as the required answer. The [generator](force.py) chooses an anisotropic pair $u,v$ by positive charge and mutual incidence one, then a perpendicular hyperbolic pair $w,z$. Take the first grade to be $x_0u+x_1v+x_6w$ and the second $x_2u+x_3v+x_4w+x_5z$. This realizes the sharp six-bit example in §40.2 on the first six coordinates. Omission of the seventh can destroy all common planes.

**Test and force.** [Charges.obl](Charges.obl) loses the answer on cases 0 and 5. At total zero both answers occur. At total one only rejection occurs. No single linear parity alone computes the target. One extra charge with the total suffices, and the twin proves minimality in that measure. Given both charges, one change applied to their complements attains the target. All four input combinations occur so affine operations alone fail. This finite comparison explains why merging both transpose charges into the total sign loses the full Gram obstruction.

**Repeat.** The first common plane is $16,64,80$ with zero. [Plane.obl](Plane.obl) computes its dual restrictions on all 128 characters. All four answers occur, two comparisons suffice and every single one fails. Adding $x_7z$ to the first grade gives an eight-space. Testing all 255 hyperplanes gives 25 with one common plane, 100 with three, 10 with five, 100 with nine and 20 with fifteen. This is a finite control of the general lemma. The script reverses every native judgment both collectively and individually.

## Next irreducible reduction

No source flag follows from the least native repair. The physical Gram constrains both marginals of a single coherent map. The sign restrictions force a price for that map even when neither owner is asked these diagnostic questions.
