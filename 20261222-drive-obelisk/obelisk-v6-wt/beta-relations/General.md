# The Graded Rank Theorem

For **arbitrary** menus there is an exact finite reduction of β to a scalar multiplication table with linear grades and two rank differences. It removes the search over lists of irreducibles, unitary intertwiners and convex covers. Finding a feasible table remains a nonconvex problem. A polynomial-size description in the explicit label count is the claim here. The [fast rule](README.md) avoids this search in a large exactly solved family.

## Statement

Let r=2n, V=F₂ʳ, m=|V|=4ⁿ and q=2ⁿ. Write χₓ(d)=(−1)^B(x,d), where B sums the alternating products of the n two-bit cells. We keep the original separate-station, full-offset, zero-only reuse contract stated in [the companion proof](README.md#contract). The equation below does not require the menu to come from the 26-line example.

Choose a complex vector space with a basis partitioned into m grades indexed by V, with between 1 and m² real self-adjoint basis elements per grade. The involution conjugates coefficients. Designate the first basis element of grade x by eₓ. These designations fix names, not unknown operators. The unknowns are the following scalars.

* Multiplication coefficients cᵏᵢⱼ. Only terms of grade k = grade i + grade j are allowed, where here the subscripts index individual basis vectors. Require an associative unital product with identity e₀ and (ab)*=b*a*.
* A normalized faithful positive trace t. One can require t to vanish off grade zero. Its Gram matrix with entries t(bᵢ* bⱼ) must be positive definite. Trace means cyclicity t(ab)=t(ba).
* A normalized positive trace f_d for each offset. Each Gram matrix must be positive semidefinite. Faithfulness is unnecessary for these traces.

Impose the following relations, with 1=e₀.

    eₓ² = 1                                                 for every x
    f_d(eₓ eᵧ) = [x=y]                                      for every d,x,y
    f₀((eₐ eᵦ − e_c)*(eₐ eᵦ − e_c)) = 0                    for every selected {a,b,c}.

Put θ_d(bᵢ)=χ_{grade i}(d)bᵢ. Grading makes each θ a *-automorphism. The two traces to price are

    L = (1/m) Σ_d f_d,             R = (1/m) Σ_d f_d ∘ θ_d.

For either trace g, form the numerical matrices

    G_g[i,j]    = g(bᵢ* bⱼ),
    C_g(h)[i,j] = g(h (bᵢ bⱼ − bⱼ bᵢ)).

Here h is any real linear combination of the self-adjoint basis elements. Define

    s(g) = rank G_g − max_h rank C_g(h).

Then the exact invariant is

    β = min over feasible graded tables of max(s(L),s(R)).

Ranks are complex ranks. The maximum can be read as the generic rank of a matrix of linear forms or witnessed by an explicit h. A nongeneric h gives an upper bound on s. Minimizing over h separately on each side is equivalent to the displayed optimization.

## Why the rank difference counts memory

Left multiplication gives a faithful *-representation for the inner product t(a*b). Adjointness follows by associativity, and acting on 1 proves faithfulness. A finite-dimensional complex unital *-algebra of matrices is a sum of full matrix algebras. For a quick proof, split the identity into minimal orthogonal projections in the algebra. Every diagonal corner is scalar by spectral decomposition. A nonzero off-diagonal corner is one-dimensional, since any nonzero element there normalizes to a partial isometry between the two minimal projections. Multiplying these isometries through a fixed representative gives matrix units within each connected class.

Consequently any positive trace is a weighted sum of normalized matrix traces with nonnegative weights. On an occupied simple summand of size a, the Gram rank contribution is a². Cyclicity identifies the radical of the commutator form with the centralizer of h on that summand, since g(h[u,v])=g([h,u]v). The centralizer of a Hermitian matrix with eigenvalue multiplicities mⱼ has dimension Σ mⱼ² ≥ a. Equality holds for distinct eigenvalues, which may be chosen simultaneously in every summand. Zero-weight summands contribute to neither rank. Thus s(g) is exactly the sum of the sizes of the distinct occupied summands. There is no multiplicity charge for copies with identical actions.

## Every table yields a device

Use one defining representation of each simple summand occupied by L for Alice, and the transposed observables of one defining representation of each summand occupied by R for Bob. For a summand with weight p in f_d, the corresponding twisted representation is present on Bob's side, since f_d ∘ θ_d contributes to R. Any two choices of matrix units in the same full matrix summand are unitarily related. Choose the entangled vector in the corresponding pair of blocks in those aligned coordinates. In those coordinates Alice uses eₓ and Bob uses χᵧ(d)eᵧᵀ. This is an identity about the restriction of fixed detectors to the paired blocks. The source arranges the alignment, and neither detector is given d.

Mix the vectors with the weights of f_d. The moment is χᵧ(d) f_d(eₓ eᵧ), exactly the target. At zero the positive squared-error relations vanish on each occupied summand, since matrix trace there is faithful. Thus eₐeᵦ=e_c. Taking adjoints gives commutation, so joint spectral measurements pass all three challenges. This realizes the contract at cost max(s(L),s(R)). The algebra may have redundant elements beyond the labeled generators. They cannot make this construction underestimate physical cost.

## Every optimal device yields a bounded table

Here is the needed transfer argument. For each pure component of each source, saturation of the equal-label moments gives

    (Aₓ ⊗ I)ψ = χₓ(d)(I ⊗ Cₓ)ψ.

This follows by equality in the contraction and Cauchy–Schwarz bounds. Both local squared detectors are identity on the marginal supports. The transfer equation implies each support is invariant and the marginal commutes with its detector family. Discard unused subspaces. Then Aₓ,Cₓ are involutions. At zero the two marginal answers and parity of a pair POVM agree with their respective detectors on the marginal support by the same saturation argument. Sharp marginal projections force the joint effects to be their products, hence the selected line equations hold on that support.

Form the algebra generated by the tuples eₓ=(χₓ(g) Aₓ)_{g∈V}, including the identity. Translating the tuple indices implements the grading action. Projection onto a character is a sum of translates, so the algebra decomposes into homogeneous subspaces. In the full tuple algebra the grade x subspace consists of tuples (χₓ(g)T)_g, of dimension at most D². Each grade has a self-adjoint basis starting with its own eₓ. A faithful invariant trace is obtained by averaging the normalized traces of the tuple entries.

Evaluate f_d at tuple coordinate zero against the d-th left marginal. It is tracial because that marginal commutes with the generators. Transfer gives the indicated Gram identities. The zero-support argument gives the squared-error conditions. The trace L is supported in the coordinate-zero representation, so s(L)≤D. For R, transfer on each component moves each factor of a word to the other side and reverses the order, multiplying by the corresponding character. Equivalently, the twisted moments are the moments of the transposed right family against the transposed right marginal. This defines a representation of the tuple algebra on the total used right space. Indeed any polynomial relation in the tuple algebra vanishes at every twisted left coordinate, hence its transposed-right action annihilates every component's coefficient support by transfer. These supports span the used right space. Thus s(R)≤D as well.

Finally D≤m by storing the classical profiles p and p+d for uniform p and answering B(x,p) and B(y,p+d). Therefore the grade cap m² loses no optimum. This proves the formula.

## Computational meaning

There are at most m³ basis entries. For fixed grade dimensions, associativity and the displayed tests use polynomially many real equations and inequalities in m, after splitting complex values into real and imaginary parts. Positive semidefiniteness can use a Gram factorization, and definiteness additionally an inverse. Rank at most k can use a factorization through k columns. Rank at least l can use two multipliers giving an l by l identity. For a cost threshold D it suffices to allow a Gram upper rank k and exhibit commutator rank at least k−D, separately for each side. Finite alternatives for k and the grade sizes may be encoded by selectors or inactive coordinates. This is a finite algebraic feasibility reduction, not a polynomial-time algorithm for finding a table. Even m itself grows exponentially in n.

## Exact replay on the example

[graded.py](graded.py) starts from the freshly synthesized permutation f. The first summand of the table has basis (x,p) in the binary span of (x,f(x)). This has 256 members. The second uses (x,x) and has 64 members. Multiplication within either table adds coordinates with the usual Pauli product phase on p. Cross products between the summands are zero. The unit is the sum of the two local units, and eₓ is the sum of the signed (x,f(x)) and unsigned (x,x) terms. These eₓ can be extended to homogeneous bases by a change of basis. The rank computation uses the original basis. The sum of the two identity-coefficient traces with equal weights is faithful and normalized.

Project f₀ onto ordinary matrix trace on the first table by forgetting x. For d≠0 do the same on the second. There are five basis elements per grade. On both sides the occupied quotient is two full 8 by 8 matrix algebras, since forgetting the grade reaches every Pauli in each component. A Hermitian with simple spectrum in both is obtained by lifting the weighted sum of the three single-qubit Z operators with coefficients 1,2,4. The [rational rank check](graded.log) gives 128−112=16 on each side. This is an upper certificate. The separate six-bit obstruction and doubling bound prove optimality.
