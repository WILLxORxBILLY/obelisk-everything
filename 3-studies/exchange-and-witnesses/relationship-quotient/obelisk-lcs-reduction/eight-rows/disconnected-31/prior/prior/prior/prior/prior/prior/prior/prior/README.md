# The Overlapping Exterior Replacement Theorem

Consider a binary LCS with five equations forming an odd dependency and three further equations a,b,c. Suppose the variables absent from the five equations have precisely the two nonempty supports ab and ac. If there is a finite-dimensional solution on a nonzero complex space of dimension D, there is a signed tensor Pauli solution of dimension at most D.

**Consequently d_unitary = d_Pauli for this exterior pattern, including simultaneous conflicting placements.** This is a written research proof, pending independent review. The proof uses the earlier pentagram normal form and ordered collection identities. Separate kernel checks and exact replays verify parts of the argument.

[Proof atlas](index.html) · [Operator reduction](Layers.md) · [Matching argument](Matching.md) · [Lean](Probe.lean) · [Receipts](SHA256SUMS)

## 1. What the record forced

A solution assigns Hermitian involutions, commuting in each row and multiplying there to its specified sign. Repeated observables and identities are allowed. Merge equal columns and erase empty columns, then put each reconstructed value on one representative. Solve the two outside products W,V from b,c before fixing the heavy factors on the five-row core. Thus every operator is a word of core factors. A column of core weight four meets all such factors and can be fixed on a joint sector. Restore its sign at the end.

We use [the pentagram proof](foundations/Petersen.md) for the following facts. The remaining sites are the ten edges of K₅ with totals Pᵢ. Two sites can interact noncommutatively only on disjoint edges, the neighbors in the Petersen graph. The edge totals are a three-qubit pentagram with multiplicity. All disjoint P's induce the same conjugation at a site. The five star products have their prescribed signs after accounting for heavy factors.

Let A,B,C be the on-site membership products. Each family commutes internally. Write a star for a total in site order. After absorbing heavy signs we have

    A* = α W V,   B* = β W,   C* = γ V.

Here W,V commute and each commutes with all factors in its rows. We use the [Relative Crossing and Ordered Collection Theorems](prior/README.md), which hold without separation. With X=A+B, Y=A+C and F=A+B+C in commuting same-site notation, one can take a nonzero sector on which P,F have signed mutual exchanges, Xᵢ against Yⱼ has sign σᵢⱼ, and

    F* = αβγ (∏ᵢ<ⱼ σᵢⱼ) I.

The previous example of seven necessary local word coordinates is retained. What changes is the dimension argument. [Independent translations](Layers.md) separate the two neighboring actions, which need not be the same. After accounting for prescribed signs each site has three distinguished letters b,c,t with only b–t and c–t adjustable among them. All remaining letters mutually exchange by prescribed signs. The two extra action planes can both survive. [Three matchings](Matching.md) handles that entire class in arbitrary size, including the subspaces arising from stabilizers. It does not rely on the earlier six-coordinate enumeration.

These two arguments supply a form K on the formal global letters P,F,B,C,d,e,z,h with

    rank K ≤ 2 log₂ D.

Here d,e,z,h denote the high tags ab, ac, bc, abc. The form is the baseline K₀ plus the projected adjustable forms of Layers. We give the reconstruction in detail.

### The Row Preservation Theorem

Use the baseline-cancelled convention of Layers. For two words with commuting input values, if their auxiliary-cancelled versions commute as well, then their labels pair to zero under K₀. This follows by multiplying the auxiliary Pauli signs. We will also verify that every allowed change vanishes on these pairs.

**Commutation.** At one site all basis words commute and have no action on their own W block. At a third site they contribute only actions, which commute. Incident sites have no mutual actions. All these commutations therefore survive. In row a every on-site factor is a word of A=F+B+C and d,e,h. Each has zero action at other sites. Thus the swap formula in Layers has no shifts, and every allowed change is zero on these pairs. In row b the generators are B,d,z,h. At another site they can shift only the V direction, acting on the C,e block. Their own block contains none of C,e, and z,h are signed against F. Thus again the swaps have no effective shift and the changes vanish. Row c is the reflected case.

The total of B commutes with every a tag. To see why this survives, pass the B factors across that tag in the auxiliary-cancelled convention. The a tag has no remote action. The incoming V shifts add to zero since the three neighbor directions sum to zero. There is no shift from the same site. The projected forms also vanish for exactly this reason. The C total works identically with U. The two totals commute by the same argument or by passing the entire lists through each other, because at each site the total incoming shift is zero. In more detail, moving a B block across the C list translates the individual C letters. Moving all B blocks across translates each C by the sum of its three neighbor directions. The corresponding sum on each B is also zero. All statements here use the actual ordered lists.

**Relative signs.** At distinct sites the projections of Yᵢ=Fᵢ+Bᵢ and Xⱼ=Fⱼ+Cⱼ have zero adjustable pairing. At i the other word acts only on V while Bᵢ is in the U block. At j the first acts only on U while Cⱼ is in the V block. Their baseline sign is σⱼᵢ by construction. The P,F exchanges are fixed.

**Scalar equations.** Include the P star products, the F total, and the equality to I for every absent tag, including those deliberately cleared. For each relation the local occurrence at its own site belongs to H and is signed against P. Indeed for a absent the potentially active combinations B+d,C+e are signed against F and their sum with h equals F. For b absent B+d is signed and B+d+z+h is identity. Reflect for c. For 0 absent d,e,z are signed and their sum is P+F. Absent high letters are identities. Here H is taken to include the full signed subspaces as in Layers. When the P flip is independent, the corresponding signed H subspace is fixed. When it is dependent, H has no adjustable pairing with it.

