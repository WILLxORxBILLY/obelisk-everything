# What cut capacity predicts, and where it fails

The graph is finite, with even order and an arbitrary acyclic orientation. There are k copies of the all-vertex X and Z pairing projector of [the network model](pairing-networks.md). Local operations have private ancillas and common classical randomness. All capacities here are whole qubits. Classical resources cannot supply entanglement. The constructions use Bell links and local Cliffords. The lower bounds allow arbitrary local CPTP circuits.

Let $\mathcal F_k$ be the nonnegative integer vectors q admitting the alternating forms in [equation (1)](rigidity.md), and $\mathcal P_k$ the physical integer vectors. The cut relaxation is

$$
 Q_k=\{x\in\mathbb R_{\ge0}^E:x(\delta S)\ge k
                   \text{ whenever } |S|\text{ is odd}\}.
$$

Indeed an odd shore has k anticommuting local pairs, hence k extractable Bell pairs across the split. A cut of quantum dimension d gives Schmidt rank at most d in each resolved branch. An even shore has commuting restrictions, giving a diagonal mixture in local eigenbases across that bipartition. Thus $\mathcal F_k\subseteq\mathcal P_k\subseteq Q_k$. The last set permits each bipartition to use its own joint operations within each shore.

## Free placement and regularization

**Theorem 1.** Write $\tau_c$ for the minimum nonnegative weighted cost of a subset F of edges with odd degree at every vertex (a T-join for $T=V$). Then

$$
 \operatorname{conv}\mathcal F_k=\operatorname{conv}\mathcal P_k=Q_k,
 \qquad
 \min_{q\in\mathcal F_k}c\cdot q
 =\min_{q\in\mathcal P_k}c\cdot q
 =\min_{x\in Q_k}c\cdot x=k\tau_c.
$$

In particular the proposed sum of half-ranks $\mathfrak C_k(G)$ is exactly $k\tau_{\mathbf1}$. No graph has a positive gap for that free-placement objective.

**Proof.** An odd component makes all problems infeasible. Otherwise the Edmonds–Johnson T-join theorem identifies $Q_1$ with the convex hull of T-join incidence vectors plus the nonnegative orthant. Equivalently its minimum for every nonnegative cost is the minimum T-join cost. The equivalence follows by separation, since a separating lower-bound functional on an upward closed set must be nonnegative. Scale by k. For each T-join place J on its edges and zero elsewhere. This realizes $k\mathbf1_F$. Upward closure under integer slack yields the full real orthant after convexification. Taking $q_e=\operatorname{rank}(B_e)/2$ gives the half-rank assertion. ∎

