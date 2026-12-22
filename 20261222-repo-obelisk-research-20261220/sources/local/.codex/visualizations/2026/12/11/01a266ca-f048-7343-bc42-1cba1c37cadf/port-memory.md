# What the boundary has to remember

11 December 2026 · Research derivation and exact finite checks · Obelisk v6 at [a1c9250](https://github.com/WILLxORxBILLY/obelisk-v6/commit/a1c9250173d3c2802179d8e2067b66eeb194b351)

**Two systems can have the same memory cost today, agree on every possible single addition, and disagree after two.** For the family below, comparisons of depth at most two suffice for every future when every pair can be joined. Restrict the allowed joins to a path and the required depth becomes unbounded across sizes.

This is a hand proof with an independent finite check. The existing Lean results are linked below. The extensions here have not been checked in Lean.

## A small experiment

Expose ports a, b, c, d. Keep e private. Every port has a check. Both systems have a connection ab whose flip is unavailable. There is also one connection whose flip is available, ce in the first system and cd in the second. Each addition installs a fresh binary register between two exposed ports and makes its flip available. Parallel connections are allowed. The output is the minimum Hilbert dimension for exact retention of the sharp checks and flips on all inputs.

| Experiment from the original state | First system | Second system |
|---|---:|---:|
| Nothing added | 4 | 4 |
| Add ab | 4 | 4 |
| Add any one of ac, ad, bc, bd, cd | 8 | 8 |
| Add ac, then bd | 16 | 8 |

In the second system, ac joins a to c and therefore to d by available flips. The existing ab already connects b to that group, but only through an unavailable flip. Adding bd makes an existing classical distinction part of a quantum pair. In the first system d was isolated, so the last step requires more room.

The experiment concerns the cost of keeping the declared observables. A cost comparison is a mathematical query. Using it as a laboratory measurement would need an instrument.

## 1. Recovering the chain from separation

[ExteriorField.wired_iff](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/ExteriorField.lean#L159) recognizes the two directions of an excitation. On an unmarked finite set, if the only data are equality and the incidence of every possible pair, every permutation preserves the data. Every unordered pair can be carried to every other. A selection respecting this symmetry must choose all pairs or none.

[SharedPorts.Linked](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/SharedPorts.lean#L121) gives more. Take at least three distinct real projective directions and keep just the yes/no relation. Call a pair adjacent if **no pair from the sample links it**.

**Proof.** In a chart avoiding the sample, write the representatives as (1,x). For a pair u,v the sign tested against r,s is the sign of

    (u−r)(u−s)(v−r)(v−s).

Changing representatives or chart multiplies this product by a positive factor. It is negative exactly when the endpoints alternate. A non-neighbour has sample points on both open arcs, so one from each gives a linking pair. A neighbour has an empty arc. Hence the adjacency rule recovers precisely the cyclic neighbours, up to reversal and starting point.

There is also a uniqueness statement. Require a nonempty set of pairs, invariant under every relabelling preserving this finite separation relation, with no two selected pairs linked. A diagonal and its one-place cyclic shift link, so all diagonals are forbidden. The cyclic shifts act transitively on the remaining pairs. The whole perimeter is forced. These are explicit selection requirements. Arbitrary projective coordinates need not admit cyclic shifts by projective transformations. The symmetry used here is that of the retained relation.

Reserve one sampled direction as a reference **after** taking neighbours and delete its incident edges. What remains is a path. Recomputing neighbours after deletion would close the cycle again. Alternatively mark and remove one gap edge. The separation relation alone cannot pick the mark. The apex A in Primitives has no automatic identification with this marked direction.

The choice to install precisely these connections, the choice of available checks and flips, and the rule assigning observables to them still carry physical content. In particular the no-link requirement could apply to simultaneous permanent wiring while a larger set of interventions is available, or it could constrain interventions too. The distinction changes what can be learned.

## 2. Removing the path and the binary unit from the cost calculation

[IntrinsicBoundaryMemory](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/ObeliskV6/Analysis/Memory/IntrinsicBoundaryMemory.lean#L53) uses rational ports (1,j), the consecutive pair j,j+1 and a binary incidence matrix. [PairingIsing](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Readings/Pairing/PairingIsing.lean#L5) supplies the extra operator reading. Here is a generalization of that memory calculation. It does not extend the Ising braid identities to other alphabets.

Take any finite network with one independent register per edge. A register takes values in a nontrivial finite abelian group H of size b. Choose an orientation for subtraction. Reversal just relabels that register by negation. The available checks report the signed sum of incident labels at each checked vertex. On each active edge all translations of its label are available as operators. Require the generated sharp observable algebra, including the spectral projections of translations. Changing only classical transition probabilities would be a different contract.

Call the whole configuration group X, its active translation subgroup U, and the check homomorphism B. Write Y = B(X), R = B(U) and K = ker(B restricted to U). The argument also works for any finite abelian X, subgroup U, and homomorphism B.

**The algebra has |Y/R| · |K| simple blocks, each of matrix size |R|. The minimum dimension is**

    D = |Y/R| · |U|.

To see this, write translations after projection onto an individual check value y. These operators indexed by (y,u) are independent because their matrix entries lie on disjoint supports. Translation moves y to y+B(u), so the orbits are precisely the cosets of R. In each orbit choose translations from one base value to all the others. Each arrow then factors uniquely into the inverse source translation, a stabilizer element in K, and the target translation. Composition is matrix-unit multiplication with coefficients in the group algebra of K. Fourier decomposition gives one scalar summand per character of K. All occur because the translations act freely on configurations. Thus even the central labels are accounted for.

For faithful representation one copy of each block is necessary and sufficient. For exact physical encoding of all sharp tests the same lower bound follows because a recovered projection forces Kraus intertwining. Products then intertwine. Applying the lifted matrix units to nonzero encoded block vectors gives independent carrier vectors across and within blocks. Retaining the block label and its matrix state while tracing out multiplicities attains the bound. See the [physical memory argument](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/ObeliskV6/Analysis/Information/QuantumMemoryCutCoherence.lean#L10). Restricted preparations, approximate recovery and fixed parity sectors require separate analysis.

For the graph, identify every unchecked vertex with one auxiliary ground vertex. Include that vertex even when isolated. Form two partitions of the resulting vertices.

- P groups vertices connected by active edges.
- Q groups vertices connected by all installed edges.

P refines Q. Write f for the active edge count, v for the grounded vertex count, and p and q for the respective numbers of blocks. In one component every incidence output sums to zero if the ground coordinate is restored. Conversely, removing leaves of a spanning tree realizes every assignment with zero sum, including for groups with torsion. The ground coordinate is determined by the others. Consequently

    |R| = b^(v−p)      |Y| = b^(v−q)      D = b^(f+p−q).

For binary registers the quantum count is v−p and the classical count is f+p−q−(v−p). This recovers the [anchoring transition](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/ObeliskV6/Analysis/Memory/IntrinsicBoundaryMemory.lean#L973). With every flip active, P = Q. Grounding both ends of a path produces a cycle. Restoring one endpoint check removes the cycle, turning one classical bit into one quantum bit while D stays fixed. The group version replaces the bit by a label in H.

## 3. The smallest state for predicting growth

Fix the exposed terminals, available checks and old flip permissions. Allow new active edges between distinct exposed terminals, including parallel copies. Observe only whether D increases. Restrict P and Q to the terminals **after** computing connectivity through every private vertex and the ground. For a new pair x,y, merge its blocks in both partitions.

| Before joining x,y | What happens to D |
|---|---|
| Already together in P | Multiplies by b |
| Together in Q but apart in P | Stays fixed |
| Apart even in Q | Multiplies by b |

Each addition increments f and lowers each component count by one exactly when that pair was separate. This proves the table and the update rule. An equivalent rule for a fresh group of translations is that growth vanishes when all its new translations give distinct check changes modulo R, and those changes already lie in Y. In the graph each relevant image is either trivial or a full copy of H.

**Exact quotient.** For all-pair additions, two systems give identical growth answers for every finite word precisely when their terminal partition pairs coincide, or both have P = Q on the terminals. In the latter case every addition grows and equality persists. To predict the actual dimensions for a common b, retain the initial D as well. This quotient predicts cost changes. Simulating the observables themselves requires the richer algebra above.

**Proof of necessity.** Draw an auxiliary edge for each pair that keeps D fixed in the first step. Within a Q-block split by P, this gives a complete multipartite graph with P-blocks as parts. Each such Q-block is a connected component with an edge. Nonadjacency within it recovers the parts. The only ambiguity is among isolated terminals, where entire Q-blocks are unsplit.

If there is no edge, P = Q on the terminals. Otherwise choose one fixed-cost pair a,b. For any two distinct isolated terminals x,y, try ax and then by from the original system. The second cost stays fixed exactly when x and y belonged to the same unsplit block. Indeed ax brings the block of x into the full component of b while keeping it apart from b in the active partition. This determines every missing equivalence. Equal answers for all words of length at most two therefore imply equal answers forever. These are counterfactual comparisons from a common starting state. They can require many separate trials. The opening example proves depth two is sharp.

**Restricted interventions.** Permit only the k consecutive edges of a path from a to b, k at least two. Initially install one inactive edge, ab in one system and ae to a private vertex in the other. Check all vertices. For a set S of permitted additions the two costs are

    D₁ = b₀^(|S| + 1 − indicator[the entire path is present])
    D₂ = b₀^(|S| + 1),

where b₀ denotes the alphabet size. Repeated fresh copies count in |S| but do not help complete a missing link. The idle connection adds an independent check direction exactly while its endpoints remain separate in the active graph. Every shorter experiment agrees. The first difference can occur at any prescribed depth. This is why the permitted interactions matter even with identical initial costs.

## 4. Checks and provenance

Run `python3 check_ports.py` with the Python standard library. The checker refines the full transition system by successive observable answers until stable, then compares it with the claimed quotient. It also directly enumerates check images without using the partition formula.

| Terminals | Nested pairs | Single-step classes | All-future classes |
|---:|---:|---:|---:|
| 3 | 12 | 8 | 8 |
| 4 | 60 | 40 | 46 |
| 5 | 358 | 227 | 307 |
| 6 | 2,471 | 1,484 | 2,269 |
| 7 | 19,302 | 11,104 | 18,426 |

All 71,928 direct additions agreed, covering every absent/inactive/active assignment and every check mask on four binary vertices and on three vertices modulo 3, 4 and 6. The script also checks the path obstruction through length 12 and the bracket construction on rescaled samples of sizes 3 through 32. These finite checks support the hand proof.

The research question came from the [early discussion of simplification](</Users/will/Developer/turn-master-1/history/history/CODEX_SHARES/crypt/record/turns/turn_011.md>), the [distinction between address and coupling](/Users/will/Developer/turn-master-1/FRONTIER.md), the [wiring overlap calculation](/Users/will/Developer/turn-master-1/history/GENERALIZING_OBELISK/record/turns/turn_012.md), the [composition audit](/Users/will/Developer/turn-master-1/history/AUDIT_GEOMETRY_COMP_BRANCH/reading/chronology.md) and the [question about permitted interactions](/Users/will/Developer/turn-master-1/history/LITERATURE_SCAN_OBELISK/record/turns/turn_009.md). The current [Moore simulation theorem](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Readings/Dynamics/InterfaceComposition.lean#L12) supplies a general sufficiency framework. The necessity argument here uses the specific extension experiment.

The remaining physical choice is testable in the model. Can a permitted history join arbitrary exposed directions, or only neighbours selected by separation? The same cost law makes opposite predictions about the existence of a uniform depth bound. Neither permission follows from the two fields alone.
