# Moving quantum capacity and paying for shared randomness

**Obelisk · 11 December 2026 · Mathematical derivation**

Start with one installed qubit on every edge. A move takes one unit from an installed edge and assigns it to any other edge before the run. New purchases go anywhere. There is no routing charge by distance. For a final allocation $q$, the number of necessary moves is the number of zero entries when $\sum q_e\ge |E|$. Capacity counts include idle installed units. This convention is an additional question about the supplied model.

**Result.** The minimum total on Petersen with movement budget $m=0,1,2,3$ is respectively $17,17,16,15$. For the connected $t$-module family at [f474a64, capacity theorem](/Users/will/.codex/worktrees/boundary-carriers/obelisk-v6/research/causal-boundary-rigidity/capacity.md), $t\ge3$, and for one Petersen module $t=1$, it is
$$
\boxed{Q_{\min}(t,m)=15t+\max\{0,2t-\lfloor 2m/3\rfloor\}.} \tag{1}
$$
This allows arbitrary local CPTP circuits in the original directed model with shared randomness. The upper bounds already work with independent Bell links and coordinated local operations.

In the stricter independent-source model with no communication, if one first minimizes $Q$ as above, the minimum common seed entropy is
$$
\boxed{H_{\min}=60t-6-2Q_{\min}(t,m)\quad\text{bits}.} \tag{2}
$$
For one module this gives $20,20,22,24$ bits. Sections 3–5 derive the general seed formula. Shared random bits measure a common resource. They imply no universal heat release and need not be destroyed in a use.

**With both budgets specified**, the independent-source result is
$$
Q^*(t,m,h)=\max\{15t,\ 17t-\lfloor2m/3\rfloor,\ 30t-3-\lfloor h/2\rfloor\}
$$
for a common seed budget of $h$ bits. The all-size proof and finite rank certificates are in §5. [Try the resource calculator](Budget.html).

## 1. The missing case in the rigidity argument

Use a finite simple graph with even $n$ and $k$ qubit outputs per vertex. The target is the normalized projector fixed by the all-vertex X and Z checks on each of $k$ layers. There are $2k$ independent commuting checks and the target rank is $2^{kn-2k}$. With $W=\mathbb F_2^{2k}$ write $J$ for the standard symplectic form. The edge condition is
$$
\sum_{e\ni v}B_e=J,\qquad B_e\text{ alternating on }W,\qquad 2r_e=\operatorname{rank}B_e\le 2q_e. \tag{3}
$$
Realization from these forms and the converse with a suitable residual forest are proved in [the original rigidity argument](/Users/will/.codex/worktrees/boundary-carriers/obelisk-v6/research/causal-boundary-rigidity/rigidity.md). The converse there uses only existence of a nonzero branch in the code.

**Lemma.** On a simple graph of girth at least five with integer capacities and total $Q\le kn/2+1$, (3) is necessary for a nonzero branch in the code. At a vertex saturation means $\sum_{e\ni v}q_e=k$. Every one-site output of every code vector is maximally mixed, since each nonidentity one-site Pauli anticommutes with a check. Thus the total nonnegative slack is $2Q-kn\le2$. With no exceptional vertices, one, or two adjacent ones, the earlier forest proof applies. Girth excludes an outside common neighbor of adjacent exceptions and excludes edges among their other neighbors.

Consider two **nonadjacent** exceptional vertices. Write the branch as a tensor contraction of virtual Bell vectors. Undo all saturated vertex tensors, which are invertible by full local rank. Conjugate their actions as well. The residual vector is a product of the outside Bell vectors and two independent stars, one centered at each exception with open legs at its neighbors. Each exposed leg has full support since the outside site's marginal still has full rank after invertible changes.

