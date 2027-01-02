# The Three Unmarked Sites Theorem

**In the split exterior case with exactly three unmarked sites, every finite-dimensional solution has a replacement in no greater dimension with a signed exterior factor.** The construction derives the required flip compatibility or directly builds a Pauli solution. The previous [signed-factor implication with heavies](prior/prior/Split.md) then gives equality of minimum unitary and Pauli dimensions. The unrestricted eight-row question outside the proved regimes remains open.

This is a written research proof with finite certificates and selected Lean lemmas, pending independent review. The closure argument does not start with flip compatibility in the given representation. The stronger representation claim is false.

[Interactive atlas](index.html) · [Vector poster](preview.svg) · [Proof audit](Audit.md) · [Lean](Probe.lean) · [Axiom ledger](Probe.log) · [Checksums](SHA256SUMS)

![Witness edges for each of four three-site orbits](overview.png)

## Scope and proof order

The inputs are eight signed binary equations. Each variable is a Hermitian involution on a common nonzero finite-dimensional complex space. Variables in one equation commute pairwise and multiply to the specified sign. Repetitions of values and identity operators are allowed. Five core rows have even column incidences and odd total sign parity. Extra rows a and b each have a private variable. Row c has no private variable. Both ac and bc exterior products occur. All weight-four columns and arbitrary splits of the ten edge classes are allowed. An unmarked site is a core edge class with at least one variable in none of a,b,c. This is an incidence property, independent of assigned values.

A flip of a site tag means conjugation by the total of any disjoint core edge. A signed exchange means XY=±YX with a scalar sign. The target permits changing the assignment and lowering the dimension. No claim of unitary equivalence or statistical preservation is made.

1. [Transport](Transport.md) defines the model and proves that a neighbor with homogeneous aggregates can normalize another active site. At a leaf one involution is retained instead of prematurely selecting its sign.
2. [Start](Start.md) derives the first normalized site or gives an explicit three-qubit assignment. It includes the exceptional 42 lists where the direct test fails.
3. [Holes](Holes.md) proves the local correction and transfers the signs to the hole flips. The star, path and disconnected placements then satisfy the hypotheses of the [Character Block Theorem](prior/Fourier.md). The projection and sector argument are repeated in the proof.
4. [Triangle](Triangle.md) handles the isolated site. In the branch with two negative exchanges, three translations on the radical give a dimension lower bound. The construction also pays for the last required anticommutation if it cannot be obtained by adjusting either label.
5. [Audit](Audit.md) separates self-review of the earlier conditional theorem from the new work. No independent referee or formal verification of the full operator proof is claimed.

## Verification and replay

| Check | Result |
|---|---|
| [Finite reduction](verify.log) | 120 placements in four orbits, 18 active antichains, 5,092 direct witnesses, 40,736 row tests and 42 exceptional starts |
| [Second implementation](independent.log) | Checks direct compatibility, exhaustion of the 42 failures within the direct test, and every basis vector of each example |
| [Double negative instance](triangle.py) | Five-qubit solution with sign-form rank four and three independent radical translations |
| [Exact operator diagnostic](stress.log) | Four rational blocks, 32 row tests and both orientations |
| [Lean 4.36.0](Probe.log) | 53 new declarations with only the three permitted standard axioms, including 40 row checks and finite geometry on the four representatives |
| [Native engines](native.log) | Checked SHA-256 replay of the Petersen and cycle ranks 6 and 4, and the exact two-input recovery test |
| [Atlas](atlas.log) | Simulated DOM checks of 120 placements, 360 hole selections, 40 products, eight translation spans and two rotation settings |

The [finite certificate](certificate.json) contains direct records (representative, allowed lists, chosen masks, W) and then the 42 exceptional lists. Membership bits a,b,c have weights 1,2,4. Edge order is lexicographic starting at 01. [Atlas data](data.json) uses phase and label pairs (p,m) for iᵖ times X-before-Z words with interleaved X,Z bits. The example identifier 119 denotes the additional triangle branch, not an incidence mask. The 5,134 list instances are reduced choices, not an enumeration of quantum solutions.

