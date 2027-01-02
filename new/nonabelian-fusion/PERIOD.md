# A period-line criterion and a local solution that fails globally

**Theorem R.** Use the conjugate Fibonacci system of O, with the flat marking lift and the stated identification of pure motions in a comb frame. At any arity $n=d+3\ge4$, a polarized variation of the oriented type in O is determined by its highest line. On a dense open all its filtration spaces are the successive osculating spaces of this line. Conversely the line test below suffices for existence. Every such equivariant line has Zariski dense image in projective space, even using just the first $n-2$ adjacent crossing squares. At nine points the polynomial germ below passes the local polarization and transversality tests but fails continuation under just the square of the third crossing.

This is a paper theorem with formal components. The subsequent [Theorem S](YANG-AUDIT.md) constructs the required line, and [T](SEWING.md) recovers the filtration even where raw jets lose rank. Here Zariski density concerns polynomial equations. It implies neither analytic density nor any exact gate.

## 1. Recovering the filtration

Let $F_j$ contain grades 0 through j, increasing in this convention. Work in a parallel frame upstairs. For a nonzero local holomorphic lift v of a line define $W_j$ as the span of all its partial derivatives through order j, including v. Product and chain rules in both directions show independence of lift and coordinates. Flat changes of frame transport all these spaces. An analytic line in a projectively flat system can be tested in linear charts with scalar ambiguity.

For an actual variation, transversality gives $W_j\subset F_j$. The image in $F_j/F_{j-1}$ of an order j derivative is the product of the j graded Higgs operators on the initial value of v. Indeed when differentiating a section of $F_{j-1}$, its grade j image depends only on its value modulo $F_{j-2}$, since the derivative of a coefficient stays in $F_{j-1}$. This proves the formula inductively.

At a comb the i-th tangent direction has precisely the normal character at i. Whenever adding vacuum i to a channel is admissible, its derivative has nonzero coefficient on the resulting channel by the rank-two argument on that fixed-node summand. The other named rotations leave no other target with this character. [Cyclic](Cyclic.lean) proves the consequent generation statement. Delete a vacuum, realize the shorter word and apply the corresponding operator once. Every ket at depth j thus occurs up to nonzero scale from a product of exactly j operators. These graded derivatives span the full piece. Induction now gives equality of the two filtrations at the comb. Nonzero holomorphic minors give equality on a dense open of the connected cover. The line determines the flag there and hence everywhere by continuity. This argument does not assert constant osculating rank outside the open.

**Single-line test.** Normalize the invariant flat form H as in [Polar](POLAR.md). On the complement of a proper analytic set downstairs, supply one equivariant holomorphic projective line upstairs. Require the following conditions on the inverse image of this open set, shrinking by analytic rank drops as necessary.

* At all depths through $m=\lfloor(d+1)/2\rfloor$, the rank of $W_j$ equals $\sum_{k=0}^j\binom{d+1-k}{k}$.
* The restriction of H to each $W_j$ is nondegenerate, with sign $(-1)^j$ on the new orthogonal complement of $W_{j-1}$ inside $W_j$. Take $W_{-1}=0$.

The constant ranks produce holomorphic subbundles by taking independent minors. Their local generators differentiate into the next space, so the required transversality holds. The sign test gives the polarized orthogonal Hodge pieces and equivariance gives descent. Apply the removable extension in [Variation](VARIATION.md) using the given flat system on compact root charts. The extension is unique and retains the original line on the open. In the reverse direction the preceding proof gives these two tests. In particular this criterion requires sign control on the whole specified dense analytic open, not merely near one comb. The extension and geometric monodromy hypotheses of O still apply.

## 2. A genuine local variation

Index the comb basis by separated subsets of $\{1,\ldots,d\}$, recording the vacuum positions. Use the normalized flat form with entries $(-1)^{|A|}$. On the root polydisk set
$$
 f_B(s)=\sum_{A\supseteq B}\left(\prod_{i\in A\setminus B}s_i\right)e_A,
 \qquad F_j(s)=\operatorname{span}\{f_B(s):|B|\le j\}.
$$
The sum uses only admissible sets. The columns start at their individual kets. Under rotation g the column at s transforms into the column at gs times the character of B. Differentiating in direction i gives zero if i already belongs to B or if adjoining i is forbidden. Otherwise it gives exactly $f_{B\cup\{i\}}$. In particular all mixed admissible derivatives of the top vector occur with coefficient one.

[Germ](Germ.lean) constructs these columns on the actual channel fibers. It checks analyticity, the inertia law, exact derivatives and the support lemma needed to discard illegal columns. It also proves local polarization. For coefficients x of norm one supported in grades at most j, impose H-orthogonality of the resulting vector to every lower column. At zero the signed norm is strictly positive. The failures of each support or orthogonality equation are open, and strict positivity is open. Compactness of the coefficient sphere therefore gives a uniform neighborhood for that implication. Scaling and intersecting over the finitely many grades proves the full sign test and injectivity. The nondegeneracy assertion follows by taking a vector in the radical, which is orthogonal to the lower columns and has zero norm. Thus this is a horizontal polarized germ on the comb chart. It uses the actual local rotations and flat H. It is not identified with the restriction of the global variation.

