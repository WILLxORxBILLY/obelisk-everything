# 71 · Two global exclusions for mixed spectra

[Normalization](../../support/mixed/README.md) · [Earlier angular certificate](../../support/codes/README.md) · [Population bound](../law/README.md)

Use one probability on trace-four Hermitian shapes in dimension four, inertia at most two of either sign. Write M for mean product root modulus and V for variance using all roots with algebraic multiplicities. The pair cost and price are
$$
 C=.14 M^2+.86 V,\qquad L=E C=64(S+\kappa T)/(1+4\kappa),\qquad \kappa=7/172.
$$
The last equality refers to the physical trace-one representatives. W and D both give $47/50$. Use [15](../../support/mixed/README.md) for positive-trace reweighting if physical traces vary.

**Theorem.** Each of the following is a separate sufficient hypothesis. Choose any fixed unitary coordinates.

| Population | Lower bound on L |
|---|---:|
| Every X is a tensor product of two Hermitian two-by-two factors in one tensor decomposition | $917/900$ |
| Every X preserves one fixed complex two-plane | $99/100$ |

The spectra, division of signs between slots and orientations inside each slot may vary together. The second case includes both definite-block assignments and arbitrary rank defects. The tensor class includes irreducible populations. These are strict exclusions without a claim of best constants. The representation must be common to the support. Choosing a decomposition separately for each pair would invalidate the integrated inequalities.

## 1. A qubit bound carrying a mean-vector term

Use Pauli coordinates $A=aI+u\cdot\sigma$. For $|u|\ge|a|$ and $|u'|\ge|a'|$ the two-root price is
$$
 C_A=.14 D+[(aa'+u\cdot u')^2-D]_+,\qquad
 D=(|u|^2-a^2)(|u'|^2-a'^2).
$$
The roots have sum $2(aa'+u\cdot u')$ and product D. For opposite determinant signs instead $V_A=(aa'+u\cdot u')^2$ and $C_A\ge(aa'+u\cdot u')^2$. Both formulas include zero determinant.

