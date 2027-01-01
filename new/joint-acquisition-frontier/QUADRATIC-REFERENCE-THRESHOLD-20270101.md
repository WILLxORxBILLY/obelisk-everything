# Exact reference thresholds for intrinsic quadratic discovery

Companion to [discovery orbit](QUADRATIC-DISCOVERY-ORBIT-20270101.md), [presentation obstruction](PRESENTATION-INVARIANT-DISCOVERY-20270101.md), and [first-principles audit](FIRST-PRINCIPLES-AUDIT-20270101.md). This is a precise additional-assumption deletion test in the **supplied** full binary cube / affine-reading / nondegenerate quadratic-target / unit-price raw-factor model. It is not claimed for all cascaded circuits or an arbitrary controller. Nondegenerate polar form on a 2m-dimensional covector space V, m≥2; identify its inverse form on covectors as B. Supply an ordered list of named covectors spanning W. A selected object is intrinsic relative to this reference if fixed by all induced symmetries fixing W pointwise. The reference is a declared extra reading, not a physical act.

## Three exact thresholds

1. **One optimal product plane is intrinsically selectable iff rank(B|W)≥2.** A positively paired named pair suffices; two independent but mutually silent anchors do not suffice by themselves. The selection is a nondegenerate 2-plane in the optimal raw-factor decomposition, not its fully labeled ordered pair of factors.
2. **An entire unordered optimal plane decomposition is intrinsically selectable iff rank(B|W)≥2m−2.** It suffices to select m−1 nondegenerate orthogonal planes in W from the named anchors, and append their unique orthogonal complement. No names for its individual factors are inferred.
3. **The literal linear factor covectors of an optimal decomposition are all intrinsically selectable iff W=V.** An order, constant offsets or physical ports have to be considered separately if required.

These thresholds are rank/structure conditions on the supplied reference, not an amount of information acquired from an oracle or number of experiments, and not forcing enactment.

## Proof and collision generator

For every x∈W^⊥ the transvection T_x(v)=v+B(x,v)x fixes every named reference. On a nondegenerate plane U, it preserves U iff x∈U or x∈U^⊥: if x is outside both, some u∈U has B(x,u)=1 and u+x lies outside U. Thus a fixed selected U requires W^⊥⊆U∪U^⊥. A subspace in a union of two subspaces lies in one, by adding two vectors from different exclusive parts. Taking orthogonal complements, W contains U or U^⊥; either has rank at least two for m≥2. Conversely rank≥2 allows us to choose a paired plane from supplied anchored coordinates; it is fixed pointwise by the stabilizer. This is a complete necessity/sufficiency proof, not a criterion that depends on the new pivot search.

For a full decomposition V=U₁⊥...⊥U_m, any fixing transvection cannot nontrivially permute the summands: if it maps a whole plane to a different summand, its difference from identity has rank ≥2 on that plane, whereas a transvection has rank ≤1. Consequently it preserves each U_i. If x has nonzero projections to two or more summands, it is outside both a summand and its orthogonal complement for one of them, violating invariance. Thus every x∈W^⊥ lies in one summand. Because these summands are a direct sum, adding two nonzero vectors in different summands would violate that condition. All of W^⊥ lies in a single summand, so W contains all the others; rank≥2m−2. Conversely take a nondegenerate subspace of that dimension within W and decompose it from the named anchors by paired elimination; its complement is uniquely determined and invariant. For a basis of individually fixed literal factors: if v∉W, nondegeneracy yields x∈W^⊥ with B(x,v)≠0; T_x moves v. Hence the fixed covector space is exactly W. An optimal decomposition spans V, so literal factors require W=V. Full named spanning input gives a constructive elimination.

For an insufficient reference and proposed first plane, find x in W^⊥ outside U∪U^⊥. Scan a basis; if each lies in one but both exclusive parts occur, sum two such basis vectors. Then T_x gives two admissible presentations with identical old references and a different concrete candidate. This is a finite explicit collision under that declared symmetry contract. For a full decomposition, find a direction with two nonzero summand projections; the transvection changes the unordered solution. It does not model a new actual source or invocation.

## Independent exact replay

[Code](quadratic-reference-threshold.cjs) enumerates all 67 subspaces for m=2 and all 2,825 for m=3, calculates B|W rank, tests first-plane invariance under every fixing transvection, and tests the equivalent W^⊥⊆one plane condition for full decomposition. The theorem proves those tests necessary and sufficient for the full stabilizer; no claim that only transvections were available as allowed symmetries. [Output](quadratic-reference-threshold-replay.json):

| m | Reference spans | First plane selectable | Full unordered decomposition selectable | Literal factors |
|---:|---:|---:|---:|---:|
| 2 | 67 | 36 | 36 | 1 |
| 3 | 2825 | 2311 | 400 | 1 |

Clarification: at m=2 there are **20 nondegenerate** (optimal raw first-plane) and **15 isotropic** planes, and 10 unordered decompositions. These are the numbers in the prior orbit note and its verified replay; the direct check confirms them.

Background research supplied the threshold theorem; independent full subspace replay and source reconciliation are here. Native/Lean proof remains separate. Use paired-versus-orthogonal anchors as an additional deletion control in reducibility, not as an extrapolation to the actual 85-state controller before establishing its automorphism group and acquisition menu. Standards: actual force on a nonempty attained fibre; names and input access declared; no conclusion that a paired reference causes execution.
