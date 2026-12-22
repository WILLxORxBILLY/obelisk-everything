# The Two-Addition Theorem

[Interactive experiment](index.html) · [57 triples](sharp57.json) · [247 triples](sharp247.json) · [All counts](continuations.json) · [Proof checker](extensions.py)

Remove any single triple from either sharp family. Add any subset of the entire compatible universe, including the removed triple if desired.

**Every resulting β is either 2ⁿ or 4ⁿ. If a set of additions raises the cost, some one or two of those additions already raise it.** This is a statement relative to the specified starting sets. Minimal obstructions from an empty selection can be much larger.

| Start | A | B | Either alone | Both |
|---|---|---|---:|---:|
| 57 minus #2 | (1,28,29) | (1,8,9) | 8 | 64 |
| 247 minus #3 | (1,8,9) | (1,24,25) | 16 | 256 |

[Three-cell diagram](plates/pair-3.svg) · [Four-cell diagram](plates/pair-4.svg)

## The Central Rank Theorem

Here is a sufficient condition that extends the rank formula beyond the [disjoint-cell family](README.md). Form the group G on involutions gₓ for the labels, with g₀=1 and gₐgᵦ=g_c on each selected triple. This imposes all six orderings by inversion and cancellation. Let W be its binary abelianization. Take a symbol eₓ per nonzero label, quotient by eₐ+eᵦ+e_c for every selected triple, and let π map each eₓ to x.

Suppose all commutators in G are central. On W impose the commuting-pair and dependency-sign equations of [Contract.md](Contract.md) using eₓ instead of x. If a highest-rank admissible form on W is pulled back along π from the native label space, with rank 2p, then

    β = 2^(2n − p).

**Proof.** On the zero-offset support decompose the observables into irreducible blocks. A commutator of generating involutions is scalar on each block by centrality and irreducibility. Conjugating by an endpoint inverts it, so it is a sign. Commutator multiplication is bilinear here and the signs define an alternating form on W satisfying the indicated equations. For the dependency test simply sort the identity product, using those signs.

For a block of commutator rank 2j, words of the same degree in W differ by scalar commutators. Words of radical degree commute with all generators and are scalar. Thus products modulo scalars are indexed by the 2^(2j) cosets of the radical. Distinct cosets have distinct conjugation characters and their representative matrices are trace orthogonal. The word span is the full irreducible matrix algebra, so the block has size 2^j. For the last fact, a finite-dimensional unital adjoint-closed algebra splits into matrix units by minimal orthogonal projections. Each diagonal corner of a minimal projection is scalar by spectral decomposition. Nonzero off-diagonal corners identify equal-rank projections by scaled partial isometries. Irreducibility requires a single connected class and multiplicity one.

Consequently the m independent labels occupy at most Σ dᵢ² ≤ 2^p Σ dᵢ matrix dimensions. This forces D≥m/2^p. For the reverse bound use the native form attaining rank 2p. Give each of its p symplectic pairs one qubit and each of the 2n−2p radical directions its own commuting X coordinate on a fresh qubit. The map stays injective. Correct individual signs by incidence elimination and use Pauli shifts for all offsets as in [Contract.md](Contract.md). Dependency signs on W restrict to exactly the native tests because π(eₓ)=x. The cost is 2n−p qubits. ∎

Centrality and descent are sufficient here. For example, the disjoint-cell result handles inactive cells whose universal commutators need not be central.

## Proof for every deletion and every continuation

Write r=2n. The proof below uses an even stronger property in these particular families. The group has a commutator subgroup of order two, and the only nontrivial exchange sign is already realized by a calibrated n-qubit device.

### Bounding the group

For each deletion, binary elimination gives dim W=r+2. The [table builder](table.cpp) bounds the order of G by 2^(r+3). It starts with the identity and records right multiplication by each involution. New rows stand for words. A transition x·a=y implies y·a=x. When x·a=y and x·b=z and the triple gives ac=b, insert y·c=z. Two endpoints for the same source and letter must coincide. On merging rows, replay all their transitions against the retained row. These operations only identify provably equal words. Since each retained row has a transition for every letter on termination, induction on word length shows that the rows represent every group element. The cap of 60,000 allocated rows is a resource limit. Reaching it would fail the check.

| n | Deletions | dim W | Final rows for every deletion | Largest temporary allocation |
|---|---:|---:|---:|---:|
| 3 | 57 | 8 | 512 | 3,438 |
| 4 | 247 | 10 | 2,048 | 37,754 |

The [devices](devices.json) give a nonabelian representation for every deletion. The verifier checks a linear bijection f of native labels, a noncommuting pair and all signed products. Every retained triple has product +I, the omitted one has −I. A bijective binary f guarantees distinct Pauli vectors and all shift functionals, as in the contract. These devices are inherited from the previous Last Triple calculation and checked again here.

The abelianization already has order 2^(r+2). Noncommutativity and the upper bound therefore force equality in the group bound. The commutator subgroup has order two. Its nonidentity element J is central because conjugation preserves that subgroup. The checked Pauli representation sends J to −I.

### Deciding an arbitrary collection of additions