The external graph-theoretic input is the nonnegative-weight LP in Traub and Vygen, *Approximation Algorithms for Traveling Salesman Problems*, Theorem 2.19, with T taken to be all vertices. [Theorem and proof](https://www.dm.uni-bonn.de/tspbook/book.pdf#page=45)

**Corollary.** Every rational $q\in Q_k$ becomes realizable at some common scale $(Nk,Nq)$. Take a rational convex decomposition plus slack and clear the denominators, running each indicated T-join on its share of the copies. In particular shared randomness at fixed capacity cannot implement this convexification when a branch needs more than an edge allows. For a fixed graph, the obstruction disappears at suitable common block lengths. For Petersen itself the six perfect matchings cover every edge twice, so doubling the all-one allocation and the three-copy demand already suffices.

## Fixed placement and graph structure

For an installed vector b, define the augmentation cost as the minimum $\sum_e(q_e-b_e)$ over integer $q\ge b$ in the chosen region. Adding the floor before taking the convex hull can change this cost. Even when $b\in Q_k$, the integer point may fail physical feasibility.

**Cycle description.** Fix any T-join F and a spanning forest. For every chord h let $C_h$ be its fundamental cycle. Every solution of the incidence equations, before imposing ranks, is uniquely

$$
 B_e=\mathbf1_F(e)J+\sum_{h:e\in C_h} Z_h,\qquad
 Z_h\in\operatorname{Alt}(\mathbb F_2^{2k}).
$$

Subtract the particular solution and take each chord value as its cycle coefficient. The remaining homogeneous solution lives on a forest, hence is zero by leaf elimination. This gives an exact graph criterion by intersecting the indicated rank constraints in the cycle variables. Bridges have forced value J or zero according to the parity they separate. Different cycle blocks can be solved independently, even when they share articulation vertices. The same formula gives the exact minimum form augmentation by minimizing the sum of positive parts of $\operatorname{rank}B_e/2-b_e$ over these variables.

**Cactus graphs.** If each edge lies on at most one simple cycle, then $\mathcal F_k=\mathcal P_k=Q_k\cap\mathbb Z^E$. To prove this take any integer cut-feasible vector. In each cycle the forms are Z on the unselected edges and $J+Z$ on the selected ones. If both classes occur, let their minimum capacities be a and b. Removing any edge of each class splits that component into two shores with exactly these crossing edges. Each shore is odd by T-join parity. Hence $a+b\ge k$. Assign Z to be the first $\max(0,k-b)$ standard symplectic pairs, leaving the complementary pairs for $J+Z$. With just one class choose Z so all forms on the cycle vanish. The forced bridges fit by the same odd-cut bound. Different cycles are independent and (1) constructs the circuit. ∎

For a saturated cubic graph with unit edges and k=3, the criterion has another purely graph-theoretic form. Map its line graph to the graph of 336 symplectic two-planes in the six-dimensional binary space, adjacent when orthogonal. Every triangle of images is a full frame, so a graph homomorphism is necessary and sufficient, including for arbitrary CPTP gates by saturation. Ordinary three-edge colorings map into a single fixed triangle. No equivalence to ordinary coloring is needed.

## An extensive gap on connected bridgeless cubic graphs

**Theorem 2.** For each integer $t\ge3$ there is a connected simple bridgeless cubic graph with $10t$ terminals, one qubit installed on each of $15t$ edges and three output layers. With this floor, the odd-cut minimum is $15t$ total qubits and both the arbitrary-CPTP and alternating-form minima are exactly $17t$. Thus the excess is $2t=|V|/5$ qubits and the product of the quantum carrier dimensions increases by the factor $4^t$.

**Construction.** Use indices modulo t. Start with a bipartite skeleton joining $L_i$ to $R_i,R_{i-1},R_{i+1}$. Replace each $L_i$ by a fresh Petersen graph minus vertex 0. Attach its vertices 5,1,4 to $R_i,R_{i-1},R_{i+1}$ respectively. Each module owns its twelve internal edges and its three outgoing incidence edges (regardless of their eventual orientation). These sets partition the edges. The graph is simple, cubic and connected. The skeleton is bridgeless since each edge lies on a four-cycle. These cycles lift through connected modules. Inside a module the inner pentagon and the cycles $1,2,7,9,6,1$ and $4,3,8,6,9,4$ cover all edges except 23, which lies on $2,3,8,6,1,2$. Thus the graph is bridgeless. Every odd vertex set in a cubic graph has an odd number of crossing edges. A single crossing would be a bridge, so all odd cuts have capacity at least three.

**Lower bound, including arbitrary CPTP.** Select one nonzero pure branch in the joint code. Fix a module and group *all* other vertices into one tensor, contracting their internal edges. It carries $10t-9$ physical terminal triples, an odd number, so its three pairs of product checks have commutator J. By a change of basis on that group, the restrictions are exactly three standard Pauli pairs tensored with identity. Slice the multiplicity space by any basis covector giving a nonzero output. This leaves a ten-vertex Petersen branch satisfying the prescribed checks, with virtual dimensions given by this module's fifteen edges. The grouping is used only as a necessary tensor condition, so the chronological order of communication into the group is immaterial. By [the single-spoke theorem](rigidity.md) this is impossible with zero or one extra qubit among those fifteen edges. Summing over the disjoint edge sets gives the lower bound $2t$. This argument allows arbitrary internal resources elsewhere in the graph.

**Upper bound.** Use the three odd-degree sets from the Petersen proof inside each module, substituting the three attachment edges for the edges at 0. Increase the $5R_i$ link to three qubits. At every $R_i$ the first and third layers each use just the local spoke, and the second uses all three links. Hence all three global edge sets have odd degree everywhere. Bell links and local extraction prepare the requested global state after the shared Pauli randomization. No independent product assumption on the target across modules enters either direction. ∎

**Placement and scale controls.** If capacities can be removed and reassigned, a perfect matching consists of all the edges corresponding to the five spokes of each module. The free optimum is $15t$. At common scale two, use all six Petersen perfect matchings, with the same ordering and attachment rule in each module. Each right vertex sees one incident edge in each matching because it receives the three distinct roles formerly at 0. Every edge is used twice. The family thus has an extensive obstruction at fixed local size, and an exact twofold realization at the cut rate.