For the five-qubit instance, start with the standard pentagram. Append Z₄ to 34 and put Z₄ on the two unmarked heavies missing vertices 3 and 4. The cycle sites ending in 3 carry a and those ending in 4 carry b. On 01 put Z₅ on c and its complement on the empty tag. Sites 02 and 12 use their empty tags only. Put Z₄X₅ on a at 34, and P₃₄⁰X₅ on b, where P₃₄⁰ is the original three-qubit total. Use V=X₄ and W=X₄Z₅. Both anticommute with the new total at 34. The 32-dimensional count applies to this signed exchange record. The bare equations allow different choices and have an eight-dimensional solution by setting the heavies and G to identity, putting 34 wholly on a, and taking W=V=I.

Run **bash replay.sh** from this folder with the read-only shared cache and installed native suites. Add **--prior** to replay the nested fixtures in the local copy. The copied launcher's relative path initially failed at the extra directory depth. [resume.sh](resume.sh) supplies the correct suite path without editing any prior file. All 321 original checksums passed after resumption and in the frozen sibling. [integrity.py](integrity.py) also checks the live sibling when run in the original workspace. The historical failed checks are preserved under history. The only compilation command is the single-file invocation in [runlean.sh](runlean.sh). No Lake build was run.

The Lean file formalizes selected group implications, a finite witness condition, the last binary sign adjustment, concrete products, compiled action and the two-point recovery calculation. Spectral calculus, sector selection, the reduction from the general operator equations, the radical dimension argument and the exhaustive list certificate remain outside the Lean kernel.

## 1. What the record forced

The signed incidences and existence of a solution force the replacement result under the assumptions above. In each of the 20 star, 10 triangle, 60 path and 30 disconnected placements, every unmarked site has an active neighbor meeting that single unmarked site. Conjugating the c product by this neighbor isolates one flip ratio. The resulting centrality is derived after the operator corrections. Even in the triangle, no signed action on the isolated tag is presumed.

## 2. What it did NOT force

**The Double Unsigned Theorem.** Consider the fixed star placement 01,02,03. Retain all supports, signs, dimension 32 and the ten core totals. The two admissible inputs below use two 16-dimensional blocks each. The target is whether at least one exterior factor passes the complete flip compatibility test in the input. The supplied sensor may additionally read the exact vanishing of one coefficient. No future operations are allowed.

In [stress.py](stress.py) let J=P₀₁ X₄Z₄ and G=RZ₄ at 01. Set R=I or R=(3I+4J)/5. Use G on c and P₀₁G on the empty tag. Put 12,13 on c, and 02,03 on their empty tags. At 04,14 put the totals on a, and at 23,24,34 put them on b, using the unused singleton tag at each site for identity. Take W=G P₁₂ P₁₃ and V=I. For the rotated choice only, interchange a and b and the exterior factors in the second block. For the identity choice repeat the first block. Reset the private products in each block. The two choices of R give two direct sums with the same fixed data.

For the rotated choice G G′=R²=(−7I+24J)/25. W fails to commute with G′ in the first block and V fails in the second. Both fix G. For the identity choice the two blocks are identical Pauli assignments. Hence their scalar exchange signs agree, including on flips. The rotation and block assignment are supplied choices. The rotated input fails the literal representation claim, while the same signed system has a three-qubit replacement by taking G=I and using just the unswapped placement.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres the common record cannot recover the input compatibility flag on these two assignments. Any sufficient refinement has to separate them. One allowed probe returns 1 for a nonzero J coefficient in G G′ on the first block, otherwise 0. Return the complement of this probe. The repaired records have constant targets by the same theorem, so the exact minimum is one bit. This is an exact algebraic readout for two inputs. It has no single-shot measurement interpretation. The native and Lean tables encode the two fixed targets with the common record (7,32,ten labels), and the operator calculation grounds those values.

## 4. Next foundational reduction

Combining this argument with [the previous study](prior/README.md), any strict dimension gap in the split case needs at least four unmarked sites, at least two active crossings and unitary dimension at least sixteen. The disjoint sufficient classes now include 387 of the 1,024 empty-mask patterns. This is not a count of individual systems. The first new test is the four-edge star 01,02,03,04. Its six active sites form three separate crossing pairs. There is no ordinary neighbor touching just one hole, so the single-ratio proof cannot start there. The remaining question is whether simultaneous products of hole flip ratios suffice when the individual ratios cannot be isolated.
