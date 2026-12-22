# One Ramond shadow for several spin boundaries

[Read the synthesis](Board.md) · [Try the square](index.html) · [Calculation](junction.py) · [Output](result.txt) · [All presentations](data.json)

This is a finite derivation and a new calculation for this synthesis. I have not registered or Lean-checked it. The question about a common representative is mine. A spin boundary carries its own possible shifts in the source. Nothing below asserts that arbitrary physical junctions must use one shift, or that every common Ramond state has order two.

## 1. The exact inputs

Use the [CodePair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodePair.lean) module M = (ℤ/4)⁴ with coordinates (a₁,a₂,b₁,b₂), q(a,b)=a·b mod 4 and β(u,v)=q(u+v)−q(u)−q(v). A self-dual subgroup C equals its orthogonal complement for β. A spin boundary here is an odd self-dual subgroup, meaning q is nonzero somewhere on C. Its values on C are 0 and 2 because β(c,c)=2q(c)=0. There are 45 odd and 22 even subgroups in [CodeCensus](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodeCensus.lean). See also [Sammani and Sebbar](https://arxiv.org/abs/2612.06187).

The [RamondSign definition](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/RamondSign.lean) gives a set S(C) of possible shadows.

    S(C) = {ν in M | 2ν=0 and β(ν,c)=q(c) for every c in C}.

A Ramond state may be a translate c+ν. A common shadow is a stronger requirement than a common translated state. Over all 2,025 ordered odd pairs, 1,521 pairs have a common shadow. Another 72 have positive Ramond overlap but no common shadow. The remaining 432 have negative overlap and no common shadow. I computed the signed overlap using the two shifted cosets and the product of the two original parity signs.

**Added contract.** Put all conditions in that same module. Allow attaching any of the 45 odd boundary conditions. Require one representative to satisfy them all. The sole output is whether this is possible. Failure stays observable and is absorbing. There is no removal, replacement, recolouring, physical postselection, dynamics of spin fields, or energy law. This is the exact model for the reported counts.

## 2. Why the bosonic square appears

Write ν=2w with w binary, and let r be the reduction of c modulo two. Then

    β(2w,c)/2 = B(w,r) = w₁r₃ + w₂r₄ + w₃r₁ + w₄r₂   mod 2.

The condition is B(w,r)=q(c)/2. The reduction of C is a totally singular subspace for the binary quadratic form Q(a,b)=a·b. Every q(c) is even. The bit q(c)/2 is additive on C and constant on reduction fibres since the difference there is twice a word, has q zero, and belongs to C. Hence it induces a nonzero linear functional on the reduction. Nondegeneracy of B bounds the dimension of a totally singular subspace by two. The dimension is therefore one or two.

In rank one exactly one nonzero r requires answer one. In rank two exactly two r require one. Their sum is the third nonzero residue and must return zero by linearity. Thus one or two positive requirements fully specify S(C). The 45 groups give nine distinct single requirements and 18 distinct pairs, each pair with two presentations. These multiplicities use the finite census. Distinct presentations can differ on observables outside the contract.

The nonzero Q=0 labels are exactly the nine nonidentity bosons in the [two-cell reading](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/LagrangianSquare.lean). Using the [actual square order](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/MagicSquare.lean), write J=XZ. Juxtaposition between cells below means tensor product.

    XI   IX   XX        1000  0100  1100         1   2   3
    IZ   ZI   ZZ        0001  0010  0011         8   4  12
    XZ   ZX   JJ        1001  0110  1111         9   6  15

Each row and column sums to zero in the binary label space. Its three labels, together with zero, form a bosonic Lagrangian subgroup. The 18 pairs above are precisely pairs on one row or column.

Every shadow now gives a board of nine bits, B(w,r). Each row and column has even parity. Conversely the four upper-left entries determine all others by parity, and their labels are a basis. By nondegeneracy all 16 such boards occur exactly once. There is one zero board, nine four-entry rectangles and six boards with six entries. **A requirement at a position says its bit must equal one.** This is an incidence question about possible shadows. The signed products of operators in the game impose a separate set of constraints. No inference about winning probability follows from this parity calculation.

## 3. Witnesses that pairwise reports miss

For the nine rank-one boundary conditions every pair has ordinary intersection size four, signed Ramond overlap +4 and four common shadows. Yet {1,2,3} has no common shadow and {1,2,4} has two. All three pair reports are identical. Across the whole set of 45, among 6,024 unordered triples of distinct conditions with all pairs admitting shadows, 5,250 have a common shadow and 774 do not. These are counts of objects in a model, not frequencies from physical samples.

There is a sharper obstruction involving the joint word. Require 1,2,4,8,15. The fifth label is the sum of the first four, so four ones force its bit to be zero. Any four of the five labels are a basis. Dropping any one therefore leaves exactly one shadow. In the order 1,2,4,8,15 the surviving shadows are respectively 2202, 2220, 0222, 2022, 2222. The corner is J ⊗ J. Although J²=−I, the tensor product squares to +I. This is a literal connection between the interior duality in the signed representation and the joint bosonic observable in the compatibility problem.

More generally a set of required ones is inconsistent iff an odd subset of the labels sums to zero. This follows by extending a linear functional from the span of the requested labels, or by finding a relation on which the proposed functional gives one. A minimal inconsistent set is a minimal linear dependence. A proper even dependence could be removed from its odd dependence, contradicting minimality. With dimension four and no zero or repeated label the only possible sizes are three and five. Enumerating the 512 subsets gives six minimal triples and nine minimal five-element sets. This bound is about the nine single requirements. When a boundary supplies two requirements at once, the number of *boundaries* in a minimal failure can also be two or four.

## 4. A purely present-state answer under composition

Let R be the set of all currently compatible shadows, starting with the 16 candidates. The definition of a common representative forces the update

    R ↦ R ∩ S(C).

It follows from conjunction, with no additional scheduling law. The identity is attachment of no conditions. Composition is intersection, associative, commutative and idempotent. For any relabelling preserving q and the group law, S(gC)=gS(C), so the result commutes with that transport. More formally, map a word of attachments to its update function on reachable sets. Concatenation goes to composition and the empty word to identity. This gives a functor between the corresponding one-object categories and factors through the commutative idempotent quotient. This is a small example of functorial logic. It does not preserve general braid information and is not a functor from the full fusion 2-category.

Counting reachable sets by size gives

| Number of candidates still possible | 16 | 8 | 4 | 2 | 1 | 0 |
|---|---|---|---|---|---|---|
| Distinct records | 1 | 9 | 36 | 51 | 15 | 1 |

The sum is 113. To check the upper bound take each of the 512 requirement sets and retain every even board containing it. Collapse equal outputs. Each such set is reachable since all nine single requirements are available. The checker also builds the closure independently by intersecting the original modular shadow sets.

**Why no two of the 113 can be merged.** Every nonzero w can be isolated by a continuation. For a six-entry board request all its ones, since no larger board exists. For a four-entry rectangle request all its ones. A distinct even board containing it would add an even board of at least four more ones, whereas the maximum size is six. The zero board survives only at the empty preparation. For any two different records, some nonzero candidate belongs to just one of them. The only possible exception would be the empty preparation versus a record containing all 15 nonzero boards but losing zero, and every nonempty requirement already leaves at most eight. Apply the isolating continuation. One answers yes and one no. This proves the lower bound for any deterministic reusable implementation returning exact answers. Seven bits index 113 states. A literal set of 16 bits is a convenient implementation.

An exhaustive stronger test gives 113 distinct reply profiles already when **one further rank-two boundary** may be chosen from the full menu, counting current feasibility too. This means a separating boundary exists for each pair. A single preselected yes-or-no observation cannot identify all 113.

With all nine single requirements tried separately, current feasibility and these nine answers give only 44 profiles. Here is one failure of reuse.

| Present requirements | Current shadows | Only single addition that fails | Add the pair {4,8} |
|---|---|---|---|
| {1,2} | 0022, 0222, 2022, 2222 | 3 | 2222 remains |
| {12,15} | 0200, 0222, 2000, 2022 | 3 | none |

The pair {4,8} is available as one rank-two condition or two successive rank-one conditions. This is why all nine present answers can be correct and still be inadequate for composition. The full state is Markovian. The coarser reply profile fails [v8 reuse](/Users/will/Developer/obelisk-v8/SPEC.md). No history-dependent primitive was introduced.

## 5. What survives the junction's four-label quotient?

A separate check uses the particular Enriques and GTVW boundary conditions C,D in [JunctionPair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/JunctionPair.lean). Let L=C+D and I=C∩D. Their sizes are 32 and 8. Write x=0011 and z=0202. The pair record is (a,b)=(β(u,z)/2,β(u,x)/2) modulo two for u in L. It kills precisely I. The pairing between records (a,b),(c,d) is ad+bc. The four-label quotient therefore recovers mutual comparisons. Mapping labels to X and Z is a stated realization. A homomorphism into noncommuting signed words cannot follow just from the abelian label sum.

The original square bit q(u)/2 is lost. Both 0000 and 1313 have record 00, but q is 0 and 2 respectively. If the target includes this bit, precisely eight records are needed, with the extra bit t=q(u)/2. Under addition the new bit is t+t′+ad+bc modulo two. Every one of the eight combinations occurs. This is a different count from the cited annulus dimension and from the 113-state broader test.

There is a second route. Pick a common shadow ν, for example 0002. Then q(u)−β(ν,u) vanishes on both C and D and equals 2ab on L. It descends to the four records and gives the toric square bit ab after division by two. The correction on L is independent of which compatible ν one chooses since their difference annihilates both subgroups. **This recovers the adjusted refinement. Recovering the original q still costs the additional bit.** For the alternative pair Enriques and `other`, the intersection size is again eight, the signed overlap is −8 and there is no common order-two shadow. This particular adjustment cannot be used there. More general shifts lie outside the comparison.

## Scope and reproduction

Run `python3 -B junction.py` from this folder. The program generates subgroups by adjoining an orthogonal element whose double is already present and whose self-pairing vanishes. Every admissible subgroup can be reached because a nontrivial finite abelian 2-group quotient has an element of order two. Size 16 and nondegeneracy make an isotropic subgroup self-dual. It checks the shift equation directly on each word, compares all 512 choices to the binary representation, tests all further attachment profiles and verifies the arithmetic of the named junction. It uses no archived fixtures. Code, historical source statements and physical interpretation have distinct evidentiary status.
