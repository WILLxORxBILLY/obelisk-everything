# A weighted independent-row theorem for reversible experiments

**Hidden-origin update.** The edge-dependent rate can strictly decrease if only the destination is readable. See [the counterexample](Hidden.md) and [replacement formula](Transport.md). The stated results below retain their original hypotheses.

This combines the two December 21 rate laws in one model. It permits a sharp dynamical algebra, nonprojective local questions and a controller unable to inspect the memory. The [positive-kernel principle](Principle.md) also covers processes outside these hypotheses.

## Contract and conclusion

Use the stabilized algebra and all-input assumption of [the sector proof](Sectors.md). Write $n^a_{ij}$ for the multiplicity of destination block $j$ in the representation on source block $i$ after command $a$. In particular $\sum_j n^a_{ij}d_j=d_i$. The sharp tests remain available, with all their fixed-length generating suffixes. Alternatively take a classical deterministic partial automaton with current vertex directly readable and any starting vertex allowed. In that case $n^a_{ij}$ is one for a defined transition $i\to j$ under $a$ and zero otherwise. Use only legal paths. Assume arbitrarily long paths exist.

An update now consists of $a$ and a tuple $z$ of freely selectable local symbols, one per destination. Only $a$ acts on the sharp system. Each sector $j$ has a fixed finite family of terminal experiments indexed by its latest symbol $x=z_j$. On a nonempty stop a local question $b$ calls for state $\sigma^j_{xb}$ whenever promised. An absent question can be completed arbitrarily. More explicitly, if several sectors can occur, the experiment may first request the classical sector and then a promised local question for it, all within the terminal readout. The ideal output law has the sector probabilities of the evolved physical input and the specified conditional answers. Equivalently request a tuple of legal questions, one per possible sector, with a trivial question always available. A classical answer law is a diagonal state. One can omit the explicit sector label on these requests when the original sharp tests remain available. A sharp test is an alternative request. No continuing after readout. Accuracy is uniform trace distance on outputs for every input. Only the actually promised pairs matter.

Let $K_j$ be the [one-step menu cost](Menus.md), the limit at zero tolerance of the infimal maximum Holevo information of a state family supporting all the local questions in $j$. Use bits. Put $w_j=2^{K_j}$. Then
$$
 \boxed{\displaystyle R_0=\log_2\lambda,\qquad
 \lambda=\max_{a(\cdot)}\rho\big([w_j n^{a(j)}_{ij}]_{j,i}\big).}
$$
The selector takes one action per **destination row**. No such state-dependent selector is supplied to a physical device. The criterion includes one fixed initial vertex if a maximizing component is reachable from it in the classical version. For more general fixed classical starts discard unreachable vertices first. In the quantum case the all-input promise is important for the converse.

## Upper bound by counting visits

A path register would overcharge when different commands can reuse the same space. Instead for level $t$, vertex $j$ and vector of visit counts $c$ of total $t$ reserve $l_{t,j,c}$ copies of the physical sector, defined by
$$
 l_{0,j,0}=1,\qquad
 l_{t+1,j,c}=\max_a\sum_i n^a_{ij}l_{t,i,c-e_j}.
$$
Negative subscripts in the count vector give zero. Counts exclude preparation. Tensor each copy with the workspace for $c_k$ invocations of a separate latest-state machine for each sector $k$. For fixed tolerance $\delta$ choose one finite witness per menu of capacity at most $K_k+\delta$. As in the edge construction, use pure-initialized chunks of $\lceil\sqrt T\rceil$ visits, retaining every old chunk. The workspace dimension for $c$ is bounded uniformly by
$$
 2^{\sum_k c_k K_k+\delta T+o(T)}.
$$
All constants in the little-oh may depend on the fixed witnesses.

For one physical letter $(a,z)$ decompose each source copy by the representation of $\alpha_a$. Send each resulting $j$ copy to a distinct address in $(t+1,j,c+e_j)$. This is possible by the recurrence, which takes a sum over sources for the **same** action and a maximum over different actions. At that address update the $j$ workspace on symbol $z_j$, appending a pure initial chunk by an isometry if needed. No other workspace changes. At fixed action distinct sources of a common target count and sector have distinct addresses. For partial classical actions prescribe the map only on enabled sources. Take the sum across levels and complete the isometry to a unitary per letter.

