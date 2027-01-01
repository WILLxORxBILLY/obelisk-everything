# From ready pairs to the experienced law

[Report 37](../process/Contraction.md) · [Sharp faces](Threshold.md) · [Cut test](Cuts.md) · [Earlier random-pair argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/operation/UNIFORM.md)

## A.1 An exact deterministic criterion

Keep distinct individuals, retain both operands and enlist one XOR child per positive unordered pair, once. Assume an infinite sequence of actual productions, one child per event. Take $F$ to be the nonzero meanings of a binary nondegenerate alternating space of even dimension $r\ge4$. Require each meaning to appear at least once. The installed six-bit inventory already has this property. Isolated zeroes neither meet nor appear as children. Read one exposure per child. No order or sampling law is specified.

At population size $n$ let $N_i$ be the actual counts, $x_i=N_i/n$, $b_i$ the initial counts, and $c_n$ the actual next output. Form the following counts from the boundary **before** the next act. Both orders are included in the polynomial only.
$$
 F_i(x)=\sum_{u\sim v,\ u+v=i}x_u x_v,\qquad Q=\sum_i F_i,\qquad
 R_i(n)=n^2 F_i(x)/2-(N_i-b_i).
$$
$R_i$ counts unused compatible pairs of output $i$. Each spent pair has already supplied exactly one child there. Put $p_i(n)=R_i/\sum R_j$ and $A_i(n)=\sum_{t<n}p_i(t)$, starting at the initial size. These are ratios and sums of measured opportunities. No assumption on the probability of the next act enters.

Use a scalar contact score, with sums over meanings,
$$
 S=\sum x_i^2,\qquad T=\sum x_i F_i(x),\qquad G_i=S F_i-Tx_i .
$$
$S$ counts normalized coincidences. $T$ counts positive triples completed at their third meaning. $G$ uses arithmetic on these counts. The test reads the score on the issued act and the score averaged over ready pairs.

**Theorem.** The empirical birth law converges to the uniform completed-expression law **if and only if** both tests pass.

1. For every fixed $a>1$, the cumulative score shortfall on $[n,\lfloor an\rfloor)$ is at most sublinear in this one-sided sense
$$
 \liminf_{n\to\infty}\frac1n\sum_{t=n}^{\lfloor an\rfloor-1}
 \left(G_{c_t}(x_t)-\sum_i p_i(t)G_i(x_t)\right)\ge0 .
$$
2. Every meaning with divergent opportunity $A_i$ receives
$$
 \liminf_n\frac{N_i(n)-b_i}{A_i(n)}>\tau_r,\qquad
 \tau_4=3/4,\qquad \tau_r=2/3\quad(r\ge6).
$$

Both strict constants are optimal even with eventual service of every individual pair. Neither test alone suffices. The second test may even be confined to subsequences $n_j$ with $x_i(n_j)\to0$ and $A_i(n_j)\to\infty$, with the same strict inequality on each such subsequence.

This is an equivalence of **tests on issued histories**. It places no optimization rule in the primitives. It requires no fairness across the edges producing a given output. The ready surface has to be accountable, including spent contacts. It can be reconstructed from counts of meanings and births if the permitted inventory is exactly as above. With a hidden eligibility restriction this reconstruction can fail.

## A.2 Why the score works

The proof adapts the parity lane's cubic and missing-support argument to deterministic histories. Define
$$
 \Phi=T/S^{3/2},\qquad
 J=S\sum_i F_i^2-T^2=\sum_{i<j}(x_i F_j-x_j F_i)^2 .
$$
This is an expansion in scalar counts. $S\ge1/|F|$. The triples defining $T$ are closed under all permutations, hence $\partial_i T=3F_i$. From $x_{n+1}-x_n=(e_{c_n}-x_n)/(n+1)$ and $\sum x_iG_i=0$,
$$
 \Phi_{n+1}-\Phi_n=
 \frac{3G_{c_n}}{(n+1)S^{5/2}}+O(n^{-2}).
$$
Thus the score is a first difference of a scale-independent production statistic. No physical inner product is being postulated.

