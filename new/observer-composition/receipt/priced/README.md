# The price of returning an interrogated specimen

[Exact traces](results.json) · [Six-site experiment](six.json) · [Control tables](controllers.json) · [Lean path proof](Path.lean) · [Lean sparse check](Sparse.lean) · [Rebuild](verify.sh)

**Restoring the actual target breaks the fixed versus adaptive equality even on a full affine population.** In the original [priced interrogation theorem](../peer/PRICE.md) every letter is a total F18 turn. Only the sensor is read. Silent turns cost the same as hits. The original goal is to infer the initial future class. Add the obligation to finish at the actual starting target on every branch. Throughout this note the comparison law, its named ports, the possible starts and the charges are known. Initial target identity alone is hidden. No separate hit flag is observed.

All prices below are exact worst-case turn bills with one sequential specimen, free sensor readings and a supplied fixed or adaptive issuer. These minima persist when the controller must pay a uniform cost per read, with the adjustment below. Controller capacities and transfers have their own ledger.

| Population | Actor prices | Infer, fixed | Infer, adaptive | Return, fixed | Return, adaptive |
|---|---|---:|---:|---:|---:|
| Four-site path, 16 starts | 2, 3, 5 | 17 | 17 | 34 | **27** |
| Four-site path, 16 starts | 1, 1, 1 | 6 | 6 | 12 | 10 |
| Six-site path, 64 starts | 1, 1, 1, 1, 1 | 15 | 15 | 30 | 24 |
| Six-site path, 64 starts | 2, 3, 5, 7, 11 | 62 | 62 | 124 | **96** |
| Sparse four starts | 1, 1, 1 | 3 | 2 | 6 | 4 |

## 1 · Independent path theorem

Use an even number $n$ of basis ports $a_0=q,a_1,\ldots,a_{n-1}$, with the path adjacency matrix as comparison. It is nondegenerate by expansion along the first row, reducing the determinant to that for $n-2$. The full population is the entire space. Read only $q$. Command $i$ is $T_{a_i}$ and costs $c_i>0$, for $1\le i<n$. Define the **analytical** bits

$$y_j=B(x,a_0+\cdots+a_j),\quad 0\le j<n.$$

They are independent by triangularity. Only $y_0$ is physically displayed. There is no change of coordinates executed on the specimen. Pairing $a_i$ with each prefix gives 1 exactly at $j=i-1,i$, while $B(x,a_i)=y_{i-1}+y_i$. Thus command $i$ exchanges two adjacent bits. Attach symbolic indices to the initial bits. Even equal bits exchange their indices in the analysis. No physical index tags exist.

Every successful branch has to expose every initial index. Otherwise complement the single unexposed bit in the initial tuple. This is an admissible alternative with identical displays on the frozen word. It therefore makes every adaptive decision the same. Each index $j$ must move left through each of the first $j$ edges. Charge its left moves. One swap carries only one index left. This proves the ordinary lower bound

$$C=\sum_{i=1}^{n-1}(n-i)c_i.$$

Successively run $1,\ 2\,1,\ 3\,2\,1,\ldots$ to reverse the order, exposing the bits in initial index order at exactly this cost. This independently recovers the [weighted basis answer](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59e05119b45d61db4cd4e2669aab6ebc904e1f6e/new/paper-frontier/PRICE.md) on the path.

**Fixed return theorem.** For prices nondecreasing away from the display the exact fixed return bill is $2C$.

A common word that restores every binary input must return the symbolic permutation to the identity. Appending the reverse scan gives the upper bound. Here is a weighted lower bound that counts swaps even when they serve two directions at once.

Fix the suffix of edges $k,\ldots,n-1$, and put $d=n-k$. Each index $j\ge k$ must visit position $k-1$ and return to $j$. Before its first such visit, score each left move $+1$ and each right move $-1$. After its last such visit, reverse these signs. Score nothing else. These movements are on suffix edges. The score telescopes to $2\sum_{j=k}^{n-1}(j-k+1)=d(d+1)$.

