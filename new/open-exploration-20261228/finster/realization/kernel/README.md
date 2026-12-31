# 76 · A finite hierarchy for the full matrix price

[72 · compact excess](../../consistency/charge/README.md) · [31 · relative flag gaps](../../descent/flags/README.md) · [26 · real-product rank](../../joint/cutoff/README.md) · [75 · disjoint tests](../order/README.md) · [Rate ledger](rates.csv)

**The unrestricted finite-witness error improves from $O(n^{-17/15})$ to $O(n^{-7/6})$.** There are matching upper and lower optimization problems with explicit discrepancy. The new exponent uses only twelve covering coordinates, including where two absolute spectral levels coincide and a product develops complex roots. The constants make this an asymptotic result. The finite problems are exact specifications, not computations at their enormous general sizes.

Use the compact z of Report 72 with $\|z\|_F=2$, $\tau z=\operatorname{tr}(z)/4\ge0$, at most two positive and two negative eigenvalues. For product eigenvalue moduli $r_i$ set
$$
 K(z,w)=.215\sum r_i^2-.045(\sum r_i)^2-.94\,(\tau z)^2(\tau w)^2 .
$$
Write $I(\nu)=\iint K\,d\nu\,d\nu$, δ for the minimum and $\delta_n$ for the minimum on at most n atoms with arbitrary weights. Both exist. Report 72 proves the sign equivalence to the actual problem at $7/172$ and conversion back to mean trace one, including the zero-trace boundary. In particular $\delta_n\le0$ for $n\ge10$.

## 1. A quadratic estimate that ignores a rotating eigenspace

Write $D(z,w)=(K(z,z)+K(w,w))/2-K(z,w)$. Suppose reference Hermitian matrices $z_0,w_0$ have Frobenius norm two and **equal squares**. No common eigenbasis is required. Their product is normal, since the common square commutes with both factors. For
$\|z-z_0\|_F,\|w-w_0\|_F\le e$ one has
$$ D(z,w)\le 33 e^2. \tag{1} $$
Indeed $\sum r_i\le4$ by Schur triangularization, phase alignment and Cauchy. The trace penalty in D contributes a nonpositive square. Hence
$$ D\le.215\left(\tfrac12\|z^2-w^2\|_F^2+
         \|zw\|_F^2-\sum r_i^2\right). $$
The first norm is at most $8e$. In a unitary Schur basis of zw its departure term is the squared norm of the strict upper triangle. In this same basis the normal product $z_0w_0$ has equal squared masses crossing each initial coordinate cut in both directions, by summing the corresponding diagonal entries of the commutator. Summing the three cuts shows its strict upper squared mass is at most three times the lower one. Its lower norm is at most $\|zw-z_0w_0\|_F\le4e$. The departure is therefore at most $(1+\sqrt3)^2(4e)^2$. This proves (1). In particular exact rotations of a block with opposite equal magnitudes incur zero departure even when its roots are nonreal. Arbitrarily small perturbations of a multiple root require no numerical root tracking in (1).

## 2. Partition only what can cost something

Fix integer $h\ge2$. Start with **any** finite list of compact points and minimize I over its weights, breaking ties by smallest support. K on the retained list is strictly positive on nonzero zero-sum vectors. Otherwise a two-sided mass variation lowers the price or slides to the boundary at constant price. The same property holds on each sublist. This argument does not assert strict positivity of K on the entire space.

Call a point regular when its relative opposite-sign magnitude gap Δ of [31](../../descent/flags/README.md) is at least $1/h$. On any sublist with nonnegative real product spectra K equals
$$ .17\langle\operatorname{Sym}^2 z,\operatorname{Sym}^2 w\rangle
 -.26\langle\wedge^2 z,\wedge^2 w\rangle-.94(\tau z)^2(\tau w)^2. $$
The positive index is at most 100, so the sublist has at most 101 members. Apply the pencil and Haar flag argument of 31. Nothing in the pencil requires positive trace. The same sign order and the common flag event of probability $(\Delta/192)^{12}$ force these product spectra, including the padded zero slots by continuity. There are six padded sign words. Integrating the count gives at most
$$ B_h=606(192h)^{12} $$
regular atoms, which will be kept exactly.

Every other point admits an opposite pair $+a,-b$ with $|a-b|<2/h$. The remaining two lines have eigenvalues $c,-d$ allowing zeros. Replace b by a, then scale back to norm two. These changes together cost at most $4/h$ in Frobenius norm by the reverse triangle inequality. The new triple of magnitudes $(\sqrt2 a,c,d)$ with the rescaling lies on the positive octant of a two-sphere of radius two. Divide by its largest coordinate and round the other two ratios down on a grid of h intervals of length $1/h$ (use the last interval for one). Renormalize. This costs at most $2\sqrt2/h$ since normalization to radius two is 2-Lipschitz on a fixed face with pinned coordinate one. This uses $3h^2$ types.

For the two remaining **ordered lines**, use the first two steps of the flag construction. A Haar ordered pair of lines belongs to the event for a given pair when the first displacement has perpendicular length below $1/h$ and, after the shortest two-plane rotation, the second has perpendicular length below $1/h$ in the complement. By the uniform simplex of squared complex coordinates the event has probability $h^{-6}h^{-4}=h^{-10}$. Each rotation differs from identity in operator norm by at most $\sqrt2/h$. On our finite list choose a maximal disjoint family of these events. It has at most $h^{10}$ centers. Every event intersects a selected one. Via a common pair in the intersection, a unitary within $4\sqrt2/h$ of identity maps the two given lines to their center lines in order. Conjugation costs at most $16\sqrt2/h$ in Frobenius norm.

