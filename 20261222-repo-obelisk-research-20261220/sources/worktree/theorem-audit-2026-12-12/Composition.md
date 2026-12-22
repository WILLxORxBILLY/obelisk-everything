# What several comparison tables force together

**Result of this pass.** In the delayed Pauli experiment, the independent choices of *which sites participate* control how much memory must remain quantum. In a paired X/Z implementation, the same choices also specify an exact control problem. Even the entire binary span can be identical while the cost to enact its hardest rotation differs. These are written deductions, with finite checks and a second derivation of the rank formula. No priority claim is made.

## 1. What is being preserved

There are t ≥ 1 independent tensor factors. At site i choose one of nᵢ ≥ 1 Hermitian Pauli observables. Its binary commutation matrix Dᵢ records 1 for anticommutation. A mask is a nonempty subset of sites. The permitted masks cover the sites. For each mask **every independent choice of one letter at each selected site** is available, with identity elsewhere. Known signs never cost memory. Repeated labels and identities are allowed when varying realizations.

There is one unknown input state across the sites, possibly entangled. A single fixed channel encodes it before one question is named. The retained system consists of m classical flags and at most d quantum levels per flag. The reader must reproduce the exact binary distribution for every input. No extra correlated resource survives. Later in §4 the same labels will be available as drives on the original system. That is a second task.

## 2. The rank and the part the tables cannot determine

All vector ranks here are over the binary field. Anchor Dᵢ at one letter o and put

    gᵢ(x) = Dᵢ(x,o)
    Kᵢ(x,y) = Dᵢ(x,y) + gᵢ(x) + gᵢ(y)
    2rᵢ = rank Kᵢ
    E = {i such that the all-ones column lies in the column space of Dᵢ}
    C = span of the allowed masks
    h = dimension of C projected onto the coordinates E.

Let U be the binary span of the actual requested Pauli labels. Write 2R for the rank of its commutation pairing and z for the dimension of its radical, the part pairing to zero with all of U. Then

    R = Σ rᵢ + h
    |E| − h ≤ z ≤ Σ(nᵢ − 1) + dim C − 2R.

**Both ends are attained, as is every integer between them**, as local Pauli realizations with the same Dᵢ vary and sufficiently large finite local spaces are permitted. For a fixed implementation z = dim U − 2R. The smallest realization at every site gives the lower endpoint. An unknown commutation table realization can therefore force a range of classical bills even when the coherent minimum is known.

### Proof

Work first with formal independent letters Fᵢ over the binary field and pairing Dᵢ. Let Vᵢ be the even-parity subspace. On the basis of differences with the anchor the restriction has matrix Kᵢ with the zero anchor row and column removed. Write Vᵢ = Sᵢ ⊕ Lᵢ with Sᵢ nondegenerate of dimension 2rᵢ and Lᵢ the radical of the restriction. This follows by splitting off paired planes. Change the odd anchor by a vector of Sᵢ to make it orthogonal to Sᵢ. Call it aᵢ.

The remaining pairing at site i is the functional λᵢ = Dᵢ(aᵢ,−) on Lᵢ. It is nonzero precisely on E. Indeed a vector pairing to 1 against every letter must itself have even parity by alternation, then lies in Lᵢ, with value one against aᵢ. Conversely such an element of Lᵢ pairs to one against every letter. This also proves rank Dᵢ = 2rᵢ + 2[i∈E].

Each site occurs. Varying just its letter in an allowed question produces all its even differences. Consequently the formal request span W is the direct sum of the Vᵢ plus the masked anchors Σ cᵢaᵢ for c∈C. After removing the Sᵢ the only nonzero block pairs L = ⊕Lᵢ with C via (λᵢ). It has rectangular rank h, contributing alternating rank 2h. This proves the formula for R and the upper endpoint for z.

Any realization of Fᵢ has kernel inside rad Dᵢ. Conversely quotienting by any subspace there is realizable. Split the induced form into planes and silent directions, add an independent partner to each silent direction, and use Pauli X,Z coordinates in the resulting symplectic space. Thus projection to actual labels cannot change the pairing rank. It drops the dimension by the dimension of W intersected with the direct sum of the chosen kernels.

For maximal kernels, there are dim Lᵢ − [i∈E] removable even directions at site i, and exactly dim C − h removable masked anchors, those vanishing on E. Subtraction gives z = |E| − h. Growing the local kernels one basis vector at a time lowers z by at most one, proving the interval. ∎

