## 22.9 · The least terminal grade reader

![A decision tree using only comparisons of occupied values.](atlas/03.png)

The required output is one of the two grade signatures or refusal. Inputs are **all** reachable triples within the bound, including early stops. Allow individual binary comparisons among $X,Y,Z,U,V,P,Q$. The last four are fixed. Sign duplicates buy no new comparisons. No external probes, extra diagonal copies as sensors, higher expressions or intermediate results enter this price.

| Allowed work and graph | Grade triples | Adaptive | Fixed |
|---|---:|---:|---:|
| At most 8, square | 245 | 6 | 8 |
| At most 8, complete | 273 | 7 | 8 |
| Unbounded, either | 400 | 7 | 9 |

The unbounded rows decide grade membership only. Combining the first reader with the two relative sign reads after acceptance costs at most eight binary answers on the square. We have not optimized mixed signed and grade queries jointly.

<!-- page -->

## 22.10 · Finite proof and an adaptive pitfall

For each triple $r$ form its 15-bit profile $p(r)$ of nonconstant candidate comparisons. For goal $g$, a mask $M$ is sufficient precisely when
$$
       M\ \cap\ \mathrm{supp}(p(r)+p(g))\ne\varnothing
                \quad\text{for every }r\ne g .
$$
For fixed reading find the smallest mask working for both goals. For adaptive reading minimize $\max(|M_0|,|M_1|)$ over sufficient masks having **a common test separating the goals**. Indeed each accepting path supplies such a mask and their first divergence supplies that common test. Conversely ask that test first, then verify the selected mask and refuse on any mismatch. This proves the exact recurrence without enumerating decision trees.

[Python](read.py) builds the reachable grades from signed distances, then checks masks in size order. [Rust](checks/audit.rs) works directly on grades and marks every superset of each difference support unsafe to omit. Both run through depth eight and the full closure. The four-generator comparison table in $x,U,V,P$ is identical for all sixty installations, giving the same labelled graph and profiles.

On the square there are fourteen minimal six-test masks per goal. Start with $ZP$ as in plate 03. With diagonals there are eight six-test masks per goal. **No pair shares a separating test.** Seven is attained by starting with $YU$. See [the explicit panels](data/reader.json). Thus a separate optimal proof for each possible answer can underestimate the price of one executable reader.

After refusal this method promises no diagnosis of the rejected path and no automatic reset. Two continuing banks may agree in grades and differ in signed calibration.

<!-- page -->

## 22.11 · General tight paths

Take independent odd vertices $v_0,\ldots,v_n$ with comparison one between distinct vertices. Let the moving role start at $v_0$ and change by available edge sums of a simple graph. A passive child $j$ receives only the current moving role. Specify its terminal displacement by a subset $S_j$ of interior vertices. Require their union to cover all interiors. Ask for return to $v_0$. Write $k_j=|S_j|$.

**Characterization.** The lower bound on work is
$$
                 W=n+1+\sum_j k_j .
$$
At that bound a solution exists exactly for a circuit from $v_0$ visiting the interiors once each whose restriction to every $S_j$ alternates the child's **initial** comparisons $1,0,1,0,\ldots$ in that order.

**Proof.** Independent coordinates force at least the listed taps and all the visits. Equality leaves no repetitions. At the next distinct tap the hit bit has flipped once per earlier tap on that child. This proves necessity. Conversely traverse that circuit, doing the indicated taps at each visit. Their targets are independent so any ordering at one vertex works. This proves sufficiency. For two vertices use traversal of the only edge in both directions.

The geometry is algebraically consistent at arbitrary finite size. Prescribe these alternating-form entries on a basis, append separate initial child basis elements with the desired cross entries, and set the quadratic value of each basis element to one. Polarization fixes the rest. Edge sums are odd. If nondegeneracy is desired add dual coordinates with cross block identity and zero new diagonal block in the alternating matrix. This is an abstract family. Only the four-vertex implementation is asserted on the mounted stock.

<!-- page -->

## 22.12 · A sharp price for forcing order

![Insertion orders and exact minimum cost on the complete graph.](atlas/06.png)

**Theorem.** On the complete graph for $n\ge2$, forcing a unique interior order by terminal grades in the preceding tight class requires at least $2n-2$ taps, hence $3n-1$ effective writes. Equality is possible.

**Proof.** Number the vertices in any successful order $1,\ldots,n$. Consider just the orders obtained by inserting $j$ on the left or right of the preceding list, for $2\le j\le n$. Let $d_j=1$ for left. Deleting largest elements recovers the bits. Thus these are $2^{n-1}$ distinct candidate orders. Completeness makes every one available before the child tests.

In each child call the initially unavailable elements cold. In the known successful order the cold elements occupy exactly the even positions of its restricted list, numbering from one. Consequently the alternation requirement is equivalent to those cold elements all still having even positions.

<!-- page -->

## 22.13 · Why a long witness cannot beat pairs

For cold $j$ of child $s$, there were oddly many earlier members of $S_s$. Inserting $j$ on the left removes all of those predecessors. Each later member inserted on the left contributes one new predecessor. The exact condition on the insertion bits is therefore
$$
             d_j+\sum_{\ell>j,\ \ell\in S_s}d_\ell=0
                    \quad\text{over }\mathbb F_2.
$$
There are only $r=\sum_s\lfloor k_s/2\rfloor$ equations. If their rank is $\rho$, exactly $2^{n-1-\rho}$ insertion orders pass. Uniqueness requires $r\ge n-1$, proving the lower bound. This test for rivals need not find every competing permutation.

For equality give each adjacent pair $\{j,j+1\}$ its own child with initial comparisons one and zero on those two vertices. These $n-1$ precedences imply the unique order. The two installed children at $n=3$ do exactly this on the complete graph for either terminal signature. [Enumeration](pricing.py) finds only the adjacent-pair family of total cost at most four isolating the prescribed three-site order, up to row ordering and unused entries.

**Scope.** This prices taps, with all interior vertices covered, no extra conditioning on terminal signs and tight work. A sparse action graph itself transmits order constraints. Indeed the general tight feasibility problem is NP-complete in the explicit graph model. A proposed circuit is a polynomial certificate. From undirected Hamiltonian path, add a fresh root adjacent to every vertex and one singleton child hitting each old vertex. Removing the root from a tight solution gives the required path and conversely. This uses the classical NP-completeness of undirected Hamiltonian path. It makes no hardness claim for the fixed eight-coordinate experiment.