For an edge between outside sites, its two endpoints cannot touch the same exceptional star because there is no triangle. Their joint support is the edge Bell line tensored with the full space of all their remaining legs. Thus both transformed actions factor across that edge. Explicitly, expand the two actions in minimal operator Schmidt sums across that leg. Each pair of leg factors $A_i,D_j$ must satisfy $A_iD_j^\top\in\mathbb C I$ by independence of the complementary factors. Some product is nonzero because the actions are invertible. That pair is invertible and then every other factor is proportional to its counterpart. Iterate over all outside edges.

At most one outside site meets both stars, since there is no four-cycle. If it exists, let $K$ be its remaining joint action. All other actions now act separately within the two stars. Applying $K$ alone to the product of stars therefore yields a product across them, since the other actions can be inverted separately. The maps from a leg operator to its action on the star vector are injective by full leg support. The Schmidt rank of this output across stars is precisely the operator Schmidt rank of $K$. It is one. Hence every outside action factors leg by leg.

The projective multiplication law descends to each factor up to scalars. The commutators give alternating binary forms with the same form on opposite ends of a Bell pair. A rank-$2r$ projective action requires a multiple of $2^r$ dimensions, by splitting off $r$ anticommuting Pauli pairs. At each exceptional center the entire star is preserved up to scalar. Commuting two such actions on its nonzero vector gives zero total commutator form, yielding the missing incidence equation. This proves the lemma without a Clifford restriction.

**Parity test.** Choose coordinates with $J$ consisting of adjacent symplectic pairs and define the linear functional $\ell(B)=\sum_{j=1}^k B_{2j-1,2j}$ over the binary field. At a saturated vertex, rank subadditivity is tight. Write the incident forms as sums of simple wedges and concatenate their basis columns into $M$. Then $MJM^\top=J$, so $M^\top JM=J$. Every simple wedge contributes one to $\ell$ and $\ell(B_e)=q_e\bmod 2$ on every edge with a saturated endpoint. Thus a vertex all of whose neighbors are saturated must have even slack. In particular the two nonadjacent slack-one case is impossible. This uses the upper triangular symplectic contraction, since the ordinary trace of an alternating matrix vanishes.

## 2. Proof of the movement frontier

For one module use the numbering of f474a64. Edge $ij$ joins vertices $i,j$. At 15 qubits all vertices saturate. If the allocation changes, the signed edge differences from one have zero incidence at every vertex. Pair positive and negative incidences at each vertex with integer multiplicities. They form alternating closed walks with no immediate reversal because each edge has only one sign. An even closed walk of this kind has length at least six by girth. At least three negative units are needed. The unchanged 15 allocation is impossible by the single-spoke obstruction of f474a64.

At 16 with no moves the same obstruction applies. With one zero edge $uv$, two added units must separately restore $u$ and $v$ since their joining edge is absent. The other ends are distinct and nonadjacent by girth. These are two nonadjacent slack-one vertices, excluded in §1. Thus saving one purchase requires at least two moves. For instance when $05$ is absent and $01,57$ are doubled, adding the equations at 0 and 1 cancels $01$. It leaves three unit symplectic planes on $04,12,16$ summing to zero. Their contractions sum to one.

The following explicit three-layer sets meet all bounds. Spaces separate edges. At each total use precisely the three sets on its line.

| Total | Layer 1 | Layer 2 | Layer 3 |
|---:|---|---|---|
| 15 | 16 23 40 79 85 | 05 16 27 38 49 | 01 27 34 85 96 |
| 16 | 16 27 38 40 57 79 | 05 12 34 68 79 | 01 27 34 85 96 |
| 17 | 16 27 38 40 68 85 96 | 05 12 34 68 79 | 01 23 49 57 68 |

Every layer is a forest of odd degrees. Use one Bell pair per occupied layer-edge. At each vertex the local products of X and Z anticommute in each layer and can be extracted to one qubit. The resulting state lies in the required code. Coordinated Pauli randomization gives its normalized projector.

