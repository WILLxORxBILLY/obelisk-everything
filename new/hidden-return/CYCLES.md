# Which pasts must a reuse distinguish?

**Written theorem · finite checkpoint with feedback.** The earlier [Blueprint checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/47b952b34bb8bb76587f680889c86c455485909c/new/blueprint-width/CHECKPOINT.md) deliberately closes access to all but the last label. Here an old reading can control whether that last stop is used. How much of the discarded dependence can this restore? Even when recovery is exact, can small disagreements in the recorded laws hide much larger discrepancies in the histories?

## The experiment

There is one known word $y$ of length $L$. A past reading $a$ is available privately to the controller. A last stop $k\in\{0,\ldots,L\}$ can be reused. The admissible pairs form a known finite bipartite graph $E\subseteq A\times K$. They carry a supplied mass table $w$ with both margins known. No factorization is assumed. For the dimension and sharp lower bounds assume one strictly positive feasible table on $E$. Otherwise delete cells forced to have zero mass in every feasible table. Averaging one witness per remaining cell gives a relative interior point. This deletion is for probability only.

An admitted preparation for **any** such table labels each joint choice by an edge. Write and restore the earlier reading on a private register, then write and restore the prefix of length $k$ by two identical XORs. Keep $a,k$ for the controller. These are supplied correlated alternatives of the [weighted continuation interface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/47b952b34bb8bb76587f680889c86c455485909c/new/blueprint-dec21/RECORDS.md). The comparison experimenter receives only the stated totals. The same word must be present before each test. Use identical preparations or undo the gated XOR while its controls survive. A single sample does not supply an exact law.

Choose a finite code $c:A\to C$. For each requested label $b$, enact

$$y'_i=y_i\oplus ([c(a)=b]\land [k>i]).$$

This uses a supplied predicate, one **change** and **other** per site if wired directly. Equivalently authorize one prefix reuse or a hold. The observation is the mass of disagreement at each site. It is a tail of the selected subpopulation. Its total follows from the past margin. Successive differences, ending with a zero tail, therefore give exactly

$$B_{bk}=\sum_{a:c(a)=b} w_{ak}.$$

This includes stop zero. One color can be omitted because the column totals are given. The same calculation works for witness counts with count margins. No gate extracts a probability inside the language. We charge separately for **settings**, **joint labels** and **linear dimensions**. Two binary reports on different trials generally do not give their joint histogram.

## Theorem 1 · exact repair and sharp distortion

Split every stop into one vertex $(k,b)$ per incident color. Join $a$ to $(k,c(a))$ for every cell. Call this graph $H$. Keep all incidences, including parallel edges if a later contraction creates them. Let $\beta(H)=|E(H)|-|V(H)|+\#\text{components}(H)$.

1. The remaining affine dimension of ambiguity at an interior table is exactly $\beta(H)$. This is the least number of additional **linear scalar** measurements needed for all such tables. With no feedback use one color. Thus the gain in rank is $\beta(E)-\beta(H)$.
2. The recorded laws determine the joint table, hence every posterior on a positive-mass event and every future response using the pair, iff $H$ is a forest. Equivalently every cycle of the original bipartite support must visit at least two past colors. Thus the least joint alphabet is the least number of parts partitioning $A$ so that each part together with its incident stops induces a forest.
3. Add a hub for each original $k$ and one edge from every $(k,b)$ to its hub. Give original cell edges type **table** and hub edges type **meter**. For every simple cycle $Z$ in this augmented graph count the two types as $t_Z,m_Z$. The **best** constant in
   $$\|w-w'\|_1\le \kappa\|B-B'\|_1$$
   for equal input margins is
   $$\boxed{\displaystyle \kappa=\max_Z t_Z/m_Z}.$$
   A zero denominator gives infinity. An empty maximum is zero. The norm counts all cells or all color bins, including a bin inferred by subtraction. Equivalently both norms can be total variation for probability tables. This is a bound between two feasible laws, after tail differencing. It does not price sampling noise or give the same constant on raw site marginals.

**Proof.** Orient table edges from past to split stop. Two tables have identical rows and color bins precisely when their difference has zero divergence on $H$. Remove a spanning forest. Each remaining chord has one fundamental cycle. Subtract a signed multiple of that cycle to zero the chord without changing any other chord. The remaining circulation vanishes by peeling leaves. Thus the signed cycles give a basis. Small positive or negative multiples around an interior table are possible. Fewer linear measurements have a kernel there, while one cell per chord suffices and is measurable by a singleton gate and tail differences. Distinct tables with the same column margins differ in a past posterior given a positive column. This proves the first two parts, including necessity for the all-inquiries contract.

