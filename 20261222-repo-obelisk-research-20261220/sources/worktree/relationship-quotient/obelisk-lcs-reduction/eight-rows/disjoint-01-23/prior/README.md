# The Odd Star Theorem

**A collective scalar relation among three nonscalar products does not suffice for exterior completion or determine the minimum memory.** It can miss an inconsistent star even when the on-core assignment is already Pauli. The stronger question starts from a solution of all eight equations. For that question the [Independent Splitting Theorem](Proof.md) proves dimension-preserving Pauli replacement whenever the split edges are pairwise incident. General disjoint split edges remain open.

[Rotatable atlas](index.html) · [Vector diagram](preview.svg) · [Operator proof](Proof.md) · [Lean](Probe.lean) · [Replay](replay.sh) · [Receipts](SHA256SUMS)

![Three examples showing the star reversal counts](overview.png)

## 1. What the record forced

Five equations are the stars on vertices 0 through 4, with signs +,+,+,+,−. A site ij meets core rows i and j. The last three equations have signs +,+,− and exterior variables U on ab, V on ac, W on bc. The table gives all remaining incidences. A dash denotes no extra membership. In the unsplit examples there is exactly one variable per site.

| Placement | 01 | 02 | 03 | 04 | 12 | 13 | 14 | 23 | 24 | 34 |
|---|---|---|---|---|---|---|---|---|---|---|
| A | – | – | a | a | bc | b | c | b | c | – |
| B | a | a | – | – | bc | b | c | b | c | – |
| Core operator | X₁ | X₂ | X₃ | X₁X₂X₃ | Z₃ | Z₂ | X₁Z₂Z₃ | Z₁ | Z₁X₂Z₃ | Z₁Z₂X₃ |

Use the letter A for the first row product only in formulas. The raw on-core products in both placements are

    X₁X₂,   Z₁Z₂Z₃,   −X₁X₂ Z₁Z₂Z₃.

Absorbing the third sign gives commuting nonscalar involutions A,B,C with ABC = I. The triangle forces U to fix all a,b tags and to act on every c tag by conjugation by A. This is sufficient as well, by [the exterior intertwiner calculation](Proof.md). In either placement U must reverse 14 and 24. Placement A allows 01 and 02 to reverse as well, forming the cycle 0–1–4–2–0. Take U = Z₁Z₂, V = UA and W = UB.

In placement B the row at 1 is

    P₀₁ P₁₂ P₁₃ P₁₄ = I.

U fixes the first three letters and negates the last. Indeed A = P₀₁P₀₂ has one disjoint edge against 14, hence anticommutes with it in every realization of the odd pentagram. Conjugating the row by U gives I = −I. This is an operator contradiction in every dimension. It uses the [pentagram relations](prior/foundations/Seven.md), not a particular choice of Pauli axes.

### The Single Forbidden Orbit Theorem

With one variable per site and no heavies, start with any three masks of extra memberships. Each color is an intersecting set of edges since disjoint totals anticommute. There are 76 possible supports per color. Let pᵢ be the binary labels in the table and a,b,c their three support sums. The collective product is scalar up to a real sign exactly when a+b+c = 0 and the symplectic pairing of a and b is zero. For prescribed signs check the actual scalar as well. The following counts permit choosing the scalar sign. They count labeled incidence patterns, never phases or assignments.

| Family products | Pass collective test | Extend | Blocked |
|---|---:|---:|---:|
| All three nonscalar | 5,400 | 5,220 | 180 |
| At least one scalar | 3,096 | 3,096 | 0 |
| Total | 8,496 | 8,316 | 180 |

The exact geometric test is cycle completion. Let M denote the marked edges. Set q to zero on a,b and to the pairing with a on c-only. At overlaps those prescriptions agree. An extension exists precisely when

    every cut contained in M intersects q in even parity.

Indeed the kernel of the ten labels is the cut space by the four independent star relations and core rank six. The given signs extend to a linear functional on the labels exactly when they annihilate all dependencies within M. Nondegenerate symplectic pairing realizes that functional by a three-qubit Pauli. Necessity for arbitrary operators follows from conjugating the scalar cut words, products of stars collected with universal exchange signs. Equivalently add reversals only on unmarked edges to make each vertex degree even.

[The exact count](verify.py) checks those linear tests against all 64 Pauli actions, then checks set equality of the entire rejected set with the vertex and color permutations of B. The [second calculation](independent.py) rebuilds supports, the radical and cycle test from edge endpoints. Both recover precisely one orbit. The finite enumeration is over support triples, with no search over unitary matrices.

### The Heavy Repair Theorem

