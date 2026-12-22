# Corrected rank-six argument • all seven mass columns

This replaces the general rank-six argument, coverage justification and proposed next reduction in [the frozen report](../REPORT.md). The [Locate correction](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7) identified the missing column. I reproduced its counterexample and used a smaller selection of tests for the replacement proof.

**Status.** Recursive cost completeness and the rank-five argument survive. The general three-fold argument is withdrawn. The full-bank replacement recovers the exclusions of all 256 original six-spaces and excludes one additional space. All 38 rank-five and 10 rank-six IDs remain globally open. The application assumes the [prefix normalization](../../../joint48/REPORT48.md) and the inherited [rank-five](../../../joint83/five/RESULT.md) and [rank-six](../../../joint83/six/RESULT.md) expansions.

## What broke

For a last-pair translation h let F denote the sum over each two-point orbit. Let t be a toggling affine operand, and suppose an earlier local indicator a also toggles. My earlier argument replaced a+t by an invariant affine function. It is invariant. Its own quadratic product can remain. The exact missing contribution is

    F(pt) = F(pa) + (a+t) F(p).

Membership of F(pa) in the proposed bank does not imply membership of the second term. The special calculation with F(p) a delta at zero and the delta included in the bank survives because any function times that delta is a scalar multiple of it. [Probe.delta](Probe.lean) verifies the two-sheet identity away from the support. General projections have no such premise.

For directed table 2709 use the following functions over the six operand bits. Here ∨ denotes Boolean OR, and + is XOR.

    a = (w₀ ∨ w₁) + w₃ + w₅
    b = (w₂ ∨ w₃) + w₁ + w₄
    d = (w₄ ∨ w₅) + w₀ + w₂
    p = abd + aw₃ + bw₀

This gives 0xe283ec2899022320 in increasing cell order, odd mass and six zero singleton moments. With V the span of one and the six operand bits, put

    W = VV + Σᵢ aᵢV + Σ_{i<j} aᵢaⱼV
      = VV + aV + bV + dV + abV + adV + bdV.

The actual 56 columns come from multiplying V by each of p, bd+w₃, ad+w₀, ab, a, b, d, 1.

| h | F(W + p V_invariant) | F(W + pV) | Folded 56 columns |
|---|---:|---:|---:|
| 16 | 31 | 32 | 32 |
| 32 | 31 | 32 | 32 |
| 48 | 32 | 32 | 32 |

[Generator](algebra.py) · [Three right inverses](counter.json) · [Kernel arithmetic](Bank.lean). This refutes the proposed algebraic implication. Existence of a 31-AND completion of this mass was never required to refute that implication and remains unestablished.

## Replacement for the ten rank-six patterns

Let E denote centered target parity, z the 32 raw coordinates, and U the six-dimensional raw span. For f of degree at most three on U put

    J(f) = (E[f], E[f z]),       Q(f) = E[f z zᵀ].

There must exist a four-dimensional binary subspace D of these functions on U satisfying

    J(f)=0 and rank Q(f) ≤ 28    for every f in D.

The 15 nonzero words use the same lift. A period in a last-pair direction is no longer required.

1. **Keep the whole bank.** The first-column expansion puts the mass and all first moments in W+pV. Adding constants to the three indicators leaves W unchanged. The raw directions lie in V+span{a,b,d} because the affine normalization uses only earlier pair products. Products of two raw directions consequently lie in W, using Boolean idempotence. The raw-to-operand cell map is bijective. Orthogonality to W thus kills all raw degree-at-most-two tests. On six bits the orthogonal complement of degree ≤2 is degree ≤3. Products have degree at most five and sum to zero, and the two dimensions are 22 and 42.
2. **Select before testing p.** For each directed table select an 11-dimensional subspace of W-perpendicular. Intersect it with the kernel of the seven evaluations against p, pw₀,…,pw₅. This leaves dimension at least four for every common p. A constant change in p adds only V. The selected subspace is independent of p. [Rank-nullity and transport](Probe.lean)
3. **Bound the fifth-order form.** Apply a surviving test λ to the shared second-moment expansion. VV vanishes, so the terms bᵢtⱼ disappear. Constant parts of L and bᵢ vanish because λ kills S, pV and aᵢV. The terms touching L factor on the left or right through its same six nonconstant coefficients, for total rank at most 12. For the other terms define Gᵢ=⟨λ,aᵢwwᵀ⟩. Write B with zero diagonal blocks and complementary off-diagonal blocks G₃,G₂,G₁. The remaining term has form Cᵀ B C through the common 18 coefficients. As Gᵢ is unchanged on adding constants to aᵢ, the check covers all offsets. Under changes of the three operand bases the blocks transform by congruence, with the gate indices permuted together. Our selected tests give rank B ≤16. This proves 12+16=28. The factorization is necessary for every λ with the same L and C. The rank screen relaxes this last requirement.
4. **Apply to the raw target.** A change of raw basis acts invertibly on the cubic domain and by congruence on Q. Thus one test of a full span covers every ordered basis. J uses orders through four. Q uses through five. For rank five the previous direct argument still gives a four-space with bound 24. We retain the direct rank-five exclusions separately.

## Finite proof data