Write $D_i=\sum_{j\sim i}N_j$. Parents of $i$ both meet $i$, hence $D_i^2\ge N_i-b_i$. Taking a most frequent $i$ gives $n^2Q\ge N_iD_i$, at least a constant times $n^{3/2}$ eventually. Removing spent pairs changes the normalized vector $F/Q$ by $O(n^{-1/2})$ in total absolute difference. Thus the pre-act average of $G$ equals $J/Q+O(n^{-1/2})$.

Put $E_t=G_{c_t}-p(t)\cdot G$. On $[n,an]$ the increments of $x$ are $O(1/n)$ and $E_t$ is bounded. Divide this interval into $k$ fixed proportional subintervals. On each the positive multiplier $3/((t+1)S_t^{5/2})$ varies by $O_a(1/(kn))$. Replacing it by its left value costs $O_a(1/k)$ in total. Each complete subinterval has unweighted sum bounded below by $-o(n)$ by test 1, with rounding costing $O(1)$. Any two partial ends cost $O_a(1/k)$. Taking first $n$ then $k$ large bounds the weighted sum below by $-o(1)$ uniformly over subintervals. Since $Q,S\le1$,
$$
 \Phi_v-\Phi_u\ \ge\ 3\sum_{t=u}^{v-1}\frac{J(x_t)}{t+1}-o(1)
 \quad(n\le u\le v\le an).
$$

## A.3 All possible resting shapes

$J=0$ means $F_i=Qx_i$ by proportionality and summation. If $Q=0$ the support is silent and $\Phi=0$. Otherwise the support $P$ is closed under positive sums with no isolates. On each connected component all positive coordinates are equal. Indeed maximize $x_w/x_{w+s}$ for fixed $s\in P$ over its neighbours. The turn by $s$ pairs each decomposition with one of $w+s$ by moving exactly one parent. Every term ratio is bounded by this maximum. The pair $(s,w+s)$ gives its reciprocal. A maximum above one contradicts $F_i=Qx_i$. This is the restricted ratio argument of Settle. For degree $d_C$ in component $C$ the common coordinate equals $Q/d_C$. Normalization uniquely fixes $Q$. There are finitely many such stationary shapes and hence finitely many critical values of $\Phi$.

If $\Phi$ had two different limit extremes, there would be infinitely many downward crossings of a closed interval strictly between them avoiding the critical values. Throughout such a crossing $J$ is bounded below by a positive constant by compactness. Steps of $\Phi$ vanish. An excursion from the upper endpoint to the lower, staying inside up to vanishing endpoint errors, cannot last to twice its starting index, since the estimate then gives a fixed rise above the upper endpoint. A shorter crossing cannot give a fixed fall either. Thus $\Phi$ converges. If $J$ were bounded away from zero along a subsequence, slow changes of $x$ would preserve half that bound for a fixed positive proportional window and force a fixed rise again. Hence $J\to0$.

No silent vector can be a cluster point under test 2. If $x(n)$ tends along a subsequence to one with silent support $P$, then throughout the last sufficiently small fixed fraction of each such prefix the coordinates in $P$ stay bounded below, and the outside mass tends to zero by monotonicity of counts. Thus $Q\to0$ there. For $i\in P$ we have $D_i/t\le Q/x_i$ at time $t$ and $F_i\le(D_i/t)^2$. Consequently $p_i=o(1)$ uniformly on this interval. Some outside meaning has accumulated opportunity of order $n$ and only $o(n)$ births along a further subsequence. This violates test 2.

The cluster set is now finite. Steps tending to zero prevent crossings between disjoint small neighbourhoods of its members infinitely often. Thus $x$ converges to one nonsilent stationary shape.

## A.4 Why a missing sector must grow

Suppose $x$ converges to a shape supported on a proper $P$ as above. Partition outsiders into orbits under the turns by members of $P$. Each such turn preserves every component of $P$ and its weight. On each outside orbit $O$ the following amplification is constant,
$$
 \lambda_O=2\sum_C\frac{|\{s\in C:s\sim a\}|}{d_C},\qquad a\in O.
