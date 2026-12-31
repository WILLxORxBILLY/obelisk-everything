# 91 · Joint assignment, weighted prefixes and a finite obstruction test

[Compact reduction 72](../../consistency/charge/README.md) · [Finite stationarity 19](../../support/rank/README.md) · [Total split payment 88](../../survivors/fourier/README.md) · [Beal 69](../../consistency/selector/README.md) · [Fresh signs 77](../../realization/probes/README.md) · [Profile prices 84](../../survivors/observer/README.md)

**Results.** There is a necessary and sufficient sign test on a *single finite matrix* for the existence of a cheaper population somewhere in the unrestricted domain, with no upper bound asserted on matrix order. It uses joint cofactors and has an explicit size bound in terms of the saving of a support-minimal witness. There is also an exact common experiment connecting two peer obstructions to Finster prices. With equally weighted calls and fixed one-call laws on a star, all the minimum prefix prices admit one common realization. With weights from the Beal record followed by a second equally likely branch, the sharp four-vertex frontier has two incompatible endpoints. The examples distinguish a product law, conditional independent draws from a retained assignment and independent assignment of the individual marks.

## 1. A test for every strict improvement

Use the compact normalized excess of 72. Here $z_i$ are arbitrary Hermitian $4\times 4$ matrices of either inertia count at most two, $t_i=\operatorname{tr}(z_i)/4\ge0$, $\operatorname{tr}(z_i^2)=4$. Use all four moduli $r_\ell$ of the eigenvalues of $z_i z_j$, with multiplicity. Set
$$
 K_{ij}=.215\sum r_\ell^2-.045(\sum r_\ell)^2-.94\, t_i^2t_j^2.
$$
This matrix retains the actual angular, radial, splitting and diagonal interactions. Its diagonal is at most $B=2.72$ since $\sum r_\ell=4$ on the diagonal. Entries are real and symmetric. The reduced optimization uses $q^TKq$ for a probability q. In particular the weights of pairs cannot be fitted independently.

**Equivalence.** A strict improvement over $47/2752$ at $\kappa=7/172$ exists iff for some such list
$$
 \det K<0,\qquad \operatorname{adj}K\ \text{is entrywise nonnegative}. \tag{1}
$$
Every inclusion-minimal improving list passes (1), with strictly positive off-diagonal cofactors. Every proper principal submatrix of that list is PSD. All these assertions allow arbitrary orientations, spectra and rank defects.

**Proof.** By 72 a strict saving transfers to a strictly negative compact law and conversely. A negative finite law exists whenever a compact negative law does, by continuity and finite approximation. Restrict to a minimal subset admitting negative energy, and minimize over its weights. The minimizer p is interior and $Kp=-s\mathbf1$ with $s>0$. On the zero-sum subspace K is positive definite. Indeed first and second variations give stationarity and nonnegativity, and in a null direction the energy would be constant out to a proper face.

Now K is positive semidefinite on *every whole coordinate hyperplane*. A vector supported there with negative value could be rescaled to coordinate sum one, since a zero-sum vector cannot have negative value. Join it to p and stop at the first boundary of the simplex, even if the rescaled endpoint has negative coordinates. The segment cost is $-s+\lambda^2 d$ with $d\ge0$, hence the boundary value is strictly negative, a contradiction. Thus every proper principal block is PSD, a stronger requirement than testing the nonnegative orthant alone.

The decomposition into the span of p and the zero-sum subspace is K-orthogonal. Hence the inertia is $(n-1,1)$ for n labels, and the determinant is negative. Put
$$
 G=K^{-1}+pp^T/s .