The ordered pair of outgoing covectors of one source has five GL₂ types. The two zero positions, equality and independence determine the orbit. For clarity the possibilities are both zero, only first nonzero, only second nonzero, equal nonzero, or independent. Permuting three gate labels gives 30 representatives. [verify.py](verify.py) finds an explicit block permutation and invertible two-bit map transporting the three indicators for every one of the 4,096 tables. This is a symmetry of the enlarged bank. It requires no permutation of a causal circuit.

The computed maximum dimension of W is 53. [select11.py](select11.py) takes the kernel of λ ↦ B inside W-perpendicular and extends that basis to 11 vectors in elimination order. There are 19,588 middle images counted across the representatives, 17,435 distinct. The smaller enumeration suffices because only a fixed 11-space is needed before the seven constraints. These are maxima on the selected spaces, so their histogram differs from Locate's larger search.

| Maximum rank on selected middle image | Number of directed tables |
|---|---:|
| 4 | 1 |
| 10 | 81 |
| 12 | 486 |
| 14 | 2,916 |
| 16 | 612 |

[Bank](Bank.lean) checks 51,582 scalar entries including three right inverses, annihilations, selector identities and upper-triangle entries of the three alternating G blocks. [Middle](Middle.lean) checks two vanishing products per supplied matrix. The two nonzero vectors have different leading bits, checked independently in [verify.py](verify.py). The middle images use linearity, so kernel directions need no enumeration. [Selections](selections.json) · [Null vectors](null.json) · [Verification](verify.log)

## Target computation

[The main run](target.py) uses the centered star-union cubature checked against every squarefree reading through degree five in [the original audit](../cross.log). [The independent run](independent.py) starts from the same 8,481 points and evaluates products by bitset intersection. It computes the kernel on the 42 monomial coefficients using low pivots, combines matrices in Gray order and grows every compatible linear space. It agrees with the cell-word computation on all 131,839 nonzero kernel elements, including the complete lists at rank ≤28. Of the 257 spaces, 256 have cubic-kernel dimension nine and one has dimension ten.

| Largest dimension with rank at most 28 throughout | Six-spaces |
|---|---:|
| 1 | 178 |
| 2 | 79 |
| 3 or more | 0 |

There is a short final check. For the list S of nonzero surviving kernel indices, take any x in S. A four-space through x would put at least 14 indices in S ∩ (x+S). Even a three-space would require six. The observed maximum is four. [Lines](Lines.lean) checks the supplied bitsets with XOR permutations and four iterations of clearing the lowest set bit. [Target lists](spaces.json) · [Census](target.log) · [Independent log](independent.log)

The additional basis is (2097672, 553680896, 4259904, 1073742096, 134234128, 84410368). Its unique rank-22 relation has cell word 0x2222222221212121 and period 8. It passes the old single-test condition. The other ranks are 28 (7), 30 (287), 32 (216). Only eight nonzero relations qualify. [Native replay](native.py) checks 503 rank-30 lower certificates using 30 selected independent rows per matrix, each with a right inverse, as well as the counterexample and its folded right inverses. The row selection and link to the target are executable checks. The files under native contain zlib-compressed request and reply pairs with expected digests.

## Collision, repair and remaining reduction

The old three-fold argument cannot be repaired by dropping the toggle again. Keeping all seven mass columns suffices for the dimension argument. The program also checks an auxiliary observation with 16 distinct labels over a constant record. Four binary probes suffice and fewer have at most eight outputs. [Local receipt](local.json). That minimum is for the observation experiment alone. No minimum gate repair is claimed.

The coordinate span (1,2,4,8,16,32) survives this rank screen. The four cell words in [verify.log](verify.log) are independent and their fifteen nonzero sums have ranks at most six. This is a concrete counterexample to sufficiency of the screen. Realizability of a corresponding circuit is unknown.

Given a surviving D the next test must preserve one common L and C. For all f in D the lift must give Q(f)=LᵀA(f)+A(f)ᵀL+CᵀB(f)C with the same first-column equations, a single mass, and a common transport. One further necessary condition follows directly. Put K=ker L ∩ ker C. Then dim K ≥ 8 and every Q(f) maps K into the same subspace im Lᵀ of dimension at most six. Thus for any basis of D the span of all images Q(f)K must have dimension at most six. This simultaneous condition is a deduction from the displayed factorization. The census used only the rank condition.

## Scope of verification

[Probe](Probe.lean) proves rank-nullity with all seven columns, the injective transport, a factorization-to-rank bound, and the simultaneous subspace implication conditional on vanishing and factorization. [Bank](Bank.lean), [Middle](Middle.lean) and [Lines](Lines.lean) check packed integer identities on supplied arrays. The passage from unrestricted gates to the normalized chart, the factorization derivation, the mapping of the masks to the generated files and all 131,839 target ranks are not formalized end to end. Two executable computations checked the target ranks with the same frozen cubature. This is neither a proof of a general 32-gate lower bound nor a construction of a 31-gate solution.

The previous rank-six one-period criterion is withdrawn, including its proposed reduction to four raw directions plus a fifth. The old 256 exclusions hold by the new calculation. The original [recursive cost equivalence](../Recursive.lean), the direct rank-five calculation and the conditional delta-mass calculation are separate. The correction preserves all previously hashed files.

Run `bash replay.sh` for the short checks or `bash replay.sh full` to rerun data generation, the two target computations, the four single-file Lean checks and native expected-receipt replay. The full calculations were run in stages. The short script was run as a unit. The manifest excludes its own hash and the short run log.
