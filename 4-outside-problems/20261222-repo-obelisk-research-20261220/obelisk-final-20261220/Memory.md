# The price of a small answer

**A finite theorem about side information and reversible execution.** This argument originated in the final synthesis. It connects [the release contract](../Grand150/Return.md), [finite future rows](logic/Foundations.md) and [exact reversible growth](../Five-01a289a3/Derivations/Growth.md). The graph tradeoff and the error bound below are written proofs. The Lean results concern the underlying deterministic quotient. No assertion of first publication is needed for the deductions.

## 1. A compiler for a declared contract

Let X be a nonempty finite set. For each recipient and loss scenario i in group g, write $R_i(x)$ for the side information and $Q_i(x)$ for the answer. A deterministic common release $H_g$ must satisfy

$$ (R_i,H_g)\to Q_i,\qquad (R_i,Q_i)\to H_g. $$

An arrow means equality of the left data forces equality of the right. Include all signals actually visible at this stop. The second requirement forbids distinguishing two rows with the same side information and entitlement. No probability distribution is needed.

Generate an equivalence relation by all pairs with equal $(R_i,Q_i)$ for some i in g. Identify its classes and draw an edge for any two rows with equal $R_i$ but different $Q_i$ for the same i. A loop rules out the contract. Otherwise the feasible releases are exactly proper colorings of this graph, with the stated palette limit. Indeed the second arrow forces all identifications, and the first is exactly the edge constraint. This includes the case of several readers receiving the same string. The construction is for individual visibility. If coalitions see tuples, impose their two arrows on the tuples as well.

The trusted device must be able to produce the whole tuple H of releases. Its minimum static alphabet is the minimum number of **occupied tuples** over joint feasible choices. For a fixed H every stored state determines H, and storing H attains equality. Two releases on the same bit cost two trusted states together. Releases revealing independent bits cost four. Both examples have the same separate palette sizes. For independent local preparations under the local ceilings of Grand150, the attainable tuples form a Cartesian product.

Now let total functions $f_a:X\to X$ be the allowed commands. All x are initial. A word of length at most T, including the empty word, is supplied to one machine. It prepares from x, applies one fixed permutation per symbol or one fixed unitary per symbol and measures once at the chosen stop. Its target is H of the current state. No free clock, external history, disposal or intermediate measurement. A recipient gets its own component and its current side information. The receiver does not supply side information to the executing device at readout. The release map is fixed on X across times and histories. The device can keep hidden information. This is a one-stop guarantee, with no claim of privacy under repeated observations.

For each feasible H form $P_j$, the partition by all H-answers at suffixes of length at most j. Start with one slot per $P_T$ class. From $P_j$ to $P_{j-1}$, replace slot counts m by

$$m'(y)=\max_{g\in\{\pi,f_a:a\in A\}}\sum_{z:g(z)=y}m(z),$$

where $\pi$ forgets the longest tests and each command acts between the indicated partitions. Sum at $P_0$ and minimize **that** number over feasible H. This is the exact classical and quantum dimension. In particular, coloring by a smallest palette first can be a strictly inferior optimization.

For the lower bound take all reachable supports at lengths at most t and span them by remaining class $P_{T-t}$. Distinct classes have an exact distinguishing suffix. Pulling its measurement back gives disjoint eigenvalue-one and eigenvalue-zero spaces of an effect, hence orthogonality. For each fixed command, injectivity adds the predecessor dimensions. Old supports remain available under forgetting. For the upper bound retain the old slots under the coarser labels. For each command the previous partial injection is still legal since the diagrams commute with forgetting. For each destination the assigned slots consume exactly as many places as already assigned inputs targeting it. The displayed inequality thus allows extension on all other current slots independently per command. After the last step complete each injection to a permutation of the final slot set. Basis states give the quantum realization. This reproves the finite recurrence from Growth for the interface optimization here.

## 2. The exact graph law