A swap can score two if one index moves left before its first visit while the other moves right after its last. For any such pair the two visit intervals are disjoint. The indices can never simultaneously occupy positions at or left of $k-1$. Accordingly all their mutual swaps take place in the suffix. They cross equally often in each direction since their final relative order is their initial order. Only one direction can score two. In the opposite direction the index with the earlier visit interval moves left and the other moves right. Before the earlier interval both are in their first phase, between intervals their signs are opposite to those awarding two, and after the later interval both are in their last phase. During either interval the possible score of the other index is nonpositive. Hence the opposite direction scores at most zero. Pairing the directions bounds the total score by the number of swaps. This proves the suffix bound. Multiply it by $c_k-c_{k-1}$ with $c_0=0$ and sum. The result is $2C$.

The order condition matters. For prices $(5,3,2)$ the ordinary optimum is 23. The word `abacbacbacbc` restores and distinguishes for 40, below twice that amount. [Independent search](prices.py) proves 40 optimal.

**Adaptive return theorem at unit prices.** The exact worst-case cost is

$$\binom n2+\lfloor n^2/4\rfloor.$$

Every pair of indices must cross because the later one has to reach the display. Start with $\lfloor n/2\rfloor$ zeros followed by ones. Every mixed pair must recross to recover this binary string, adding $\lfloor n^2/4\rfloor$. For attainment first complete the ordinary scan. The resulting bits are reversed and the original order of their *values* is known through the readings. Recover it by matching the ones stably to their desired locations and moving them by adjacent swaps. Equivalently, correct the leftmost discrepancy with the first later bit of the required value. Only different bits are swapped. Each displacement is paid once. The number of swaps equals the sum over cuts $i$ of the absolute discrepancy in the counts of ones in the first $i$ positions. Indeed these counts must change by at least that amount, and the stable matching sends ones in only one direction across a given cut. The discrepancy at cut $i$ is at most $\min(i,n-i)$ since total counts agree. Summing gives the claimed upper bound.

## 2 · Exact weighted adaptive return at four sites

For $0<\alpha\le\beta\le\gamma$ the answer is

$$\boxed{\max(4\alpha+3\beta+2\gamma,\ 5\alpha+4\beta+\gamma)}.$$

**First witness.** On $y=0001$ the last index must itself return to its initial position. In the signed suffix proof count all pre-first-visit contributions and only the last index's post-last-visit contributions. The score is now $d(d+1)/2+d$. Any double charge involves the last index, which finishes to the right of every other index as it began. Thus the pairwise compensation is still valid. The three suffix bounds are 9, 5, 2.

**Second witness.** On $y=0011$ the unit argument gives ten swaps. Each of the two ones must enter the left two positions via edge $b$ and both must end on the right. This requires at least three $b$ turns. At least one $c$ turn is needed. If there is just one $c$, it must exchange the two original one indices. The nearer one has to visit the display and come back before this exchange because it will stay at the last site thereafter. The farther one must do both after the exchange. This needs four $b$ turns. Thus the three suffix bounds are 10, 5, 1. Weight both sets by $(\alpha,\beta-\alpha,\gamma-\beta)$.

**Common optimal adaptive policy.** In paired integer coordinates use the named ports $1,2,5,8$ for $q,a,b,c$. In the mathematical description $y_j$ uses probes $1,3,6,14$. Read at the start, after `a` and after `aba`. XOR the first bit into each subsequent sampled bit to exploit global complement symmetry. Let $u,v$ be the two normalized replies after `a` and `aba`. Complete the prefix specified below, read the fourth bit and normalize it to $t$. Finish with the indicated suffix.

| $uv$ | Total prefix through the last sample | $t=0$ | $t=1$ |
|---|---|---|---|
| 00 | `abacba` | empty | `abc` |
| 01 | `abaabcba` | `c` | `ab` |
| 10 | `abacba` | `b` | `ac` |
| 11 | `ababcba` | `c` | `ba` |

