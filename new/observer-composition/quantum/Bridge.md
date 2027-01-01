# The signed mixer, the reference it consumes and the old quarter turn

[Reference theorem](Reference.md) · [Actual signed charts](native/README.md) · [Checked action laws](formal/Semi.lean) · [Historical descent](descent/Synthesis.md) · [Exact computation](Boundary.py)

## Three different meanings of a phase

In the closed F8 comparison space a grade involution is cheap. Even a faithful signed lift is extra. Suppose an associative central extension has a distinguished nontrivial sign and exchanges homogeneous factors according to B.

1. With just two versions per degree, squares descend to a quadratic refinement $q$ since reordering $xyxy$ costs one comparison. Conversely an ordered basis with the prescribed squares and lower-triangular commutation rule constructs every such q. The actual five supplementary axes in both Peer 14 charts can be involutive without a fourth central phase. Each edge product then squares to the minus sign.
2. For a subset of degrees on which involutive lifts are demanded, a sign-only lift exists iff the equations $\ell(a)=q_0(a)$ are consistent for a linear functional $\ell$, with any starting refinement $q_0$. Equivalently every binary dependence of those degrees has even prescribed parity. Indeed every two refinements differ by a linear character. For a more general abelian central kernel, if minus has no square root, its image in the kernel modulo doubles is nonzero. Project that vector space onto a bit retaining minus, and quotient the extension by the kernel of that bit. It would give the forbidden sign-only model. Thus **any inconsistent panel** forces a square root of minus. Conversely four central phases suffice by rephasing each odd representative. The minimum obstruction is one hitting pair plus its sum. [The formal monoid lemma](formal/Substrate.lean) needs only this triple and commutation of its discrepancy with the third factor. The stronger four-*central*-phase statement needs centrality. A noncentral $XZ$ with $(XZ)^2=-1$ is not such a phase.
3. Signed **operation** composition has a different threshold. Below the ternary mixer forces a central element squaring to $-2$ in the algebra of its two generators once signed additive composition is required. It does not force a central square root of $-1$ over the rationals. The two demands coincide after a compatible positive $\sqrt2$ is made available. Neither gives a unique absolute orientation.

The [pinned substrate proof](peer/Quantum-Causal-Substrate.md) is sound for its explicit central-kernel, all-involutive contract. Requiring multiplicative self-product preservation on an F18 hit in the sign-only chart instead forces $q(a)=1$ for the actor since $q(T_a x)+q(x)=B(a,x)(1+q(a))$. Keeping *all* involutive representatives therefore changes the coefficient kernel. As in its §4, a canonical signed lift fixing the signed input actor can have order four. Requiring an involutive adjoint involves a complementary choice. No natural assignment invariant under all input-preserving conjugations is proved by the grade table.

## An exact representation of the actual two operations

Use the clean, two-rail return of [Observer 45](peer/REPORT-45.md), with ordinary rightmost-first composition. Let H be the clean splitter and Z the actually enabled reflecting block on the second rail. On the nine prepared letters,
$$H=\begin{pmatrix}1&1\\1&-1\end{pmatrix},\quad Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}\quad(\mathbb F_3).$$
This comparison is at clean cuts. The individual F18 commands need not lift to these operators. Put $R=HZ$. Then $H^2=R^4=-1$, $Z^2=1$ and $ZRZ=R^3$. There are exactly 16 normal forms $R^i Z^b$, with $0\le i<8$, $b=0,1$. This is the semidihedral group of order 16. [Lean](formal/README.md) verifies the finite action and the group law. [The checker](Boundary.py) rejoins the 18 stored native split cuts to the trit coordinates. The reflection certificate in 45 includes both allowed offers and silent controls. These are conditional word actions, with the one-reply substitution of 45 still available.

**Bridge theorem.** Take any nonzero additive characteristic-zero representation of these actions over the rationals in which the central flip acts as actual negation. Extend the involution on operators by sending each group element to its inverse. Equivalently use the corresponding quotient of the rational group algebra. Then
$$
 C=R+R^3,\quad D=R-R^3,\quad X=HZH^{-1}
