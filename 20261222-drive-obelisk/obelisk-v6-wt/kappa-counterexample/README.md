# The Split Offset Theorem

**κ is not universal.** The [26-triple witness](witness.json) has three cells. Its cheapest signed Pauli lift uses five qubits per station. The unrestricted optimum is **four qubits**, or D = 16. This is the least possible cell count and the least possible common device dimension for a strict separation. The menu is inclusion-minimal. A global minimum in the number of triples is unknown.

**The gap is unbounded.** With the cross-copy tests below the signed cost grows as 5t qubits and the exact device cost grows as 3t+1. [Proof for all t](#the-unbounded-gap-theorem)

[Interactive 3D experiment](index.html) · [Exact device check](device.log) · [Quotient enumeration](audit.log) · [Second enumeration](full.log) · [All deletions](certify.log) · [Previous definitions and proofs](previous/README.md)

## What breaks

A single graded Pauli encoding must preserve the identities of **all** shifts while realizing every chosen product on the same space. The original [contract](previous/README.md#the-contract) requires the products on the occupied support at zero offset only. A different source support may carry the other offsets. Both stations can realize that distinction internally, without receiving an offset as an extra input.

For n cells put q=2ⁿ and V=F₂^(2n). Write each cell as two bits. B is the sum of cross products within each cell modulo two. Put χₓ(d)=(−1)^B(x,d). The source prepares any state ρ_d before the questions arrive. With fixed binary single-question operators Aₓ and Cᵧ, require

    Tr ρ_d (Aₓ ⊗ Cᵧ) = [x=y] χₓ(d)     for every x,y,d,    A₀=C₀=I.

No communication or free shared resource is allowed. On a selected compatible line {a,b,c} with a+b=c and B(a,b)=0 at d=0, Alice can return two answers while Bob challenges either answer or their product using his unchanged single detector. All three challenges must succeed perfectly. D bounds the entire Hilbert dimension at each station. This theorem allows mixed states, dimension budgets that are not powers of two and arbitrary quantum detectors. The proof uses the original [signed lift definition](previous/README.md#the-signed-lift-theorem).

## The explicit device

Use decimal labels 0…63, added by XOR. Each base-four digit 0,1,2,3 means I,X,Z,Y respectively. Write Pₓ for this three-qubit Hermitian Pauli word. Number the selected triples in reading order, one row at a time.

    01  05 43 46      02  07 19 20      03  07 32 39      04  08 34 42
    05  08 35 43      06  09 33 40      07  09 39 46      08  11 32 43
    09  11 53 62      10  12 19 31      11  12 35 47      12  12 49 61
    13  13 17 28      14  13 32 45      15  13 33 44      16  15 19 28
    17  15 35 44      18  17 39 54      19  17 47 62      20  19 38 53
    21  19 42 57      22  21 35 54      23  28 40 52      24  30 42 52
    25  31 33 62      26  31 43 52

Read the permutation f from index zero across successive rows.

     0  1 45 44 53 46  2 22  9  8 36 48 60 61 17 16
    34 54 26 27 13 25 58 59 62 63 19 18 11 31 38 39
    55 35 15 14 24 12 47 33 43 42  6  7 30 10 41 50
    21 20 56 57 32 52 23  3 28 29 49 37 51 40  4  5

Set Sₓ = εₓ P_{f(x)}. The negative signs occur precisely at 11,19,28,31,33,38,40,43,53,54,61. Then SₐSᵦ=S_c on each listed line. This is a finite identity checked with [explicit complex matrices](device.py). The permutation fails linearity already on 1,4,5 since 1 XOR 53 = 52 while f(5)=46. All labels still have distinct images.

Give both stations the local direct sum ℂ⁸ ⊕ ℂ⁸. Permanently install

    Aₓ = Sₓᵀ ⊕ Pₓᵀ,         Cᵧ = Sᵧ ⊕ Pᵧ.

Let Φ₈ be the normalized maximally entangled vector of dimension eight. At d=0 prepare Φ₈ in the first-first summand. For d≠0 prepare (I⊗P_d)Φ₈ in the second-second summand. The block choice is a counted, correlated, local two-valued flag. There are exactly sixteen local dimensions, including the flag. No detector receives d or changes with it.

For zero, normalized trace gives Tr(SₓSᵧ)/8=[x=y]. For nonzero d it gives Tr(PₓP_d PᵧP_d)/8=[x=y]χₓ(d). At zero the joint projectors on Alice's first block are

    E_{i,j} = (I+i Sₐᵀ)(I+j Sᵦᵀ)/4,       i,j ∈ {−1,+1}.

The two involutions commute, and their product equals S_cᵀ. The joint effect transfers to Bob's corresponding eigenvalues i,j,ij. Complete the POVM on the unused second block, for instance by always outputting (+1,+1) there. No joint test is required there. The [exact replay](device.log) checks 262,144 correlations on the actual 16-dimensional operators, including neutral questions, and all 936 joint-effect challenge identities. It uses unnormalized Gaussian integer entries and exact equality.

A useful detail for the explorer is that the first block by itself also realizes sixteen shifts. They are precisely the d admitting t with B(f(x),t)=B(x,d) for every x, as enumerated in the replay. This criterion is necessary even for arbitrary states on that block. A nonzero intertwiner must simultaneously be an eigenvector of conjugation by every Pauli. Those eigenspaces are the one-dimensional spans of the Pauli words. The exhibited device uses this first block only at zero.

## Why κ is exactly five

Work with the 35 labels used in the menu, which span all six original bits. Take one binary symbol for each, quotient by the 26 line sums, and call the resulting space W. The degree map π sends each symbol to its original six-bit label. Unused labels cannot weaken the restriction on W. Conversely a lift on W can extend to them by choosing any preimages of their degrees.

The line matrix has rank 25. Thus dim W = 10. There is one independent even-incidence dependency. In one-based line IDs it is

    10, 11, 13, 15, 16, 17, 19, 25.

A signed lift has an alternating commutator form K on W. Each selected pair must have K=0 on that pair. Sorting the concatenated words of the dependency cancels every letter twice and must incur total swap charge zero. The individual sign choices cancel from that condition. Conversely these tests suffice for sign solvability by binary elimination. See the [signed lift proof](previous/README.md#the-signed-lift-theorem). The cost of K is

    u − rank K / 2,        u = rank of the stacked maps (K, π).

**Short exclusion certificate.** Any encoding on at most four qubits has an image of dimension u between six and eight after discarding unnecessary radical directions. Its coordinate functionals span a subspace of W* containing the six native coordinates. The quotient by those six coordinates has dimension four. Hence the possible extra subspaces of dimensions 0,1,2 number 1,15,35. The last count is 15·14/6, because each two-plane has six ordered bases. Representatives differing by native coordinates are related by an invertible shear. Changing the basis of the extra subspace also preserves every constraint and rank.

On an image of dimension u in an eight-dimensional symplectic space the radical has dimension at most 8−u, so the restricted form needs rank at least 2u−8. The [short checker](audit.py) solves the line and swap equations on every candidate image and enumerates their kernels.

| u | Images | Required rank | Attained ranks with multiplicities |
|---:|---:|---:|---|
| 6 | 1 | 4 | 0 × 1 |
| 7 | 15 | 6 | 0 × 15, 2 × 45 |
| 8 | 35 | 8 | 0 × 35, 2 × 645, 4 × 742, 6 × 50 |

All 1,533 image/form pairs fail. This counts pairs, so a degenerate form can occur on multiple images. A [separate calculation](full.py) uses the previous untruncated implementation on W itself. Its 19 free form bits yield 524,288 admissible forms. The cost histogram is 142,786 at five, 296,990 at six, 79,524 at seven and 4,988 at eight. No form costs four or less.

**Attainment.** Append two X coordinates to Sₓ using bits 1 and 4 of x, numbering bits from zero. Explicitly take Sₓ ⊗ X^(x₁) ⊗ X^(x₄). The extra bits are linear, preserving every requested product. The eight coordinate functions consisting of f's six bits and these two bits span all native coordinate functions. Thus each native shift character is implemented by a Pauli on the five qubits. [The certificate](encodings.json) contains all 64 shifts and all signed labels. [The checker](certify.py) verifies every pairing and line. Together the bounds give κ=5.

## Why sixteen is optimal

Here is a direct specialization of the [doubling gap](previous/README.md#the-doubling-gap-theorem). Suppose both dimensions were at most fifteen. Perfect equal-label correlations imply, for each pure component ψ at d,

    (Aₓ ⊗ I)ψ = χₓ(d)(I ⊗ Cₓ)ψ.

This follows by equality of the contraction norm bounds. The detectors are involutions on the total used space, each marginal support reduces them, and the 64 left operators are orthogonal for the marginal state by transfer. In particular their restrictions to participating blocks are linearly independent. The joint challenges force exact products on the zero marginal support by sharpness of the compressed marginals.

Split each detector family into irreducible summands. In coefficient matrix notation a nonzero block S of a pure component satisfies Aₓ S = χₓ(d) S Cₓᵀ. Both positive products with its adjoint are scalars by irreducibility. Thus a participating pair has equal sizes a and S is a scalar times a unitary. A fixed pair can occur only within one coset of its stabilizer H of sign twists, the subgroup of offsets implemented by conjugation on the left block.

If h=dim H, its unitaries are unique up to phase and form a projective representation. Normalize them to square to identity. Their scalar commutators are signs defining an alternating bilinear form. Splitting off symplectic pairs and retaining their first vectors and the radical gives at least ⌈h/2⌉ independent commuting implementers. Every nontrivial product has trace zero since some detector conjugates it to its negative. Expanding their simultaneous sign projections shows 2^⌈h/2⌉ divides a. Thus a≤7 implies at most sixteen offsets per pair.

At each offset the sum of squared participating left block sizes must be at least 64 by orthogonality. Counting a left block repeatedly for different right partners only increases the bound. If all participating sizes were at most seven, the sum over offsets would satisfy 4096 ≤ 16·15² = 3600, impossible. A block pair of size at least eight is therefore present and unique. All remaining dimensions on each side sum to at most seven, insufficient at even one offset. The large pair participates everywhere, so h=6 and a=8.

On this eight-dimensional block the 64 left detectors have distinct twist characters and hence form a full matrix basis. Products have the summed character and are scalar multiples of the corresponding labeled detector. Commutator signs give a nondegenerate alternating form on the six native bits, because the only matrices commuting with that basis are scalars. The selected products hold on the block by projecting the zero-support identities onto its invertible intertwiner. This contradicts the u=6 row, where only the zero form survives. Thus D≥16.

## The Eight-Line Deletion Theorem

Removing any one of the eight dependent lines gives κ=3 and D=8. Removing any one of the other eighteen gives κ=4 and D=16. There are no other outcomes under single deletion.

The first eight deletions have explicit three-qubit encodings. For any of the other eighteen the same dependency remains. The direct six-bit commutator equations have no rank-six solution, checked by the first stage of [audit.py](audit.py) on each deletion. A four-qubit lift is explicitly certified. The doubling gap gives the matching dimension bound. For every deletion [certify.py](certify.py) constructs the Pauli basis, solves the signs and checks the full shift pairing. Entry zero of [encodings.json](encodings.json) is the intact five-qubit lift and the other entries are indexed by omitted line.

The stronger inclusion-minimality claim follows by monotonicity. Any proper subset fits on four qubits. Whenever κ=3 the orthogonality bound is exact. Whenever κ=4 the doubling gap forces D=16. Hence every proper subset satisfies D=2^κ.

For one cell there is no nontrivial compatible line, and one qubit attains the lower bound. For two cells the [complete classification](previous/README.md#the-two-cell-calculation) gives equality on all 32,768 menus. Its [operator certificates](previous/Menus.lean) and census can be replayed here. At any higher cell count q≥16, and the floor is always attained by a signed lift if attained at all, as in the doubling argument. This proves minimum cell count and minimum common dimension for a counterexample.

## The One-Flag Theorem

Write τ for the minimum common dimension of the zero-offset problem alone, including its single table and all the joint tests. For every menu,

    τ ≤ D ≤ τ + q,          q = 2ⁿ.

Restriction gives the first inequality. Add a q-dimensional standard Pauli block on each side for every nonzero offset, as in the witness, to get the second. When τ=q this yields a dichotomy. The optimum is q if a signed lift reaches q and exactly 2q otherwise, by the doubling gap. This witness saturates the upper bound. Its zero-offset problem costs eight by orthogonality and the signed permutation.

## The Unbounded Gap Theorem

**For every positive integer t there is a menu on 3t cells with κ = 5t and D = 2^(3t+1).** The dimension ratio is 2^(2t−1). In particular there is no constant additive correction in qubits or constant multiplicative correction in dimension that makes the signed lift cost universal.

Take t copies of the 26-line witness on separate coordinate spaces. Keep each copy's internal triples. For every pair of distinct copies require every cross product between two nonzero labels supported on the individual copies. That is, require {x,y,x+y} when x is in copy i and y in copy j. These are compatible because the copies are orthogonal for B. Do not impose any other triples. The number of lines is 26t + 3969·t(t−1)/2. This changes the experiment from the [earlier copy theorem](previous/README.md#the-copy-pairing-theorem), which allowed sharing without these cross tests.

**Signed lower bound.** Restrict any common signed lift to the pure labels of the t copies. Pull its commutator form back to the abstract direct sum of their individual presentation spaces Wᵢ. Each restriction Kᵢ obeys the internal equations and sign tests. All off-diagonal pairings vanish because the cross products require commuting observables on the entire Bell support. Thus the pulled-back form is the direct sum of Kᵢ. The native degree map is also a direct sum, π=⊕πᵢ. Any relation among the physical images has zero native degree by calibration against all shifts and lies in the radical. This handles possible overlap between images of different copies. In particular, on the direct sum both the stacked rank and commutator rank add. The number of qubits is at least

    Σᵢ (rank [Kᵢ ; πᵢ] − rank Kᵢ / 2) ≥ 5t.

Tensoring t five-qubit lifts and assigning mixed labels their tensor products attains equality. It also supplies the required positive signs on all cross products.

**Unrestricted optimum.** Tensor only the first blocks to solve the zero problem on 8ᵗ dimensions. Give every mixed label its tensor word. Distinct labels remain trace orthogonal and the cross products hold exactly. This attains τ=q=8ᵗ. Supply all nonzero offsets through a second block of size 8ᵗ, using plain Paulis on all 3t cells. There is one two-valued local flag per station for the entire system. Since κ=5t>3t, the one-flag dichotomy gives D=2·8ᵗ. This proves the optimum for unrestricted devices.

| Copies | Cells | Signed qubits | Device qubits | Dimension ratio |
|---:|---:|---:|---:|---:|
| 1 | 3 | 5 | 4 | 2 |
| 2 | 6 | 10 | 7 | 8 |
| 3 | 9 | 15 | 10 | 32 |
| 4 | 12 | 20 | 13 | 128 |
| 8 | 24 | 40 | 25 | 32,768 |

[Product checks](copies.log) verify both cross constructions on all 3,969 pairs for two copies and check internal products and tensor span ranks through eight copies. The all-size statements follow from the direct-sum and tensor arguments.

## The Block Cover Theorem

There is a replacement invariant for the original contract that explicitly allows the active part of the memory to change. It gives an exact characterization, although the minimization over irreducible matrices is not a finite binary algorithm like κ.

Choose two finite lists of irreducible families of Hermitian involutions indexed by V with neutral identity. Call them Lᵢ and Rⱼ. Measure their costs by the sums of the block dimensions on each side. At offset d allow a pair only if its sizes agree and some unitary U satisfies

    Lᵢ(x) U = χₓ(d) U Rⱼ(x)ᵀ    for every x.

At zero also require the menu products on Lᵢ. To each allowed pair attach its normalized trace Gram matrix Gᵢ(x,y)=Tr(Lᵢ(x)Lᵢ(y))/dim Lᵢ. For every offset require the identity matrix of order 4ⁿ to belong to the convex hull of the allowed Gram matrices. Different offsets can use different weights. Let β be the minimum of the larger total dimension over such lists. Then **D=β**.

**Necessity.** Decompose a device as in the preceding proof. A nonzero coefficient block of any pure component is a scalar times a unitary intertwiner. At zero it inherits the required products. All single observables are block diagonal. Consequently cross terms between distinct block pairs drop out of expectation values. Each surviving pair contributes Gᵢ(x,y)χᵧ(d), weighted by the squared norm of the component in that pair and its ensemble probability. Dividing the target columns by their signs gives precisely the identity convex combination.

**Sufficiency.** Install the direct sums of the listed families. For each offset mix normalized coefficient matrices U/√a in the selected pairs with the specified weights, where a is their size. Transfer gives the target table. On every zero-active left block use joint spectral measures. Complete the pair POVMs arbitrarily on the rest. The same fixed device works throughout, with no external flag.

The example has two eight-dimensional families with identity Gram matrices. The first satisfies the products and the second supplies all shifts. κ charges for preserving all degree information inside one common Pauli encoding. β asks which blocks must coexist and which combinations can carry each offset. Whether a simpler finite combinatorial expression for β exists remains open.

## Reproduction and limits

Run **bash check.sh** with Python 3.9+ and NumPy. Add **--prior** with Lean 4.36.0 to replay the earlier small-cell bounds and control experiments. [Replay log](replay.log) · [browser checks](browser.log). The new dimension and block-cover proofs are written mathematics. Lean checks the cited earlier algebra and arithmetic. No publication priority is asserted.

The example was found by searching nonlinear permutations compatible with many selected products, solving the signs and pruning triples. An early pruning loop skipped some two-dimensional subspaces. The final witness uses the corrected enumeration, a count check on every dimension, a second computation over the full form space and explicit witnesses for all deletions. The exploratory reductions are excluded. The claim concerns exact finite memories with source states allowed to depend on the offset and joint tests required at zero only. Requiring one common occupied support or joint tests at every offset changes the question.

Open [index.html](index.html) offline. The rotatable views show [occupied supports](plates/occupied.svg), [which shifts the first block can implement](plates/available.svg), [the eight-line dependency](plates/dependency.svg) and [four copies](plates/copies.svg). Each plate is included as SVG and 8,200 × 5,860 PNG. To replay the browser checks, set PW_PATH to Playwright and CHROMIUM to a Chromium executable and run **node test.cjs**. Set EXPORT=1 to rebuild the exports. The prior material under **previous/** uses relative links into the earlier research workspace for some background.
