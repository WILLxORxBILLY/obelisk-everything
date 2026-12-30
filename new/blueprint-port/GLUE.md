# 06A · Which local counts describe a shared population?

[Lean scope](lean/README.md) · [Executable reconstruction and counterexamples](glue.py) · [Log](evidence/glue.txt)

## 1. Three questions with different thresholds

There are $n$ finite, named current ports. On **every** subset of at most $d$ ports we have a nonnegative integer table of total $k$. Summing out any coordinates gives the table already specified there. These are counts for one proposed joint population. Positions in a list of occurrences have no operational names. A full table at $d\ge n$ settles the problem directly. Assume $1\le d<n$ below.

| Want | Uniform guarantee | Sharpness |
|---|---|---|
| Existence of a whole population | $k<d$ | For each $d\ge2$ and **every** $k\ge d$ some binary family fails. At depth one matching lists always works. |
| At most one population, and a polynomial decision and reconstruction method | $k<2^d$ | Every $k\ge2^d$ permits ambiguity. This is a threshold for uniqueness. |
| One word respecting all positive-support tests of arity at most $r$ | $0<k<r\,2^{d-r}$, $2\le r\le d$ | Sharp at $r=d$. §4 strengthens this for spare depth. |

A support witness respects every prohibition whose local table gives it count zero. One witness cannot license the assumed weights or reproduce the prescribed frequencies. All statements concern explicit local data. Generating every subset table can already be expensive.

## 2. A first disagreement doubles

Two different $m$-port tables with identical proper marginals each have total at least $2^{m-1}$. At $m=1$ integrality suffices. Otherwise split their signed difference by a port. At least two slices differ because their sum is zero. In each differing slice all proper faces still agree. Apply induction to both. Taking a smallest disagreeing marginal of two global extensions proves the uniqueness row. Even versus odd parity on $d+1$ bits realizes equality. Add the same extra copies on both sides for larger totals. With real weights arbitrarily small differing slices destroy this argument.

**Whole extension.** If a port varies, split on all its positive values. Each conditional population has total at most $k-1<d-1$ with all faces to depth $d-1$. Glue recursively and concatenate, restoring the split coordinate. Every depth $d$ table containing the split coordinate is correct. The others have the correct proper margins. Any error costs at least $2^{d-1}\ge d$ by the first disagreement lemma. With no varying port the singleton columns prescribe the repeated word, including the trivial empty population. This proves the first row.

**Sharp failure.** Use $k+1$ binary ports. At each subset $S$ give one count to each singleton-one pattern and $k-|S|$ to the zero pattern. The projections agree. Pairwise exclusion would require $k+1$ distinct occurrences in $k$ rows. For $k=d$ even a witness fails since every $d$-subset must have exactly one 1. For $k>d$ all zeros is a witness despite nonextension. Thus the least depth guaranteeing a full population at fixed positive $k$, among nontrivial depths at least two and with enough ports, is $k+1$.

## 3. Construct or reject below the uniqueness threshold

The uniqueness proof alone gives no existence test. Here is one. For $k<2^d$, select **one** nonconstant port and one positive value of count $m\le k/2$. Recursively reconstruct that slice at depth $d-1$. It is forced in any extension since $m<2^{d-1}$. Restore its pinned value. Subtract its full projections from **all** supplied tables, including the top faces omitting the port. Reject if the slice failed or any entry goes negative. Repeat at the original depth on the remainder. When all ports are constant the residual is immediate. The converse is concatenation. This also works whenever an available split has count below $2^{d-1}$ and successive residuals admit the same recursive test. Outside the guarantee, failure to find a light cell is inconclusive.

A split partitions a positive integer total into two nonempty totals, so the recursion tree has at most $2k-1$ nodes for $k>0$. If $d<n$, the explicit table headers alone number at least $2^d$. Thus even a straightforward recount of candidate words per table is polynomial in explicit input length here. No enumeration of full words is required. The least depth guaranteeing uniqueness for positive $k$ is $\lfloor\log_2 k\rfloor+1$ unless full coverage comes first. Validation, subtraction, and output counts use integer arithmetic. The procedure returns a multiset with no order requirement.

## 4. When just one supported word suffices

Pin a minority positive value $j=d-r$ times, stopping earlier at determinism. The remaining total is at most $\lfloor k/2^j\rfloor$. If below $r$, apply whole extension, choose any occurring word and restore the pins. Every restriction on at most $r$ coordinates has positive count before conditioning, by projection. This is an existence argument. It adds no enacted selector. The data-dependent version works for **any** positive cylinder on $i\le j$ ports of count below $d-i$.

**Stronger first spare level.** For depth $r+1$ let $K_r$ be a lower bound on the smallest counterexample. We can take
$$ K_2=6,\qquad K_3=6,\qquad K_r=2r+1\quad(r\ge4). $$
For $j\ge1$ replace the earlier threshold by $K_r\,2^{j-1}$ using $j-1$ minority pins. The first two constants are exact at $j=1$. The general optimum for larger spare depth is left open.

