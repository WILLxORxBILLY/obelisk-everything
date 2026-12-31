# E · Continuous conditioning and prediction

Use physical probability units and the Euclidean norm on $X=2H$ above the diagonal. Other coordinate choices change the singular values. For schedule $P$ the exact measurement matrix is
$$ C_{(t,i),(a,b)}=\sum_{p,q=1}^m u_p(i)u_q(i)\lambda_{pq}^t u_p(a)u_q(b),\quad a<b,$$
with D's sine vectors and eigenvalues. This follows by diagonalizing path adjacency on both sides. The two orientations cancel the factor $1/2$. Equivalently each entry is a killed-walk transition probability. Only columns $b-a\equiv t\bmod 2$ occur. Put $B=4^{\max t}$ and let $M_s$ be the matching parity block of $BC$. The complete singular spectrum squared, including nullity on the domain, is the roots with multiplicity of
$$ \prod_{s=0,1}\det(B^2 z I-M_s^TM_s). $$
This gives an integer prescription at every size. Formation by path counting and rational root isolation avoids assuming that the time signals are orthogonal. For full rank the sharp unrestricted Euclidean inverse price is $1/\sigma_{\min}$ by the SVD, attained on a minimizing direction. On a square design the maximum norm price is the largest absolute row sum of $C^{-1}$. Opposite signed extremizers at the same noisy record show minimax sharpness. The linear results apply locally inside an interior fibre, with noise small enough for both extremizers to fit.

## A finite design problem solved exactly

Each group lists zero-based cuts at a tick. The first five designs below all use exactly ten reads by tick four.

| Design on six bins | Groups | Smallest singular value | Maximum norm gain |
|---|---|---:|---:|
| A | 012 / 01 / 012 / 01 | 0.002687912 | 384 |
| Best on 012 with this rhythm | 012 / 01 / 012 / 12 | 0.003904350 | 296 |
| Best three installed | 023 / 02 / 023 / 23 | 0.013190587 | 584/5 |
| Centered bands | 0123 / 123 / 12 / 2 | 0.017597856 | 86 |
| Best with free locations | 0123 / 123 / 13 / 2 | 0.019753139 | 248/3 |

Here best means maximizing the smallest singular value. The third row is also optimal when the rhythm is relaxed with three installed. [bench.py](bench.py) enumerates all parity-feasible subsets, respectively 9, 90, 150 and 44,100 candidates for fixed, rhythm, three installed and free. Other parity splits have zero minimum. Repeated taps waste rank. For each reported interval the floating SVD merely proposes endpoints. Exact fraction-free leading minors count the inertia of the shifted Gram matrix. Sylvester tests exclude competing blocks below the lower endpoint. For survivors a polynomial gcd with the winning characteristic polynomial has a root in the bracket, which contains only one distinct winning root. This proves optimality including ties. [Data](bench.json) include all ten singular enclosures of width at most $5\cdot10^{-13}$ for each design and extreme values through $m=12$ for three families.

These optima need not solve the discrete design problem. With $Q=4$ the first three gaps are $1/1024,1/256,3/512$ by exhaustive fibre enumeration. The third reaches the universal corner ceiling $2G_5/4$ and also reaches it for $Q=2,3,5$. The second already attains the two-atom ceiling. Enumeration uses multisets, including repeated atoms. The row and column lists define the fibre, and each minimum has positive witnesses in the data.

## Bounds at scale

Through tick $d=m-1$, even all cuts suffer the corner gap of B. With tick sizes $0\le\rho_j\le1/4$ each step is $(1-4\rho_j)I+4\rho_j S$ for the standard step $S$. Earlier times still miss the corner, and at $d$ the entire response is multiplied by $\prod_j4\rho_j$. Thus this change cannot improve worst corner attenuation.

