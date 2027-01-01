# 129 · A three-dimensional exclusion and the four-versus-five angular barrier

[Crossing normalization, 72](../../consistency/charge/README.md) · [Previous rank test, 46 §4](../../cross/attack/README.md) · [Pairing, 25](../../joint/tube/README.md) · [Conditional cubic, 122](../../closure20/lower/README.md) · [Partner systems, 114](../../partners/cavity/README.md)

**Theorem.** At $7/172$, every possible cheaper iid law must have traceless directions at mean square distance **greater than $1/110$ from every real three-dimensional subspace**, under the weighting below. This includes all spectral splits, sign biases, radii and orientation dependence. The earlier unconditional cutoff on ordinary effective rank was $9/4$. The new cutoff $31/10$ uses a different, matrix-valued radial weighting, with an explicit extra charge from the sharp cubic. In particular even without reversal symmetry, no three-dimensional traceless support survives.

The proof is a uniform lower bound for all populations. The last section gives an exact obstruction to extending this particular trace-based proof to dimension four. It involves a four-site law with no five-site extension. It is not an iid winner.

## 1. A paired-root bound with a middle branch

Use compact z of 72, Hermitian four by four, $\tau=\operatorname{tr}/4$, $\tau z^2=1$, $t=\tau z\ge0$, at most two eigenvalues of either strict sign. Write
$$
 z=tI+bU,\quad b=\sqrt{1-t^2},\quad x=t/b\in[0,1],\qquad \tau U=0,\quad\tau U^2=1 .
$$
The range follows by Cauchy on at most two positive slots. A second point has coordinates $t',b',V,y$. Put $m=\tau(UV)$, $h=m+xy$, $q=1-(x^2+y^2)/2$. Let $M,V_0$ be the mean and variance over the four eigenvalue moduli of $(xI+U)(yI+V)$, with algebraic multiplicities. The compact excess is
$$
 K(z,z')/(bb')^2=.14M^2+.86V_0-.94 x^2 y^2,\qquad M\ge |h|.
$$

