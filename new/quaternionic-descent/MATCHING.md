# Ten cancellation cases and one oriented matching determine a flat state

**Result.** Choose any current minimum nonzero ten-case chart of the original plus-type bank. On the pure flat locus of [FLAT](FLAT.md), every assignment of signs on its ten dual singular grades occurs. Exactly 60 rays give those signs. The remaining degree of freedom is a bijection between the two five-sets with one prescribed parity. It has a closed inverse on the real amplitude space. The two quaternionic cells and their relative matching therefore come from one case record and a precisely priced repair.

This uses exact expectation signs on repeatable preparations, with the flat promise. A single binary shot need not give the sign of its mean. Count one additional specified symmetric grade per query and allow the ten initial signs to determine the menu. Both fixed optima even admit a single panel common to all 1,024 sign assignments. The price of installing, moving and measuring an entire panel is a different problem.

| Legal additional grades | Minimum fixed | Minimum adaptive worst case | Minimum uniform mean |
|---|---:|---:|---:|
| 25 products of local singulars | 12 | 9 | 403/60 |
| 100 hidden grades | 8 | 7 | 358/60 |
| Either kind | 8 | 7 | 358/60 |

**The exact counts hold even if all previous choices and responses are retained.** Uniform means condition on the ten given signs. The entropy still missing is log₂ 60 bits. The price gap measures the restriction to actual grade queries.

## 1. Starting at cancellation