In the first case there is a single PSD kernel P such that
$$
 C_A\ge1.05a^2(a')^2+1.25(au)\cdot(a'u')+.0025|u|^2|u'|^2+P(A,A').\tag{1}
$$
Reverse whole matrices if necessary to choose nonnegative traces, preserving the price and $au$. At trace zero retain the original vector. Use $x=a/|u|,y=a'/|u'|,c=\hat u\cdot\hat u'$. Divide by $|u|^2|u'|^2$ and take the normalized P equal to
$$
 \sum_{j=0}^4 L_j(c)(1,x,x^2,x^3)K_j(1,y,y^2,y^3)^T/10^6.
$$
Zero matrices use zero features. The $L_j$ are Legendre polynomials normalized at one, PSD on the unit two-sphere by the spherical harmonic addition formula. The five integer [matrices](kernels.json) are positive definite by leading minors.

The remaining test is $B+[H]_+\ge0$ on $[0,1]^2\times[-1,1]$, with $H=x^2+y^2-1+2xyc+c^2$ and
$$B=.14(1-x^2)(1-y^2)-1.05x^2y^2-1.25xyc-.0025-P_{\rm normalized}.$$
[check.py](check.py) proves $B+\lambda H\ge0$ with a rational $0\le\lambda\le1$ on each of [442 boxes](rank.csv), using 35,360 integer Bernstein signs of multidegree $(3,3,4)$. [replay.py](replay.py) checks characteristic coefficients, prefix coverage and every homogeneous sign by independent substitution. A numerical search proposed the matrices. The exact checks decide the statement.

## 2. Tensor products including switches of the indefinite factor

Write $X=(I+u\cdot\sigma)\otimes(I+v\cdot\sigma)$ by scaling the factors to trace two. At least one vector has norm at least one. Use classes A (only the first), B (only the second), D (both). D here labels a class, separate from the demicube. Put $s=u\cdot u', t=v\cdot v'$ and $z=s+t+st$. This last kernel pairs the features $(u,v,u\otimes v)$.

Roots multiply with multiplicity. For factor means $M_i$ and variances $V_i$ of moduli,
$$
 C=C_1 M_2^2+.86(M_1^2+V_1)V_2\ge C_1 (1+t)^2
$$
and likewise in reverse. When both pairs of factor determinants have opposite weak signs, $V_1=(1+s)^2,V_2=(1+t)^2$, $M_i^2\ge V_i$. Expanding gives $C\ge2.72(1+z)^2$. When only one has opposite weak signs the same expansion gives $C\ge(1+z)^2$, by the absolute trace bound on the other factor.

* Within A, (1) multiplied by $(1+t)^2$ gives $1.05+1.25 z$ plus PSD kernels after dropping nonnegative **integrals**. Expand the product and use $2(1.05)>1.25$ and Schur multiplication. The same holds within B.
* Across A and B use $2.72(1+z)^2\ge1.05+1.25z$. On the union the integrated bound is $1.05$ times squared mass plus $1.25$ times squared feature integral.
* Within D average both versions of the tensor bound. The coefficients of s and t are $1.675$ each, that of st is $2.5$. Keep $1.568z$. Also keep $.525(s^2+t^2)$. Its conditional integral is at least $.35$ by $\|E uu^T\|_F^2\ge(E|u|^2)^2/3$ and the analogous v bound. The remaining kernels integrate nonnegatively. Thus the conditional price is at least $1.4+1.568 E z$.
* Across D and the union use $(1+z)^2\ge.91+1.4z$ by completing the square.

With masses a on the union and b on D, the mean-feature terms form a square because $1.25(1.568)=1.4^2$. Hence
$$
 L\ge1.05a^2+1.82ab+1.4b^2
 =917(a+b)^2/900+7(2a-7b)^2/900.
$$
Separate scalar lower bounds on the classes would have left the cross interaction unpaid.

## 3. Arbitrary two-plus-two blocks

Use the common reducing decomposition of the Hermitian matrices and denote the blocks by $aI+u\cdot\sigma,bI+v\cdot\sigma$, with $a+b=2$. Then
$$
 C=(C_1+C_2)/2+.18(M_1-M_2)^2 .
$$
Partition into I where both determinants are nonpositive, and $J_1,J_2$ according to which block is positive semidefinite when a definite block occurs. This exhausts the possibilities. A negative definite block forces a positive semidefinite other block with trace at least four. If this other block is singular, assign the point to its corresponding J as well. Thus in $J_1$ block one is positive semidefinite and block two negative semidefinite, with $a\ge2$. In $J_2$ reverse the roles. Write the three masses $i,r,s$.

Inside $J_1$, condition on this class, let $E a=2+h$ and $E b=-h$. For two semidefinite blocks of the same sign all product roots are nonnegative. Thus $E M_1\ge(2+h)^2$ and $E M_2\le2h^2$ by $|v|\le|b|$. The price dominates the convex form
$$
 (M_1^2+M_2^2)/4-.36 M_1 M_2
 \ge \max\{(M_1-M_2)^2/4,\ .1204 M_1^2\}.
$$
Apply Jensen. For $h\le4$ the mean difference is at least four and above four the second option suffices. Thus this part contributes at least $4r^2$, similarly $4s^2$ for $J_2$. Discard their nonnegative cross price.

Use unnormalized integrals $P=\int_I a^2,\ U=\int_I au,\ A=\int_{J_1} a^2$. Within I the first block supplies $.525P^2+.625|U|^2$ by (1). For the cross with $J_1$ both orderings together supply at least
$$
 \int_{I\times J_1}(aa'+u\cdot u')^2\ge PA(1-|U|/P)_+^2.
$$
Indeed test against $aa'$ by Cauchy and use $|\int_{J_1}a'u'|\le A$. When $P A=0$ take zero. Minimizing the last bound plus $.625|U|^2$ gives $5P^2 A/(5P+8A)$ by completing the square. It increases in each input. Set $a_0=\operatorname{clamp}(E[a\mid I],0,2)$ (arbitrary in that range at zero mass). We have $P\ge i a_0^2$, the corresponding second block bound $i(2-a_0)^2$, and $A\ge4r$. Therefore
$$
 L\ge f(i a_0^2,4r)+ f(i(2-a_0)^2,4s),
 \qquad f(p,u)=.525p^2+u^2/4+\frac{5p^2u}{5p+8u}.
$$
The fraction extends by zero at the origin. Put $a_0=2z,r=(1-i)y,s=(1-i)(1-y)$. The sum minus $.99$ is nonnegative by [28 exact boxes](blocks.csv) on the unit cube. Clear the two denominators and extend to the faces by continuity. [Generator](blocks.py) uses de Casteljau subdivision. [Independent reader](block_replay.py) checks the homogeneous substitution and dyadic cover. This proves the assertion for bounded laws. In both the block and tensor proofs one may truncate to bounded coordinates, renormalize, restore the squared retained mass and use monotone convergence.

[Lean scalar arguments](Tensor.lean) · [Axioms and dependencies](lean.log) · [Qubit log](check.log) · [Replay](replay.log) · [Block log](blocks.log) · [Replay](block_replay.log). The geometry and measure arguments are written proofs. The finite-precision search supplies no part of the accepted inequalities.
