# 232 · A fixed finite core and the exact simultaneous response of its complement

[Compact cone 72](../../consistency/charge/README.md) · [Positive index 26](../../joint/cutoff/README.md) · [Mixed moments 35](../../boundary/coupling/README.md) · [Support response 222](../../packet32/response/README.md) · [Row obstruction 227](../../exterior33/extend/README.md) · [New reserve 228](../reserve/README.md) · [Compression 117](../../partners/reduce/README.md)

The uncontrolled support size at the crossing can be confined to a class of spectra whose **own action is uniformly too high**. Every interaction with the finite part is tested against one common population on this class. The correct image of its row map uses normalization by its own quadratic cost. This gives a relative finite approximation to the whole convex image, even when its support function vanishes. We do not establish all the required inclusions.

## 1. A quantitative split for the entire problem

Use 72's compact space $\tau(z^2)=1,\ \tau z\ge0$ with its inertia restriction, and
$$
 K(z,w)=C(z,w)-.94(\tau z)^2(\tau w)^2,\quad I(Q)=K(Q,Q).
$$
Pad the positive and negative magnitudes into two slots each. Write a for the smaller positive magnitude and b for the larger negative magnitude. Use two closed sets
$$
 A=\{20(a-b)\ge a+b\},\qquad B=\{20(a-b)\le a+b\}.
$$
A shape on the boundary may be assigned to either side. Both models are strictly inside A. Every point of A has strictly positive trace, by comparing the two groups. Unit rank lies on both sides.

**Uniform tail floor.** Every positive-trace probability on B, in trace-four units, satisfies
$$
 L>.944+E U\tag{1}
$$
for the reserve of 228. On compact B, including zero trace, every probability therefore has
$$
 I(Q)\ge m=7/188800 .
$$
Indeed $E C\ge .944(E(\tau z)^2)^2$ by tilting and keeping the positive-trace pairs. Also $EC\ge 7/800$ by 72, since the real second moment on a unit sphere in dimension sixteen has squared norm at least $1/16$. Thus $I\ge EC/236$. The number $m$ is uniform across singularity, arbitrary spectral splitting and orientation dependence.

**Core count.** Any list in A on which K is positive definite has fewer than
$$
 H=100\cdot1600^4=655\,360\,000\,000\,000
$$
points. Use the caps of 26 with gap ratio at least $1/20$, giving volume at least $((1-\sqrt{399/400})/2)^4>1600^{-4}$. The count applies since a common patch supports at most 100 positive directions of C and K subtracts one square. For rank-one sites choose a positive plane containing the line, obtain nonnegative real products on the patch by taking a limit with a small second positive eigenvalue, and use the same cap. At a rank-one site a positive-plane choice need not be continuous. Use the measurable family of incident sites for each reference plane and the averaging argument of §3.

## 2. Directed proof of the tail floor

Use the [35 §3 variables](../../boundary/coupling/README.md) on trace-four shapes. In this section a denotes squared traceless radius. With $t=(p+q)/2,\ s=(p-q)/2,\ j=\min(1,t^2),\ g=\sqrt{\det X},\ u=a-1-g-2j$, one has $u\ge0$. The new constraint on B is
$$
 j\ge \left[1-\sqrt{\frac{g+u+\sqrt{u(u+2g)}}{399}}\right]_+^2. \tag{2}
$$
Indeed for $t<1$ put $x=R-s,\ y=R+s$. The two nonnegative quantities $x^2-(1-t)^2$ and $y^2-(1+t)^2$ have product $g^2$ by direct expansion and sum $2(g+u)$. The first is at least $399(1-t)^2$ by $20(1-t)\le x$. It is at most the larger quadratic root, proving (2). For $t\ge1$ this is automatic.

Use the proof of 35 with $F-U$ in place of F by 228. In particular for $G=Eg$ and nonnegative local multipliers $\rho,v$ with $20D\rho^2+v^2\le1$,
$$
 L-EU\ge E\big[ .14G^2-X^2-62.5Y^2+P(g-G)+2X\rho H_3+2Yv(a+5)
             -G(400g^2\rho^2+.4gv^2)\big].
$$
Here $H_3=\operatorname{tr}(\mathrm{Sym}^3 X_{\rm shape})$ and $D=24(1+a)+(29/2)\sqrt{e_2(X_{\rm shape}^2)}$. The common X,Y,P are scalar tangents and price shifts interpolated on [ten G intervals](supports.csv). The bound uses independent draws and the same G on every stratum. For $G\ge3$ take the determinant floor. For $G\le3$ use $.075\le P\le.368$, $0<X\le1$ and $.02\le Y\le.1$. At $g\ge64$ set both local multipliers zero for lower bound $.075\cdot61-1-.625$. At $g\le64,u\ge1024$ use $\rho=0,v=1/4$ for bound $2\cdot1024\cdot.02/4-1.2\cdot64/16-1-.625-1.104$. Both exceed .944.

