# 105 · From joint feasibility to the exact iid price

[Network and T-join](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Network.md) · [Odd cuts](../bank/README.md) · [Actual records](../probes/README.md) · [Inverse test](../inverse/README.md) · [Graph ceiling](../graph/README.md) · [Cost of correction](../harmonic/README.md)

**Result.** For arbitrary spectra, orientations, and common linear preparation constraints the joint price can be certified by a family of linear lower tests. On a finite menu the number of outer real coordinates needed by the quadratic reduction is exactly the negative index on the allowed changes of population. This number can be much smaller than the number of shapes. The test has a continuum version with an explicit error. In particular, for the W–D table one real coordinate suffices, and is necessary in this method. It recovers all the price lost by separate edge charges in 104.

## 1. What a legal single draw is

Let S be a compact space of legal records and $\mathcal P$ a nonempty compact convex set of Borel probabilities on S. Use a continuous symmetric kernel K, and write $I(p)=K(p,p)$ for its integral on independent slots. Use the compact shape space, K and trace convention of [72](../../consistency/charge/README.md) for the unrestricted problem. A single point of S may include an entire legal wiring and a matrix. If the graph is empty of requirements, every compact shape is allowed. No perfect-matching constraint is inherent in the variational objective.

For clarity consider first one record consisting of a perfect matching M in checkpoint 10, followed by emission of a matrix. Let the endpoint be drawn with fixed probabilities $w_i$. For incidence $(i,e)$ the conditional shape law may be prescribed or allowed to range freely on a specified compact fibre $S_{ie}$. One may take every fibre to be the **entire** allowed compact matrix domain. Then a proposed incidence and shape population consists of nonnegative measures $\mu_{ie}$, conditional on choosing i, of mass $x_e$ at both ends. Its exact common-law test is
$$
 \sum_{e\ni i}x_e=1,\qquad \sum_{e\in\delta A}x_e\ge1\quad(|A|\text{ odd}),\qquad
 \operatorname{supp}\mu_{ie}\subseteq S_{ie}.
$$
Also check any prescribed conditionals and linear observations. To prove sufficiency decompose x by Edmonds into a law of perfect matchings. Given the selected edge at i use $\mu_{ie}/x_e$ for the shape, with zero slots ignored. All endpoints can be filled at once by conditional independent sampling and retained. The emitted law is exactly $\sum_i w_i\sum_{e\ni i}\mu_{ie}$. This construction imposes no further cross-endpoint shape relation. If the two endpoints must give the **same** shape on a used edge, require equality of their conditional measures and draw once per used edge. For general allowed pairs use one supported coupling per edge, necessary and sufficient by the same construction. Additional simultaneous relations among different edges must enter S itself or the general test of 102. With the compact preparation domain the induced sets of laws are compact by continuity and closed constraints.

For a linear price f on shapes, with free fibres and no additional observations, the minimum $\ell(f)=\min_{p\in\mathcal P}E_p f$ is therefore the minimum matching with edge costs $\sum_{i\in e}w_i\min_{S_{ie}} f$. Use conditional means for fixed emission, or minimize jointly on the edge for a required pair. [101 §4](../bank/README.md) gives the T-join alternative for allowed broken wires. With finitely many additional constraints $E_p a=b$, replace f by $f+\lambda\cdot a$ and take the supremum after subtracting $\lambda\cdot b$. This is exact by separating the compact convex attainable set of moments and costs plus the upward cost ray at every value below the minimum. Feasibility of b forces a nonzero cost coefficient. Attainment of the multiplier need not hold. When no shape restrictions or graph are supplied, $\ell(f)=\min_S f$. None of these linear tests alone computes a quadratic iid price.

## 2. An exact dual with an error budget

Suppose a comparison H has
$$
 H(p)=\|U p\|^2-\|V p\|^2+E_p f,\qquad |I(p)-H(p)|\le\epsilon
$$
on the common set, where $Up=E_p u,\ Vp=E_p v$ for continuous finite vectors. Put $Y=V\mathcal P$ and
$$
 B(y)=\sup_x\{\ell(f+2x\cdot u-2y\cdot v)-\|x\|^2\},\qquad
 F(y)=\|y\|^2+B(y).
$$
Then
$$
 \boxed{\quad \min_{p\in\mathcal P} I(p)\ \in\
 \left[\min_{y\in Y}F(y)-\epsilon,\ \min_{y\in Y}F(y)+\epsilon\right].\quad} \tag{1}
$$
For an entrywise lower comparison alone use the lower direction. A larger outer domain containing Y gives the same minimum.

Indeed, for fixed y minimize $H(p)+\|y-Vp\|^2$. The objective is convex in p. At a minimizer q, first variation makes q minimize the linear cost $f+2Uq\cdot u-2y\cdot v$. Taking $x=Uq$ gives equality in the square completion for the positive feature. This proves the inner equality, including on lower-dimensional faces. Minimizing in y now proves (1). For exact H, minimizers are precisely the inner minimizers at minimizing y, necessarily $Vq=y$. In particular the minimum is attained by a **single** legal population. A retained sample from a distribution on populations would give a different objective. Maximizing the original price follows by changing sign. Connectedness gives every intermediate value, so there is also an exact test for any proposed price.

