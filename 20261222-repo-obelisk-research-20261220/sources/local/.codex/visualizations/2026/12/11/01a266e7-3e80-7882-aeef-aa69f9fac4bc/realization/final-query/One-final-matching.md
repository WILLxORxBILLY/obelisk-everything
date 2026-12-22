# One final matching can carry an NP-complete question

**Causal Boundary Rigidity · 11 December 2026 · Mathematical research note**

We combine the midpoint construction, the relabeling argument for a missing link and the clique reduction. The result is a polynomial-size family in which a fixed, feasible history receives one final matching. Arbitrarily high orders of separately classified comparison can lose all graph information. A separate projection argument gives unconditional lower bounds on exact linear and semidefinite representations of the accepted queries. These are written proofs with finite checks. No priority claim is made.

## Statement

Let $n=2k\ge4$, $M=\binom n2$, and choose an integer $L\ge1$. Set

$$r=n+(L+3)M,\qquad D=8r,\qquad m=L+3M+n+4.$$

There is an explicit list of $m-1$ fixed perfect matchings on $D$ occurrences, and a final matching $Q(G)$ for each simple graph $G$ on $n$ named vertices. All balls have radius $r$ in the elementary flip distance. The following statements hold.

1. The fixed prefix is feasible. After appending $Q(G)$ the common centers correspond bijectively to the cliques of $G$ of cardinality at least $k$.
2. For every named subset of at most $L$ inputs, its full simultaneous isomorphism type is independent of $G$. Each subset is allowed its own relabeling. In fact, deleting just one of the $L$ specified link matchings makes the entire remaining family independent of $G$ up to relabeling.
3. For $L=n^3$, the input has polynomial size and every separately classified comparison involving up to a fraction $1-O(1/n)$ of the inputs is constant across all instances of that size. The decision problem is NP-complete. The absolute gap between $m$ and $L$ is $3M+n+4$.
4. The convex hull of **all** accepted final matchings in matching incidence coordinates needs at least $(3/2)^k$ inequalities in any exact linear extended formulation. Every exact positive semidefinite lift requires matrix order at least $2^{\Omega(k^{2/13})}$.

The large value of $L$ measures the order of comparison hidden by the construction. The convex lower bounds and NP-completeness already hold for $L=1$.

## 1. Geometry of a balanced candidate

A flip replaces two pairs by an alternative pairing of their four occurrences. With $2h$ occurrences, distance equals $h$ minus the number of alternating components, counting shared pairs. A flip increases this count by at most one. In each longer component, introduce a missing target pair by flipping the two incident pairs. The component splits and its count increases by one. Repeat. See also the [perfect matching flip graph literature](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/d/5653/files/2020/06/FlipGraphPerfectMatchings.pdf).

Use $2r$ blocks of four occurrences each. Internal matching zero is $(01)(23)$ and internal matching one is $(02)(13)$. Write $P(S)$ for internal matching one on blocks in $S$ and zero elsewhere. The two anchors are $P(\varnothing)$ and $P(\text{all})$.

An unrestricted center within radius $r$ of both anchors must have the form $P(T)$ with $|T|=r$. Indeed the anchors are $2r$ apart. Every flip on a geodesic must split a component relative to the target. Initially every component has four occurrences and there is only one way to split it. No cross-block pair can appear on such a path.

Hence every further ordinary constraint has the exact threshold rule

$$d(P(T),P(S))=r+|S|-2|T\cap S|,\qquad
d\le r\ \Longleftrightarrow\ |T\cap S|\ge |S|/2.$$

Call a block selected when it belongs to $T$.

## 2. Fixed prefix

Allocate the blocks as follows.

* Each vertex $i$ has two blocks $x_i^0,x_i^1$.
* At each layer $t=0,\ldots,L$, each unordered vertex pair $e$ has two blocks $y_{t,e}^0,y_{t,e}^1$.
* There are $2M$ blocks in $U$ and another $2M$ in $Z$.

The total is $2n+2(L+1)M+4M=2r$. The named prefix consists of the following matchings.