Use [Core Concordance I](https://github.com/WILLxORxBILLY/obelisk-everything/blob/681f3ed65bdbcc76e13b7feb3bdf0167d4bd2e4e/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md) and [the moving atlas](https://github.com/WILLxORxBILLY/obelisk-everything/blob/681f3ed65bdbcc76e13b7feb3bdf0167d4bd2e4e/new/joint-acquisition-frontier/core-concordance-v1/MOVING-ATLAS-THEOREM.md). Their ten cases are constructive inputs, not recovered historical observations. [Rust replay](CONCORDANCE.md) starts from the actual columns in those programs. For a read g write c(g) for its ten answers. Each cancels. Failure of cancellation after change gives B(g,h)=c(g)·c(h). With the ordered word convention, q(g)=|c(g)|/2 modulo two. Both laws agree with the eight input profiles and the produced bank.

The rank-eight even code has dual {0,481,542,1023}. Thus it consists exactly of even supports on two disjoint blocks of five. Identifying each case with its unique comparison grade gives the following order, retained for every numerical sign below.

    L = 37,38,33,6,36                  R = 231,9,18,115,143.

They are precisely the nonzero singulars in the two cells. Within each block any four are independent, all five sum to zero, and distinct axes anticommute. Across blocks they commute. Their ordered volumes are −I and +I, by the original η, not by a parity convention. The same mathematics holds on the moving chart by transporting the signed operators and adjusting the volume signs for ordering.

## 2. Exact inverse

Write α_i, β_j for the ten expectation signs on J_{L_i}, J_{R_j}. Set E_i=α_i J_{L_i}. Choose a permutation π of five positions and put F_i=β_{π(i)} J_{R_{π(i)}}. Require

    sgn(π) = − (∏ α_i)(∏ β_j).

The sign here is the ordinary alternating character of a permutation. This equation means precisely that the product of the five D_i=E_i F_i is +I. It has no physical parity content. The D_i are commuting involutions. Their grades have just the one relation, so the first four joint plus projectors have product of trace one. Take a unit vector ω on that real line. Then F_i ω=E_i ω. Define

    Z=Σ E_i,                  ψ=(I+Z)ω/√6.

This is a normalized **real** representative up to global sign. Indeed Z²=5I and ω has zero mean on nonconstant grades of either cell. To see the latter, expand the joint projector as the average of its sixteen stabilizers. No nonidentity product has either component zero. The inverse filter is √6(Z−I)/4. Neither filter is asserted to be a deterministic unitary. The undressed line is the diagonal stabilizer construction of [Core Concordance III](https://github.com/WILLxORxBILLY/obelisk-everything/blob/681f3ed65bdbcc76e13b7feb3bdf0167d4bd2e4e/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md). The dressing and the acquisition problem concern a different, flat state.

For a left word U and right word V, replace the F letters of V by E in **reverse** order to form V'. Commuting the factors past each other gives Vω=V'ω. With τ the normalized real trace on the left algebra,

    ⟨ψ, U V ψ⟩ = τ((I+Z) U (I+Z) V') / 6.

Both single expectations are +1/3 in the reoriented axes. Indeed (I+Z)²=6I+2Z. For U=E_i use Z E_i Z=2Z−5E_i. Thus

    3 α_i β_j ⟨J_{L_i} J_{R_j}⟩ = 1−2 [π(i)=j].

In a raw grade reading include the section sign (−1)^η(L_i,R_j). The 25 corrected product readings contain **exactly one negative in each row and column**.

For completeness all 100 hidden coordinates are flat too. Put U=E_i E_j with i≠j, A=E_i+E_j and C=Z−A. Then

    (I+Z) U (I+Z) = 2U + 2UC + 2UCA.

A anticommutes with U and C commutes with it. The constant, three C terms and six CA terms give ten distinct bivectors up to sign. The grade-three terms are bivectors by the scalar volume of the five axes. They give the three disjoint pairs. The six remaining terms give every pair sharing one index. Each has coefficient ±2, so pairing with a reversed right bivector gives ±1/3. This proves flatness directly, including the coordinates absent from product tomography.

The ten signs distinguish the 1,024 choices. The corrected matrix distinguishes the 60 matchings of each. Together these exhaust the independent [classification](FLAT.md). Equivalently the twenty internal actors alone act transitively. Each quarter turn transposes two axes with one sign change, generating all signed permutations of determinant +1 within each cell. They move the singles arbitrarily and the residual even permutations act transitively on admissible matchings. This also explains why all ten-sign fibers have the same prices, preserving the two query types up to known signs.

## 3. Sharp prices

On product readings the question is exactly “is π(i)=j?” Three whole rows with one column omitted suffice. Infer those images and then use parity for the last two. Adaptive search along one row at a time needs at most 4+3+2. With n choices left the last candidate costs no test after n−1 failures. For a uniform oriented permutation the next image is uniform until two choices remain. The mean is Σ_{n=3}^5 (n−1)(n+2)/(2n)=403/60.

[chart_price.cpp](chart_price.cpp) proves the lower bounds. Encode a matching as a 25-bit permutation matrix. For each of the two parities mark every XOR of two different allowed matrices. A fixed panel fails iff its unmeasured complement contains a marked set. Propagate marks to all supersets by considering each of the 25 bits once. Among all 2²⁵ masks the least measured weight is 12 with 2,500 minimizers even for a single prescribed parity. For adaptivity represent the remaining 60 candidates by a bit mask. For every separating query compute both children. Minimum worst depth is one plus the minimum over queries of the larger child depth. Minimum total path length is the set size plus the minimum of the sum of the two child totals. Singletons have zero cost. This exact recursion visits 2,324,781 nonsingleton states. Reordering one column exchanges the two parity problems.

For hidden grades work in the all-positive ten-sign fiber. Use [matching.py](matching.py) to construct the 60 columns of states directly by §2, with integer vectors before normalization. A fixed separating panel is

    24,25,26,65,66,70,186,210.

This panel works **unchanged for all ten-sign assignments**. The replay verifies the four representatives with negative sets ∅, {L₀}, {R₀}, {L₀,R₀}. Every other assignment differs from one of these by an even number of signs within each cell. These are exactly the 256 characters B(t,−) on the two simplexes. They change each query by a known constant sign, preserving separation. As a negative control the panel obtained by replacing 210 with 67 distinguishes 60 cases in the all-positive fiber but only 54 when just R₀ is negative.

A seven-test fixed panel would need a hidden grade by the product bound. Independent even permutations of the two blocks are transitive on the hidden edge pairs, so include 24 first. [panel.cpp](panel.cpp) tries every increasing continuation from the other 124 columns. Keep only nonsingleton classes of candidates with equal answers, discarding a branch only if a class exceeds the capacity of the remaining bits. At two bits left, both columns must individually leave classes of size at most two, and the second must split every surviving pair of the first. No panel passes. The same argument rules out smaller padded panels.

Every hidden test splits 30/30. The absolute deviation from 30 in the Hamming distance between any two distinct hidden tests is at least **four** by the exact table. Hence after a first hidden test, any other hidden test divides either 30-set with a larger side of at least 17. A product test has a minority of only 12 globally. It cannot split that 30-set more evenly, and as first test it leaves 48 on one side. Six adaptive questions therefore fail. Choosing the most balanced hidden split at each node, breaking ties by mask, attains depth seven with leaf counts 6,50,4 at depths 5,6,7.

For the mean, a full binary tree for 60 equally likely messages has total depth at least 356 by Kraft. More precisely, at a leaf of depth l the excess over the linear bound is l−7+2^(6−l), nonnegative for integer l and at least 1/2 for l≥7. Sum and use Kraft. With a hidden root each child has a grandchild of size at least 17 with 16 available slots at depth six. At least two leaves below each such grandchild have depth ≥7. With a product root the size-48 child already overfills 32 slots by sixteen. Thus total depth is at least **358**, attained by the displayed histogram. Randomizing exact strategies does not decrease these minima.

## 4. Simultaneous moving memory

Track the current **unordered chart** and the flat sign state after an arbitrary common word. The joint orbit from any valid launch is all

    12,096 × 61,440 = 743,178,240 positions, requiring 30 binary bits.

The eight original letters reach all charts by the native BFS. At each chart the internal actors fix it as a set and reach every ray by §2. They are produced actors, and even without addressing the expanded roster their rotations are words in the eight by conjugating on production hits and using positive powers for inverses. The chart is requested exactly. Within one chart the panel repair separates every ray. Hence all positions must be distinguished for exact deterministic future replies. An explicit pair index suffices. Exact readable quantum programs need that many orthogonal supports under this variable-label contract. A real amplitude used for interference does not supply such a readable program.

If only the ten single signs are ever requested **and the chart co-moves**, those ten signs transport by the signed case permutation alone. This smaller quotient has exactly 12,096·1,024 positions. Adding even a single freely selected cross query at stop restores the full distinction, since a different permutation has a disagreeing entry. No new 256 factor was charged for a separately requested adjoint history. Likewise the entropy log₂60 is conditional on a uniform frame launch, not an assumption of independence of reader noise. The chart, signed history, Dickson component, matching parity and central spin sign are distinct data.
