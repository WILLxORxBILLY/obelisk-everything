# Orthogonality and the entropy of otherness

**The entropy of a binary difference is maximal exactly at orthogonality.** Which vectors and which bit matter.

## Two sign records

Represent two aligned binary records by signs uᵢ and vᵢ. Give position i weight wᵢ ≥ 0 with total weight one. Their comparison bit D is one when the two signs differ. Without naming either answer positive, the identity is

    ⟨u,v⟩w = Σᵢ wᵢ uᵢvᵢ = Pr[same] − Pr[other] = 1 − 2 Pr[D=1].

Thus H(D) = h₂((1 − ⟨u,v⟩w)/2), where h₂ is binary Shannon entropy in bits. Exactly one bit occurs when the inner product vanishes. This uses the uncentered sign product. It is not a test for statistical independence. One column could be constant and the other balanced.

The previous [three-charge experiment](../otherness/Pooled.lean) gives 3 − 6q(s,t) = s·t. Hence the pooled disagreement bit is maximally uncertain exactly when s·t = 0. The vectors here are charge biases. Orthogonal Hilbert-space state vectors of a pure qubit have opposite Bloch vectors. The two meanings of orthogonality must be kept separate.

For the [crossed example](../tie/README.md), the three conditional disagreement rates are 7/18, 7/18 and 13/18. Pooling gives H(D) = 1 bit. Given the charge, H(D | charge) is about 0.926854 bits. The separate direct reader with probability 7/12 has about 0.979869 bits. [Lean checks the strict inequality](Entropy.lean#L44). The difference bit can be perfectly uncertain without imposing a probability law on another detector.

## One record compared with itself

For two independent draws from the same binary source with probability p, the disagreement rate is q = 2p(1−p). The exact source entropy follows from q.

    |2p−1| = √(1−2q)
    H(source) = h₂((1−√(1−2q))/2).

This is distinct from H(D) = h₂(q). If the binary record is a branch of the [Obelisk mass fold](../../../obelisk-v2/2031/geometric-dynamics-investigation.md#L1088), its normalized amplitude vector is ψ = (√p,√(1−p)). Reversing the second amplitude gives Zψ. The inner product ⟨ψ,Zψ⟩ equals 2p−1. The two vectors are orthogonal exactly when that branch carries one bit. This representation starts with a probability. It introduces no law for measuring an unknown state.

## A finite distribution

[The tree proof](Entropy.lean#L81) combines the inversion with [the existing chain rule](../../../obelisk-v2/2031/geometric-dynamics-investigation.md#L1124). Prune zero-mass branches. At every internal node v keep its mass mᵥ and the disagreement rate qᵥ of two independent child selections conditional on reaching it. Then

    H(leaves) = Σᵥ mᵥ h₂((1−√(1−2qᵥ))/2).

The sum needs the node masses. No branch orientation is needed. The four-leaf example from §14.3 has masses 0.4, 0.2, 0.3, 0.1.

| Node | Mass | Disagreement | Weighted bits |
|---|---:|---:|---:|
| Root | 1 | 12/25 | 0.970951 |
| First pair | 3/5 | 4/9 | 0.550978 |
| Second pair | 2/5 | 3/8 | 0.324511 |
| Total | | | 1.846439 |

A single global disagreement rate loses information for three or more outcomes. For instance (1/2,1/2,0) and (2/3,1/6,1/6) both give q = 1/2 but have entropies 1 and about 1.252 bits.

The comparisons recover an entropy value once the Shannon functional is specified. The location of the maximum alone cannot select that functional. For example, 4p(1−p) has the same maximum and differs elsewhere.

[Lean proofs](Entropy.lean) · [Verification](lean.log) · [Replay script](check.sh). The script expects the preceding study builds and the built v6 checkout in the workspace.
