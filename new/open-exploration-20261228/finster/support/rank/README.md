# 19 · A whole-support rank threshold, sharp at ten

[Price and compact reduction](../mixed/README.md) · [Incidence and equality](../triples/README.md) · [Balanced probes](../../structure/higher/README.md) · [Lean](Support.lean) · [Axioms](lean.log)

Let C be the **actual** pair price from Report 15 at $\kappa=7/172$, with physical operators divided by their positive traces and multiplied by four in C's arguments. The positive index of a support is the supremum of the numbers of positive eigenvalues of its finite C matrices. This depends on the supplied price. It is separate from rank nine of the centered symmetric-square feature on the fifteen unsigned profiles.

**Theorem.** For all balanced spectra, allow arbitrary dependence of radius, trace and oriented plane. If the positive index is at most ten, $L\ge47/50$ and equality forces W, up to a common unitary. In particular **any ten normalized points** obey this bound with arbitrary masses and radii. More generally every balanced failure carries at least eleven strictly positive eigenvalues on one finite subset. The rank bound at W is sharp. We have no eleven-point improving example.

## Reduction to stationary supports

Discard nonpositive traces and reweight as in Report 15. Use probabilities on normalized shapes. The transformation preserves the sign of a strict violation in the needed direction. If a support admits a law of finite price at most $47/50$, minimize L over probability laws on that closed support. Existence holds also on the full normalized admissible set. Indeed
$$
 L\ge \beta\|\mathbb E |X\rangle\langle X|\|_{\rm HS}^2
 \ge\frac\beta{16}(\mathbb E\|X\|^2)^2,\qquad \beta=7/50
$$
by Report 15, with $\|X\|^2=\operatorname{tr}(X^2)/4$. A minimizing sequence is tight, weak limits remain admissible and the continuous nonnegative kernel gives lower semicontinuity. The first variation at a minimizer of price c gives potential at least c everywhere in the allowed set and equal to c on the support. Continuity here follows by dominated convergence since the pair cost is at most $16\|X\|^2\|Y\|^2$. In fact the minimizing support is compact. On its linear span the second moment operator is positive definite, since annihilating the law annihilates the support. With smallest eigenvalue $\sigma>0$ on that span, the potential bounds $\beta\sigma\|X\|^2$ from above.

