# How the wiring graph changes the operator count

[Two contacts](Report.md) · [Graph calculation](native/graphs.py)

This is the same single-rail square placed on each edge of a simple undirected graph with an arbitrary fixed endpoint ordering per edge. Each vertex holds a current four-state label. A selected edge acts directly on its two endpoint records, using the same seam bit. This is a chosen contact graph. Nonadjacent contacts here are direct operations, not routed braid words. No embedding is assigned.

Let u be the vector of surface bits and h the vector of second rails. Edge e=ij has incidence vector dₑ and activation Aₑ=uᵢ+uⱼ. The update adds Aₑ dₑ to h and hⱼ(1+hᵢ) to the seam. All calculations are binary.

### A rank formula for any graph

For m edges the subgroup of visible translations has order 2^m. Its matrices are sums of dₑ dₑᵀ. Each edge uniquely occupies its own off-diagonal position. The remaining kernel consists of seam toggles by functions on u,h. A spanning set follows by commuting generators past each other and collecting squares.

1. Squares have function Aₑ(hᵢ+hⱼ).
2. Each wedge (ij,jk) gives a commutator with function Aⱼₖ hᵢ + Aᵢⱼ hₖ plus a linear function of u fixed by the order of the endpoints. Disjoint edges commute.
3. Commuting an edge g with that wedge adds A_g times the sum of Aⱼₖ if g contains i and Aᵢⱼ if g contains k. These functions depend only on u and are central. Commuting an adjacent generator with a square also gives a central product Aₑ A_g, already present in step 3.

The span is normal by the translation formulas. The quotient by the span is elementary abelian, and visible translations distinguish all exponent parities. Thus the exact base-two logarithm of the group order is **m plus the binary rank of these seam functions**. This reduces the calculation to degree-two functions independent of word length.

### All trees

The edge variables Aₑ on a tree are independent by propagation from a root. The bilinear parts of wedges are independent even modulo the squares. Each wedge has a term hᵢ uₖ for a unique pair at distance two. No square has it and there is just one path between the two endpoints. The squares are themselves independent by their edge terms. The central functions are precisely the distinct products Aₑ A_g for edges at distance one or two in the line graph. Adjacent edges arise by repeating either edge of the wedge. For edges two steps apart, use the connecting edge in a wedge and the other outside edge for the final commutator. No other product survives. Binary square-free monomials of independent edge variables are independent.

Write w for the number of adjacent pairs of edges, and z for the number of pairs at distance two in the line graph. The answer in bits is

    2m + 2w + z.

A path with m≥2 yields 5m−4 bits. A star yields m(m+1) bits. Paths and stars first separate at three edges. On a path of four vertices the outer links can both be active while the middle link is inactive. Commuting an outer contact with the commutator of the other two reads the product of the outer activations. The middle contact can still write the seam even when its visible labels do not move.

### Complete graphs

Let N=binom(n,2), n≥3. The squares span all symmetric matrices with zero row sums in the bilinear part hᵀMu, by their unique off-diagonal entries. Each wedge matrix has zero row sums. Its antisymmetric part M+Mᵀ is the sum of the two undirected edge coordinates of that wedge. Those vectors span the even subspace of edge coordinates since the line graph is connected. Thus the total bilinear rank is N+(N−1).

For the remaining central signs choose independent relative variables aᵢ=uᵢ+u₁ for i>1. The adjacent products give every aᵢaⱼ and also aᵢ(aᵢ+aⱼ), hence every individual aᵢ. This spans all relative functions of degree at most two without constant, of dimension N, including any linear remainder left by the wedges. The total cost is **4N−1 bits**.

| Number of vertices | Path bits | Star bits | Complete graph bits |
|---:|---:|---:|---:|
| 3 | 6 | 6 | 11 |
| 4 | 11 | 12 | 23 |
| 5 | 16 | 20 | 39 |

These are reusable transformation counts in bits. They do not measure the instantaneous memory of a single known input. The proof uses all admissible vertex labels. Fixing a single surface pattern can identify many of these functions.