For the connected family replace vertex zero in each module by the three attachments of the original construction. Edge $05$ goes to $R_i$, $01$ to $R_{i-1}$ and $04$ to $R_{i+1}$. Crucially, all three rows of the table use $04,05,01$ in layers 1,2,3 respectively. Every $R_i$ is a leaf in each layer. Arbitrary mixtures of module types therefore preserve odd degrees and create no cycles within a layer.

Conversely, group all vertices outside the nine internal vertices of a module into a single vertex. Its $10t-9$ triples give the same commutator $J$ because that number is odd. Slice the unused multiplicity after isolating the three standard Pauli pairs, retaining a nonzero branch. This is the grouping argument in Theorem 2 of the supplied capacity note. It preserves the fifteen virtual dimensions owned by that module. The module must have at least 15 units. Totals 15 and 16 require at least three and two missing edges respectively. If $z_i$ counts its missing edges then $3(17-Q_i)\le2z_i$. Summing, integrality and the singleton cuts give (1). For attainment spend three moves per 15-module until the budget or the modules run out. A remainder of two gives one 16-module if available. All other modules use 17. Purchases and relocations can be local to each module.

## 3. A general common randomness theorem

Here the model changes. Each simple edge $e=vw$ supplies an independent bipartite state with endpoint dimensions at most $2^{q_e}$. Allow mixed sources, private local channels, and a common discrete random seed. Given the seed the sources are independent. Every edge-local classical flag counts against the endpoint dimension. A bound only on entanglement or Schmidt number would allow extra uncharged shared bits and invalidate the seed conclusion. No intervertex communication or other shared systems are available. Require exact preparation of the normalized projector. Entropy is in bits.

**Theorem.** In this model (3) is necessary and sufficient even without saturation or a forest assumption. For a feasible assignment put
$$
D_B=\{s\in W^V:s_v+s_w\in\operatorname{rad} B_e\ \text{for every }e=vw\},\qquad
\Delta=\{(s,\ldots,s):s\in W\}.
$$
The minimum common seed entropy, and also the minimum log base two of its support size, is
$$
\boxed{\min_{B,R'}\left(\dim\{s\in W^V:s_v+s_w\in R'_e\ \forall e\}-2k\right)} \tag{4}
$$
where $B$ satisfies (3), $R'_e\subseteq\operatorname{rad}B_e$ and $\operatorname{codim}_{\operatorname{rad}B_e}R'_e\le q_e-r_e$. If no $B$ exists, preparation is impossible. The residual equations concern all vertex labels simultaneously. Local edge randomness uses real capacity on that edge.

### Extracting the representations

Condition on a seed of positive probability. Positivity of the final state forces its conditional output into the target code. Purify each source on its own extra system. Trim each end to the support of its marginal. Use Stinespring isometries at the vertices, keeping the local environments. The purified output is fixed by every global check acting trivially on all environments. The local support is the whole image of the local isometry because the local input is a tensor product of full-support halves. Every local Pauli restriction preserves this image, so it pulls back to a unitary projective action of $W$ with table $J$ on the input legs.

For an edge include its purifier with its two vertices. Before the local isometries the support there is exactly the pure link line times the full space of the two vertices' other legs, by independence and simplicity. Invariance forces the two pulled-back actions to factor on their selected legs by the same operator Schmidt argument as §1. For a general purified link $|\psi_e\rangle$ the condition is $(A_i\otimes D_j\otimes I)|\psi_e\rangle=c_{ij}|\psi_e\rangle$. A nonzero coefficient makes both operators invertible by their full marginal ranks. Holding either invertible factor fixed forces all opposite factors proportional by full support. Each leg action can be normalized to be unitary. The two endpoint actions preserve the link up to a scalar, so their commutator signs agree. This yields (3) on the whole graph.

### Which signs can change without the common seed?