Even arbitrary times and arbitrary scalar laziness leave an exponential continuous inverse price for $r$ readings. Restrict symmetric matrices to sine modes with both indices between $n/3$ and $2n/3$. Their dimension is $n^2/18+O(n)$ and $|\lambda|\le1/2$. Impose a zero diagonal at all standard times $0$ through $\lfloor n/40\rfloor$. These are fewer constraints than unknowns for large $n$. Normalize a nonzero solution to unit $X$ norm. Every later standard read is bounded by $2^{-\lfloor n/40\rfloor}$ by Frobenius contraction on this subspace. Every lazy read is a convex combination of standard reads. This argument gives a common small direction for **all** times, including for a schedule chosen adaptively along a zero record. For a positive real fibre around the uniform triangular table, scaling by a sufficiently small constant times $n^{-2}$ suffices by mixed differences. A fixed-$Q$ adversary cannot generally make that perturbation.

Conversely with free tap locations and $r$ reads an $\exp(O(m))$ price suffices by tick $m-1$. To see this first use all taps. Set $x_t^j(i)=H_t(i,i+j)$ and pad by zero. For $j>0$,
$$ 4x_{t+1}^j(i)=x_t^{j+1}(i-1)+x_t^{j+1}(i)+x_t^{j-1}(i)+x_t^{j-1}(i+1).$$
At zero the right side is $2(x_t^1(i-1)+x_t^1(i))$. Solve left to right for band $j+1$ through time $m-2-j$. In the weighted maximum norm with weights $2^{-i}$, inversion of the two-term sum costs at most two by the geometric series. For input error one this gives $B_0=1,B_1\le4,B_{j+1}\le8B_j+6B_{j-1}$ for the band errors through time $m-1-j$. Undoing weights and doubling for $X$ costs at most $2^m$, hence a bound $20^m$. Select a basis by D's exchange rule. The additional maximum norm loss is at most $2r$. In Euclidean terms the selected minimum singular value is at least the all-row minimum divided by $2\sqrt{2}r$, by the Frobenius bound on the expansion matrix. This determines the best free-location log price within $O(\log m)$ from the full Gram spectrum. A closed asymptotic base for the specified left installation remains open.

A simple alternative with $r$ reads is [central](pairfold.py), taking $m-t$ consecutive taps starting at $\lfloor t/2\rfloor$. After removing earlier bands the block has entries $\binom t{i-a}$ by [first arrival](../06/Walk.md). Its determinant counts disjoint paths of $t$ steps of increment zero or one from consecutive starts to equally shifted ends. Intersecting families cancel by exchanging tails at the first collision in a fixed order. Disjoint paths preserve order and a common step pattern gives at least one such family. This proves invertibility. It uses more installed positions than A.

## Predict only what is needed

For a future scalar row $w$, square full rank $C$ and absolute tap error $\epsilon$, the exact unconstrained price is $\epsilon\|wC^{-1}\|_1$. With a symmetric norm ball $\|X\|\le R$ the minimax error becomes
$$\sup_{\|x\|\le R,\ \|Cx\|_\infty\le\epsilon}|wx|
=\inf_z\big(R\|w-zC\|_*+\epsilon\|z\|_1\big).$$
Opposite inputs at zero give the lower bound. Extend the functional on $(x,Cx)$ by Hahn–Banach with the maximum of the two rescaled norms to obtain the right side and a linear estimator. On a finite fibre instead take half the greatest prediction difference among records at distance at most $2\epsilon$. Feasible midranges attain this. These are task-specific tests. An already recorded tap costs only its read error. A very late residual can be dropped with error at most $R\cos(\pi/n)^t/\sqrt2$ for Euclidean $X$. Yet by C two corner preparations exponentially close through the deadline differ by order $n^{-4}$ at the peak. Predicting even that one future expectation to smaller error can require resolving the early exponential gap.

## Scope of the observable

The [Dec 21 substitution test and physical source](../06/Walk.md) remain unchanged. An endpoint-respecting continuation preserves ties. This particular generator breaks them. [Local second-order curvature and the I/II mixing counterexample](../04/Geometry.md) concern a different scalar. Reconstruction by a measured history licenses computing it afterward given adequate precision. There is no assumption of a supplied permanent, Wilson phase density, marked trajectory, or physical realization of exact expectations.
