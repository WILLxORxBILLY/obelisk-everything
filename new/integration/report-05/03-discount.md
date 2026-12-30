# 03 · A discounted transport exponent and a test across two exits

## Theorem 4 · Exact exponent for a deterministic register

Keep the independent-letter contract of 02. A deterministic register starts at one definite point per root, uses permutations and may prepare an arbitrary terminal state at each point. Thus the target can be nonsharp. There is no intermediate seed. For each compatible nonempty profile $S$ ($r(S)\le e$) give a capacity $c_S\ge0$ with root cover $\sum_{S\ni q}c_S\ge1$ for each required root. Allow arrows $S\xrightarrow a U$ when $\varnothing\ne aS\subseteq U$. Use nonnegative flows only on these arrows. Define $\Lambda$ as the infimum of $l\ge1$ for which
$$
 \sum_U x^a_{SU}=c_S\quad(aS\ne\varnothing),\qquad
 \sum_S x^a_{SU}\le l c_U
$$
are feasible. Then
$$
 \lim_T D_{\rm det}(T,e)^{1/T}=\Lambda.
$$
If $\Lambda=1$ the growth is at most polynomial, and bounded exactly when feasible at 1. This gives a sufficient polynomial test at the unresolved boundary of 02, for **all** physical models. Its general lower bound applies only to deterministic starts and updates. Equality at 1 with the old two-margin test follows by routing the remaining sources to the unused column capacity, since all empty images are allowed.

**Upper bound.** At any feasible $l$, put $\lceil L_t c_S\rceil$ slots on a separate layer $t$ for each positive capacity. For one letter scale its row flows by $L_t$, floor and round up enough positive entries to match the row count. Each column needs at most $L_t l c_U+n$ slots for $n$ profiles. Take $L_0=1$, $L_{t+1}=lL_t+n/c_{\min}$ where $c_{\min}$ is the smallest positive capacity. Each required slot maps injectively to a next-layer slot with all successor obligations. A fixed permutation completes the prescribed maps. Summing layers has exponential base at most $l$.

If $\Lambda=1$ and feasibility holds only from the right, take $l=1+1/T$. A basic feasible solution has entries ratios of determinants polynomial in $l$ of fixed degree, by standard form with slack variables. There are finitely many bases. Near 1 every nonzero such ratio and its reciprocal are bounded by a fixed polynomial in $T$, by factoring powers of $l-1$. Thus the construction costs only polynomial dimension. No strict feasibility or Perron vector is needed.

**Lower bound.** At each depth of an actual device label each reached point by the set of all obligations that reach it at that depth. Its profile is compatible. Let $c(t)$ count these labels and use the actual partial injections for flows to the next layer. For a fixed $1<l<\Lambda$, sum the source counts and flows for $t=0,\ldots,T-1$ with weights $l^{-t}$. This meets the row and root constraints. The column bounds hold with additive error at most $l^{1-T}D_{\rm det}(T,e)$ per coordinate by shifting the sum one step. A Farkas certificate for infeasibility at $l$ excludes all such relaxations below a fixed positive error. Equivalently the projection of the polyhedron with one nonnegative error variable is closed and omits zero. Hence $D_{\rm det}\ge c(l)l^{T-1}$ for some $c(l)>0$. Send $l$ up to $\Lambda$. The word tape makes the feasible range nonempty, also directly seen by sending singleton capacities to singletons with $l=|Q|$.

**Comparison with Blueprint.** With pairwise incompatible singletons (meaning that no pair can share a slot), the column conditions become incoming sums bounded by $lc_j$. This is the radix-one spectral comparison in Blueprint 7ddec84a, `new/blueprint-cyclic/GROWTH.md`, with a common clock only for our exponent upper bound. Blueprint's policy-resolvent theorem identifies the critical polynomial degree as well under its cumulative all-start, mandatory-label convention. Its later 5a69027c `new/blueprint-binary/SPECTRAL.md` verifies a tight policy by a polynomial identity and signs near the Perron root. Here a single incoming row can split its flow among **overlapping supersets**, and different letters can use the same slots. No undo receipt is released. Even a deterministic obstruction can overprice a quantum or randomized device. For example a binary symmetric reset below its tolerance threshold has $\Lambda=2$ whereas its mixed rate is $1-h_2(p+e)$ by Report 04.

## A conflict that no individual component detects

Use nine vertices. Start at $u$. Letters $a,b$ reset $u,v$ to $u,v$ respectively. Letter $x$ takes $u$ to $p$ and $v$ to $q$. At $p,q$ use $c,d$ resetting to $p_0,p_1$ and $q_0,q_1$ respectively. At either $p_i$ keep using $c,d$ to reset within the $p$ pair, and likewise for the $q$ pair. A final letter $z$ is legal only at $p_0,q_1$, taking them to the **same** terminal sink $s$. It has no other use. There is one binary terminal request before $z$, required only at $p_0$ with yes probability $p_*$ and $q_1$ with yes probability $1-p_*$ for $0<p_*<1/2$. There is no terminal demand at $s$.