Choose a nondegenerate complement to $\operatorname{rad}B_e$. Its $r_e$ Pauli pairs give a full matrix factor of dimension $2^{r_e}$ on each end. The radical generators commute with these pairs and with each other. After phase choices they can be diagonalized as involutions on the multiplicity space. Each irreducible label is thus a radical character. There are at most $2^{q_e-r_e}$ different labels on one end. On opposite ends the label is matched up to a fixed character, by the link eigenvalue condition. For any one label pair the active Pauli factors are a fixed maximally entangled vector up to basis choices. This follows by the uniqueness of the intertwining line for two irreducible Pauli systems. The remaining multiplicities and purifier can carry any vector. This argument also follows by diagonalizing Z generators and using X generators to identify the equal-dimensional eigenspaces.

Evaluate an arbitrary output Pauli word with labels $s=(s_v)_v$. Its expectation factors over links up to fixed phase choices. At edge $e$ the active Bell expectation vanishes unless the nondegenerate coordinates agree, precisely the constraint defining $D_B$. If they agree, the expectation at a fixed radical label has modulus one. The only change of sign between two labels is the difference character evaluated on $s_v+s_w$. Different labels cannot interfere in these expectations because all the pulled-back Paulis are block diagonal in the labels. The same is true for the whole output state by Pauli expansion.

For a fixed positive-probability label tuple the physical state is consequently a normalized stabilizer projector with Pauli support exactly $D_B$. Indeed modulus-one expectations imply simultaneous eigenrelations, so the corresponding Paulis commute, and zero coefficients elsewhere determine the normalized projector. Its rank is $2^{kn-\dim D_B}$. All tuples satisfy the prescribed global checks on $\Delta$. Sign differences are linear functionals on $D_B/\Delta$, because multiplying Pauli words introduces the same phase for both eigenvalue systems.

Let $U_e\subseteq(D_B/\Delta)^*$ be the image of the dual of the difference map $s\mapsto s_v+s_w$ into $\operatorname{rad}B_e$, and put $b_e=q_e-r_e$. For any subset $T$ of edges the labels in $T$ can change at most $\dim\sum_{e\in T}U_e$ bits of signs. The other labels can contribute at most $\sum_{e\notin T}b_e$ bits. Thus a fixed seed occupies at most $2^h$ sign patterns where
$$
h=\min_{T\subseteq E}\left(\dim\sum_{e\in T}U_e+\sum_{e\notin T}b_e\right).
$$

### Attainment and entropy converse

Exactly $h$ independent sign functionals can be selected, at most $b_e$ from each $U_e$. Here is a short proof. Make $b_e$ copies of each subspace and let the total be $N$. The minimum of the dimension of a sum of selected subspaces plus the number of unselected copies is still $h$, since once a copy is selected one can add all identical copies. Adjoin a common auxiliary space of dimension $N-h$ to every copy. Every subfamily now spans at least its cardinality. Such a family admits independent representatives. Induct on size. A nonempty proper tight subfamily can be solved first and the rest solved modulo its span. If none is tight, choose one nonzero representative and quotient by its line, preserving the inequalities for the others. Projecting back from the auxiliary space leaves rank at least $h$, proving the selection claim.

For each chosen character, use one spare Bell pair measured in the same basis at both ends to create a shared independent fair bit. Extend the character to $W$ and apply the same Pauli sign shift at both ends when the bit is one. This is possible since $J$ is nondegenerate. It preserves $\Delta$. Starting from the usual Bell realization of $B$, this gives all $h$ shifts uniformly. The remaining $\dim D_B-2k-h$ signs can be supplied by a common uniform seed. Every complementary functional on $D_B/\Delta$ extends to a functional on $W^V$ vanishing on $\Delta$ and hence is implemented by local Pauli conjugations. Uniformly averaging kills exactly the coefficients outside $\Delta$, giving the desired projector. The joint kernels of the chosen edge characters are precisely the subspaces $R'_e$ in (4), and conversely any such choice specifies at most $b_e$ independent characters per edge.

