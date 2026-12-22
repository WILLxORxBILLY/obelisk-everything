# The Twenty-Four Dimension Theorem

Let M be the [26 original triples](../lines.json). For t among the 42 direct additions with sixteen forced sectors in [the previous computation](../direct-prices/rows.json),

    β(M ∪ {t}) = 32     for (7,57,62) and (20,42,62)
                = 24     for all forty others, including (1,32,33).

The experiment is exactly [Contract.md](../Contract.md), with n = 3, m = 64, q = 8. These are direct prices with no common future added. Lower bounds allow arbitrary quantum devices, including mixtures. Every upper construction is central. Thus there is no noncentral advantage anywhere in this list. The [separate five-cell example](GAP.md) shows the limitation of that conclusion.

[42 certificates](exact.json) · [First pass](certify.py) · [Output](results.log) · [Independent replay](verify.py) · [Output](verify.log) · [Two exceptions](exceptions.py) · [Output](exceptions.log)

## The Orbit Obstruction Theorem

Restrict the detector families to the spans of their used supports as in the [native gap proof](../Contract.md). Call an irreducible block good if it obeys all the requested products. At zero every participating block on both sides is good. Twisting by native signs preserves goodness since every triple sums to zero. Write a for a block size and H for the subgroup of twists implemented on the block by unitary conjugation. Put h = dim H.

**Any good block satisfying even just M obeys a·2^(6−h) > 16.** The left side is the total size of one copy of each inequivalent twist. This is a restriction on a single block, even when most of its twists are absent in the device.

*Proof.* By irreducibility the implementers of H multiply projectively. Choose phases making them involutions. Their commutator form has rank 2p and radical dimension h−2p. Symplectic elimination puts their paired part in standard Pauli form on p qubits, with multiplicity. To see this, diagonalize the commuting Z generators and use products of the X partners to identify their eigenspaces. The remaining radical generators act on the multiplicity space. Each of their joint signs occurs equally often, since conjugation by the label detectors flips them according to all characters of H, by nondegeneracy of the calibration. Therefore 2^(h−p) divides a.

Suppose the asserted inequality fails. Then 2^(6−p) ≤ 16, so either p = 2 or p = 3.

### Two symplectic pairs (p = 2)

Here a = 2^(h−2) and all radical sign spaces in the multiplicity factor are lines. In the paired factor each joint conjugation character has a unique Pauli word up to scalars. Thus a detector is that word tensored with a permutation of the radical lines weighted by unit phases. The two-qubit word address f(x) and the radical shift are linear in x, dual to the chosen basis of H. Complete these independent coordinates to six by extra shift bits so the total shift s has two bits. Tensoring each detector with the corresponding X translations on the extra bits preserves every product. We now have four slots and a linear isomorphism x ↦ (s(x), f(x)).

We can fix one binary basis for the two shift bits for each kernel. Another choice simply permutes the slots. Choose any linear section of s. If f is nonzero there, conjugate separately on slot i by a Pauli with address f(section(i)). This subtracts f(section(s(x))) from the word address, with the remaining scalar absorbed by the arbitrary phases. Only the nonsingular alternating form on ker s matters. In any coordinates u on this four-space, the word multiplication factor may be taken to be (−1)^b(u,v), where b is strictly triangular and b+bᵀ is that form. Indeed take ordered products of involutory representatives of a basis. Swapping generators gives just the triangular signs. This choice of words need not be Hermitian since their phases are free.

Write uₓ for the coordinate of x after subtracting the section. Let θₓ(i) in R/Z be the phase in turns when applying Aₓ from slot i. The square and the product A_y A_x = A_z require the following congruences for all i.

    θₓ(i) + θₓ(i+sₓ)                    = b(uₓ,uₓ)/2
    θₓ(i) + θᵧ(i+sₓ) − θ_z(i)           = b(uᵧ,uₓ)/2

There are 651 choices of shift kernel, since each two-dimensional row space has six ordered bases. The search takes one. Of the 64 alternating forms on four bits, 28 have full rank. [Integer elimination](phases.py) finds no compatible full-rank choice. The [independent implementation](verify.py) uses a different section, basis, equation order and pivot rule, carrying integer combinations explicitly. For every one of the 18,228 choices it verifies a sum with identically zero left side over the integers and right side one half modulo one. This excludes arbitrary continuous phases. No reduction of the unknown phases modulo two is made.