On $[0,64]\times[0,1]\times[0,1024]$ in $(g,j,u)$ apply (2) **before each bisection and again at the leaf**, using the upper g,u endpoints in the right side and each root rounded up to the next millionth, including at exact grid values. The two nested roots have positive coefficients in the subtracted term. Thus the trimming can only remove impossible points. The upper endpoint of j is left unchanged. Digits 0/1, 2/3, 4/5, 6/7 bisect the current g,j,u or G interval. Both halves are closed.

After clipping, the local formula is exactly [35 §3](../../boundary/coupling/README.md). With the leaf's positive Q and b set $M=ju+(u-2j)_+^2/8$,
$$
 \hat H=32+12g+32j+12u-2(QM+(u+2g)/Q),\quad
 \hat D=24(1+a)+29(4a^2+104a+164+2g^2-8\hat H+b^2)/(4b).
$$
Use multilinear interpolation of the eight vertex lower bounds on $H_3$ and upper bounds on D by separate concavity and convexity. The interpolated $\rho_i=R_*(3-\hat D_i/D_0)/2$ is feasible since every $\rho_i\ge0$ and $20D_0R_*^2+v^2\le1$. Polarize products over two independent vertex draws, using Jensen on $(g\rho)^2$ with symmetrized products before squaring, and polarize the global quadratic over two G endpoints. Each [leaf](ledger.csv) has 36 times 3 tests against .944. [Direct FLINT replay](check.py) and [independent midpoint replay](replay.py) give identical exact minima on 922 leaves, 99,576 inequalities, no open domain, minimum slack greater than $0.000001563773$. These readers adapt the respective 35 readers. The optional floating proposals are unnecessary for checking. The uniform surplus passes to arbitrary measures by bounded exhaustion as in 228.

## 3. Exact reduction and the row body

First test actual probabilities on at most H sites of A. A negative minimum on A has a finite strict trial by continuity. Take a least-size strict trial in A. By [91](../../population/correspondence/README.md) its K matrix is invertible with only one negative eigenvalue and every proper principal submatrix PSD. Its inverse is nonpositive with strictly negative off-diagonals. Deleting any two sites leaves a positive definite matrix, since a null vector on a sublist missing two sites would remain null after adjoining either one by PSD and thus be a full null vector. Thus the size is at most the cap bound of §1 plus two. This is below H even with integer rounding because $(1-\sqrt{1-x})/2\ge x/4+x^2/16$ at $x=1/400$, giving the stronger factor $(1+1/1600)^4$ in the cap volume.

If A is nonnegative but has an additional zero law, K is PSD on its support by second variation. Among probabilities there with zero Gram mean take an extreme one. To see it is finite, fix a reference plane and restrict to its measurable incidence set. Any 102 disjoint positive pieces there admit a nonzero signed variation preserving the 100 symmetric-square means and the mass. This variation has nonpositive K square on the patch and hence zero Gram mean, violating extremality. Thus each restriction has at most 101 atoms. Fubini with the uniform positive volume bound kills any diffuse part and bounds the total atom count. With finiteness proved, only one independent null direction can remain by extremality. Deleting one positive-weight point gives a positive definite matrix, hence size at most H by the same strengthened cap bound. If every extreme zero is a model, every zero is a model. Indeed one such model supported there forces the entire original support into it by strict insertion [34](../../boundary/probe/README.md) and PSD. The compact convex sets used here are weakly closed by continuity. Sign-plane choices can use a fixed measurable spectral basis with deterministic null completion.

Assume now that A passed this finite test with just W and D as zeros. For any probability Q on B define
$$
 F(Q)=\max_{\alpha\ge0\text{ on }A}\{-2K(\alpha,Q)-I(\alpha)\}.
$$
The maximizing masses are uniformly bounded in Q. Otherwise normalized core measures converge along a subsequence to a zero model, by nonnegative core square and bounded cross price. Each model has strictly positive compact cross excess against all of B by [34](../../boundary/probe/README.md), including at trace zero by continuity of its squared-distance bound. Compactness gives a contradiction to a nonnegative benefit. The maximum is attained and continuous.

For a maximizing response the total potential of $\alpha+Q$ is zero on the response support and K is PSD there, by local two-sided variations. As in [222 §2](../../packet32/response/README.md), take an extreme response preserving the K potential on that support. A variation of zero Gram mean does not change the benefit by the zero total row property. The patch argument now uses 101 pieces and **no** mass constraint. Hence the response can be chosen finite with positive definite table and fewer than H sites, by eliminating any null variation. Call any such nonempty candidate list X and put $D=K_{XX}$. Its entire row vector is $w_X(Q)=-K(X,Q)$.

Define two convex sets, with componentwise vector inequalities, by
$$
 \mathcal R_X=\operatorname{conv}\{ w_X(Q)/\sqrt{I(Q)}: Q\in\mathcal P(B)\},\qquad
 \mathcal E_X=\{v:p^\top v\le\sqrt{p^\top Dp}\text{ for all }p\ge0\}.
$$
The first is compact and the second closed with zero in its interior. Equivalently $\mathcal E_X=D^{1/2}\mathbb B_2-\mathbb R_+^{|X|}$ by separation. Unlike a Cartesian product of individual intervals, the first set has a **single** normalizing price for all the requested rows. Its convexification changes no linear test.