For necessity let $s_*$ be the minimum in (4). Even if different seeds use different forms, the output rank at each seed is at most $2^{kn-2k-s_*}$. The target is flat of rank $2^{kn-2k}$. Testing the conditional support bounds the probability of each seed by $2^{-s_*}$. Thus both Shannon entropy and log support size are at least $s_*$. The uniform construction attains both. The theorem for nonsaturated graphs in this section is for the independent-source model only.

## 4. The sharp seed budget on the placement frontier

Each difference constraint in (4) costs at most $2r_e+b_e=q_e+r_e\le2q_e$ independent binary equations. Therefore
$$
\boxed{H_{\rm seed}\ge\max(0,2k(n-1)-2Q).} \tag{5}
$$
For a routing by $k$ odd-degree forests using exactly $Q$ units, the constraints equate the two bits of each layer across every selected edge of that layer. They are independent because each layer is a forest. The total rank is $2Q$, all edge capacities are active, and (5) is attained. The table in §2 and its connected assemblies have precisely this property. Substituting $n=10t,k=3$ proves (2).

A further endpoint is exact. **With no common seed at all, the Petersen minimum in this source model is 27 qubits**, even if the original fifteen units must all remain. Equation (5) gives necessity. The following three odd-degree spanning trees cover all fifteen edges, giving sufficiency with independent Bell links alone.

| Layer | Edges |
|---|---|
| 1 | 16 27 34 40 49 57 68 79 96 |
| 2 | 12 23 27 34 38 40 49 68 85 |
| 3 | 01 05 27 38 40 57 68 79 85 |

This compares 27 qubits without a seed to 17 qubits with a 20-bit seed under the installed floor. It does not license replacing a qubit by two random bits on any desired edge. Placement and the allowed source model still matter.

## 5. All intermediate budgets

Fix a nonnegative integer move allowance $m$ and common seed entropy allowance $h\ge0$ in bits. For one Petersen or the connected $t\ge3$ family the **exact joint minimum** in the independent-source model is
$$
\boxed{Q^*(t,m,h)=\max\{15t,\ 17t-\lfloor 2m/3\rfloor,\ 30t-3-\lfloor h/2\rfloor\}.} \tag{6}
$$
Equivalently for any feasible total $Q$ at or above (1) the optimal seed entropy is $\max(0,60t-6-2Q)$. There is a construction with a uniform seed of this size. The optimum is over placements, under the move limit. It need not apply to an arbitrarily prescribed vector of the same total. The lower bounds are (1) and (5).

**Between the minimum in (1) and $17t$.** Save $s=17t-Q$ qubits. Use $\lfloor s/2\rfloor$ modules at 15, one module at 16 if $s$ is odd, and all others at 17. The move count is $\lceil3s/2\rceil$, within budget. The forest argument gives the required rank.

**Between $17t$ and $27t$.** For every total $j=17,\ldots,27$ the [finite certificate](check_frontier.py) gives a local form assignment using all 15 edges. It has $q_e=r_e$ and a saturated vertex. The rank of the binary difference constraints defining $D_B$ is $2j$. Here are the full details of the finite proof test so that the result can be reproduced without a search.

1. In the arrays BASE and DATA take the indicated three edge sets. At each edge sum the standard wedges of the layers using it, on successive coordinate pairs of the six-dimensional space. Add the indicated wedge $uv^\top+vu^\top$ on every edge of the indicated cycle. Integers encode six-bit columns with the low bit first.
2. Verify that every matrix is alternating of positive rank, the sum around every vertex is $J$, and half the sum of ranks is $j$. For each row $b$ of $B_{vw}$ include a constraint with $b$ in the vertex columns $v,w$ and zero elsewhere. Binary elimination gives rank $2j$ in each case. The certificate also checks this after deleting the six columns of the marked hub. See [the exact output](frontier.log).
3. Move the saturated vertex to 0 by Petersen vertex transitivity (permutations of the five symbols in the disjoint-pair model). Its three forms constitute an ordered symplectic frame. One symplectic change of coordinates maps it to the standard frame with the three roles fixed as in §2. This preserves all ranks. Distribute any desired total in this interval as a sum of $t$ such integers.
4. Glue the modules. Every right vertex receives the three different frame planes. To see that all the local row ranks survive, set all right vertex variables to zero. The restricted matrices are now independent blocks of rank $2j$. In fact fixing the old hub to zero always preserves the image, by subtracting its value at all vertices. Full row rank here and throughout means the rank equals the sum of the individual edge ranks, after dropping dependent rows within each edge.

