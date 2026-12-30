> Withdrawn proof attempt. The weaker interface is unresolved here. See [the corrected theorem](../capacity/Sectors.md).

# When a spectral radius really determines reversible capacity

## 1. A stateful theorem with unsharp outputs

Let a fixed finite strongly connected directed graph with at least one edge have no parallel edges. Start at a known vertex $i_0$. From $i$ the controller may command a destination $j$ along an edge. A command is $(j,z)$ with a tuple of symbols $z_k$ for **all** predecessors $k$ of $j$, independently selectable. Only $z_i$ matters at that step. Return at any stop the perfectly readable current vertex $j$ and the possibly mixed, noncommuting signal $\rho^{ij}_{z_i}$, in fixed finite dimensions. The next menu depends on $j$. This includes classical noisy outcome laws by diagonal embedding. A tuple allows the **same physical command** to merge different origins with arbitrary local choices. A label revealing the origin would change the problem.

Put $C_{ij}=\max_p\chi(p,\rho^{ij})$ and $B_{ij}=2^{C_{ij}}$ on edges, zero elsewhere. Then in the [closed model](Principle.md)
$$
 R_0=\log_2\rho(B).
$$
This gives a computable specialization between the two December results. One vertex gives [latest command](Commands.md), constant signals give sharp path growth. Two vertices with both destinations always available, capacity $c$ on self loops and zero on changes, give $\log_2(1+2^c)$. Even with the same destination the response can depend on the previous state.

**Converse.** Write $V_0,\ldots,V_T$ for a path. Draw it with probability proportional to $\prod_t B_{V_{t-1}V_t}$. Independently conditional on the path, sample each command tuple $Z_t$ from the product of the maximizing laws for all edges entering $V_t$. Its law depends only on the destination. For final memory $M$, expand $I(V_0^T,Z_1^T:M)$ in the order
$$
 V_T,\ Z_T,\ V_{T-1},\ Z_{T-1},\ \ldots,\ V_1,\ Z_1,\ V_0 .
$$
For the $V_t$ term the true later letters are in the conditioning. Undo them on $M$, read the vertex and apply Fano. Thus the term is at least $H(V_t|V_{t+1}^T)-o(1)$ since later tuples add no information given later vertices. The root costs zero.

For the $Z_t$ term the predecessor is still unknown. This matters since the signal family depends on it. Instead **swap $Z_t$ with $V_{t-1}$** in the chain. To justify this without giving away information, use the following two-term inequality with $L$ all later letters and $V_t$:
$$
 I(Z_t,V_{t-1}:M|L)
 = I(Z_t:M|L)+I(V_{t-1}:M|L,Z_t).
$$
In this order the second term recovers the predecessor after undoing $Z_t$ with destination $V_t$. But the first can lose the entire conditional signal information if the predecessor is hidden. The swap alone would therefore be invalid. The theorem needs a stronger stopping interface, given next.