Let G be any finite nonempty simple graph without isolated vertices. The preparation is an incidence $(v,e)$ with $v\in e$. The reader knows edge e and needs to know endpoint v. A release uses at most r symbols, $r\ge2$, so on each edge its two endpoint labels must differ. Every selector s choosing one incident edge s(v) at each vertex is available as a command $(v,e)\mapsto(v,s(v))$. This menu is independent of the chosen release.

Write $\chi$ for chromatic number and $\tau_r$ for the fewest vertices whose deletion makes G r-colorable. For every integer $T\ge1$ the optimal reversible dimension is

$$\boxed{D_T(G,r)=\min(\chi,r)+2^{T+1}\tau_r.}$$

At $T=0$ the answer is always two. For r equal to two, $\tau_2$ is the odd cycle transversal number. At $r\ge\chi$ the cost is constant. At any smaller feasible palette the dimension grows exponentially, equivalently the number of bits or qubits grows linearly. Every odd cycle has the triangle's two-versus-three tradeoff.

**Proof for a fixed labeling.** Put $S_v=\{H(v,e):v\in e\}$, $b_v=|S_v|$. Call v split when $b_v\ge2$. Write u for the number of distinct labels on unsplit vertices. Then

$$D_T(H)=u+\sum_{v:b_v>1} b_v^{T+1}.$$

Here is a direct argument independent of the recurrence. For each label c choose a **single global command** $s_c$ selecting an incidence labeled c at every vertex allowing c, arbitrarily elsewhere. For each split v and every string $c_0,\ldots,c_T$ in $S_v$, prepare an incidence with label $c_0$ and apply $s_{c_1},\ldots,s_{c_T}$. For each unsplit label take one vertex and the constant string. Distinct strings give orthogonal final supports. Undo their identical command suffix after the last differing index, then read the unequal answers there. For identical strings attached to different represented vertices, undo all T steps. One common selector can give the two vertices unequal answers since one is split. This test is legal from the initial states because $T\ge1$. Orthogonality is preserved by the identical forward unitaries. This proves the sum, even with mixed preparations.

For the matching construction give each unsplit label a single fixed point. Give each split vertex a disjoint register of $T+1$ digits modulo $b_v$, initialized with its current digit and T zeros. Rotate one position so the last digit becomes current, then add the prescribed new digit there. The incoming digit is zero on all required steps. This is a permutation even off the reachable set. Report the current digit using the vertex's label dictionary.

**Optimization.** The unsplit vertices U induce a u-colorable subgraph. Conversely properly color any induced U with $h=\chi(G[U])\le r$ colors, using zero for the empty graph's chromatic number. At each remaining endpoint choose one of two fixed colors, avoiding the other endpoint's label, and use the two different colors on edges outside U. A vertex that becomes constant by accident costs at most one additional slot. Thus the optimum is exactly the minimum of

$$\chi(G[U])+2^{T+1}|V\setminus U|,\qquad \chi(G[U])\le r.$$

If U is proper and uses fewer than r colors, add a vertex using one more color. The objective strictly decreases. Therefore either U is all vertices or the optimal proper U uses r colors and has maximum possible size. This proves the formula.

**Smallest witness.** For a triangle, a bit suffices to distinguish the endpoints on each edge. A common vertex color with only two choices is impossible. Exactly one vertex must carry both labels in an optimal design. Thus at depth 20 the bit costs 2,097,154 states while three symbols cost three states. In fixed binary hardware these are 22 and two bits or qubits respectively. A triangle without the selector commands needs only two states. A device that receives the edge at final decoding can store the vertex in three states even for a binary release. This is why the location of side information matters.


## 3. Bounded per-word error still costs exponential dimension

Keep a fixed feasible labeling and allow the final measurement to miss its prescribed symbol with probability at most $\delta<1/2$ on every initial state and allowed word. For $\tau_r>0$, with binary entropy in bits,

$$\log_2 D\ge (1-h_2(\delta))\left[T+1+\lfloor\log_2\lceil\tau_r/2\rceil\rfloor\right].$$

