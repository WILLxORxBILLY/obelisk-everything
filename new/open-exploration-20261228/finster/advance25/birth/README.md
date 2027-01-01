# 159 · A symmetry-breaking second-order law for the actual budget problem

[Primary formulations and first-order reduction 152](../../frontier24/primary/README.md) · [All-spectrum insertion theorem 156](../slope/README.md) · [Linear localization 156a](../slope/Localization.md) · [Cloud rigidity and trace computations 17](../../support/split/README.md) · [Exact polar ledger](polar.ledger)

## What enters immediately above the word budget?

Use the probability laws, independent product, S and T of [155](../global/README.md). Write $S_0=1/80$, $B_0=9/80$, $\delta=B-B_0>0$. Minimize S under $T\le B$. Consider the original mean trace constraint C1, Finster's stronger mean matrix constraint C2 ($E x=I/4$), and C2 with trace one almost surely. Denote each value by J, specifying its row below. **For the full admissible class in each case**
$$
 J(B_0+\delta)= S_0-\delta/36+\gamma\delta^2+o(\delta^2).
$$

| Constraint | $\gamma$ | Each of four sites | Each of twelve sites | $\beta$ |
|---|---:|---:|---:|---:|
| C1 |128725/781488|121/1072|49/1072|1|
| C2 |1697675/10275984|1583/14096|647/14096|14/13|
| C2 and fixed trace |160025/968112|149/1328|61/1328|12/11|

The three coefficients are strictly increasing. Already at second order the **prescription of the identity and the freedom to vary traces both matter**. The same proof interpolates between the last two rows if S is augmented by $\omega E(\operatorname{tr}x-1)^2$ for finite $\omega\ge0$. This auxiliary penalty is optional.

Here is the exact sense of the selection law. Put the ten core sites in the standard frame $X_i=I+\Gamma(v_i)$, $v_i=\pm\sqrt2 e_j$, in trace-four units. After aligning the frame, a mass
$$
 p=\tfrac{10}9\delta+o(\delta)
$$
lies outside fixed sufficiently small neighborhoods of these sites in normalized shape. Its limiting conditional distribution lives on $Y_\epsilon=I+\Gamma(\sqrt2\epsilon)$, $\epsilon\in\{-1,1\}^5$. Choose three coordinates and preferred signs. The four sites matching all three signs and twelve matching exactly two have precisely the respective limiting probabilities in the table. **All other sites have zero limiting share.** These are the only limits for minimizing or $o(\delta^2)$-optimal sequences, up to common conjugation and subsequences. The signed permutations needed can be chosen orientation preserving by changing an unused sign. The conditional means at the ten old sites in the normalized, trace-square weighted law move together by $p\Gamma(d)+o(p)$ after alignment, with d given below. Even keeping these ten positions fixed changes the optimum.

This is a limit theorem for arbitrary measures. It does not prescribe an exact finite support for any fixed positive excess. Neither this transition nor the sign cube is the W versus demicube price comparison at $7/172$.

## 1. Concentration at the second-order scale

Write $t=\operatorname{tr}x$, $M=E t_+^2\ge1$, and let $\eta$ be the probability of $X=4x/t$ on positive traces with weight $t^2/M$. In formulas for $\eta$, physical S and T evaluate the arguments divided by four. Put $C=(288/5)(S+T/36)$, also writing C for its kernel in trace-four coordinates. Use normalized trace $\tau=\operatorname{tr}/4$ and norm $\|X\|^2=\tau(X^2)$. The W value is $a=9/10$. On balanced vectors $u,v$ of length greater than one, put $D=(|u|^2-1)(|v|^2-1)$, $H=1+u\cdot v$. The two double roots solve $z^2-2Hz+D=0$, hence
$$
 C=D/10+[H^2-D]_+,\qquad 16T=\max(D,H^2).
