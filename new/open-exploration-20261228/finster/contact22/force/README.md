# 141 · A false survivor through 122 and the minimum stationarity certificate

[Single table, 140](../single/README.md) · [D insertion for every spectrum, 34](../../boundary/probe/README.md) · [Actual star price, 16](../../support/codes/README.md) · [Earlier rotated control, 135](../../cubic21/rotate/README.md) · [Algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e7f8beab0a26fc7448488cd35b315548e49dc4b3/algorithm-20261223/ALGORITHM.md) · [Discovery obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f0930b320d50205b6890bc652eeae95635e1ed3/new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md)

**Three different costs.** On an actual 17-shape price table the smallest infeasible set of stationarity equations has three rows. Restricting the separating coefficients to be nonnegative costs thirteen rows. Discovering a minimum triple with a specified entry instrument costs fifteen queries in the worst case. The same example passes the single-table preliminary screen of 140 for $17\le N\le122$. Every weighting has strictly positive price excess. A separate global inequality rules out **every minimizing extension** of this carrier to arbitrary compact shapes.

## 1. One joint force question for both branches

For a listed A define
$$
 u_A=\min(0,\inf_{\mathbf1^\top x=1}x^\top K_A x).
$$
The finite test of 140 says $b\le u_A$. It forgets where the correcting mass can reside. For either a packet or a union of supported marks in 135 let $c\in[b,u_A]$ (intersect the lower bounds if several packets are used). Write
$$
 U_c(A)=\{y\in Z: K_{A\cup y}-cJ\succeq0\},\qquad
 f(y)=(K(i,y)-c)_{i\in A}.
$$
Here Z is the entire compact ordered-signature space of 72. Every genuine minimizing extension has support in this closed set and forces $E f=0$ by the row equations. For **any** compact candidate partner set U the following are equivalent.

* One common probability on U matches every selected row in R.
* The origin belongs to $\operatorname{conv} f_R(U)$.
* No real combination of those rows is strictly positive on all of U.

Indeed compactness and Carathéodory give the first equivalence, with at most $\dim\operatorname{aff} f_R(U)+1$ points. If the origin is absent, take the nearest vector d of the compact convex hull. Projection gives $d\cdot f_R(y)\ge\|d\|^2>0$. Conversely integrate. Empty U rejects immediately. The normalized optimal strict margin is the distance to the hull by Cauchy. Thus the **minimum** number of disclosed coordinates for an infeasibility certificate is the minimum support of one strict separating vector. All marginal tests together can miss the origin test on the joint image. Recovering a common zero mean by this rule still leaves compatibility among unlisted partners and the full price to be checked.

Use this as a one-point refinement of 140, requiring some common c to pass the origin test with $U_c(A)$. Necessity follows using the same minimizing P in both branches. Sufficiency for finite stopping follows from the unrefined theorem. A separation may query one new matrix at a time, universally quantified. It costs no new priced sites. The criterion is real-algebraic at fixed N. Equivalently one can use the primal Carathéodory formulation with several partner variables. For a positive unit-mass combination r on A the stronger test
$$
 \inf_{y\in Z}K(r,y)>u_A \tag{1}
$$
alone rejects all c at once. This handles partners outside the listed carrier. Section 4 evaluates it without optimizing the product spectrum.

For composition on a fixed ambient U, the exact record for **all** further linear force questions is the closed convex hull of the joint row image. Its support function answers them, and separating hyperplanes distinguish different closed convex hulls. Marginal hulls supply only the projections. Appending a reading requires the joint lift over the same y, or equivalent information. Taking a Cartesian product silently introduces independent partners. These statements concern expectations under a supplied probability model.

## 2. Exact carrier

Use the five anticommuting Hermitian involutions of [134](../../cubic21/pack/check.py) and $z(v)=(I+\sqrt a\,\Gamma(v))/\sqrt{1+a}$ for unit five-vectors. Set
$$
 a=5/2+10^{-24}.
$$
Take all sixteen even sign vectors divided by $\sqrt5$ and the additional point $+=(7,23,17,17,17)/(17\sqrt5)$. This is an actual trace-positive admissible family. The perturbation ensures there is no complete model among these points. Their pairwise physical compact distances exceed $1/4$ and so do their Gram distances. Put
$$
 k=4a/(1+a)^2,\qquad g=(.94-.14(a-1)^2)/(4a).
