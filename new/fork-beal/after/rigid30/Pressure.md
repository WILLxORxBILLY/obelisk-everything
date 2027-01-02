# All sizes · one spare product cannot buy an irreducible refinement

[Five normal forms](Forms.md) · [Last two products](Peel.md) · [Odd flats](odd.py) · [Terminal tests](terminal.cpp)

**Theorem.** On k independent copies of the six historical cells, suppose k+1 binary products suffice for the sum of odd signs, with arbitrary earlier-product reuse and free affine readings and corrections. Then some 2k linear combinations of **the program's own raw operand parts** suffice for the answer with an arbitrary decoder and a possibly different free affine correction. In particular every irreducible 2k+2-reading layout in [Forms](Forms.md) requires **at least k+2** products to decode, even adding any number of independent optimal blocks to the exceptional part (k includes the added sites). Only those disclosed readings may feed the decoder in this last statement.

This conclusion is semantic. Replacing the operands by the optimal quotient and preserving the original program's price is a separate demand.

Ranks below 2k are impossible. At 2k there is nothing to do, and 2k+1 is [Report 29](../force29/DEFECT.md). Otherwise suppose an exceptional block on a sites with r=2a+2 readings, p singletons and b pairs, hence k=a+p+2b. Its answer up to affine terms is

    f(e) + Q(s) + Σ F(Zᵢ),