$$
satisfy
$$
 C^2=-2,\quad C^*=-C,\quad D^2=2,\quad
 X^2=Z^2=1,\quad XZ=-ZX,\quad H=\tfrac C2(X+Z).
$$
Here C commutes with X, Z and H. To verify the identities use $R^{-1}=-R^3$, $X=R Z R^{-1}=R^{-2} Z$, $X Z=R^{-2}$ and $C(1+R^{-2})=2R$. Conversely any anticommuting X,Z and commuting skew C of square $-2$ give these signed relations by substitution. Thus the signed algebra is exactly
$$M_2(K),\qquad K=\mathbb Q[c]/(c^2+2),\qquad c^*=-c.$$
Indeed $1,X,Z,XZ$ span over K. Taking X the swap and Z the diagonal sign gives four independent matrices, generating the full algebra by addition and halving. The inverse construction gives all relations. Simplicity implies every nonzero realization of this signed quotient is faithful. An arbitrary action on named configurations need not be signed in this sense. The nine-state permutation representation contains even and odd functions under total negation. Only the odd part has the required central character. On the four independent opposite-pair differences it gives a concrete rational realization, with the two signs read as differences of supplied counts. Existence of the two copies to compare has not been derived.

There is no rational element of K squaring to $-1$. Write out $(a+bc)^2$ and use $2ab=0$. Conversely the Gaussian field alone has no element squaring to $-2$. The assignments $c\mapsto 2$ in $\mathbb F_3$ on $\mathbb Z[1/2,c]$, X to swap and Z to sign recover the original trit matrices **exactly**. The other root gives $-H$. This preserves multiplication of the admitted words. It cannot be inverted as an additive identification of signal values. An additive image of a trit has triple zero. The [Lean obstruction](formal/Substrate.lean) proves that even first-output intertwinement already imposes this condition. A mere positive complex unitary with the same ray action loses information. For example $(X+Z)/\sqrt2$ squares to $+1$ and $(X+Z)/(1+i)$ squares to $-i$, while $i(X+Z)/\sqrt2$ squares to $-1$. The distinction is observable only on a relative comparison with a second path or an equivalent sensitive reference.

**Why it is balanced.** On $Zx=x$, the two doubled projected outputs $(1\pm Z)Hx$ are Cx and Dx. For any R-invariant biadditive form the pairing after C, and separately after D, is twice the input pairing. This follows by expanding and cancelling the mixed terms with $R^4=-1$. Thus after halving the operators each channel carries exactly half the value of any such quadratic reading. The Lean theorem does not assume positive definiteness. A zero or indefinite reading is allowed. The next section supplies a distinguished positive reading under additional operations. The elementary Z split and H reversal are invertible joint operations. A discard of one channel lacks that inverse.

## From word cancellation to an order

Use finite formal combinations, identify the central minus with scalar negation, take inverse-word adjoint, and admit rational rescaling for comparison of batches. In the signed five-axis algebra choose the canonical homogeneous basis. In the signed mixer use the four K-basis words above. Identity-coefficient extraction $\tau$ satisfies
$$
 \tau(x^*x)=\sum_g \bar x_g x_g .
$$
Every distinct grade pair drops out and each individual basis word is unitary. For K the scalar norm is $a^2+2b^2$. For the four-phase kernel it is $a^2+b^2$. For a sign-only chart with rational scalars it is $a^2$. No positive geometry has been postulated. The normalized scalar-linear functional invariant under every available grade conjugation is unique **iff** those conjugating grades hit every nonzero degree. A hit kills that component. Without a hit its coefficient is free as an invariant linear functional. Positivity can constrain alternatives, especially for a skew direction in a real algebra. Normalization and invariance also do not imply a choice of state after an arbitrary preparation.