* For $r=2$, a failed instance must have at least two counts in each positive single-port cell, else the pinned table gives a witness. Below six this leaves at most two values per port. Encode the prohibited pairs as Boolean clauses, dropping constants. Each implication holds between events on its pair table. Inclusions compose by the available triple tables, also when coordinates repeat. An unsatisfiable 2-CNF would imply a positive literal and its opposite each implies the other, impossible on that port. Equivalently order the implication components and select the later side of each complementary pair. At six take four ports with each triple uniform once over the six permutations of three colors. The required pairs demand four distinct colors.
* For $r=3$ the minority bound gives six. On five bits prescribe each four-subset uniformly once over its six weight-two words. All triples must contain both bits. Five bits always contain a constant triple.
* For $r\ge4$ suppose failure at $k=2r$. Every varying port splits $r:r$, since a smaller slice would glue. Condition on any such $X$. In this depth-$r$, total-$r$ slice every other varying port $Y$ must split $1:(r-1)$. Otherwise both positive slices have total less than $r-1$ and glue through depth $r-1$. Their union matches every depth-$r$ table since $2^{r-1}>r$. This would give a witness. Thus in the original tables every pair of varying bits, after naming their two values, has disagreement count in $\{0,2,2r-2,2r\}$ by balanced margins.
* In the first $X$ slice orient each varying bit toward its rare 1. Any two such events there are equal or disjoint by integrality, and equality is transitive by triple consistency. Two disjoint events disagree twice in that slice. In the other slice each has $r-1$ ones by balance, so they disagree at most twice more. Since $2r-2>4$, the only allowed total is 2. Hence they agree identically in the other slice. If there are two or more classes in the first slice, all these bits therefore agree in the other, by comparison with a bit of a different class and transitivity. If there is at most one class, use the first slice itself. Ports constant in one slice are constant in the other by balance (or are globally constant). Thus some slice has at most one varying bit up to equality and complement. Its pair laws force all its larger tables to be restrictions of the same repeated two words. That supplies a witness, a contradiction.

These last refinements are mathematical proofs. The [Lean file](lean/Port.lean) checks the original minority bound, the trade and whole-extension theorems and the obstruction at $k=d$. The two six-row examples are separately enumerated in Python.

## 5. Local data inside a running-intersection cover

Suppose scopes are covered by a tree of bags and each port occurs in a connected subtree. Supply each whole bag table or reconstruct it by §3. In the latter regime any missing extension rules out a global one, since those bag tables are forced. A global integer population exists **iff** endpoints agree on every separator. Necessity is projection. For sufficiency group the rows on each side by their exact common restriction and pair counts within each group. Joining leaves outward introduces no further conflict, by connectedness. Implement by transporting the smaller of two remaining counts. A group with $a,b$ distinct projected rows needs at most $a+b-1$ positive transport cells. This avoids expanding counts encoded in binary.

**Exact uniqueness criterion.** Construct one full population. Cut each tree edge. For each occupied separator cell inspect the two **whole sides** in that population. Uniqueness holds iff in every such cell at least one side is constant. With two nonconstant sides, pick two rows differing on both sides (if the first pair agrees on one side, a third row varying there differs from one of the pair on both). Swapping their exteriors preserves every bag but changes the full table. Conversely any two realizations are connected by such two-row swaps. Delete a leaf, transform the remaining population by induction and carry the deleted leaf with its neighbor. Then permute leaf contributions within the same separator value to match the desired table, using transpositions. If every move at the starting table leaves the multiset fixed, the entire connected set is one table.

The criterion is stronger than checking pairs of neighboring bags for uniqueness. A chain of bags $(A,S),(S,T),(T,B)$ with constant $S,T$ and balanced exterior bits has both adjacent transports forced but permits both alignments of $A,B$. An empty separator still needs this test. Marginals on a sparse tree can be consistent at any total while missing this dependence.

**Usage restriction.** Transport witnesses demonstrate possible couplings. They supply no permission to choose one as the physical interaction. A declared shared population requires its actual coupling, logical uniqueness or invariance of all future answers over admissible couplings. Independent draws instead give products. For a conditioned common key with independent sides the conditional product formula uses the declared key probabilities. It need not give integer counts. A missing weight cannot be filled by copying the frequency of an unrelated event.

## 6. A stronger bound for pairs at every depth

For pair support alone, **$0<k<2\cdot3^{d-2}$ suffices for every $d\ge2$**. The first unavailable total is exact for $d=2,3$. For larger depths the proof improves the factor-two iteration in §4. It leaves a gap up to $d!$.

At depth two and total one take the unique word. At depth at least three, if a port has at least three values, pin its least positive cell. The total falls by a factor at least three and depth falls by one, so iterate. Restoring a pin is safe for pairs containing it by singleton support of the remaining word and safe for pairs omitting it by projection.

Once every port has at most two values and depth is at least three, **every pair-supported prefix extends**. For the next port each earlier value permits a nonempty subset of that port's domain. Any two such subsets intersect since the corresponding old pair has positive count and extends in the triple table. Pairwise intersecting nonempty subsets of a two-element set have a common element. Append that value and repeat. This part has no total bound. The witness need not realize the triple counts. For example, on four ports the one-hot triples of total three have no global population, but all zeros satisfies all their pair supports.

For the upper obstruction prescribe the uniform permutation counts on every $d$-subset of $d+1$ ports over $d$ symbols. Each ordered distinct $m$-tuple has count $(d-m)!$, hence faces agree. The pairs require $d+1$ different values from an alphabet of size $d$. The binary-prefix argument cannot be extrapolated by assuming the earlier prefix also occurs on triples. It only maintains pairs.

[The executable procedure](glue.py) chooses a representative solely to exhibit a proof witness. It checks through depth six. This result is separate from the full-extension and unique-reconstruction thresholds.