To see correctness, forget workspace and copy indices mathematically by summing diagonal address blocks and tracing their workspaces. This reduction intertwines the update with the physical Schrödinger action on the algebra. Each output diagonal address has a unique source subcopy. On that subcopy the signal isometry acts only on workspace, so the partial trace is unchanged. Off-diagonal terms between subcopies never contribute to that reduction. Starting from the sector-dephased encoding, each diagonal address is a product of its subnormalized physical block and a workspace determined by its past visits, by induction on this unique source for the given word. Thus sharp tests are exact and each requested local marginal has error at most $\delta+o(1)$, uniformly after mixing over addresses. No intermediate dephasing has been performed by the simulator.

For any $\mu>\lambda$ choose $v>0$ with
$w_j\max_a\sum_i n^a_{ij}v_i\le\mu v_j$
by the positive perturbation argument of the sector proof. Induction gives
$$
 l_{t,j,c}\,2^{\sum_k c_k K_k}\le C\mu^t v_j,\qquad C=1/\min_i v_i.
$$
The exponent in the count cancels the workspace cost. There are at most $(T+1)^s$ count vectors for $s$ fixed sectors. The clock, sector dimensions and address sums therefore give an upper exponent $\log_2\mu+\delta$ since $\lambda\ge1$ by a directed cycle. Take $\mu\downarrow\lambda$ and diagonalize in $\delta$ as in the menu proof.

## Converse by selected paths

Choose a maximizing selector and an irreducible component of radius $\lambda$. As in the sharp proof, along internal arrows all physical dimensions coincide, so every used multiplicity is one and the selected action $a(j)$ sends each indicated predecessor entirely into $j$. For classical partial transitions the same statement holds on enabled predecessors. Take $N=T-L$ steps, leaving the fixed sharp recovery reserve $L$. From any vertex in this component draw paths with probability proportional to $\prod_{t=1}^N w_{V_t}$ on the selected arrows. Use a fixed input in the starting sector. If reaching it first takes a bounded classical prefix, subtract that length too.

Choose symbols chronologically. At step $t$, condition on $V_t=j$, average over the preceding histories and memories, apply $a(j)$ with variable $z_j=x$ and fixed dummy coordinates elsewhere. This ensemble of updated memories realizes the one-step menu to the machine's error $e$, because every path in the conditional average reaches $j$ with certainty. Choose the prior maximizing its Holevo information. This requires only the average specified by earlier choices. Sample independently given time and destination. The weighted path law is Markov, since weights factor and the remaining partition sum depends only on the current vertex. Thus conditioning further on later vertices and symbols leaves this ensemble and prior unchanged.

Expand the information in the final memory in reverse order of pairs $V_t,X_t$, vertex first. For a vertex term all later commands are specified by the later pairs. Undo those unitaries and use the robust sharp sector read of [Sectors](Sectors.md) or the direct vertex test. Fano gives at least $H(V_t|V_{t+1}^N)-o(1)$. For a symbol term additionally condition on $V_t=j$. Undoing the later commands recovers precisely the ensemble just optimized, contributing at least $K_j(e)$. Summing, using the fixed starting vertex and uniform convergence over finitely many sectors, gives
$$
 \log_2 D\ \ge\ H(V_1^N)+\mathbb E\sum_{t=1}^N K_{V_t}-o(T)
 =\log_2\sum_{\mathrm{paths}}\prod_t w_{V_t}-o(T).
$$
The partition sum grows as $\Theta(\lambda^N)$ by Perron comparison on the selected component. The controller distribution is a converse witness, with no access to the unknown memory. This proves the theorem.

## Reductions and limits

* One sector and one action leave the one-step menu theorem. A request for the entire signal reduces it to latest-state capacity by data processing and continuity.
* Trivial local answers set all weights to one and recover the sharp rate, including noncommutative blocks. With a direct classical vertex request, different actions reaching the same vertex can reuse addresses. For example identity and the swap on two vertices have radius one. Summing their arrows would incorrectly give two.
* For the readable-edge theorem take states to be the edges $(i,j)$. A destination command $k$ sends $(i,j)$ to $(j,k)$ when legal. Local symbols for edges entering $k$ are exactly the command tuple. The root can be handled by a transient initial state at the known vertex. Each nonempty row has only one nonzero action choice. Products of edge weights along paths are identical to those of the original weighted adjacency matrix up to the initial edge convention, so the exponents agree. This gives a second proof avoiding the simultaneous-prior fixed point.
* For a **hidden** origin with varying incoming tests, splitting the vertex into edges can add a sharp request. The converse then needs a separate justification. For general partial quantum actions one must specify their domains on superpositions. The classical partial result does not supply those domains.
