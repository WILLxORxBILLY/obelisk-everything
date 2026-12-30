# 48 · Uniform crossing through the cut, with a sharp stability exponent

[Tuple and cloud stability, §4](../../support/split/README.md#4-from-atoms-to-arbitrary-measures) · [W insertion](../../joint/split/README.md) · [D insertion](../../boundary/probe/README.md) · [Lower band](../../boundary/lift/README.md) · [Upper band](../../triple/upper/README.md) · [Fourteen caps](../stability/README.md) · [Controls](Isolate.lean)

There is an unconditional extension through $5/2$, including arbitrary dependence and splits. The width in this theorem is **existential**. [Report 47](../wide/README.md) instead supplies explicit endpoints and a test on one cubic moment.

## 1. Statement

Use trace-four shape probabilities with normalized cost $L=\mathbb E C$, $c_*=.94$, $\kappa=7/172$. Use distance from the norm $\|X\|^2=\operatorname{tr}(X^2)/4$. Let $\mathcal O$ consist of all common unitary images of W and D as probability measures. Define
$$
 d_2(\mu)=\min_{\rho\in\mathcal O} W_2(\mu,\rho)
$$
by quadratic optimal transport. For a shape with padded spectra $1+R\pm p,1-R\pm q$ and a closed interval I, set
$$
 D_I^2=\operatorname{dist}(R,I)^2+(p^2+q^2)/2,\qquad
 b_I=\int\min(1,D_I^2)\,d\mu .
$$
These are continuous spectral quantities using sorted eigenvalues, and $D_I$ is the distance to the balanced shapes with group separation in I by the eigenvalue rearrangement inequality. Set
$$
 I_-=[\sqrt2,\sqrt{5/2}],\qquad I_+=[\sqrt{5/2},\infty).
$$

**Theorem.** There exist absolute $\epsilon,c>0$ such that
$$
 \boxed{\min(b_{I_-},b_{I_+})\le\epsilon
 \quad\Longrightarrow\quad L\ge c_*+c\,d_2(\mu)^4.} \tag{1}
$$
The same conclusion holds if there are fourteen anchors as in [44 §3](../stability/README.md#3-fourteen-caps-force-completion) with
$$
 \max_j|\mu(E_j)-5/16|+\int |\Phi_\mu(X)-L|\,d\mu(X)\le\epsilon ,\qquad
 \Phi_\mu(X)=\int C(X,Y)\,d\mu(Y).
 \tag{2}
$$
For this second implication the hypotheses include finite price. Constants can be chosen simultaneously. In particular no improvement or new equality can be achieved by an arbitrarily small fraction of exceptional spectra, however large or singular they are. Even the remaining shapes need only be close to the chosen interval. Every nonreference contender must have more than $\epsilon/2$ mass at distance $>\sqrt{\epsilon/2}$ from **each** interval separately. For balanced laws this forces a positive fraction a fixed distance below $5/2$, and another fraction outside the lower band. The two groups can overlap on the low side.

On physical measures use [squared positive trace weights](../../support/mixed/README.md) and multiply the bound by the square of their total mass. The metric concerns that normalized shape law. No bound on the physical trace of individual outliers is imposed. This does not assign an explicit numerical value to the threshold or settle laws far from both intervals.

## 2. Local estimate in the weak topology

Here are the details converting the cited rigidity into an energy modulus. Fix either base with N points. On sufficiently small disjoint balls about its atoms take a probability $\lambda$ with masses $p_i$ near $1/N$. For independent points $Y_i$ from the conditional clouds, align the conditional means with the base $X_i$ by **one** least-squares unitary, minimizing the unweighted sum of squared distances. Compactness gives a minimizer. Its error is small by comparison with the initial alignment, so the samples remain close, and the mean displacement is perpendicular to the orbit tangent. Put
$$
 H=\sum_i (p_i-1/N)^2+\sum_i\mathbb E\|Y_i-X_i\|^2.
$$
The cloud argument in [17 §4](../../support/split/README.md#4-from-atoms-to-arbitrary-measures) gives $L(\lambda)-c_*\ge c_0H$ for a fixed $c_0>0$. Specifically, its tuple inequality controls $H+\mathbb E\|\mathcal A z\|$ up to a constant times the sum of the cloud variances. The orbit penalty also costs at most a constant times this sum by alignment. The one-vertex estimate bounds that sum by a constant times the largest cloud diameter times $\mathbb E\|\mathcal A z\|$, which is absorbed after shrinking the balls. This uses the interior crossing multiplier of that theorem. Norms on the finite tuple space are equivalent.

Match $\min(p_i,1/N)$ from each cloud to its atom and redistribute the leftover mass within the bounded region. The resulting squared transport cost is at most a constant times $H+\sqrt H$. The square-root term is important when masses change.

Now take any sequence of full shape probabilities converging weakly to the base, with bounded costs. Split off the points outside the fixed balls, of total mass f, with unnormalized measure $\sigma$. Write $m=1-f$, and use $\lambda$ for the conditional part on the balls. In particular $m\to1$. Uniformly over all outside Y, eventually
$$
 \Phi_\lambda(Y)\ge c_*+\eta(1+\|Y\|^2)
$$
for some $\eta>0$. On a bounded closed outside region this follows from the strict insertion theorems and uniform convergence of potentials on compact sets. At infinity use the quadratic lower bound in [22 §4](../../joint/split/README.md#4-what-this-excludes-for-one-common-law) and [34 §6](../../boundary/probe/README.md#6-removing-d-and-varying-the-trace). Its coefficients converge by boundedness of the near shapes, and its leading quadratic form at either base is strictly positive in every traceless direction. The outside set here is fixed before taking the sequence.

Let $T=\int(1+\|Y\|^2)\,d\sigma$. Expansion of the common-law price and nonnegativity on outside pairs give
$$
 L-c_*\ge m^2c_0H+2m\eta T-c_* f^2\ge c_1(H+T)
$$
eventually, since $f\to0$ and $T\ge f$. Send the remaining f to the same aligned reference in its correct proportions by independent coupling for cost at most a constant times T. Thus $d_2^2\le C(H+\sqrt H+T)$. Both H and T are bounded, the latter by
$$
 L\ge(.14/16)\left(\int\|Y\|^2d\mu\right)^2
$$
from [15](../../support/mixed/README.md). Squaring proves the local fourth-power estimate along every such sequence. No convergence of unbounded moments was assumed.

## 3. Global contradiction and the cap hypothesis

If no constants work, use $\epsilon=c=1/n$ and choose counterexamples. They have uniformly bounded L for large n. Indeed independent coupling to W gives $d_2^2\le2\int\|Y\|^2+6$, so $d_2^4\le(6400/7)L+72$ by the last estimate. Thus $\limsup L\le c_*$ and tightness gives a weakly convergent subsequence. Continuity and nonnegativity of C give cost at most $c_*$ for its limit by lower semicontinuity.

For the spectral condition take one fixed interval on a further subsequence. The bounded continuous deficit vanishes at the limit, whose support is therefore balanced in that interval. Reports [36](../../boundary/lift/README.md) and [43](../../triple/upper/README.md) classify this limit as a member of $\mathcal O$.

For (2) align the fourteen probes first. For each cap of mass h, replace the first term $(c_*-c)/h$ on the right of [44 (1)](../stability/README.md) by
$$
 (c_*-L)/h+h^{-2}\int_{E_j}(L-\Phi_\mu)\,d\mu .
$$
This is the exact identity without stationarity. The extra error tends to zero. Since $\mathbb E_{\nu_j}|z^*|\le c_*+.14(\mathbb E_\mu g)^2/h$ is bounded by the moment estimate, the left hand side tends to zero. Every other term on the right is nonnegative, so $L\to c_*$ and all those terms vanish. The uniform integrability, simplex and completion arguments of [44 §§2–3](../stability/README.md) apply unchanged to the limiting restrictions. They use only those vanishing terms and tightness. In particular cap membership need not be continuous. The limit is D.

Either limit contradicts the local estimate of §2. The mass consequence follows from $b_I\le\epsilon/2+\mu(D_I^2>\epsilon/2)$.

## 4. Sharpness

On W move mass t from one word to another, with $0<t<1/10$. The price rises by exactly $16t^2$ by the diagonal-plus-constant cost matrix. For any rotated W, take disjoint balls of radius $1/2$ around its atoms. The overweight source can be within $1/2$ of at most one target since the minimum W spacing is 2. At least t travels distance at least $1/2$, hence $d_2^2\ge t/4$ against this orbit. Against D, reverse triangle inequality on the traceless parts gives a fixed squared distance at least $(\sqrt{5/2}-\sqrt2)^2$. For sufficiently small t the first lower bound therefore holds against the union. No smaller power than four is possible. The argument also works on D by varying two masses and using its positive diagonal excess.

The [Lean file](Isolate.lean) verifies scalar absorption and exponent controls. The locality, compactness and limiting cap arguments are on paper.
