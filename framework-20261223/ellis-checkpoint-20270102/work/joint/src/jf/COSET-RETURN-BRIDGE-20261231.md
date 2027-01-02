# Exact coset information–return bridge, and matched-rank obstruction
31 December 2026. New cross-proof deduction from existing Obelisk D68 (coset-sensor defect) and December 21 F09 (signed compression defect). The projection identity is elementary; global priority of this specific synthesis and matched-rank witness has not been established. Written proof plus exact independent enumeration, not freshly compiled Lean.

## Setup
Let G be a finite group, H,K≤G, M=⟨H,K⟩, with uniform X in G. Consider the right-invariant averaging projections P=P_H, Q=P_K, R=P_M on the real or complex function space L²(G). For clarity the corresponding observation is the left coset xH (right multiplication in each fibre). Let r=rank R=|G|/|M| and Δ=|M|/|HK|. The common coarse record is X M. Define T=2Q−I, a self-adjoint involution, and W=P T (I−P) T P, the F09 signed-return loss for this particular T and P.

No arbitrary probability law is inferred: the uniform law on G is the declared D68 reference experiment. The operator results require finite group averaging, not Euclidean geometry as a primitive.

## Theorem
1. I(XH;XK | XM)=log₂ Δ.
2. ||PQ−R||_HS²=r(Δ−1), where HS uses ordinary unnormalized operator trace. Thus I=log₂(1+||PQ−R||_HS²/r).
3. Set A=PQP. Then W=4(A−A²)≥0. The following are equivalent: W=0; P,Q commute; HK=M; Δ=1; I=0.
4. The scalar entropy and even the ranks of P,Q,R and their pair-overlap trace do **not** determine the magnitude of W. There are two experiments on the very same group with identical H, equal |K|, |M| and |H∩K|, identical Δ=2 and one conditional information bit, but tr(W)/r equal to 2 and 8/3 respectively.

The trace of A−R is r(Δ−1). Its nonzero eigenvalues are the squared principal cosines λ of the non-common part of the two projection ranges, in (0,1). The signed-return trace is 4Σ λ(1−λ), whereas the conditional mutual information fixes only Σ λ. Explicitly, tr(A−R)=r(Δ−1) is the first spectral moment, and tr((A−R)²)=r(Δ−1)−tr(W)/4 is the second. Therefore a proposed scalar identification of geometric entropy and return loss discards a genuinely distinct signed-continuation invariant.

## Proof
Conditional on any M-coset, each H-coset and K-coset occurs uniformly; their joint observation has fibres of cardinality |H∩K|. Hence the entropy difference is
log₂(|M|/|H|)+log₂(|M|/|K|)−log₂(|M|/|H∩K|)=log₂ Δ.
Each group averaging map is an orthogonal projection, with range the corresponding invariant functions. In the right regular action only identity has nonzero trace, equal to |G|. Therefore
tr(PQ)=|G| |H∩K|/(|H||K|)=|G|/|HK|=rΔ.
Since PR=RP=QR=RQ=R,
||PQ−R||_HS²=tr(QP²Q)−tr(R)=tr(PQ)−r.
The signed block PTP=2A−P, and T²=I. Thus W=P−(2A−P)²=4(A−A²).
If W=0 then (I−P)TP=0, so P commutes with self-adjoint T and hence Q. A product of commuting projections is the projection on the intersection of their ranges, here the M-invariant functions, so PQ=R. The trace identity then shows Δ=1. Conversely Δ=1 gives PQ=R and W=0. The rank and eigenvalue statements follow because the common range is precisely R, and a unit eigenvalue of PQP on ran P lies in ran Q.

## Matched-rank counterexample
Write permutations in array notation on {0,1,2,3}; composition a∘b maps i to a[b[i]]. Take G=S₄×C₆ (order 144), H=⟨((3,2,1,0),0)⟩. Compare:
- K₁=⟨(0,1,3,2)⟩×{0,2,4}.
- K₂=⟨(0,2,3,1)⟩×{0,3}.

Both have |H|=2, |K_i|=6, |H∩K_i|=1, |HK_i|=12 and |M_i|=24. The first S₄ component generates a dihedral subgroup of order 8 with the given H-generator; the second generates A₄ of order 12. In each case the cyclic component is independent in K. Hence r=6, rank P=72, rank Q=24, Δ=2, tr A=12, and the common-record information is one bit.

