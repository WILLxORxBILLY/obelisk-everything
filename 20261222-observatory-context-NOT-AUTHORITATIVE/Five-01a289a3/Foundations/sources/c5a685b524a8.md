# When does otherness force a third?

The phrase *binary critical exponential* is read here as the alphabet size $2^d$ at the first feasible bit width $d$. This follows the [Obelisk critical exponent](../../inevitability/critical.md) and the full-support problem in [Johnsen, Shiromoto and Verdure, pp. 1–2](https://arxiv.org/pdf/1505.05628). No temporal growth rate is assumed.

**There are two questions.** How many kinds of difference must appear somewhere? When must three distinct values appear together in one of the specified comparisons? The first has an exact exponential answer. For the second, the cutoff depends on which comparisons are linked.

## 1. The minimum number of different reports is exponential

Let $W$ be the distinctions to retain, and let $U$ be any family of binary markings on $W$ closed under pointwise XOR. A description uses $k$ markings $u_i$ from $U$. Its report on $w$ is $r(w)=(u_1(w),\ldots,u_k(w))$. It covers $W$ if every report is nonzero. Assume a cover exists and let $d$ be the minimum possible width.

$$
\boxed{\min_{\text{covers of any finite width}} |r(W)|=2^d-1.}
$$

In every cover of width $d$, all nonzero words appear. If a nonzero word $v$ is absent, choose a bit $j$ with $v_j=1$. For each $i\ne j$, use $u_i\oplus v_i u_j$ and discard bit $j$. This operation sends exactly $0$ and $v$ to zero. It preserves the required distinctions and gives a shorter cover, contradicting minimality.

At any larger width the same reduction works whenever a nonzero word is missing. Each step weakly decreases the number of different reports. The process stops with all nonzero words at some width $s\ge d$, giving the lower bound. A minimum cover attains it. Nothing requires nature to prefer short descriptions.

**Multiplicity.** If $d\ge 1$ and every $d-1$ markings miss at least $t$ sites, then every nonzero word in every minimum cover occurs at least $t$ times. The same projection loses exactly its chosen word. In particular $|W|\ge t(2^d-1)$. [Lean proof](Saturation.lean)

The converse fails for any particular proposed description. A path of three edges can display $01,11,10$ while one alternating bit suffices to retain the inequalities. The three reports are then optional. At $d=2$ they are necessary.

For the repository's incidence problem $U$ consists of the parity solutions. A specified nonzero triple with XOR zero at width two uses each word once. The parity problem already specifies the triples. We can instead begin with individual inequalities.

## 2. What follows from the endpoints?

Let $G$ be a finite graph of required inequalities. A vertex denotes the same position wherever it appears. Collapse any given equalities first. Missing edges impose no condition. For ordinary otherness interpreted as inequality, the consistent binary comparisons are cuts $u(xy)=b(x)\oplus b(y)$. This follows from [eliminating a shared argument](../composition/OneBit.lean) if one bit must compose on arbitrary triples. Here cuts are used as mathematical encodings.

Cuts are closed under XOR since the cut of $b\oplus b'$ is the XOR of the cuts. This property of descriptions does not assert that two physical records can be overlaid. A $k$-bit cover is precisely a labeling of the vertices by $2^k$ possible names with unequal labels on every edge. Thus for a nonempty loopless graph,

$$
d=\lceil\log_2\chi(G)\rceil.
$$

Only the edge differences must be nonzero. This differs from the [private-edge construction](../../inevitability/critical.md) which also requires nonzero vertex names and consequently uses $\chi(G)+1$ inside the logarithm.

**All joins.** If every two incident comparisons count as a joint test, a three-value join is unavoidable exactly when one bit cannot cover the graph. To see this, assume every pair of neighbors of any vertex have the same label. Order the finite set of labels temporarily. Mark a vertex if it has a neighbor with a higher label. Exactly one end of each edge is marked, producing a binary cover. Conversely a two-label cover avoids every three-value join. The temporary order is discarded. [Lean proof](Endpoints.lean)

**Odd loops.** An odd cycle with unequal neighbors forces at least three all-distinct consecutive triples in the cyclic assignment. In fact every value used starts such a triple somewhere. If a value never did, its occurrence would repeat two positions later, and so on until reaching the adjacent position, a contradiction. Take one all-distinct triple and apply this argument to each of its three values. The five-cycle $A,B,A,B,C$ attains three, with windows $ABC,BCA,CAB$. No triangle of measured edges was needed. [Lean proof](OddLoop.lean)

All these results require consistency across common endpoints. An isolated pair, or an even cycle alternating two values, meets the primitive demand for an other. Neither forces a third.

## 3. The exact cutoff for selected joins

Let $J$ list only the joins $(x,y,z)$ whose two inequalities $xy$ and $yz$ occur together. One global labeling must satisfy all constraints. We ask whether **at least one** of the listed joins must use three different names, allowing the witness to vary by labeling.

Construct $Q$ by identifying $x$ with $z$ for each listed join, taking the transitive closure and retaining every inequality. Keep loops. This is a test of the hypothesis that every join in $J$ avoids a third value.

A labeling avoids all witnesses exactly when it factors through a proper labeling of $Q$. The forward implication holds because the only way for such a join to use two values is $x=z$ in value. Conversely, pulling back any labeling of $Q$ makes those outside values agree simultaneously.

Define $b=\lceil\log_2\chi(Q)\rceil$ with $b=\infty$ if $Q$ has a loop. For a feasible original graph,

$$
\boxed{\text{a third is forced in some listed join at width } k
\quad\Longleftrightarrow\quad d\le k<b.}
$$

Below $d$ there are no realizations. When $b$ is finite, a counterexample first exists at $b$. At larger widths the same counterexample works. Without a bound on names, a third is forced exactly when the identifications collapse a required distinction. This last test uses equality and inequality alone. [Lean proof](Threshold.lean)

**Five positions.** Let $A,B,C,D,E$ form a cycle of inequalities, including $E\ne A$. List only $(A,B,C)$ and $(C,D,E)$. Avoiding a third in both requires $A=C=E$, contradicting the closing edge. Either alone can avoid a third, witnessed respectively by $01012$ and $21010$. Hence $d=2$ and $b=\infty$ for the two joins. This elementary proof uses no binary coding. [Lean proof](Application.lean)

**Six positions.** Let $A,B,C,D$ be pairwise different. Require $x$ to differ from $B,C,D$ and $y$ to differ from $A,C$. Ask about $(x,C,y)$. There is no $xy$ inequality. With four available names $x=A$ and $y\in\{B,D\}$. Identifying $x,y$ would require one more name, since their forbidden names together exhaust all four. The quotient is $K_5$. Thus $d=2,b=3$. At three bits both can take $100$ while the four original names use $000,001,010,011$. The four anchors have a third among themselves from the outset. This example tests one *particular* join. The odd cycle above tests existence without starting from three pairwise inequalities. [Lean proof](Application.lean)

### How much linkage is necessary to postpone the cutoff?

The following extremal argument is a written proof for finite simple graphs. Let $c=\chi(G)\ge3$ and $q=\chi(Q)<\infty$. Write $t$ for the number of effective identifications of two still-distinct classes. Each can increase the chromatic number by at most one. Give the merged pair a fresh name if necessary. Each loses at least one edge after duplicate removal because both endpoints were adjacent to the middle class. Since $Q$ is loopless no intermediate graph has a loop. A graph of chromatic number $q$ needs at least $q$ vertices and $\binom q2$ edges, as every pair of color classes in a minimum coloring must have an edge between them. Hence

$$
|J|\ge t\ge q-c,\qquad |V(G)|\ge 2q-c,\qquad
|E(G)|\ge \binom q2+q-c.
$$

All three bounds are sharp together. Start with $K_c$ containing $A,B,C$. Add $q-c$ pairs $x_i,y_i$. Join $x_i$ to every anchor except $A$, and $y_i$ to $A,C$. Add $x_i y_j$ for $i>j$. The pairs use colors $A,B$ respectively. List only $(x_i,C,y_i)$. Identifying each pair makes the graph $K_q$, and the edge count is exactly as claimed. This also gives every finite $b\ge d\ge2$ by choosing $c=2^d$ and $q=\max(c,2^{b-1}+1)$. For $b>d$ the minimum number of listed joins over such graphs is exactly $2^{b-1}+1-2^d$.

One can keep the initial graph triangle-free at $d=2$. Replace each edge of $K_q$ by a three-edge path with private internal vertices. Color the old vertices 0 and the two internal vertices 1 and 2. An old triangle gives a nine-cycle, so two colors cannot suffice. List the joins through each old vertex that link all of its neighbors into one class. The quotient is $K_q$ with one pendant per vertex. This realizes arbitrary finite $b\ge2$ by choosing $q=2^{b-1}+1$. Taking all joins of an odd cycle instead gives $b=\infty$.

## 4. Connection to Obelisk

With the four rules, the three nonzero reports are $01,10,11$. A forced three-value record supplies a mixed composition. If the occurrence family also contains all two-value patterns and is invariant under renaming, [the earlier classification](../realization/Family.lean) gives all sixteen ordered report pairs. [Application.lean](Application.lean) proves this conclusion directly from infeasibility of the four-name quotient and the stated occurrence hypotheses. It also verifies that equal disagreement counts of 83 on 96 common records permit exactly $57,59,\ldots,83$ all-distinct rows under the three totals alone. These are hypothetical settings.

The input graph and the list of linked comparisons are static information. The proof supplies neither their physical occurrence nor an evolution law. In particular the [two collections with identical pair tables](../realization/README.md) still preclude inferring arbitrary linked records from unlinked pair data.

## Verification

Run from this directory with the sibling built Obelisk checkout, or provide its absolute path as the first argument to the shell script.

~~~sh
bash check.sh
python3 -B verify.py
~~~

[Lean log](check.log) · [Exhaustive finite tests](verify.log) · [Checker](verify.py)

The five new Lean modules and eight dependencies compile with warnings treated as errors. The finite checker exhausts ordered covers through the minimum width of the prism, Petersen, four-cycle, five-cycle, triangle and four-clique. It also checks the examples and 126 members of the sharp construction. The general extremal construction and its triangle-free variant are written arguments. The finite checks do not replace those proofs.