$$
Every contact between $O$ and $P$ gives a child in $O$, since the child is the outside operand turned by the inside operand. Set $W(n)=\sum_{a\in O}N_a(n)$. These contacts alone give
$$
 p_O(n)\ge
 \frac{\sum_{a\in O}N_a(n)\sum_{s\in P:s\sim a}N_s(n)-W(n)}
 {\sum R_i(n)}
 \ \ge\ (\lambda_O-o(1))\,W(n)/n .
$$
The subtraction bounds all spent cross contacts by their children, even when $W$ is tiny. The last step uses $x_s\to Q_*/d_C$ and $\sum R_i\sim n^2 Q_*/2$ at the positive limit $Q_*$. No independence of operands was assumed.

[Appendix B](Threshold.md) proves $\max_O\lambda_O\ge 1/\tau_r$. Use an orbit attaining the maximum. Its cumulative opportunity diverges because $W$ is eventually positive. Test 2 on the finitely many coordinates with divergent opportunity implies $W(n)\ge\alpha A_O(n)$ eventually for some $\alpha>\tau_r$, absorbing all bounded contributions. Thus for some $\delta>0$,
$$
 A_O(n+1)\ge (1+(1+\delta)/n)A_O(n).
$$
Multiplication gives growth at least of order $n^{1+\delta}$, impossible since $A_O(n)\le n$. This excludes every proper support. The full positive graph is connected, hence the limit is uniform. Conversely at that limit the ready proportions also tend to uniform by regularity. Every service ratio tends to one and every score tends to zero. Both tests are necessary.

For any finite connected separated family in Report 37 the same proof works with the largest reciprocal of the peak amplification over attainable proper nonsilent stationary supports, and any strictly positive lower service bound if there are none. A neighbouring outsider meets at least $1+d_C/2$ members in the touched component by pairing neighbours of a touched vertex. Thus each required reciprocal is strictly below one. For full coverage from the start the slow schedule in Appendix B attains that largest reciprocal on general families as well. Test 1 can alternatively be enforced by requiring cumulative observed minus ready counts to be $o(n)$ per output, by the same window partition argument. In that case their ratios on rare outputs still need attention.

## A.5 Nonvacuity without random draws or a prescribed outcome

A stronger contract gives an existence proof even if the choice among permitted contacts is adversarial. After sufficiently many complete levels start opportunity accounts at zero. Suppose each issued child has positive outstanding credit after this step's ready fractions have been added and before deducting its unit. Debit only that child. No comparison to a target frequency appears. We show this contract is indefinitely feasible on the full family, for **every** tie resolution. It is optional, requires rational arithmetic on the entire available inventory, and is not a primitive.

The credits $h_i=A_i-B_i$ (here $B_i$ counts births since opening) sum to zero and remain above $-1$, hence below $q$. At the uniform vector $u$, the derivative of $f=F/Q$ on zero-sum increments is $2M/(q/2)$ for $M_{ij}=1_{i\sim j}$. Two distinct nonzero rows have $q/4$ common hits, so $M^2=(q/4)(I+\mathbf1\mathbf1^t)$. The derivative contracts count error by a factor $2/\sqrt q<1$ in **norm** (its square for squared error). In a small closed ball of radius $\rho$ on the probability simplex this gives $\|f(x)-u\|\le c\rho$ for some $c<1$. Choose the ball small enough that all $F_i$ are bounded below. Then all $R_i$ are positive for large $n$, since spent counts are at most $n$. Also $\|p-f\|=O(1/n)$ uniformly there.

Start sufficiently late in this ball with error at most $c\rho$. Some credit is positive after adding one total unit. Every allowable issue keeps
$$
 x_n-u=\frac{n_0(x_{n_0}-u)+\sum_{t=n_0}^{n-1}(p(t)-u)-h(n)}{n}
$$
inside the ball by the triangle inequality, since the uniform error bound and $q^{3/2}/n_0$ together can be made smaller than $(1-c)\rho$. This closes the induction. Bounded credits imply both tests, even on rare outputs. Choosing the oldest pair within an issued output additionally serves every individual pair. Arbitrary within-output choices need not. These are integer-accounting consequences on a declared process with liveness. The basic algorithm supplies neither the account nor compulsory issue.
