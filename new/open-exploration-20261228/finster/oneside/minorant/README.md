# 108 · A finite one-sided dual is complete for the two-orbit conjecture

[Polynomial construction](../jets/README.md) · [Inverse matching, 103](../../matching/inverse/README.md) · [Compact equivalence, 72](../../consistency/charge/README.md) · [Insertion theorem, 34](../../boundary/probe/README.md) · [Common spectrum, 14](../../support/triples/README.md) · [Earlier marked test, 94](../../population/scalar/README.md)

**Theorem.** Use all admissible independent populations at $\kappa=7/172$, with arbitrary dependence among parameters of one draw. The following statements are equivalent.

1. The physical minimum is $47/2752$, attained only by W and the demicube up to unitary.
2. There exists a symmetric polynomial B of finite degree in the two compact matrices augmented by their nonnegative determinant roots, and a constant $c>0$, such that
$$ B\le K-cD,\qquad \iint B\,d\nu\,d\nu\ge0\quad\text{for every compact probability }\nu. \tag{1} $$
Here K is the compact **excess** and D the explicit distance polynomial of [107](../jets/README.md). One may require rational coefficients and common unitary invariance.
3. At some finite level the inverse tests of §3 below all pass.

This gives a **single one-sided, finite-rank** target. It needs no supplementary marked atom, lower limit at infinite order, preassigned separation between price and zero, or global positive semidefiniteness. It neither gives the first passing degree nor certifies that any degree passes. The equivalence concerns uniqueness as well as the sign.

## 1. Constructing the lower sequence

Use the data of 107. Pick a rational polynomial $U_n$ of the four characteristic coefficients with
$$ 0\le U_n-C\le 1/(4n^3),\qquad n=1,2,\ldots . $$
This prescription can be made algorithmic without knowing the minimum. Enumerate polynomials in increasing degree and coefficient height combined, breaking ties lexicographically. Use real quantifier elimination on the compact domain with four complex roots, their moduli and the coefficient identities including all multiplicities. A suitable polynomial exists by polynomial density on the compact coefficient image, continuity of root multisets and an upward rational shift. No eigenvalue ordering, simple-root hypothesis or numerical root oracle is needed.

With $m_n=1-(1-D)^n$ put
$$
 P_n=P_0+m_n(U_n-P_0)-D/n,\qquad B_n=P_n-.94t_z^2t_w^2 .
$$
Writing $G_*=C-P_0\ge D$ one has
$$
 C-P_n=(1-D)^nG_*+D/n-m_n(U_n-C).
$$
Since $0\le m_n\le nD$, the following bounds hold pointwise:
$$
 P_n\ge P_0-D,\quad C-P_n\ge3D/(4n),\quad
 P_{n+1}-P_n\ge D/[n(n+1)]-D/(4n^2)\ge D/(4n^2).
$$
Also $P_n\to C$ uniformly by monotonicity and compactness, since $G_*=0$ at every node. For any n a certified uniform bound is the maximum of the displayed error by real algebraic optimization. These are existence and termination results, with no claim of practical complexity for this enumeration.

## 2. Why finite termination survives both zeroes

At $E_{\nu^2}D=0$ the support square maps into the six nodes by continuity. In particular every point has $b_z=0$ and $t_z^2=1/3$ or $2/7$. Both marks must agree across the entire support. The equation defining b gives a common balanced spectrum with a traceless involution. Thus the common-spectrum theorem 14 gives nonnegative excess, with equality only at the corresponding model. This proves statement 2 implies statement 1, using 72 for physical equality.

Assume now the two-orbit conjecture and suppose infinitely many levels fail for some laws $\nu_n$. Take a weakly converging subsequence at strictly increasing levels. Uniform convergence gives a limiting minimizer, say a fixed model P after conjugation. A negative law near P cannot evade the local comparison by a small amount of arbitrarily bad spectral mass, as follows.

Fix disjoint open balls around the model points with radius small enough for 107 (2) after trace normalization and alignment. This is possible since all reference traces are positive and the alignment of nearby tuples converges to the reference alignment up to the pointwise stabilizer. The mass f outside tends to zero, and the conditional law $\rho$ inside tends weakly to P. The trace-four shape probability within the balls is proportional to $t_z^2\,d\rho$ and its label probabilities converge to the uniform ones. Thus
$$ E_{\rho^2}B_n\ge0 $$
by 107, multiplying the shape excess by $(E_\rho t^2)^2$.

On the closed complement the potential $K(y,P)$ has a strictly positive minimum by 34. In detail, in compact units it is at least $\min_i\|y-t_y X_i\|^2/(200\ell)$, with the trace-four reference shapes $X_i$. The inequality extends to traceless y by continuity, increasing a positive eigenvalue and renormalizing. A zero distance forces the corresponding compact model point. Uniform continuity on the compact square gives uniform convergence of $K(y,\rho)$ to $K(y,P)$ by a finite net in y. Since $B_n\to K$ uniformly, $B_n(y,\rho)\ge\gamma>0$ off the balls for all large n. All $B_n$ are bounded below by a common $-M$. Consequently the alleged negative price is at least
$$ 2f(1-f)\gamma-Mf^2\ge0 $$
eventually, a contradiction. This proves statement 1 implies statement 2 and even that every sufficiently late $B_n$ works. The proof gives no explicit threshold.

