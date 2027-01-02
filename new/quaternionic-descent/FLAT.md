# The entire flat locus and its quaternionic base

A flat pure state has equal absolute expectations on **every nonconstant symmetric grade unit** of its specified algebra. For the original signed bank there are exactly **61,440 real flat rays**. They coincide with the whole orbit in [COMMON](COMMON.md). The count admits an independent derivation without any subgroup classification. Each chosen native Q₈ plane and each choice of one of its three axes give restrictions of the following sizes.

| Full algebra | Nonconstant symmetric units | Flat rays | Number above each ray of the next row |
|---|---:|---:|---:|
| M₁₆(ℝ) | 135 | 61,440 | 4 |
| M₈(ℂ) | 63 | 15,360 | 6 |
| M₄(ℍ) | 27 | 2,560 | |

Every arrow is onto. Over each quaternionic ray, the 24 real lifts are precisely the positively oriented signed permutations of a distinguished orthogonal triad. The six intermediate complex lifts choose one oriented axis. The absolute expectation is 1/3 throughout. This is a statement about the specified algebras, signed products and states. No physical parity or choice of occurrence is implicit.

## 1. A dimension obstruction

For a simple split real, complex or quaternionic signed grade algebra M_D(F) with the inverse involution, use the Hermitian grade basis including identity, orthogonal for the real part of trace. Here and below D is matrix size over F. In the complex case require the complex center to arise from a charged radical, so exactly one representative of each central pair is Hermitian. Let r=dim_ℝ F and D≥2 be a power of two. The number of nonconstant Hermitian grades is

    N = D + r D(D−1)/2 − 1 = (D−1)(1+rD/2).

A pure flat state has P=(I+bS)/D with S the signed sum of these N units and b positive. Trace of P²=P gives b⁻²=1+rD/2. In fact this b is the largest possible minimum bias whenever attained, since all normalized positive states satisfy tr(P²)≤1. The full equation is

    S² = N I + (D−2)b⁻¹ S.

