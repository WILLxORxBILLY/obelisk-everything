# Appendix A · Compressing a witness

## A1 · Keep only the tested cross terms

Let $S$ be translation by one date on a stationary two-sided law. Put $w_h=E B_0 C_h$, so $(w_{-1},w_0,w_1)=(g,c,i)$. For even $q>0$ let $P_q$ be conditional expectation onto the $S^q$-invariant sets. For a mixture of period $p$ one simply averages shifts by $jq$, $0\le j<p/\gcd(p,q)$, on each trajectory.

**Theorem 15.1.** The following are equivalent for a given menu.

1. A finite realization exists with C period dividing $q$.
2. Some stationary saturated law matches the observations and
$$
 E B_0 P_q C_h=w_h
$$
at each **specified** BC offset among $-1,0,1$.

One can take W order dividing $12q$. If the second law is already cyclic of period $p$ divisible by q, one can keep period $p$. Neither the original C spectrum nor all of w need survive.

**Proof.** Necessity is immediate. Put $\mu_t=P_q C_t$ and $r_t=(1+\mu_t)/2$. These are q-periodic random arrays. Use an auxiliary uniform threshold U independent of the old paths in the construction. Give C a plus when $U\le r_t$. This common threshold maximizes each neighbor product conditional on the invariant sets. The agreement probability is $1-|r_t-r_{t+1}|$. Using $1-U$ on odd sites minimizes each product with agreement $|1-r_t-r_{t+1}|$. Both formulas follow by intersecting two intervals. Evenness allows the second coupling across the join. Both constructions are stationary since a one-step shift just exchanges the role of U and its reflection in the second coupling.

<!-- page -->

## A2 · From projection to a decision

The old mean $e$ lies between the two averaged extrema. Mix the couplings with one constant weight to recover it. Both give new conditional mean $\mu_t$ given the entire old path. No BC entry in the menu changes, by hypothesis. At every lag $E A_0 P_q C_h=k$, by averaging shifts by q and saturation (the mean ergodic theorem, or finite averaging for cyclic laws). The other entries involve only A and B. Symmetrize globally for fairness. This constructs a replacement law. No threshold source is required during operation.

Use the q consecutive C signs and the current A,B pair as vertex. Shift C cyclically, allowing all four next A,B pairs. Stationary edge masses balance. Impose total mass one, the given moments and AC at q residues. This rational flow LP is exact. Every simple cycle has length $l d$ for a C rotation period $d\mid q$ and $1\le l\le4$ since a phase can occur with only four label pairs. Decomposing the circulation therefore gives common order dividing $12q$. If the old paths have common period p divisible by q, the constructed triples are already p-periodic on a finite alphabet. Keep them directly. This proves 15.1.

**Computing minima.** The least *even multiple* needed for C is exactly the least even q satisfying the test. The dimension $d_C$ of the real span of C shifts is at most q. It can be strictly smaller. Given any such bound, test $d_C=1,\ldots,q$ in increasing caps by [13 A1–3](../13/DECISION.md), and periods from 1 through $12q$ by cyclic LP with unrestricted C. The latter tests use all p-letter triple words and saturation on p residues. Optimize separately. A witness of least order need not have been obtained by the rank search. All these tests allow cancellations between different words.

<!-- page -->

## A3 · An algebraic cutoff from the input

**Theorem 15.2.** Construct a forced finite graph from a balanced saturated block as in [14 A1](../14/MODES.md), retaining the union of edges which can be positive. Empty feasibility rejects. A larger certified graph also suffices. The following rational calculation, when successful, bounds the **least sufficient** C rank and decides finite existence.

In each recurrent component form $D(z)_{ue}=[u=\mathrm{head}(e)]-z[u=\mathrm{tail}(e)]$. Send a basis of $\ker D(z)$ to triples by the tail labels A,C,B. For every ordered pair of resulting vectors $x,y$ from the same component form the row
$$
 (x_A y_C^*,\ x_C y_A^*,\ x_B y_C^*),\qquad f^*(z)=f(1/z).
$$
Combine rows over components. Over $\mathbb Q(z)$ require column three in the span of the first two with **one common pair of coefficients**. Only this identity is used. When no BC offsets are requested A1 already works with $q=2$.