Direct adjacent swaps verify that the samples are $y_0,y_1,y_2,y_3$ in order and the final values are exactly the initial values. Each branch's three suffix edge counts are dominated componentwise by either $(9,5,2)$ or $(10,5,1)$. The very same policy therefore works at every monotone price. [Path.lean](Path.lean) checks the correspondence to the literal F18 updates, the forced exposure on each isolated input, lower bounds for unrestricted word lengths and the policy in both directions of the minimax comparison. The price parameters of `bill` are successive nonnegative **increments**, not the raw prices.

## 3 · Exact optimization with partial knowledge

For any finite path and arbitrary positive prices, use states $(p,J,z)$ where $p$ is the current symbolic order, $J$ is the set of exposed indices and $z$ their values. The entire independent cube is promised. These states describe every possible completion exactly. The initial display is index zero. A turn swaps the positions and reveals the new front bit. If already in $J$, it is a within-layer transition. Otherwise take the maximum of the two child values after adding that index to $J$. At full $J$ the stopping condition is equality of the current binary string to its original value. Within a layer take shortest paths to terminal states or to paid exits to larger $J$. Each within-layer edge is reversible because the old and new front indices both belong to $J$. This proves the recurrence by induction in decreasing $|J|$. Only states with $0,p_0\in J$ are needed. There are at most $n!3^n$ states. The state is a controller description derivable from the issued word and replies. No hidden index tag is read from hardware.

[Exact solver](pathn.py) checks the Bellman inequality for every available letter at each state and equality for a minimizing letter. Positive weights force descent on that policy. A separate replay uses the named adjacent-pair F18 axes $1,2,5,8,20,32$ on all 64 inputs. For six sites each run checks 252,720 states, and the prices $(2,3,5,7,11)$ give 96 for adaptive return. [All paths](six.json) include samples, actual commands and charged misses.

**Sparse counterexample.** Use $q=1$, actors $2,6,10$ and starts $0,1,5,13$. Ordinary acquisition costs three fixed versus two adaptive. Each omitted actor reading admits a differing pair agreeing on the other two. Each commanded actor row evolves by increments of earlier commanded rows. Thus two fixed turns are insufficient. The fixed word `bac` with readings after steps one and three suffices. Testing `b` first and following with `a` on zero or `c` on one suffices adaptively.

For restoration, `baccab` suffices fixed. Adaptively use `b`. On zero, issue `a` and repeat that letter only if the new sensor is one. On one, issue `bc` and repeat `c` only if the new sensor is one. These attain six and four turns respectively. [Sparse.lean](Sparse.lean) verifies the exact depth cutoffs using all finite continuations at those depths. Each case is a pair of original and current states. Partition after every turn by the displayed bit. A branch can stop exactly when it isolates an original input and, if required, has restored it. Fixed choice uses a single next letter for the entire partition. Adaptive choice recurses independently on the actual children. Induction on remaining budget proves this decision procedure. [Independent optimization](prices.py) instead uses Dijkstra over labelled partitions for fixed words and over non-splitting prefixes up to the next actual split for adaptive policies. Earlier transcripts remain available. This search also checks the four-site formula on 35 price triples and retains the peer's `abc` fixed readout for comparison.

## 4 · Charging the interface

