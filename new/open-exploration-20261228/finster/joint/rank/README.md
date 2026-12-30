# 23 · Ten points minimize even the unpenalized action

[Global supporting line](../../residual/README.md) · [Earlier index theorem](../../support/rank/README.md) · [Exact checks](check.py) · [Independent replay](replay.py) · [Lean](Rank.lean) · [Axiom log](lean.log)

**Theorem.** Take any admissible law with at most ten distinct positive-trace shapes after normalization, with arbitrary spectra, relative orientations, traces and probabilities. Then
$$
 \boxed{S\ge 1/80.}
$$
Equality forces the uniform ten words W up to a common unitary. In particular, allowing all spectral splits and arbitrary radius–orientation dependence at this support size still gives W at $\kappa=7/172$. The same conclusion about W holds for each $0\le\kappa\le1/8$ when the **positive index of that price** on the normalized support is at most ten. The positive index counts positive eigenvalues on finite subsets as in [Report 19](../../support/rank/README.md).

Consequently an unrestricted improvement at the lower crossing would need **at least eleven positive directions of the actual price matrix**, even for genuinely split spectra. In fact its unpenalized action matrix must also have at least eleven positive directions. Existence of a better law at larger index remains open.

The proof optimizes **only the weights for the pure action** first. Its constant rows control even very large split eigenvalues. Two scalar inequalities per row then supply a common inequality on the entire support. The earlier all-measures comparison at $1/8$ enters once to make that bound sharp. There is no inference from positivity of a pair kernel off the support.

## 1. Normalization and the diagonal

Work first with physical trace one. Write X for four times the physical operator and $\tau=\operatorname{tr}/4$. For product root moduli with uniform slots write
$$
 s_{ij}=\operatorname{Var}r,\quad t_{ij}=(\operatorname{mean}r)^2,\quad d_{ij}=t_{ij}-s_{ij}.