Every grade coefficient in S² is integral by the signed multiplication rule. For D>2 this forces b⁻¹ rational and hence integral because its square is integral. If k²=1+2^s with k positive, (k−1)(k+1)=2^s forces k=3 and s=3. Thus **rD=16**. The actual signed bank attains all three possible sizes. The exception D=2 permits all sign patterns, since the traceless involutions anticommute and S²=NI. For the complex tensor-Pauli case see the earlier dimension restriction of [Godsil and Roy, §3](https://www.sciencedirect.com/science/article/pii/S0195669808000073). No claim of priority for that obstruction is made.

## 2. Recovering the real ray and forcing its integer profile

Take the hyperbolic chart constructed from the ordered rows in [calibration.py](calibration.py). The ordered pairs found are (6,33), (9,18), (105,106), (151,255). Positions i lie in U=𝔽₂⁴. Up to the computed section sign, grade (x,z) acts by sending eᵢ to (−1)^(z·i)e_(i+x). Symmetric grades have x·z=0. The section sign matters to the actual sign table but drops out of absolute values. The replay verifies all 65,536 ordered products against η.

Given a proposed 135-bit sign table, build the first nonzero column of 48P=3I+S. Divide by its integer gcd and choose the first nonzero entry positive. Recompute the proposed signs and absolute values from this vector. Accept iff all equations hold. Trace orthogonality proves exact uniqueness. [recover](flat.py) implements this inverse. For a genuine flat state, N₀=24P is integral. In 48P each diagonal entry combines 3 and 15 signs, each off-diagonal combines eight signs. Hence 0≤(N₀)ᵢᵢ≤9.

Write N₀=d vvᵀ for primitive integer v. Here d is a positive integer by testing N₀ against an integer vector u with uᵀv=1. A symmetric grade with x≠0 pairs coordinates with no fixed point, so 8=|tr(N₀J)| is a multiple of 2d. Thus d∈{1,2,4}. The diagonal has sum 24 and Walsh coefficients ±8 at every nonzero frequency. Parseval gives the squared sum (24²+15·8²)/16=96. If a,b,c count coordinates of magnitudes 1,2,3, then

    d(a+4b+9c)=24,     d²(a+16b+81c)=96,     a+c>0.

The last inequality is primitivity. There are exactly three profiles.

| Type | d | (a,b,c) | Squared norm of v | Rays |
|---|---:|---|---:|---:|
| A | 1 | (15,0,1) | 24 | 16,384 |
| B | 4 | (6,0,0) | 6 | 14,336 |
| C | 2 | (8,1,0) | 12 | 30,720 |

## 3. Exact sign and support rules

For a nonzero shift x, pair i with i+x. The relevant frequencies z∈x^⊥ are exactly the characters of U/⟨x⟩. The unnormalized expectation vᵀJv, up to the section sign, is twice the Walsh transform of the eight pair products. For flatness those transform magnitudes must all equal ‖v‖²/6.

**A.** Translate the exceptional position to zero. The diagonal conditions hold automatically. At each x, divide the pair products by the sign of the exceptional pair, leaving 3 at zero and seven unit signs. The Walsh values must be ±4. Their sum is 8·3, so precisely one is negative. Inverting gives the negative of a character away from zero. Equivalently, after reversing the sign of the exceptional coordinate and replacing all magnitudes by one, every directional derivative of the binary sign function is affine. This means its squarefree polynomial has degree at most two. Indeed the coordinate derivative deletes that variable from each monomial containing it, so any higher term would survive in a derivative. Conversely each such quadratic gives the required transforms. Modulo a global sign there are 2^(4+6) choices for each of 16 exceptional positions.

**B.** Six unit entries provide 15 unordered pairs. Each of the 15 nonzero differences must occur since its transform is nonzero. Thus each occurs exactly once, sufficient regardless of signs. The diagonal transform also has the correct amplitude, since for nontrivial χ the square of the character sum on the support is 6+2Σ_{x≠0}χ(x)=4. A support containing zero has five other vectors, any four independent by the difference rule, and their sum zero. Conversely such a five-set works. The number containing zero is |GL₄(2)|/5!=168, by choosing an ordered basis and adding its sum. There are 168·16/6=448 supports in total and 2⁵ relative sign choices each.

**C.** Put the double entry at zero. The eight-unit support A avoids zero. For z≠0, the diagonal equation is |4+Â(z)|=4. Thus Â(z) is zero or −8, and precisely one equals −8 by inversion at zero. So A is the affine hyperplane z·i=1. Each shift outside its direction space contributes just the exceptional pair of magnitude two. A nonzero shift inside gives four unit pairs on an affine plane in the quotient. Their Walsh magnitudes are all two iff the product of the four signs is negative. Necessity follows at frequency zero, and multiplying by a character preserves that product. This is exactly odd negative parity among the eight entries of A. Fixing the double sign positive leaves 16·15·2⁷ rays.

This proves completeness. In particular the apparent 2^135 sign search reduces to a short parametrization. The replay also rejects a wrong exceptional sign rule, a repeated difference and a parity error.

## 4. Why two Barnes–Wall shells occur

Use the [Construction B convention](https://magma.maths.usyd.edu.au/magma/pdf/examples.pdf#page=132) with the first-order binary Reed–Muller code C on U. It consists of the affine bit functions. With D₁₆ the even-coordinate-sum integer lattice, set

    L = (C + 2D₁₆)/√2,      L′ = √2 L*.

Here binary words are lifted to zero/one entries. All C weights are divisible by four and pair intersections are even, so equivalently y/√2 belongs to L iff y mod 2 is affine and its sum is 0 modulo four. Its covolume is 2⁴. Dualizing gives

    L′ = (C^⊥ + 2ℤ¹⁶) + ℤ·(1,…,1)/2.

Indeed pairing with 2D₁₆ first forces integer or simultaneous half-integer entries in L′. Pairing with C then forces the integer part after subtracting the common half to be orthogonal to C modulo two. This dual code consists precisely of degree ≤2 functions, by orthogonality of low-degree monomials on U and dimension 11. Equivalently the codeword has even weight and XOR of its positions zero.

The **squared-norm-six shell of L** is exactly type C after rescaling. The parity support must have size 0 or 8 at squared integer norm 12. Three double entries violate the sum congruence. Eight odd entries leave one double outside and force odd negative parity. The **squared-norm-six shell of L′** gives types A and B. Integral entries require six units, since one double and two units yield a forbidden weight-two residue. For six distinct positions zero XOR is equivalent to the difference condition, since any four summing to zero would leave two summing to zero. Conversely the basis-plus-sum description gives zero XOR. Half-integral entries require one magnitude 3/2 and fifteen magnitudes 1/2. Subtracting the common half toggles the exceptional sign bit in the mod-two residue, giving precisely the quadratic test in A. Each shell therefore has 61,440 **vectors** and 30,720 **rays**. Their ray sets are disjoint by the primitive profiles.

Every charged turn R=(I+J)/√2 exchanges these lattices. For y=c+2d in √2 L the image of y/√2 is (y+Jy)/2. The parity of c+Jc is constant because c is affine and the underlying permutation is a shift. After subtracting this constant and halving, its mod-two degree is ≤2. Indeed adding two bits as integers gives their XOR plus twice their product, and the sign correction contributes an affine sign bit times the shifted affine bit. The parity word of d has degree ≤3 because it has even weight. The contribution d+Jd reduces to a derivative of that word, also of degree ≤2. Hence RL⊆L′ with equality by covolumes. Orthogonality and duality give RL′=L. This shell toggle is a property of the chosen coordinate realization and the lift. No physical parity identification follows.

## 5. A quaternionic base with a discrete set of phase choices

Fix a quaternion plane and an axis in it. Work first with P={1,2,3} and the axis 1. Their commutants in the real algebra are M₄(ℍ) and M₈(ℂ), by the actions of the quaternion units and of one square root of −I on ℝ¹⁶. Equivalently take the grades in W=P^⊥ and in 1^⊥. The 27 and 63 symmetric nonidentity units therein are complete traceless Hermitian bases. A unit real vector defines pure rays in all three spaces by enlarging the scalar phases. The expectations on the retained units agree. All other flags are equivalent by extending the plane to an orthogonal decomposition and transporting the signed algebra. Section signs change no absolute values.

**Independent quaternionic upper bound.** There are 27 nonzero singular points in W. A line is a commuting triple x,y,x+y of distinct such points. There are 45 lines and five through each point. Write the sign at x as (−1)^f(x). Give each line the sign

    (−1)^(f(x)+f(y)+f(x+y)+η(x,y)).

This is independent of ordering since these commute and square to I. In the H algebra, flatness is exactly S²=27I+6S. Comparing the x coefficient, twice the sum of the five line signs through it equals six. Anticommuting pairs cancel. Thus exactly one negative line passes through each point. Conversely this condition gives the equation and the trace-one Hermitian projector (I+S/3)/4. Its quaternionic rank is one.

The finite step in [flat.py](flat.py) starts from uncovered points and branches over the lines through the least one, removing the chosen triple. This lists each partition into lines once. There are 200 partitions. Row elimination of the 45 binary sign equations accepts 40 partitions and rejects 160. Each consistent matrix has rank 21 in 27 variables. The 64 characters from W already attain every sign solution over each accepted partition. Thus there are exactly **2,560 quaternionic rays**. The point-line geometry is the elliptic quadric GQ(2,4), a classical structure. See [Saniga et al.](https://www.astro.sk/~msaniga/pub/ftp/veldspace_gq24.pdf) for the finite geometry and Pauli connections.

**From a quaternionic ray to six axes.** Suppose one real flat lift ψ exists. A second unit vector over the same quaternionic ray is obtained by a unit quaternion phase. Its real ray ignores ±1, so the continuous fiber before imposing flatness is SO(3). For each of the 36 charged grades u in W take the triple

    cᵤ = (⟨ψ, Jᵤ Jₚ ψ⟩)ₚ∈P.

The two skew units commute, hence their product is symmetric. Each component is ±1/3. These triples account for exactly the remaining 108 coordinates beyond the 27. A change of quaternionic phase rotates all triples by the same rotation.

For any unit direction n, the chosen imaginary unit in that direction gives a complex structure. The complex pure state then has squared traceless expectation sum seven. Its Hermitian basis comprises the original 27 and the 36 products with this imaginary unit, by rotation from the axis basis. Thus

    Σᵤ (n·cᵤ)² = 7 − 27/9 = 4.

The matrix of second moments is 4I. Group the triples modulo overall sign as (1,±1,±1)/3. The three vanishing cross moments and total count 36 force each of the four directions to occur nine times. For the associated complex ray to be flat, n=(x,y,z) must satisfy (x±y±z)²=1 for all four choices. Subtraction, or the four-point Walsh inverse, gives xy=xz=yz=0. Exactly six signed axes work.

For clarity about the fibers, fix the complex structure J₁. Modding out unit quaternion phases on ψ by the circle commuting with J₁ gives the sphere of directions by conjugation of J₁. Therefore the six directions are six distinct complex rays above the quaternionic ray. A real lift must send **all three** axes to admissible directions, leaving exactly the 24 orientation-preserving signed permutations. All are realized by quaternion phases, generated modulo sign by the three quarter-turns (I+Jₚ)/√2. Each complex choice has four real lifts.

It follows that the 61,440 classified real rays project to 61,440/24=2,560 distinct quaternionic rays, exhausting the independent bound. Every complex flat ray restricts to a quaternionic flat ray, so the six-axis criterion now applies to all of them. This proves the table without a separate complex search. The six- and four-fold ambiguities are exact, requiring respectively log₂6 and two bits of conditional entropy under a uniform flat launch. They concern rays with unit scalar phases already identified.

## 6. Reconstruction and independent replay

Run `python3 -B flat.py`, `lean FlatArithmetic.lean` and `lean FlatWalsh.lean` here. The Python construction uses the masks derived by [bank.py](bank.py), with the [native bank and interpreter checks](NATIVE.md). The finite calculations here are host-side integer operations. Lean 4.36.0 checks the uniform integer obstruction, multiplicity equations, direction counts and both small Walsh criteria by kernel reduction and arithmetic. The classification and the bridge from the real algebra to these checks are written proofs.

Start with v=(3,−1,…,−1). Apply each of the original ten settings by forming v+Jₐv, dividing by the signed gcd, and recording the first parent in breadth-first order. This constructs all 61,440 rays without using the earlier sign bitmap. Forward distances from this launch have counts

    1, 10, 77, 520, 2949, 12301, 25188, 17888, 2505, 1.

In particular nine turns suffice and one ray needs nine **from this launch**. The [COMMON seed](COMMON.md#3-execution-in-the-original-coordinates) occurs at distance six via the chronological word 167,128,128,128,167,53. Inverses of these projective transforms are third powers, proving equality of the two forward orbits. The replay recovers the primitive vector from that sign bitmap and verifies equality with the generated ray set. It also checks actual character transport on all 240 sets of 256 rays, the two shell conditions, all 120 generating lattice inclusions and every projected fiber count. To reconstruct from a quaternionic sign string alone, filter by the 27 signs to get the 24 possible real rays, or take a nonzero column of the corresponding quaternionic projector to recover the quaternionic line. Passing to the 63 signs selects four of those rays. An orientation choice is genuine extra data.

**Scope of comparison.** The [Master IV panel result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9d8b1a947e894a15db70e3cc110bb9a40584cf1/new/master-unification/quaternion/tomography/TOMOGRAPHY.md) optimizes acquisition on unrestricted states. The [charged-table result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98bd9bd46adf4e5608c48f8d1e922051b99fc039/new/joint-acquisition-frontier/QUATERNIONIC-TABLE-RIGIDITY-20270102.md) imposes positive-triple equations on the 120 charged labels. Here flatness concerns a pure-state optimization on the 135 symmetric labels. No world priority claim, physical state preparation, generic tomography speedup or identification of the phase quotient with the source-bound history follows.

The real cardinality also follows from the hidden optimal tables and cubic projector of [Integration 30.5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30/05-reference.md), including the earlier full-configuration work credited there. The complex orbit has the parameters of three-qubit Pauli-covariant Hoggar lines. The contribution here is the integer classification, the two-shell action and the exact restriction maps through a chosen native flag. These distinguish the lost phases even at equality.