In any irreducible zero-support block J acts as +I or −I. The first case gives commuting observables. In the second the exchange signs agree exactly with the checked Pauli representation, since every commutator is 1 or J. In particular a new noncommuting pair in that representation rules out every such block.

Assume all added pairs commute in the checked representation. Write a binary unknown per label for changing its sign. Each old or new triple gives an equation whose right side is its product sign bit in that representation. A solution gives a calibrated floor device. Conversely, if any J=−I block satisfies the added triples, take any incidence dependency of the combined list. Sorting the corresponding product gives the same sign in that block as in the checked representation. It must be positive in the block. Thus the sign equations are consistent by binary elimination. This argument does not assume a Pauli form for an arbitrary device.

If the sign system fails, all blocks have J=+I. Then m orthogonal labels are simultaneously diagonal on the zero support, requiring dimension m. The classical construction attains it. This proves the two possible costs without a gap assumption.

The old sign freedom has dimension r+2. The r native linear flips cancel on every compatible triple. The two remaining bits give four assignments, encoded 0 to 3. The [checker](extensions.py) verifies that for its fixed choice of basis, every addition preserves one of just four subsets of these assignments.

| Bit mask | Surviving assignments | Effect |
|---|---|---|
| 15 | 0,1,2,3 | Always harmless |
| 3 | 0,1 | Requires the first sign choice |
| 12 | 2,3 | Requires the second sign choice |
| 0 | None | Fails alone |

The removed triple itself has mask zero. Intersect masks to evaluate any collection. An empty intersection requires either a zero mask or a conflicting pair. Of the 304 starting deletions, 166 allow only the two constant masks and 138 admit opposite sign choices. Hence the bound of two is attained.

### Exact counts

| n | One-step decisions | Remain at minimum | Fail commutation | Fail sign | Pairs failing only together |
|---|---:|---:|---:|---:|---:|
| 3 | 14,763 | 6,604 | 5,712 | 2,447 | 160,972 |
| 4 | 1,261,923 | 643,424 | 359,040 | 259,459 | 212,497,296 |

Pairs are unordered and counted separately for each starting deletion. Multiply the counts of masks 3 and 12 for each start, then sum. The single-addition columns include restoring the removed triple.

For a fixed start, each assignment allows all subsets of its permitted additions. The checker counts the union of the four families by inclusion-exclusion over 15 nonempty assignment sets. There is no double counting of affordable menus across different deletions, because their overlap contains the full expensive family. If s is the original family size and U is the compatible universe, the number of distinct menus containing at least s−1 of the original triples is (s+1)·2^(|U|−s). The results are 58·2^258 and 248·2^5108. [Exact totals and per-deletion masks](continuations.json) store large integers as decimal strings.

## The Zero Form Collision Theorem

The native alternating-form space E, including all its singular members, does not determine β for arbitrary triples. The [26-triple selection](lines.json) and the [57-triple selection](sharp57.json) both have native constraint rank 15 on six bits. Thus E={0} in both cases. The second costs 64 by the proof above. The first costs 16.

For the latter, [verify.py](verify.py) checks the [signed permutation](zero.json) of all 64 three-qubit Pauli words. Its block at zero has the correct orthogonality and products. Install it in direct sum with the ordinary eight-dimensional Pauli block on each station, using transposes on the right. Use only the first block at zero and only the second block with a shift at nonzero offsets. The detectors are fixed and both blocks count. The [doubling gap](Contract.md) gives the matching lower bound. This distinguishes even the full homogeneous native solution space from the original labeled relationships.

The general problem left here is to calculate β efficiently when the product factorization fails and the zero-support group gives no usable central rank bound. These calculations do not establish that every unrestricted optimum is a power of two.

## Calculator for other selections

Run `python3 central.py 3 central16.json` with a C++17 compiler. [central.py](central.py) first constructs a finite word table when possible. For each pair of generators it computes the row for their commutator (ab)², then compares its product on both sides with every generator. One comparison per distinct commutator row suffices. Equality of rows is a proof of word equality. This establishes centrality without assuming that the compatible triples imply the disjoint products.

Next it computes W by binary elimination. Coordinates of its label symbols are their evaluations against a basis of the incidence kernel with the identity coordinate fixed to zero. It enumerates admissible forms on both W and the native label space. The maximal lifted rank gives a lower bound as above, the maximal native rank gives an upper bound. The answer is exact whenever the two bounds meet, allowing also the calibration floor. The finite implementation accepts one through four cells. The default limits are 60,000 allocated rows and 16 free bits per form search. A row limit, form limit, unproved centrality or rank gap gives no exact β in this calculator. The mathematical criterion itself is independent of these limits.

Five additional generated examples leave out at least one canonical disjoint product. Their full relationship lists are generated by retaining compatible products of positive Pauli sign after a binary projection. Verification uses the triples alone. The three-cell cases cost 8 and 16, and the four-cell cases cost 16, 32 and 64. In the [141-triple case](central16.json), both maximal ranks are four. Hence β=64/4=16. The disjoint-cell theorem excludes that cost if all disjoint products are forced.
