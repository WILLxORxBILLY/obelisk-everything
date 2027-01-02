# One moment controls variation across all minimum roots

[Case and force law](CORE.md) · [Corner inverse](CORNER.md) · [Signed roots](SPIN.md) · [All incidence checks](entropy.py) · [Exact outputs](logs/entropy.log)

**Question.** Can a property of a real pure state be read from the variation of one local spectral quantity over all the least case banks? The following answer uses complete finite counts, with no distribution at the level of primitive comparisons.

Let ψ be a real unit vector on the signed module, P its rank-one projector. For each of the 135 nonidentity symmetric grades x put pₓ=⟨Jₓ⟩². Put S=Σ pₓ². For any unordered split s let tₛ be the squared quaternionic marginal radius. The sides agree. Every minimum scalar anomaly root determines such a split and conversely the two orientations give the same t. Write Av for arithmetic mean over the 12,096 splits.

**Exact second moment and one-step law.**

    Av t = 5/9
    Av (t−5/9)² = (S−5/3)/54
    (1/120) Σₐ (t_{Tₐs}−5/9) = (2/5)(tₛ−5/9).

The latter sum includes all 20 self-preserving turns and prices a generated actor as one letter. It is a pointwise identity on pure rays. Iterating gives the factor (2/5)ᵏ for the mean over every length-k word with multiplicity, with no assumption of irreducible stochastic dynamics. The original eight letters alone do not constitute this average.

**Sharp entropy consequence.** With H(t)=h₂((1+√t)/2) for the marginal spectral entropy,

    4/9 ≤ Av H(t) ≤ H(5/9).

The minimum occurs exactly on the 4,320 signed stabilizer rays of the ten-case construction. The maximum occurs exactly on the flat rays, all 135 absolute expectations 1/3. The [peer classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98c3b74c633b64b5c5bda89ea73d4f1dd5dc6608/new/quaternionic-descent/FLAT.md) counts 61,440 such rays. The proof of the extremum below needs only existence, independently certified by one six-coordinate vector. Either orientation of every minimum root gives the same inequalities. This test has no power to recover the exchange sign.

## Proof from the native orbit

The symmetric grades including identity are trace orthogonal of squared norm 16. Hence Σ pₓ=15. Expand P in these grades and compare tr(P Jₓ P Jₓ)=pₓ with conjugation of that expansion. The result is

    Σ_{B(x,y)=1} pᵧ = 8(1−pₓ).

This uses rank one. A mixed counterexample is I/16, for which all t and p vanish. The formula will eliminate the crossed terms without treating p as independent probabilities.

For the support incidence matrix Z of the 12,096 by 135 chart table, 2t=Zp. Each point occurs in 896 charts. Distinct points in a chart have four hot and five silent partners. Across the full singular alphabet these degrees are 64 and 70, giving paired incidences 56 and 64 respectively. These numbers are verified for **every pair** from the actual BFS, so no transitivity assumption is needed. In matrix form with H₀ the binary comparison entries treated as integers and J all ones,

    ZᵀZ = 832 I + 64 J − 8 H₀.

Now Av t=896·15/(2·12096). Contract the Gram formula with p. The hot term is 8(15−S) by the projector identity. Thus Av t²=(S+15)/54. Subtracting 25/81 proves the variance law.

For the third identity let C denote the chart matrix of just the 25 cross grades (one nonzero singular per side), and T the **sum** of the 120 turn permutation matrices on the 135 directions. Each row has 56 stays at its position and one move per hot neighbour, because for a hit x,y their sum is the unique charged mover. Thus T=56I+H₀. On each support a singular point has four hits if in the support, eight if a cross grade, and four if hidden, by the two-block weight rule. So

    Z T = 56 Z + 4 J + 4 C.

The extra term C is essential. An affine identity in Z alone fails on individual columns. On a pure state, the cross coefficients form the traceless-to-traceless part of the map Y ↦ X Y X* in the normalized marginal convention. In a quaternionic singular basis X=diag(√λ₁,√λ₂), testing the five axes on each side gives a diagonal correlation matrix up to basis signs, with entries 1 and four copies of 2√(λ₁λ₂). Orthogonal changes of local bases preserve its sum of squares. Consequently Cp=5−4t and ZTp=48 Zp+80. Divide by 240. Equivalently use ZH₀p=8Z(𝟙−p) directly. The direct proof makes clear why replacing a pure-state identity by an operator equality on arbitrary tables would fail.

Finally 5/3 ≤ S ≤ 15 by Cauchy and 0≤p≤1. The first equality is exactly flatness. The second forces fifteen unit absolute expectations and zeros elsewhere. Their vectors must mutually commute, since anticommuting involutions have no common eigenvector. Together with zero the grades exhaust a totally singular four-space, by the rank-eight Witt bound. Conversely each such signed eigenline attains equality. The exhaustive native closure in [tomography.py](tomography.py) supplies 270 spaces and 16 characters per space. For flat existence take the six equal real amplitudes at binary positions 0,1,2,4,8,15 in the recovered hyperbolic model, others zero. Their fifteen pair differences exhaust the nonzero shifts. With a nonzero shift and a commuting phase the two terms agree, giving absolute expectation 2/6. For a pure phase with no shift the six signs sum to ±2, as follows by checking the four coordinate bits and their sum, or by squaring and summing the fifteen differences. This construction uses no imported assignment of free signs.

Strict concavity of H in t follows also from

    H(t) = 1 − (1/ln 2) Σ_{k≥1} tᵏ / [2k(2k−1)].

The chord 1−t and Jensen give the advertised bounds. Equality at the chord needs t in {0,1} everywhere, equivalent to maximal variance 20/81 and hence S=15. Equality at the upper bound needs zero variance. Keeping only the k=2 gap in the series gives two quantitative checks

    Av H − 4/9 ≥ (15−S)/(648 ln 2),
    H(5/9) − Av H ≥ (S−5/3)/(648 ln 2).

All other terms have the same respective signs. A stabilizer ray has exactly 5,376 charts at t=0 and 6,720 at t=1. Thus the proportion of charts with the [one-turn recovery obligation](CORNER.md) is at most 5/9 for any pure ray, with equality exactly on the same stabilizer locus. Intrinsically the flat rays require no extra panel on any chart, although exact values on each preparation are still required. The converse of this last observation fails for generic invertible amplitudes on all finitely many charts.

## Contracts

The Gram calculation costs one finite incidence table and its integer product. Once symmetric expectations are known, computing S requires 135 squarings of the p entries and a sum. Counting all charts is an alternative exact statistic. Sampling replacements, calibration of absolute expectations, an apparatus detecting a normalized quantum state and permission to continue are additional requirements. These spectral entropies are distinct from the counted conditional entropy in the [two-probe test](CORE.md). In particular the mean 5/9 is neither a fitted crossing nor a derivation of a spacetime metric. The fourth moment is related to the established stabilizer Rényi and Pauli-moment method, e.g. [Leone, Oliviero and Hamma](https://doi.org/10.1103/PhysRevLett.128.050402). The specific incidence, contraction and entropy identities here are for the comparison-generated real quaternionic atlas.