$$
W against any cube site gives $C=a,\ T=9/16$ on every row. Two cube sites give $C=81/10+40{\bf1}_{\epsilon=\epsilon'}$ by Hamming distance.

The equal cube mixed with W has mean identity in physical units after division by four. Its T increases with derivative $9/10$ and its C differs from a by $O(p^2)$. This gives an upper bound $S_0-\delta/36+O(\delta^2)$ for all the problems. It suffices throughout to consider laws meeting such a bound, including any penalty. Existence and convergence modulo conjugation to W follow by the compactness proof of 152. In detail, T controls the square of the second moment by the trace product covariance inequality in real dimension 16. First moments are uniformly integrable, all constraints are closed under weak limits by this bound or lower semicontinuity, and equality at the limiting budget forces W by 155. There is no loss of second moment at infinity. The T integral over two draws in fixed small disjoint matrix neighborhoods of W tends to $B_0$ by continuity and weak convergence. The integral on the exterior squared therefore tends to zero, so the exterior second moment tends to zero by the same covariance inequality for subprobabilities. In particular $M\to1$ and $\eta\to W$.

Discarding pairs involving nonpositive traces gives $C(\mu)\ge M^2 C(\eta)$, $T(\mu)\ge M^2 T(\eta)$ by homogeneity. Use small fixed disjoint shape balls around W, with conditional core law $\rho$ and exterior subprobability $\xi$ of mass p under $\eta$. First
$$
 \int(1+\|Y\|^2)d\xi(Y)=O(\delta).
$$
Indeed $V_{7/172}(\eta)\le V_{7/172}(W)+O(\delta)$ where $V_k=S+kT$. The core conditional cost is at least the W cost by 17. The cross potential outside has positive gap at least $c(1+\|Y\|^2)$ by 152 §1 and uniform convergence after homogeneous normalization of Y. The exterior self gap is at worst minus a constant times $p^2$, absorbed since p tends to zero. This uses only the **probe** assertion at $7/172$.

Sample a tuple from the ten conditional core laws, independently across labels. Let z record its displacements and the deviations of the ten conditional core masses from $1/10$. Align by projecting the conditional means onto the common unitary orbit as in 17 §4. Balls keep their labels under this small adjustment. Put $D_0^2=E\|z\|^2$. With $\mathcal A$ the joint edge compression in that report,
$$
 C(\rho)-a\ge c(D_0^2+E\|\mathcal A z\|).
$$
Indeed (1) of 17 retains the linear term when absorbing the cloud variance and the orbit penalty by shrinking the fixed balls. Its local parameter here is $1/10$.

Write $d_C(Y)$ for distance from the 32 cube sites. The exterior potential of $\rho$ has gap at least $c(d_C+d_C^2)-K D_0$. To see the uniform linear part near a cube site, use [156a §1](../slope/Localization.md) on each matching row. The expansion in simultaneous displacements R of the word and U of the probe has linear determinant part, a positive-part trace of a linear compression and uniform error $o(\|R\|+\|U\|)$. The change of that first-order term due to R is bounded by a constant times $\|R\|$ by trace norm Lipschitz continuity. The mismatch rows have the smooth first-order expansion there. Average with the actual masses, using the strictly positive directional floor of 156a for U, and shrink the balls. The same estimate holds near a word with distance from that word, using also the smooth self row. Away from both sets, compactness and quadratic growth at infinity in 156a give a uniform bound by homogeneous normalization. These arguments work for clouds of arbitrary spectra.

Expanding the mixture and using $C(\mu)\le a+O(\delta^2)$ now yields
$$
 M-1+D_0^2+E\|\mathcal A z\|
 +\int(d_C+d_C^2)d\xi=O(\delta^2).
 \tag{1}
$$
Indeed the negative errors are bounded by $K(pD_0+p^2)$, absorbed by the core square and $p=O(\delta)$. The same reasoning bounds the discarded nonpositive-trace pair cost and the core C gap by $O(\delta^2)$, and bounds $C(\mu)-a$ from below by $-O(\delta^2)$. Thus $T(\mu)=B_0+\delta+O(\delta^2)$ by the S upper bound, and $T(\eta)$ has the same expansion since the discarded C dominates a positive multiple of discarded T. The core gaps in S and $V_{7/172}$ are separately nonnegative by 17 and their strict convex combination is $O(\delta^2)$. Thus $T(\rho)=B_0+O(\delta^2)$. Exterior self T is $O(\delta^2)$ by the moment bound. On cross pairs (1) and continuity give $9p/16+o(\delta)$ in one direction before the core mass factor, using quadratic growth to control the tails. Hence $\delta=2p(9/16-B_0)+o(\delta)$. Nonpositive traces have probability $O(p^2)$ since $M-1\ge E(t_+-1)^2$. The untilted exterior masses have the same first order by Cauchy–Schwarz (their probability is $O(p)$ by splitting at $t=1/2$).

## 2. A finite limiting quadratic problem with a necessary hinge

Trim to distances at most $\delta^{1/3}$ around W and the cube, using the aligned frame. By (1) the total discarded mass is $o(p)$. This loses at most $o(p^2)$ in a lower bound for $C(\eta)-a$. Indeed the discarded sites have **nonnegative average gap against the trimmed conditional core** by the same two linear bounds, since the new core error is $O(p)$ and each discarded distance exceeds $\delta^{1/3}$. On remaining pairs involving discarded sites subtract at most a times their mass, which is $o(p^2)$. Keep p as the original exterior mass throughout.

The trimmed core has $E\|\mathcal A z\|=O(p^2)$ by conditioning, since the map ignores weights. Resampling one vertex at a time as in 17 §4 bounds each mean distance between independent copies by $O(p^2)$, so each variance is $o(p^2)$ by the shrinking diameter. Conditional means change by $o(p)$ on trimming by Cauchy–Schwarz and (1). Their orbit projection is therefore $o(p)$ in displacement. Pass to subsequences with conditional core weights $1/10+p w_i+o(p)$, $\sum w_i=0$, and mean displacements $pR_i+o(p)$. The velocity is in $\ker\mathcal A$. By the full rank and kernel calculation in 17 §2, modulo a common infinitesimal conjugation,
$$
 R_i=\Gamma(d)+B-X_i B X_i
$$
with B a Hermitian bivector. The conjugation can be removed to first order by another common rotation of size $O(p)$, also applied to the probes. It leaves the limiting cube weights $\pi_\epsilon$ unchanged.

Use the smooth lower functions of 17 §3. Write $L=\tau((XY)^2)$ and $D=\sqrt{\det X\det Y}$ near the sites. At a common positive modulus,
$$
 C\ \ge\ D/10+\theta(L-D)/2
$$
locally for each fixed $0<\theta<1$, since $L\le E r^2$ for the four moduli and $C-D/10=(1+o(1))\operatorname{Var}r$, $E r^2-D=(2+o(1))\operatorname{Var}r$. The determinant baseline alone always holds there. Use exact smooth self cost, baseline on opposites and $\theta=3/8$ on orthogonal edges. The integrated first derivative vanishes. Second-order Taylor expansion may therefore use just the velocities of the means, since variances are $o(p^2)$ and the third-order errors are bounded by shrinking diameter times the second moment. The coefficient from 17 §3 is
$$
 8\sum_i(w_i+v_i\cdot d/8)^2+\tfrac{17}{50}|d|^2+
 \tfrac{2388}{125}\|B\|^2 .
$$

On the opposite pair for one coordinate j one may **add** $\theta'(L-D)/2$, then let $\theta'\uparrow1$. At product $-I+pH+o(p)$ the first derivative vanishes, and the second coefficient of $(L-D)/2$ is $\tau H^2-(\tau H)^2$ by expanding the determinant. With $V=\Gamma(v_i)$,
$$
 H=2\Gamma(d)+[V,\Gamma(d)]+4B+2[V,B],\quad \tau H=0.
$$
The cross terms vanish by trace orthogonality and cyclicity. The vector contribution is $4(2d_j^2-|d|^2)$. The B contribution is bounded below by $-16\|B\|^2$ since $\|[V,B]\|\le2\sqrt2\|B\|$. The two directed rows have mass $1/50$. Choosing the largest coordinate when useful therefore adds at least
$$
 \tfrac{2}{25}P(d)-\tfrac8{25}\|B\|^2,\qquad
 P(d)=(2\|d\|_\infty^2-|d|^2)_+ .
$$
The net splitting coefficient stays strictly positive. Dropping the opposite hinge would allow a spurious single-axis preference.

For a cube vector y use the baseline and add $(L-D)/4$ on the five matching rows. For vector velocities d and e at word and cube, the derivative of $(L-D)/2$ there is
$$
 6(y\cdot d+v_i\cdot e)-18v_i\cdot d-2y\cdot e.
$$
Bivector variations vanish by trace orthogonality since each sandwich of vector sites is scalar plus vector. The matching $v_i$ sum to y. Including the determinant baseline, the averaged cross derivative is exactly $(3/5)y\cdot d$ with zero probe derivative, and changing word weights contributes zero since the row costs coincide. The conditional cube squared deviations are $o(p)$ by (1) and trimming, so the Taylor errors here are $o(p)$ before multiplication by p. The cube self term uses just continuity. Writing $U=\sqrt2\sum\pi_\epsilon\epsilon$, the liminf of $(C(\eta)-a)/p^2$ is at least
$$
 \tfrac{36}5+40\sum\pi_\epsilon^2+
 \tfrac{17}{50}|d|^2+\tfrac2{25}P(d)+\tfrac65 d\cdot U+
 8\sum_i(w_i+v_i\cdot d/8)^2 ,
 \tag{2}
$$
plus a strictly positive multiple of $\|B\|^2$. This uses the product of **one** population. In particular the same $\pi$ pays its collision square and generates U.

## 3. Mean identity and the price of traces

In C2 write $q=\sum w_i v_i$. Along subsequences let
$$
 c_i=\lim p^{-1}\int_{\mathrm{core}\ i}t(t-1)d\mu
$$
on the positive part. These limits are bounded and $\liminf(M-1)/p^2\ge10\sum c_i^2$ by Cauchy–Schwarz, since $\int_i t^2d\mu\to1/10$ and $M-1\ge E(t_+-1)^2$. The same lower bound holds for $E(t-1)^2/p^2$. The first-order mean constraint is
$$
 d+q+U=\sum c_i v_i .
$$
Indeed compare the means with weights $t^2$ and t on the positive part, taking the vector component. The difference away from the core is $o(p)$ by Cauchy–Schwarz using $\int_{\rm outside}t^2\|X\|^2d\mu=O(p)$ and (1). The same replacement by base vectors within each core has $O(p^2)$ error. Any nonpositive-trace part has probability $O(p^2)$ and second moment $O(p)$ by its discarded self T and the covariance inequality, hence first moment $o(p)$. These estimates also justify the mean calculation before trimming. The bivector remainder is orthogonal to the vector component.

Since $\sum v_iv_i^t=4I$, scaling by $M^2$ and including the penalty in C units thus costs at least
$$
 b|d+q+U|^2,\qquad b=9/2+144\omega ,
$$
in the second coefficient. Use $b=0$ under C1, or $b=\infty$ for exact trace and C2, enforcing zero residual. For given q the least weight cost in (2) is $2|q+d/2|^2$, uniquely at $w_i=v_i\cdot q/4$. Minimization gives
$$
 q=-d/2-\frac b{2+b}(d/2+U),\qquad
 a_1|d/2+U|^2,\quad a_1=\frac{2b}{2+b}
$$
for the optimal q and combined cost, respectively, using limits at infinity.

## 4. The sharp positive-part inequality

Put
$$
 k=17/50+a_1/4,\quad l=3/5+a_1/2,\quad r=l^2/k-a_1,\quad
 A=\frac{18}{25r},\quad \beta=\frac{3l}{5kr},\quad z=125A-72 .
$$
Here $kr=9/25+13a_1/50$, $\beta\ge1$ and z increases from 13 to $153/11<14$. Write $d=-\sqrt2\beta H$ and $m=U/\sqrt2$. After deleting $36/5$ the lower bound becomes
$$
 40\sum\pi_\epsilon^2+A|H|^2-\tfrac{12}5 H\cdot m+\tfrac4{25}P(H)
 +2a_1|m-\tfrac3{5r}H|^2+\tfrac4{25}(\beta^2-1)P(H).
 \tag{3}
$$
This is exact algebra. The last two terms are nonnegative.

**Polar inequality.** For $13\le z\le14$, $A=(72+z)/125$, every $H\in\mathbb R^5$ and $t\ge0$,
$$
 9\sum_\epsilon(t+\epsilon\cdot H)_+^2
 \ \le\ 250 A|H|^2+40P(H)+(144+7776/z)t^2 .
 \tag{4}
$$
Apart from zero, equality holds precisely at signed permutations of $(36t/z)(1,1,1,0,0)$.

Here is a finite integer proof of (4), with [preorder data](polar.ledger), [generator](polar.py) and [independent reader](read.py). By symmetry take decreasing nonnegative H and set $t=zu$. The cone $(H,u)$ has six generating rays, the five prefix vectors of ones and the last unit vector. Insert $W'=(36,36,36,0,0,1)$ between the third and sixth rays, producing the two initial cones by replacing one of those rays. Each S tag replaces one or the other indicated ray x,y (zero based) by the primitive vector on $n(y)x+n(x)y$, $n(x)=\sum_{i\le5}x_i+13x_6$. This covers the parent by comparing the two normalized coefficients, including the common boundary.

On a leaf use $P(H)\ge\theta(2H_1^2-|H|^2)$ with $\theta$ the given P-tag fraction in $[0,1]$. For every sign and ray x interpolate the nonnegative value $(\epsilon\cdot x_{1:5}+zx_6)_+$ linearly between 13 and 14. On nonnegative combinations the same combination of interpolants is an upper bound by subadditivity and convexity. Squaring preserves the inequality. Subtract the sum of these squared bounds with factor 9 from the weakened right side. For each pair of rays the resulting bilinear entry is quadratic in z. Its three Bernstein coefficients are its two endpoint values and twice its midpoint value less half the sum of endpoint values. The reader verifies **all three are nonnegative**, and strictly positive on every diagonal except $W'$. This suffices by nonnegativity of the Bernstein basis and cone coefficients. It checks 49,950 nodes, 24,976 leaves and 1,573,488 integer signs, with complete exhaustion of the stack and input. Direct substitution gives equality at $W'$ for every z. Thus every equality direction is accounted for, including the endpoints. The generator instead uses endpoint cross products.

Complete squares in (3) using $\sum\pi=1$. For any $t\ge0$,
$$
 40\pi^2-\tfrac{12}5\pi(t+\epsilon\cdot H)
 \ge -\tfrac9{250}(t+\epsilon\cdot H)_+^2
$$
with equality exactly at $\pi=(3/100)(t+\epsilon\cdot H)_+$. By (4), (3) is at least
$$
 \tfrac{12}5t-\tfrac{144+7776/z}{250}t^2 .
$$
Choose $t=(100/3)/(16+24\cdot36/z)$ and $h=36t/z$. The bound is $6t/5$. Equality requires $H=h(1,1,1,0,0)$ up to signs and permutation. Since $h>t$, the weights are $(3/100)(t+3h)$ on four sites and $(3/100)(t+h)$ on twelve, summing to one. Their mean is $m=3H/(5r)$ by summation and $P(H)=0$, so no residual in (3) is lost. The predicted coefficient in physical units is
$$
 \gamma=\tfrac5{288}(\tfrac{10}9)^2(36/5+6t/5).
$$
All three rows follow. A simple adversary explains the need for the hinge. In C1, if it is dropped, a single coordinate with uniform conditional weights on the corresponding half cube has reduced cost $40/16-36/17=13/34$, strictly below $65/134=6t/5$. It cannot attain that relaxation in the true problem.

## 5. Attainment to second order, with exact constraints

Take the displayed d, q, w and probabilities. For small positive p use actual balanced sites at vectors
$$
 v_i(p)=v_i+p d+\tfrac12p^2(v_i\cdot d)d,\qquad
 y_\epsilon(p)=\sqrt2\epsilon+3p d .
$$
Use normalized shape masses $Q_i=(1-p)(1/10+p w_i)$, $Q_\epsilon=p\pi_\epsilon$ on the active sites. All lengths remain greater than one. On orthogonal core edges the linear part of $H^2-D$ vanishes and the displacement of order two cancels the translation coefficient $(v_i\cdot d-v_j\cdot d)^2$. Opposite pairs have strictly negative second coefficient since d has three equally sized components. On matching cross rows the displayed derivative in §2 vanishes at $e=3d$. Thus every smooth lower bound used in (2) is attained through the required order. Self and cube pairs use the exact prices. This already gives C1, with traces one.

In C2 first form positive weights $B_i,B_\epsilon$ with total one, zero vector mean, and unchanged cube masses. The vector mean under Q is $p(d+q+U)+O(p^2)$. Transfer mass within opposite core pairs to cancel it exactly. Their vector differences form a basis for small p, so this changes core masses by $-p c_i+O(p^2)$ with $c_i=v_i\cdot(d+q+U)/4$. For fixed trace take $Q=B$ henceforth, an $O(p^2)$ correction since the first-order residual is zero. It leaves the second coefficient unchanged by stationarity on the core and constant leading cross prices. For variable traces keep Q. In either case define over the positive support
$$
 M=\sum_j B_j^2/Q_j,\qquad
 \mu_j=B_j^2/(M Q_j),\qquad t_j=M Q_j/B_j .
$$
These are actual probabilities and positive traces. Their first-moment weights are B, ensuring C2 exactly, and their normalized trace-square weights are Q. Moreover $M=1+10p^2\sum c_i^2+o(p^2)$ and $E(t-1)^2=M-1$. Thus the C2 cost is attained as well.

The actual $T=B_0+9p/10+O(p^2)$ by the pair formulas (core T has zero first variation on this path by opposite symmetry and equal row totals). Continuity gives a p attaining every sufficiently close budget. The lower bound used only $T\le B$, so this proves the claimed expansion and forces the limiting weights and displacement for every asymptotically sharp sequence. One can also read off unused budget $o(\delta^2)$ for such sequences. No differentiability of the optimum in an open interval was assumed.

[Exact paths and controls](paths.py) · [Log](paths.log) · [Formal scalar steps](Birth.lean) · [Replay](verify.sh). The reduction from arbitrary measures, cloud argument, compression and limit classification are written mathematics. The polar step is an integer certificate. Neither the atlas nor a numerical fit establishes the theorem.