Every SCC on its own can be implemented by a constant answer. Even a common legal suffix from the first folded pair never sees conflicting requests. After $x$ the same last reset can only select equally indexed vertices, and $z$ reports nothing. Nevertheless the first fold forces the simultaneous profile $\{p,q\}$. Its images under $c,d$ form a second recurrent component with two reset vertices $\{p_0,q_0\}$ and $\{p_1,q_1\}$. Their fold sees a conflict of radius $1/2-p_*$. Thus the exponential lower bound applies for every smaller tolerance. At and above that tolerance one point works. This is a second fold on a profile graph, not a legal reversal of $x$.

### Exact deterministic exponent for the example

In fact $\Lambda=2$. With deterministic starts, all histories reaching $u,v$ with different current vertices either have disjoint registers or some shared point is reached. In the latter case, after $x$ and then reset words of length $k$ the two possible answer obligations distinguish the last reset at that shared point. By cancellation they distinguish all $2^k$ words of that length. If no shared point occurs by depth $t$, the first reset component distinguishes all $2^t$ words already. This argument alone would give only a square-root exponential bound. To see the full rate use capacities.

Collect every positive profile containing $u$ or $v$ into a mass $M$. Give the subfamily containing both mass $H$. At either reset all this mass maps to a profile containing the corresponding singleton. Thus $2M\le l(M+H)$. At $l<2$ this forces $H>0$. Its $x$ image gives positive capacity carrying $\{p,q\}$, and subsequent images positive capacity carrying the synchronous pairs. Let $N$ be the mass of profiles containing at least one synchronous pair. No profile can contain both pairs below threshold. On each of $c,d$ all of $N$ goes to a profile carrying the corresponding pair. Hence $2N\le lN$, impossible. To attain exponent one bit, store one bit per reset, plus the entry times of $x,z$ and the clock in polynomial space. This proves $\Lambda=2$.

### Mixed and quantum costs on the same graph

For this **one-sided** demand (only $p_0,q_1$ asked), a naive independent binary-channel converse at the second component assumes the initial side has been forgotten perfectly. It need not be. The following bounds are valid without that assumption. Put $v_*=p_*+e<1/2$, $r(t)=1-h_2(\min(1/2,t))$.

At any time $k\ge1$ in the first component under fair resets, write $\rho_0,\rho_1$ for the conditional memory states given its last bit. If their trace distance is $b_k$, entropy gained is at least $1-h_2((1-b_k)/2)$ by the optimal binary test. Choose the comparison state $(\rho_0+\rho_1)/2$ and send it through $x$ followed by fair resets. When the last reset is $c$ the yes probability is at most $v_*+b_k/2$, and when $d$ it is at least $1-v_*-b_k/2$, by isometry and the shared channel. Thus
$$
 \log_2 D_T\ge (T-k-1)r(v_*+b_k/2).
$$
Together with the summed first bound this implies a positive rate. For example splitting the horizon in halves at any $0<b<1-2v_*$ gives a lower rate of at least half the minimum of $1-h_2((1-b)/2)$ and $r(v_*+b/2)$. The upper rate is at most $1-h_2(v_*)$ by using the noisy reset code either on the entire first component and conveying the surviving answer unchanged, or on the second component and ignoring the first. We do not claim these two estimates coincide.

**Matched variant.** Ask the two noisy bit laws already at $u,v$, additionally at both $p_i,q_i$ according to their index. Then each component requires the noisy rate and the total rate is exactly their maximum $1-h_2(v_*)$. The converse uses either individual component. For the upper construction freeze the first component at $x$, then start a fresh second code. Allocate log sizes proportional to **elapsed** times by using a fixed long chunk size and charging at most one unfinished chunk per segment as in 01. Store the crossing times and apply one shared decoder. This matches both mixed classical and quantum cost.

## Receipts and released outcomes

Hidden-return b28d9b98, `new/hidden-return/04/REPORT-04.md` §§3, 6, uses initial atoms, released deterministic pre-action outcomes and a joint law over all adaptive cylinders. Its survivor constraints and equality cases for the delayed echo do not follow by placing our single-stop centers on multiple dates. In particular neither a sampled cutoff plan in 02 nor the block branches in 01 are public randomizers. Supplying receipts, measuring them on the way, or permitting the observer to condition on their values changes the test. Compare [observations 44](../pins/44.tsv) and [45](../pins/45.tsv).