For an empirical interpretation the finite signed excess must count all ordered pairs within a batch including the diagonal, as in [the earlier pooling construction](peer/Result.md). The measured quadratic term is then the sum of the matched signed products. Keeping only equal indices discards interference. Omitting self-pairs can make a nominal square negative, for example one of each sign gives $-2$. Testing only two arms at a time does not ensure a common positive form. Diagonal 4 with off-diagonal $-3$ is positive on every principal pair and gives $-6$ on $(1,1,1)$. A singleton cannot detect an off-diagonal term. Three is the first size with this failure after all principal pairs pass.

For a full calibrated finite word algebra the following is a state/effect realization criterion. A normalized scalar response $\omega$ on words, extended linearly and respecting the word relations and adjoint, has a common positive representation on all admitted word sums exactly when $[\omega(w_i^*w_j)]$ on one word basis is positive semidefinite. Indeed expansion covers every list. Quotient the form by its null space and act by left multiplication. The null space is a left ideal because every unitary word preserves the form, and their linear span is the algebra. The class of 1 represents the response. The converse is its Gram identity. With incomplete data require a **single** positive filling satisfying *all* equations, including shared variables. If some sums are never admitted, failure on such a sum obstructs this extension, not that smaller experiment.

On complex completion with all tests from the word span closed under sums of adjoint squares, positive normalized states on $M_d$ are exactly $\omega(A)=\operatorname{Tr}(\rho A)$ with $\rho\ge0,\operatorname{Tr}\rho=1$. Evaluate on matrix units to recover $\rho$ and test vectors to see positivity. Effects admitting positive complements are $0\le E\le I$. The trace pairing hence gives the familiar numerical rule by construction. All effects, state preparations, real completion, exclusivity or normalization of counted outcomes and the interpretation of weights as frequencies are **additional service assumptions**. A label-only model and one using path sums have identical unsigned primitives.

## The old compression is the same two-generator calculation

On the signed carrier use $P=(1+Z)/2$ and $T=X$. Then $PTP=(1-P)T(1-P)=0$ exactly when $ZT+TZ=0$. This follows by taking the two diagonal blocks. On P the leakage $L=(1-P)TP$ satisfies
$$L^*L=P-(PTP)^2=P.$$
Conversely vanishing compression on P alone suffices on $P\mathcal H+T P\mathcal H$ for a self-adjoint involution T. It does not control an unused summand. This is the [F09 signed defect](peer/THE-OPERATIONAL-SPINE.md), not the defect of pulling a partition through a totalized action. In the [v6 two-channel descent](descent/Synthesis.md) the anticommutator is $2(2/d^2-1)$, giving exactly $d^2=2$. The signed detector product $ZX$ squares to minus one. The operator $(1+ZX)/\sqrt2$ has square $ZX$ and **adjoint action** of order four. The lifted H has instead square minus one and adjoint action of order two. Identifying these operators from their common projective shadows would give incorrect phase predictions.

## Exactly what the common reference costs

Take any of the ten pairs in the actual calibrated five-point list $G_i$. Require a unitary mixer $U_{ij}$ with $U_{ij}^2=-1$ interchanging $G_i,G_j$ by conjugation and negating each of the other three axes. This last clause is required for the particular common signed transport being tested. It is stronger than the observed two-rail action. The sum $S_{ij}=G_i+G_j$ has the same conjugation and square two. Consequently
$$
 U_{ij}=\tfrac12 C_{ij}S_{ij},\qquad C_{ij}\in\operatorname{Comm}(G_1,\ldots,G_5),
 \quad C_{ij}^*=-C_{ij},\quad C_{ij}^2=-2.
$$
Conversely these conditions suffice. If one also asks the disjoint mixers to anticommute it is necessary and sufficient that their respective C's commute, by moving the factors past the invertible sums. This is weaker than fixing their signs. Exact equality to one C on the whole bank is sufficient for all relations of the common formula. With central C the two choices per edge are opposite signs. Equalities on a connected spanning tree calibrate the ten up to global sign, costing nine independent binary comparisons under unrestricted assignments and direct comparisons. Requiring only scalar disjoint face commutators detects none of these flips. Relative arm lengths of different parity would see a global flip too.