$$
For cosine m set $z_m=[(1+am)^2-(a-1)^2]_+/(4a)$. The independent-product excess matrix is
$$
 K=k(M-gJ),\quad M=\begin{pmatrix}I_{16}&u\\u^\top&1\end{pmatrix},
 \qquad u_i=z_{\langle v_i,v_+\rangle}.
$$
The exact four-root calculation is [replayed independently](replay.py) from the Clifford matrices. For $r=\sqrt{a/5}$ the unscaled characteristic polynomial is $(\lambda^2-2(1+5r^2m)\lambda+(1-5r^2)^2)^2$. Its coefficients have degree at most eight in r, checked at nine distinct integer arguments for every unordered pair, including the diagonal. The two copies give sum of moduli squared (square of the sum) $16\max((1+am)^2,(a-1)^2)$ before normalization.

The entries of u comprise one A, three B, one C and eleven zeros, in decreasing order. The positive cosines giving A,B,C are $81/85,33/85,21/85$, respectively. With $s=\sum u_i,\ w=\sum u_i^2$, direct fractions give
$$
 A+C<1<A+B,\quad 2B<1,\quad w<1<s,\qquad
 h_*=(16+(s-1)^2/(1-w))^{-1}\in(.053,.054),\quad h_*<g<1/16.
$$
Here A denotes the largest coordinate when used as a scalar. [Fractions](check.log) · [All entries](prices.csv).

For a specified shift c the PSD requirement is $M-hJ\succeq0$ with $h=g+c/k$. Completing the square or applying Schur gives $M\succ0$ and $\mathbf1^\top M^{-1}\mathbf1=1/h_*$. Thus $u_A=k(h_*-g)<-.007$. In contrast the uniform probability r on the first sixteen sites has every row at least $k(1/16-g)>0$ against r, with equality on those sixteen. On the probability simplex the quadratic has PSD tangent Hessian, so r is the unique optimal weighting and all prices are strictly positive.

Give the extra site mass $e=1/1024$ and spread the rest equally. Put $J_0=(1-e)^2/16+e^2+e(1-e)s/8$. Then $I=k(J_0-g)>0,\ V=k(1-J_0)$ since there are seventeen separated sites. The compact-to-physical excess factor here is $(1+a)^2(200/43)/256$. The inequality of 140 is exactly
$$
 k_N\le (1-J_0)/(J_0-h_*)\in(122-94/5,123-94/5).
$$
It stops passing at 123. This is **not** a survivor of every test in 135. Indeed its average row over all 17 at any PSD shift is strictly positive on this fixed carrier since $17h_*<1$. The 140 compression buys one table at the cost of losing that information.

## 3. The minimum repair on these seventeen possible partners

Fix $h=h_*$ and test stationarity on the carrier itself. Write x for the extra partner mass. In units of k the residuals at ordinary labels i and at the extra site are
$$
 R_i=p_i+u_i x-h,\qquad R_+=x+u^\top p-h .
$$
Any up to three ordinary rows can vanish together by giving them h each, setting x to zero and putting the remainder elsewhere. For the extra row and at most two ordinary rows indexed by T, put $L=\sum_T u_i,\ W=\sum_T u_i^2$. If $L\le1$, set $x=h(1-L)/(1-W)\in[0,h]$, $p_i=h-u_i x$ on T and place the remainder on an unused zero coordinate. These are probabilities on the permitted partners with all selected residuals zero. For $L>1$ the joint certificate is
$$
 R_+-\sum_T u_iR_i=(1-W)x+\sum_{j\notin T}u_jp_j+h(L-1)>0 .
$$
Consequently **every pair extends and exactly three triples fail**, namely the added label with the major A and one of the three B labels. All 833 systems of orders one to three have [exact witnesses or separating vectors](check.py). [Triple table](joint.csv). The row-matching probabilities in this test can have zeros. They are distinct from the strictly positive packet whose price was evaluated above.

If coefficients must be nonnegative, normalize them to a probability t. For strict separation each zero label requires $t_i>h$ and C requires positive mass since $C<h$. With just those twelve the extra label has zero weight and every omitted high label receives zero. Thirteen suffice by giving each of the twelve $1/18$ and the extra label $1/3$. The exact reader checks every column. Both minima refer to the stated linear certificate class on the carrier. In particular the signed coefficients do not describe probabilities.

## 4. The whole extension is impossible

