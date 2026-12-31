# 99 · Compressing a marked law while preserving the cross prices

[Compact kernel](../../consistency/charge/README.md) · [Adaptive cells](../../survivors/adaptive/README.md) · [One mark](../../population/scalar/README.md) · [Joint price](../../population/adversary/README.md) · [Sector dual](../dual/README.md)

**New bound.** Any offending global minimum admits finite trials with an arbitrary fixed panel of exact supported rows and additional linear statistics. Their cost in support size is additive. The quadratic loss pays only for the residual after projecting out the panel, and is proportional to the **square of the mean residual length**. This works with arbitrary radii, angles, splitting, finite or diffuse laws. At one mark the uniform leading coefficient per priced point drops from 5.44 to 2.72 for the stopping test of 94. This comparison concerns preserving constraints. Faster asymptotic rates without those exact constraints, as in 83, remain separate.

## 1. A constrained rounding theorem

Let a probability on a compact set carry a continuous real Hilbert feature $v(z)$ and continuous scalar tests $a(z)$, one of which is the constant one. Fix a finite-dimensional space U such that the coordinates of the orthogonal projection of v onto U are in the linear span of the tests. Write
$$ h(z)=\|(I-P_U)v(z)\|,\qquad H=E h. $$
Include h in the tests and let d bound their rank as real functions. For integers $k\ge1,\ s\ge0$ put $\alpha=1+d/(s+1)$. There exists a probability q on at most $k+d+s$ original supported points such that
$$ E_q a=E a,\quad E_q h=H,\qquad
 \boxed{\|E_q v-E v\|^2\le\frac{\alpha}{k} H^2.} \tag{1} $$
One may replace Euclidean length h here by any continuous nonnegative upper bound. If H is zero, at most d points suffice by Carathéodory on the affine slice of a containing the constant. In this case the projected feature is the whole feature on the support.

**Finite proof for positive H.** Split the initial weights into copies, each bounded by $H/(k h_i)$ when $h_i>0$. Zero-length points have no upper bound. Copies are only a bookkeeping device. Freeze any coordinate at zero or at its upper bound. Whenever b live coordinates remain with $b>d+s$, vary only those, in the nullspace of all tests. We claim a nonzero direction u in that space satisfies
$$ \Big\|\sum_i u_i v_i\Big\|^2\le\alpha\sum_i h_i^2u_i^2 .\tag{2} $$
The projected part vanishes. If a nonzero direction maps to zero under $u\mapsto(h_i u_i)$ it suffices. Otherwise the image has dimension at least $b-d$. The map from these scaled coordinates to the residual feature has columns $(I-P_U)v_i/h_i$ of norm at most one, zero for zero lengths. Its squared Hilbert–Schmidt norm is at most b. Some unit direction in the image therefore costs at most $b/(b-d)\le1+d/(s+1)$ by summing over an orthonormal basis. Equivalently a finite implementation can find the direction by a quadratic form test on the nullspace.

Go to either endpoint of the allowed interval along u, with probabilities giving conditional mean zero displacement. Both endpoints are finite by the mass constraint. At least one live coordinate freezes. At the end there are at most $d+s$ live coordinates and at most k positive saturated coordinates since each saturation uses $H/k$ of the preserved h moment. Merge copies. The expected squared displacement of the feature mean is the sum of those of the increments, because each next increment has conditional mean zero. The same holds coordinate by coordinate. For starting copy weights $p_i$ and final weights $q_i$, (2) bounds it by
$$
 \alpha\sum_i h_i^2 E(q_i-p_i)^2
 \le\alpha\sum_{h_i>0}h_i^2 p_i\frac{H}{k h_i}
 =\alpha H^2/k.
$$
Here $E q_i=p_i$ and $q_i^2\le q_iH/(kh_i)$ for positive lengths. At least one realization works. One can also deterministically choose a nonincreasing endpoint for squared feature displacement plus $\alpha\sum_{h_i>0}h_i^2 q_i(H/(kh_i)-q_i)$ at each step.

For general laws take approximating finitely supported probabilities from their support. Feature means converge in norm by uniform approximation of the continuous feature by finite-valued step functions on fine partitions. Pass to a convergent subsequence of the bounded-size outputs using compactness of the support and the weight simplex. This proves (1), including exact preservation of the original means in the limit.

The leading constant one in (1) as $k\to\infty$ with fixed d, $s\to\infty,\ s=o(k)$ is optimal for general Hilbert features. Use a uniform law on M orthogonal unit vectors with constant test, U zero. The best N-point squared error is $1/N-1/M$ by Cauchy, with $N=k+1+s$ and $M/k\to\infty$. This does not prove a sharp Finster constant.

## 2. The unrestricted marked test