On the **real or rational** full rank-eight chart the commutant is exactly the residual signed algebra on $A=(55,86,105,231,239)$. Write $A_i$ also for its words. Its skew subspace has basis $A_pA_q$ with $p<q$. To preserve a spectator sign $A_m$ through conjugation, C may contain no term incident to m, by linear independence of the anticommuting grades. If r coordinate spectators must be fixed, precisely $\binom{5-r}2$ skew directions survive. Thus:

* Four fixed spectator signs already forbid the mixer. Over the reals three can be fixed, using $\sqrt2 A_1 A_2$.
* With rational word coefficients three cannot be fixed since one coefficient would have to square to two. Two suffice. The checked token $A_1 A_2+A_1 A_3$ squares to $-2$ and fixes $A_4,A_5$. The [exact calculation](roster.py) uses the actual lower-triangular signs. Availability of these **sums as actions** is an extra requirement.
* If all five must stay fixed, C must be central. The smallest central field enlargement over the rationals is K. Over real scalars it is a complex structure. Any two independent roots carried in separate extensions need a further alignment test. The alternate two products $U_{ij}$ and $-U_{ij}$ act identically by conjugation on every word.

This is a minimum in fixed **signed coordinate directions**. A rotating exterior frame, grade-only answers and terminal restoration allow more competitors. The coherent mixer does not supply its own physical reference. The [U8 compatibility theorem](native/README.md) additionally shows that even the prior five endpoints can lose a common extension although every pair of demands and every earlier quarter-turn adjoint agree. Central complexification alone cannot repair its eight-endpoint volume contradiction.

## If both central demands are made

Restrict this comparison to characteristic-zero **central coefficient fields** with the sign acting as minus, inverse adjoint on phases and common orientation. A skew element C in a noncentral spectator algebra evades the field conclusion. Under the inconsistent involutive panel and a mixer preserving all spectators the smallest common field is exactly
$$
\mathbb Q(j,c)=\mathbb Q(j,\sqrt2)=\mathbb Q(\zeta_8),\qquad j^2=-1,\quad c^2=-2.
$$
Indeed $c/j$ is a square root of two, and $(1+j)/(c/j)$ is a primitive eighth root. Conversely this cyclotomic field supplies both skew scalars with conjugation as adjoint. The degree is four since the real part of the Gaussian rationals contains no root of two. A positive real embedding chooses which sign is called positive. This proves a minimum for this class of common coefficients. When there are two central sectors, an extra operation selecting or synchronizing the sector is needed.

This field permits the normalized rotor $(1+G_iG_j)/\sqrt2$ and either primitive fourth relative eigenvalue. For the **literal** v6 bracket with $AB=1$, $B^8=-1$, a primitive sixteenth root is necessary. In fact $X^8+1$ is irreducible over the rationals by Eisenstein after translating by one. Adjoining such a B gives degree eight over the rationals and two over the minimal common field. The sign choice $d=-B^2-B^{-2}$ can be made positive by choosing the root, with $d^2=2$. Thus relative rotation, the signed ternary return, involutions for all homogeneous charges and the literal normalized bracket have distinct contracts. [Scalar checks](calibrate.py) verify both degrees.

One can also detect the distinction by reduction. In characteristic three $-1$ is nonsquare and $-2$ is a square. The signed mixer alone reduces on the original trits, while the combined central panel requires at least the nine-element field for simultaneous scalar reduction. It suffices since the nonzero multiplicative group is cyclic of order eight. The full bracket requires degree four, since the least k with $16\mid 3^k-1$ is four. Reduction here is on the generated dyadic integral coefficient rings, never a unital map from a characteristic-zero field.
