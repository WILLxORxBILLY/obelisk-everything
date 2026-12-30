# 31 · Counting interleaved spectra by ordered eigenvectors

[Positive index](../../joint/cutoff/README.md#2-an-index-bound-in-a-region-of-positive-real-products) · [Cubic exclusion](../interleaved/README.md) · [Examples](gaps.csv) · [Sign controls](check.py) · [Quartic replay](replay.py) · [Lean](Flags.lean)

The Grassmannian weight in Report 26 vanishes as soon as the smallest positive magnitude fails to exceed the largest negative. This report gives a second count which works even arbitrarily far inside that region. It degenerates only at **equal nonzero magnitudes of opposite signs** or in a limit of such relative gaps. The constants are for a structural reduction and do not give a practical enumeration.

## Statement

Use the actual crossing price C on trace-four coordinates. For each Hermitian shape X put
$$
 \Delta_X=\min\left(\{1\}\cup
 \left\{\frac{|a-b|}{\max(a,b)}:a,-b\in\operatorname{spec}X,\ a,b>0\right\}\right).
$$
Any finite list with positive definite cost matrix satisfies
$$
 \boxed{\displaystyle\sum_X(\Delta_X/192)^{12}\le600 .}
$$
There are no probability factors in this sum. In particular for any supplied $\Delta_X\ge\epsilon>0$ the finite alternative in [Report 19](../../support/rank/README.md) becomes a bounded real-algebraic test. One may use this bound together with the stronger cap count wherever available. For $(6,-3,2,-1)$ the old weight is zero and $\Delta=1/3$. For $(8,-3,-2,1)$ it is zero and $\Delta=1/2$. In a diverging sequence of positive definite witnesses **the fraction of points** at every fixed positive relative separation must tend to zero. Conversely [Report 30](../interleaved/README.md) forces more than $1/250$ of the **probability** of a stationary witness on $d_X>1/5600$, where $\Delta_X\ge d_X$ by ordering. Counting and mass can differ.

## A pencil without an absolute condition number

First consider nonsingular X and Y. Sort magnitudes $a_i,b_i$ decreasingly and suppose their sign words agree, with signs $\sigma_i$. Write $X=\mathrm{diag}(\sigma_i a_i)$ and $Y=U\,\mathrm{diag}(\sigma_i b_i)U^*$. Rephase the ordered eigenvectors as desired. We show that the product has all four eigenvalues real positive whenever
$$
 s=\Delta_X+\Delta_Y>0,\qquad \eta=\|U-I\|_{\rm op}\le s/40.
$$

Choose a lower triangular L with ones on its diagonal such that $P=UL$ is upper triangular. In column j cancel the rows after j using the trailing principal block of U. Its inverse has norm at most $1/(1-\eta)$ by compression of $U-I$. The column correction has norm at most $\eta/(1-\eta)$. Hence
$$
 \|L-I\|_F\le\sqrt3\,\eta/(1-\eta)\le2\eta,\qquad
 \|P-I\|_F\le4\eta
$$
by unitary invariance and $\eta\le1/20$. For $A=\mathrm{diag}(1/a_i)$, $B=\mathrm{diag}(b_i)$, the entries of $A^{1/2}(P-I)A^{-1/2}$ and $B^{1/2}(L-I)B^{-1/2}$ are no larger in modulus than the corresponding original entries by triangularity. Their operator norms are at most $4\eta$. Thus after congruence by P the pencil $Y-t X^{-1}$, for $t>0$, differs from the diagonal pencil $\mathrm{diag}(\sigma_i(b_i-t/a_i))$ by a Hermitian error bounded on both sides by
$$
 \pm(8\eta+16\eta^2)(B+tA).
$$
Indeed expand each scaled form $(I+E)^*\mathrm{diag}(\sigma)(I+E)$ and bound the two linear terms and one quadratic term. This is the step that accommodates arbitrary magnitude ratios inside either matrix.

At each sign break k put $c_i=a_i b_i$ and test at $t=\sqrt{c_k c_{k+1}}$. Here
$$
 \sqrt{c_{k+1}/c_k}\le\sqrt{(1-\Delta_X)(1-\Delta_Y)}\le1-s/2 .
$$
Consequently every $|c_i-t|/(c_i+t)$ is at least $s/4>8\eta+16\eta^2$. Scaling the forms by $(B+tA)^{-1/2}$ proves inertia agrees with the diagonal pencil at every such t, by a nonsingular straight-line perturbation. At zero and at sufficiently large t the same agreement follows immediately from the endpoint inertias. As t increases through each consecutive interval, one whole constant-sign block of the diagonal pencil flips. The change in positive index has absolute value the block length. In the actual pencil each singular time can change the index by at most its nullity, bounded by the multiplicity of that determinant root by multilinearity of columns in an adapted basis. The block lengths sum to four. The determinant has degree four, hence all product roots are positive, including possible multiplicity.

Pad missing slots to two of each sign, assigning the zero slots any fixed order after the nonzero slots. For singular shapes replace successive zeros by signed magnitudes $\varepsilon,\varepsilon^2,\ldots$ in that order. The relative gaps converge to the defined value, with opposite zero-slot gaps tending to one. Under a strict norm inequality the pencil argument applies eventually. Limit products have nonnegative real spectrum by continuity of polynomial roots. These auxiliary matrices need no trace adjustment for the pencil lemma.

## Incidence volume and count

Draw one ordered Haar unitary reference basis. For a fixed ordered eigenbasis define its event by the following sequential construction, with $\rho=\Delta_X/192>0$. At the first step require the random first column to have perpendicular length below $\rho$ relative to the chosen first line. Rephase it to positive overlap. Rotate the first basis vector to that column in their two-plane, fixing the orthogonal complement. In the rotated remaining basis repeat for the second and third columns. The last column is fixed up to phase. Each rotation differs from identity in operator norm at most $\sqrt2\rho$ by the chord bound. Conditional on the columns already selected, the remaining ordered basis is Haar in the complement. In complex dimension n the probability at each step is $\rho^{2(n-1)}$. Indeed a normalized vector of independent complex Gaussians has squared coordinates given by independent exponential variables divided by their sum. Conditioning on the sum of the last $n-1$ exponentials and integrating the exponential tail of the first gives that probability. Hence the event has measure $\rho^{12}$.

Two eigenbases in this event, compared through the **same reference**, differ after rephasing by at most $3\sqrt2(\Delta_X+\Delta_Y)/192<s/40$. Within any one of the six padded sign words the lemma therefore applies to every pair. The real-product index bound of Report 26 gives at most 100 points in each word since the price there is a difference of Gram matrices with positive part of rank at most 100. Average the count over the reference to prove the theorem. Arbitrary choices of bases in repeated eigenspaces work.

## Where the method must stop

Rotate just two opposite eigenvectors of X of magnitudes a,b by angle $\theta$ to obtain Y. In this block the product determinant is $a^2 b^2$ and its trace minus $2ab$ is
$$
 (a-b)^2-(a+b)^2\sin^2\theta .
$$
For $0<\sin^2\theta<1$ the trace exceeds $-2ab$, so the roots cease to be real precisely when $|\sin\theta|>|a-b|/(a+b)$. For $(7,-3,1,-1)$ arbitrarily small nonzero rotations in the last two slots already do this. Thus there is no uniform real-product neighborhood on the resonance set. This sharp obstruction concerns the index argument. It does not produce an improving law. The cubic bound of Report 30 covers entire laws in this regime without any real-root premise.

The [primary checks](check.log) cover the order counts, constants and resonance thresholds. [Replay](replay.log) independently uses rational noncommuting products and exact polynomial root counts for each sign order. The uniform argument is the proof above. [Lean](lean.log) verifies the scalar perturbation bounds and resonance factorization.

## Removing complete frames before applying any mass test

There is a useful exclusion for **genuinely mixed** supports, including singular or interleaved spectra. Normalize positive traces as in Report 30. Put $c_*=47/50$. Suppose that, as measures,
$$
 \mu=(1-r)P+rQ,\qquad 0\le r\le1,
$$
where P is any mixture of complete uniform W frames in arbitrary orientations. This condition can be checked by a finite linear program on finite lists. Use one column per ten-point subset with the word spectrum and five antipodal, pairwise anticommuting generator axes, matching the shapes up to simultaneous conjugation by [Report 07](../../structure/planes/README.md) and [word rigidity](../../geometry/README.md). Maximize the total column mass dominated by the given weights. Each incidence column has ten entries $1/10$. On entirely balanced lists one may also use columns for complete uniform D frames, checked by simultaneous unitary equivalence. For continuous laws we require an actual submeasure, with no discretization.

For every admissible normalized point Y, [Report 22](../../joint/split/README.md) proves $\int C(X,Y)dP(X)\ge c_*$. For D the corresponding statement is restricted to balanced Y by [Report 16](../../support/codes/README.md). Integrate against Q and P separately. Bilinearity gives
$$
 L(\mu)-c_*\ge r^2(L(Q)-c_*).
$$
Hence every strict improvement **survives every such removal** and its deficit increases by at least $1/r^2$ for $r>0$. At $r=0$ strict improvement is impossible. An exact stationary witness of lower value cannot itself contain a full frame of an allowed type, since averaging its constant rows over the frame contradicts the insertion test.

In particular write h for the original probability on $d_X>1/5600$. Any W component lies there. For a strict improvement one must have
$$
 h-(1-r)>r/471
$$
for **every** removable mixture by Report 30. Thus adding any collection of full W frames to a law in the excluded small-cap region, even with arbitrary relative orientations and independent draws from the resulting marginal, cannot defeat W. If the entire residual Q is small-cap, the actual price exceeds $c_*+r^2/500$ for $r>0$. This covers mixtures with a large separated population which the raw $1/471$ criterion would miss. A law mixing W frames only has equality just for a single W law. Indeed equality forces almost every two frames to have cross price $c_*$, and Report 22 forces their supports to coincide.

On a balanced list remove W and D frames as allowed above. If a fraction p of what remains lies on a rotated copy of the twenty rays of [Report 27](../observer/README.md), then $L(Q)\ge (97/100)p^2$ by restriction to that part and pair nonnegativity. This even allows the angular tolerance in Report 27 on the conditional law. Thus any strict improvement requires $p<\sqrt{94/97}$, with arbitrary radii on and off this set. For constant-potential balanced witnesses of strictly lower price one has the stronger $p<94/97$ by integrating just those rows. These are size-independent support tests. Neither the W/D removal nor the flag count completes the unrestricted comparison.
