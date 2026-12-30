# 07 · A growth classification for partially controlled sharp records

[Observation 42](../pins/42.tsv) adds [hidden-return 03 §§5–7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e2b18845/new/hidden-return/03/REPORT-03.md) and [Blueprint cyclic 03A](https://github.com/WILLxORxBILLY/obelisk-everything/blob/200cf220/new/blueprint-cyclic/CERTIFICATES.md). The former's outcome-language theorem tests finite order of the summed action and idempotence of the transported outcome masks. It emits deterministic outcomes along a complete language. Its exact rank conclusion does not cover a destructive terminal-only request. For instance with uniform initial sign and full refresh the fair sign at an arbitrary single stop costs one state, whereas a fresh fair transcript at each step fails the idempotent mask test. The latter compiler treats explicit control-distinct blocks, including supplied slots, with a fixed external receipt radix. In our closed comparison the radix is one.

The following combines the **physical-label** recurrence of hidden-return 03.8 with the partial control graph of Blueprint, extends its dimension bounds to quantum memory with delayed sharp distinctions, and identifies all polynomial growth degrees in the absence of internal branching. It does not assume that a hidden predecessor is reported.

## Theorem 6 · An exact order of growth

Let the partial deterministic graph have finitely many reachable vertices. Suppose **each pair** of vertices is sharply separated by some common legal suffix and terminal request, including joint outputs with orthogonal supports. The suffix can depend on the pair. For now allow every vertex as a preparation. Put
$$
 c_0(y)=1,\qquad c_{t+1}(y)=\max\left(c_t(y),\ \max_a\sum_{x:f_a(x)=y} c_t(x)\right),\qquad N_t=\sum_y c_t(y).
$$
The first entry retains already born slots. It does not install an idle command. If $h$ is a maximum distinguishing length over the finitely many pairs, then for $T\ge h$
$$
 N_{T-h}\le D_T^{\rm quantum}\le D_T^{\rm classical}\le N_T .
$$
These bounds concern **zero error**. For immediately sharply separated labels both costs are exactly $N_T$. With fewer initial roots, subtract also the maximum length of a shortest preparation path in the lower index. The asymptotic order is unchanged since $N_{t+1}\le |Q|N_t$.

**Proof.** Span all supports reaching each vertex by time $t\le T-h$. The spans for distinct vertices are orthogonal, by pulling the appropriate future request back through a common unitary. A fixed letter transports these spans isometrically on its legal sources. Incoming dimensions for that letter add. Monotonicity in depth gives the stated lower bound, also when vertices are reached at different depths. For the upper bound allocate $c_T(y)$ distinguishable slots at each vertex, ordered by first depth at which the recurrence includes them. For each letter and target independently, route enabled slots born before $T$ in birth order to consecutive target slots. A slot born by $t<T$ maps within the first $c_{t+1}(y)$. Every assigned shift is a partial injection and extends to a single permutation. Initialize in the first slot. The same argument works on the larger graph even if fewer initializations are permitted.

## Read the growth directly from the components

Use strongly connected components of the directed graph, forgetting letter names **only for finding the components**. At target $y$ in component $B$, a fibre for letter $a$ consists of all $x$ with $f_a(x)=y$. Count as internal only its sources in $B$.

* **Exponential dimension** occurs exactly when some fibre has two or more internal sources.
* Otherwise assign degrees in a topological order of components. Start each degree $d_B$ at zero. For every external source in component $A$ entering a fibre in $B$, take the maximum with $d_A$ if the fibre has no internal source and with $d_A+1$ if it also has one internal source. Then every $y\in B$ satisfies $c_t(y)=\Theta((1+t)^{d_B})$. The maximum degree gives the exact power for total classical and quantum dimension.
* In particular boundedness under the separation hypothesis is equivalent to every fibre containing an internal source having size one. In that case the exact least all-time integer copy count is constant within each component. In topological order take the maximum of one and the incoming sums on the external-only fibres. These integer capacities uniquely minimize every coordinate. Acyclic merges can thus require many hidden copies with no long-term growth.

**Proof.** Counts propagate undiminished along every directed path and do not decrease in time. If a fibre has two internal sources, propagate the target count to both by fixed return paths, wait in the recurrence to align the depths, then double at the fibre. Thus a bounded number of iterations doubles that coordinate. The elementary upper bound above is exponential.

Otherwise an internal update carries at most one internal count plus external terms. For degree $d>0$ those terms are $O((1+t)^{d-1})$ by induction. When $d=0$ they are absent. An external-only fibre contributes at most $O((1+t)^d)$. The component maximum after $t$ steps is bounded by the largest external-only contribution through $t$ or the initial value, plus the sum of all per-step bounds on additions to an internal count. This is $O((1+t)^d)$ including degree zero. For a maximizing external-only input propagate the corresponding lower bound directly. For an internal fibre with a degree $d-1$ external source, return from its target to its internal source along a fixed path, then add the external contribution again. Iteration sums a degree $d-1$ lower bound over a fixed stride, giving degree $d$. Paths transfer the estimate to all vertices. At boundedness, capacities agree along each component by inequalities in both directions around paths. Substitution proves the least-count formula. No inverse command or real delay is required by this argument.

### Exact controls

For vertices $0,\ldots,k$ install letter $a_j$ only on $j-1,j$, sending both to $j$ for $1\le j\le k$. Every vertex is readable. Then $c_t(j)=\sum_{\ell=0}^j\binom{t}{\ell}$ by Pascal's identity. Thus every polynomial degree occurs, even though the graph has only self-loops within components. A two-state graph with letters resetting both vertices to zero and to one instead has $N_t=2^{t+1}$. Dropping one reset makes it linear. Requiring a saved external receipt would be a different recurrence.

The [exact check](growth.py) compares graph degrees with counts on these families, reconstructs the 0011 sign-cycle guest control of hidden-return 03.8 and verifies its 68 slots at six steps, and tests all 81 two-state two-letter partial graphs for the bounded case. [Data](data/growth.json). This result applies to sharply separable **vertices**. The weaker profiles of 01, the unsharp pulse clock and the noncommuting Bloch information law do not inherit this integer growth formula.