where e is in the exact E of [records.json](records.json), Q is a nonsingular quadratic sum of p pair products, each F is the odd sign on the full four-bit coupled quotient, and the variables are independent. The last free correction can be absorbed in the quotient description by the actual-difference property. Each nonzero displacement in this whole domain has both answer differences. For E see [the certificates](Forms.md#5-converse-costs-and-checks), for S use nonsingularity, and a constant nonzero-direction derivative of F would make its weight even by grouping the eight pairs. All displacements occur in each block. Thus any decoder must have full raw rank 2(k+1), since a raw kernel direction would have constant derivative. All gates are independent modulo affine on the domain, as deletion of a dependent gate would violate the same lower bound. In particular every gate is live.

## 1. Attached coupled blocks

On any d-dimensional affine flat of attained e with odd f weight, the sign's normalized Walsh coefficients have exact denominator 2^(d−1) for d≥2. This follows by adding any character and counting the odd number of negative signs. Independent Cartesian factors multiply coefficients. At most k+1 powers of two in the denominator are available by [backward expansion](../force29/Spectral.md).

For a=4 use an attained six-flat. The respective weight certificates are 17 and 29 on 64 inputs, checked with the explicit bases in [odd.py](odd.py). Thus 5+p+3b ≤ 5+p+2b and b=0.

For a=3 use any attained odd four-flat. Then 3+p+3b ≤ 4+p+2b. If b=1 equality holds. Restrict to that flat times the other complete blocks. The odd spectrum is full. The full-path argument of [Eleven `3](Eleven.md) with k+1 products forces M to have rank four and its column space, pulled back by the invertible raw matrix, to be complementary to **each** of these direction spaces. Project that common four-space to the eight e coordinates. Projection is injective because each test includes all other coordinates. Its fifteen nonzero vectors must avoid the directions in all the odd four-flats.

| E | Odd four-flats | Different direction spaces | Flats needed in supplied cover | Nonzero vectors missed |
|---|---:|---:|---:|---:|
| Trio | 1600 | 832 | 69 | 12 |
| Tilt | 1064 | 1064 | 65 | 12 |
| Link3 | 1368 | 984 | 67 | 12 |

Twelve cannot hold fifteen. The small [cover certificates](odd.json) suffice without exhaustiveness. Each entry is a base point and four vectors in integer bit order. Check independence, occupancy and odd weight and take the union of the linear spans. The [complete scan](odd.py) also examines 200,787 possible direction spaces and 16 cosets apiece per form and rejects flipping one entry of the first certificate. Thus b=0 in every remaining case.

## 2. Remove a pure quadratic direction

We now prove impossibility for every p, by descent. Call a product terminal if it feeds no later product. Every terminal must be selected at the output. Put them last in any order. Take the subspace T of input directions annihilating all nonterminal raw rows. It has twice as many dimensions as there are terminals, and the terminal raw rows on T give coordinates.

Suppose T contains a pure singleton-space direction v≠0. The derivative along v on E × S is affine, with linear part the pairing of v against S. On the circuit side only the terminal terms vary. Their derivative is an affine combination of input bits and nonterminal products. Independence modulo affine forces the latter coefficients to be zero. The raw terms therefore have the specified linear part everywhere, since E × S affinely spans. One can change the basis of the terminal factors symplectically so that v toggles just the first factor. Indeed complete its nonzero shift vector to a symplectic basis for the terminal sum of pair products. The sum changes at most by a linear combination of factors, absorbed in the output. The opposite factor is now exactly the prescribed pairing up to a constant by the derivative calculation.

Restrict S to a nonsingular complement of a symplectic pair beginning with v. The opposite factor becomes constant, saving a gate. This gives the same problem with p−1 singletons and one fewer gate. No new readings or selection mechanism enter. Thus in a counterexample minimal in p, T projects injectively to the e coordinates.

## 3. Multiple terminals cannot remain

On any complete parallelogram with directions in T the second difference of the output depends only on the directions, by expansion of the terminal products with earlier gates fixed. Since S is unrestricted and Q has fixed polar, the same is true of f on the projection of T, using the unique lifts for each direction. Two terminals would supply a four-space in E's ambient vector space on which no direction plane has both observed parities. The test [flat4](terminal.cpp) finds none for any of the five blocks. It extends a reduced row basis by increasing leading bit. For each new direction it tests every plane generated by a vector in the added coset and a nonzero vector of the previous span. Thus every plane in a potential four-space is tested at its first appearance. Missing parallelograms never cause rejection.

## 4. The unique terminal cannot remain either

Its plane is the graph of a map L from a plane A in the e space to S. Fix a basis of A and a linear complement. In the corresponding coordinates write e=x+Az and s=y+Lz, where z has two bits and Az denotes the given combination of the basis vectors. The earlier raw coordinates are an invertible linear change of (x,y). At every (x,y) keep every possible triple j=(U,V,P) with

    (z₁+U)(z₂+V) + P = f(x+Az) + Q(y+Lz)

for all z with x+Az attained. This is precisely the [last-plane normalization](Peel.md), with the product z₁z₂ moved to the other side in the code. With a unique terminal the penultimate gate must feed one of its factors. Therefore its triple column c has a nonzero first or second bit. The penultimate plane needs **three** nonzero displacements each having at least one constant slope modulo c, by [Peel `2](Peel.md).

Only a small part of S is needed for the test. Place im L inside a minimal nonsingular envelope S₀ and split S orthogonally as S₀ plus S₁. Up to symplectic basis change, which affects Q only by affine terms, the images of the two basis vectors in S₀ can be given as

| Image | Bits of S₀ | Ordered images |
|---|---:|---|
| Zero | 0 | (0,0) |
| Line | 2 | (1,0), (0,1), (1,1) |
| Nonsingular plane | 2 | (1,2) |
| Isotropic plane | 4 | (1,4) |

This lists all six cases by extending symplectic pairs or completing an isotropic pair with dual partners. On complete A cosets, f parity must be one plus the pairing of the images. Thus both parities occurring rejects A outright, even alone requires a nonsingular image, odd alone requires a zero pairing. A plane with no complete cosets allows all cases. For the ten-bit E blocks only mixed and even-only planes occur. This keeps all reduced tests at most ten bits wide.

**Why discarding S₁ is safe.** Triple sets at (x,y₀,y₁) are those at (x,y₀,0) translated by (0,0,Q₁(y₁)). Hence every displacement with a constant slope modulo c projects to a displacement satisfying that test on the smaller domain. Take starting y₁ zero and adjust the slope by the fixed quadratic value at the displaced endpoint. The projection cannot kill a nonzero such displacement. There is some coset with at least three attained z since |E| exceeds half its ambient size. There the triple is unique, since three distinct z fix the affine part after removing z₁z₂. Vary y₁ at this same location. A nonzero pure S₁ displacement would give both slopes differing by (0,0,1) by nonsingularity. These are distinct modulo c. Thus the entire penultimate plane must survive projection.

The [exhaustion](terminal.cpp) checks every A and envelope and each of six nonzero-low-bit c. It intersects the possible differences modulo c over all smaller starting positions. The number of directions with a possible slope never exceeds **one**.

| E | Admissible (A,L) | c tests with zero directions | With one | With two or more |
|---|---:|---:|---:|---:|
| Trio | 10403 | 62034 | 384 | 0 |
| Tilt | 2851 | 16290 | 816 | 0 |
| Four | 147 | 882 | 0 | 0 |
| Link3 | 24839 | 143466 | 5568 | 0 |
| Link4 | 783 | 4698 | 0 | 0 |

This contradicts even the two independent directions needed by the penultimate plane. No gate order, earlier mask, or affine correction survives. The descent proves the theorem.

## 5. Reproduction and scope

[Terminal log](terminal.log) uses the block order in [records.json](records.json). It counts all direction planes including parity-vacuous cases and records each envelope separately. Integer ordering of the first two nonzero elements picks the plane basis. Deleting their pivot bits gives a linear complement whose packed coordinates preserve XOR. [Odd log](odd.log) checks the other half of the reduction. The finite tests are written in C++17 and Python. [Lean](Sections.lean) checks terminal parity, with [additional identities](Pressure.lean) for this descent. The classification, symplectic argument, common-section reasoning and connection of the code to the mathematics are written proofs.

For an ambient e space of N words the test can use O(N²) temporary entries for parity sets, O(N⁴) operations for the reduced four-space and slope tests together and O(log N) bits per index. Here N is 256 or 1024 and all larger p,b are covered by the proof. These are fixed verification costs, separate from the polynomial reading reduction in [Forms](Forms.md) and from any synthesis of the full bank.
