# 177 · Five arbitrary sign planes, continuous splitting and a signed moment test

[Pairing theorem](../../geometry/README.md#products-in-indefinite-signature) · [129](../../cubic21/iid/README.md) · [148](../../closure23/envelope/README.md) · [173](../../resolve26/sharp/README.md) · [Fifteen sectors](Fifteen.md) · [Exact calculations](check.py) · [Lean](Price.lean)

## 1. Crossing with split spectra

Work at $\kappa=7/172$ under the mean trace convention of [170](../../resolve26/rays/README.md). Reduce to trace-four shapes by deleting nonpositive traces, weighting by the square of positive trace and normalizing. On these shapes put $\tau=\operatorname{tr}/4$. The normalized price of two independent draws is the expectation of $C=.86V+.14M^2$, where M and V are the mean and population variance of the four product eigenvalue moduli. The target is $c=.94$. All finite decimals are rational.

A **sign plane** here specifies a fixed two-dimensional positive space and its orthogonal complement, allowing reversal and zero padding. In its coordinates a trace-four shape has two Hermitian blocks
$$
 X_\pm=(1\pm r)I_2+v_\pm\cdot\sigma,\quad |r|\ge1,\quad |v_\pm|\le |1\pm r|.
$$
Here $\sigma$ is the Pauli triple and the real vectors have three coordinates. The sign of r can change. The spectral splits, eigenframes inside the blocks and r may vary continuously and depend on one another.

**Theorem.** Suppose the law can be partitioned among at most five such sign planes. The five planes can have completely arbitrary relative orientations. On each occupied plane use conditional expectations. For **each** block separately suppose at least one of
$$
 50|E v_\pm|^2\le E|v_\pm|^2,\qquad
 \pm(E v_\pm)\cdot E(r v_\pm)\ge0. \tag{1}
$$
Then
$$
 S+(7/172)T\ge47/2752.
$$
Equality requires exactly W, the uniform ten words up to common unitary. In particular the theorem allows full splitting right up to singularity with conditionally unbiased internal vectors, arbitrary sign bias, arbitrary radii and arbitrary weights. The second option also includes deterministic singletons in the positive block for $r>0$ and the negative block for $r<0$. No lower cutoff on probabilities, spectral gaps or separation angles is used.

This gives an exact equality classification under conditions on **measured moments**. There is no theorem here that an unrestricted optimizer has these planes or moments. A stronger test below applies to arbitrary matrices without any sign-plane assignment and may use random conditional labels, independently sampled on the two draws.

## 2. The unrestricted cross term

At X sort its two nonnegative and two nonpositive magnitudes $a_1\ge a_2,b_1\ge b_2$, padding with zeros. Set
$$
 z_X=(a_1 b_1+a_2 b_2)/2,\quad q=\sqrt{z_X z_Y},\quad H=\tau(XY),\quad
 B(x)=1.06+2x+.14x^2,\quad f(q)=.675-.5q-.035q^2 .
$$
The pairing theorem bounds the larger geometric mean of the two pairs of moduli by $\sqrt{a_1b_1a'_1b'_1}$. Their product is fixed, so their mean is at most q by Cauchy. By [129 §1](../../cubic21/iid/README.md), $M\ge |H|$ and
$$
 V\ge
 \begin{cases}
 M^2-2q^2&M\ge 2q,\\
 3M^2-8Mq+6q^2&3q/2\le M\le2q,\\
 (M-q)(3q-M)&q\le M\le 3q/2,\\
 0&M\le q.
 \end{cases}
$$
This also holds with ties and defective roots.

For two arbitrary conditionals i,j let $x_i=E_i z_X,\ U_i=E_i(X-I)$, $C_{ij}=E_{i\otimes j}C$ and $u=\sqrt{x_ix_j}$. Then for $i\ne j$
$$
 \boxed{C_{ij}\ge .94-\sqrt{B(x_i)B(x_j)}/4+
 \left(.85+.02\,1_{u<1/40}\right)\tau(U_iU_j).} \tag{2}
$$
Only the independent product is allowed in the conditional expectation. The coefficient change near zero is important. With $q=0$, minimizing $M^2-.85(M-1)$ gives .669375, below .675.

**Proof.** Regard $f(q)$ as a convex function of $q^2$, continuing by its tangent line below $q=1/40$. Write the result as $\tilde f(q)$, whose line is $.66875-10.035 q^2$. We claim $C\ge \tilde f(q)+.85(H-1)$ pointwise. Use H replaced by M. Below $1/40$ the global bound $C\ge M^2-1.72q^2$ suffices by completing the square. Above it, subtract $f(q)+.85(M-1)$ from the four pieces.

* On $M\ge 2q$ and $q\le17/80$ the unconstrained minimum gives $-.005625+.5q-1.685q^2$, strictly positive at both endpoints. For larger q use $M=2q$ and the positive quadratic $(463q^2-240q+35)/200$.
* On $3q/2\le M\le2q$ completing the square gives at least $(91872q^2-62560q+11815)/108800>0$.
* On $q\le M\le3q/2$ use concavity in M. At the endpoints the gaps are $.175(q-1)^2$ and $(199q^2-155q+35)/200$.
* For $M\le q$ the gap increases with q. Replace q by M in the untapered formula to get $.175(M-1)^2$.

Equality in the pointwise comparison thus requires $q=M=H=1$ and $V=0$. For $u\ge1/40$ Jensen on $q^2$ and independence give $f(u)+.85\tau(U_iU_j)$. For $u<1/40$ use $C_{ij}\ge(E H)^2-1.72u^2$ and $h^2-.87(h-1)\ge.680775$ for every real h. This gives the strict inequality with $f(u)$ and the .87 coefficient. Finally $\sqrt{B(x_i)B(x_j)}\ge B(u)$ by Cauchy on three monomials, with equality only for $x_i=x_j$. Since $f(u)=.94-B(u)/4$, (2) follows.

## 3. A population reduction using the second product trace

Let $w_i$ be the masses of a partition into at most five conditionals. Use zeros to pad to five. Write $a_i=w_i\sqrt{B(x_i)}$, and define the signed expression
$$
 J_i=E_{i\otimes i}\left[.86\tau((XY)^2)-.72\tau(|X|\,|Y|)^2\right].
$$
The second trace here is squared as a scalar. For Hermitian $X,Y$, $C_{ii}\ge J_i$ by the real trace-of-square inequality and $\sum|\lambda(XY)|\le\operatorname{tr}(|X|\,|Y|)$ of [117](../../partners/reduce/README.md). The latter follows by cycling the spectral magnitudes to their square roots between the two sign matrices, then using the trace norm bound for a product of Hilbert–Schmidt factors. This step is exact on a fixed sign plane, even when the two signs are reversed, by cycling the semidefinite blocks. Both expressions in J are contractions of second moments of X or $|X|$.

**Any cheaper unrestricted law must fail the following test for every assignment**, including conditionals unrelated to sign planes. In fact with $L=E C$,
$$
 \boxed{
 L-c\ge \frac14\sum_{i<j}(a_i-a_j)^2
 +.85\left\|\sum_i w_i U_i\right\|_\tau^2+
 \sum_i w_i^2\left[J_i-c-B(x_i)-.93\|U_i\|_\tau^2\right].} \tag{3}
$$
Here $\|U\|_\tau^2=\tau(U^2)$ on Hermitians. Sum (2), complete the square of the mean, and use $2|\tau(AB)|\le\|A\|_\tau^2+\|B\|_\tau^2$ on the exceptional pairs. Each slot has at most four partners, costing $.02\cdot4=.08$. The simplex term is the diagonal sum of $a_i^2$ with off-diagonal coefficient $-1/4$ on ordered pairs.

For six slots this simplex step would have a negative eigenvalue. The failure is attained by **actual data** at the input to the reduction. Take six different unsigned Pauli directions and both signs fairly at squared radius two. Then $x_i=1$, $U_i=0$, $J_i=4.14$. Charging each distinct sector only .14 gives $.14+4/6<.94$. Commuting pairs actually cost 4.86, preventing a counterexample. [178](Fifteen.md) restores their contribution.

## 4. Proof of the same-plane payment

Suppress i. On this plane put $m=Er,\ y=Er^2-1,\ d=E|v_+||v_-|$, so $x=y+d,\ 0\le d\le y$. In particular the mark includes a joint split product, not just the distance between the spectral block means. Write for each sign
$$
 u_\pm=E v_\pm,\quad b_\pm=E(r v_\pm),\quad
 S_\pm=E|v_\pm|^2,\quad N_\pm=2+y\pm2m .
$$
Then $0\le S_\pm\le N_\pm$, $\|U\|_\tau^2=m^2+(|u_+|^2+|u_-|^2)/2$. Define $K_{\alpha\beta}=E(v_\alpha v_\beta^t)$.

**Exact block calculation.** With primes for the second draw, the half traces are $h_\pm=(1\pm r)(1\pm r')+v_\pm\cdot v_\pm'$, the block determinants are $d_\pm=(1\pm r)^2-|v_\pm|^2$, and $H=(h_++h_-)/2,\ A=(h_+-h_-)/2$. Using the two-by-two characteristic identity in each block gives
$$
 C=H^2+1.72A^2-.43\sum_\pm d_\pm d_\pm'.
$$
Thus
$$
\begin{aligned}
 J={}&2+2y+.14y^2+2m^2\\
 &+\sum_\pm\big[|u_\pm|^2+|b_\pm|^2\ \pm3.44\,u_\pm\cdot b_\pm
                 +.86N_\pm S_\pm-.43 S_\pm^2\big]\\
 &+.68(\|K_{++}\|_F^2+\|K_{--}\|_F^2)-.36\|K_{+-}\|_F^2.
\end{aligned}
$$
For instance the cross term in $1.72 A^2$ averages to $\pm3.44u_\pm\cdot b_\pm$. This is where separate marginal prices lose the actual interaction. By Cauchy on the two copies' scalar products, $2\|K_{+-}\|_F^2\le\|K_{++}\|_F^2+\|K_{--}\|_F^2$, so the last line pays at least $\sum S_\pm^2/6$.

Subtract $.93\|U\|_\tau^2$. The u,b quadratic is now bounded below by $-2.4234|u|^2$ by completing the b square, and by zero under the second alternative of (1). Under either alternative its cost is at most $.05 S$. The remaining S terms pay $(179/300)NS$ since $S\le N$. For $N\ge1$ they therefore pay at least $.54 NS$ even after the cost. If $N<1$, the shortage is at most
$$
 (.05-17N/300)_+ N\le1/80.
$$
There is at most one such N, and then $m^2>1/4$. Thus the available $1.07m^2$ covers the shortage while leaving at least $m^2$. These comparisons are strict if $m\ne0$ or any S is positive. We have proved
$$
 J-.93\|U\|_\tau^2\ge 2+2y+.14y^2+m^2+1.08d\sqrt{(2+y)^2-4m^2}.
$$
The square root is at least $y$ since $m^2\le1+y$, hence at least $2+y-2m^2/(1+y)$ by rationalization. To pay $c+B(x)=2+2x+.14x^2$ the remaining surplus is at least
$$
 (.16+.66y)d+(1-2.16d/(1+y))m^2.
$$
If the coefficient is negative use $m^2\le1+y$ and $d\le y$, giving at least $\min(1+y,1-y+.66y^2)>0$. This finishes (3).

**Equality.** All five masses must be positive and the $a_i$ equal. In every sector the split vanishes and $m=0$. Each pair of distinct sectors must give equality pointwise in §2. Independence and $z_X z_Y=1$ force deterministic $z_X=1$ in every sector by comparing any three, hence the signed radii are $\pm\sqrt2$ equally. For traceless Hermitian involutions P,Q at this radius, the two block cosines in [16](../../support/codes/README.md) have $H$ equal to the mean of $1+2c_j$. The floor and $H=1$ force both cosines zero, equivalently $PQ+QP=0$. Five mutually anticommuting generators give W up to basis and signs by [rigidity](../../geometry/README.md). Conversely W realizes equality. For arbitrary original traces the trace-square factor is at least one, with equality only at constant trace one. The conditions refer to the reweighted law, as do the partition and all means. At finite price the shape second moment is finite by [72](../../consistency/charge/README.md), sufficient for every integral used here.

## 5. Scope

Test (3) takes a fixed number of contractions per site and per cell after the assignment. At fixed matrix size this is linear in the number of explicit atoms in arithmetic operations given their signed spectral data. It does not treat constructing a partition or obtaining calibrated moments as free. Exact rational or algebraic sign checks carry bit costs. Finster supplies the cost and independent product. The two-block reduction uses the variance and trace identities of the [v6 spin-one calculation](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Bridges/CausalCommutator.lean), here with an additional between-block term and Hermitian blocks. There is no claim that a charged grade itself measures this trace.

[Scalar checks](Price.lean) verify selected reductions. [Exact certificate](check.py) includes a direct independent product trace computation. The convergence, pairing, expectation and rigidity arguments are written proofs.