1. The two anchors.
2. For every $u\in U$, the singleton constraint $P(\{u\})$. These select all $2M$ blocks of $U$.
3. For each vertex $i$, the constraint $P(\{x_i^0,x_i^1\})$, requiring at least one selection.
4. One threshold $P(\{x_i^1:i\in[n]\})$, requiring at least $n/2$ positive vertex choices.
5. For each $e=\{i,j\}$ the constraint $P(\{x_i^0,x_j^0,y_{0,e}^1,u_*\})$ for one fixed $u_*\in U$. Since $u_*$ is selected, at least one of the other three must be selected.
6. For each $t=0,\ldots,L-1$ a link matching $W_t$. Start with $P(U)$. For each $e$ and $b=0,1$, replace the internal matchings of $y_{t,e}^b$ and $y_{t+1,e}^b$ by the four cross pairs joining corresponding internal indices.

### The link calculation

Let $C_t$ be the set of selected edge-label positions $(e,b)$ at layer $t$. For a single cross connection the alternating-component count on its eight occurrences is two if both internal bits agree and one if they disagree. Its distance from the candidate is therefore two or three respectively. Subtracting the distance to two zero blocks gives the following table.

| Internal bits | Old distance | Cross distance | Increase |
|---|---:|---:|---:|
| 00 | 0 | 2 | 2 |
| 01 or 10 | 1 | 3 | 2 |
| 11 | 2 | 2 | 0 |

Since $P(U)$ is at distance $r-2M$, the $2M$ disjoint connections give

$$d(P(T),W_t)=r+2M-2|C_t\cap C_{t+1}|.$$

Hence each consecutive intersection has size at least $M$. Every layer has size at least $M$ because $L\ge1$. The minimum selected count is now

$$2M+n+(L+1)M=r.$$

Every lower bound is tight. Each vertex has exactly one selected block, $Z$ has none, and all layers have the **same** $M$ selected positions. We have not assumed one choice per edge at this stage.

## 3. The sole graph-dependent matching

Fix $Z_0\subset Z$ of size $M$. For input graph bits $g_e$ append

$$Q(G)=P\left(Z_0\cup\{y_{L,e}^{g_e}:e\in\textstyle\binom{[n]}2\}\right).$$

The threshold rule requires $M$ hits. None can come from $Z_0$. All $M$ named graph positions must therefore be present. This fixes every layer to exactly the given graph. In particular

$$d(P(T),Q(G))=r+2\,|\{e:(e,g_e)\notin C_L\}|.$$

Let $X$ be the vertices choosing label 1. The vertex threshold gives $|X|\ge k$. The four-block tests say precisely that if $i,j\in X$ then $g_{ij}=1$. Thus $X$ must be a clique. Conversely every clique of size at least $k$ fixes a unique candidate meeting all constraints. The complete graph supplies witnesses for the fixed prefix.

### Even almost-full comparisons can lose the graph

For $G,H$, delete a link $W_t$. At every layer strictly after $t$, swap the two blocks of each edge where $g_e\ne h_e$, keeping internal indices fixed. This permutation sends $Q(G)$ to $Q(H)$. It fixes both anchors and every remaining input matching. In particular the two sides of each surviving later connection are swapped together. Earlier layers are untouched.

Every subfamily with at most $L$ names either omits the query or misses a link. This proves the promised agreement. A representation retaining the alignment of occurrences across different subfamilies is outside this lower bound.

## 4. Computational implications