At such a minimizer the kernel $C-c$ on the support is PSD by the bounded-density variation argument in [Report 15](../mixed/README.md#an-unrestricted-compact-test-with-whole-support-constraints). Thus C itself is PSD there. If its positive index is at most n, represent it by vectors in $\mathbb R^n$ via the ordinary Gram construction. Their mean has squared norm c, positive by the moment bound. All vectors lie on the affine hyperplane where their product with that mean is c. By compactness and Carathéodory in dimension at most $n-1$, **at most n** of the original points realize this mean, hence the minimum. One can discard redundant vectors until the remaining ones are affinely independent. They are then linearly independent by the hyperplane condition. In particular this reduction applies to an arbitrary equality law if it too minimizes on its own support.

For a strict violation one may alternatively first find a finite violation by truncation and finite approximation, then minimize the weights there. This yields positive weights p with
$$ C p=c\mathbf1,\qquad C>0,\qquad
 c=\frac1{\mathbf1^T C^{-1}\mathbf1},\qquad p=c C^{-1}\mathbf1 . $$
Here $C>0$ means positive definite. This gives an exact finite alternative for **all** spectra, including split ones. Conversely any finite admissible tuple satisfying these matrix tests with positive p and $c<47/50$ is a counterexample. In the unbounded-size alternative the search has no a priori terminal N.

## Diagonal cost of independent sampling

For any allowed normalized shape put $g_i=\sqrt{\det X_i}$ (zero at deficient rank). The AM–GM bound on root moduli gives $C_{ij}\ge\beta g_i g_j$. Put $U=\sum p_i g_i$ and
$$ D_i=C_{ii}-\beta g_i^2
   =(1-\beta)\operatorname{Var}(\operatorname{eig} X_i^2)
       +\beta[(\operatorname{tr}(X_i^2)/4)^2-g_i^2]>0.$$
Equal absolute eigenvalues would violate inertia or the positive trace. Thus every such stationary N-tuple satisfies
$$
 0<p_i\le\frac{c-\beta g_i U}{D_i},\qquad
 N\ge\mathbb E_p\frac{D_i}{c-\beta g_i U} . \tag{1}
$$
This counts self pairs with their actual probabilities. It uses neither equal weights nor any packing premise.

For balanced spectra $g_i=a_i-1,D_i=4a_i$. Put $A=\sum p_i a_i=1+U$. Unclipping the averaged discriminant and dropping the variance gives
$$
 c\ge 1+A^2/5-(1-\beta)(A-1)^2
$$
by the first two angular Gram kernels with radial weights $\sqrt{a_i}$ and $a_i$. This exceeds $47/50$ on $1\le A<2$, with difference $(2-A)(33A-20)/50$. Hence $A\ge2$. The same row calculation gives $a_i<54/7$. Strictness also holds on continuous stationary supports, since the excess over the determinant bound is positive on a neighborhood of each self pair.

The function $4x/(c-\beta U(x-1))$ is strictly convex on the allowed interval. Apply Jensen to (1),
$$
 \boxed{N\ge\frac{4A}{c-(7/50)(A-1)^2}\ge10.} \tag{2}
$$
Equality at ten requires $c=47/50,A=2$ and all radii equal. Then Report 14 gives W. Conversely on W, $C=8I+(7/50)\mathbf1\mathbf1^T$ has rank ten. Any original minimizing law on that support before compression also has to be W. Indeed W's potential is c on the original minimizing support since the mean Gram vector is unchanged. The [strict W insertion test](../../structure/higher/README.md) excludes every other balanced point. Alternatively that test follows from the analytic switch for probes and strictness at an interior price. The trace extension gives constant trace one.

## Consequences for a search

Every finite balanced strict failure can be reduced by changing weights and taking subsets to one with all of the following properties.

* $C>0$, $C^{-1}\mathbf1>0$ entrywise and $\mathbf1^T C^{-1}\mathbf1>50/47$.
* $2<A<1+\sqrt{47/7}$ and every $a_i<54/7$. There are at least eleven points. At $A\ge5/2$ at least seventeen are needed for strict improvement. At the exact demicube both sides of (2) are sixteen.
* Radius and direction are dependent by Report 15. The incidence matrix has a quantitative lower bound in every ambient direction by [Report 16](../codes/README.md#4-excluding-every-five-dimensional-hyperplane-with-stability).
* A support with both conditional reversals must reach above $3362/961$ in a. The 26-ray theorem and the local neighborhoods of both configurations are independently forbidden.

The reversal statement requires a qualification for the reduction step. Minimizing weights over a finite set can destroy conditional symmetry. The cutoff applies to the resulting weights if they have this symmetry, or directly to any uncompressed symmetric law. The inequalities of this report do not extend (2) to split spectra. For them the valid spectral count is (1).

## Split spectra with determinant no larger than the word value

**Second theorem.** The same conclusion at index at most ten holds for arbitrary spectra with $g_i\le1$, i.e. determinant at most one after normalization to trace four, including rank-deficient points. Every strict violation of index at most ten must therefore involve both some splitting and some determinant above this threshold. These may occur at different points.

Write $s=64S,\ t=16T,\ d=t-s$. These are averages of the variance, squared mean, and their difference in reverse order for product root moduli of the trace-four shapes. From [the audited global theorem](../../residual/README.md) and the putative price,
$$
 3s/2+d/2\ge17/10,\qquad s+(7/50)d\le47/50.
$$
They imply $d\ge1,s\le4/5$. To force equality we prove $s\ge(2/5)(1+d)$ for the compressed minimizing tuple. This will suffice since equality in the global theorem already characterizes W.

**A four-root inequality.** On each pair write d and s with subscripts. Then
$$
 d_{ij}\le g_i g_j+2s_{ij}.
$$
Equivalently for four nonnegative numbers r,
$3\sum r_i^2-(\sum r_i)^2+4\sqrt{\prod r_i}\ge0$.
Minimize on the simplex. On a boundary this follows from Cauchy. At an interior critical point $6r_i+2\sqrt{\prod r_j}/r_i$ is independent of i, giving at most two distinct values. For multiplicities two and two the expression is twice the squared difference. For one and three scale to $x^2,1,1,1$, giving $2x(x+2)(x-1)^2$. Taking the four root moduli gives the claim without any reality or simplicity hypothesis.

Put $G=\sum p_i g_i$, $V_i=s_{ii}$ and
$$ K_i=V_i-\tfrac25(d_{ii}-g_i^2)\ge V_i/5.$$
The off-diagonal inequality then gives
$$
 s-\tfrac25 d+\tfrac25 G^2\ge\sum p_i^2 K_i .
$$
We will show at each point
$$
 p_i^2 K_i\ge \tfrac45 p_i(1+Gg_i)-(1+G^2)/25 . \tag{3}
$$
Summing at most ten rows yields at least $(2/5)(1+G^2)$, proving the desired inequality.

**Diagonal control.** Suppress i. Write the four eigenvalues as $1+R\pm h,1-R\pm k$ with $R\ge1$, $0\le h\le R+1,\ 0\le k\le R-1$, including padded zero slots. Put $x=h^2,y=k^2$. Direct expansion gives
$$\begin{aligned}
  1+a&=1+R^2+(x+y)/2,\quad g^2=((1+R)^2-x)((1-R)^2-y),\\
  d_{ii}-g^2&=8R(y-x),\\
 K&=4R^2+(2R^2+46R/5+2)x+(2R^2-46R/5+2)y+(x-y)^2/4 .
\end{aligned}$$
For $R\le9/4$ we claim $K\ge4(1+g^2)$ under $0\le g\le1$. Then (3) is just the sum of squares $(2p-1/5)^2+(2pg-G/5)^2\ge0$ with this lower bound.

* At fixed y, K increases with x, since $y\le(R-1)^2$. For $1<R\le3/2$ put $g_0=(1+R)\sqrt{(R-1)^2-y}$. Concavity gives $4g\le4g_0\le4(R^2-1)-2(R+1)y/(R-1)$. The coefficient of y in K at zero x is at least $-73/10$ while $2(R+1)/(R-1)\ge10$. Hence $K\ge4(1+g)\ge4(1+g^2)$. At $R=1$, $y=g=0$.
* For $3/2\le R\le9/4$ let $Y=(R-1)^2$, $b=2R^2-46R/5+2$, $K_0=4R^2+bY+Y^2/4$ and $c_0=-(b+Y/2)/(R+1)^2$. At $x=0$ we have $K=K_0+c_0g_0^2+(Y-y)^2/4$. Here $K_0>4,c_0>0,K_0+c_0>8$. The [three sign certificates](diagonal.csv) give ascending numerator and denominator coefficients after $R=(6+9z)/(4+4z)$, all positive through the leading terms. Since $g_0^2\ge g^2$, interpolate the two endpoint bounds at $g^2=0,1$.
* For $R\ge9/4$, $V\ge4R^2-2(R-1)^2\ge137/8$ by expanding V (its y coefficient is $2(R^2-3R+1)\ge-2$). Hence $K\ge17/5$ and $C_{ii}=(43/50)V+(7/50)(1+a)^2>21\cdot47/50$. Nonnegative off-diagonal price and stationarity imply $p\le1/21$. After completing the G square, the slack in (3) is at least $1/25-4p/5-3p^2/5>0$ throughout that range.

Thus the compressed minimum is W. For an uncompressed equality law the two inequalities giving $d\ge1$ alone would not force equality. Instead apply compression to that law's own support as above. Its C kernel is PSD with rank at most ten, and the W tuple spans it. Any point Y in that support has potential c against W. If it is distinct from the ten, its Gram vector is an affine combination of theirs. Adjust the ten positive weights by a small multiple of those affine coefficients and put that new mass on Y. This yields another minimizer. Move until one of the ten weights first vanishes, possible since the coefficients sum to one. The remaining at most ten points must again be W up to a unitary by the same proof (or choose minimal support in the moment fiber, retaining Y by maximizing its weight). In particular Y is a balanced word-spectrum point. Strict W insertion then puts it among the original ten. This proves equality for all such supports.

[check.py](check.py) verifies the expansions and signs, including a second rational interpolation pass. [Lean](Support.lean) checks the scalar reductions in both the balanced and split cases. [Arithmetic log](check.log) · [Axiom log](lean.log). The finite rank reduction, minimization on supports and the four-root critical point argument are written proofs.