Now drop equality of $B$. Extend each table difference uniquely to a circulation by sending the corresponding bin difference along each meter. Conservation at a hub is exactly equality of its stop margin. Conversely every circulation gives such a perturbation. Reverse negative edges and carry their magnitudes. Following positive edges must revisit a vertex. Subtract the least flow on the resulting simple cycle, delete zeros and repeat. This terminates and never cancels a used direction. The two norms are therefore the **same** nonnegative combination of the two cycle counts. This proves the inequality. A signed unit circulation on a maximizing cycle times a small scalar, added to the interior table, attains equality or gives an invisible nonzero difference. This also proves sharpness for rational positive input after clearing denominators. For a fixed small integer count table, a requested perturbation may be infeasible. No arbitrary-precision integer packing lower bound is asserted.

**Operational consequence.** With fixed margins, the worst possible discrepancy over all yes/no queries of the pair is half the table norm. A single past query conditional on $K=k$ differs by at most $\|w-w'\|_1/(2P(K=k))$ for normalized laws. This follows by summing positive differences in that column. The denominator identifies the additional problem with rare inquiries.

## Two possible pasts per stop

Contract each degree-two stop to an edge between its possible pasts, yielding a multigraph $G$ without loops. Degree-one stops are already fixed. Color the pasts by the tuple of $b$ binary gate values. **Separate** bit tests now suffice to obtain the full color bins. At a split edge one differing bit gives both endpoint masses by subtraction. At an unsplit edge the only color bin is the known total. Therefore

