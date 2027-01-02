---
title: Uniform signed inward expansion for the critical phase Gram
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-anchored-gauge.md
  - theory/acquisition/critical-inward-loss.md
  - theory/acquisition/critical-collision-gram.md
  - engine/coherent_bridge/verify_critical_inward_schur.py
---

# Uniform signed inward expansion for the critical phase Gram

At $\eta=2\sqrt2$, take normalized levels $(-1+d_-,y,1-d_+)$ and raw negative port $(1,b,k)$. Use the saved degree-four Hermitian Gram selector for $-F-2\kappa\widehat D_3$, $\kappa=11/2700$, in the orthonormal phase frame. Let $S$ be the Schur complement of its lower $4\times4$ block and let $S_A$ be its value at the same ports with $d_-=d_+=0$. For every $y\in[-1,1]$ the lower block is positive definite and
$$
\left|S-S_A-\frac{556}{54675}(d_-+d_+)\right|
\le \frac{278}{54675}(d_-+d_+) 
$$
on the entire box $0\le b\le1/20$, $|k-1|\le1/1000$, $0\le d_\pm\le1/1000$. In particular $S\ge S_A+(278/54675)(d_-+d_+)$. The exact full anchor gives $S_A\ge0$. Thus this box certifies the zero-spare sufficient quartic for all admissible levels, masses and phases in the box, at $1/2\le s\le2/3$. For $g\ge37/200$ use the existing signed cap and two-sided transfer, and for lower gauge use the established low-gauge theorem. All prior certificates retain their scopes.

## Exact inward derivative and validated remainder

Use the real unit phase frame obtained by normalizing the two perpendicular columns $(k,0,-1)$ and $(-b,1+k^2,-bk)$. These are orthogonal, with squared lengths $n_0=1+k^2$ and $n_0n_v$, where $n_v=1+b^2+k^2$. If the raw selector uses phase variable $Z$, the normalized matrix is the raw selector divided by $n_0^3n_v^4$ and conjugated by the positive diagonal with entries $n_v^{-j/2}$ for $j=0,\ldots,4$. The Schur complement is unchanged by that diagonal congruence. The checker therefore omits it in the interval calculation and proves positivity of the same lower block by congruence.

At $b=0,k=1,d_\pm=0$, the phase row from the constant mode to the tail vanishes. At these ports $\phi=Xw=-w/3$, so $F'_i=\phi^*X'_i\phi=-8/729$ for either inward coordinate. The actual defect satisfies $D'_i=8/81$. The second-order gauge cap differs from $D$ by $O((1-g^2)^3)$ here, including for the moving levels. Hence the exact Schur derivative is $8/729-2\kappa(8/81)=556/54675$, independent of the middle energy.

For the finite box the checker uses interval automatic differentiation of the physical cubic and the signed cap. It represents the two phase variables independently by the injection $Z^i\bar Z^j\mapsto t^{i+5j}$ on bidegree at most $(4,4)$. Every product before the final lift stays within those bounds. Coefficients are Arb complex balls with outward rounding at 160 bits. For $G=\left(\begin{smallmatrix}a&c^*\\c&B\end{smallmatrix}\right)$, interval elimination verifies positive pivots of $B$ and encloses $v=B^{-1}c$. Both slopes are then enclosed from the exact rule
$$
 \partial_i S=\partial_i a-2\Re((\partial_i c)^*v)+v^*(\partial_i B)v.
$$
Split $[0,1/20]$ into fifty closed equal slabs in the raw amplitude $b$. For each slab bisect the full closed middle-energy interval until both signed slope errors from $556/54675$ are below $278/54675$. The imbalance and both ingress intervals are retained in every leaf. The cover uses 3020 leaves with maximum enclosed error less than $0.005082416$. Integrating along any inward segment proves the uniform remainder above. This uses no division by a level gap or a mass. The phase at infinity follows from the homogeneous Gram identity.

## Joint anchor expansion and the vanishing scale

