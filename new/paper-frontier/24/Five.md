# 24.3 · A universal five-return test

**Theorem.** At any of the 130 stations of [24.2](Density.md), for a normalized real four-dimensional solution the following are equivalent.

1. The station is good. All its linked triangle maps preserve one nonzero bilinear form.
2. Every subset of at most five such maps preserves some nonzero bilinear form, possibly different for every subset.
3. Every word of at most five triangle maps or inverses has the same trace as its inverse.

Consequently any four-dimensional solution has an asymmetric word at **at least sixty stations**, costing at most **fifteen hit transitions** in each case. The words are at one grade each, with no quadrilateral or chart selector. Checkpoint [22.4](../22/Station.md) gave 30 transitions at a single predetermined station. We do not guarantee that grade 52 is one of the sixty.

Use the [actual anchor census](anchor.py). Each station family is absolutely irreducible by [24.1 §1](Gluing.md). It has two linked rigid triangles $A,B$ with squares $aI,bI$, $a,b=\pm1$, by [22.1](../22/Sheets.md), and a third triangle $C$ linked to both, with no rigidity assumption on $C$. The first grade in the census is 6. One triple of names is $(1,162,163),(29,32,61),(50,142,188)$.

## A five-map certificate by linear elimination

The first condition implies the second. Conversely $A,B$ preserve a nonsingular form by averaging the finite signed group they generate. All their invariant forms, after removing this fixed identification with the dual, form their four-dimensional commutant. Indeed over the complex numbers the anchor algebra is $M_2\otimes I_2$. Real kernel dimensions equal complex ones after extending scalars.

Some third read is outside the anchor algebra by irreducibility. Requiring this read too cuts the form space to dimension at most two. In the anchor coordinates each of its four blocks $P$ imposes an intertwining equation $PH=HQ$ on the same two-by-two unknown $H$, with the other tuple coming from the dual. One $P$ is nonscalar and has a cyclic covector. The value of that row on $H$ determines the next row by the equation, giving dimension at most two. If the full kernel vanishes, at most two more reads strictly reducing it suffice. This proves the second condition implies the first, including when a small subset admits only degenerate forms.

The count five is sharp for this algebraic test on abstract anchored tuples. Write $X,Z$ for exchange and the diagonal sign $(1,-1)$, and $R$ for the matrix with rows $(5,4)/3$ and $(-4,-5)/3$. Take
$$X\otimes I,\quad Z\otimes I,\quad XZ\otimes X,\quad I\otimes Z,\quad I\otimes R.$$
All have trace zero, determinant one and square a sign. Deleting any one leaves a nonsingular common form. The full product and its inverse have traces $-16/3$ and $16/3$. Thus even words of arbitrary length using four distinct maps miss the defect. [Exact check](five.py) and [log](five.log). No embedding of this tuple as a whole Obelisk station is claimed.

## Five occurrences also suffice

The first condition implies the third by nonsingularity. For the harder converse compare the tuple with its contragredient, treating **both orientations** of every triangle as letters. Suppose all trace tests of length at most five agree. All calculations below are over the complex numbers. Rescale the two anchors by fixed scalars on both tuples to make their squares positive identity. This just multiplies corresponding trace tests by the same nonzero scalar. Put the two resulting matrices into the standard form $X\otimes I,Z\otimes I$ separately in each tuple, by using bases matched by the exchange.

Write $P_0=I,P_1=X,P_2=Z,P_3=XZ$. Each costs $0,1,1,2$ letters. Expand an unscaled letter as
$$M=\sum_{p=0}^3 P_p\otimes M_p,$$
and write $M'_p$ for the dual tuple's blocks. For each ordered list of $n$ letters, consider the differences in traces of the corresponding products of $n$ blocks. Inserting $P$'s before the letters and taking the four-dimensional trace gives linear equations on these differences. The coefficient is half the trace of the alternating product of inserted and expansion matrices on the first factor, dividing the entire equation by two. In block degree three we also use the order exchanging the last two letters, as justified below.

**Single and pair traces.** The four one-letter tests give equality of all block traces. For two letters $M,N$, insertions of total cost at most three give 15 independent equations on the 16 differences. The kernel is the matrix
$$G=\operatorname{diag}(-1,1,1,1)$$
up to scale, as verified by the [exact rank calculation](five.py). Thus the array of all pair differences is $k\otimes G$ for a symmetric matrix $k$ indexed by letters. Subtracting the scalar parts of blocks changes no differences. Each Gram matrix of traceless blocks has rank at most three, so $4\operatorname{rank} k\le6$.