$$
Then $G\mathbf1=0$ and G is PSD of rank $n-1$ by the same decomposition, or by $y^TGy=x^TKx$ for $x=K^{-1}y+p(p^Ty)/s$, whose coordinates sum to zero. Each diagonal cofactor is nonnegative by the proper principal result, so $G_{ii}\le p_i^2/s$. Cauchy gives $G_{ij}\le p_i p_j/s$, strictly for distinct indices since equality would force $e_i/p_i-e_j/p_j$ into the constant kernel. Hence $K^{-1}$ is entrywise nonpositive with strictly negative off-diagonal. Multiplication by $\det K$ proves (1). Conversely under (1) the vector $-K^{-1}\mathbf1$ is strictly positive by invertibility. Normalizing it gives an actual negative probability quadratic. Such a list cannot include a zero-trace point because every entry in that row would be nonnegative. Undoing the squared-trace weighting gives the required independent shape law.

**Quantitative threshold and its scope.** Deleting label i and renormalizing costs at least zero. The new cost is exactly $-s+p_i^2(K_{ii}+s)/(1-p_i)^2$. Consequently
$$
 \sum_i\frac{\sqrt{s}}{\sqrt{s}+\sqrt{K_{ii}+s}}\le1,\qquad
 n\le1+\sqrt{1+B/s},\qquad
 s\le\frac{B}{n(n-2)}\quad(n>2). \tag{2}
$$
The first two formulas concern $n\ge2$. The same discard argument on every *subset* gives $p_A^T K p_A\ge s(1-2\sum_{i\in A}p_i)$ for nonempty proper A, by testing its complement, with $p_A$ the weights retained on A without normalization. Here s is the saving after support minimization. Passing to a minimal improving subset may decrease the original saving. Thus (2) does not give a uniform $n^{-2}$ approximation theorem. Use [83](../../survivors/adaptive/README.md) for a prescribed initial saving.

As an exact test raise the normalized target artificially to $.94+h$ while keeping the physical price fixed. For W use $(n,d,T)=(10,8,3)$ and for D use $(16,10,7/2)$. On those lists the shifted compact matrix is
$$
 [dI-(d/n+h)\mathbf1\mathbf1^T]/T^2 .
$$
The last deletion passes precisely for $h\le d/[n(n-1)]$, and at equality all diagonal cofactors vanish, while the other cofactors are strictly positive. Formula (2) with the actual common diagonal in place of B is tight. The [four tests](facets.csv) are deliberate shifts. At the true target these two matrices have zero determinant and supply no negative example. The higher-order determinant signs in (1) are signed sums of products. An unsigned matching bound does not certify them.

## 2. One experiment on the actual comparison bank

Declare tags $1,\ldots,N$ of positive weights $w_i$, and give tag i a random mark $U_i$ on any subset of the five spokes of one F18 star. Prescribe its marginal $P_{ia}=\Pr(U_i=a)$. A common assignment is a joint law of all marks. In a prefix ending at k, **retain the assignment**, sample two tag indices independently with replacement proportional to their weights, use the marks of those indices, and supply fresh fair signs. Charge the physical word spectrum of 77 in normalized units. The tag law and signs are supplied instruments. The only common variable is the declared assignment. Distinct spokes meet, so the disjoint-edge term of 77 is zero. With $W_k=\sum_{i\le k}w_i$, put
$$
 B_{ka}=\sum_{i\le k} w_i 1_{U_i=a},\qquad
 H_k=\sum_{i<j\le k} w_iw_j1_{U_i=U_j}.
$$
The mean conditional independent price is
$$
 L_k=.14+\frac4{W_k^2}\sum_a E B_{ka}^2
     =.14+\frac4{W_k^2}\left(\sum_{i\le k}w_i^2+2 E H_k\right). \tag{3}
$$
Pooling the single-draw laws first lowers (3) by exactly $4\sum_a\operatorname{Var}(B_{ka})/W_k^2$. Equivalently it enacts a different pair experiment. This difference has no universal positive sign for arbitrary unreduced Finster lists. On the minimal support in §1 the analogous variance is always nonnegative for probability mixtures, by positive definiteness on zero-sum differences. There equality means the conditional probabilities themselves are constant almost surely.