### Three pairs (p = 3)

Here h = 6 and a is 8 or 16. The detector must be a Hermitian Pauli P(fx) on three qubits times a Hermitian involution Dₓ of dimension one or two. We can repeat a one-dimensional factor twice. The exchange form K on native letters is nonsingular. A two-dimensional involution is either scalar or a signed unit Bloch direction. Let uₓ be one for a direction, zero for a scalar.

On a line with K(a,b)=0 there must be zero or two directions and in the latter case their unoriented axes agree. On a line with K(a,b)=1 all three must be directions giving a mutually perpendicular frame. Both statements follow by multiplying the two Pauli factors and using the dot and cross product formula on the last qubit. In particular u_a + u_b + u_c = K(a,b) modulo two. We only impose these conditions on M.

[axis.py](axis.py) solves the binary equations and forces all three flags on anticommuting base lines. Of 2,465 possible form and flag patterns, 838 lead to a direct axis contradiction after identifying equal directions and using uniqueness of the perpendicular to two orthogonal lines. One can merge more axes than the initial equations specify only when equality is forced. Unforced coincidences do not invalidate the following test.

M has a single incidence dependency, using zero-based rows 9, 10, 12, 14, 15, 16, 18, 24. Multiply the corresponding triple words in order. Each letter occurs evenly, so all individual signs cancel. On the paired factor the product is the sign obtained by sorting the letters with exchange K. On the last qubit every commuting triple contributes identity after stripping the individual signs. Each perpendicular triple contributes i times its orientation. In all 1,627 remaining patterns, each unordered frame of forced axis classes occurs evenly in the dependency. The unknown frame orientations therefore cancel. One need only count the parity of the permutation into sorted axis order for each frame and multiply the factors of i. The combined answer is −I for every pattern. All eight requested products would give +I. The [replay](verify.py) separately enumerates flags as a quadratic refinement of K plus an incidence character. This eliminates p = 3 and proves the orbit obstruction. ∎

## The Offset Budget Theorem

For any selection containing M, suppose at least nine labels including identity commute on every good block and their verified products force at least sixteen sectors whenever all participants are good. Then β ≥ 24.