Inverting both letters negates $k$. To see this, in the original tensor basis the dual anchors after the same rescaling are $aX,bZ$ on the first factor. Conjugate by a Pauli representative correcting both signs. Therefore the primed block at $p$ is the transpose of the inverse letter's unprimed block at $p$, up to a fixed sign depending only on $p$. On diagonal pairs of blocks these signs square away. The inverse-letter permutation thus takes $k$ to $-k$. A nonzero symmetric rank-one matrix cannot change sign under such an involution. Its image line would be invariant, hence acted on by a sign whose square on the symmetric tensor is positive. Therefore $k=0$. This step uses access to inverse words.

**Volume.** The traceless blocks span a nondegenerate subspace for the trace pairing. Indeed they act irreducibly on the second plane, since a common invariant line gives an invariant two-plane for the original family. Dimension one fails by an eigenline. A two-dimensional degenerate span has an isotropic radical line, conjugate to the strictly upper triangular line, forcing the span upper triangular. The same reasoning applies to the dual. Pair equality identifies the spans isometrically. As in [22.4](../22/Station.md), if their dimensions are two, extend the isometry by the commutator of a basis. In dimension three, agreement of the alternating volume $\operatorname{tr}(UVW)$ on traceless blocks also gives an algebra isomorphism, using $UV+VU=\operatorname{tr}(UV)I$. It is inner. This gives one equivalence with the dual, hence an invariant form. A nonzero real or imaginary part gives a real form.

It remains to exclude the volume-reversing case in dimension three. Each difference of triple traces is then twice the alternating volume of its three original traceless blocks. In particular exchanging letters with their indices changes sign. Write this difference array as $T_{pqr}(M,N,L)$. It is legitimate to use tests with both orders on one array because the extra minus multiplies the whole homogeneous equation. The rows in [five.py](five.py) enumerate precisely the allowed insertion tuples and the two orders.

**The common partner saves an insertion.** Anticommuting with both anchors puts $C$ entirely at index 3. For $C,N,L$, the rank of the degree-three tests of cost at most two in insertions, restricted to first index 3, is 16 out of 16. Hence all these volumes vanish. Since the traceless blocks span three-space, $C_3$ must be scalar. Its primed block is the same scalar by the identified isometry and the one-letter tests. Thus $P_3\otimes I$ now costs just **one** letter in comparisons, using a common nonzero rescaling of $C$.

**The last kernel.** With at least one identity insertion the two orders now give 74 rows of rank 57 on 64 entries. The seven basis vectors of the kernel are [listed explicitly](five.log). Every array in it is symmetric in its three indices and vanishes if any index is zero. This is small rational linear algebra using only the signed multiplication table of $X,Z$.

It follows that every index-zero traceless block vanishes by spanning. Two traceless blocks of the same letter must be dependent. Otherwise a third block completes a basis, giving a nonzero array for two equal letters, antisymmetric in those indices by volume yet symmetric by the kernel. Thus each letter with any nonzero traceless block has a coefficient vector times one direction. Pick three independent directions. Their tensor of coefficients is nonzero and symmetric, forcing the three coefficient vectors proportional. Every other nonzero direction completes some two of the chosen three and gives the same coefficient line. All letters therefore have the form
$$M=Q_M\otimes I+N\otimes V_M,$$
where $N$ is a common nonzero traceless two-by-two matrix, each $V_M$ traceless, and each $Q_M$ traceless since linked returns have trace zero.

For the independent triple, a single arbitrary insertion gives $\operatorname{tr}(P N^3)=0$ for each first-factor basis matrix $P$. Hence $N^3=0$ and $N^2=0$ by dimension two. This possible nilpotent degeneration cannot be discarded on positivity grounds.

**Return to the actual links.** Replace every $V_M$ by the same linear functional evaluated at $V_M$. All linked anticommutations survive in two dimensions, since $N^2=0$ kills the quadratic term. More explicitly apply a linear functional taking identity to one and otherwise arbitrary on the traceless subspace to the second factors of the expanded anticommutator. Choose it so every resulting matrix is invertible. Each determinant condition is a nonzero polynomial, since for a single $M$ one can take the value to be an eigenvalue of $V_M$, using triangularization on that factor and invertibility of $M$. Finitely many such zero sets cannot cover a complex affine space. This yields the two-dimensional representation of the carried links excluded in [24.1](Gluing.md). The volume reversal is impossible.

This proves the equivalence and the length bound. The argument is an existence theorem for a short word. With exact whole maps, retain a basis of pairs of words in the two tuples at each depth through five, testing trace difference before discarding dependent rows. At most 32 pairs per depth suffice by linearity. With $m$ triangle maps, the workload is at most $2m(1+4\cdot32)$ comparisons. Full-map access allows computing inverses. Measuring the trace of a physical implementation is a separate premise.