On any finite list the full achievable vector of prefix costs is the image of the probability simplex on admissible assignments intersected with the marginal equations. A linear combination of prices has a lower certificate by giving tag functions $f_i$ whose sum on **every one assignment** is at most the corresponding combination of its deterministic prices. The certified value is $\sum P_{ia} f_i(a)$. Conversely finite linear programming duality gives the exact minimum by such functions when the marginal constraints are feasible. Restricting assignments separately per prefix can change the answer.

## 3. Equal weights admit all prefix optima at once

Assume unit weights and no extra restrictions on assignments. Write $m_{ka}=\sum_{i\le k}P_{ia}$, $\theta_{ka}=m_{ka}-\lfloor m_{ka}\rfloor$. Simultaneously for every prefix the minimum of (3) is
$$
 .14+\frac4{k^2}\sum_a(m_{ka}^2+\theta_{ka}(1-\theta_{ka})).
$$
Indeed for integer $b$ and $j=\lfloor m\rfloor$, $(b-j)(b-j-1)\ge0$. Equality of the lower bound demands that every load be rounded to one of the adjacent integers, with integer means unchanged.

For sufficiency send one unit from each tag i to nodes $(i,a)$ by arcs of capacity one. From each node $(i,a)$ an arc leads to $(i+1,a)$ or, at N, to a common sink. Give this arc integral lower and upper bounds $\lfloor m_{ia}\rfloor,\lceil m_{ia}\rceil$. The fractional flow with tag arcs $P_{ia}$ and onward flows $m_{ia}$ is feasible. Integral flows are exactly the simultaneous rounding assignments. Every feasible flow is a mixture of integral flows. To see this directly, the undirected subgraph of nonintegral arcs has no vertex of degree one by integral balances. Perturb around a cycle in opposite directions up to the next integer on some arc each way. The original flow is a convex combination of these two, each with fewer nonintegral arcs, proving the assertion by induction. Taking that mixture preserves every individual marginal. This is a construction on one family, independent of which prefix will be requested.

## 4. Papers' weighted matching on those same marks

