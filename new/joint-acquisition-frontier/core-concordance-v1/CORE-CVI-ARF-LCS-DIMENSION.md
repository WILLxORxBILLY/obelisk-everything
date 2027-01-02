# Core CVI — An exact real-versus-complex operator dimension gap forced by native polar geometry

This connects V7 binary LCS and hyperbolic quadrics to the earlier quaternionic carrier, Arf acquisition and actual signed square structure. We construct explicit **binary linear constraint systems** whose arbitrary operator solutions (not only Pauli ones) require quaternionic real module dimension. The factor-two real-versus-complex gap is sharp universally. This is different from V7's complex operator-versus-Pauli gap.

Sources:
- [V7 Binary LCS](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/binary-lcs-dimension-gap.pdf), Definitions 2.1–2.4, central/Pauli dimension equality and minimal examples; [V7 Hyperbolic Quadrics](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/hyperbolic-quadric-supersaturation.pdf), polar geometry and Arf counts.
- [Claude Quaternionic MEMORY](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d1d3a8c11/new/quaternionic-descent/MEMORY.md), division-algebra and real/complex carrier price table. Its signed graded algebra assumptions are declared; the construction here forces the corresponding pair relations from LCS equations alone.
- [Core CIV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/96e1115eae2add870233989d1371928bd68db5c2/new/joint-acquisition-frontier/core-concordance-v1/core-civ-arf/CORE-CIV-ARF-ENTROPY-DECISION.md), how to acquire the Arf bit. 
- Classical antecedents: magic-square anti-commutation and the classification of real Clifford algebras (see [Moore, Clifford algebras lecture notes](https://www.physics.rutgers.edu/~gmoore/618Spring2018/GTLect10-CliffordAlgebras-2018.pdf)). The result here is the explicit polar-space LCS family and sharp real/complex dimension ratio via its enforced relations, not a priority claim for the standard factor-two realification bound or Clifford classification.

## 1. Construction and theorem

Take a nonsingular binary quadratic space V of rank 2m, m≥3, polarization B and Arf ε∈{0,1}. Choose a symplectic basis with m−ε hyperbolic and ε anisotropic planes. Define the bilinear sign cocycle η on basis coordinates by the upper triangular B term and the diagonal square signs. Then η(x,x)=Q(x), η(x,y)+η(y,x)=B(x,y).

For every nonzero singular x (Q(x)=0) create a variable. For every triple {x,y,x+y} of distinct nonzero singular vectors with B(x,y)=0, include the equation with sign η(x,y). This sign is invariant under permuting the three entries, because their cocycle products commute and square to +1. This is a finite LCS purely specified by the interaction geometry and chosen signed convention. A real operator solution means real symmetric involutions satisfying the same commuting row products; a complex one means Hermitian involutions. Let their minimum dimensions be d_R,d_C.

**Theorem.**
\[
 d_C=2^m,\qquad d_R=2^{m+\varepsilon}.
\]
Every real or complex operator solution has the full pair commutation law within this singular variable set. For the Arf-one case arbitrary real operators, not only central Pauli operators, therefore require twice the complex dimension. The result also holds for rank4 Arf zero. The rank4 Arf-one singular set has no such lines and is excluded.

## 2. Every positive comparison forces anticommutation by six submitted equations

Pairs with B=0 already occur in a commuting row. Take a positive pair x,y of singulars, B(x,y)=1. Their span is a hyperbolic plane. Its perpendicular contains another hyperbolic plane with singular generators u,v (B(u,v)=1), since m≥3 even for Arf one. Consider the nine distinct singular labels
\[
\begin{matrix}
x&u&x+u\\
v&y&y+v\\
x+v&y+u&x+y+u+v.
\end{matrix}
\]
Its six row/column triples are all in the LCS; each contains commuting prescribed labels. The bottom-right charge is zero because the sum of the two positive plane charges is zero. The total product of the six prescribed signs is −1. One way to see this without choosing a special gauge is to compute in the formal algebra J_aJ_b=(−1)^η(a,b)J_{a+b}; the four corner generators have the two anticommutations B(x,y)=B(u,v)=1 and commute cross-plane. The standard grid product cancels all but one crossing, giving odd sign. This holds for every signed section because a sign flip of any variable appears twice.

Now let A=X_x,D=X_y,B'=X_u,C=X_v in an **arbitrary** LCS solution. Cross-plane pairs commute by the existing rows/columns. The four corner-composite equations express the middle labels up to their row/column signs as AB', CD, AC, B'D. Equating the two signed products giving the bottom-right observable, and cancelling these four signs, forces
\[
(AC)(B'D)=-(AB')(CD).
\]
Cancel A and D to infer CB'=−B'C. Using the commuting order of the two composite observables in the bottom row, also compare (B'D)(AC) with (AB')(CD), commute cross-plane factors and cancel to get DA=−AD. This proves the asserted anticommutation of the original arbitrary singular pair. We have not assumed global centrality, Pauli form, or the desired Hilbert dimension. Each six-equation witness derives it for that pair.

## 3. Dimension lower and upper

The singulars span V in the stated ranges: in every hyperbolic pair both axes are singular; for an anisotropic pair add the charged sum of a disjoint hyperbolic pair to each anisotropic axis to make singulars. Choose any independent singular basis. Its solution operators have the exact signed-generator law prescribed by B and square +1. The universal real associative algebra on those generators is the twisted group algebra of V with quadratic sign Q (because the quadratic refinement is determined by its basis values and polarization). Its standard monomials span and are linearly independent in the regular representation. It is isomorphic, by an orthogonal symplectic plane decomposition, to

- M_{2^m}(R) at Arf zero;
- M_{2^{m−1}}(H) at Arf one.

Indeed a real hyperbolic pair gives M2(R), an anisotropic pair gives H, and different planes commute. These are simple real algebras, so every unital representation of the basis generators injects, and matrix units force representation dimension at least the size of a column module over the real division ring. Over C both types complexify to M_{2^m}(C). The lower bounds follow even if arbitrary other variable observables were not generated by the chosen basis.

For upper bounds represent this twisted algebra on its minimal real or complex column module, using symmetric or Hermitian operators for all singular J_x. For hyperbolic planes use the two real symmetric Pauli matrices with positive squares; for the anisotropic plane use quaternion units by real left multiplication (skew), or their complex two-dimensional representation. Products over separate factors yield orthogonal/unitary operators, and any singular J_x is an involution, hence self-adjoint for the corresponding standard inner product. The row product is precisely the declared cocycle sign. This supplies the simultaneous solution and attains the lower bounds.

No binary LCS could have finite d_R >2d_C: realify complex matrices as real block matrices, preserving products and Hermiticity as real symmetry. Conversely a real solution complexifies at unchanged dimension, so d_C≤d_R. Our Arf-one family attains the maximum factor two **for arbitrary operator dimension**, without requiring Pauli observables as an assumption. The physical cost of a complex/quaternionic laboratory carrier is a different question.

## 4. Exact size, economical witness, and native compatibility

Let v=2^{2m−1}+(−1)^ε2^{m−1}−1 be the number of nonzero singulars. For each singular x, exactly 2^{2m−2} singular y satisfy B(x,y)=1: expand the two binary indicators and use the quadratic Gauss sum, whose B(x,−) twist has the same sign for singular x. Hence the complete LCS has v variables, v(v−1−2^{2m−2})/6 commuting triples, and v·2^{2m−3} positive pairs each with the exhibited magic-square proof.

| Rank | Arf | Variables | Equations | complex min | real min |
|---:|---:|---:|---:|---:|---:|
|4|0|9|6|4|4|
|6|0|35|105|8|8|
|6|1|27|45|8|16|
|8|0|135|1575|16|16|
|8|1|119|1071|16|32|

A much smaller certificate suffices to force the same minima. Choose a singular basis, add one commuting triple per silent basis pair and one six-equation magic square per positive basis pair, with the required perpendicular hyperbolic plane. All basis relations are guaranteed, so the same real/complex dimension lower and upper apply, even if unused singular variables are removed. Size O(m²). In rank6 Arf one take bit positions 0,1 as anisotropic and others hyperbolic. The six singular basis masks 4,8,13,14,16,32 are independent. The first four form a positive clique; use (16,32) as the helper for every one of its six pairs, forcing the helper's anticommutation too. Add the silent cross pairs. The union is **20 variables, 20 equations**, with unrestricted complex dimension 8 and real dimension 16. No assertion that 20/20 is minimal.

The algebra is compatible with the F18 grade map on singular labels. Charged a has J_a²=−1, and the normalized rotation R=(1+J_a)/√2 conjugates J_x to itself on silence and to J_aJ_x (with its section sign) on a hit. Hence it acts as F18 on grades and induces a signed gauge change of the row data. This realizes the mathematical operation on a chosen real or complex representation; it is not a physical charge reference derived from unlabelled F7/XOR.

## 5. Replay and limits

Exact binary code builds all singular lines through rank eight in the two Arf types, verifies rank of row-space and co-row form constraints, classical inconsistency, and reconstructs a perpendicular magic square for every positive pair. It checks the odd six-equation sign on each. The compressed rank6 fixture is reconstructed by the explicit basis. General proof is written, not a fresh Lean or device execution. Rank-based information alone cannot certify Arf; this family identifies a concrete consequence of the missing signed bit: the minimum unrestricted **real** operator dimension doubles.
