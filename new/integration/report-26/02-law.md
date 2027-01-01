# 26.2 · Exact prices for every bank size

All claims use the [serial game](01-contract.md). Take exactly k used labels, $C\le k\le H$. Smaller k cannot separate a largest identical signed class, even with unlimited queries. Let
$$
 f(a)=a(a+1)/2,\quad
 T(n,k)=k f(\lfloor n/k\rfloor)+(n\bmod k)(\lfloor n/k\rfloor+1).
$$
The latter is the least sum of f over k nonnegative integers of total n. Moving one unit from a part at least two bigger than another strictly helps.

## Simultaneous optimum

Define
$$
 L=\sum_i(c_i+d_i-k)_+,\quad
 P=\min\{D,\max\{L,\lceil(H-k)/2\rceil\}\},\quad
 A=\min(k,H-2P).
$$
Then the minimum number of one-way test codes Q, the minimum sum of one-way visits V over distinct histories, and the minimum worst one-way depth b are
$$
\begin{aligned}
Q&=H-P-A=\max\{M-k,\lceil(H-k)/2\rceil,L\},\\
V&=T(P,k)+T(H-P,k)-A,\\
b&=\lceil Q/k\rceil=\max\{\lceil M/k\rceil-1,\lceil(H-k)/(2k)\rceil\}.
\end{aligned}
$$
They are attained **together**, with one decoder and its literal inverse. At allowance B per direction the least feasible k is precisely
$$
 K(B)=\max\{C,\lceil M/(B+1)\rceil,\lceil H/(2B+1)\rceil\}.
$$
This part agrees with the one-way result. The new controller and work prices evaluated at any admissible k are as follows.

| Quantity | Exact minimum |
|---|---:|
| Private action values / attained handoffs | $R$ / $H$ |
| Reader codes in its four modes | $k+2Q+H$ |
| Public codes including independent CAP and POP | $k+2Q+3H$ |
| Reachable controller–source stops, streaming | $4H+2V$ |
| Reachable stops with closed split tape | $2W+2H+2V$ |
| Sum of complete transaction ticks, one case each | $2\sum_w |w|+4H+2V$ |
| Worst tests of a literal mirror | $2b$ |

A rectangular implementation must reserve private and public registers even for their unattained products. The reachable numbers count ordered configurations at distinguishable stops. Tallying histories once is counting work, not averaging under a law. A lower k need not reduce the whole controller. At k = H there is no test work. The statements do not minimize gate count or assume that a packed representation can bypass the private tap.

### Proof of the lower bounds

Inside any label, a support occurs once as a singleton or twice as a pair of opposite signs. Write x for its number of paired supports, y for the singleton count and $z=x+y$. Let $p_i$ be the number of labels where support i is paired. Necessarily
$$
 (c_i+d_i-k)_+\le p_i\le d_i,\qquad p=\sum_i p_i=\sum x,\quad\sum z=H-p,\quad\sum y=H-2p.
$$
Follow denials until no actual case remains. Until a support is queried its histories cannot branch away. On a hit, its answer uniquely identifies the spelling in that label. Extra delays, repetitions and tests of absent supports can only add work. Every pair must be addressed and only one singleton may remain by exclusion. Thus $q=z-[y>0]$ is the shortest maximum depth in this label. The minimum sum of depths is
$$
 v=f(z)+f(x)-[y>0].
$$
Indeed put the pairs first by exchanging any earlier singleton with a later pair. If a singleton is last, it has depth $z-1$ rather than z. This includes the zero-test singleton. Branching on success cannot beat this denial path.

The aggregate visit bound is
$$
 V\ \ge\ T(p,k)+T(H-p,k)-\min(k,H-2p).
$$
No repeat of a (private table, public code) can occur within a halting scan. Across two histories the same configuration would have the same final answer. So visits really give distinct occupied test stops. For the return use inverse locality. Read its route backward from the same label. The count of internal CLEAN stops is at least the number of inverse tests by the two pure endpoint links, even with extra delays. Every directed stop in this reversed scan also occurs physically. The four non-test modes require H joint stops each, because of actual-history recovery, including on interrupts at CAP and POP.

The displayed lower bound on V is minimized at P. Its forward difference at p equals
$$
 \lfloor p/k\rfloor+1-\lceil(H-p)/k\rceil+
 \min(k,H-2p)-\min(k,H-2p-2).
$$
For $H-2p\ge k+2$ this is nonpositive, at $k+1$ it vanishes, and for $H-2p\le k$ on the feasible step it is positive. Clip to $[L,D]$. For an unmerged forest the test-node bound by summing q is $\max(p,H-p-k)$. At P this equals the stated Q by clipping at the same intersection.

There is a separate issue of **merged control nodes**. The sum of per-label test nodes by itself need not lower-bound an arbitrary shared program. Contract pure stretches. In the union of reachable walks k roots can reach at most $k+2Q$ different leaves because every tested node has at most three outgoing edges. Formally every non-root needs one incoming edge. On restricting to a fixed majority orientation of every support, each test has only two outcomes, giving $M\le k+Q$. Finally the two sign cases paired in a label must reach a common test of their support before separation. For one support different paired labels cannot use the same such test code, since even the same positive table would then have to produce different histories. Different supports require different addresses. This forces $Q\ge\sum p_i\ge L$. Apply the argument again to the inverse of cleanup. These three bounds match Q, even allowing mergers.

Denial paths give $M\le k(b+1)$ and $H\le k(2b+1)$. The L term does not increase the resulting depth. If at most b supports exceed k in total size, their excesses sum to at most bk. Otherwise subtract at least $(b+1)k$ from H. This proves the b formula once the balanced construction is given.