[Papers 07, minimal conflict](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d696d519f0fdefc67c7717a0d192fe99adf7bfd9/new/paper-frontier/07/Triple.md#minimal-conflict-and-return-to-the-geometry) supplies rows $(1,1,2),(2,2,1),(2,2,1)$. Their permanent 24 violates the simultaneous product of pointwise row prices since $24^3>16\cdot29^2$. Here use the *same rows*, divided by their sums, as the three marginal mark laws on spokes $01,02,03$. Under independent mark preparation the probability of no repeated mark is exactly $24/(4\cdot5^2)=6/25$, since the disjoint all-distinct assignments are the permutations. The expected repeat count is $.3+.3+.36=.96$ by the separate dot products. Formula (3) gives $349/150$.

Under one common assignment with these same marginals the column means are $(1.05,1.05,.9)$. The minimum expected repeat count is $.1$ by §3. The [explicit twenty-part mixture](paper.csv) attains it with probability $.9$ of all-distinct marks, which is maximal since the third column has mean $.9$. Its mean conditional price is $703/450$. Pooling instead gives the one-product-law price $37/25$ in both experiments. The permanent measures only the all-distinct event of the independent preparation. The price depends on the full repeat count, including the cost three of a triple coincidence. This correspondence requires neither a permanent norm for the Finster matrix nor any assertion about the optimal unrestricted price of [Papers 08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d696d519f0fdefc67c7717a0d192fe99adf7bfd9/new/paper-frontier/08/Fixture.md).

## 5. Integration's common prefix obstruction with Beal weights

[Integration 16, service](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18936032358b522427480e8433bf87e50eba13ff/new/integration/report-16/03-service.md#theorem-164--a-sum-over-successful-prefix-dimensions) minimizes the sum of successful-prefix dimensions over one feasible family under its common failed-suffix condition. We reproduce the specific six-bin conflict of [the exact transport test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18936032358b522427480e8433bf87e50eba13ff/new/integration/report-16/transport.py). Upper triangular tables with row margins $(6,5,4,3,2,1)$ and column margins reversed give 25,532 tables in [the peer traversal](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18936032358b522427480e8433bf87e50eba13ff/new/integration/report-16/fold.py). Subtract the all-ones upper triangle. At each tick move either coordinate one step in either direction, holding blocked moves and sorting. Use integer sums instead of averaging, with cumulative upper-end taps $012/01/012/01$. Relative to actual probabilities, each tick-t difference is scaled by $21\cdot4^t$.

On the [nine selected packets](packets.csv), the first value is $-1$. The pairs $(2549,4731),(2780,5052)$ have common suffixes after two values and force distinct supports for consecutive second values $-2,-1,0$. With just two classical points the incoming point therefore encodes parity on this subset. The same statement holds for support lines in dimension two by orthogonality. Pair parity with the third symbol. The [six conflicts](conflicts.csv) with identical later suffixes connect every two of the four resulting vertices. Thus the third read needs four mutually separated outputs given the two-point predecessor. In particular the simultaneous dimensions at stages three and four cannot be $(2,3)$ under the peer convention that also counts the first advance. This argument concerns only those stages.

Now score that *same* complete graph by (3). In order $00,11,01,10$ allow only three output marks, still requiring different marks at the two ends with the same incoming symbol (pairs 1,4 and 2,3). Repeated marks on distinct symbols are the violated suffix conflicts. This is a soft penalty on the six edges. A three-mark assignment cannot implement the exact receiver.

For the [December 21 record](../../../beal/Experiment.md) at $m=2$ the conditional target for $J=0,1,2$ is $(3,3,1)/7$. In a new declared sampling test, present this in order $0,2,1$ on the first three tags. Append a fourth branch of equal mass to their union, giving weights $(3,1,3,7)$. The fourth branch and branch coin are supplied, not consequences of F18. Require uniform single-tag mark laws on the three spokes. Then for every common family
$$
 E H_4\ge3,\qquad 4 E H_3+3 E H_4\ge21 .
$$
If a repeat already occurs at the first three tags both costs are at least three. If absent there, the fourth must collide at cost at least seven. Both corners are possible. The assignments $0121$ and $0012$ give respectively $(0,7)$ and $(3,3)$, preserving same-symbol injection. Randomly permuting the three mark names makes each marginal uniform without changing any cost. Mixing the two prescriptions gives the entire efficient frontier. Thus optimizing each prefix alone would predict the impossible pair $(0,3)$. To express the tradeoff in actual normalized price units substitute
$$
 L_3=.14+4(19+2E H_3)/49,\qquad
 L_4=.14+4(68+2E H_4)/196 .
$$
This pinpoints the role of weights even without any extra restriction, since both inequalities already hold without same-symbol injection. The conditional price, observer dimension and permanent row price retain their separate definitions. No mechanism is inferred for selecting counts, enacting turns or actually delivering a suffix.

## Replay

[Generator](check.py) · [second reader](replay.py) · [all 81 placements](assignments.csv) · [Lean](Prefix.lean) · [native](Star.obl) · [check log](check.log) · [independent log](replay.log) · [axioms](lean.log).

Use the enclosing native and Lean environment. Run both Python scripts with assertions, or pass --write to the first to regenerate its five ledgers. The first reader enumerates the full triangular fibre and propagates the relevant packets by direct motion. The second checks those packets from scratch via the unfolded double-prefix recurrence of [84 §1](../../survivors/observer/README.md), then checks direct load prices and the two-eigenvalue facet calculations. The native control tests the three actual spokes coded by profiles 1, 2 and 7, reversing each judgment separately. The Lean controls prove six scalar and finite statements. The analytic sign test and integral flow construction are written proofs.