Use Z, K and $I$ of [93](../../population/door/README.md), spectral polynomial D and isolation threshold $\epsilon$ of [94](../../population/scalar/README.md). In compact units the crossing is zero. Suppose there is a negative global minimum c or a third equality law at $c=0$. Use a minimizing population $\nu$ of that type. One has $-.235\le c\le0$. The support admits a continuous feature with Gram $K-c$ and mean zero by [97 §1](../dual/README.md). Choose a supported y of maximal D, so $D(y)\ge\epsilon$ by 94. Choose any l supported anchors $y_1=y,\ldots,y_l$ with $l\ge1$, and use their feature span as U. Put
$$ A_{ij}=K(y_i,y_j)-c,\quad w_i(z)=K(y_i,z)-c,\qquad
 h(z)^2=K(z,z)-c-w(z)^\top A^+ w(z). $$
These are actual prices. The pseudoinverse formula is continuous on the support for this fixed A and needs no simplicity assumption. Preserve mass, every anchor row and h. The rank bound is $d=l+2$, or $2+\operatorname{rank}A$ by dependence. Every extra scalar test costs at most one more rank. In particular one can preserve sector masses, within-sector determinant means and anchor prices in each sector. For Borel assignments work on the disjoint union of the closures of the labelled supports with the label retained. Use continuous statistics on each closure and explicitly allow either label at overlaps. Erasing the labels preserves I.

**Finite necessity test.** For fixed $l,k,s$ with $d=l+2$, seek at most $N=k+d+s$ actual priced compact points with probability q, plus the l marks and c. Impose the following simultaneous constraints.

* Every listed point has $D\le D(y)$ and $D(y)\ge\epsilon$. All listed points including every mark share a PSD matrix $K-c$.
* Every marked row against q equals c. Extra marks count as probes, without compulsory price weight.
* With H the q-mean of the nonnegative residual lengths,
$$
 0\le I(q)-c\le\alpha H^2/k,\qquad H^2\le68/25 .
 \tag{3}
$$

Use (1) for existence. Projection means are exactly zero. In the original law $H^2\le E h^2\le E K(z,z)-c=\sigma(\nu)\le68/25$ by 72. All inequalities hence hold on the output q. In fixed order this is semialgebraic. A matrix for $A^+$ can be imposed by the four Penrose equations, or solve $A u=w$ and use $w^\top u$ for the projected square. Use exact real and imaginary parts of every product spectrum as in 72. No population extension is assumed from pairwise charts.

If this system is empty at **one** order then W and the demicube alone minimize. Conversely if they alone minimize, the marked minimum $\beta$ of 94 is positive. Every trial here satisfies 94 (1), so eventually (3) is impossible at fixed l,s as k grows. Any strictly negative realized trial is a physical counterexample after 72's positive-trace reweighting. A negative minimum produces one for all sufficiently large k. A nonpositive value of the parameter c by itself proves no such thing.

For $l=1$ every offending minimum gives a feasible trial in 94 of size N with
$$ I(q)\le c+\frac{68}{25}\frac{s+4}{(s+1)(N-3-s)} . $$
Take $s\sim\sqrt{3N}$. At $N=256$ use $s=24$ to reduce the one-mark budget from $.02125$ to below $.013304$. More generally d may grow sublinearly in N by choosing $s$ around $\sqrt{dN}$. In contrast, sampling independent exact packets with d points apiece and a uniform variance allowance gives a leading cost proportional to d. We make no assertion that a prescribed exponent is optimal for other strategies.

## 3. Joint use with the sector dual

For a trial of (3) with no extra tests split q into labelled sectors as in 97. Use its unprojected dual discrepancy $\Delta$ at the **same** c and its centered $\theta,m,V$ from 97 §5. Let $v_\theta=\sum p_i(\theta_i-m)q_i$. All actual pair prices are used throughout. With $E=I(q)-c$, the new constraint implies
$$
 \Delta\le mE+\sqrt{K(v_\theta,v_\theta)E}
 \le mE+\sqrt{(68/25)V E}.
 \tag{4}
$$
Indeed 97 gives $\Delta-mE\le K(v_\theta,q)$. Apply Cauchy for $K-c$ and zero total mass of $v_\theta$. The same proof allows projection on the anchors in the square root, subtracting the squared norm of the projection of $v_\theta$, since q has zero anchor components. Thus any observed dual violation forces positive residual price in a rounded candidate. If H vanishes, the exact stationary test of 97 applies. The finite trials can enforce arbitrary selected instances of (4) using cheaper floors. They cannot borrow the best witnesses separately from distinct sectors.

## 4. A barrier even for the actual marked test

Report 94 exhibits a failure of the *mean-only* method. The following obstruction passes the actual marked test, including a maximal spectral mark, support positivity, and several simultaneous exact rows. It measures how hard the unresolved lower certificate is.