Add an unmarked heavy H to core rows 1,2,3,4 in both placements. In both assignments append Z₄ to P₁₄, P₂₄, P₃₄ and set H = Z₄. All star signs and the three actual family products are unchanged. Use U = Z₁Z₂ for A and X₄ for B, then V = UA and W = UB. For B, U reverses 14,24,34 and H. All four affected stars are repaired. Conversely the star at 1 forces U to negate H. The opposite eigenspaces of H both occur and each carries the three-qubit core. B therefore costs at least 16, attained by the construction. A can instead set H = I and drop the fourth qubit, attaining the core lower bound of eight.

More generally, for placement B with any subset of the five possible unmarked weight-four columns the minimum is 16 if there is one omitting 0,3 or 4, or both columns omitting 1 and 2. Otherwise no solution exists. For necessity each heavy commutes with the core. Take a nonzero block of U between simultaneous heavy eigenspaces. The changed signs must have odd incidence at both 1 and 2 by their star equations. For sufficiency pick such a subset. The remaining even number of deficits on 0,3,4 can be joined in the unmarked triangle 03,04,34. Append Z₄ to these selected unmarked edges, to 14,24 and to the selected heavies, keeping others at identity. This preserves all on-core totals and achieves the required action with X₄. At least two heavy sectors are necessary. The independent calculation checks all 32 choices.

## 2. What it did NOT force

The scalar-only witness B without H is infeasible. It cannot be a noncentral dimension gap. The two systems with H are both feasible and have equal Pauli and unitary minima within each system. For the diagnostic erase the placement of a and retain the actual three raw products on the common 16-dimensional space, the common core assignment including H, all row signs and the required c-only reversals. All other data are fixed. The native numeric record [5,42,47,2,320] identifies these fixed data on this two-element domain, using interleaved X,Z bits, the third phase exponent and the forced reversal bitset. The target is the minimum dimension for the underlying system, allowing reassignment.

### The Noncentral Split Example

For a different instance use positive extra signs and put 01 on a, 02 on b, 03 and 04 on c. Give 12 three tags with masks empty,a,b and values P₁₂,K,K. Leave the rest unmarked. Take

    K = (3 Z₄ + 4 Z₃ X₄)/5,     U = K,    V = X₁,    W = X₂.

The scalar condition holds with all three products nonscalar. The commutator of K and X₃ is (−7 I + 24 Z₃X₄Z₄)/25. It fails to commute with K. Replacing K by identity and dropping qubit four solves the same system. [Exact rational verification](stress.py) checks both assignments. This tests the even-neighbor reduction in the written proof.

## 3. Exact minimum repair

On the two heavy systems, the erased readings agree while the targets are 8 and 16. By Obelisk.recovery_iff_constant_on_fibres no decoder on the erased reading exists. One bit asking whether edge 01 carries a separates them. Return 8 for no and 16 for yes. The repaired fibres are constant, so the same theorem gives sufficiency. There are no future operations in this diagnostic. The one-bit reading cost and the extra qubit in the second realization answer different questions.

## 4. Next foundational reduction

Any triangle gap needs two disjoint split edges and a unitary minimum at least 16. The first remaining pair is 01 and 23. Their local algebras need not commute, so the factor-by-factor division in §3 of the proof is unavailable. The sector transfer theorem still applies if one can make the core commutators central in the core algebra without increasing dimension. The exterior operator need not preserve its central sectors.

### Verification boundary

* [Lean 4.36.0](Probe.log) checks 44 declarations plus the guarded recovery theorem, using only standard axioms. These include the abstract star contradiction, ratio and transfer identities and exact row arithmetic. The impossible case checks its five core rows and three raw products. The other three cases check all rows. The general representation and independent splitting arguments are written proofs, pending independent review.
* The [native comparison, recovery and charges checks](native.log) have [checked request](native/triangle.checked) and [receipt](native/triangle.out). [Support ledger](ledger.json) rows give the three masks, odd cuts and one Pauli label or null. [Data](data.json) contains the four exact assignments or partial assignments. The two local scripts are separate implementations, not external refereeing.
* [Canon and closed queries](queries) located binary sign, recovery and other systems of tests. The [overlapping-product replay](prior.log) passed on a copy, as did the [ordering rival](rival/test.log). The overlapping argument solves two exterior supports by substitution. Adding bc leaves a free involution with individual commutation constraints. The earlier scalar substitution cannot remove it.
* Run `bash replay.sh` here for the new checks or `bash replay.sh --prior` to include the earlier copied suite. The poster is a static rendering of the SVG. No builds are required.