### What was already known

The single-site drop is **known after translation of notation**. It is precisely Seidel switching at the neighbors of the anchor in [Abiad, Butler and Haemers, arXiv 1801.01149v1, Lemma 2.1](https://arxiv.org/pdf/1801.01149v1#page=3). For a single all-sites mask, their [Theorem 5.1, equation (1)](https://arxiv.org/pdf/1801.01149v1#page=5) iterates to rank Σ rank Dᵢ − 2 max(0, |E|−1). Use the XOR matrix in (1) and the Seidel identity. The preceding verbal adjacency description in v1 reverses XOR. For two edgeless factors it would even produce edges, contrary to (1). The printed rank theorem agrees with (1). The two-factor result alone does not determine the sector count or analyze a restricted set of masks.

There is a short check for the [earlier internal closure question](../minimum-recovery/frontier/README.md). Identify identical rows and let N count what remains. The original rows already contain every XOR answer iff N = 2^rank(D), because their span has that size. This dispenses with balance if the entire table is available. The local tests, margins and spectral gaps still answer different questions. An anchored contrast or a set of original rows is not interchangeable with the full raw table.

## 3. Why a classical bit can turn into a qubit

For a fixed implementation the exact criterion is

    m floor(d / 2^R) ≥ 2^z.

This composes the rank calculation with [the local delayed-question proof](../Otherness-Foundations-2036/domains/WhatChargeRemembers.md). In short, z commuting independent central signs have all 2^z joint sectors since all nonidentity Pauli labels are traceless. In each sector the R anticommuting pairs generate a full matrix algebra of size 2^R, with irrelevant multiplicity. Diagonalize one generator per pair and use the partners to translate the joint eigenspaces.

Let Φ be the unital completely positive adjoint of the encoder. Each reader is a Hermitian contraction H with Φ(H)=P the required Pauli. Then I=Φ(H)² ≤ Φ(H²) ≤ I. More explicitly in a Stinespring representation Φ(A)=V*π(A)V, the squared defect of π(H)V−VP vanishes. This intertwining persists on products and linear combinations, so Φ restricts to a surjective homomorphism from the algebra of the readers onto the algebra of the questions. A finite-dimensional matrix algebra with several simple summands has a quotient by discarding summands. Every retained simple summand must therefore occur at least once in the faithful output representation, which acts blockwise within the m flags. Each uses 2^R dimensions in a single flag. This proves necessity. Measure the central sector, discard multiplicities and place the surviving quantum factor in that many orthogonal slots to attain it.

The channel criterion agrees with [Bény, Kempf and Kribs, arXiv 0705.1574v1, Thm 9](https://arxiv.org/pdf/0705.1574v1#page=10), using the full input projector. Their test commutes the correctable algebra with all Kraus products. Here the readers start separately and sharpness supplies the intertwining. [Bluhm, Rauber and Wolf, arXiv 1708.04898v4, Thms 6.1 and 7.1](https://arxiv.org/pdf/1708.04898v4#page=19) bound compression dimensions when classical storage is available. These are **partial or adjacent results only** for the finite-flag question. In particular this argument cannot be repeated for a noisy contraction with Φ(H)² strictly below I.

## 4. Same memory, different execution

Take X and Z at every site. Each local D is one edge, so E is all sites, every rᵢ is zero and both endpoints agree. Now h = rank C. The exact minimum is **h coherent qubits and t−h classical bits** at that coherent minimum. The smallest total dimension is 2^t. In binary labels write a product as X^p Y^b, ignoring the known Hermitian phase. A mask p gives all b supported on p because XY is Z up to phase. The generated space is C × 𝔽₂ᵗ. Its form is p·b′+p′·b.

Install those same products as the data axes in [the assisted model](../composition-cost/README.md#L13). The target is a signed quarter-turn around a nonzero label in the generated space, on the original data. The cost is **2w−1** by the [assisted construction and converse](Gravity.md). Here w has a purely set-theoretic formula.

    w(p,b) = shortest list of installed masks with XOR p and union containing supp b.

Necessity follows by reading both label components. For sufficiency assign each requested Y bit to one occurrence covering that position and set the others to zero. Repeated masks are allowed. Identical full labels appearing twice cancel, so this computes the same minimum as subset length. The worst width W is attained with b all ones, maximized over p∈C. Thus memory uses the linear span, whereas execution uses both XOR and coverage.

**Sharp bounds at fixed t and h.** We have 2 ≤ W ≤ 2h. The all-Y target needs at least two masks. A basis of installed masks covers all sites, so include the basis terms of p once and the remaining ones twice. To attain 2h take just h disjoint blocks partitioning the sites. Each must be used twice for the all-Y target. To attain 2 install all nonempty unions of those blocks. For p other than the full mask take the full set and the complement of p. For full p use one mask. The span is identical in the two constructions.

| Three-site masks, with every X/Z choice | h | Qubits | Classical bits | W | Worst assisted pulses |
|---|---:|---:|---:|---:|---:|
| 111 | 1 | 1 | 2 | 2 | 3 |
| 111, 100 | 2 | 2 | 1 | 3 | 5 |
| 111, 100, 010 | 3 | 3 | 0 | 4 | 7 |
| 100, 010, 001 | 3 | 3 | 0 | 6 | 11 |
| 111, 110, 101, 011 | 3 | 3 | 0 | 2 | 3 |

The last two rows allow exactly the same generated questions, including all three-qubit Paulis. The last row pays for more installed axes. There is no free physical speedup. The assisted model permits a freely chosen auxiliary coupling in each pulse. With only unassisted local data drives the single-site menu could never entangle sites.

## 5. How many masks buy three pulses?

**Exact reduction.** W = 2 iff the full mask is installed and each proper member p of C is the disjoint union of at most two omissions (complements of installed masks). The all-Y target forces two equal full masks. For proper p, two masks that cover all sites omit disjoint sets and their XOR is the union of those omissions. The empty omission is available. Conversely these statements construct every target within width two.

For sufficiently large h the fewest masks among all covering designs of rank h on t ≥ h sites is

    2^floor(h/2) + 2^ceil(h/2) − 1.

**Proof.** Choose h coordinate positions on which C projects bijectively. Project the omissions to them. They stay distinct and include the empty set but exclude the whole set. Every proper subset of the h positions is a disjoint union of at most two of them. Remove the empty set and insert the full set. This is now a 2-generator for every subset, of unchanged size. [Ellis and Sudakov, JCTA 118 (2011), Theorem 4](https://people.math.ethz.ch/~sudakovb/disjoint-unions.pdf#page=2) prove that for sufficiently large h its size is at least the sum of the two powers minus two, with equality only for the canonical balanced partition. Such a family excludes the full set. Strictness adds one. For attainment, partition the t sites into h nonempty blocks and split the blocks into two balanced halves. Take as omissions all unions from either half, counting the empty union once. The masks span the block code since the full mask and each single-block omission occur. ∎

This use of prior art is a **formal corollary not stated** in that paper. The result concerns masks, which can individually carry exponentially many axes. For a prescribed code C the optimum can be higher. For the evaluations of affine functions on the binary space of dimension h−1, every nonempty proper omission has half the sites. Two disjoint such sets fill the whole space. Every proper nonzero member must therefore occur as an omission itself, forcing all 2^h−1 nonzero masks. If C lacks the full word, W = 2 is impossible.

[Binary calculations](compose.py) · [log](compose.log) · [Independent shortest-path search and small generator minima](masks.py) · [log](masks.log). Search for external matches was targeted, with primary texts checked December 12, 2026. The general mask theorem, the interval and the reductions above are written arguments, independent of the finite enumerations.

### Small ranks

| Rank h | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| Fewest masks giving W = 2 | 1 | 3 | 4 | 7 | 11 | 15 |

For h ≥ 2 every singleton must occur as an omission after projection. For the first proper set not yet covered, branch over all its bipartitions including the empty part, adding the two pieces. Every possible completion follows at least one branch. Prune at the current best size. The balanced construction initializes the bound, and every improved witness is checked for coverage and rank. A projected design lifts to t sites by copying coordinates into nonempty blocks. At h = 3 the empty set and the three singletons suffice, one fewer mask than the large-h expression. Rank one uses just the full mask. The general proof makes no claim about an explicit threshold beyond these checks. The direct breadth-first search also compared the formula with actual Pauli-label shortest paths for every covering mask menu through four sites.
