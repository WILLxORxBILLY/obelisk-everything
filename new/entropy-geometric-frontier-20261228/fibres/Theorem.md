# One test for reusable maximum ambiguity

## Begin with incidence

Fix ordered finite cases $X$, observable $R$, and a declared action menu. Use permutations for the main application. For deterministic partial actions expose failure as a separate result. A refusal changing a controller, such as E, is an actual transition with status. Include all required visible outputs in the response to a word. Write $F(x)$ for the complete response row at $x$, including the empty word, and $\mathcal F$ for the set of distinct rows. The actions included in this definition matter. Reissuing an experiment one phase later is different from extending a fixed-quota prefix.

Equal rows are stable by prepending an action. Any stable refinement preserving $R$ and the required outputs distinguishes unequal rows by induction on word length. Thus $F$ is the least refinement. For permutations every induced step on this finite quotient is itself a permutation. Exact rollback without a label, or simultaneous independent updates of public and private records, can demand more.

Take any finite list of additive charges $c_\alpha(x)$, initially integers. The signs, ratios or incidences of interest are part of the formulation. Put
$$
 K=\max_y |\{F(x):R(x)=y\}|,\qquad
 d_{\alpha f}=\sum_{F(x)=f} c_\alpha(x).
$$
**Simultaneous theorem.** A supplement of at most $k$ symbols can make the joint reading reusable and keep every required charge zero in every attained joint cell exactly when
$$
 k\ge K,\qquad d_{\alpha f}=0\quad\hbox{for every }\alpha,f .
$$
For necessity count the distinct future rows above each old value. A future cell is a union of final cells, so its charges add to zero. Conversely number the future rows separately over each old value. The joint record then realizes exactly $F$, which proves sufficiency. No computation from the old reading alone can distinguish an old twin. Existence of this code supplies neither the contacts nor the right to acquire them.

For a question asked only on a specified subexperiment mask its charge off that domain. A question about a sign **after** a move uses its pulled-back sign and actual credited preimages. If balances must also hold in every intermediate public reading coarser than the joint one, they follow by addition. If the tests only concern separate coarsenings, replace the cell matrix by those requested rows. Individual balances need not survive intersection.

## Which products actually certify the theorem?

Write $m=|\mathcal F|$. On these rows take the indicator of each answer to each individual continuation as a column, plus the unit for total stock. These are mathematical population probes. A category can be tested by a union of its indicators. Let $V_j$ be the span over the rationals of products of at most $j$ probes, $r_j=\dim V_j$. Each product uses one hidden row. Logical access to the response function need not give simultaneous access to counterfactual outputs.

1. $V_{j+1}=V_j V_1$ with linear span understood. At equality all later spaces agree. Finite intersections isolate every distinct row, so the final rank is exactly $m$. Distinctions *within* identical future rows are lost for good. For a permutation group one can generate $V_1$ by closing the current indicators under generator pullback. Then multiply a basis of each new space by a basis of $V_1$ and eliminate. This never requires enumeration of group elements. With $m$ explicit rows and $b$ generators, naive elimination takes $O(bm^3+m^4)$ field operations by processing each independent vector once, apart from reading the inputs.
2. Given an already retained span $W$, the price to read all remaining linear totals on the future rows is exactly $m-\dim W$ additional independent scalar totals. Extend a basis using actual product columns. For necessity, fewer leave a rational null vector. Clear denominators and split into two inventories, padding with the same positive stock if needed. They agree on the retained totals while some required total differs. This is a uniform lower bound across inventories, with total mass included. It excludes packing bounded digits into one arbitrary scalar. Under a product limit $j$ the available dimension beyond $W$ is $\dim(W+V_j)-\dim W$. The minimum sum of orders for a basis beyond stock is $\sum_{j\ge1}j(r_j-r_{j-1})$, since every order cutoff bounds the number already independent.
3. Vanishing on $V_j$ is a complete test of arbitrary row charges exactly when $r_j=m$. In particular
$$
 j=\lfloor\log_2 m\rfloor