The sector condition here is the [Missing Product Theorem](../direct-prices/README.md#the-missing-product-theorem). Its hypothesis and the nine-label minimum are checked for all 42 by [verify.py](verify.py). The same conclusion applies at a nonzero offset if only good blocks participate. The local marginal still makes the detectors orthonormal there by transfer, and all the identities hold in those blocks. At zero both sides therefore require at least 16 good dimensions.

**Proof.** Suppose the budget on each side is at most 23. Call the other blocks bad. Their total dimension on each side is at most seven. Fix an offset. Each participating pair has equal size a and matches up to twist, so the two blocks of a pair have the same status. Count each pair once even if several pure components use it. Assign credit a to each good pair, and min(16,7+a²) to each bad pair.

If every pair is good, the sixteen sectors force credit at least 16. If any pair is bad, the nine labels have Gram rank at least nine. Their restriction to each good block lies in an at most a-dimensional diagonal algebra. In a bad block the entire matrix space has dimension a². The sum of these dimensions over participating pairs is an upper bound on Gram rank, including for mixtures and repeated blocks. One extra seven suffices, so the credits give at least 16 in this case as well. Thus **64 × 16 = 1,024 credits are necessary**.

For a given pair the transferable offsets lie in one coset of H. For each size a and status let N be the largest 2^h with 0 ≤ h ≤ 6 such that 2^ceil(h/2) divides a, and for good blocks also a·2^(6−h)>16. Divisibility follows from the paired decomposition, and the extra inequality was just proved. For multiplicities l,r on the two sides, total credits of this type are bounded above by

    N × credit × l r ≤ N × credit × (l²+r²)/2.

It suffices to bound each one-sided sum. With exactly b bad dimensions, maximize the corresponding sums over integer partitions of at most b bad and 23−b good dimensions. In order b = 0 through 7 the bounds are

    969, 976, 845, 872, 905, 912, 909, 916.

The first pass uses partitions directly. The second uses dynamic programming on sizes and multiplicities. Their maximum 976 is strictly below 1,024. This proves the claimed lower bound without assuming full support, common signs, or irreducibility of either station. ∎

## The Two Exceptional Triples Theorem

For t = (7,57,62) or (20,42,62), the zero support alone requires 32 dimensions.

**Proof.** Retain M plus t, dropping (12,49,61). There are 33 nonidentity labels. The involutions of this smaller presentation have central commutators. Here is the finite derivation in [core.py](core.py) and [exceptions.py](exceptions.py). Start from the empty word, growing right multiplication by the letters. A table entry i·a=j enforces j·a=i. If i·b=k and ac=b is a selected relation in any order, enforce j·c=k. Merge targets of equal entries, propagating their existing edges. Each new node denotes a word and every identification follows by equality of words. A complete table closes in 1,024 rows for each case. For every x,y,z the entries reached by xyxyz and zxyxy from the empty word coincide. Only these derived identities are needed. No faithfulness or group order assumption enters.

Split the zero support into irreducibles for these 33 letters only. Each has a scalar exchange form on the eight-dimensional binary quotient. The two-dimensional space of allowed forms has three nonzero members, each rank six. Thus the block sizes are 1 and 8. Include identity for 34 labels. For each nonzero form its radical has three nonzero elements, all represented by differences of these labels. The three sets of nonzero radicals are pairwise disjoint. The [saved calculation](exceptions.log) includes them, the coset histograms, and a common set of twenty labels separated modulo every radical.

On a block the Gram contribution is a positive weight times the normalized trace Gram matrix, since the marginal commutes with the letters. Distinct radical cosets are orthogonal by conjugation. Each coset contributes a rank-one matrix of signs with nonzero eigenvalue equal to its cardinality.

* If only scalar blocks occur, orthogonality requires 34 dimensions.
* If scalar blocks occur with at least two size-eight blocks, restrict to the twenty separated labels. The scalar contribution is a positive multiple of the identity there. Hence at least twenty scalar dimensions are needed in addition to the sixteen.
* With exactly one size-eight block the remaining Gram matrix is I − wG, w positive and G the normalized trace Gram of that block. The largest coset size is three and at most two cosets reach it. Positivity forces w ≤ 1/3. The remainder has rank at least 32, so scalar blocks alone then cost at least 32.
* If no scalar blocks occur, choose any occurring form. For each nonzero radical element use a representing pair. All other forms contribute zero to that off-diagonal entry. Within the chosen type the pair product is a scalar sign times a fixed word of that radical degree. Choose words for a radical basis using the same letter order on every block of that type. Phase them to be commuting involutions. The phase and all reordering signs depend only on the form. Orthogonality of the three pairs makes the two basis expectations and their product expectation vanish conditionally on this type. Fourier inversion forces all four joint signs to occur with equal conditional weight. Each irreducible block has just one such sign pair. At least four size-eight blocks are needed.

This proves the stronger bound. ∎

## Attainment and status

For forty rows, the flag field of [exact.json](exact.json) gives distinct signed **four-qubit** words on the selected labels, including identity. Extend to an injection of all 64 labels into the 256 words, realizing zero offset in dimension 16. Use a second, ordinary three-qubit block for every nonzero offset. The same detectors are direct sums for all offsets. Total cost is 16 + 8 = 24. For the other two rows, shift gives a five-qubit injection whose native addresses factor linearly through the word span. Extend to missing labels by preimages and use Pauli shifts, as in the [direct price proof](../direct-prices/README.md#the-direct-price-theorem). Both upper constructions have central commutators. The explicit signs, multiplication, shifts and coverage are replayed in [verify.log](verify.log). The exact results follow.

The method also gives a reusable test. Compute the offset multiplicity bounds once for the fixed core. For an extension, verify a qualifying commuting set and a four-qubit injection to conclude 24 immediately. A failure of either certificate is inconclusive. No efficiency guarantee is made for discovering the certificates on arbitrary inputs.
