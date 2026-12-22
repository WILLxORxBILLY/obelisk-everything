# The Three-Family Signed Trace Theorem

Let A_1,...,A_n be Hermitian involutions on a nonzero finite-dimensional complex Hilbert space. Suppose every pair has a scalar exchange sign A_i A_j = (-1)^{K_ij} A_j A_i, where K is an alternating binary matrix. This covers any number of families, with three families as a special case. Then the dimension is divisible by 2^{rank(K)/2}, and a representation of that dimension exists.

Proof. Choose a symplectic basis for the quotient of F_2^n by the radical of K. Phase the corresponding ordered products to obtain r pairs of Hermitian involutions X_i,Z_i. They anticommute inside each pair and commute across distinct pairs. A common eigenspace of the commuting Z_i exists. The products of the X_i carry it to 2^r mutually orthogonal common eigenspaces, all of equal dimension. Their direct sum is the full space. Conversely assign the symplectic basis to r-qubit Pauli operators and send the radical to the identity. This realizes all specified exchange signs.

This theorem assumes all exchange signs. It does not derive them from the LCS equations. The unrestricted three-family problem is to show such a construction can match or beat the dimension of every finite-dimensional solution, or find an explicit counterexample.

## A failure of the two-family block argument

The parity corrections for three families are coupled. Let each family have one vertex, and let each of the three inter-family exchanges be free. Requiring zero change of every individual row margin forces the same bit on all three edges. Thus the allowed corrections are only 000 and 111. For a selected word containing the first two vertices, the two-family strategy that asks to toggle only the first-to-second edge cannot preserve all margins. Consequently independently solving bipartite blocks can propose an impossible correction.

This finite sign example is a linear algebra counterexample to a proof technique. It does not claim an LCS representation or a dimension gap.

## Obelisk reduction

The record is the graph of three family vertices with all exchange signs omitted. The admissible inputs are the two even-margin completions 000 and 111. The target is the exchange bit on edge 12. Both inputs have the same record and different targets, so recovery fails by Obelisk.recovery_iff_constant_on_fibres. One binary observation of any one edge attains recovery of the target and of all three exchange bits. Zero observations fail on the exhibited collision, so the exact repair is one bit on this two-input domain.

## The Coupled Margin Theorem

Let G=(V,E) be any finite undirected graph of exchange positions that may be changed. Over F_2, let B be its vertex-edge incidence matrix. A requested change of the vertex margins is a vector d in F_2^V. Then Bx=d is solvable exactly when the sum of d over every connected component is zero. When it is solvable, the solutions form an affine space of dimension |E|-|V|+c, where c is the number of connected components, including isolated vertices.

For necessity, every edge has two ends in the same component. For sufficiency, choose a spanning forest. Repeatedly assign the edge incident to a leaf to meet that leaf's requested parity, remove the leaf and update the demand at its parent. The final demand at each root is zero. The forest has |V|-c edges, and these columns are independent by the same leaf argument. Thus rank B=|V|-c and rank-nullity gives the dimension of the solution space. This result permits arbitrary numbers of families and all coupled exchange corrections simultaneously. If a subset of edges is fixed, delete those edges and update d by their prescribed contributions before applying the same criterion.

For the one-vertex-per-family triangle with no fixed corrections and zero demand, the affine space has dimension one, giving exactly 000 and 111. With any single edge prescribed, the remaining forest has a unique completion.

The theorem concerns signed binary completions. To derive an unrestricted operator dimension bound, one still needs an argument showing that the trace conditions of an arbitrary LCS representation imply the component-parity conditions for every relevant selected word. Three families introduce noncommuting products in that step. The graph theorem by itself supplies no such trace implication.

The graph criterion was checked for all simple graphs on at most five vertices and every possible demand by graphcheck.py. Probe.lean checks the concrete triangle and collision against the guarded recovery theorem. Native engine requests and responses are saved in native/. These checks do not formalize the graph proof or the unrestricted operator step.

## The Three-Block Radical Completion Theorem

Let E be the set of free exchange pairs on a vertex set V, let t in F_2^V select a word, and let b in F_2^V be the change needed in its exchange with every generator. We seek a symmetric zero-diagonal correction Δ supported on E satisfying Δ1=0 and Δt=b. Partition E into E11, E00 and E10 according to whether both, neither, or exactly one endpoint is selected. Then a correction exists exactly when the sum of b on every component of each following graph vanishes. In the first graph use vertex demands b on selected vertices and 0 on the other vertices, in the second use b on unselected vertices and 0 elsewhere, and in the third use b on all vertices. All three graphs have vertex set V, including isolated vertices.

To prove this, write s_v for the sum of correction bits to selected neighbors and u_v for the sum to unselected neighbors. The two equations demand s_v=b_v and u_v=b_v. At a selected vertex the first equation concerns E11 and the second E10. At an unselected vertex the first concerns E10 and the second E00. These are independent edge sets. Apply the Coupled Margin Theorem separately to each. A spanning forest in each block constructs the correction. This criterion applies to any number of original families because it uses the selected-word partition, rather than a partition by family.

coupled.py checks the criterion by comparing it against direct binary elimination for every simple graph on at most five vertices, every selection t and every demand b. The Lean file coupled.lean checks the triangle implication and uniqueness, not the general theorem. The general theorem above is a written proof. This still does not prove that a nonzero operator trace enforces the three component-parity conditions. It therefore does not settle the eight-equation dimension question.
