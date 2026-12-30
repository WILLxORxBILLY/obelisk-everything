# 24 · A support test from the clock and an exact change of radius

[Native frames](../../frames/README.md) · [Count and clock model](../../support/mark/README.md) · [Balanced pair formula](../../support/codes/README.md#1-units-and-the-actual-pair) · [Whole-support variation](../../support/rank/README.md) · [Exact replay](check.py) · [Lean controls](Marks.lean)

Two independently drawn points of **one** law are essential here. For a fixed frame in the two-pair comparison algebra we prove the following.

* One positive diagnostic, computed from lag-two observations, can rule out **every** shared count law, even with no cap. When the diagnostic vanishes on the combined off-star event, it certifies the cap five in the model. The measurements then recover every count × axis × radius-bin mass. The entire axis record detects count support through ten and recovers count probabilities through eleven with a supplied cap.
* At the lower crossing, every exact independent Beal selector from the frame minimizes its own variational price at squared radius **one everywhere**. This allows arbitrary dependence of radius and sign on axis, count and history. We determine the sharp transition in bias and multiplier, including a phase with two different radii. These are optima **conditional on the unsigned marginal**.
* Dropping that marginal constraint altogether, on all fifteen Pauli axes in a common basis the lower crossing is won uniquely by a ten-word star up to change of basis. The proof permits arbitrary masses, signs, radii and trace. It also gives the switches on this class for $0\le\kappa<1/4$.

These results use the balanced two-eigenvalue family. The last one does not require any sampling model. None of the results forces general complex planes to be Pauli axes, or excludes arbitrary spectral splitting. The cost function is supplied. No new Obelisk rule is used.

## 1. A recorded mark and an unobserved count

Start with [Report 18, §§1–2](../../support/mark/README.md#2-one-dimension-and-one-bit) at $m=2$. Draw one nonnegative integer N per block, finite almost surely and independent of uniform actors. Use three conditionally independent histories for intersection dimension J and the two axes whose equality bit is H. Use a **fourth** independent history given N to transport a uniform axis in the original star. Record the result E and an optional mark R, such as a radius bin. The mark can depend arbitrarily on N, the fourth history and its output, with fresh auxiliary randomness. It cannot use the probe histories given N. Redraw the **entire block** independently at each block sample. In particular we never price two endpoints by sharing one count.

Write $z=5/8$, $l=3/8$, $w=-1/8$ and $F(v)=\mathbb E v^N$. The axis probabilities given $N=n$ are
$$
 v_n(e)=\begin{cases}(1+2z^n)/15 & e\text{ in the initial star},\\
 (1-z^n)/15 & e\text{ outside}.\end{cases}
$$
Put $O=1$ outside. The silent dimension row $L_n$ starts at $(0,0,1)$ and advances by the matrix with rows $(10,6,0),(8,6,2),(0,12,4)$ divided by 16. The equality probability is $q_n=(1+2z^{2n})/15$. We recover both transitions from [the native 240 turns](../../frames/Stars.obl) in [check.py](check.py). These are probabilities per **request** including silent requests.

For any tag event B measurable in $(E,R)$ let $d_B$ be the column of three joint probabilities for $(J,B)$ followed by the three for $(J,H=1,B)$. Set
$$
 c_n=(L_n,q_n L_n)^t,\quad
 d_B=\sum_{n\ge0}\Pr(N=n,B)c_n,\quad
 M=(c_0,\ldots,c_5)^{-1}.
$$
The six rows of the column sequence span the exponentials $u^n$ with nodes
$$
 \mathcal U=\{1,l,w\}\{1,z^2\}
$$
where juxtaposition denotes all products. Indeed the three J rows span the first three exponentials by the three distinct eigenvalues and the cyclic starting vector, and multiplication by $q_n$ supplies the other three. All six nodes are distinct. Thus M exists by Vandermonde. Its exact entries are [here](inverse6.csv).

**A cap test without a cap.** For any $B\subseteq\{O=1\}$,
$$
 \boxed{(M d_B)_0\le0.} \tag{1}
$$
In fact this number vanishes exactly when B contains no positive mass at counts six or greater. Taking $B=\{O=1\}$, vanishing is equivalent to $N\le5$ almost surely, since $\Pr(O=1\mid n)=2(1-z^n)/3$ is strictly positive for every positive n. This is an observable inequality for every proposed sampling law and a support equivalence for laws in the model.

**Proof.** In any such basis of d distinct nonzero nodes, write $u_i(n)$ for the ith coefficient of column n relative to columns zero through $d-1$. Its first d values are $\delta_{in}$ and the recurrence polynomial is the monic product over the nodes. Multiplying generating series by $D(x)=\prod_u(1-u x)$ and using the initial values gives
$$
 \sum_{n\ge0}u_{d-1}(n)x^n=\frac{x^{d-1}}{D(x)},\qquad
 \sum_{n\ge0}u_0(n)x^n=1-\frac{(-1)^d(\prod u)x^d}{D(x)} .
$$
All coefficients of $1/D(x)$ are strictly positive. For each scale $b=z^k$ pair $lb$ with $wb$ and use
$$
 [x^j]\frac1{(1-lb x)(1-wb x)}
 = b^j\frac{l^{j+1}-w^{j+1}}{l-w}>0 .
$$
The remaining nodes are positive. In our six-node system the product is positive. Thus $u_0$ vanishes at 1 through 5 and is strictly negative thereafter. No off-star mark can occur at zero. This proves (1), including arbitrary count tails by linearity of the fixed finite matrix on bounded columns.

**Exact marked feasibility on the exposed face.** When the aggregate off-star test vanishes, for each cell $B=\{E=e,R=r\}$ compute $a_{ner}=(M d_B)_n$. A joint table comes from the model if and only if
$$
 a_{ner}\ge0,\qquad \sum_r a_{ner}=p_n v_n(e)
 \quad\text{for every }n,e,\qquad p_n=\sum_{e,r}a_{ner},\quad\sum_n p_n=1.
$$
For the exact Beal target require the additional observed J marginal $(3,3,1)/7$. Necessity follows from the cap test. Sufficiency follows by sampling that p, then the independent probes and axis, then R from the normalized cell masses on each positive $(n,e)$ row. Thus one recovers the whole joint table, including its zeros. Finite partitions suffice for finite marks. For a Borel radius with exact laws on all bins the same inverse gives finite signed measures, which must be nonnegative measures with the specified totals. Disintegration here just divides by the mass of each nonzero discrete row. If sign matters for a price, record it too or specify fair signs. Coarse bins do not determine continuous costs within bins.

**Sharp limits.** The table for the whole axis, suppressing R, is equivalent to the twelve entries for all blocks and for $O=1$ since the axes are equiprobable within each group. Its columns are $(c_n,2(1-z^n)c_n/3)$, so the nodes now are $\{1,l,w\}\{1,z,z^2,z^3\}$. The reduced odd numerators and denominators give twelve distinct nodes. The [twelve-column inverse](inverse12.csv) recovers any count law supported through eleven. By the same recurrence, its last row is zero before eleven and strictly positive from eleven onward. Thus without any cap promise it detects $N\le10$ almost surely. If this holds, inverse coefficients give the whole count law.

Both limits are sharp as uniform statements, even on the exact J target. By [Report 18 §1](../../support/mark/README.md#1-two-spectra-and-a-full-dimensional-exact-family) choose an exact law positive on 0 through 11. Subtract a sufficiently small positive multiple of the coordinates of column 12 on that basis, adding the same small mass at count 12. Total mass and all data are unchanged. Thus support through eleven cannot always be recognized without a cap, and knowing a cap of twelve does not guarantee identification. For **marked** identification at known cap six, take an exact law positive through six. Split each $(n,e)$ cell equally across two marks. At one initial-star axis only, perturb the two mark columns oppositely along a nonzero null vector of $(c_0,\ldots,c_6)$. Every affected count had positive mass on that axis. Small perturbations preserve positivity and leave even the whole axis data and the count law unchanged. Thus the marked cutoff five cannot be raised in general.

## 2. From lag two to a support obstruction

Use exactly the [stationary inclusive-hit clock of Report 18 §5](../../support/mark/README.md#5-the-clock-can-hide-every-adjacent-difference). For finite marks let visible i be $(J,E,R)$, hidden name $(i,H)$, with block masses $t_i-x_i,x_i$. Delete empty groups. Both names are positive in the model, $0<x_i\le t_i/5$ and $t_i\le3/7$ by exact J. For iid hidden names of probabilities p the held-name transition in guest-attempt time is $U=\operatorname{diag}(1-p)+pp^t$, with uniform stationary distribution. This uses independent block draws for every guest and every fresh entry. The physical pair integral still samples iid points at block time.

Write $D_{ij}=\Pr(Y_1=j\mid Y_0=i)$ for visible labels at attempts and $A_i=\Pr(Y_2=i\mid Y_0=i)$. For distinct i,j,k,
$$
 D_{ij}=t_i t_j/2,\quad
 t_i=\sqrt{2D_{ij}D_{ik}/D_{jk}} .
$$
There are at least three labels. Set $f_i=(t_i-x_i)^2+x_i^2$, $G=\sum_i f_i$. Symmetry of U, summing the squared column-group probabilities, gives
$$
 r_i=2(A_i-1+t_i(1-t_i))=(1-2t_i)f_i+t_i^2G,\quad
 G=\frac{\sum_i r_i/(1-2t_i)}{1+\sum_i t_i^2/(1-2t_i)} .
$$
Solve for $f_i$, then $x_i=(t_i-\sqrt{2f_i-t_i^2})/2$. These are precisely the entries of the preceding table. Thus the specified observations suffice. When testing purported observations one must check the equations, real branches, bounds, visible marginals and any additional specified transitions. We claim sufficiency for these summaries under this parser, not identification of arbitrary hidden processes.

**A legal clock with impossible source.** Use [selector 2a](../../support/mark/selectors.csv), marks $R=1,2$ equiprobable independently, and the initial star $(1,2,7,11,15)$. At profile 3 outside that star, add to the first mark's count masses the coefficients of
$$
 10^{-6}(x-1)(8x-3)(8x+1)=10^{-6}(3+13x-80x^2+64x^3)
$$
and subtract them from the second. These are signed input masses only. The induced **observable** hidden-name probabilities are all positive and $x_i\le t_i/5$, checked by [exact fractions](witness.csv). Since the perturbation vanishes at all three J nodes, every $t_i$ is unchanged, as are all adjacent visible laws. Summing over marks even preserves the full axis/probe law. Each clock separately is a genuine positive definite symmetric transition, since every $p_i<1$ and $pp^t$ is PSD. Yet the new first-mark off-star test equals $3/10^6>0$. No shared-count source at **any** cap has these lag-two summaries. The unperturbed source does, proving that adjacent observations alone cannot perform this test.

[Hidden return 04.6 at b28d9b9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b9897622839569b9bd345b86f25a9376985/new/hidden-return/04/REPORT-04.md#5-a-sharp-obstruction-with-no-repeated-probe) obtains a joint-law obstruction from an odd ring under a silent inverse. Here the obstruction comes instead from a positive mixture of shared-count columns and the forbidden off-star event at zero. No inverse law or clock assumption is imposed on a general variational measure.


## 3. The sharp radial switch at a given axis law

Use $L=64(S+\kappa T)/(1+4\kappa)$, $\beta=4\kappa/(1+4\kappa)$, $\rho=1-2\beta$. In this section $0\le\beta\le1/2$. Work in one Pauli basis, equivalently its simultaneous unitary orbit. A trace-one shape is $(I+\sigma\sqrt{1+x}\,H_e)/4$ with $x\ge0$, sign $\sigma=\pm1$ and edge e of the complete graph on six stars. We call $a=1+x$ the squared radius. At $a=1$ the shape is half a rank-two projection. We optimize over **all** joint distributions of sign, radius and edge with the stated unsigned marginal.

From [the two-block calculation](../../support/codes/README.md#1-units-and-the-actual-pair) subtract the common term $\beta xy$ from each price. What remains is

| Pair | Remainder |
|---|---|
| Same edge | $2+x+y+2\sigma\sigma'\sqrt{(1+x)(1+y)}$ |
| Disjoint edges | $2+x+y+\rho$ |
| Distinct edges with a common vertex | $1-\min(1,xy)$ |

Indeed the cosines are respectively both $\sigma\sigma'$, opposite unit values, or both zero. For the opposite values the two root moduli are $\sqrt{(1+x)(1+y)}\pm1$, with variance one. In particular randomizing each sign fairly removes the nonnegative price
$$
 2\sum_e\left(\int_{\{E=e\}}\sigma\sqrt{1+x}\,d\mu\right)^2.
$$
Finite price implies all occupied conditional first moments of x are finite, since the same edge with the same sign alone controls that moment. This sign reduction uses the **common law** of both draws. We may first work with fair signs.

Let $\lambda=F(z)$ or, more generally, any $0\le\lambda\le1$. Put mass $r=(1+2\lambda)/15$ on each of the five initial-star edges and $s=(1-\lambda)/15$ on each other edge, $t=s/r$. Define P by $x=0$ everywhere and H by $x=1$ on the initial star and zero off it. Here H denotes a hybrid radius assignment, unrelated to the clock bit. Both have fair signs.

**Theorem.** The minimum is the smaller of
$$
 L_P=1+\frac{1+2\lambda^2}{15}+\frac{4(1-\beta)}5(1-\lambda^2),
 \qquad L_H=L_P+5r^2[12t-(2-5\beta)]. \tag{2}
$$
If one price is strictly lower, that law alone attains it. At equality **only the two listed laws** do, on occupied axes. The switch is $\lambda=(10+5\beta)/(16-10\beta)$ if in range. The hybrid wins at larger bias. Thus a spatially inhomogeneous choice of radius is sometimes necessary even in this finite angular algebra.

**Proof.** Call the two edge groups I and O. Write $X=\sum_{e\in I}\mathbb E_e x$ and $Y=\sum_{e\in O}\mathbb E_e x$ for the **unweighted sums** of conditional means. At an unoccupied group set the variables to zero. Write $S_0,T_0$ for the sums of $\mathbb E\min(1,xy)$ over **ordered**, distinct, meeting pairs within I and O respectively, and J for the same sum from I to O only. Each expectation uses independent conditional draws. A star edge meets four others in I and six in O. An outside edge meets two in I and six in O. Thus the mass of equal or disjoint edges relative to either group is $r+6s$ or $3r+4s$. The first formula for P follows by summing the equal mass $(1+2\lambda^2)/15$ and disjoint mass $2(1-\lambda^2)/5$ with the displayed prices. Direct subtraction gives
$$
 \Delta(t)=\frac{L-L_P}{r^2}
 =\beta(X+tY)^2+2(1+6t)X+2t(3+4t)Y
       -S_0-2tJ-t^2 T_0 . \tag{3}
$$
In particular $\Delta_H=5(12t-2+5\beta)$.

Define
$$
 D(x,y)=\frac{x+y}2-\min(1,xy),\qquad
 E(x)=\max(0,1-3/(2x)),\quad E(0)=0.
$$
Then $D\ge0$ by $\min(1,xy)\le\sqrt{xy}\le(x+y)/2$, with equality exactly at $(0,0)$ and $(1,1)$. Two estimates pay for the cross terms,
$$
 D(x,y)\ge E(x),\qquad \min(1,xy)\le 3y/2+E(x).
$$
For $x\le3/2$ both are immediate. Otherwise the least D in y occurs at $y=1/x$, where the first gap is $(x-2)^2/(2x)$. The largest of $\min(1,xy)-3y/2$ occurs at the same point. Let $V=\sum_{i\in I}\mathbb E_i E(x)$. It follows that
$$
 J\le3Y+6V,\qquad T_0\le6Y .
$$

First suppose $12t\le2-5\beta$, so $t\le1/6$. By independence and Cauchy,
$$
 \sum_{i\ne j\in I}\mathbb E_{ij} xy
 = X^2-\sum_{i\in I}(\mathbb E_i x)^2\le4X^2/5.
$$
Consequently the star terms $\beta X^2+2(1+6t)X-S_0-\Delta_H$ are bounded below by the ordered star sum of
$$
 \tfrac{5\beta}4xy+(\tfrac12+3t)\tfrac{x+y}2-\min(1,xy)
                 +\tfrac12-\tfrac{5\beta}4-3t
 \ \ge\ \tfrac12 D(x,y).
$$
Indeed the difference on the right is the sum of $(5\beta/4)(xy-\min(1,xy))$, $3tD$ and $(1/2-5\beta/4-3t)(1-\min(1,xy))$. This pays at least $2V$ since each star edge has four neighbors in I. In (3) the other terms are bounded below by $2t^2Y-12tV$, giving
$$
 \Delta(t)-\Delta_H\ge (2-12t)V+2t^2Y\ge0 .
$$
At equality the outside group if occupied has Y zero. Thus the cross term vanishes too and the star sum of D must vanish. Independent draws and the equality cases of D force all five conditional laws to be the same point mass at zero or one. Comparing (2) selects the stated cases.

For larger t keep the conditional laws fixed while varying t in (3). The weaker inequality $J\le3X+Y$ from $D\ge0$ and $T_0\le6Y$ give $\Delta'(t)\ge6X+4Y+4tY$. Thus above a nonnegative switch only P can minimize. If $\beta>2/5$, start at $\beta=2/5$, where the switch is zero. Increasing $\beta$ adds $(\beta-2/5)(X+tY)^2$ in (3), leaving only P even at zero. Finally the removed sign term forces fair signs on every occupied edge at deterministic radius. This proves (2).

**Implications.** At $\kappa=7/172$ we have $\beta=7/50$ and the switch is $107/146$. Every [exact Beal law](../../frames/README.md#exact-bias-range-under-exact-beal-selection) has $\lambda\le4/13$ even without a cap. Thus P is its unique best radial and sign assignment. In fact this is true for all the multipliers of (2), since the smallest switch is $5/8$. At the lower crossing $L_P$ decreases strictly with positive bias. Hence the best independent exact law from this star, with freely chosen radii, has
$$
 (\Pr(N=0),\Pr(N=2),\Pr(N=3))=(3,24,64)/91,\quad
 (S,T,L)=(381/13520,\ 57/845,\ 2766/1625).
$$
The unique count law follows from strictness of the [upper-bias dual](../../frames/Modes.lean) outside 0,2,3. The S and T values follow from [the projection formulas](../../frames/README.md#consequence-for-two-variational-problems). In particular P is also a global constrained optimizer at its own lower budget. Its price here is $2477/3250$ above W. These conclusions use the prescribed unsigned **point** probabilities. They also apply after positive trace-square reweighting if those are the reweighted probabilities, with the square of the total weight multiplying the bound. Fixing the unweighted output probabilities and freely varying correlated trace factors would be a different conditional problem.

A common frame drawn once and kept fixed for the entire variational measure gives a different result. Conditional on that frame we can use W at the crossing in every realization. The same expected requests $240/91$ for the displayed selector do not specify which price is enacted. As in [the frame calculation](../../frames/README.md), one transported frame has expected $5/16$ times that many set changes and $5/2$ times that many individual edits. The probes for recovering the selector are extra experiments. Neither guest attempts, selector entropy nor actor bits occur in (3).


## 4. Remove all fifteen marginal constraints

Now allow arbitrary dependence, weights and radii on the fifteen unsigned directions. Assume $0\le\beta<1/2$. The minimum over this class is
$$
 \min\{4/5+\beta,\ 6/5\}.
$$
The first winner is W, uniform with fair signs on one star at squared radius two. The second is the corresponding projection star at squared radius one. At the tie $\beta=2/5$ either is possible. There are no other equality laws apart from the choice of star and basis.

**Proof.** Fairly symmetrize as in §3. A minimizing probability law for this sign-averaged kernel K exists. To see tightness, pass to a subsequence with all fifteen edge probabilities convergent. Edges of zero limiting mass can be discarded for tightness. On each of the others the within-edge price $2+2\mathbb E_e x+\beta(\mathbb E_e x)^2$, weighted by the square of its probability, bounds the conditional first moment uniformly. The nonnegative continuous kernel gives lower semicontinuity. This argument includes $\beta=0$.

Let c be the minimum. It is positive since same-edge pairs contribute at least $2/15$. By first variation the potential is c on the support. It is continuous by the first moments. The kernel $K-c$ is PSD on that support by the [bounded variation argument](../../support/rank/README.md#reduction-to-stationary-supports). Explicitly, take any finite linear combination of normalized restrictions to small neighborhoods of support points and subtract its total mass times the law. Small signed multiples are feasible in both directions. The linear variation vanishes, so the quadratic variation is nonnegative. Shrinking the neighborhoods gives exactly the finite PSD test.

Take any two supported radii $x,y$ on the same edge. Their centered two-by-two determinant equals
$$
 (2+2x+\beta x^2-c)(2+2y+\beta y^2-c)
 -(2+x+y+\beta xy-c)^2= [\beta(2-c)-1] (x-y)^2.
$$
The coefficient is strictly negative. Thus there is just one radius per edge. For disjoint edges the centered cross entry increases by $\rho>0$ from the strictly positive baseline $2+x+y+\beta xy-c$, since $c\le6/5$. This makes the determinant strictly negative even at equal radius. Hence all distinct occupied edges meet. Pairwise meeting edges either share a vertex or lie in a triangle, as seen by fixing two edges with a common vertex and considering any edge missing that vertex. There are at most five.

Write $p_i$ for the positive masses, $a_i=1+x_i$, $A=\sum p_i a_i$. Dropping clipping on distinct edges and keeping same-edge terms gives
$$
 c\ge 1+\sum_i p_i^2 a_i^2-(1-\beta)(A-1)^2
 \ge 1+A^2/5-(1-\beta)(A-1)^2 .
$$
For $1\le A\le2$ this lies above the chord from $6/5$ to $4/5+\beta$ by $(4/5-\beta)(2-A)(A-1)$. For $A\ge2$ the row potentials imply
$$
 2p_i a_i\le c-\beta(a_i-1)(A-1),\qquad
 5\ge\sum_i p_i\frac{2a_i}{c-\beta(a_i-1)(A-1)}
 \ge\frac{2A}{c-\beta(A-1)^2}.
$$
The denominators are positive by the first inequality, and the fraction is convex in the radius variable. Hence $c\ge2A/5+\beta(A-1)^2$.

Equality requires $A=1$ or 2 and equality in the first Cauchy estimate. In particular there are five edges, a star, and all $p_i a_i$ are equal. If $A=1$ this already gives the uniform projection star. At $A=2$ all distinct-edge costs after subtracting $\beta x_i x_j$ must vanish by the row bound (summing the equal $2p_i a_i=4/5$ with weights gives all the remaining price). Equality in unclipping also holds, so $x_i x_j=1$ for every distinct pair. This forces $x_i=1$ everywhere. The sign correction gives fair signs. Both listed configurations attain their displayed values.

For arbitrary trace with mean one, discard nonpositive traces and reweight the normalized positive part by trace squared as in [Report 16 §1](../../support/codes/README.md#1-units-and-the-actual-pair). The bound scales by the square of the total weight, at least one. Truncation handles divergent moments. Equality forces trace identically one. This proof concerns the fifteen fixed directions, allowing a simultaneous basis change. It makes no reduction of arbitrary orientations to that incidence graph.

## 5. Verification

Run from this directory with the repository's [native executable](../../../REPLAY.md) in B and Mathlib v4.36.0 in LEAN_PATH.

~~~sh
python3 -B check.py
lean -j1 Marks.lean
~~~

The [native and fraction log](check.log) verifies the two inverses against actual turn columns, the [phase data](phase.csv) against 225 ordered pairs per example and the [two clocks](witness.csv) by their full 180-name transitions. The CSV column radius2 means squared radius, used as a mark. The zero-row functional is repeated for all three J rows of its cell. The clock check recomputes the lag-two endpoints, inverts them and recovers the signed cell masses. It compares each generated CSV to disk, exiting nonzero on disagreement. Use the optional flag --write only to regenerate. [Lean](Marks.lean) checks the centered determinant, chord, clipping inequalities, radial comparison scalars and square-root inversion, with [axiom log](lean.log). The all-count recurrence, measure arguments and finite sums are written proofs, not a formalization of the entire theorem.