For r equal to two replace the ceiling by $\tau_2$. Choose two labels at each split vertex. A random binary cut of the palette separates at least half these pairs in expectation. Fix a cut doing that well. At least $\tau_r$ vertices were split. Select $2^m$ separated vertices where m is the floor in the bound. Choose a common selector for each bit realizing that side of the cut at every selected vertex. Encode the m-bit vertex index followed by $T+1$ arbitrary bits by preparation at the first bit's incidence followed by T such commands. To recover a requested data bit given all later bits, undo the known suffix and read the side of the cut. For a vertex bit undo all commands, then apply a selector whose chosen side at each vertex equals that bit of its index. This is legal because $T\ge1$. Apply [Nayak 1999, Theorem 2.3 and proof](https://arxiv.org/pdf/quant-ph/9904093#page=2) for serial quantum encoding, using the entropy upper bound $\log_2 D$ for arbitrary dimension. This addresses per-word accuracy of a declared symbol. Optimal noisy constants and privacy of a noisy channel are separate questions.

**Two commands suffice for exponential growth.** Number the two incidences at each triangle vertex locally by zero and one, independently of H. Use only simultaneous commands setting all local indices to zero or to one. Every binary release splits at least one vertex. There alone the two commands write either desired symbol. The serial bound gives $(T+1)(1-h_2(\delta))$ bits. Three colors suffice for three states. The [independent review](tripod/GraphReview.md) also solves the exact fixed-label problem for **every nonempty restricted selector menu**. It groups vertices by their response functions and charges each symbol the larger of retained and incoming demand. It characterizes optimal releases for the full menu.

## 4. Arbitrary incidence systems

For a finite hypergraph without isolates a reader knowing an edge may need its exact incident vertex. The fixed-label formula is unchanged. Assign nonempty lists $S_v\subseteq[r]$ with

$$\left|\bigcup_{v\in A}S_v\right|\ge |A|\qquad(A\subseteq e,\ e\text{ any edge}).$$

Minimize the number of distinct singleton colors plus $\sum_{|S_v|>1}|S_v|^{T+1}$. Every release gives feasible lists. Conversely Hall's marriage theorem supplies distinct representatives independently on every edge. Shrinking lists to used labels cannot increase the objective. This proves equality, including infeasibility when an edge is too large. Bounded cost over unbounded T is therefore equivalent to strong vertex r-colorability.

**Checks.** [Python](check_graph.py) enumerates all labeled simple graphs on two to four vertices without isolates, palettes two and three, every valid labeling modulo palette permutations, and horizons 1, 2, 4. It computes future partitions and predecessor counts from actual selectors, checks the fixed-label formula, then compares the optima to independent induced-colorability search. [Output](graph.log) records 92 graph/palette pairs and 59,310 comparisons.

**Priority.** [Witsenhausen 1976, IEEE TIT 22, 592–593](https://doi.org/10.1109/TIT.1976.1055607) supplies the classical zero-error coloring context. Our encoder sees the incidence. A vertex-only encoder would already have the chromatic constraint at time zero. [Ambainis et al. 1998](https://arxiv.org/abs/quant-ph/9804043) and [Nayak 1999](https://arxiv.org/abs/quant-ph/9904093) preclude claiming invention of exponential quantum automaton lower bounds or serial encoding. [Lavado et al. 2017](https://arxiv.org/abs/1708.06465) study a bounded predecessor lookback. The candidate contribution is the exact optimum over releases in this selector model, including the deletion number and matching stationary realization. The targeted search did not establish priority. Test equivalence to incompletely specified reversible automata before submission.

[Lean optimization proof](frontier/Graph.lean) · [Exact formal scope](frontier/Graph.md) · [Axioms](frontier/Graph.log). For the separate restricted-menu extension, [an independent test](menus.py) checks every nonempty subset of the eight triangle selectors, all admissible two- and three-color labelings modulo names and horizons one through four. All [36,720 comparisons](menus.log) agree.