$$
Use $s,t,d$ for averages under the same independently sampled measure on both arguments. Then $s=64S,t=16T$. The [four-root inequality](../../support/rank/README.md#split-spectra-with-determinant-no-larger-than-the-word-value) gives
$$
 d_{ij}\le g_i g_j+2s_{ij},\qquad g_i=\sqrt{\det X_i}.
$$
Indeed $3\sum r_k^2-(\sum r_k)^2+4\sqrt{\prod r_k}\ge0$ by the simplex argument there, with zero and multiple roots allowed. The geometric mean squared is $g_i g_j$. In particular, defining
$$
 V_i=s_{ii},\quad \delta_i=d_{ii}-g_i^2,\quad
 K_i=V_i-\delta_i/2,\quad G=\sum p_i g_i,
$$
gives
$$
 \sum p_i^2 K_i\le s-d/2+G^2/2 .\tag{1}
$$
This uses the actual diagonal probability $p_i^2$ and products $p_i p_j$ on distinct pairs.

Suppress i. The eigenvalues have the form $1+R\pm\sqrt{x},1-R\pm\sqrt{y}$, where $R=1+h,\ h\ge0,\ 0\le x\le(h+2)^2,\ 0\le y\le h^2$. This parameterization uses the inertia bound and pads each sign group to two with zeros. Put $a=\tau(X^2)-1$. Direct expansion gives
$$\begin{aligned}
 a&=R^2+(x+y)/2,\qquad g^2=((h+2)^2-x)(h^2-y),\\
 V&=4R^2+(2R^2+6R+2)x+(2R^2-6R+2)y+(x-y)^2/4,\\
 \delta&=8R(y-x).
\end{aligned}$$
Set $E=V-4(1+g), b=(h-1)^2+1, L=4+8h+3h^2/2$. The useful inequalities are
$$
 V\ge L,\qquad E\ge0,\qquad 4h E\ge b\delta,\qquad \delta\le8(h+1)h^2. \tag{2}
$$
For the first, the coefficient of y is at least $-5/2$. For the middle two, use
$$
 2h(h(h+2)-g)\ge(h+2)y.
$$
After multiplication by $h+2$, the difference is $(h(h+2)-g)^2+x(h^2-y)$. Substitution gives $4hE\ge8(h+1)b y$. At $h=0$, $g=0$ so the direct lower bound on V suffices.

For $h\ge1/2$ and $\delta>0$ one has the stronger compensation bounds
$$
 VE\ge 2\delta,\qquad V(1+E)\ge 4\delta. \tag{3}
$$
For the first use $V\ge8h,\ b\ge1$. For the second, (2) implies
$$
 \delta(1+2(h+1)hb)\le 8(h+1)h^2(1+E).
$$
It remains to show $L(1+2(h+1)hb)\ge32(h+1)h^2$. Twice the difference equals
$$
 P(h)=6h^6+26h^5-16h^4-68h^3+3h^2+48h+8.
$$
At $h=19z/(16(1+z))$ and $h=(19+z)/16$, multiplying by the sixth powers of the respective denominators gives [strictly positive coefficients](sextic.csv) in ascending order. These two charts with $z\ge0$ cover the entire nonnegative line. The first four [Lean proofs](Rank.lean) include the polynomial and the spectral reductions. The independent [reader](replay.py) reconstructs the cleared sextics by direct evaluation at seven distinct integers per chart.

## 2. The row inequalities

Fix any positive p satisfying $pV\le4/5$. We claim
$$\begin{aligned}
 p(11/10+2g/5)&\le p^2K+2/25,\\
 p(8/5+4g/5)&\le p^2K+4/25. \tag{4}
\end{aligned}$$
These bounds have no determinant cutoff.

If $\delta\le0$ or $h\le1/2$, then $K\ge4(1+g)$. For the latter case with $\delta>0$, use $b\ge2h$ in (2), with $h=0$ impossible. Let $q=1+g$. We have $p\le1/(5q)$. After replacing K by $4q$, the second slack factors as
$$
 (4/5)(1-5qp)(1/5-p).
$$
The first is $(2/25-4p/5)(1-5qp)+p/10$, nonnegative for $p\le1/10$. For $p\ge1/10$ it is $4(p-11/80)^2+7/1600+(2/5)gp(10p-1)$.

It remains to treat $h>1/2,\delta>0$. Here $V\ge8,K\le V$. For either slack $F(p)=p^2K+A-pT$, where $A=2/25$ or $4/25$, put $w=4/(5V)$. Since $p\le w$ and $Kpw\le Vw^2\le2/25$,
$$
 F(p)=(p/w)F(w)+(1-p/w)(A-Kpw)\ge(p/w)F(w).
$$
The two values $V^2 F(w)$ are exactly $(2/25)(V(1+E)-4\delta)$ and $(4/25)(VE-2\delta)$. Apply (3). This proves (4).

## 3. Weight optimization and the global comparison

On a fixed list of at most ten normalized shapes minimize **s** over all probability weights. Compactness gives a minimizer, and remove all zero weights. Suppose $s\le4/5$. First variation now says every used row of s has mean s. Since each pair action is nonnegative, $p_i V_i\le s\le4/5$. By (2),
$$
 4(1+G)\le \sum p_i V_i\le Ns\le 8.
$$
Thus $0\le G\le1$. Sum the two inequalities of (4) separately and take the convex combination with weights $1-G,G$. Using (1) gives
$$
 \boxed{
 s-\tfrac12 d \ \ge\
 \tfrac3{10}+\tfrac2{25}(1+G)(10-N)+\tfrac1{10}G(1-G).
 } \tag{5}
$$
The previously [certified unrestricted comparison](../../residual/README.md) is $3s/2+d/2\ge17/10$. Adding it to (5) yields $s\ge4/5$. At equality, $N=10$ and $d=1$, hence the global comparison is also an equality. Its rigidity theorem forces W. Any original law achieving $s=4/5$ on its list is itself minimizing there, so the same proof applies. Interpolation proves the result up to $\kappa=1/8$, including both endpoint equalities.

The use of pure action in the weight step is essential to this derivation. Stationarity for the supplied positive multiplier alone would give a different diagonal cap. No stationarity condition is imposed on the original measure before the minimization.

## 4. Positive index and arbitrary measures

For fixed $0\le\kappa\le1/8$ write $C=s_{ij}+\beta d_{ij}$, $\beta=4\kappa/(1+4\kappa)$, on normalized shapes. This is proportional to the pair price by a positive constant. Let the supremum of the positive indices of C on finite lists in the support be at most ten. We show that the price still has lower bound $4/5+\beta$ and only W attains it. The argument includes the endpoint $\beta=0$ where a bounded action alone need not control T.

On any finite sublist, take minimizing weights of minimal support. First variation gives constant potential there. Second variation in every zero-sum direction is positive, since a zero quadratic variation would let a weight reach zero at no cost. The minimum is positive by (2) and nonnegativity. Splitting a vector into a multiple of the minimizing probability and a zero-sum vector shows that the submatrix on its support is positive definite. Thus the finite minimum uses at most ten shapes. Sections 1–3 and interpolation prove the bound and uniqueness for that reduced minimum. Moreover **every minimizing law on the finite list** has C positive semidefinite on its used support by the same argument with weak second variation. For a minimizing law already known to have at most ten points, equality was established without any compression.

Every probability on the original support obeys the bound. Truncate to compact balls, approximate the conditional probabilities there by finite ones using continuity, and increase the balls. The retained unnormalized pair costs are multiplied by the square of the retained mass, and the integrand is nonnegative.

For equality let $\mu$ attain the bound. Its potential equals the price almost everywhere and C is positive semidefinite on its support. To see both statements, reweight by $1+\epsilon f$ with bounded real f of mean zero, for both small signs of $\epsilon$. The integrated cost is finite. The first derivative vanishes and the second is nonnegative. For a finite signed combination of atoms in the support, approximate the atoms by normalized restrictions to small balls and subtract total mass times $\mu$. The two variation properties imply the centered kernel is positive semidefinite on every finite subset by continuity. This also proves the claimed positivity of C.

Represent C as the Gram kernel of a continuous vector map $\Phi$ of dimension at most ten, choosing a basis of sections. The potential-equality set has full measure and is dense, so basis sections may be chosen from that set. The coordinate functions are integrable because every corresponding nonnegative section has finite integral. The mean $m=\int\Phi\,d\mu$ satisfies
$$
 \langle\Phi(X),m\rangle=\|m\|^2=4/5+\beta
$$
throughout the support by continuity. Thus the affine dimension is at most nine. The mean is in the relative interior of the convex hull of the image. Indeed it lies in the closed convex hull, and a supporting affine functional vanishing at m must vanish everywhere by continuity and averaging. Relative interiors of a convex set and its closure coincide in finite dimension, as seen by approximating the vertices of a small enclosing simplex.

For each specified support point X, the mean can therefore be represented by a finite combination with positive coefficient at X. Subtract a small mass of $\Phi(X)$ from m and renormalize within that relative interior. On this finite list, maximize the coefficient at X subject to representing m, taking an extreme maximizer. It has at most ten nonzero coefficients, since affine dependence would permit a two-sided variation. The resulting measure is minimizing since it has the same Gram mean. It is a copy of W by the finite theorem. In particular **every** support point has the word spectrum. Fix one such compressed W. Its potential equals the price on the entire support by the unchanged Gram mean. For a balanced probe at the word radius, the variance coefficient in the [block formula](../../structure/shell/README.md) is nonnegative in our range. In detail the W-probe averaged price is
$$
 \beta+\mathbb E (u^2-1)+(1-2\beta)\mathbb E\operatorname{Var}_{\rm blocks}u,\qquad
 u=\max(1,|1+2c|).
$$
For a signed axis i in W the two cosines c are $m_i\pm d_i$; its opposite negates both. The average of $u^2-1$ over opposite signs at an angle c is $2(|c|+c^2)\ge4c^2$. In the six-plane picture write the probe plane as a unit simple bivector $\alpha$ and the star as $e_0\wedge e_i$, $1\le i\le5$. The sum of the five $m_i^2$ is the squared norm of its star component, say a. The sum of the five $d_i^2$ is $3(1-a)$ by counting how many of the five indices avoid a given bivector edge not through zero. Hence the W potential is at least $\beta+4(3-2a)/5\ge\beta+4/5$. Equality requires $a=1$ and every $|m_i|=0$ or 1. This puts the support inside that same W. Sections 1–3 give its weights.

Finally, for a general measure with mean physical trace one, discard the nonpositive traces. Divide positive-trace shapes by their traces and weight by squared trace, as in [Report 15](../../support/mixed/README.md). On truncated measures the bound is multiplied by the square of the resulting total mass. Monotone convergence and the trace constraint make the full factor at least one, with equality requiring trace one almost surely. The support condition here is on the normalized positive-trace shapes.

## 5. A count incorporating spectral splitting

For finite tuples stationary at the actual crossing put $c=\mathbb E C$ and $\beta=7/50$. Write $G=\mathbb E g,\ A=\mathbb E a$ with the same probabilities. For every admissible spectrum
$$
 D=C_{ii}-\beta g^2=V+\beta\delta
 \ge4(1+g)+\frac{1852}{625}(a-1-g). \tag{6}
$$
Here $a-1-g\ge0$ with equality only on balanced spectra. For $c_1=4-2(1-2\beta)^2=1852/625$, subtract $4(1+g)+c_1(a-1-g)$ from D. The result is
$$
 [2R^2+(6-8\beta)R+2-c_1/2]x+[2R^2-(6-8\beta)R+2-c_1/2]y
 +(x-y)^2/4 +(4-c_1)(R^2-1-g).
$$
For $h>0$ use $R^2-1-g\ge (R+1)y/(2h)$ from §1. This makes the y coefficient $2R(h-(1-2\beta))^2/h$, proving (6). At $h=0$ it holds directly. The coefficient is sharp in this pointwise bound by taking $h=1-2\beta$, $x=0$ and $y\downarrow0$.

All cross prices are at least $\beta g_i g_j$ by AM–GM. Consequently $p_i D_i\le c-\beta g_i G$ on every used point. Apply (6) and Jensen to $(1+g)/(c-\beta gG)$, convex on the positive-denominator range, to get
$$
 \boxed{
 N\ge\frac{4(1+G)}{c-\beta G^2}+\frac{1852}{625c}(A-1-G).
 } \tag{7}
$$
This extends the balanced count to all spectra and charges mismatch in the two signed eigenvalue groups. A strict improvement has $c<47/50$ and hence needs at least 17 points if $G\ge3/2$. Compare the [density table](density.csv), with equalities at W and D before rounding up for strict improvement. The finite positive-definite support alternative of [Report 19](../../support/rank/README.md) permits using this test on a finite weight-minimized witness of any strict failure. The proof gives no upper cutoff on N.

## 6. A weighted triple constraint for every spectrum

There is a stronger test for stationary supports with positive semidefinite C. It charges disagreement between rows seen from a third, independently sampled point. No independence is required between an operator's radius, eigenvalue splitting and orientation.

Suppose the normalized law $\mu$ has compact support, constant potential c on that support, and C there is PSD of finite rank r. [Report 19](../../support/rank/README.md#reduction-to-stationary-supports) gives compactness, constant potential and positivity at a minimum on its own closed support, with the rank condition automatic for a finite witness. Define
$$\begin{gathered}
 H_{xy}=C_{xy}-\beta g_xg_y,\qquad h=\beta G,\qquad
 z_x=\int H_{xy}\,d\mu(y)=c-hg_x,\quad B=\int z_x\,d\mu(x)=c-hG,\\
 v=\mathbb E_\mu\frac{(g-G)^2}{z},\qquad
 \Psi=\frac14\mathbb E_{\mu^3}\frac{H_{xy}}{z_u}
 \left(\frac{H_{xu}}{z_x}-\frac{H_{yu}}{z_y}\right)^2 .
\end{gathered}$$
The continuous H is pointwise nonnegative and $H_{xx}=D_x>0$. Thus z has a strictly positive minimum. The three draws $x,y,u$ are iid, including repetitions. Set $\eta=\min(1,\beta c v/B)$ and $\gamma=1/\max(1,\eta(1+\eta))$. Then
$$
 \boxed{
 r\ \ge\ \mathbb E_\mu\frac{D}{z}+2\gamma\Psi
 \ \ge\ \frac{4(1+G)}B+
 \frac{1852}{625}\mathbb E_\mu\frac{a-1-g}{z}
 +\frac{4h(c+h)}{B^2}v+2\gamma\Psi .
 } \tag{8}
$$
In particular $2\gamma\ge1$, and $2\gamma=2$ for common determinant. The second inequality uses (6) and the exact identity
$$
 \frac{1+g}{z}-\frac{1+G}{B}=\frac{c+h}{B^2}(g-G)
 +\frac{h(c+h)}{B^2 z}(g-G)^2 .
$$

For the first inequality, use the averaging operator $P f(x)=\int H_{xy}f(y)\,d\mu(y)/z_x$ solely to evaluate the integrals. It preserves $z\,d\mu/B$ by symmetry and is contractive in its real $L^2$ space by Jensen. Conjugation by $\sqrt{z/B}$ gives the self-adjoint kernel $H_{xy}/\sqrt{z_xz_y}$ on $L^2(\mu)$. This has at most r positive eigenvalues since it is the difference of a rank-r PSD kernel and a rank-one PSD kernel (possibly zero). Indeed, the basis of sections used in §4 gives continuous Gram coordinates. In particular every trace formula below follows by integrating finite sums of products.

The eigenvalues lie in $[-\eta,1]$. To see the improvement over $[-1,1]$, write
$$
 H_{xy}-\frac{z_xz_y}B=C_{xy}-c-\frac{\beta c}B(g_x-G)(g_y-G).
$$
Here $C-c$ is PSD by centering the Gram coordinates. Divide by $\sqrt{z_xz_y}$ and use the operator norm $\beta c v/B$ of the subtracted rank-one term.

For $-\eta\le t\le0$, $q(t)=t+\gamma t^2(1-t)\le0$ because $\gamma\eta(1+\eta)\le1$. On $[0,1]$, $1-q(t)=(1-t)(1-\gamma t^2)\ge0$. In fact $\gamma$ is largest in this family given just the interval, by the constraints at $-\eta$ and approaching 1. Hence
$$
 r\ge\operatorname{tr}q(P)
   =\mathbb E_\mu D/z+\gamma(\operatorname{tr}P^2-\operatorname{tr}P^3).
$$
Expanding the square in $\Psi$ and integrating y in one squared term and x in the other gives exactly $(\operatorname{tr}P^2-\operatorname{tr}P^3)/2$. This proves (8). For example two balanced points in one star with $a=2$, cosine $1/2$ and equal weights have diagonal H entries 8 and cross entry 3. The [exact replay](replay.py) gives $\operatorname{tr}P=16/11$, $\Psi=75/1331$. The additional term is strictly positive.

**Zero charge.** By continuity $\Psi=0$ exactly when every edge $H_{xy}>0$ has identical normalized rows $H_{x\cdot}/z_x=H_{y\cdot}/z_y$ throughout the support. The connected classes of this edge relation are open by positivity on the diagonal and continuity, hence there are finitely many by compactness. Across classes H vanishes. Inside a class J, symmetry and normalization force $H_{xy}=z_x z_y/\int_J z\,d\mu$. This is a PSD block kernel of rank the number of classes, equal to $\mathbb E_\mu D/z$. Therefore if $r=\mathbb E_\mu D/z$, (8) forces zero charge, and g belongs to the span of the class functions $z\,\mathbf1_J$ since adding $\beta gg^\top$ does not increase rank. On each class $g/z$ is constant, so $z=c-\beta Gg$ implies g and z are constant there. The actual C rows coincide within each class. In particular saturation on a **positive definite** finite witness forces H to vanish on every distinct pair. In both W and D this happens and the entire inequality (8) is sharp. At $r=16$, $G\ge3/2$ and $c\le47/50$ the first term alone forces $G=3/2,c=47/50$. The other terms then give constant g and $a=1+g$ everywhere. [Report 14](../../support/triples/README.md) identifies the uniform demicube.

The triple constraint is necessary. Large rank is still allowed and the argument does not determine the unrestricted minimum.

## 7. The full positive-index bound

For an integer $n\ge10$ let $u_n$ be the unique positive root
$$
 3u_n+(n u_n/4-1)^2=17/5 .
$$
If the positive index of the normalized **actual price** at $0\le\beta\le1/3$ is at most n, then
$$
 \boxed{s+\beta d\ \ge\ (1-3\beta)u_n+(17/5)\beta.} \tag{9}
$$
Here and in §4 interpret the left side as $(1-\beta)s+\beta t$ for possibly infinite costs, omitting t at zero multiplier. The bound applies with arbitrary traces under the original trace constraint. It is sharp at ten. At eleven it gives $s>3/4$ for the pure-index hypothesis, and price $>911/1000$ for the crossing-index hypothesis. The [table](indices.csv) gives certified rational brackets for indices 10 through 100. The pure bound scales as $4(1+\sqrt{17/5})/n$ asymptotically. A strict improvement to the lower bound above ten follows below. The sharp values there are open.

**Proof.** Write $u=u_n,\ M=nu/4-1$. The quadratic has negative constant and its signs at $8/n,4/5$ are nonpositive and nonnegative respectively. Thus $8/n\le u\le4/5$ and $M\ge1$. Again take the pure action minimum on at most n specified normalized shapes. If $s\le u$, the rows now give $p_iV_i\le u$ and $G\le M$. In (4) substitute $(4/5)p_i/u$ for p and multiply by $(5u/4)^2$. Summing and bounding the number of terms by n gives
$$
 L_0=u(7/8-M/2+G/2)\le\sum p_i^2 K_i,\qquad
 L_1=u(1-M+G)\le\sum p_i^2 K_i .
$$
The interpolation is exact,
$$
 (M-G)L_0+G L_1-MG^2/2
 =M(u-M^2/2)+(M-G)[M^2-u(M+1/4)+G(M-u)]/2 .
$$
The last term is nonnegative since $M\ge1$ and $u\le4/5$. From (1) we get $s-d/2\ge u-M^2/2$. Adding the global comparison gives $(5/2)s\ge 17/10+u-M^2/2=(5/2)u$. Thus the pure bound holds on every list of length at most n. Interpolation with the same global comparison gives (9) on these lists. The finite-support minimization at the desired price, compact truncation and trace reduction in §4 give (9) with the index hypothesis. This proof of the bound only needs finite minimization before passage to arbitrary measures.

An explicit **strict** correction is available when $n>10$ and $\beta<1/3$. In the pure bound above replace the global line by [Report 13](../../structure/bridge/README.md) at $\kappa'=1/8-2^{-39}$. After division by $8\kappa'$ this reads
$$
 (3/2+\epsilon)s+d/2\ge17/10+(4/5)\epsilon,\qquad
 \epsilon=1/(2^{36}-1).
$$
To obtain the quantitative gain one must still ensure the diagonal cap. A way to do so is to take a new $u$ solving
$$
 3u+(nu/4-1)^2=17/5+2\epsilon(4/5-u).
$$
Again the unique positive root lies in $[8/n,4/5]$, and it strictly exceeds $u_n$ if $n>10$. The entire derivation through $s-d/2\ge u-M^2/2$ is unchanged. Adding the shifted global line now gives $(5/2+\epsilon)s\ge(5/2+\epsilon)u$. Thus (9) holds with this larger u by interpolation using the original unshifted global line. The linked rational table and the Lean interpolation use the simpler unshifted formula.

## Reproduction

Run from this directory with Python 3, SymPy, and Lean 4.36.0 with matching Mathlib.

    python3 -B check.py
    python3 -B replay.py
    lean -j1 Rank.lean

[Direct checks](check.log) · [Independent interpolation](replay.log) · [Axioms](lean.log). The ten Lean declarations prove scalar inequalities including both individual row bounds, the summed contradiction, the two sides of the cubic bound at $\gamma=1/2$ and the interpolation for general index. The independent reader uses only standard-library rational arithmetic. Weight optimization, measure arguments, the operator argument and use of the earlier certified global theorem are written proof steps. No new axioms are used.