For a finite simplex cover in the y variables use any certified lower values $B_j$ at the vertices $y_j$. For $y=\sum\lambda_j y_j$ within one simplex,
$$
 F(y)\ge\sum\lambda_j(\|y_j\|^2+B_j)
       -\sum_{j<k}\lambda_j\lambda_k\|y_j-y_k\|^2. \tag{2}
$$
This follows from concavity of B as a minimum of affine functions of y. The loss is **exactly** the displayed variance when an inner minimizer works at every vertex. Thus a ball of radius r covering that simplex costs at most $r^2$. The quadratic right side can instead be minimized exactly by projecting onto faces. This is a dual bound, even when different matching optimizers realize the separate vertex tests. The negative coordinates prevent using those separate minima without their common y.

On a finite menu choose an origin $p_0\in\mathcal P$ and a basis for $D=\operatorname{span}(\mathcal P-\mathcal P)$. Split the real form K on D by inertia and absorb the affine part into f. This gives exact H with $\dim v$ the negative index. Fewer additive negative coordinates are impossible in such an identity. The equality on a relatively open set fixes its quadratic part on D, and any negative subspace meets the kernel of a lower-dimensional V. This lower bound concerns exact quadratic convexification. It does not govern entrywise lower certificates with slack.

## 3. Continuum and unrestricted converse

On the compact space Z of 72 the inequalities in (1) converge to equality for **every** $\mathcal P$. For one explicit scheme take a finite Frobenius cover of radius $u/2$ with centers $z_i$, and continuous weights proportional to $(u-\|z-z_i\|_F)_+$. Use the matrix $K(z_i,z_j)$ on their mean weights and split by inertia. This gives an error
$$
 \epsilon\le 2\big(7(.215\cdot32+.045\cdot128)(1024u)^{1/4}+.94u\big)
$$
by the root matching argument of [80 §1](../../realization/controlled/README.md), including singular, repeated and nonreal roots. Alternatively approximate K uniformly on Z by real polynomials and split the monomial matrix. The degree can be selected by exact semialgebraic comparisons. All linear tests are on the original population constraints. No iid assumption within one record is needed.

For the unrestricted sign let S be Z and allow all probabilities. Nonnegativity of the limit of the lower bounds is necessary and sufficient for the crossing. A single negative realized compact law transfers back to the original domain by 72. The exact finite-list alternative of 103 does not need a limiting approximation. The curvature cost in [106](../harmonic/README.md) explains why a uniformly bounded exact positive-minus-negative lift cannot provide this particular global proof even with arbitrarily many features.

## 4. Exact repair of the graph failure

Use the W and D of 104 in one star. On the 26-vertex simplex use trace-four price **excess**. Let p have total mass a on W, deviations u from its uniform share $a/10$ there, and deviations v from $(1-a)/16$ on D. For the agreement incidence matrix A write $B=A-J/2$. Then
$$
 I=8\|u\|^2+10\|v\|^2+5u^\top Bv+\frac{26}{25}a(1-a).
$$
The first three terms are a positive definite quadratic Q on the centered vectors since $\|B\|^2=8$ and $8(5/2)^2<80$. In fact $Q\ge (9-\sqrt{51})(\|u\|^2+\|v\|^2)$. The only negative direction needed is the sector mass, with $Vp=\sqrt{26/25}\,a$. In a rescaled outer coordinate $t\in[0,1]$, the inner problem is exactly
$$
 \min_p\left[Q+\frac{26}{25}\{t^2+(1-2t)a\}\right]
 =\frac{26}{25}\min(t^2,(1-t)^2).
$$
The zero positive-feature dual vector attains it, since the cheapest side can be uniform. Formula (2) is exact separately on $[0,1/2]$ and $[1/2,1]$ with just three vertices total. Thus the price $47/50$ is certified with exactly the two uniform equality laws. The separate conflict-payment dual stops at $554/607$, short by $47/50-554/607=829/30350$. In the encoded D law all sixteen complementary imbalances are free under the full frame menu.

A uniform perturbation of every pair price by at most e therefore leaves a necessary condition for any strict saving on this perturbed contact model,
$$
 (9-\sqrt{51})(\|u\|^2+\|v\|^2)+(26/25)a(1-a)< e.
$$
It applies also to conditional cells whose pair prices, self cells included, obey these enclosures. For mass in further cells one must retain their actual cross payments. This is not a reduction of arbitrary shapes to 26 labels.

[Exact tests](check.py) · [Second reader](replay.py) · [Ledger](slices.csv) · [Lean](Slice.lean) · [Checks](check.log) · [Replay](replay.log) · [Dependencies](lean.log). The general dual and limiting proofs are written mathematics.