$$b_{\min}=\lceil\log_2 \operatorname{va}(G)\rceil,\qquad
\kappa=\max_{\text{simple cycles }Z\subset G}
\frac{|Z|}{\#\text{edges with different endpoint codes in }Z}.$$

Here vertex arboricity $\operatorname{va}$ is the least number of induced forests partitioning the vertices, counting parallel pairs as 2-cycles. The empty graph on a nonempty vertex set has value one. Each contracted edge on a cycle contributes two table edges and either zero or two meter edges. Bridges never contribute. Encoding a forest partition attains the bit bound. Conversely the $2^b$ code classes must all induce forests. Even adaptive selection of exact tests cannot beat this worst-case bound. Follow the transcript of an interior law. Any surviving monochromatic cycle permits a perturbation leaving the entire transcript unchanged, inductively including the choice of the next test.

**Conditioning can cost more than identification.** The smallest bit count for $\kappa\le1$ is the ceiling of the base-two logarithm of the chromatic number of the graph formed by **all non-bridge edges**. Indeed any unsplit cyclic edge violates the target, and splitting all suffices. On an odd ring one bit identifies the law, but the best one-bit factor is $n/(n-1)$ by parity. Two bits attain one. Marking just one vertex instead gives $n/2$, arbitrarily poor despite exact recovery. On an even ring alternating colors attain one.

**Boundary of the binary result.** On complete $4\times2$ support assign pasts the four distinct two-bit codes. Perturb the first column by $\epsilon(1,-1,-1,1)$ and the second by its negative. Every separate bit-bin and both margins stay fixed. Reading the joint code detects the difference. In general on complete $m\times n$ support with $n\ge2$, separate binary settings require exactly $m-1$ tests. The all-ones vector and the test rows must span $\mathbb R^m$, since any common orthogonal vector can be inserted with opposite signs in two columns. Singleton gates suffice. This is an observation limit even with a controller that knows the full past.

## Evidence boundary

[Flow.lean](proof/Flow.lean) checks the integer split-edge identity, uniqueness from a supplied peeling order after cut deletions, a unit circulation on a supplied oriented monochromatic closed walk, and aggregation of a supplied cycle bound. [Return.lean](proof/Return.lean) reuses Blueprint's tail theorem. Graph decomposition, the expanded-graph theorem, the optimal coloring characterizations and real perturbation argument are written proofs. The independent [matrix and cycle enumeration](networks.py) uses every nonempty binary support on three by three sites and every gate. [Rust](checks/independent.rs) exercises separate gates, parallel edges and actual prefix tails. These finite checks do not prove the general theorem.

## Raw sites and the price of ordering

The [restricted Blueprint probes](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ccfb721d0f4f8978334c54cc6cea0d5148290d5/new/blueprint-probes/PROBES.md) recover sums between consecutive cuts. Here the past and exact ungated stop margins are known, and the gated sites can be scarce.

**Theorem 2.** Choose a basis of signed fundamental cycles of the original support, viewed as columns of $C$. Let $M$ apply the permitted scalar gated site queries to cells. A subset of sites/settings suffices exactly when its rows of $MC$ have rank $\beta(E)$. Consequently if possible at all, exactly $\beta(E)$ individual scalar readings are necessary and sufficient in the worst case, even adaptively. If all sites of one binary gate are candidates, possibility is exactly the forest test. This counts exact real answers and assumes one positive feasible table.

Indeed differences of feasible tables lie in the image of $C$ and small multiples of every direction there are feasible. Select independent rows for sufficiency. Following any adaptive transcript at the interior point leaves a nonzero null direction if it uses fewer readings. Given one choice of a square invertible row submatrix $D$ of $MC$, the sharp TV error per unit sum of absolute site discrepancies is $\frac12\max_j\|(CD^{-1})_{:j}\|_1$, by the triangle inequality with equality for a sufficiently small multiple of a maximizing column. This is for comparing feasible laws. The answer depends on which sites are selected.

**A sharp ordering law.** Let the contracted support be one $n$-ring with distinct stops numbered $0,\ldots,n-1$. A binary gate separates $2m>0$ edges. Orient the ring consistently. A circulation changes every endpoint mass by $\pm x$ with joint TV $n|x|$. At the selected endpoint of each separated edge write its sign in **stop order**, putting 0 at unsplit edges. This gives a word of $m$ pluses and $m$ minuses. Each raw gated site discrepancy is $|x|$ times the absolute partial sum up to that site, by complementing the zero total. Thus the best single site's sharp factor is $n/\max_i |S_i|$, ranging from $n/m$ to $n$. With all sites and the **sum** of absolute discrepancies the factor is $n/\sum_i |S_i|$. Exactly

$$m\le \sum_i |S_i| \le m(n-m).$$

Each of the $2m$ nonzero steps flips partial-sum parity. Immediately after each odd step the magnitude is at least one. Alternating adjacent steps with zeros outside attains the minimum. After $j$ nonzero steps the height cannot exceed $\min(j,2m-j)$, whose sum is $m^2$. Each zero can add at most $m$. Put all pluses first, all zeros next, then all minuses for equality. Both bounds on the peak follow from the same orders. Any such word can be implemented by assigning the ordered prefix lengths to the ring edges. This is a comparison across preparations, without relabeling an unknown history in a run.

At $n=8,m=4$ the exact color-bin factor is always 1. The best single site can cost a factor **2 or 8** and all sites together **1/2 or 2** in the stated norms. A factor below one here reflects repeated site measurements. Only the post-differencing quantity is a TV contraction test. [Enumeration](checks/order.py) checks all balanced ternary words of lengths 3 through 10, including internal silent steps, and reconstructs each discrepancy by actual prefix flips.

## How far do separate binary tests extend?

**Three local colors suffice.** At each stop $k$, restrict the gate codes to the distinct colors actually incident there. Give each resulting column a leading 1. Separate tests with known stop totals recover the joint color masses by a local linear decoder iff these augmented columns are linearly independent. This is just the measurement matrix at that stop. Here necessity concerns decoding that column without borrowing other row constraints. Dependence need not defeat global recovery on a forest.

Any three distinct binary words are affinely independent. For three, each nonconstant bit splits off one word and at least two different words must be split off, since otherwise the remaining two would agree. Read their masses directly or by complement. Subtraction gives the third. Thus for **at most three pasts per stop** the partition into induced bipartite forests still gives the exact minimum number of separately read binary gates, the ceiling of the base-two logarithm of the minimum number of parts. This assertion concerns exact recovery. The distortion theorem prices reconstructed joint bins, before any extra cost for recovering those bins from noisy separate tests.

For four distinct codes dependence occurs precisely when some two columns sum to the other two over the integers. In a nonzero dependence no coefficient vanishes by the three-word case. A singleton split is therefore impossible. All nonconstant bits split two against two. There must be at least two distinct such partitions. Relabel so the first two are 12 against 34 and 13 against 24. The coefficients must then be proportional to $(1,-1,-1,1)$. Conversely that dependence witnesses equality of pair sums. These statements explain the exact first local failure of a joint decoder with binary reports. [Small cube check](networks.py) verifies all triples and quadruples in the four-bit cube.

In general one can place the rows of all separate queries against a cycle basis as in Theorem 2. That yields a decision test for a given gate family. Finding the optimal stable family on arbitrary supports remains the design problem.

**Native order check.** [Ring.obl](native/Ring.obl) puts both label assignments on the same 16 endpoint occurrences. It supplies the cuts, restores the visible masks and gates them by the parity of the earlier vertex. [The auditor](checks/ring.py) reads the actual fourteen Boolean answer columns from the emitted certificate, checks every occurrence, and computes signed changes per unit transfer of mass. In order these are $(-1,0,-1,0,-1,0,-1)$ and $(-1,-2,-3,-4,-3,-2,-1)$. The probability arithmetic stays outside the native evaluator.
