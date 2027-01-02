# One relationship at a time

For the [26 original triples M](../lines.json), take just **M ∪ {t}**, with no further additions. Use the [fixed experiment and native gap](../Contract.md) with 64 labels and q = 8. β counts local dimension on each side. Central means all pair commutators are central on the used detector space. Common means every pair has a single scalar exchange sign throughout that space.

[Interactive product map](map.html) · [Generator](check.py) · [Run](results.log) · [All witnesses](rows.json) · [Independent verifier](replay.py) · [Replay](replay.log)

## The Direct Price Theorem

| Unrestricted result | Count | No fresh label | One fresh | Two fresh | Three fresh |
|---|---:|---:|---:|---:|---:|
| β = 16 | 158 | 0 | 27 | 99 | 32 |
| β = 32 | 14 | 14 | 0 | 0 | 0 |
| β = 64 | 10 | 10 | 0 | 0 | 0 |
| 16 ≤ β ≤ 32, unresolved | 107 | 8 | 99 | 0 | 0 |

All 289 were already known to change price **in a suitable future** by the [Two Completions Theorem](../RESULTS.md#the-two-completions-theorem). The extra relationships used in that argument are absent here. The 158 unchanged direct prices illustrate the distinction.

**Proof.** The native commutation and sorting equations on M have rank 15 on 15 bits, checked afresh in replay.py. By the [Native Rank Theorem](../Contract.md) every price here is at least 16, and the classical construction there always gives 64.

For each flag certificate the recorded signed three-qubit words are distinct, include identity and multiply correctly on every selected line. Extend the injection to a permutation of all 64 words. Use that block at zero and a second standard three-qubit block at every nonzero offset, as in the [Separating Form Theorem](../../beta-relations/README.md#the-separating-form-theorem). This costs 16 and is central.

Each shift certificate gives signed five-qubit words. The rank of their unsigned span is unchanged on adjoining the corresponding native addresses to the words. Thus the addresses are the image under a linear map from the span, surjective since the addresses in M span all six coordinates. For missing labels choose any preimages. Distinct addresses ensure distinct words. Every native offset character pulls back to a linear functional on this span, extends to all ten bits and hence is implemented by Pauli conjugation by nondegeneracy. The maximally entangled state shifted accordingly, with transposed observables on the right, realizes the table. The recorded signs enforce the selected products. This costs 32. The verifier computes multiplication directly in X-before-Z order. The lower bounds 32 and 64 follow from the next argument. ∎

## The Missing Product Theorem

Work on the marginal support at zero. A verified commuting set L containing identity gives a binary vector space H on its symbols, setting identity to zero and identifying sums for verified equal products. Every vector represents a commuting involution. The map H → native addresses is well defined by XOR, because all the equalities used preserve XOR. The verifier checks that its rank equals dim H.

Start with D = L + L in H. Include also any sum a + b + c + d of symbols of L for which the table proves

    A_a A_b = A_e A_f,     A_c A_d = A_f A_g,     e ≠ g.

The intermediate labels e, f, g need not be in L. Every nonzero vector so covered has expectation zero. For pairs this is orthogonality. For a four-term sum, adjacent involutions cancel to give A_e A_g. No reordering of the intermediate letters is needed. If coverage is complete, expanding the joint sign projectors of a basis of H gives 2^dim H nonzero orthogonal projections, each of probability 2^(−dim H). Thus β ≥ 2^dim H. The independent replay closes equalities by inversion, transitivity and the rule ab = cd ⇒ ca = db for involutions. It checks all commutations, the rank and full coverage. No scalar exchange hypothesis enters.

For **t = (5,17,20)** the 22 commuting labels have 63 pair sums in the six-dimensional space. The missing address is 54. The line (11,53,62) already belongs to M. Therefore the product of 8, 11 and 53 equals the product of 8 and 62 and has zero expectation. The same certificate closes all ten 64 cases. Two of the fourteen 32 cases need an analogous extra sum. See [the row list](results.log). ∎

## The Central Dichotomy Theorem

For arbitrary n ≥ 1 in this experiment, a **central** device of cost at most 2q exists if and only if at least one of these tests passes.

1. A common scalar exchange device of cost at most 2q exists.
2. A signed permutation of the q² Pauli words on n qubits, fixing identity, realizes every requested product at zero.

The first test has the [Two-Register algorithm](../RESULTS.md#the-two-register-theorem). The second admits the two-block flag construction above. Neither test prescribes a bilinear law on native addresses.

**Necessity.** Use the [Central Block Theorem](../RESULTS.md#the-central-block-theorem) and [transfer argument](../Contract.md). Blocks have power-of-two sizes. Each matched pair has equal size and the same exchange matrix J on the two sides. Every participating block has some match. At each offset, the sum of squares of participating left block sizes is at least m = q² by orthogonality of the m label operators. A block of size q participating at zero with distinct words gives test 2, since they exhaust the m available words. A single participating q block on one side at zero necessarily has distinct words by orthogonality.

* A block of size 2q fills the budget and forces a single law, test 1.
* If every block is smaller than q, each pair covers at most m/4 offsets by the twist divisibility argument in Contract.md. With sizes aᵢ and bⱼ and Nᵢⱼ the number of offsets actually using each pair, we have

      m² ≤ Σ Nᵢⱼ aᵢ bⱼ ≤ (m/4)(Σ aᵢ)(Σ bⱼ) ≤ m².

  Equality forces every pair to participate, so every block shares its J, giving test 1.
* Otherwise both sides have a q block. A side with only one q block has remaining blocks of total size at most q and individual size at most q/2. Their squared sizes sum to at most m/2. Thus the q block participates at every offset. If each side has only one q block, their pair covers every offset. All native twists are then implemented on that block and the m nonzero operators (including identity) have distinct conjugation characters. This gives test 2. If just one side has two q blocks, only q blocks can match across sides, so the single q block on the opposite side suffices at zero, again test 2.
* With two q blocks on each side, equal J on the left gives test 1. With distinct J there is only one possible partner per block. If test 2 fails, any zero participant must have a collision. Both blocks must participate at zero and both have collisions. At any offset a single participating block would violate orthogonality. Therefore both fixed pairs cover every offset. Full native twists again force distinct characters and forbid collisions. ∎

**Application.** The [common index](../indexer.py) and [saved run](../index.log) give 85 successes. For test 2, a Pauli permutation restricts to an alternating form of rank six on the active quotient for M. Indeed its 36 distinct images including zero span six bits. Commutation and product signs enforce the quotient equations. All eight possibilities were enumerated by [scan.cpp](../scan.cpp) and [pool.py](../pool.py) with [counts](../pool.log) and [forms](../forms.json). A given form determines the active words up to symplectic coordinates, since the map onto the six-dimensional space has kernel exactly its radical. A coordinate change preserves sign solvability by the sorting test in the [Relationship Quotient Theorem](../RESULTS.md#the-relationship-quotient-theorem).

For each t, check.py tries all eight forms. With no fresh labels it checks the product and the binary sign system. With fresh labels it checks all ways to use available words until a compatible triple is found. A fresh sign then absorbs the product phase. This gives 158 successes, including every common success. Thus **exactly 158 of 289 allow central cost 16**. The 73 additional successes separate common from central signs. This count uses the earlier exhaustive form and index computations. The independent replay verifies the unrestricted price intervals from witnesses alone, without assuming the searches exhaustive.

## The Saturated Offset Theorem

In **42** of the 107 unresolved cases, the verified commuting space has dimension four. If a device costs 16, then its zero-offset marginal support on each side is full and all sixteen joint eigenspaces are lines. The zero-support product identities now hold globally. Transfer gives the same commuting labels on the right at zero. At any other offset, orthogonality still holds for the labels in the marginal expectation by transfer. Thus the same coverage argument again forces sixteen occupied lines on each side, with uniform probabilities.

For each offset take any nonzero pure component. Its coefficient matrix intertwines the two detector families up to the prescribed signs. If this matrix is singular, one must still justify a unitary implementation. In the joint bases each column can have just one nonzero position, prescribed by the shift of the four joint signs, and those positions form a permutation. Full marginal support ensures that across all components every position occurs. A generic linear combination avoids the finite union of proper hyperplanes where any one prescribed entry vanishes. Its polar unitary still intertwines, since the positive factor commutes with the right family. Dividing by the zero-offset intertwiner implements each native twist on the left.

Consequently **all 64 twists can be taken as permutation matrices with phases** in the same joint basis. The permutations are translations of the four sign bits, determined exactly by restriction of the native character. Only phases remain undetermined in these implementers. No claim of a common scalar multiplication law for the implementers or the detectors is required. ∎

## Next test

Start with (1,32,33), one of the 42. Use translations on the sixteen joint lines to constrain the detector entries. Either exhibit an exact 16-dimensional realization, which the central dichotomy would exclude from the central class, or give a phase-independent contradiction. A contradiction at 16 alone does not prove 32. The other 65 unresolved cases have only eight sectors certified by this calculation. Neither search failure nor integer dimension alone excludes intermediate costs.

## Reproduction

Run from this directory with the parent study present.

    python3 -B check.py > results.log
    python3 -B replay.py > replay.log

The second command needs only rows.json, ../lines.json and the Python standard library. These are written mathematical proofs with finite checks. No new Lean verification or priority claim is implied.