There is a universal bound for compact shapes differing by $d=\|z-z'\|_\tau\le1$ in normalized Hilbert–Schmidt norm. Uniformly for **every** compact y,
$$
 |K(z,y)-K(z',y)|\le H(d)=61(2048d)^{1/4}.
$$
To see this, join the two products by a straight segment of operator norm at most 4, staying within $4d$ of the starting product. For an eigenvalue of a point on the segment, the determinant of its difference from the starting product has absolute value at most $4d\cdot8^3$ by using a unit eigenvector as the first basis vector and Hadamard on the other three columns. Hence the spectrum stays in the union of disks of radius $R=(2048d)^{1/4}$ about the original roots. Counts with multiplicity in every connected component are constant by continuity. Each ending root can be matched within $7R$ by a chain of at most three overlapping edges and one final radius. Both endpoint spectral sums are at most four. The two modulus terms therefore cost at most $(.215+.045)8\cdot28R$, and the trace term at most $1.88d$. This proves the estimate including collisions and defective products.

In particular if a candidate support contains one point within d of **each** anchor of a common W or D, their uniform law r satisfies
$$
 \inf_{y\in Z}K(r,y)\ge-H(d),\qquad I(r)\le2H(d)
$$
by [34](../../boundary/probe/README.md) and changing slots one at a time. For our carrier $d\le10^{-24}$ since the derivative of the normalized radial curve has norm $1/(2\sqrt a(1+a))<1$. Then $H(d)<1/2000$. This proves (1) against every allowed future partner, irrespective of weights or split spectrum. Any larger support containing these points fails too.

**An explicit width for all supports.** If such a collection occurs in an actual minimizing support, then $-H(d)\le c\le0$. Gram Cauchy forces for each supported y
$$
 K(Q,y)\le H(d)+\sqrt{(68/25+H(d))\,3H(d)}
$$
where Q is the corresponding exact model. At $d=10^{-88}$ this is below $10^{-8}$ by the rational checks. The compact form of 34 gives $K(Q,y)\ge\min_X\|y-t_y X\|_\tau^2/(200\ell)$, with X a trace-four model point and $\ell=3$ or $7/2$. Normalizing $t_yX$ to its unit anchor costs at most twice the distance by the reverse triangle inequality, also at zero trace by continuity. Two sites assigned to the same anchor thus have squared Gram distance bounded by $(172/25)\,16\cdot700\cdot10^{-8}<1/16$ by [113 (3)](../../partners/relative/README.md). This explicitly excludes the large-packing branch for the entire neighborhood and puts the support in at most sixteen physical clouds as well. This width controls packing. It supplies no quantitative radius for equality rigidity within those clouds.

## 5. Discovery, reuse and executable scope

Hide the assignment of the sixteen ordinary roles by an arbitrary permutation, keeping the added point distinguished. This is a declared observation problem. It does not license permuting a supplied, already measured physical frame for free. A query of one cross entry returns its four-valued level. Same-role internal prices give no names. The most informative allowed call still needs **15** queries in the worst case to name one minimum triple. An adversary hides the major and one zero in the final two positions. Either possible completion requires its own major, and no valid triple works for both. Fifteen suffice by subtraction of known counts. [Dynamic replay](replay.log) solves the exchangeable remaining-count recursion. With the role histogram known, the symmetric answer is the unordered orbit of three triples. No unique one respects their permutation symmetry.

For a single reusable **choice**, a codeword names the pair accompanying the added point. A menu succeeds exactly when each possible major has at most two missing neighbors. Otherwise its three B labels can all be placed on missing neighbors. The minimum is therefore $16\cdot13/2=104$ pairs, attained by deleting a Hamiltonian cycle from the complete graph. This is seven bits with a fixed-length code. For **every future triple question**, collision forces equality of the three-edge stars. They determine their center and their three leaves. There are $16\binom{15}3=7280$ records, thirteen bits. Future cross prices also distinguish the remaining light label, giving 87,360 records or seventeen bits. These are alternative declared demands. No price oracle or Hilbert space follows from the Boolean operations alone.

[Native source](Contacts.obl) uses the eight actually attained profiles of the 680 queries. Two applications of change detect simultaneous presence of the extra point, the major and a medium. The three distinct pair omissions collide. Force, covers and derive check the exact joint predicate, and [the driver](native.py) reverses every judgment separately. Two products are minimal under free affine Boolean combinations, since the full three-bit cube occurs and one product has degree at most two. Native executable inputs are the exact classified bits. The fifteen-query discovery charge is separate from the two products and from execution of any physical preparation. [Lean scalar identities](../single/Stop.lean) · [Independent matrix replay](replay.py).