Exact convolution counts:
| quantity | K₁ | K₂ |
|---|---:|---:|
| tr(PQ) | 12 | 12 |
| tr(PQPQ) | 9 | 8 |
| tr W | 12 | 16 |
| tr W / r | 2 | 8/3 |
| ||PQ−R||_HS² | 6 | 6 |

The count of products returning to identity in the list (h,k,h',k') is respectively 9 or 8 out of 144, so multiplication by |G|=144 gives the listed trace. This proves different return defects even with matched ambient size, all three projection ranks, intersection size, first moment, and entropy. Neither scalar entropy nor counting the record alone decides the needed signed return geometry.

## Replay and role in the research arc
The supplied replay code enumerates every ordered subgroup pair in S₃, S₄, D₈, D₁₀, D₁₂ and D₁₆ (1,717 pairs). It tests the group count, first moment identity and zero-defect equivalence exactly using Fractions. The matched-rank counterexample is independently replayed below.
Sources: D68 in the [original integrated report](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/Results.md); [F09/marked geometry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Geometry.md). This supplies a concrete shared theorem rather than an analogy. Next, seek an intrinsic native .obl lawful-contact instance of these averaging maps, with a named physical readout and common carrier. Do not treat uniform reference weights or subgroup averaging as derived occurrences until proved. Derive the second-moment profile from legal signed contact data or price the missing tests.

## Prior-art boundary (initial search, not priority certification)
The group-characterizable entropy formula is classical: [Chan and Yeung, IEEE TIT 48(7), 1992–1995 (2002)](https://www.mit.edu/~6.454/www_fall_2002/dslun/chan_yeung.pdf), §II, gives entropy as logarithm of subgroup index, hence part 1 is a direct specialization. The projection interpretation of conditional expectation and projection-angle spectrum are standard linear algebra; neither is presented as novel. The new work here is the exact cross-Obelisk correspondence and the matched-rank finite counterexample to identifying the two scalars. A separate focused literature review is required before assigning that witness world priority.

## Strengthening: different exact minimal signed carriers and entire recurrence spectra
Let V=ran P and L=(I−P)TP restricted to V. For any self-adjoint involution T, the smallest T-invariant subspace containing V is V+TV, because T²=I. Its additional dimension is rank L=rank W, since W=L*L. In the coset model rank W=rank(PQP)−r: A has unit eigenspace exactly ran R, zero eigenvalues contribute zero to A−A² and all remaining positive eigenvalues are strictly below one.

The exact H/K coset incidence matrix, up to positive row/column normalization, represents P restricted to ran Q. Its rank equals rank PQP. Gaussian elimination over ℚ on the 72-by-24 binary incidence matrices gives ranks **18 and 24** for K₁ and K₂. Thus the original 72-dimensional record requires **12 versus 18 additional signed directions**, i.e. minimum T-invariant dimensions **84 vs 90**, despite identical entropy, carrier counts and first spectral moment.

The non-common moment sums are m₁=6 in both, m₂=3 and 2 respectively. Since rank(A−R) is 12 and 18, equality holds in (Σ λ)²≤rank(A−R) Σλ² in both. Hence the non-common spectrum is exactly λ=1/2 repeated 12 times vs λ=1/3 repeated 18 times. All positive integer moments are therefore
m_k(K₁)=12/2^k,     m_k(K₂)=18/3^k.
Entire alternating-return response differs despite matched one-step entropy. This also gives exact convergence factors 1/2 vs 1/3 for the compressed alternating sequence; a single scalar entropy does not select one.

More generally tr((PQP)^k)=tr((PQ)^k) is |G| times the fraction of alternating H/K words of length 2k whose product is identity. These are finite combinatorial counts and do not require an actual stochastic transition law. Subtract r to get m_k. With s distinct positive non-common eigenvalues, first 2s moments m₁..m₂s recover the entire spectrum and multiplicities: the positive Hankel matrix (m_{i+j+1})_{i,j=0}^{s−1} factors through Vandermonde columns with positive weight multiplicity times λ, so is invertible. Solve the linear recurrence for the monic degree-s characteristic polynomial of the support, then recover positive multiplicities by Vandermonde inversion. This is the classic finite moment/Prony mechanism, not claimed novel in itself. The native question is whether actual relative contact supplies those alternating word counts and at what cost. It directly links the older hidden-return, completeness and predictive-rank work to the signed entropy locus while keeping physical weighting distinct.