The two-plane left over from these lines may rotate **without a grid**. For every member of a given cell the reference square is identical, since the remaining block squared is scalar. Total displacement is at most $(4+18\sqrt2)/h<30/h$. There are at most $M_h=3h^{12}$ such cells. Thus within any cell, by (1),
$$ D(z,w)\le 29700/h^2. \tag{2} $$
A negative value of D would be allowed in the estimate. On the active support D is positive at distinct points. In particular two different exactly square-matched points cannot occur there.

## 3. A uniform finite converse

For arbitrary integers $m\ge1,\ n\ge B_h+M_h+m$,
$$
 \boxed{0\le \delta_n-\delta\le 29700/(mh^2).} \tag{3}
$$
In fact for the reduced finite law with exceptional mass α the cost of compression is at most $29700\alpha^2/(mh^2)$. For each exceptional cell of mass p sample $k=1+\lfloor mp/\alpha\rfloor$ conditional points of weight $p/k$ (do nothing at $\alpha=0$). Keep all regular atoms. Mixed interactions match in expectation. The expected error is the sum of $p^2/k$ times mean D in each cell, by [72 §3](../../consistency/charge/README.md). Now $p^2/k\le p\alpha/m$. Some one realized iid table is at least this good. Take finite inputs approaching δ by weak density and continuity. Minimizing on those inputs could only improve them.

Use $h=\lfloor(n/(2(606\cdot192^{12}+3)))^{1/12}\rfloor$ when at least two, and use the remaining budget for m. This gives the claimed exponent. [rates.csv](rates.csv) uses the slightly larger safe budget $n=2(606\cdot192^{12}+6)h^{12}$ with $m=n/2$. Keep the earlier single-cell and 15-dimensional bounds whenever stronger. A strict normalized saving η in the physical problem forces a finite violation whenever the error is below $7\eta/752$, by 72. Conversely if $\delta_n=0$, every improving reduced finite witness of compact saving s must satisfy $\alpha\ge h\sqrt{ms/29700}$ for this cutoff. This concerns the law after weight minimization. The bound is uniform over all splits and all unbounded trace-four spectra.

## 4. A lower hierarchy using joint extensions

At any h,m allow $B_h$ singleton labels and $M_h$ other labels, with fixed nonnegative masses $p_i$ summing to one, optimized as outer variables. For each nonsingleton give it $k_i\ge1$ with $k_i\ge mp_i$ and $\sum k_i\le M_h+m$ over these labels. The assignment $1+\lfloor mp_i\rfloor$ always works. Omit zero labels.

Use one random array of **actual compact matrices** with $\max(4,2k_i)$ slots per label (four for singletons). The joint distribution is invariant under separate slot permutations in each label. Each singleton repeats one matrix. Require (2) for every pair with the same nonsingleton label. Require the realized K matrix to be PSD on the zero-sum subspace. Repetitions are permitted. Impose any finite menu of these additional tests:

1. For labelled slots demand factorization on disjoint groups of specified bounded semialgebraic readings, including the two disjoint K readings at order four. Use distinct indices even for identical labels.
2. For a function of an anchor array, the expected product with the next reading K of two fresh slots, drawn with independent label weights p, equals its expectation times the proposed price c. One may also use K of a fixed existing slot against one fresh slot in this identity. In that case the controller can measure the existing matrix.
3. At each fixed root slot, the matrix of expected products of a vector of readings of that root and one fresh slot with the same vector at a different fresh slot must be PSD. This can be tested after multiplying by any specified nonnegative function of the root. Here fresh labels are averaged independently. Include ordinary pair PSD tests and the rooted collision covariance test of 75 (by including the constant feature).

Use only tests which fit the given number of slots and bounded semialgebraic readings with algebraic constants. The objective c is the expected K of two fresh slots. Every reduced finite law from §2 embeds with these tests by independently drawing in the indicated cells. For test 2 every active point has constant potential c by mass variation. Test 3 gives a conditional outer square. These statements hold on a minimizing sublist of an arbitrary finite input, even if it does not globally minimize. Hence the infimum b of the array program is at most δ. A finite array and finite test list give a semialgebraic problem by replacing its law by a convex combination with at most one more atom than the number of scalar expectations, then symmetrizing (use the permutation-averaged readings in this reduction). Indeed the barycenter of a bounded subset of a finite-dimensional space lies in its convex hull by relative interior of the closed hull, or restriction to a proper supporting face of full measure and induction. Matrix root multiplicities use the encoding in 72.

On **every** realized array take one point per singleton, and the first $k_i$ slots in each other label, retaining the mass of each label equally within it. The empirical iid price is at least $\delta_n$. Its expectation differs from c by just the same-index corrections $\sum p_i^2 E D_i/k_i$, with D now evaluated at two different slots of the same label. Only exchangeability was used here. Consequently
$$
 \boxed{\delta_n-29700/(mh^2)\le b\le\delta\le\delta_n .}
$$
Using $2k_i$ instead doubles the sampling budget and halves the bound. Recording the running maximum of the lower bounds and minimum of upper bounds gives monotone convergence. This is an actual price hierarchy at order $O(n)$, with uniform error. No minimal finite terminating order for the strengthened hierarchy follows. Even the exact optimal sign can require a limiting argument when δ is zero. [75](../order/README.md) excludes any finite answer for the disjoint-only version and explains why test 3 matters.

[Exact constants](check.py) · [Independent scalar and symbolic checks](replay.py) · [Lean](Rank.lean) · [Logs](check.log) · [Second reader](replay.log) · [Axioms](lean.log). The covering and probabilistic reductions are written proofs.