Write $\eta=10^{-514}$, $w=7\eta/2$, and take the sixteen demicube directions x from [98](../six/README.md) at a common squared radius $a=(5+2w)/(2-2w)$. Use compact shapes
$$ z_x=\frac{I+\sqrt{a/5}\sum_i x_i\Gamma_i}{\sqrt{1+a}},\qquad t_z^2=\frac{2(1-w)}7 . $$
The scalar D of 94 at every point is $\eta^2(1+6w)^2>10^{-1028}$. For $5/2<a<3$ both off-diagonal hinges vanish. For cosine $1/5$ one has $1+a/5<a-1$, and for $-3/5$ one has $|1-3a/5|<a-1$. Thus the exact compact matrix is
$$ K=A I+B J,\quad A=8(1-w)(5+2w)/49,\quad
 B=-(76w^2-544w+125)/2450 . $$
Put $E_0=A/16+B=w(67-18w)/350>0$, $t=-B/A\in(0,1/16)$. Here t is a probability, distinct from $t_z$. This is a positive **definite** matrix. No law on it beats the conjecture. The tiny positive price can be authenticated by integer signs without resolving a floating-point difference.

Choose any $1\le l\le15$ distinct marks from the sixteen. Give each marked atom mass t and spread the remaining $1-lt$ uniformly over the $m=16-l$ unmarked atoms. This law has full support and **every marked row is exactly zero**, admissible as a trial at $c=0$. Its price and squared mean residual from (3) are
$$
 E_l=A(1-lt)(1-16t)/m,\qquad
 H_l^2=A(1-lt)(1-(l+1)t),\qquad
 \frac{E_l}{H_l^2}=\frac{1-16t}{m(1-(l+1)t)} . \tag{5}
$$
For the first identity sum the unmarked row prices. For the second the Schur complement on the remaining m points is $A(I_m-tJ_m/(1-lt))$, by direct inversion of the marked block. Its diagonal is constant. Every chosen order is greedy on that support.

**Consequences.**

1. The original $b_n>68/(25n)$ of 94 cannot certify uniqueness for any $n\le4\cdot10^{514}$. At $n\ge8$ use $l=1$. We have $0<E_1<.68\eta$ by exact fractions. For $1\le n<8$ take any $2n$ of the sixteen points uniformly and a different mark. Its row is $B<0$ and its cost $A/(2n)+B<2.72/n$. These lawful iid examples obstruct the **test**, not the price bound.
2. For $1\le l\le14$ and $k\le10^{511}$ with $N\ge16$, (5) gives $E_l/H_l^2<10^{-511}\le\alpha/k$. Thus even the exact-row, greedy version of (3) with these parameters remains feasible. These trials are not global minimizers. They expose precisely the remaining slack of the necessary test.
3. At $l=15$ the ratio is **one**. In fact (3) excludes the entire indicated full support with these distinct marks and $k>\alpha$, even allowing arbitrary $c\le0$. Replacing B by $B-c$ leaves a positive definite matrix. The fifteen rows force mass $(c-B)/A$ on each mark. If that mass is negative no fit is possible. Otherwise the one remaining direction has positive weight and positive residual length. Its entire residual points one way, so $I(q)-c=H^2>0$. This contradicts (3). Any smaller support is exhausted by no more marks. The argument applies to any finite positive definite $K-c$ with only one unmarked atom left and nonzero mean residual length. It gives no right to assume a fifteen-dimensional bound for arbitrary competitors.

The support example also distinguishes residual **variance** from a raw upper bound on squared distance. In the one-direction case no cancellation remains possible. If one knows all admissible residual Gram correlations are at least $\rho$ times the product of their lengths, the same argument gives $I(q)-c\ge\rho H^2$. A necessary condition for positive H and $k>\alpha/\rho$ is therefore a pair with strictly weaker alignment. One can check this directly on the Schur complement, including singular marked blocks.

[Exact calculations](check.py) · [second proof](replay.py) · [price ledger](barrier.csv) · [resolution](budget.csv) · [Lean scalar controls](Budget.lean) · [logs](check.log) · [reader log](replay.log) · [axioms](lean.log). The ledger scales quantities by powers of ten only after choosing exact rational parameters. No lower program has been solved over all spectra.

The budget ledger compares d constraints including h against packets preserving only the other $d-1$ (including mass), with $\lfloor N/(d-1)\rfloor$ packets. Its universal reference is $2.72/\lfloor N/(d-1)\rfloor$ by the argument of 93. In the barrier ledger the tiny price and the first fourteen ratios are multiplied by $10^{514}$ before downward rounding. The last squared length rounds down to zero but is strictly positive. The final column is the decimal exponent of the integer part of $H_l^2/E_l$.
