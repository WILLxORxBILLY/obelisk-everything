# One law, many realizations

**Review Codex Sessions · 2 January 2027 · following 02ef5ebd**

## 1. Force the right claim

Does a common logic fix the whole configuration up to lawful symmetry? **No.** We can even fix one connected finite setting, one bank, one charge function and one closed rule. Distinct configurations can keep their differences forever. This is logical underdetermination. It makes no assertion of physical randomness.

F1 supplies available items. F2 requires reciprocal, self-silent binary comparison with at least one positive pair. F7 and F8 give binary sums and their bilinear comparison $B$. F18 gives
$$T_a x=x+B(a,x)a.$$
On a positive ordered pair F19 permits the rewrite
$$C(a,b)=(a+b,a),\qquad T_aT_b=T_{a+b}T_a.$$
Use this same closed rule on every pair. The update cycles through $(a,b),(a+b,a),(b,a+b)$ and returns. F12 and F20 allow the choice of execution law in a formulation. We only need one admissible law to refute universal uniqueness.

### The December test

Declare cases to be current lists of positive pairs. Retain the common algebra, charge, size, full rank, rule and, in the strongest example, all synchronized positive counts. Ask for the current comparison structure up to relabelling. Every allowed identification here preserves the observable comparisons. We will even forget the pairing and let each internal pair occupy any phase. A collision with incompatible answers violates F15 and F16. F17 explains why more complete reasoning on the same insufficient record cannot repair it.

The two cuts at five and six edges in the previous six-part example belong to one cycle. That comparison alone cannot refute uniqueness of an entire orbit. The examples below lie in different orbits.

\newpage

# 2. Construct every connected graph

Let $G$ be any simple connected graph on $m\ge2$ vertices. In one fixed binary comparison bank of rank $2m$ choose a hyperbolic basis $p_i,q_i$. Only matched $p_i,q_i$ compare positively. Orient each edge once for the construction. Form the residents
$$x_i=p_i,\qquad y_i=q_i+\sum_{j\to i}p_j.$$
The graph indexes different preparations. The ongoing law has no graph argument. This uses exactly one F7 addition per edge from the supplied basis. The change of basis is triangular after grouping the two kinds of vector, hence invertible. F8 yields
$$B(x_i,x_j)=0,\quad B(x_i,y_j)=\delta_{ij},\quad B(y_i,y_j)=G_{ij}.$$
The last equality follows because each edge occurs in exactly one orientation. All $2m$ residents are independent, span the same bank and change in each application of the local rule.

### Preserve connections through arbitrary local reuse

Each new end is $x_i$, $y_i$ or $x_i+y_i$. In the $i$th pair call an end exposed if its coefficient of the original $y_i$ is one. A pair has either one exposed end or two. Between two different pairs an edge is present precisely when $G_{ij}=1$ and both ends are exposed. Inside every pair there is always one edge. The current graph is therefore connected in every combination of phases.

With synchronized crossings the number of positive unordered comparisons is
$$m+e,\quad m+e,\quad m+4e,\qquad e=|E(G)|.$$
The path and triangle on three vertices give respectively $(5,5,11)$ and $(6,6,15)$. The two sets are disjoint. Under independent crossings, the stronger invariant in section 3 still works. Each crossing costs one native turn and the reuse of its first argument. No inter-pair reads are needed for motion.

\newpage

# 3. Recover the graph after erasing all labels

**Theorem.** A single unlabelled current comparison graph determines the original $G$ up to isomorphism, for any independent phases. Neither its partition into pairs nor the phase of a pair is supplied to the decoder.

1. Each unexposed end is a leaf. Each exposed end has its mate and at least one external neighbor by connectedness. Every leaf therefore identifies its unique mate. Keep the mate as one vertex.
2. The remaining ends, excluding both leaves and their mates, come in fully exposed pairs. In each pair the two closed neighborhoods coincide. Compare these neighborhoods in the **original snapshot**, including the already recognized vertices.
3. Each equal-neighborhood class of remaining ends is a union of complete pairs. A class of size $2k$ represents $k$ vertices. Keep any $k$ members. They are mutually adjacent and have identical adjacencies outside the class.
4. Take the graph induced on all kept vertices. It is isomorphic to $G$. Indeed one could have kept one exposed end per original pair. Any other selection of the same class sizes differs only by permutations inside the classes.

Thus no two different graph types in this family collapse together. Conversely isomorphic graphs give isomorphic launch tables. The bijection of resident bases extends linearly to a comparison isometry and commutes with the rule. This classifies launch types allowing endpoint relabelling and independent phase changes. The decoder need not reconstruct particular hidden pair identities.

### Growth and observation price

Let $c_m$ be the number of unlabelled connected graphs of size $m$. The family has exactly $c_m$ launch types. Fixing a labelled spanning path and toggling the other edges gives
$$2^{\binom{m}{2}-(m-1)}/m!\ \le c_m\le 2^{\binom{m}{2}}.$$
Consequently exact identification needs at least $\lceil\log_2 c_m\rceil$ binary answers in the worst case. Reading all $\binom{2m}2$ comparisons suffices. With the prepared roles known at launch, only $\binom m2$ are needed. Indexing classes attains the information bound for storage. These are different costs.

\newpage

# 4. Put every resident at charge one

