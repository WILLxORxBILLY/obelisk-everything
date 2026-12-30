# 28 · The exact length of the coordinated plane experiment

[Source pair and corrected harmonics](../../support/triples/README.md#exact-order-two-optimum-on-the-whole-missing-interval) · [Four-plane law](../../joint/conditional/README.md#6-even-four-jointly-sampled-planes-can-pass-the-wrong-tests) · [Observer 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md) · [Graph proof](check.py) · [Independent reader](replay.py) · [Lean](Extend.lean)

## 1. What is extended?

In one Clifford star, take the pair obtained by a uniform common orthogonal rotation of two unit vectors in five dimensions with cosine law
$$
\begin{array}{c|ccc}
m&1&-v&l\\\hline
\Pr&x&y&1-x-y
\end{array}\qquad
v=\frac{1+l}{1+5l},\quad
x=\frac{1-5l^2}{10(1-l)(1+3l)},\qquad
y=\frac{(1+5l)^3}{10(1+3l)(1+2l+5l^2)} .
$$
Throughout $0<l<1/5$ unless specified. This is the pair relaxation from Report 14, at squared radius $2/(1-l)$. The Gram tests against all continuous positive semidefinite pair kernels pass. An N-extension means a joint law of N planes invariant under permutations of the slots, with this pair marginal at distinct slots. Such a batch may be coordinated. Independent draws from a single law always extend to every length. So do mixtures of these experiments using a retained context.

**The sharp maximum N for this pair law is given below.** The six individual exceptions override the intervals.

| Parameter | Largest N |
|---|---:|
| $0<l\le(\sqrt{445}-20)/45$ | 7 |
| $(\sqrt{445}-20)/45<l\le(\sqrt{13}-2)/9$ | 6 |
| $(\sqrt{13}-2)/9<l<1/5$ | 5 |

| Exception | Isolating open interval in millionths | Negative edges on vertices 0 through 5 | Largest N |
|---|---:|---|---:|
| 1 | (126598,126599) | 04 05 13 15 23 24 | 7 |
| 2 | (144015,144016) | 02 04 12 13 | 8 |
| 3 | (149799,149800) | 01 02 05 14 23 | 8 |
| 4 | (152282,152283) | 01 04 05 12 13 | 8 |
| 5 | (153592,153593) | 03 04 05 12 14 23 | 7 |
| 6 | (167175,167176) | 01 02 | 7 |

Each exception is the unique zero in its interval of the exact determinant in §2. In particular nine exchangeable draws already exclude **every** such interior pair. At either endpoint the pair extends forever by drawing independently from W or D conditional on a common uniform rotation. Mere pair extendibility does not force an unconditional product law.

A different question asks to keep the **specific four-slot law** of Report 20. That law never extends to five. At $l=1/10$ the pair alone extends to six and the sharp distance from arbitrary-length extendibility is $139/1170$ in total variation. The obstruction survives angular and wedge errors of $1/500$ even on the full space of oriented two-planes in six dimensions. Section 5 gives the resulting weighted inequality on actual measures.

## 2. Reducing extension to finite geometry

With probability one, every slot lies in the given star and all distinct slot pairs have the indicated cosines, since there are finitely many slots. Identify coincident vectors. On the remaining distinct vertices put an edge precisely when the cosine is $-v$. For n vertices and adjacency matrix A the Gram is
$$
G=(1-l)I+l\mathbf1\mathbf1^t-(l+v)A.
$$
The graph is triangle-free since the squared norm of a negative triangle sum would be $3-6v<0$. It is realizable exactly when G is positive semidefinite of rank at most five by real Gram factorization. With multiplicities $n_i\ge1$, define unordered counts
$$
D=\sum_i\binom{n_i}{2},\qquad K=\sum_{ij\ {\rm edge}} n_i n_j .
$$
An N-extension exists exactly when $(\binom N2 x,\binom N2 y)$ lies in the convex hull of these count pairs with $\sum n_i=N$. Necessity follows by averaging the realized counts. For sufficiency choose the indicated mixture of multisets, randomly permute all slots and apply a common Haar rotation. The invariant pair law at each fixed cosine is unique by orthogonal transitivity, so this recovers the **entire** requested pair distribution.

On six vertices the necessary determinant equation is
$$
\det[(1+5l)G]=0 .
$$
There are 38 triangle-free graphs up to relabeling. The [ledger](graphs.json) records the edges and the elementary symmetric polynomials $e_0,\ldots,e_6$ of the eigenvalues of $(1+5l)G$ in increasing powers of l. There are ten interior determinant zeros across the 38 classes, all simple. At four of them a lower symmetric polynomial is negative. At each of the six listed above all of $e_1,\ldots,e_5$ are positive. This sign test suffices because the eigenvalues are real and $\prod_i(t+\lambda_i)$ with nonnegative coefficients and positive leading coefficient cannot vanish at positive t. Each accepted Gram has rank five. This finite classification is certified computationally, as detailed in §6.

No seven distinct vectors are possible. If seven existed, every six-subset would be of the same graph type by the disjoint isolating intervals. All seven degrees would therefore equal some r, by comparing counts after each deletion. The degree is even by the handshake identity. Each deletion leaves $5r/2$ edges, so the only possibility in the table is $r=2$ and five edges. Both such types contain a vertex of degree three, impossible in a subgraph of a degree-two graph.

### The specific four-slot law

Report 20 uses all four vectors identical with probability x, two matched negative pairs with probability $3y$ and four distinct vectors with no negative pair otherwise. In any five-slot extension every four-subset satisfies one of these patterns almost surely. A single repetition forces all five equal by including any other slot together with the repetition. Otherwise an edge on five distinct points would lie in three four-subsets. Its endpoints must be unmatched to the other three points. Each two of these three must then be matched to one another, a negative triangle. Thus y would vanish.

For completeness the three-slot marginal extends to five exactly when $5y\le1-x$, and never to six. All three-subsets are equal or all distinct with at most one negative edge. The distinct case is a matching. A matching has positive definite Gram since the adjacency matrix has largest eigenvalue at most one and $1-2l-v=2l(1-5l)/(1+5l)>0$. Five such points have at most two out of ten edges negative. This proves necessity. Mix two matched pairs and an isolate with the empty graph on five vertices, in the all-distinct component of mass $1-x$, to attain every allowable value. Conditional on any triangle type, common rotation and permutation determine the law, so the three-slot marginal is preserved.

## 3. Generic sizes and constructions

With at most five distinct vectors $D\ge N-5$. Eight slots need $x\ge3/28$, impossible since $x<1/10$. Seven require $x\ge2/21$, and six require $x\ge1/15$. Solving these inequalities gives the two transitions in §1. For the matching lower constructions use the positive definiteness just proved. Every distinct set below can alternatively be given no negative edges at the same multiplicities. Thus interpolation down to $K=0$ costs no change to D.

For N = 7, use multiplicities $(2,2,1,1,1)$ matching the two doubles to one another and two singles to one another, giving $(D,K)=(2,5)$. Use $(2,2,2,1)$ with no edges for $(3,0)$. In the first range $2\le21x\le2.1$ and $21y<4.5$, so interpolation suffices.

For N = 6, set $d=15x\in[1,1.5]$ on the stated six-slot interval. Use multiplicities $(2,1,1,1,1)$ for $D=1$ and $(2,2,1,1)$ for $D=2$. The following K values at those endpoints give a linear upper envelope $(2-d)K_1+(d-1)K_2$ sufficient to reach $15y$. Terminating decimals are exact.

| l within the six-slot interval | $K_1$ | $K_2$ |
|---|---:|---:|
| up to .108 | 3 | 5 |
| .108 through .121 | 3 | 6 |
| .121 through .122 | 3 | 8 |
| from .122 | 6 | 0 |

Use two disjoint edges for 3 and 5, matching the two doubles together when both are present. For 6 in the second column of counts $K_2$, use a three-vertex path and isolate with the center and one neighbor doubled. For 8 use a four-vertex path with the two central vertices doubled. For 6 in $K_1$ use a path on five vertices with an internal vertex doubled. The required paths have positive definite Gram from the indicated thresholds. The endpoint comparisons use decreasing x and increasing y. For a whole row use y at the right endpoint and the smaller of the two upper envelope values at the endpoints. The [generator](check.py) checks these signs and all path Gram coefficients. The last comparison remains true through .2, even though the interpolation using $d\ge1$ stops earlier.

For N = 5 above the second switch, mix $(D,K)=(0,5)$ from a pentagon and $(1,5)$ from a four-vertex path with one internal vertex doubled. The pentagon is available from .154. Since $10x\in[0,1]$ and $10y<5$, these and the corresponding empty graphs suffice.

## 4. The six exceptional values

For N from the exception table use six distinct vertices with $N-6$ of them doubled, giving $D=N-6$. The minimum and maximum K over those choices, in table order, are
$$
 (8,8),\ (5,9),\ (7,11),\ (7,12),\ (7,9),\ (2,4).
$$
For $D=N-5$ use five vertices, $N-5$ of them doubled. Take K zero for N = 8. For N = 7 take K from zero through five by the matching construction, or through ten in exception 6 using adjacent doubles on the pentagon. With $f=N-5-\binom N2 x$ the six-vertex component needs weight f. In each case $0<f<1$ and
$$
 f K_{\min}<\binom N2 y < f K_{\max}+(1-f)K_{\rm five}.
$$
Both verifiers check the ranges even when x and y vary independently within their rational endpoint bounds.

Every next length fails $x\binom{N+1}2\ge N+1-6$ except for exception 1. In that case eight slots require $D\ge2$. Equality forces six distinct directions with two doubled in the six-cycle, hence $K\ge10$. Thus $28y\ge10(3-28x)$ would be necessary, but the bracket in [phase.csv](phase.csv) gives the strict reverse. Larger lengths would restrict to the forbidden one.

## 5. An exact and stable separation at $l=1/10$

Here $(x,y,1-x-y)=(19/234,27/130,32/45)$ and $v=11/15$. These numbers give the [rooted iid violation](../../joint/conditional/README.md#6-even-four-jointly-sampled-planes-can-pass-the-wrong-tests) $87/33800$. The following new test uses only the two-plane event
$$
 \mathcal E=\{d\le\delta,\ \min(|m+11/15|,|m-1/10|)\le\delta\},\qquad \delta=1/500,
$$
where $m=\langle X,Y\rangle$ and $d=|X\wedge Y|$ for oriented unit simple bivectors in $\mathbb R^6$.

**Clique lemma.** No six planes have every pair in $\mathcal E$.

Suppose otherwise and mark near-negative edges. Negative triangles are excluded by the same vector sum bound with error. If two edges share a vertex B, write their endpoints A and C. For $W=A+2v B+C$,
$$
 \|W\|^2\le2+4v^2+2(l+\delta)+8v(\delta-v)<1/9 .
$$
Yet any fourth vector D would satisfy
$$
 |\langle W,D\rangle|\ge
 \min_{i,j,k\in\{-v,l\}}|i+2v j+k|-(2+2v)\delta>1/3 .
$$
Hence negative edges form a matching. Its exact target Gram has smallest eigenvalue at least $1-l-(v+l)=1/15$.

To use dimension five even in the full space, adapt the [common-plane map of Report 16](../../support/codes/README.md). Use the first plane as $e_1\wedge e_2$ and write any listed plane as
$$
 X=s e_1\wedge e_2+e_1\wedge p+e_2\wedge q+R,
$$
with $p,q$ in the complementary four-space and R a bivector there. Then $|R|\le\delta$. Use an orthogonal skew map J on the four-space, a right-angle rotation in two perpendicular coordinate pairs. Form $F(X)=(s,p+Jq)\in\mathbb R^5$. In $X\wedge Y$ the coefficient bivector on $e_1\wedge e_2$ is $sR'+s'R-p\wedge q'-p'\wedge q$. Therefore $|p\wedge q'+p'\wedge q|\le3\delta$. The skew form for J has norm $\sqrt2$, so the inner product of the two images differs from m by at most $3\sqrt2\,\delta+\delta^2$. This includes diagonals by simplicity. Every row sum of absolute errors from the exact matching Gram is at most
$$
 6(\delta+3\sqrt2\,\delta+\delta^2)<1/15 .
$$
The image Gram must be positive definite by the quadratic form bound, contradicting its rank at most five.

**One common measure.** For any probability $\mu$ on these planes, allowing extra marks such as radius, and any integrable nonnegative weight h,
$$
 \boxed{\displaystyle
 \mathbb E_{\mu^2} h(X)h(Y)\mathbf1_{\mathcal E}(X,Y)\le
 \frac45(\mathbb E_\mu h)^2 .}
$$
For finitely many points, transfer the total weight of a nonadjacent pair to whichever has the higher weighted neighbor sum. The objective cannot decrease. A remaining clique has at most five members and Cauchy gives the bound. For general laws draw a large independent sample from the normalized reweighted measure and apply the finite inequality to its empirical law. Off-diagonal terms have the required expectation and diagonal terms vanish. Pass to the limit. Thus the same bound applies after conditioning both draws on any common positive-mass stratum. A continuous test is given by replacing the indicator with the positive part of one minus 500 times the maximum of d and the minimum angular error in $\mathcal E$. The target still attains $1-x$ on that test. No price comparison for arbitrary splitting is inferred.

**All interior parameters.** The same proof gives the sharp factor $1-1/r$ for the exact event $d=0,\ m\in\{-v,l\}$ in place of $\mathcal E$, with $r=5$ away from the six exceptional parameters and $r=6$ at them. Indeed the anchor map F is isometric on any clique when $d=0$, so §2 applies even for planes without a supplied star. Equal weights on a matching of five vertices (including one isolate) or on the exceptional six-vertex Gram attain the respective factors inside a star. The target event has probability $1-x$, so every mixture of product laws is separated by at least $1/r-x>0$ in total variation. The same holds for arbitrary-length extendibility by applying the finite inequality to empirical measures of batches of length N and letting $N\to\infty$.

**Sharp TV for every N.** Let $N=5q+r$, $0\le r<5$ and
$$
 x_N=\frac{5q(q-1)+2rq}{N(N-1)} .
$$
The exact minimum total variation distance (supremum over events) from the target pair to the pair of any N-exchangeable batch is
$$
 \boxed{\max(0,x_N-19/234)} .
$$
It is $23/1638$ at seven and tends to $139/1170$. Indeed the event graph in each batch contains no six-clique. The elementary Turán bound gives probability at most $1-x_N$ for a random distinct slot pair. To recall a proof, for a k-clique-free graph let b be maximum degree. The b neighbors omit a clique of order $k-1$, and all edges with an endpoint outside their set number at most $(N-b)b$. Induction starting from the edgeless case bounds the total by the edges of a complete $(k-1)$-partite graph. Balancing sizes maximizes this count by moving one vertex from a larger part to a smaller part if they differ by at least two. Apply with $k=6$.

Through N = 6 the earlier exact construction applies. For $N\ge7$, take the five directions with two matched negative pairs and an isolate. Assign balanced multiplicities, permute slots uniformly and rotate jointly. The equality mass is $x_N$. Randomly assigning the five multiplicities to vertices gives negative mass $(1-x_N)/5$. For $N\ge9$ this is at most $27/130$ and the remaining contact mass $4(1-x_N)/5$ is at most $32/45$ since $x_9=1/9$ and $x_N$ is nondecreasing. Monotonicity also follows by restricting a balanced multipartite graph to random smaller subsets. For N = 7,8 instead make the negative mass exactly $1/5$ by interpolating with the assignment matching the largest two multiplicities together, giving negative masses $5/21,6/28$ there. The contact mass remains at most $32/45$. All cosine components have identical conditional Haar pair distributions to those in the target. Thus only the equality mass increased, proving sharpness. For arbitrary-length extendibility use a single shared rotation and iid uniform draws from the five directions. This attains the limiting distance. A fixed product law without the common rotation need not attain it.

This explains the distinction from the [observer experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md#4--why-no-fixed-finite-batch-can-replace-extendibility). Their parity-conditioned examples agree on every proper subbatch of any prescribed finite size. Here the candidate **pair is fixed** in advance. Its geometry already prohibits every extension beyond a specific length, including mixtures of iid laws. Neither conclusion imposes a physical supplier or an execution rule.

## 6. Verification

Run in this directory with Python 3.12, SymPy 1.14, Lean 4.36.0 and matching Mathlib on LEAN_PATH.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Extend.lean
~~~

[Primary checks](check.log) use characteristic polynomials and real root isolation. The optional --write flag regenerates the JSON and two CSV files. [Standard-library replay](replay.log) expands every representative under every permutation and verifies that the orbits partition exactly the 5,789 labeled triangle-free graphs among all 32,768 candidates. It recovers the characteristic coefficients at 13 integer arguments by Newton traces. The degree is at most twelve since the cleared matrix entries are quadratic. It checks the full open interval by the Descartes rule on charts $(a+bt)/(1+t)$, verifying both omission-free root isolation and signs of the lower coefficients. It independently checks the exceptional count envelopes and [batch table](batches.csv). [Lean](lean.log) verifies eight scalar lemmas, including the path and projection margins and the two generic switches. The Gram classification and probability arguments are written proofs with the stated finite computational steps.