### One simultaneous schedule, including the spare slots

Choose any admissible $p_i$ summing to P by distributing the slack. Make $p_i$ pair jobs and $c_i+d_i-2p_i$ singleton jobs. Their total at i is at most k. Give each job one label, at most once per support per label. The following construction balances **all three** counts x,y,z in their respective floor and ceiling bands.

Group consecutive supports greedily into bins of capacity k jobs, never cutting a support. Construct a circulation with source → pair and singleton pools → bins → sink → source. Arc values are the specified totals. Decompose it into k integral unit-colour circulations, each arc taking floor or ceiling of its original average. To extract one colour with r remaining, divide the residual by r. Round on undirected cycles of nonintegral edges, adding along traversal and subtracting against traversal until one more edge becomes integral. An undirected degree of one is impossible by flow balance. Integral edges never move. Since every original interval has width at most one, either the chosen value is forced or removing it leaves the remaining average inside that same interval. The bin outputs now give at most one job per bin per colour. Route the jobs inside each bin in interval order. Thus no label repeats a support, and each label is occupied since $H-P\ge k$ (if $L>0$, total jobs at the minimal pairing is at least k, and clipping respects this).

If $H-2P\ge k$ every label has a singleton and $q=z-1$. Otherwise $y\le1$ in each label and $q=x$. In both cases q is balanced and the number of singleton-bearing labels is A. Pair-first scans attain Q,V and b. The matching inverse and the spare-code construction of §26.1 install the controller. This proves the table.

### Succinct compilation

For any original arc in a floor/ceiling band $[a,a+1]$ with residual t, repeat a chosen high value at most $t-ra$ times and a low value at most $r(a+1)-t$ times. Take the minimum positive applicable budget and r. Each nonfinal repetition strip pins at least one new edge to a boundary for the rest of the algorithm. Hence at most the edge count plus one strips suffice. A chosen colour is located arithmetically, without iterating through its predecessors. Within each bin and pool consume successive job ordinals. Within a support take matching opposite ordinals first and then the two singleton tails. The two interval maps invert by quotient and remainder.

In the complete-cross quota-two family a live key records each multiplicity and first paid position parity, the stationary offset or absence, and inversion parity. The paid guard at depth j is the initial bit XOR depth parity XOR local count parity. Opposite parities of a double and prescribed incoming guards follow. A common successful exterior forces multiplicities by subtraction, first parities by the incoming grade and E offset by the cut. Displacement then agrees. The sign cross term depends only on inventories. Thus the support and sign hypotheses hold. Use the grouped census and ranking from [§25.4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/de92624e61c2cb8b3e6ec0360bfe3842debce009/new/integration/report-25/04-scale.md), copied in [inventory.py](inputs/inventory.py) and [compiler.py](inputs/compiler.py). Count words by deleting the last paid letter, tracking the four parity/multiplicity counts and the inversion bit. Renamings swap the two orientations if needed. Rank via consecutive incoming branch intervals. The offset restores E when paid length falls to that offset. This also explains why the actor and the previous key can be recovered without a reverse label. The census buckets group unsigned keys by counts inside the two initial guard populations and feasible offsets. Polynomially many groups suffice. Filling pair slack creates at most three runs per group. Consecutive bin totals sum to more than k, so the number of bins is at most $2(b+1)+1$. Thus for polynomial one-way depth the compressed schedule, rank and local access use polynomial arithmetic in n on polynomial-bit integers. Expansion of the full circuit truth table is not polynomially claimed.

At 24 actors, half initially positive and central E, the floor uses 43,294 census groups, 43,311 segments, 30 strips and depth 16. [Exact large integers](data/sizes.json) include sampled accesses and inverse ranks. In the all-positive central even family of Report 25 every complete paid order is a permutation of adjacent pairs. All orientations on a support agree by the consecutive-pair form (any two exposed singleton endpoints have fixed order by position parity). Thus $D=0$, $k=n!$ at the floor and $H/k\to8e$. Eventually $b=21$, $Q=H-k$, and
$$
 V/k\to 231+22(8e-21)-1=176e-232 .
$$
The globally fixed panel still needs order $n^5$ tests there. These are asymptotics for this family only.

### Counting and the December defect

Let the signed unit vector of an unsigned cell i of size $n_i$ have entries $s_w/\sqrt{n_i}$. Use the projection onto these cell vectors and append a fixed live letter. The cell sign ratio is constant on a live edge and append is injective. The projected squared norm is $n_i/n_t$ on edge $i\to t$. In $D_{\mathrm{proj}}=L_{\mathrm{proj}}^*L_{\mathrm{proj}}$ with $L_{\mathrm{proj}}=(I-\Pi)T\Pi$, the corresponding diagonal loss is one minus that gain. From the singleton root the gains recover the sizes. Multiplication by the diagonal sign instead gives loss $1-(c_i-d_i)^2/n_i^2$. Thus these **two** equal-count projections recover the inputs to all the prices, with the length grading for time. A single sign loss cannot do so. Under unknown weights the append gain is the backward mass fraction times a squared Bhattacharyya overlap, as in [Entropy 43](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d2780f3c9f2e2bed49fffa3b1d72d88fed48070c/new/entropy-geometric-frontier-20261228/fibres/append/Append.md). Even equal masses of the two signs can be carried by multiplicities 3 and 1 or 2 and 2. Their label floors differ. No Hilbert dynamics is assumed in this counting identity.
