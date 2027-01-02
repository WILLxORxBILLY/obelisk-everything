# How to attain the pooled threshold with clean real gates

[Visibility bound and counting proof](distance/POOL.md) · [Paired gates](READER.md) · [Independent exhaustive construction](pool.py) · [Data](data/pool.json)

Take the Core XI sharp pair at θ=0,π/8. Supply m independent encoded preparations at n odd terminals, with phase groups of sizes d₁,…,dₛ. Allow joint neutral work and protected comparisons between any two cells, exchanges **only within a phase group**. The group is fixed throughout acquisition. Each copy here means an entire n-terminal preparation. In particular a common phase does not make coherent transport physically free.

**Theorem.** There is a finite real circuit with an inconclusive outcome, no wrong conclusive answer and all auxiliary coherent storage returned, apart from its answer registers. In a labelled charge fibre write a,b for the two class sizes below. Its conclusive probability is

    g = E [2 min(a,b)/(a+b)].

It attains the unrestricted invariant four-copy gap. For any fixed target conclusive probability strictly between 0 and 1 it attains the optimal pooling threshold to additive O(s) copies, uniformly over groupings. The threshold is

    (s/2)(L+log₂ L)+O(s),    L=log₂(s (Π dᵢ)^(1/s)).

The expectation is weighted by the number of paths in a fibre. Outside this binary orbit no unambiguous decision is claimed. At larger m an unrestricted minimum-error test may give a larger gap. The construction avoids an assumed arbitrary joint spectral projection.

## The paths and their cheapest exact comparison

Use the [sector reduction](distance/POOL.md). In the active plane choose the J eigenvectors conjugate to each other and exchanged by A. Spectator sectors stay fixed. Label cells by tᵢⱼ=±1 in that calculation, let bⱼ be column product, σᵢⱼ=tᵢⱼ bⱼ, and w count negative bⱼ. Odd n gives a bijection from arrays to oriented columns σ and path bits b. The angle occupies only the phase exp(±i α w), α=2θ. Sort by σ and group totals y. Within any such fibre, differences of w are divisible by four. Hence at the two hypotheses the normalized amplitudes are respectively constant and constant times the sign (−1)^((w−w_min)/4). This partitions the fibre into classes of sizes a,b, with either size allowed to be zero.

Pair distinct-class paths injectively until the smaller class is exhausted. Fix the remainder. Measure whether the path is matched, without reading which path. If matched, measure the exchange involution. Equal phases give +1 with certainty and opposite phases give −1 with certainty. Each matched pair contributes two paths of identical weight. This proves the formula. Moreover in each fibre the two rays have absolute overlap |a−b|/(a+b). In an equal-prior zero-error test only the inconclusive effect contributes to their inner product. Cauchy–Schwarz bounds this modulus by the arithmetic mean of the two rejection probabilities. Thus this circuit actually maximizes **unambiguous** success even among unrestricted invariant effects. Equal-prior optimization splits over fibres since both states are block diagonal with the same weights.

For minimum error the fibre distance is 2√(ab)/(a+b). Averaging gives D as in the visibility theorem. Thus

    1−√(1−D²) ≤ g ≤ D

by convexity of the left side. At four copies the only differing paths are the two full complements, with no third path in their fibre by the weight congruence. Hence g=D. At larger m the displayed inequalities and the two sides of the visibility threshold for any fixed target imply exactly the claimed threshold. For independent phases and large n it changes the cost of constant advantage from exponential in n for repeated separated quartets to order n log n pooled preparations. With a common phase it changes order √n to order log n. These are preparation counts under different retention contracts.

## Construction without measuring an orientation

A complex path label is a proof coordinate, so arbitrary conditional logic on an absolute sign is forbidden. The pairing must commute with simultaneous complement.

* If y is nonzero, orient it with its first nonzero component positive. Match equal lexicographic ranks between the two classes up to the lesser count. Use the complementary rule for −y.
* At y=0 complement fixes the fibre and changes w to m−w. The sign change is constant since all w are equal modulo four. If complement exchanges classes, pair every path to its complement. Otherwise match ranks among representatives with first path bit positive and extend the rule to their complements. This saturates the same smaller count.

On a matched path pair t,u, find in each group the changed plus cells and changed minus cells of t. There are equally many. Pair them in increasing order on each side and forget the direction of each swap. The resulting disjoint list is identical on t,u and on their complements. Unmatched paths have empty list.

1. Coherently compute nm−1 relative signs with the [paired −JᵢJⱼ comparison](READER.md) on a star of cells. These determine t up to global sign. A neutral circuit may use either representative. Compute the undirected swap mask and match bit by reversible logic. Erase temporary logic and reverse the comparisons, leaving just mask and bit. The bit alone may be measured.
2. Swap the active planes indicated by the mask, conditioned also on the Hadamard test address. The [spectator correction](READER.md) is essential. Swapping whole registers would generally change the K sector tuple. Use CCX to form and unform each extra conjunction.
3. Recompute the mask by XOR into its register and reverse scratch. The mask vanishes even on a superposition because both endpoints have the identical list. The match bit is a legitimate output. A final H and read on the test address give the exchange sign. No which-path label survives. All D blocks use the same protected involution and return it pair by pair. Gates and disjoint swaps are real and respect their phase groups.

This implements the test on the full active basis. The Hadamard test is a two-projector measurement here because the real permutation squares to identity. Coherently retaining a rank, or sorting the data themselves without erasing the sort permutation, would invalidate the interference argument.

## Uniform complexity

Put N=nm, R=Σ_g binom(md_g,2). The list can be held as R neutral bits. The construction as written uses four traversals of a star (4(N−1) relative tests), R controlled active exchanges, 2R additional CCX and the final address preparation and read, plus rank logic. See the gate table for expansion at fixed rank. Circuit slots count controls that happen to be off. The shared Q and communication across groups are charged assumptions even when s=n. This pooled realization does not assert spatial locality. The [independent-phase quartet](CROSSED.md) does have a local implementation with classical communication.

For a given oriented array one can scan all 2^m paths to count and rank and scan again to unrank. Implement each candidate test by compute, controlled counter increment, uncompute. The inverse scan need only XOR the unique rank match into a separate word, with a counter for earlier qualifying paths. Counts fit in m+1 bits. A fixed number of such passes and their reversals cost O(2^m poly(N)) neutral gates and polynomial work space. Alternatively fill a suffix table for each suffix, attainable group sum and weight residue modulo eight. Initialize the empty suffix at zero. For the next column add the counts translated by its two signed group vectors and by residues 0 and 1 respectively. The table has at most 8(m+1)Π_g(2md_g+1) entries. Lexicographic rank and unrank then use counts of the two possible next-bit subtrees, including the first-bit restriction at y=0. Reversible evaluation can retain the table and uncompute it. Even serial scans for indexed lookups cost polynomial time and space for fixed s. No polynomial bound uniform in s is inferred.

[Replay](logs/pool.log) enumerates every path for n=3, m=1,…,6 at all three groupings, checks the complement law, both directions of every swap mask and the exact unrestricted radicals against independent generating-function counts. The general compilation is a written construction. The code executes a finite permutation audit and the native gate basis, not a simulation of a physical source.