**Between $27t$ and $30t-3$ for $t\ge3$.** Start each module with all three attachment edges in every layer. The [HIGH array](check_frontier.py) lists four triples of internal edge sets indexed by $r=0,1,2,3$. A module uses $27+r$ qubits. Leave module zero at $r=0$ and distribute $Q-27t$ increments among the others with at most three per module. Each triple covers all internal links. Each right vertex has degree three in each layer.

Splitting the old port 0 into three distinct leaves gives a forest in each of the twelve local layer cases. All internal degrees are odd. In layer $j$ numbered 1 through 3, exactly when $j\le r$ the module supplies a path between two right vertices. For layers 1 and 2 that path connects $R_i$ to $R_{i-1}$, and for layer 3 it connects $R_i$ to $R_{i+1}$. There is no other connection between right vertices. These finite statements are checked by the function local using binary incidence rank and the effect of adjoining one more edge. In each layer the induced paths lie on a cycle with at least the link indexed by zero absent. No global cycle can form. Thus all layers are forests, giving rank $2Q$ and the exact seed count. At the upper endpoint every layer is a spanning tree. Additional capacity can be left idle. This proves (6) for every stated $t$.

The expression separates **location** from **common randomness**. For one Petersen, three moves permit 15 qubits only when at least 24 seed bits are available. With 20 bits even unlimited movement still requires 17 qubits. With no seed the answer is 27 qubits. One additional qubit on the optimal frontier can replace two bits of externally coordinated randomness until the seed reaches zero. These resource counts do not constitute a conversion rate between arbitrary physical qubits, heat and classical information.

## 6. Equivalent partition formula for a fixed allocation

The selection argument in §3 can be expressed using partitions of vertices. For a partition $\pi$, let $R_{\pi,B}$ take one $W$ label per block to the edge differences modulo $\operatorname{rad}B_e$ across the crossing edges. For fixed feasible forms the required common seed bits equal
$$
\max_\pi\left[2k(|\pi|-1)-\operatorname{rank}R_{\pi,B}
-\sum_{e\ {\rm crossing}\ \pi}(q_e-r_e)\right].
$$
Minimize this over (3). Indeed the annihilator of the selected subspaces for $T$ inside $D_B$ is exactly the set of labels equal on every edge of $T$. Adding every internal edge of each connected component of $T$ leaves this space unchanged while reducing the penalty on the complementary edges. This gives the expression for connected blocks. For any partition take all its internal edges as $T$. Their connected components can only relax its label equalities without changing the penalty, so allowing all partitions gives the same maximum. This exposes the simultaneous multi-block constraint missed by isolated bipartitions.

## 7. Scope and evidence

The base branch is [the f474a64 research directory](/Users/will/.codex/worktrees/boundary-carriers/obelisk-v6/research/causal-boundary-rigidity). In particular the 15 and 16 fixed-floor exclusions use its written single-spoke proof. Its [common-seed proof](/Users/will/.codex/worktrees/boundary-carriers/obelisk-v6/research/causal-boundary-rigidity/review.md) treats one specific 17-qubit placement. The movement budget, two-exception rigidity, general independent-source formula and seed-free endpoint above are supplementary mathematical derivations. The attached checkers verify the finite constructions and controls. They do not enumerate CPTP maps or certify the universal proof in Lean. No repository edits or claim of publication priority are made.