A useful sign reformulation is
$$
 \Lambda=\inf_{E D>0}\frac{E K}{E D}
$$
using iid laws. It is positive exactly in the two-orbit case by (1). It is negative exactly for a cheaper population, since a negative numerator forces a positive denominator. The zero case means an additional equality law by compact attainment and the two implications. The sign of this scalar remains to be decided.

## 3. A bounded inverse and matching test at each degree

At level n let $d=96n+\max(96,4\deg U_n)$ and $r=\binom{17+d}{17}$. The augmented argument uses sixteen real entries and one determinant root. Thus every matrix of $B_n$ has rank at most r by its monomial expansion. One may instead use any verified bound on coefficient rank. For trial (1) with a different B of per-argument degree d use the same formula. This last version permits a direct search over coefficients at fixed degree, without computing $U_n$.

On each list of **at most r** compact points let A be the value matrix of the proposed B. Require
$$
 \exists\,V,\qquad \operatorname{tr}V=1,\qquad
 (V^\top A+AV)/2\ge0\quad\text{entrywise}. \tag{2}
$$
The constraint is linear for a fixed list. Universal list tests plus (1)'s pointwise inequality are finite sentences of real algebra at bounded degree. With unknown coefficients allow real numbers. Existence in some degree is equivalent to existence of a rational certificate in some degree by §§1–2.

Here is why no larger list can defeat a passing level. By continuity any strict defeat has a finite inclusion-minimal defeating list. [91](../../population/correspondence/README.md) applies to every real symmetric table. Its proof uses the interior minimum over weights and extension of rays to the boundary, giving invertibility, positive semidefinite proper principal blocks and $R=-A^{-1}\ge0$ entrywise. Invertibility forces the list size m to be at most r. Pairing (2) with R gives $-1\ge0$. Conversely by [103](../../matching/inverse/README.md) failure of (2) supplies such an R by cone separation and the probability
$$ s=1/\sum R_{ij},\qquad Q=sR,\qquad p=Q\mathbf1,\qquad Ap=-s\mathbf1 . $$
Thus the tests are exact for each polynomial separately.

On a minimal list $Q=pp^\top-sG$ for the centered inverse $G\succeq0$ of 103. For $m\ge3$ the exact random perfect matching construction of 103 applies verbatim, since every off-diagonal is positive. For one or two labels a single random pair with joint law Q and uniform orientation suffices for a matching with random counts. The partner excess is $-ms$ and the iid excess is $-s$. The cut inequalities of 103 apply for $m\ge2$. In particular any proposed minimal failure can be rejected by a violation of
$$
 Q(S,S^c)\ge p(S)(1-p(S))+\frac{s}{\min_{i\in S,j\notin S}(A_{ii}+A_{jj}-2A_{ij})} .
$$
This is a consequence of the inverse equation and minimality. It is useful in relaxing the finite test, and does not replace that equation.

## 4. Returning a failed certificate to actual iid prices

With $E=K-A$ entrywise nonnegative on such a list, the actual independent price relative to target is
$$
 -s+\langle Q,E\rangle+s\operatorname{tr}(GE). \tag{3}
$$
The two repair terms must use the same tables. Equivalently, for any factorization of G as $\sum vv^\top$, the correction is the mean repair on matched partners **minus** $s/2$ times the sum over v of
$\sum_{ij}v_i v_j(E_{ii}+E_{jj}-2E_{ij})$,
since $G\mathbf1=0$. Thus an upper enclosure for the matched repair and a lower enclosure for its centered distance term give a sufficient test for an actual defeat. One can always evaluate $p^\top E p$ directly. A negative value of (3) transfers to the original problem by 72. A negative price for B alone does not.

**Sharp warning.** Restrict to W or D, in trace-four units. The true excess is $d(I-J/N)$ with $(d,N)=(8,10)$ or $(10,16)$. Lower the entire diagonal by $e$ with $0<e\le d/N$. Every proper principal block is PSD, the uniform optimum is $-e/N$ and
$$ Q=J/N^2-\frac{e}{N(d-e)}(I-J/N). $$
At $e=d/N$ every partner is distinct. The matched repair is zero. The entire missing price $e/N$ comes from the centered term, even though the actual iid answer is exactly zero. These perturbed tables deliberately test a lower certificate, with the physical objective unchanged.

The rank cap can be huge. The [ledger](levels.csv) gives the formal costs for the mask alone and tests the pointwise sign budgets. It does not claim an implemented high-degree global solve. [Exchange](../replace/README.md) and [determinant selection](../determinant/README.md) give separate unrestricted necessary conditions with no interpolation constants.

[Arithmetic](check.py) · [Independent reader](replay.py) · [Logs](check.log) · [Replay](replay.log) · [Lean](Levels.lean) · [Dependencies](lean.log). The compactness, rank and equivalence proofs are written mathematics.