## 3. Exact failure at nine

Let $v=f_\varnothing$ and abbreviate a subset by its positions. In the parallel frame one has
$$
 Q(v)=v_\varnothing v_{13}-v_1 v_3=0 .
$$
Let M be the square of the crossing between the third and fourth marks, acting at the middle position 2. On words 1 and 3 it acts by $R_\tau^2$, and on 13 by $R_1^2$. On the empty coordinate it mixes just the empty and 2 coordinates with a nonzero off-diagonal entry b. Hence
$$
 Q(Mv(s))-Q(Mv(t))=R_1^2 b\,s_1 s_3 (s_2-t_2)
$$
whenever the first and third coordinates coincide between s and t. [Defect](Defect.lean) verifies the entries in the actual 21-dimensional representation. It proves the transformed relation fails arbitrarily near zero by varying the middle coordinate between zero and a small nonzero value. If the germ extended to a global equivariant line, the homogeneous relation would persist by the identity theorem in parallel coordinates on the connected universal cover. Equivariance would then force it on the transformed germ too. The contradiction persists under scalar framing, local coordinate changes and restriction to any neighborhood of zero.

[Jet.obl](Jet.obl) tests just the normalized difference on the binary slice with middle baseline zero. It is the product of the three bits. The native collision, repairs and eight-class continuation tests apply to this record. All eight translates of the unique hit distinguish the eight states. These operations do not evaluate complex periods.

## 4. A short list of pure motions forces Zariski density

Compare [Freedman, Larsen and Wang, §6, Theorem 6.2](https://arxiv.org/pdf/math/0103200v1) on the compact pure Fibonacci image. The following proof uses the noncompact matrices directly and specifies a sufficient list of motions. It does not use topological density in the conjugate real group.

Normalize by the common $R_\tau^2$ phase. Write $U_1$ for the first pair rotation and $V_i$ for the inner square at position i. Take $U_1,V_1,\ldots,V_d$. They are the consecutive squares through strand $n-1$. Their determinants have finite order. We prove the complex Lie algebra of their Zariski closure is the full special linear algebra.

At $d=1$ the two matrices are $D=\operatorname{diag}(1,z)$ and $FDF$, with $z=\exp(2\pi i/5)$ and F as in Polar. They have no common line. Their projective group is infinite, since otherwise the finite determinant condition gives a finite linear group and averaging gives a definite invariant Hermitian form. The two eigendirections in each of the two bases would then be orthogonal, which the signs of F forbid. A proper connected positive-dimensional algebraic subgroup of the projective linear group in dimension two preserves a unique line or a pair of lines. Indeed its Lie algebra is either one-dimensional, generated by a semisimple or a nilpotent element, or a two-dimensional solvable algebra, triangularizable by Lie's theorem. In the last case the invariant line is unique since two distinct ones would force a diagonal algebra. Its normalizer preserves this set. Order-five generators cannot swap a pair. This proves the base case.

For the induction split by the last bit into A with no final vacuum and B with one. The prefix motions preserve these summands and restrict on A to the previous system. Their Lie algebra projects onto $\mathfrak{sl}(A)$ by the algebraic group image theorem, and lies inside $\mathfrak{sl}(A)\oplus\mathfrak{sl}(B)$ by the separate determinant conditions. The kernel of projection onto the smaller B block is nonzero by dimension. Its image is a nonzero ideal in the simple A algebra. Thus all traceless matrix units supported on A alone are available.

The last square pairs each basis vector b of B with its vacuum-deleted partner a in A. It also leaves a singleton h in A, for example the word with just the penultimate vacuum. On each pair both off-diagonals of the square and its inverse are nonzero. Conjugate the matrix unit $E_{ah}$ by that square. Subtract its A component and divide by the nonzero coefficient to get $E_{bh}$. Conjugating $E_{ha}$ similarly gives $E_{hb}$. This works for every b. Brackets give every off-diagonal unit and all diagonal differences. This completes induction, including the unequal dimensions two and one.

Since the projective closure contains the full projective special linear group, any orbit of a line is Zariski dense. In particular a germ contained in any proper projective algebraic subset cannot extend as the highest line. The same holds for flags of fixed ranks in their flag variety. This is a necessary condition on analytic continuation, independent of metric estimates.

**Direct quadratic certificate.** [orbit.py](orbit.py) acts on actual orbit vectors, keeping an independent list of their symmetric squares. A diagonal rescaling gives the recoupling matrix with rows $(A,1)$ and $(-A,-A)$ where $A=1+z+z^{-1}$. Specializing at $z=2$ modulo 31 gives the successive new pivot counts
$$
                1,6,21,44,61,53,29,11,4,1 .
$$
Their sum is 231, the entire quadratic space in 21 variables. The nonzero minor lifts to characteristic zero. Additional primes check the implementation. Omitting the last motion confines the starting vector to the 13-channel prefix sector and yields 91 pivots. The length-nine result is a sufficient witness bound in positive square letters. It makes no minimality claim. The all-degree Lie argument and the explicit quadratic certificate are independent.