* **Named inputs.** Supply one mutable target and one immutable name per path site, including the sensor. The full four-site path needs sixteen possible target profiles, the six-site path sixty-four. They attain these peaks already at input. The sparse target begins with four possibilities. At each given stage on the four deterministic trajectories it takes at most four values, inside the same four-coordinate ambient carrier. No register copies the specimen. The smaller peak in [Report 29](../../REPORT-29.md) prices a different controller slot with different inputs.
* **Read charges.** Under mandatory reads after every turn and at time zero, a cost $\rho$ per read adds $\rho$ to every turn price plus one initial $\rho$. Under selective reads on a full path each branch must pay for $n$ reads at least. The displayed plans read exactly these $n$ bits at first exposures. Their exact bills therefore increase by $n\rho$. Fixed sparse `bac` and `baccab` use just two readings at 1 and 3. The adaptive sparse policies use two as well. Four possibilities need at least two reads in the worst case. In the adaptive restored case the joint lower bound is $4+2\rho$ at unit turn prices. If every branch of two or more reads used at most three turns, discard deterministic reads. A one-read leaf must isolate a singleton while its sibling still has three possibilities. This sibling needs two more turns on some path. Hence the first informative read was after just one turn. The isolated singleton can be restored immediately by that turn's inverse. This would give a three-turn policy on all branches, contradicting the decision test.
* **Routing.** With address-dependent costs per issued actor, add the corresponding toll to each price before optimizing. A uniform command transmission tariff equally shifts the three prices. For line routing with changing controller configuration, add that configuration to the finite search state. None of the path formulas assumes an unpriced return relocation. All [traces](results.json) show calls, hits, misses and all intermediate recipient values for the rank-four examples. The zero start is charged for every silent command.
* **Delivery.** A standalone decoder needs four, six or two binary replies respectively. The selected readings attain these widths including knowledge of the issuing program, with no free per-branch names. The fixed policy always retains the same sensor positions. For the adaptive one the sample locations follow from earlier answers. A separate exterior terminal holding the restored target with sensor access can reduce the path record by one bit, conditionally. This requires that sensor access to remain available.
* **Controller.** [Explicit externally implemented tables](controllers.json) are built and replayed by [routes.py](routes.py). They include distinct read and halt events. The program has $N$ addresses of $p=\lceil\log_2 N\rceil$ bits, $r$ initially blank answer cells, a three-bit opcode for sensor, halt or up to five actors, an explicit $\lceil\log_2 r\rceil$-bit read destination and two $p$-bit next addresses. The program size is $N(3+\lceil\log_2 r\rceil+2p)$. Use one table lookup per command, sample and halt. Additional table sizes are $p2^r$ bits to XOR the terminal address back to zero from the saved replies and $n2^r$ bits to decode an original $n$-coordinate input. Charge a lookup for each, plus an output destination if a separate copy is demanded. The record itself must be handed off, retained, or cleared by a lawful operation. These are upper bounds for the specified external read, address and issue fabric. Hardware for triggered calls and table access is supplied. There is no assertion of automatic physical dispatch or free transduction of an observation into a live actor.

| Restoration plan | Peak turns | Peak silent turns | Answer bits | Address bits | Program bits | Clear and decode bits |
|---|---:|---:|---:|---:|---:|---:|
| Four-site fixed | 12 | 12 | 4 | 5 | 255 | 80 + 64 |
| Four-site adaptive | 10 | 6 | 4 | 7 | 1,805 | 112 + 64 |
| Six-site adaptive, weighted | 24 | 15 | 6 | 10 | 14,638 | 640 + 384 |
| Sparse fixed | 6 | 6 | 2 | 4 | 108 | 16 + 16 |
| Sparse adaptive | 4 | 2 | 2 | 4 | 156 | 16 + 16 |

[PathReturn.obl](PathReturn.obl), [SixReturn.obl](SixReturn.obl) and [SparseReturn.obl](SparseReturn.obl) instantiate all actual paths. The test bench evaluates the issued sequences on separate specimen lanes and checks physical restoration using a complete external inspection basis. Its extra probes do not feed the policy. The six-site test uses exactly 64 named profiles, reusing matching basis names as input literals. The 64 lanes are independent trials. Only one specimen is needed per experiment. [Native driver](native.py) verifies each recorded display or selected sample, with separate external decision checks. The historical language does not itself implement the adaptive controller here. The tests include failed coverage on early views and reverse every one of the 30 judgments separately.

For each fixed population with full transcript separation, area and covariance may count the same final classes before and after imposing restoration. The acquisitions have different exact prices. Hence a count of the classes alone cannot determine even the minimum weighted turn bill, let alone a controller or a price for installation.