$$
always suffices for categorical probes. The assertion is vacuous on an empty panel. For a nonzero charge invisible through order $j$, the support has at least $2^{j+1}$ rows. The zero-order sum forces two. Split on an output separating two nonzero rows. Both pieces are nonzero and invisible through order $j-1$, because testing a piece spends one event. Induction proves the bound. The [formal development](lean/Lean.md) connects this test directly to the reusable maximum.

**Rigidity at the extremal size.** If exactly $2^d$ charged rows are invisible through order $d-1$, some product of $d$ binary tests detects them by the bound. Push onto those $d$ bits. All lower margins are zero, so adjacent entries in the pushed table are negatives. It is a nonzero constant times parity. Each binary pattern must have exactly one charged preimage. Every other event on this support has vanishing Fourier coefficients of degree at least two. Indeed pair it with parity and any product of at most $d-2$ signed coordinates. Its complementary Fourier coefficient vanishes. A Boolean affine real function on the cube is constant or a single coordinate up to reversal, since the square of its sign code is one and every pair of distinct linear coefficients has zero product. This also holds directly at $d=1$. Thus the extremal obstruction has exactly the independent binary coordinates, with repetitions, reversals and constants permitted. Conversely a coordinate reader with permutations of coordinates and bit flips gives this entire hierarchy on a transitive action. The ranks are $\sum_{i=0}^j\binom di$ up to order $d$.

A first-order failure needs just four rows. On two bits expose one coordinate and its swap, with optional flips. Contrast equal stock with a perturbation proportional to $(-1)^{x_1+x_2}$. Both coordinate totals agree. The paired total separates. To separate two entropy experiments at full support, give each row a hidden sign with counts $(2,2)$ or $(2+w,2-w)$ for this alternating $w$. All singleton readings have balanced sign totals in both. The closed conditional residuals are $1$ and $3/4$. Four rows are necessary by the bound, and two sign cases per row are necessary for the first law to be fair. On a single dyadic cycle [Report 42](../centre/Law.md) gives the stronger two-reading theorem. Its proof uses that cyclic action.

## The bridge to F09

Only now declare counts $n_x$ and Boolean signs $\sigma_\alpha$. Set $c_\alpha=n_x\sigma_\alpha(x)$. Omit zero-stock cells in numerical summaries. Keep all cases required for execution in the width calculation. For one sign let $B$ be the case-by-row indicator matrix, $W=\operatorname{diag}(n_x)$, $T=\operatorname{diag}(\sigma)$, $M=B^\top WB$ on attained cells. Then
$$
 B^\top WTB=\operatorname{diag}(d_f),\qquad
 A=M^{-1/2}B^\top WTB M^{-1/2}=\operatorname{diag}(m_f),
 \qquad m_f=d_f/M_{ff}.
$$
The integer expression on the left requires only addition. Its rank counts biased fibres exactly. In a **chosen** real representation let $J=\sqrt W B M^{-1/2}$, $P=JJ^\top$, $P_s=TPT$. The cross matrix of the two frames $J,TJ$ is $A$, so their principal cosines are $|m_f|$. On the range of $P$ the same operator is described by
$$
 D=PT(I-P)TP=L^*L=P(I-P_s)P,\qquad
 J^\top D J=I-A^2,\qquad L=(I-P)TP .
$$
In particular the signed and unsigned spans can each have rank $m$ and even have joint rank $2m$ without being orthogonal. Ordinary joint rank counts mixed cells in excess of the unsigned rank. Orthogonality needs the **cross** matrix to vanish. With any two spanning column families for those same two spaces, zero cross matrix is invariant under basis changes. The signed Hankel and unsigned legality columns in the [fixed-quota experiment](append/Append.md) are such families for the *prefix* sign. The complete loop totals and their products with the initial sign in the [guarded experiment](Loops.md) give another instance on the signature classes. They are separate experiments with a common exact test.

In a mixed cell let $e$ be its normalized indicator and $\ell=(Te-me)/\sqrt{1-m^2}$. On $(e,\ell)$ the signed reflection has rows $(m,\sqrt{1-m^2})$ and $(\sqrt{1-m^2},-m)$. The product $(2P-I)T$ is a quarter-turn exactly at $m=0$. There is no second direction in this construction on a pure cell. The historical entropy and variance ledger under normalized counts is
$$
 g(t)=h_2((1+t)/2),\quad U=E(1-m^2),\quad C=E g(m).
