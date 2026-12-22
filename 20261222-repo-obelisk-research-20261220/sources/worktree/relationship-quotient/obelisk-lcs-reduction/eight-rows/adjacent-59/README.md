# The Split Exterior Theorem

For the eight-equation binary LCS with a five-row odd dependency, private variables in a and b, no private c, and both exterior types ac and bc, **every finite-dimensional solution admits a signed tensor Pauli solution in no greater dimension**. In particular the minima agree. This includes the requested adjacent centers and the isolated site in mask 59. It is a written research proof with computational checks and earlier written dependencies, pending independent review.

[Adjacent centers](Proof.md) · [Remaining stars](Stars.md) · [Rotatable atlas](index.html) · [Vector poster](preview.svg) · [Lean checks](Probe.lean) · [Axiom ledger](Probe.log) · [SHA-256](SHA256SUMS)

![The adjacent center calculation, correction schedule, placement count and three memory sizes](overview.png)

## Verification boundary

* [Route queries](queries) matched binary sign, recovery and calibrated power material. The latter uses other systems of tests. No registered solution to this adjacent-center question was found. The [copied fixture replay](prior.log) and [original copy check](prior.original) passed. The parent and replay copy each passed 624 manifest checks. The earlier disconnected-pair record allowed independent choices at its two pairs. Here a central site sees two active neighbors, so its masks cannot be chosen twice.
* [First implementation](verify.py) checks all nine schedule branches, active ranks, 107 direct center constructions and 257 minimal star records with 2,056 signed row checks. [Independent implementation](independent.py) rebuilds coverage, checks the schedules by removing one hole at a time, tries all 891 two-choice lists on the five components and reconstructs the sign and rank tests for the full star ledger. There are three uniform odd-cycle failures, excluded by the operator argument. Both are local implementations. Neither is an external referee. See [first log](verify.log) and [second log](independent.log).
* [Lean 4.36.0](Probe.log) checks 51 declarations including the blocked-tag cancellation, ratio and odd-cycle identities, the anticommuting companions, the last sign conflict, schedule bit tests, coverage arithmetic, three recovery lemmas, compiled action and 32 concrete signed rows. The audit permits only propext, Classical.choice and Quot.sound. Concrete evaluations use decide +kernel. The general sector and transport arguments, the Block Saturation bound, bridge to the encoding and orbit enumeration remain outside Lean.
* [Checked core request](native/retention.checked) and [suite outputs](native.log) give comparison ranks 6,4,6,6,8,10 for the ten totals, active totals and four diagnostic assignments including their c tags and W. Core finite, local recovery and finite_model agree on two bits. Local charges gives dimension ten on the last comparison. These calculations pertain to the stated examples.
* The [rational check](stress.py) uses two commuting rotations on separate auxiliary qubits. For J=P₀₂X₄Z₄ and K=P₀₄X₅Z₅, use R=(3I+4J)/5 and S=(5I+12K)/13. Set V=G₀₂=RZ₄ and W=G₀₄=SZ₅. Give 03 and 23 the b color and 14,24,34 the a color. The exterior ratios at 23,14,34 are (S²,R²,R²). Removing S leaves (I,R²,R²), and removing R leaves three identities. All 32 rows across the three stages and final restriction were checked [exactly](stress.log). The effects of the two operations coexist. The input exchanges need not be signs.
* [Atlas tests](atlas.log) use scripted DOM objects. They cover every mask, two draggable projections, both starting leaves and 512 row-and-ket paths. The graph drawing encodes adjacency. The dots in the cubes index actual computational basis states, with the signed word printed separately.

On the original host, with the read-only shared cache and native engines, run the following. The last command optionally repeats the entire preceding fixture chain on the copy.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
~~~

## 1. What the record forced

The full input gives the signed row incidences. Variables are Hermitian involutions on the same nonzero finite-dimensional complex space with the commutations and products prescribed by each row. The five core rows have even column counts and negative product of signs. The three other rows have the exterior supports specified above. Allowed operations include replacing assignments, restricting invariant sectors, counting on auxiliary sectors without restricting exterior products and restoring signs. The target is minimum dimension. The conclusion allows changing operators and statistics.

The case split is exhaustive. The ten possible core pair sites have a binary flag for whether they admit an empty extra mask. This yields 1,024 labeled placements in 34 orbits. The following counts refer to these flags, not to a distribution on systems.

| Disjoint part of the proof | Placements |
|---|---:|
| [At most four holes or maximum active degree at most one](prior/prior/README.md) | 642 |
| [Shared center and two isolates](prior/Proof.md) | 30 |
| [59,62,185,220,221 via common centers, transport and correction](Proof.md) | 252 |
| [126,187,254 via the selected star argument](Stars.md) | 100 |
| **Total** | **1,024** |