Pair the four moduli by the [product lemma](../../geometry/README.md#products-in-indefinite-signature) and let their two geometric means be $P\ge Q$. Then
$$
 c=(P+Q)/2\le\sqrt{(1-x^2)(1-y^2)}\le q.
$$
Indeed in the positive and negative magnitude slots $a_1\ge a_2$, $d_1\ge d_2$ of $xI+U$ put $r_i=a_i d_i$. The pairing gives $P^2\le r_1 r'_1$ and $P^2 Q^2=r_1 r'_1 r_2 r'_2$. Thus $P+Q\le\sqrt{r_1 r'_1}+\sqrt{r_2 r'_2}$ by monotonicity at fixed product, also when zero. In the slot parametrization $a_i=x+R\pm p$, $d_i=R-x\pm s$, one has $R^2+(p^2+s^2)/2=1$. Hence $(r_1+r_2)/2=1-x^2-(p-s)^2/2$. Apply Cauchy. All arguments permit zero and multiple roots.

Put $d=(P-Q)/2$ and let the two arithmetic means be $M+u,M-u$ in that order. Then
$$
 V_0=M^2+2u^2-c^2-d^2,\quad 0\le d\le c\le M,\quad |u-d|\le M-c .
$$
Minimize by replacing $u^2$ by $[d-M+c]_+^2$. The maximum of $d^2-2[d-M+c]_+^2$ on $[0,c]$ is at $\min(c,2(M-c))$. This gives
$$
 V_0\ge
 \begin{cases}
 M^2-2c^2 &0\le c\le M/2,\\
 M^2-2c^2+2(2c-M)^2&M/2\le c\le 2M/3,\\
 (M-c)(3c-M)&2M/3\le c\le M .
 \end{cases}
$$
This scalar minimum is attained for the stated paired means constraint by using arithmetic and geometric means as above. Matrix attainability is a separate matter. The bound is nonincreasing in c and nondecreasing in M by differentiation on each piece. Extend by zero for $c\ge M$. Substitute $M=|h|, c=q$. In particular
$$
 V_0\ge B=\max\{0,(h-q)(3q-h),(-h-q)(3q+h),h^2-2q^2\}. \tag{1}
$$
In the middle piece the excess over the positive-sign quadratic at $|h|$ is $(2|h|-3q)^2$. At the outer pieces the same comparisons follow by $|h|\ge2q$ or $q\le|h|\le1.5q$. The earlier $\tfrac12(h^2-q^2)$ is also dominated by the unrelaxed three-piece bound. This last comparison is for the same q.

## 2. One cubic certificate, no sign assumption

Use $v(x)=(1,2x-1,(2x-1)^2,(2x-1)^3)^T$ and the four [integer Gram matrices](gram.json) divided by $10^6$, denoted $G_j$. Write $f_j(x)=G_j^{1/2}v(x)$ and $P_j=f_j(x)\cdot f_j(y)$. For the entire closed cube $0\le x,y\le1$, $-1\le m\le1$, the checked inequality is
$$
 .14h^2+.86 B-.94x^2y^2>
 .001+P_0+P_1 m+P_2(m^2-10/31)+P_3(m^3-3m/17). \tag{2}
$$
All four matrices are positive definite and $P_2(x,x)<121/100$. For (2), [check.py](check.py) uses $m=2t_0-1$ and forms the four lower polynomials using the respective entries of the maximum in (1). [cells.csv](cells.csv) splits in the cyclic order $x,y,t_0$ at dyadic midpoints with 0 left and 1 right. Weight the second indicated entry by part256/256, the first by the complement, starting at index zero. The test uses the convex combination as a lower bound. All **83,300** coefficients over 833 leaves of multidegree $(4,4,3)$ are positive. [replay.py](replay.py) obtains the global coefficients by independent interpolation, checks the ordered dyadic partition and homogenizes separately at each leaf. For an interval $[p/N,(p+1)/N]$ substitute $(p+(p+1)Z)/(N(1+Z))$ and multiply by $N^d(1+Z)^d$ in degree d. Positive coefficients certify even the endpoints. Both readers separately bound the single-variable weight polynomial. Floating optimization was used only to find the four matrices.

For any finite nonzero nonnegative law $\lambda$ in compact coordinates write $A=\int b^2 d\lambda$, $d\nu=b^2d\lambda/A$. Equivalently on trace-four shapes $X=I+\sqrt a\,U$ with probability $\mu$ use $A=E_\mu a$, $x=1/\sqrt a$, $d\nu=a\,d\mu/A$, replacing the compact excess below by $L-.94$. This follows by homogeneity, taking $d\lambda=(1+a)d\mu$ as in 72. The positive-trace reduction and truncation there apply. Define under $\nu$
$$
 T_j=E[f_j(x)\otimes U^{\otimes j}],\qquad r=E f_2(x).
$$
For each component $l$ of $f_3$ put $u_l=E|f_{3,l}|$, $c_l=\|E[f_{3,l}U]\|^2/u_l^2$, omitting zero weights. With $F_1$ the sharp unit sphere cubic of [122 §4](../../closure20/lower/README.md), define
$$
 J=\sum_l u_l^2\big[F_1(c_l)-3c_l/17\big]\ge0.
$$
The sign inside a radial component can change. Weight $\nu$ by its absolute value and reverse U at its negative sites for this auxiliary sphere calculation. This yields the same signed first and third tensors, after multiplying by $u_l$. It requires no reversal of the physical spectrum. By 122 the average of $P_3(m^3-3m/17)$ is at least J. This holds in every orthogonal coordinate system of the four radial features, so we may also take the supremum of J over those rotations.

The simultaneous projection [128 §1](../moment/README.md) improves this substitution. For a chosen radial component use the signed moments $m_l=E[f_{3,l}U]$ and $d_l=E[f_{3,l}(U^3-U)_0/2]$, with the scalar part removed. The same cubic contribution is at least
$$
 \tfrac3{14}\|m_l-d_l/2\|^2+\|d_l\|^2/4-\tfrac3{17}\|m_l\|^2 .
$$
Take the maximum of this and its corresponding summand in J **before** summing, since each prices the same tensor. For balanced spectra the new term reduces to $9\|m_l\|^2/238$.

Independence turns the remaining products into norms. Thus
$$
 \boxed{\frac{I(\lambda)}{A^2}>.001+\|T_0\|^2+\|T_1\|^2+J+\|T_2\|^2-\frac{10}{31}\|r\|^2.} \tag{3}
$$
The denominator of $\|r\|^2/\|T_2\|^2$ is positive since contraction of $T_2$ recovers r and $G_2$ is invertible. This effective rank is at most the dimension of the real linear span of U by trace Cauchy in each component. Hence a nonpositive law must exceed $31/10$, with the quantitative improvement in (3). At a single shell the reserve when that span has dimension at most three includes $P_2(x,x)/93$ in addition to $.001+P_0(x,x)$.

More generally take any rank-three real orthogonal projection on the 15 traceless coordinates. Write $D(U)$ for the squared distance to its range and $e=E[f_2 D]$. Separate trace Cauchy on its range and complement yields
$$
 \|T_2\|^2-\tfrac{10}{31}\|r\|^2
 \ge \tfrac13\|r-e\|^2+\tfrac1{12}\|e\|^2-\tfrac{10}{31}\|r\|^2
 =\tfrac1{93}\|r-31e\|^2-\tfrac{119}{12}\|e\|^2.
$$
Since $\|e\|\le1.1 E D$, $E D\le 1/110$ suffices for $I(\lambda)> A^2/120000$. This proves the stated exclusion. In particular the bottom twelve eigenvalues of $E[U\otimes U]$ must sum to more than $1/110$ for any contender.

## 3. Direct use in the inverse and pivot systems

Write $B(\lambda)$ for the full right side of (3) multiplied by $A^2$. On a least strict defeat use every [114](../../partners/cavity/README.md) inverse probability $\rho$ with $K\rho=-a_0 e_i$, $b_0=\rho_i$, $h_i=K_{ii}>0$. Then
$$
 B(\rho+l\delta_i)<-a_0 b_0-2a_0l+h_i l^2\qquad(l\ge0).
$$
At $l=a_0/h_i$ even a zero inverse diagonal forces strict additional weighted dispersion. On the 44-shape test with retained law q and upper bound u in 114 (4), replace the initial $-a_0 b_0$ by u and $\rho$ by q. On the 41-shape pivot test $B(q)<c+r_{16}^2/10$ in the notation of 117. All of these are necessary tests for the actual data. None uses the selected matching as an independent pair law.

## 4. Why an extension to dimension four needs another input

Set $a=3$. On a four-dimensional traceless sphere consider the following [angular test](witness.csv) on ordered pairs.

| m | mass | lower price from (1) | balanced price in a Clifford star |
|---|---:|---:|---:|
| $-2/3$ | $17/60$ | $7/50$ | $14/25$ |
| $-1/6$ | $4/21$ | $7/200$ | $14/25$ |
| $1/3$ | $11/24$ | $14/25$ | $14/25$ |
| 1 | $19/280$ | $228/25$ | $314/25$ |

The physical-scale convention here is L, multiplying (2) by $a^2$ before subtracting the target. The first price averages to **6453/7000**, below $.94$, even with the full three-piece minimum. The second averages to **481/350**. The first is a lower estimate, not a realizable claim about product spectra.

The first three m moments are $0,1/4,0$, identical to independent uniform draws on eight signed orthogonal directions. Every cubic correction nonnegative on genuine iid angular laws integrates nonnegatively. Further, every continuous rotation-invariant PSD kernel on the three-sphere averages nonnegatively, by the spherical expansion of [122 §2](../../closure20/lower/README.md). Indeed the normalized zonal polynomials here are Chebyshev $U_n(m)/(n+1)$. [Exact averages](harmonics.csv) are nonnegative through degree 20. On the three interior cosines the absolute value is at most $3/(2(n+1))$ by the sine formula, so the diagonal mass dominates for all $n\ge20$. Consequently **no combination** of those corrections can prove the target from this scalar floor in four dimensions.

Even four exchangeable slots pass. On the six edges in lexicographic order put the following numerators of cosines over 6. Use the given mixture numerators over 2660 and permute the four slots uniformly.

| Six entries | Numerator |
|---|---:|
| $-4,-4,2,6,-4,-4$ |645|
| $-4,-1,-1,-1,-1,-1$ |608|
| $-4,2,2,2,2,2$ |1334|
| $6,6,6,6,6,6$ |73|

The four unit-diagonal Gram matrices are PSD and the resulting pair law is exactly the displayed one. Realize the vectors in a four-space of a Clifford star. For five distinct vectors the Gram matrix multiplied by six would equal $I-\mathbf1\mathbf1^T$ modulo 3. Its determinant modulo 3 is $1-5\ne0$, impossible in dimension four. Thus a five-slot law must have a repeated pair almost surely. Its equality probability on distinct slots would be at least $1/10>19/280$, a contradiction. This gives the exact four-versus-five threshold. The obstacle applies only to the proposed proof method. The crossing over arbitrary iid measures remains unresolved.

[Five formal scalar lemmas](IID.lean) · [Lean output](lean.log) · [Primary output](check.log) · [Second output](replay.log) · [Radial controls](ribbon.csv). In the ribbon the first two prices extend the fictitious angular test, and the third is the true iid orthoplex. All three and the target are divided by $a^2$. The $x=0$ row is the compact limit. Run both Python scripts from this directory with assertions enabled, NumPy and SymPy.