Put $x=k-1$, $u=b^2$. Uniformly for real $y\in[-1,1]$ there is an expansion
$$
 S_A=\alpha x^2+\beta(y)u+\Gamma(y)xu+\gamma(y)u^2+R_A,
 \qquad \alpha=\frac{278}{6075},\quad
 \beta(y)=\alpha\frac{y^2(1-y^2)}{2y^4+y^2+6}.
$$
The coefficient checker extracts the rational $\Gamma,\gamma$ from the anchored Gram. In detail, let $a=A_{00}$, $c=A_{1:4,0}$ and $B=A_{1:4,1:4}$ for the integer-scaled anchored matrix in ascending powers. Let $a_j=[b^j]a$, $c_1=bv_1+b^3v_3+O(b^5)$ for the first tail entry, $c_2=b^2w_2+O(b^4)$ for the second tail entry, $B_{11}=p_0+b^2p_2+O(b^4)$, $B_{21}=bl_1+O(b^3)$, and $B_{22}=q_0+O(b^2)$. The off-diagonal phase coefficient with imbalance in phase powers $j$ contains at least $|j|$ factors of $b$. This follows by counting the unmatched middle-direction factors in the path expansion. Each such factor is paired with a vector proportional to $b$ on the middle axis, or itself contributes a factor of $b$ on an outer axis. Thus the quartic coefficient of $c^*B^{-1}c$ is
$$
 2\Re(\bar v_1v_3)/p_0-|v_1|^2p_2/p_0^2+|w_2-l_1v_1/p_0|^2/q_0.
$$
With $d_y=9(9-4y^2+4y^4)$ and $N(k)=540000d_y^2(1+k^2)^7$, $\Gamma$ is the $k$ derivative of $(a_2-|v_1|^2/p_0)/N(k)$ at $k=1$. The coefficient $\gamma$ is the difference of $a_4$ and the displayed quartic coefficient, divided by $N(1)$ and corrected by $-2\beta$ for the actual normalization. These formulas give an executable exact specification of both functions.

Exact rational root counts verify $\gamma>9/1000$ and
$$
 4\alpha\gamma-\Gamma^2\ge(1-y^2)/2000.
$$
The quotient after removing $1-y^2$ stays strictly positive at both endpoints. Also $\Gamma(0)=0$, $\gamma(0)=4281961/328268700$, and $\Gamma(\pm1)=\pm\alpha$, $\gamma(\pm1)=\alpha/4$. Consequently the displayed quadratic part in $(x,u)$ has the joint lower bound
$$
 \alpha\left(x+\frac{\Gamma(y)}{2\alpha}u\right)^2
   +\frac{(1-y^2)u^2}{8000\alpha}.
$$
At $y=\pm1$ it is exactly $\alpha(x\pm u/2)^2$. The zero at the curved balanced collision is kept by using the exact value $S_A$ in the finite-box theorem.

## An analytic remainder that tends to zero at the reference

For clarity, the finite-box proof above can be supplemented with an explicit asymptotic remainder. Fix $y\in[-1,1]$ and analytically extend $b,x,d_-,d_+$ to complex variables, using algebraic conjugation of $i\sqrt2$ in the formulas while leaving the parameters analytic. On the closed polydisk of radius $1/32$, the two norm factors stay nonzero, with analytic square roots chosen at the reference. The column norms are at most $11/10$, $|K|\le11/10$, $|c(y_i)|\le6/5$, $|L(y_i)|\le1$ and $|\sigma_0(y_i)|\le2$. The bounds follow from $|1+i\sqrt2(y_i-y_j)|\ge1-2\sqrt2/32$ and from the rational denominators for $c,L,\sigma_0$. In the coefficient norm the physical matrix $X$ has bound eight, the input has bound $3/2$, and hence $Xw$ has bound twelve. For the cap the coefficient bounds on $U_m,D_d,A_d,B_d$ are $7,11,20,347$ in the notation of the collision comparison. Combining these bounds including the outer phase lift gives $\|G\|\le3000$.