At a remote site the a and high equations act trivially. A missing b equation has only the V action from B. This is zero in the quotient because part 1 of Layers gives signed exchange of that F direction against C at the remote site, hence also against e since e or C+e is signed. The missing c equation works identically. The missing 0 equation has P+F action zero by the dependent flip rule. The F total has zero action by the plane sum. A pentagram star has zero action since it contains zero or two neighbors of each other edge, implementing the same flip twice.

Thus all scalar relations have zero adjustable pairing with the full space. Each relation’s operator in the auxiliary-cancelled convention also commutes with every generator. For P,F totals this follows from the zero-action check. For an absent tag, the fixed letters cancel its remote shifts and the signed H combination is invariant under all incoming shifts. Equivalently move the relation as one block through a generator by the two-site rule. Any shifts within the block hit only its signed H combinations, and the other generator receives zero net shift. A relation's original operator was scalar, so its auxiliary label commutes with all auxiliary letters. This proves radical membership for K₀ as well.

Realize K by Pauli words on rank(K)/2 qubits, killing its radical in binary labels. Each required scalar word therefore becomes scalar. Their phases can be matched simultaneously. To justify the phase character, use a fixed order on letters. For each input relation take its word in that order, correcting by the swaps internal to it. These are fixed signed swaps since each relation is at one site or among fixed letters. In a concatenation of relations with total parity zero, the auxiliary-cancelled value is identity. Indeed each projected relation is the identity in its local **binary** space or a product of fully commuting, unadjusted letters there. At its own site only a signed H combination remains, at other sites the action vanishes. Thus in each local group the product reduces to identity by parity. Apply part 4 of Layers. The original multiplication phase on this concatenation is consequently the baseline Pauli phase inverted, which equals that phase because the total parity is zero and all basis letters are involutions. Passing from K₀ to K adds no phase to such a concatenation. One can see this by realizing each local change on its own graph, with products of W letters first and actions last for each projected generator. In a given projection a generator is either a W letter or an action, never both. No swaps within a relation cost a sign, and the remaining projected signed H letters have zero charge for this change. Hence the concatenation is again identity for that change. The individual phase ratios are real signs because the squares of the relation words depend only on their fixed internal signs. Every dependency of relation labels has sign ratio +1, so the ratios are a character on their span. Extend linearly and negate generators accordingly.

**Decoder.** Form the eight tags from the formulas in Layers. The original zeros, core signs and pairwise row tests are preserved. Ordered collection in the Pauli representation, now just collecting the same relative crossings, gives C*=αβγ B* A*. Hence W=β B* and V=γ C* supply both exterior products and A*=α W V. The tests just proved ensure their required commutations. Restore heavy signs and split merged columns. The constructed dimension is 2^(rank K/2) ≤ D. Since Pauli models are a subclass, the two minima agree.

## 2. What it did NOT force

The result allows a change of solution. In the [previous exact fixture](prior/witness.py) seven bits are needed for an additive local exchange reading. That input has a 128-dimensional noncentral realization and an eight-dimensional Pauli realization. It is a negative control for faithful substitution. No assertion is made that every operator, its order statistics or its noncentral commutators survive.

For a separate recovery test take four copies numbered 0,1,2,3 carrying two perfect matchings (01,23) and (02,13). In the first input the third matching repeats the first. In the second it is (03,12). Read only the first two matchings. The target is whether the three colors have a rainbow triangle. These records coincide, and the answers differ. This diagnostic domain consists of partial matching data before imposing independence, with no continuations. It does not claim both are possible when s=3.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres the omitted-color record fails. One bit reporting whether the third matching takes vertex 0 to 3 attains recovery by the identity decoder on that bit. The exact minimum is one binary probe on these two inputs. This cost is separate from the Hilbert dimension bound.

## 4. Next foundational reduction

This settles the two overlapping double supports, up to permutation, at written-proof level. It does not settle every eight-equation system. In particular three private outside singletons need not yield any fixed scalar-total extra family. The current proof requires that family and the paired relative crossing signs. No general extension to other shortest odd dependencies is assumed.

### Replay and review notes

Run `bash replay.sh` from this directory. Add `--prior` to replay the preceding overlap witness inside the isolated copy. The original 141 receipts were checked before and after that replay. The earlier proof inputs are copied in [foundations](foundations) and [prior](prior). Links embedded in those historical copies may still point to the original study layout. The shared binaries and Lean cache remain external.

* [Matching.md](Matching.md) is independent of the numerical rank-three sweep. The finite tests exhaust 51³ ordered triples of affine sets in three bits, plus the short matching cases. The general bound follows by the argument on radical characters and coset induction.
* [Layers.md](Layers.md) is the principal new operator argument. The two translations in a swap can both be nontrivial. [stress.py](stress.py) checks the previous matrices and a separate two-sided algebra example. The latter tests the swap identity alone. The [tag calculation](check.py) checks the two local subspaces, row incidence and short-word sorting. It does not enumerate all possible operator representations.
* [Probe.lean](Probe.lean) proves the shifted swap and defect symmetry in groups, the Boolean parity identities, the residual rank-one choice, the diagnostic recovery result and a guarded action lemma. It also checks the eight explicit replacement rows with kernel decisions. [Probe.log](Probe.log) records the axioms. The representation decomposition, induction, rank theorem and full reconstruction remain paper arguments. This is self-review, without an external referee.
* [Visualization](index.html) is self-contained interactive vector HTML. The 4-, 6- and 8-copy incidence diagrams use exact edge lists. The visualization tests use a simulated DOM, with no raster inspection. [Native checks](native.log) verify the comparison ranks and the stated two-input diagnostic repair. The cube comparison rank is a separate finite check and is not used as a dimension bound.