Let $Q$ refine $B$, meaning $Q(u+v)=Q(u)+Q(v)+B(u,v)$. We can require that **every** resident at every phase has charge one. Take $Q(p_i)=1$ and choose
$$Q(q_i)=1+\operatorname{indeg}(i)\pmod2.$$
Then $Q(y_i)=1$ by construction. Each $x_i+y_i$ has charge one as well, since its two summands compare positively. All corresponding turns preserve $Q$ on every probe.

### The parity condition is exact

Fix a bank with a hyperbolic basis having $Q(p_i)=1$ and $Q(q_i)=b_i$. The above family can be realized at charge one in this bank exactly when
$$\sum_i b_i=m+|E(G)|\pmod2.$$
For sufficiency, replace $q_i,q_j$ by $q_i+p_j,q_j+p_i$ where $i\ne j$. All basis comparisons are preserved and those two bits flip. Pair off discrepancies between the two bit strings. For necessity the sum of $(-1)^{Q(v)}$ over a single plane is $2(-1)^{b_i}$ by direct enumeration. The sum over the bank is the product over planes. It fixes parity independently of the chosen basis. In any charged realization of the launch table, removing the incoming sums recovers the required hyperbolic basis.

### The historical rank-eight bank

Take the original eight binary row masks $(22,41,73,134,97,146,148,104)$ with every unit axis at charge one. Grade numbers in this paper are binary coordinate masks written in decimal. In this bank use the ordered pairs
$$ (1,24),\quad (8,52),\quad(14,65),\quad(104,154).$$
These are a hyperbolic basis with charge pairs $(1,0)$. Use predecessor lists $(3,0,1,2)$ and $(2,0,1,2)$ from index zero. Each vertex has one incoming edge. Both lists give the same charge and the same number of edges. They give different graph types.

\newpage

# 5. Seven of eight grades agree exactly

The two actual preparations are

| Type | Pair 0 | Pair 1 | Pair 2 | Pair 3 |
|:--|:--|:--|:--|:--|
| Square | $(1,112)$ | $(8,53)$ | $(14,73)$ | $(104,148)$ |
| Triangle with tail | $(1,22)$ | $(8,53)$ | $(14,73)$ | $(104,148)$ |

The second preparation is also reachable from the first by acting on the second end of pair zero with $T_1$ and then $T_{103}$. Both hits are positive. Here $103=1+14+104$ is generated internally. This is a change of preparation. A symmetry identifying two realizations would have to preserve their comparison results.

Both show $8,8,20$ positive comparisons on synchronous repetition. At launch the square has degrees $1,1,1,1,3,3,3,3$. The other has $1,1,1,1,2,3,3,4$. Section 3 separates them even without synchronization. Pairs 1 through 3 start identically and have identical private futures. Each individual pair in both systems generates an isometric charged plane.

### A stronger obstruction survives F19 refactorization

Write $W_i=T_{x_i}T_{y_i}$ and choose the same composition $W=W_0W_1W_3W_2$ in both cases, rightmost acting first. Its orders are **6 and 15**. Check $W^6=I$ and $W^2,W^3\ne I$ for the square. Check $W^{15}=I$ and $W^3,W^5\ne I$ for the other. Evaluation on the eight standard basis grades suffices by linearity. Worlds.lean checks these finite claims independently of the interpreter.

Each F19 rewrite anywhere in this word preserves its product. A change of comparison coordinates conjugates the product. Neither changes its order. If pair order and endpoint directions are discarded, count all $4!\,2^4=384$ choices. The square gives 256 words of order six and 128 of order fifteen. The other gives 384 of order fifteen. The two sets overlap. An arbitrary single word need not separate them.

\newpage

# 6. One bit decides the two cases

For the chosen product, the same probe and reader suffice in both worlds. Use the grade 8 that is already the first end of pair 1.
$$
\begin{array}{c|cc}
 & W^6(8)& B(8,W^6(8))\\ \hline
\text{Square}&8&0\\
\text{Triangle with tail}&114&1
\end{array}
$$
The same chosen reader is used on each side. The square has returned on every grade. The other comparison follows from the parity of the common row mask 134 intersected with 114. The formula uses 48 turns and one comparison after preparation. If launch addresses are supplied, $B(y_0,y_3)$ already suffices with one comparison. Zero additional bits cannot decide the two cases after retaining the common data. The one-bit price does not include discovering addresses or authenticating an occurrence.

### What is unique?

Forget the actual roster and give every grade equal standing. At fixed finite separated rank the bare alternating comparison spaces are isometric. Split off any positive plane and repeat on its orthogonal complement. This standard argument identifies each space with a hyperbolic one. Matching these bases also transports F7 and F18. Both configurations above already live in the very same space.

Keeping the current expressions and their observable comparisons gives a different question. A single logic admits many such realizations, including entire disjoint families of closed trajectories. F1 and F2 alone already admit different connected tables. The connected two-item case is unique. Three items permit a path and a triangle, though the path repeats a profile. At four independent items a path and a triangle with a tail have equal full rank and different edge counts. Edges.obl constructs both.

### Implication for memory

The same internal data and the same deterministic law yield the same private computation. No amount of reasoning from the common data decides the separating bit. Global tests here use the full configuration, which can distinguish the cases at once. This answers a logical necessity question. It neither selects a physical preparation nor asserts independent, random or simultaneous physical worlds.