[CLIQUE is NP-complete](https://hardness.mit.edu/drafts/2023-03-13.pdf#page=86). To reduce threshold $s$ on $v$ vertices to the half-size threshold, add $v-2s$ mutually adjacent universal vertices if $2s\le v$, or $2s-v$ isolated vertices if $2s>v$. Trivial tiny cases may be decided separately. The resulting clique threshold is half the new vertex count. The matching construction has polynomial cost for any polynomially bounded, efficiently generated $L$. A candidate involution is a polynomial certificate by alternating-component counting.

**Uniform preprocessing.** A polynomial-time compiler of the fixed prefix and a polynomial-time final query evaluator exist exactly if P equals NP. For the forward direction compose the reduction, compiler and evaluator. For the reverse direction the evaluator can solve the explicit problem after regenerating the prefix. The compiler may simply retain the size.

**Unrestricted preprocessing with polynomial advice.** If the prefix can be compiled with unlimited time into polynomially many bits and the final evaluator is uniform polynomial time, the condition is exactly $\mathrm{NP}\subseteq\mathrm{P/poly}$. The compiled string depends only on size and is advice for half-CLIQUE. For an NP reduction with varying output lengths one concatenates advice for every output length up to the polynomial bound. Conversely, polynomial-size circuits for half-CLIQUE can be stored and evaluated on the bits read from $Q(G)$. Unlimited compilation can find such circuits by enumeration and full truth-table verification.

Neither equivalence establishes a separation. The point of the fixed prefix is to isolate the exact place where an unrestricted lower bound would have to act.

## 5. A lower bound for the actual set of accepted queries

Let $H_n$ be the convex hull of the ordinary pair-incidence vectors of **all** perfect matchings that could be appended to the prefix while leaving a center. There is no promise on the appended matching here.

Take a face by fixing to zero every incidence outside the following allowed pairs. On the nonterminal blocks allow only the internal matching specified by $P(Z_0)$. In each terminal block allow the union of both internal matchings. That union is a four-cycle, so the only perfect matchings of that block are exactly the two internal choices. These simultaneous zero restrictions define a face by nonnegativity, and the complete graph supplies a point on it.

Every generating matching on the face has the form $P(Z_0\cup S)$ for a subset $S$ of the terminal blocks. For any center left by the prefix, $|C_L|=M$ and $Z_0$ is entirely unselected. Consequently

$$d(P(T),P(Z_0\cup S))=r+M+|S|-2|C_L\cap S|=r+|S\mathbin{\triangle} C_L|.$$

Acceptance forces $S=C_L$, even if the terminal layer has not chosen exactly one label per edge. Project to bit $g_e$ by reading the incidence of the internal pair $(02)$ in block $y_{L,e}^1$. The four-block tests force this graph to contain the clique of selected vertices. Conversely every graph containing such a clique is reached by its designated query $Q(G)$. This projects the face onto exactly the hull of graphs on $2k$ vertices containing a $k$-clique.

Every vertex of this hull has at least $\binom k2$ edges. Its minimum-edge face is the hull of graphs consisting of exactly a $k$-clique with remaining vertices isolated.

On that face the first $k$ vertices give a linear projection

$$R_{ii}=\frac{1}{k-1}\sum_{j\ne i}g_{ij},\qquad
R_{ij}=g_{ij}\quad(1\le i\ne j\le k),$$

where the diagonal sum ranges over all $2k$ graph vertices. At a generating graph the result is $xx^\top$, with $x$ the membership vector of the first $k$ vertices. Every binary $x$ occurs since the other $k$ vertices can complete any selection to a clique of size exactly $k$. The projection is therefore precisely

$$\operatorname{COR}(k)=\operatorname{conv}\{xx^\top:x\in\{0,1\}^k\}.$$

Linear projections and taking faces preserve upper bounds on lift size, since we can compose the output map and impose a supporting equality without adding an inequality or increasing the matrix order. Thus the following bounds transfer directly.

* [Kaibel and Weltge](https://arxiv.org/abs/1307.3543) give a lower bound of $(3/2)^k$ inequalities for an exact linear lift.
* [Lee, Raghavendra and Steurer, Theorem 1.1](https://arxiv.org/pdf/1411.6317) give a lower bound of $2^{\Omega(k^{2/13})}$ on the order of an exact real positive semidefinite lift.

For $L=1$, $D=8(n+4M)=\Theta(n^2)$. In terms of the number of occurrences the bounds become $2^{\Omega(\sqrt D)}$ and $2^{\Omega(D^{1/13})}$. The full explicit list of inputs is polynomial in $D$. These are geometric lower bounds on exact convex hulls. They do not cover algorithms answering just the discrete queries, relaxations required to agree only on Boolean points, arbitrary Boolean circuits, or query-dependent formulations.

## 6. Verification scope

Run the included check.py with Python 3 and assertions enabled. It builds the actual involutions and counts alternating components. For two vertices it exhausts candidates after the anchor lemma and singleton pins. For four vertices it enumerates all graph inputs and all vertex assignments with all possible propagated graph patterns, then checks the matching distances and counts. For these small sizes it verifies the explicit simultaneous relabeling for every missing link. For six, eight and ten vertices it tests all vertex subsets for 22 graphs per size after applying the query and propagation lemmas. The log is in checks.txt.

The tests are controls of the matching construction. The general theorem, complexity reductions and projection arguments are written proofs. The convex bounds use published results; no new lower bound for the correlation polytope or unrestricted algorithms is asserted.