$$
The reading of $D$ on the normalized square-root stock vector is $U$. At every positive cell the binary maximum and unit defect occur exactly at zero charge. Thus the simultaneous theorem tests feasibility of the **conditional** maximum for each sign with the same reusable code. Joint uniformity of several signs would require the nonempty parity products as additional charges. It does not follow from individual fairness.

## Minimal extra premise

If all old evidence supplies a subspace $V$ of tested balances, one needs the missing row charges. Precisely, for possible discrepancies in a known linear space $E$, the residual uncertainty after zero tests is $E\cap V^\perp$. An additional collection suffices iff its common kernel kills this intersection. The minimum independent scalar count is its dimension when the accessible tests span its dual. For affine laws include a feasible origin. With fixed finite integer budgets the exact version tests the actual feasible discrepancy set, since a rational direction can require unavailable stocks. For unrestricted positive rational inventories admitting an interior balanced point, arbitrary sufficiently small rational variations there certify necessity. Equal ranks alone never certify that an unknown vector passed these tests.

If a supplied service rule enforces invariance under a finite permutation group, allowable inventories are constant on each orbit. All such positive laws are balanced precisely when every required fibre intersects every orbit with zero signed sum. Independent variation of one orbit proves necessity. For a single repeated permutation on a known start only the visited orbit matters. For an arbitrary finite choice graph carrying a prescribed charge per serviced edge, every infinite path has zero limiting charge per step exactly when every reachable cycle sums to zero. Necessity repeats the offending cycle. Sufficiency removes closed circuits until only a bounded simple path remains. This latter statement concerns normalized totals, and per-fibre limits require divergent fibre visits. With a finite graph and exact zero circuit charge the numerator remains bounded even in a sparsely visited fibre. No trajectory law or circulation is implicit in the original incidence.

A one-grade, two-sign panel already separates balance from full support, rank and reversible identity action. Counts $(1,1)$ and $(1,2)$ give residuals $1$ and $8/9$. With equal total and strictly positive integer counts the smallest comparison uses $(2,2)$ and $(1,3)$. The stronger native control has the same cases, weights, first-order and all-order ranks, and even the same present maximum. Its future classes have different orientations relative to $T$.

## A quantitative bridge before full recovery

There is a useful intermediate certificate even when the product rank has yet to saturate. On attained rows write $M$ for the diagonal of stocks, $Z$ for total stock, $m$ for the vector of mean signs and $c=Mm$ for charges. Let the independent columns of $V$ be the available probes on these rows. From their signed totals $y=V^\top c$ and their stock Gram matrix $G=V^\top M V$ form
$$
 B(V)=y^\top G^{-1}y/Z,\qquad
 1-U=B(V)+\min_a (m-Va)^\top M(m-Va)/Z .
$$
Expanding the square proves the identity. The quantity $B(V)$ is the least possible squared mean norm compatible with these linear readings if one relaxes the sign bounds. It is attained by a genuine law precisely when the projected means $VG^{-1}y$ are allowable, including stock integrality. A new column with nonzero orthogonal remainder $z$ adds exactly $(z^\top c)^2/(Z z^\top Mz)$. Thus independent comparisons can cost the same and recover different amounts of the actual defect. Computing $G$ needs stock information, in general including products up to twice the probe order. This calculation does not give a free second observation.

On the [5,120 cut contacts](score.log), count all ten cuts of each archived phase including both sides of the E refusal. Use current inversion sign, grade and the actual 72-call basis. The first column gives $26569/409600$. At the same two-column rank and cost eight, putting ABACABAC next gives $14887/184320$, while BCBDBCBD gives $15321/225280$. Both full orders give $1-U=3099/20480$. The [rational replay](score.py) checks each word against all twenty signed states. The profile stocks differ, so a sum of raw squared charge totals would have the wrong normalization. This pool has a different target and exposure from the named four-slide crossing.

With the original entropy function this also certifies $C\le g(\sqrt{B(V)})$ by concavity in squared bias. Equality requires all the means to lie in the tested span and to have common magnitude. At full rank the residual is exact, but the entropy envelope still needs that magnitude condition. This is the distinction between reconstructing an observable, observing its cancellation and attaining an entropy extremum.
