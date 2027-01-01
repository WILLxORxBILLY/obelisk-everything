# B · An odd integral relation forces divisibility by four

## Theorem 2

Even if the actions on the charge-zero component are arbitrary real orthogonal matrices of common dimension $d$, with inverses and return $-I$ on every commissioned square, **four divides $d$**. This rules out six as well as two. It is a property of the signed exchange test independent of the particular eight-index construction.

### Loops and binary periods

Call three distinct actors summing to zero a triangle. At a grade where two hit, follow the smaller hitting actor, the third actor, then the other hitting actor. All three transitions are legal. Indeed the third actor is the sum of the two hitting actors and all three have charge one, so the hitting actors compare one. Two triangles are linked at a grade if both loops exist there and all nine cross pairs are in $P$. Their loop maps anticommute. Sliding one loop past the other uses exactly nine negative exchanges, all legal by the cross comparisons. This already forces even $d$ by determinants.

For three pairwise linked triangles with maps $U,V,W$, the product $UVW$ commutes with each. The negative-one eigenspace of that product has even dimension because $U,V$ restrict there and anticommute. Nonreal eigenvalues of a real orthogonal matrix occur in conjugate pairs. Thus $\det(UVW)=+1$.

This gives an inference rule. Suppose each edge has a bit, unchanged on reversal, adding to zero around all squares. Sum the bits around each based triangle to give its period. If the three periods always sum to zero for pairwise linked triples, **every linked period vanishes here**. Determinant sign is one such assignment.

Here and below finite claims refer to [the exact elimination](lower.py) and [transcript](lower.log). A spanning tree gauges 134 bits to zero by adding vertex differences, leaving periods unchanged. Put a binary unit on each remaining edge and eliminate square rows. The 69 free columns give vectors $V_e$ so any permitted bit is a functional on $V_e$. Associate to each based triangle the sum of its three vectors. Of 270 actor triangles, the linked incidences give 28,815 based loops, with 4,170 distinct vector pairs in the enumeration. The 1,300 distinct triple sums span rank 61. Reducing every member of every pair by these rows gives zero. No homology assumption is made about different placements of the same triangle.

### From a moving triangle to one scalar phase per edge

Use the triangle $A=(1,162,163)$. Restrict to edges where both ends admit this triangle and the actor makes a commissioned pair with each of its three actors. Write $U_t$ for its loop map. Sliding past one such edge gives
$$U_u M_{tu}=-M_{tu}U_t.$$
At every vertex used in the [29-square certificate](residue.json) its period reduces to zero by the triple rows. Therefore $\det U_t=+1$. The spectra there are symmetric under negation because the triangle has an anticommuting partner. Equivalently verify linkage at each vertex as in the replay.

Assume $d=2\bmod 4$. The multiplicities of $+1,-1$ in $U_t$ are equal and even by determinant. Eigenvalues away from the axes occur in quadruples under conjugation and negation. Hence the complex eigenspace for $i$ has odd dimension $m$. Along each selected edge the real map sends the $i$ space to the $-i$ space. Compose with complex conjugation at the output. This gives an antilinear isometry between the $i$ spaces. Choose orthonormal coordinates at each vertex and write the map as $z\mapsto L_e\overline z$. Its scalar determinant phase is $\theta_e=\arg\det L_e$. The inverse has the same phase since its linear part is $\overline{L_e}^{-1}$. These are mathematical coordinates for a necessary condition.

Four conjugations through real maps cancel, so a square still gives $-I$ on the $i$ space. Odd $m$ forces
$$\theta_0-\theta_1+\theta_2-\theta_3=\pi\pmod{2\pi}.$$
The opposite overall sign gives the same equation. This step needs no globally chosen orientations of eigenspaces.

### The integer witness

Each row $[w,t_0,t_1,t_2,t_3]$ of the certificate gives a weight and four cyclic grades. Multiply the equation by $w$. [Direct summation](integral.py) gives **zero at all 57 unoriented edges** and total weight **three**. Hence $0=3\pi$ modulo $2\pi$, impossible. The argument excludes even continuous choices of phase. [Lean](Selector.lean) checks the aggregated column arithmetic and odd sum, with the translation from edges checked by Python.

A second, reproducible [56-square witness](large.json) has weight five. Its search forms the integer alternating incidence matrix on the component of grade 6 for these compatible moves. Compute a rational nullspace, clear denominators and repeatedly subtract vectors with equal top parity pivot or divide an even vector by two. An odd sum suffices. The shorter witness came from minimizing absolute mass with integer variables and one pinned face. Only feasibility is used. No minimal-support claim is made.

**Reusable criterion.** On any signed square system it suffices to find a consistently transported odd loop whose map changes sign across each selected side, whose spectrum is negation-symmetric and whose determinant is forced positive at those vertices, together with an odd integral dependence of the alternating square boundaries. The same argument forces $4\mid d$. This strengthens a single anticommuting pair, which forces only even dimension.