Record the nonzero elimination pivots used to solve the kernel equations and all denominators in those bases and the final identity, including reflected factors. Clear Laurent powers of z. Take q the lcm of two and the orders of roots of unity among their zeros, including pivot numerators. This is effective. For each polynomial of degree D, test cyclotomic divisibility through $2D^2$, since $\varphi(n)\ge\sqrt{n/2}$ by the prime power product. Identically zero rows add no exceptions.

[transfer.py](transfer.py) checks the rational identity on examples, after reducing the images to bases. [phase.py](phase.py) implements the q-flow using [Report 13's graph](../13/predict.py). [cutoff.py](cutoff.py) uses the smaller exact exception set proved next. For the class in A5 the modulus follows directly from its equation.

<!-- page -->

## A4 · Why the factorization works

Take **any finite solution**. Along each orbit the vector of edge indicators satisfies $D(S)X=0$ by conservation under translation. At a mode z its Fourier coefficient belongs to the evaluated kernel. Away from recorded exceptions this kernel is spanned by the evaluated basis, by elimination. On the unit circle the star is conjugation. By bilinearity the row identity holds for a coefficient against itself. One may sum over orbits with their preparation weights. There are no cross products between different orbits.

Saturation kills the aggregate AC and CA coefficients at all nonconstant modes by discrete Fourier inversion. So BC vanishes at every nonexceptional mode other than $z=1$. Thus w is q-periodic. Projection leaves **all** its entries unchanged. Apply 15.1. Conversely a successful LP is a realization. The procedure need only bound replacements of finite witnesses. No compactness step identifying a stationary law with a periodic one has been used.

**Sharper implementation.** On a strongly connected component let d be its period. The only possible rank drops of D are at $z^d=1$. A left null vector satisfies $v_{\rm head}=zv_{\rm tail}$. A nonzero value propagates everywhere, forcing $z^l=1$ on each closed walk of length l. Equivalently take path lengths $a_i$ from a root and take the gcd of $a_i+1-a_j$ over edges $ij$. These differences sum to each cycle length, and the cycle gcd divides every difference by closing both paths back to the root. Conversely $v_i=z^{a_i}$ works at those roots.

At any full-row-rank point, choose a locally nonsingular minor. Every kernel vector extends continuously along the circle by solving with its free entries fixed. The identity, valid away from finitely many points, passes to the limit unless a final coefficient has a pole. Thus only the component periods and cyclotomic poles of the two reduced coefficients need enter the even lcm. The executable procedure uses this bound.

This test can coexist with [14 A2–5](../14/MODES.md). That result constrains both endpoints of a line by positivity and primitive conjugates. Here even a plane in the AC coordinates can be harmless if B is coupled correctly. On the unrestricted triple graph the ranks of the first two and all three columns are 2 and 3. Failure gives no verdict.

**Why even q matters.** An alternating C with $e=-1$ and independent A and B has zero cross terms at every lag. Projection to an odd q passes the cross test. The neighbor constraint forces alternation on every point, impossible at odd period. Evenness also does not grant preservation of individual lag laws outside the menu. The conditional construction redistributes C, including its higher moments.

<!-- page -->

## A5 · A branching plane with a sharp order

**Theorem 15.3.** Suppose $2+d-a+j-f=0$. For full data feasibility is equivalent to the following linear conditions with $r=(1+e)/2$.
$$
\begin{gathered}
 0\le a,r\le1,\quad b=0,\quad d=-a,\quad f=1-a,\quad j=-f,\quad g=i=-c,\\
 |k|\le r,\qquad |c|\le1-r,\qquad |k|+|c|\le a .
\end{gathered}
$$
Minimum order is two for $a=1$, four otherwise. Minimum C rank is one for $|e|=1$, two otherwise. Project the conditions for omitted coordinates when the defining equality is enforced.

**Proof.** Twice the slack is $E(B+B'+A'-A)^2$. Thus $(1+S)B=(1-S)A$. Generically column three equals column one times $(1-z)/(1+z)$. Directly, $w_h+w_{h-1}=k-k=0$. Apply 15.1 at two. The AB product flips on each edge. From $(A,B)=(x,-x)$ one must go to $(x,x)$, then to $(y,-y)$ with y arbitrary. Hence the tile words are $A=(x,x), B=(-x,x)$. Averaging adjacent positions gives the first line above, with $a$ the repeat probability of consecutive tile signs.

After replacement C is constant on mass r and alternating elsewhere. On a tile orbit constant C contributes only to k among $k,c$. Alternating C contributes only to c. The magnitude in either case is the absolute mean of the tile signs, at most their repeat fraction by averaging $(x+y)/2$. This proves necessity.

<!-- page -->

## A6 · Realization and a comparison with the old face

Spend masses $|k|,|c|$ on repeated tiles with oriented constant and alternating C respectively. Choose orientations to obtain the desired signs. Spend another $a-|k|-|c|$ on repeated tiles, the remaining $1-a$ on alternating tiles. Split those two residual budgets to fill $r-|k|$ with constant C and $1-r-|c|$ with alternating C, averaging both orientations. All AC lags equal k. Global sign symmetry gives fair releases. The resulting orders divide four. Flipping AB excludes odd orders, and order two requires a single repeated tile. A single C mode forces $C'=\pm C$ with common multiplier. This proves both minima.

The strictly noisy input
$$
 (1/2,0,0,-3/4,3/4,1/2,1/4,0,-1/4,0)
$$
has the full eight-vertex branching tile graph at depth one, an AC plane in the [earlier test](../14/MODES.md) and positive slack in all sixteen transforms of the following equality. Changing g to $1/8$ violates the new test. See the [two inputs and plans](data/phase.json) and [symbolic controls](data/transfer.json).

**A second surface.** Recall [14 B1–3](../14/WINDOWS.md),
$$
 L_t=(A_t+A_{t+1}+B_{t+1}-B_t)/2,\quad
 \delta=1+(a-d+f-j)/2-k .
$$
For saturated laws
$$
 D_{ts}=L_t^2-L_t C_s\ge0,\qquad E D_{t,t+h}=\delta+(w_h-w_{h-1})/2 .
$$
The sign inequality uses the integrality of L. At $\delta=0$ every finite orbit mixture has all D zero, by summing over the period. This forces w constant. A7 sharpens the common period result to an exact **individual** period test.

<!-- page -->

## A7 · Preserve a prescribed clock

**Theorem 15.4.** At $\delta=0$ a target fits period p exactly in the sense of an order dividing p iff it belongs to the projected convex hull of these rows.

* Closed p-step walks on $(A,B)$ with $L\in\{0,1\}$, taking $C=+1$.
* For even p only, cycles of $p/2$ tiles $A=(x,-x), B=(-x,-x)$, with independently oriented alternating C. Take one row per possible even number of tile sign changes, including zero.

**Proof.** Any orbit with nonzero L must have C constant with that sign. Reorient all three signs and use the first rule. The rest have $L=0$. Inspection gives exactly the second tile pattern up to rotation. Thus odd p is finished. For even p apply 15.1 at two using the constancy of w. It preserves p. The replacement again has all D zero. Constant C rows are covered by the first rule. Alternating C rows are neutral. Their AB feature averages are
$$
 b=0,\qquad d=-a=\Pr(x=y),\qquad f=d-1,\quad j=1-d .
$$
They have no BC correlations because B is constant in each tile. Their aggregate AC is zero since it alternates with the lag while the constant C rows already give a flat profile. Thus independently averaging the two C orientations loses nothing. Every even change count up to the tile count occurs by alternating along that many edges then repeating. Conversely both types of rows are saturated with zero slack. Mix at the preparation and symmetrize.

For arbitrary p merge partial walks with the same start, end and accumulated integer moments. There are polynomially many such keys in p. For least p stop by twelve, using the seven simple active cycles and four neutral corner mixtures of [14 B2–3](../14/WINDOWS.md). This bound also covers infeasibility. The solver retains an actual representative word for each key.

<!-- page -->

## A8 · Twelve is needed by a single noisy input

Use the following ten fractions in the report order.
$$
 \left(\frac{119}{704},\frac{31}{192},-\frac{31}{192},-\frac{103}{704},
 -\frac{119}{704},\frac7{352},-\frac{259}{264},-\frac{31}{192},
 \frac{695}{1056},-\frac{31}{192}\right)
$$
The [rational certificate](data/phase.json) gives eight weighted rows of length twelve. For each $p<12$ it gives coefficients $u_0,\ldots,u_{10}$ such that $u_0+\sum_j u_j(1+x_j)$, with coordinates numbered from one, is positive on this target and nonpositive on every row in A7. [Independent replay](checks/dual.py) maximizes the additive price over closed walks for each starting vertex and enumerates all neutral tile words. It checks the mixture directly at every residue. This finite proof uses neither a floating-point tolerance nor an assumption that a period must divide twelve.

![Shorter clocks excluded by normalized separating prices.](atlas/01.png)

The [fixed input of 14 B7](../14/WINDOWS.md) is $(2,2,2,3,1,2,1,2,3,2)/4$. The same checks give minimum four. Indeed $f\ne j$ excludes one and two, and odd period would require $e=1$. Both inputs have least C rank two. Arbitrarily large endpoint ranks in other representations of the fixed input do not change either minimum.

<!-- page -->

## A9 · A positive local test with a false periodic Gram

**Theorem 15.5.** For every $H\ge1$ a strictly noisy rational input with $\delta=0$ passes the following relaxation but has no saturated stationary sign law.

* Require full-support probabilities on length $H+1$ triple blocks, balanced and saturated internally.
* Require a joint periodic PSD Gram of **all translated block indicators**, preserving the local inner products on every common window, the constant, shift, overlap identities, and AC at every offset. No joint positivity is required for events whose union does not fit in one window.

Take $N=4H+2,\ u=1/(2H+1),\ \epsilon=1/(32N^2),\ s=(1-\epsilon(1+u))/4$. Begin with actual N-periodic words, uniform phases and a common fair sign. Give mass $\epsilon$ to the seam of [14 B6](../14/WINDOWS.md). With zero-based time and $B^0=-^{2H}+^{2H+2}$ take
$$
 A_t=(-1)^t B^0_t,\quad C=-^H+^{2H+1}-^{H+1},\quad B=-B^0.
$$
Counting the two constant runs gives $r_h=E A_0 C_h=u$ for $|h|\le H$, $\delta=-u,\ c-g=2u$. Put mass $\epsilon u$ on independent fair signs at all N sites, giving full support and $\delta=1$.

Allocate s each to four families. In the first two start all plus and in the second family flip A at one uniform position p. In the third and fourth use alternating A of either phase with B,C plus and in the fourth flip C at one uniform position. Index unchanged copies by the nominal position too. Each family has flat AC, zero slack and $c=g$. The mixture has $\delta=0,\ c-g=2\epsilon u>0$. This contradicts [14 B1](../14/WINDOWS.md) for stationary saturated signs.

<!-- page -->

## A10 · Complete the Gram but fail the law

Write the Gram as $F M F^\top$, with columns of F the evaluations on the words and M initially diagonal with their weights. Condition on the two auxiliary orientation bits, the common sign and the alternating phase. Work before averaging these sectors. Write $a_p$ for the coefficient vector selecting the A pulse at p minus its nominal base, and $b_q$ for the corresponding C pulse minus its base. Add to M
$$
 \sum_{p,q=0}^{N-1}\frac{\epsilon}{4}(u-r_{q-p})
 (a_p b_q^\top+b_q a_p^\top).
$$
Each donor row has off-diagonal absolute sum at most $N\epsilon<s/N$ and unchanged diagonal. Strict diagonal dominance gives positivity. Row sums are unchanged. Nonzero corrections require cyclic separation greater than H. A function supported in a window sees a pulse difference only if the pulse lies inside. Thus products inside any one window remain exact. Linear shift and overlap identities hold on columns, and averaging sectors makes the Gram stationary.

On A at p and C at q the two sign differences multiply to four. Hence the correction is precisely $\epsilon(u-r_{q-p})$. B never changes in either difference. All AC lags are now k. This gives an exact finite periodic Gram with rational entries. Some distant event products must violate probability constraints. In particular, nonnegative joint probabilities for every edge with every C site would give the impossible nonnegative D array by cyclic summation. Explicitly, at lag $H+2$ the penalty is $-2\epsilon/N$. Only the seam changes w. The two C jumps sample B at positions $N-2$ and $2H-1$ with signs minus and plus, respectively. See [exact checks](data/details.json).

The targets vary with H. Their bit lengths are $O(\log H)$, so this relaxation alone can require exponentially long windows in input bits. The gap $2\epsilon u$ is of order $H^{-3}$. The separate sharp $H^{-1/2}$ approach in [14 B4–6](../14/WINDOWS.md) concerns distance to the equality hull under the balanced window test. No matching rate for the stronger relaxation is claimed. Neither family defeats an input-dependent computable cutoff. [Exact example generator](counter.py).