The earlier 642 use the [dense and sparse results](prior/prior/prior/prior/prior/prior/prior/README.md), [three-hole result](prior/prior/prior/prior/prior/prior/README.md), [four-hole result](prior/prior/prior/README.md) and [disconnected result](prior/prior/Proof.md). Their written lemmas are inherited, not independently reproved here. The new proofs themselves also use previously developed transport and rank lemmas. The [independent coverage check](independent.log) identifies the 30-case orbit by degree sequence and verifies every other new labeling by an explicit graph isomorphism. The atlas uses the actual vertex permutations in [maps.json](maps.json).

**Two Private Rows Corollary.** Combining this result with [Retained Scalar](prior/prior/prior/prior/prior/prior/prior/prior/README.md) and [Three Private Rows](prior/prior/prior/prior/prior/prior/prior/prior/prior/README.md) gives equality whenever at least two of the three extra rows have private variables. After reserving their private products, exterior ab can be cleared. With no private c, the remaining choices are no shared product, one shared product (including abc alone), or the two products ac,bc after merging abc when possible. The last regime is the one completed here.

## 2. What it did NOT force

### The Fifth Qubit Theorem

In representative 59 fix core signs ++++−, positive exterior signs, no heavies and exterior columns a,b,ac,bc. Use the following tags. A plus in the table separates distinct variables.

| Core site | Extra masks |
|---|---|
| 01,02,04,12 | ∅ at each |
| 13 | ∅ + c |
| 14 | a + c |
| 03 | b + c |
| 23 | b if x=0, a if x=1 |
| 24 | b if y=0, ab if y=1 |
| 34 | a |

The position of the holes and the two central lists are identical in all four systems.

| xy | Center cost in qubits | Extra sign cost | Exact minimum dimension |
|---|---:|---:|---:|
| 00 | 0 | 0 | 8 |
| 01 | 0 | 0 | 8 |
| 10 | 1 | 0 | 16 |
| 11 | 1 | 1 | 32 |

**Lower bound.** The three core qubits are forced. The b tag at 03 commutes with P₂₄ in every case, so C₀₃ flips negatively. If x=1, the a tag at 14 similarly commutes with P₂₃, forcing C₁₄ negative. Thus Y₀₃=P₀₃C₀₃ and Y₁₄=P₁₄C₁₄ commute with the core and anticommute with each other since C₀₃,C₁₄ commute. This costs one qubit.

When x=y=1, P₂₄ is fixed by both exterior products. Its only nontrivial neighboring c factors are C₀₃ and G₁₃. Hence G₁₃ also has negative flip. The involution Y₁₃=P₁₃G₁₃ commutes with the core and both companions. V fixes P₀₃, while C* negates it through C₁₄ alone. Thus W negates P₀₃. Since W fixes P₂₃ and P₃₄, row 3 forces W to negate P₁₃. But W fixes G₁₃. It therefore exchanges the two eigenspaces of Y₁₃. Each is nonzero and carries the core and the anticommuting center pair. Each costs at least 16 dimensions. This gives 32 without assuming any other W signs.

**Attainment.** The four [exact assignments](data.json) and [construction](verify.py) use X₄,Z₄ on Y₀₃,Y₁₄ for x=1 and Z₅ on Y₁₃ with X₅ in W for 11. For x=0 place the entire 14 total on a. Row signs and commutations were checked in kernel arithmetic and independently on every basis vector. Each site tag is [label,mask]. The private mask bits a,b,c have weights 1,2,4. A row word [p,m] means i to power p times the X-before-Z word with successive bit pairs of m giving X and Z exponents.

## 3. Exact minimum repair

The supplied erasure [59,7,8] gives the hole mask and the varying site indices 23,24. The table and all other inputs are fixed. There are no allowed future operations in this diagnostic. Inputs 10 and 11 have identical readings and different minimum dimensions. By Obelisk.recovery_iff_constant_on_fibres no decoder exists on this reading. The three distinct targets require at least three symbols even if the auxiliary probe is freely chosen. The ternary statistic x(1+y) attains this bound. A single binary probe cannot suffice. Reading both x and y makes targets constant on repaired fibres, with decoder

\[
d=8\cdot 2^{x(1+y)}.
\]

The same recovery theorem gives sufficiency. This is an information cost for the declared erasure. The physical dimension lower bound comes from the operator proof.

## 4. Next foundational reduction

With the split exterior placements exhausted, further subdivision by the same ten hole flags cannot settle unrestricted eight-equation equality. One next case is a five-row odd dependency with exterior supports ab,ac,bc and no private row. Their three exterior involutions commute and square to identity, so after absorbing row signs the on-core row products have product identity. No one of these products is thereby forced scalar. A proof would have to preserve the separate commutation constraints and their joint product. This study does not resolve that regime or systems outside the five-row dependency assumption.