**Criterion.** The unrestricted optimality inequality with equality only at W and D holds iff the core test passes and $\mathcal R_X\subset\operatorname{int}\mathcal E_X$ for every indicated positive definite list X. Once the core test passes, define
$$
 R=\max_{Q\in\mathcal P(B)} F(Q)/I(Q).
$$
The three cases $R<1,R=1,R>1$ mean exactly the full conjecture, an additional equality with no strict defeat, and a strict defeat. With equality allowed in the inclusions one tests just the inequality under the same core premise.

Indeed for fixed p and Q the optimal nonnegative multiple of p gives benefit $[p^\top w_X(Q)]_+^2/(p^\top D p)$. Conversely the attained response is on a positive definite list, with coefficients $D^{-1}w_X(Q)>0$ unless it is empty. This also proves that pointwise **strict** inclusions suffice even though the collection of positive definite lists is open. A violating normalized row always uses the masses of one response against one actual population. A total measure of positive B mass can be scaled to B mass one and assigned to the two parts, so the sign follows by minimizing $I(Q)-F(Q)$. At a new zero, the B component precludes a model. Return to physical units by 72. The earlier ten-word budget theorem does not depend on the result of this test.

## 4. Uniform multiplicative certificates

Let $R_N$ and $\mathcal R_{X,N}$ restrict Q to at most N sites, and include zero in both row hulls in this paragraph. For $D_N=2.72/N$, also allowing $D_N=\min(2.72/N,2080/N^{5/4})$ once $N\ge1854$, one has
$$
 \mathcal R_{X,N}\subseteq\mathcal R_X\subseteq
 \sqrt{1+D_N/m}\ \mathcal R_{X,N},\qquad
 R_N\le R\le(1+D_N/m) R_N. \tag{3}
$$
For the empirical bound write the mean row vector of N independent samples before normalization. It has expectation $w_X(Q)$ and its expected squared normalizer is $(1-1/N)I(Q)+E K(y,y)/N\le I(Q)+2.72/N$. Thus its mean unnormalized vector belongs to the finite hull scaled by the expected normalizer. Cauchy gives the claimed dilation. For the faster bound fix **any signed linear functional** of the vector, preserve that scalar exactly by [117](../../partners/reduce/README.md) and pay only the increase of I. Apply convex separation. The scalar bound follows by squaring the positive support functions. Thus even a direction with support zero has no additive ambiguity.

In particular, after the core test, the full conjecture is equivalent to
$$
 \exists N:\quad (1+D_N/m) R_N<1 .
$$
If $R_N>1$, the maximizing core response and the actual finite tail normalized together witness strict failure. If no such violation occurs and no level passes the strict test, (3) forces the additional-equality case. A single inconclusive finite level makes neither decision. All finite tests are real-algebraic by encoding the roots with multiplicity as in 72 and clearing positive denominators. Testing all spectra at the displayed cap bound is far beyond a feasible enumeration. The uniform factor at $N=10^8$ is at most $1.000734$ already by empirical sampling. This is a **relative response** bound, independent of the tiny thickness in 222. It is not an estimate of $R_N$ itself.

## 5. Sharper necessity from coordinated payment

For any fixed X, take $p\ge0$ maximizing $f(p,Q)=2p^\top w_X(Q)-p^\top Dp$. For a measurable nonnegative allocation $r(y)$ on this same list with $E_Q r=p$ and finite second moment, the finite bound $R_N$ implies
$$
 (N-1)( f(p,Q)-R_N I(Q))
 \le R_N E_Q K(y,y)-E_Q f(r(y),\delta_y). \tag{4}
$$
Use the N sampled sites and the empirical average of their allocations as the core. The benefit is bounded by $R_N$ times the realized tail price. On expanding, unequal slots contribute the product of the means and equal slots contribute the right-side corrections. This proves (4). The constant allocation recovers the empirical estimate in (3). For a better allocation choose any integrable centered change $v(y)$ with $p+v(y)\ge0$. Its gain over the constant is
$$
 E[2v(y)^\top(w_X(y)-Ew_X)-v(y)^\top Dv(y)].
$$
If $p=D^{-1}E w_X$ and all $D^{-1}w_X(y)$ are nonnegative, this pays the full variance in the inverse metric. Otherwise projecting each row separately may change the mean. A common dual shift restores it on the active face. Specifically drop coordinates with $p_i=0$, then minimize over $\lambda$ the expectation of $\max_{r\ge0} (f(r,\delta_y)-2\lambda^\top r)+2\lambda^\top p$. This is coercive by testing constant allocations in a small ball around positive p. The maximizer is unique, continuous and locally bounded in the shift by positive definiteness. Differentiation gives the required mean at a minimum. This is the exact best correction in (4) for this X,p. The matching of slots is used only to select a trial. The trial price always includes all independent ordered pairs.

## 6. The unresolved test

The unrestricted question has been reduced to a finite core check and simultaneous normalized row inclusions. The first check is still enormous. Equation (3) controls the cost of unbounded tail size and (4) tests which rows can be paid together. Neither proves that every normalized row vector lies inside its required set. Conditional spherical designs and sign-plane mixtures now have exclusions in 228–231. The general core need have neither property.
