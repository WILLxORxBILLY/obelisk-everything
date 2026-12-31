# From one product to a graph of shared comparisons

Take a finite simple graph G without isolated vertices, of maximum degree three. At each vertex install a copy of the [six-coordinate switch](Bank.md) and inject the incident edges into its three slots. Unused slots must read zero. The shared comparison on an edge is the equality of the two corresponding scalar releases. All local tables and all edge readings refer to **one fixed choice** used across requests. Cross-block cubic coefficients vanish. This is an explicitly defined interaction model. The edges identify required answers, without identifying the two physical recipients. Binding each release to the intended site is a separate [contract](Routing.md).

The comparison graph is external to the alternating pairing. Indeed the joint bank is an orthogonal sum for B. Positive productions between blocks are impossible. Its generated actors belong to single blocks, so a positive presentation cannot lower the price by moving a hidden lane across the boundary. For unrestricted synthesis we allow even that possibility below.

## Feasibility and minimum cost

**Theorem.** Under exact edge equality there is a bijection between common reusable products and perfect matchings of G. With basis checks alone, the candidate products correspond to spanning edge sets of odd degree at every vertex. If N is the vertex count and t the number of degree-three vertices **in the selected subgraph**, the sharp positive lane cost is $6N+4t$. With unrestricted linear forms it is $6N+2t$.

Indeed one-hot is equivalent to reuse on the local menu. Direct sums preserve reuse and restricting to one summand detects failure. Equality on the edge glues the two bits to one selected edge indicator. The three one-hot possibilities plus 111 are exactly the odd masks. Each mask specifies the entire multiplication, including on sums of launches. The positive costs add by the support restriction. For the unrestricted lower bound probe with the sum of mask 5 in every triple block. The single defect then has rank $2t$ by the [panel theorem](Panel.md), so even a mixed synthesis requires that much hidden dimension. Direct sums attain it. This is equality of products up to their action on the public space, without counting orders or duplicate circuits.

Every component must have even order for odd degrees. Conversely pair up its vertices and XOR paths between pairs. Thus the odd relaxation has just this parity obstruction. For exact reuse apply the classical perfect matching criterion of Tutte, or Hall in the bipartite case. In particular exact reuse can fail while all parity equations are consistent. With a positive penalty for triple blocks the minimum t under perfect agreement is the size of a minimum all-vertices join minus $N/2$, by counting selected incidences.

## An exact joint price for imperfect assembly

Allow a penalty $c_e\ge0$ for disagreement at edge e and a penalty $b_v\ge0$ for using the triple at v. Let $m_e$ be the disagreement bit and $t_v$ the triple bit. Minimize the **joint** objective $F=\sum b_v t_v+\sum c_e m_e$. For example $b_v=4$ prices extra positive lanes, with $6N$ charged separately.

Construct an auxiliary graph by subdividing every edge at a midpoint and adjoining one apex. Charge $b_v$ for the incidence edge from v to its midpoint. Connect each midpoint to the apex at cost $2c_e$. Require odd degree at the original vertices and at the apex exactly if N is odd. All midpoints are even. Let T be the set required odd. Then
$$
 \boxed{\min F=\tfrac12\left(\min_{J:\ \partial J=T} w(J)-\sum_v b_v\right).}
$$
An incidence edge is selected exactly for a one in that slot. The midpoint forces the apex edge to be selected exactly on a mismatch. The apex condition follows by summing parities. Conversely these equations recover a unique legal mask at each vertex. Since the selected incidence degree is $1+2t_v$, the objective identity holds for every choice.

This is a reduction to the classical minimum T-join problem. With nonnegative weights, compute distances between terminals and minimum-weight pairings within each component. A join decomposes into terminal trails and removable cycles, and conversely shortest paths for a pairing XOR to a join of at most that weight. Forbidding mismatch deletes all apex edges, with the same parity conditions. To force only one-hot choices, first minimize the number of triples lexicographically. Equivalently use a common penalty larger than the sum of all finite mismatch prices when all mismatches are allowed. The finite verifier uses an independent subset recursion for the pairing. The reduction permits a polynomial weighted matching algorithm.

## What transfers from the peers

[Papers J](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/02/Joint.md#L5-L40) needs both the lifted associator and linear compatibility. Its parity test uses a spanning list of distinct nonzero vectors and the centrality forced by the patch hypotheses. In the odd relaxation the exact linear test is $Az=\mathbf1$ for the unoriented binary incidence matrix. Row relations are constant on components. For distinct vertex rows this is precisely J's second test with $w_v$ the incidence rows, W their span, $b_v=1$ and $q=0$. Repeated identical rows on isolated edge components can first be merged. The one-hot obstruction is nonlinear in these data. It is not J's group cohomology class. The flower in [Information](Information.md) passes the linear test and fails reuse.

The [common transport of 09](../09/Global.md) assigned one output per row against every partner. Here the analogous common-choice quantifier becomes an exact construction by the selector equation and a T-join. A common two-slot majorant for a nonnegative permanent does not supply a binary frame. The weighted bipartite specialization next explains precisely where the permanent result applies.

**Classical inputs.** W. T. Tutte, *The factorization of linear graphs* (1947). J. Edmonds, *Maximum matching and a polyhedron with 0,1-vertices* (1965). J. Edmonds and E. L. Johnson, *Matching, Euler tours and the Chinese postman* (1973). The matching algorithms and polyhedra are prior mathematics. The deductions concern the displayed cubic menu, its realization by positive lists and the price-preserving maps.
