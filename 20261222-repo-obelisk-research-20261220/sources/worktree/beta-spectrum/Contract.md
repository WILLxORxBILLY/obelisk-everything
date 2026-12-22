# Which memory boundary?

This is the first dimension threshold in the Obelisk β experiment. The proof below restates the Native Rank argument from the earlier beta-relations work so the calculation can be checked independently.

## The experiment

Use n ≥ 1 cells, r = 2n, q = 2ⁿ, m = q², V = F₂ʳ. Write B(x,d) for the sum modulo two of x₂ᵢ d₂ᵢ₊₁ + x₂ᵢ₊₁ d₂ᵢ over consecutive pairs of bits starting at bit zero. Write χₓ(d) = (−1)^B(x,d).

The offset d selects an arbitrary bipartite source state before questions arrive. Two separated stations have fixed binary detectors and cannot communicate. Count all shared resources in the local dimensions. The sign observables, initially Hermitian contractions, must satisfy

    Tr ρ_d (Aₓ ⊗ Cᵧ) = [x=y] χₓ(d),      A₀ = C₀ = I.

A compatible triple is {a,b,c} of distinct nonzero labels with c=a+b and B(a,b)=0. On each selected triple at offset zero Alice returns two signs jointly. Bob can challenge either sign or their product with the corresponding unchanged detector. All challenges must succeed. β is the least common upper bound on the two local dimensions. Removing a challenge cannot raise β.

An upper bound m always works. Draw a uniform label z and give each station its own orthogonal local state labeled z and z+d respectively. Return χₓ at that label. Character orthogonality gives all the moments and the product law holds at zero.

## The Native Rank Theorem

Let K range over alternating binary forms on V. Require K(a,b)=0 on each chosen triple. For each member of a basis of binary dependencies of the triple incidence rows, concatenate its triples and sort by label. Each exchanged pair x,y contributes K(x,y). Require the total to be zero.

**β=q exactly when a nonsingular K passes these tests. Otherwise β≥2q.** Here are the details for arbitrary devices.

### Sufficiency

Choose linear symplectic coordinates f with B(fx,fy)=K(x,y). They exist by repeatedly choosing a paired pair of vectors and restricting to its orthogonal complement. Encode fx by the tensor of Hermitian Pauli matrices indexed by its base-four digits 0,1,2,3 meaning I,X,Z,Y. Products are proportional to the word at the sum and exchange signs are given by K. Each commuting triple has product ±I. Choosing minus signs on individual labels to correct these products is a linear system with the triple incidence matrix as coefficients. It is consistent exactly when the right side sums to zero around each dependency. In a dependency all letters occur evenly. Sorting the product leaves only the exchange sign, precisely the stated test.

Write Dₓ for these signed words. Use Dₓ and Dᵧᵀ on the two stations and a maximally entangled state shifted on the first side by the Pauli word t with B(fx,t)=B(x,d) for every x. Such t exists by nonsingularity. The entangled expectation is the normalized trace of the two words after conjugating the first by this shift. Orthogonality gives the calibration. At zero the joint spectral measurement implements each selected triple.

### Necessity and the gap

For every pure component ψ of each source, saturation of the equal-label moments gives

    (Aₓ ⊗ I)ψ = χₓ(d)(I ⊗ Cₓ)ψ.

Indeed the average attains an extreme sign, so every component attains it. Both vectors have norm at most one, forcing equality by Cauchy–Schwarz. Both squares act as identity on the marginal supports. The transfer identity implies invariance of these supports and commutation of each marginal with its detectors. Restrict to the spans of the used supports, where all detectors are involutions. At zero the same argument identifies Alice's joint measurement marginals and parity on that support with Aₐ, Aᵦ and A_c. A joint effect under a projection is supported on it. Summing over the other sign therefore identifies the joint effects with products of the marginal projections, in either order. This forces AₐAᵦ=AᵦAₐ=A_c on the zero support.

Transfer converts the moments at any offset to orthonormality of all m labels in the inner product given by marginal expectation of X*Y. In particular the local dimension is at least q. Decompose the left and right detector families into irreducible summands of sizes aᵢ and bⱼ. Any nonzero block S of a pure component's coefficient matrix satisfies

    Aₓ S = χₓ(d) S Cₓᵀ

on those summands. The products SS* and S*S commute with the respective families, hence are scalar. Thus aᵢ=bⱼ and S is a scaled unitary.

For a fixed pair of blocks all offsets it uses lie in a coset of the subgroup of twists implemented by conjugation on the left block. Indeed dividing two intertwiners implements the difference twist. Let h be that subgroup's dimension. Implementers are unique up to phase by irreducibility, so multiply projectively. Phase them to square to identity. Their commutators are scalar signs and bilinear in the twists by the product law. Splitting the resulting alternating form into paired directions and its radical gives at least ⌈h/2⌉ independent commuting implementers. Every nontrivial product of those implementers has trace zero, since a detector conjugates it to its negative. Expanding their joint sign projectors gives equal ranks, so 2^⌈h/2⌉ divides the block size. In particular a pair smaller than q can cover at most m/4 offsets.

Suppose both budgets are below 2q. At each offset orthogonality requires total matrix space dimension at least m on the active left blocks. Counting all participating pairs can only increase that sum. If all pairs were small we would have

    m² ≤ Σᵢⱼ (# offsets using i,j) aᵢ bⱼ ≤ (m/4)(Σ aᵢ)(Σ bⱼ) < m².

Thus a large pair exists, unique by the budgets. The remaining blocks sum to less than q on each side, so that pair participates at every offset. Hence h=r and its dimension is q by divisibility. Under twist conjugations its m nonzero labels have distinct characters, so form a basis of the full matrix algebra. Each product has the summed character, hence is proportional to the corresponding label. Their commutators are alternating bilinear signs K. A radical label would be central, impossible for a nonidentity basis element. At zero the triple equations hold on this block because the support projects onto it via an invertible intertwiner. Multiplying the triple equations around dependencies gives the sorting tests. This proves necessity below 2q and finishes the argument.