The reference lower block is diagonal and exceeds $I/40$ by exact rational root counts throughout the middle-energy interval. Write $r_0=10^{-8}$. The multivariate Cauchy bound gives $\|G-G_*\|\le3000((1-32r_0)^{-4}-1)<1/100$ on the smaller complex polydisk. Thus $B$ remains invertible there, with inverse norm below 80, and $|S|<3001$. Changing the sign of $b$ and the sign of the second phase column together is a coordinate symmetry. In particular $S$ is even in $b$ and analytic in $u=b^2$ on the rescaled disk. Set
$$
 \tau_A=\max(|x|/r_0,u/r_0^2),\qquad
 \tau=\max(\tau_A,d_-/r_0,d_+/r_0).
$$
When $\tau\le1/8$, the Cauchy series and its second derivative bound give
$$
 |R_A|\le16000\tau_A^3,\qquad
 \left|S-S_A-\frac{556}{54675}(d_-+d_+)\right|
 \le\frac{24008}{r_0}(d_-+d_+)
 \left(\frac{|x|}{r_0}+\frac{u}{r_0^2}+\frac{d_-+d_+}{r_0}\right).
$$
For the first estimate sum the terms of total degree at least three in two variables. For the second bound use Cauchy radius $1/2$ around any point of the scaled $1/8$ polydisk and compare each inward derivative with its reference value. These analytic constants are uniform in $y$ and preserve the order in both $u$ and total ingress. The larger real box uses the validated derivative bound instead.

## Scope of the remaining problem

The Schur complement can decrease after moving the outer levels inward. At the strictly ordered triple $(-7/20,21/25,99/100)$ with raw negative ratios $(1,31/100,3/100)$, exact-input Arb arithmetic proves $S_A>0.316$, $S>1/4$, $S-S_A<-3/50$ and $\partial_-S<-1/10$ at the inward triple. This rules out globally extending the positive inward slope or the inequality $S\ge S_A$. On the feasible phase point $g/\sqrt V=0.95$, phase $-1.57$ radians, the checker separately encloses $\mathcal P\approx-0.1857236059$, $F_9\approx-0.1871019098$ and physical $F\approx-0.1871081945$. The fixture may be excluded by earlier physical sufficient tests, which is immaterial to the stated global comparison obstruction.

Eight floating searches targeted the actual sufficient quartic using the raw margin, normalized margin, equality-scaled gauge defect, and a minimum ingress of $1/100$. Four representative exact-input reconstructions cover those objectives and are replayed at 192 bits. Their $\mathcal P,F_9,F$ are separately negative. The smallest checked raw margin $-\mathcal P$ is greater than $1.37\cdot10^{-12}$. The new box also includes the strictly inward example $(-0.9991,0.1,0.9991)$ with raw ratios $(1,1/25,1)$. For $g/\sqrt V=0.9998$ and phase $-1.57$, it has $1-g^2>10^{-6}$ and outward-certified $\mathcal P\approx-1.92938\cdot10^{-5}$, $F_9\approx-2.0027464\cdot10^{-5}$ and $F\approx-2.0027507\cdot10^{-5}$.

The sufficient quartic remains open on the complement of the established zero-spare regions and the new finite box. Retain distinct ordered levels in $[-1,1]$, positive normalized masses, the critical gauge, $1/2\le s\le2/3$, $V>107/1000$, $\mu_2<15/32$, and $g<3/4$ or $\mu_2<23/50$. Remove the prior low-gauge, high-gauge, anchor, midpoint, collision and pointwise certificates at their proved scopes. A direct Gram certificate on the complement needs the actual lower block and signed numerator $G_{00}\det B-c^*\operatorname{adj}(B)c$ on the same spectra and masses. At a singular $B$ retain its range condition and the pseudoinverse Schur criterion. The exact phase test remains an alternative for any feasible point where the auxiliary Gram fails. A complete validated cover on that complement is deferred. The proof above leaves the positive-budget and unrestricted support problems outside its scope.

Replay using `.venv/bin/python engine/coherent_bridge/verify_critical_inward_schur.py`. The checker pins the anchored, inward-loss and physical replay sources by SHA-256. Its source SHA-256 is `731c5162dc3fd3582f620a6b8a03154297cf67531e5f3df52f6329e3789a586c`. The exact joint coefficients, 3020-leaf cover and all physical receipts passed. No commit or tag was made.
