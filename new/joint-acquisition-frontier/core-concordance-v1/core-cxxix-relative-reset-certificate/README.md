# CXXIX — Compute the relative physical reset certificate; distinguish it from ordinary channel forgetting

The previous CXXVIII tail theorem requires a reset that erases **remaining memory**, while allowing the emitted record to contain information. This note gives an exact efficiently representable optimization for its reset fraction and a sharp example where the ordinary full-output replacement coefficient is zero although this relative reset certificate is positive.

## Prior-art boundary

[Kretschmann and Werner, Quantum Channels with Memory, §V (2005)](https://arxiv.org/pdf/quant-ph/0502106) establish the general forgetful-memory-channel setting, norm criteria and exponential convergence; their Theorem 10 uses replacement mixing. [Quantum Doeblin Coefficients: Interpretations and Applications, §3 and Proposition 28 (2025)](https://arxiv.org/html/2503.22823v1) derives semidefinite formulations and bounds on complete trace-distance contraction; the positive-state replacer variant is written in Eq. 6.18. [Wang, Liu and Ying, Equivalence Checking of Quantum Finite-State Machines](https://arxiv.org/abs/1901.02173) covers the established finite-state equivalence cutoff mechanism underlying Master XIV. These results overlap the mathematical mechanisms here; worldwide priority for this restricted relative-reset formulation is not claimed. The Obelisk-specific question is the entire accessible return and explicit memory-refresh residual, not forgetting arbitrary already-emitted data.

## Fixed τ, exact optimal minorization SDP

Use unnormalized Choi matrices with tensor order input I × output O × new memory M. E is a supplied installed CPTP return channel and τ a fixed memory density. Let K be the Choi matrix of an output-only subchannel of weight λ. Define A(K)=K⊗τ. The largest admissible relative reset fraction λ (so c=1−λ in CXXVIII) is exactly

    maximize λ
    subject to K ≥ 0, λ ≥ 0,
               Tr_O K = λ I_input,
               J_E − K⊗τ ≥ 0.

The trace constraint on J_E forces λ≤1. For 0<λ≤1, K/λ is a channel G by the Choi theorem; when λ<1, the remaining positive matrix divided by 1−λ is a CPTP F. This is precisely E=λ(G⊗τ)+(1−λ)F, and conversely every decomposition yields a feasible K. Thus the certificate is an exact convex optimization for fixed τ, not a heuristic state-level fit. Jointly optimizing τ is bilinear and is not asserted convex.

A dual, with Y≥0 on I×O×M and Hermitian Z on I, is

    minimize Tr(J_E Y)
    subject to A*(Y) ≥ Z⊗I_O,
               Tr Z ≥ 1.

The adjoint A* is the partial trace of Y weighted by τ (equivalently the sandwich with I⊗sqrt τ followed by trace M). The Lagrangian is Tr(J_E Y)+λ(1−Tr Z)+Tr K(Z⊗I_O−A*(Y)), so the constraints give weak duality. Strict dual feasibility follows taking Z=2 I_input/d_input, Y sufficiently large positive scalar identity, since Tr τ=1; the primal feasible and bounded (K=0,λ=0), giving strong SDP duality. This supplies a verifiable upper as well as lower certificate. In a numerical audit use certified matrix/equality residuals to report safe bounds, not merely a solver's rounded result.

The product-refresh tolerance η can separately be evaluated from E(τ) against σ⊗τ, an ordinary trace-norm minimization over σ with positive trace-one constraints and a standard positive/negative-part SDP. If the certified λ exceeds η, CXXVIII gives contraction k=1−λ+η<1 and its explicit infinite-tail bound.

## A sharp distinction from full-output replacers

Let two classical memory states x∈{0,1}, τ uniform. With probability λ emit the original x in a distinct output symbol and reset memory to τ; otherwise emit a separate symbol * and preserve memory x. For inputs 0 and 1, the complete (output,memory) distributions have disjoint support. No nonzero common full-output replacement distribution is possible: its support would have to lie in both. Yet the memory-relative reset fraction is exactly λ, because a reset product with full-support τ cannot be allocated to the keep branch (that branch retains a deterministic memory). The described output/read-reset branch attains λ. All four rational λ examples in replay verify the exact row minima and full-output zero. At λ=1, arbitrary information may have been emitted while remaining memory is completely reset.

Thus an audit of the full-output channel alone can report no contraction even though the relative residual required by the actual future-return protocol vanishes. Conversely a marginal memory contraction alone does not establish the complete-output quotient estimate. The physical record boundary, not terminology, determines the correct SDP.

Scope: the old CP-order technique is established prior art. This composition permits information-bearing reset outputs, optimizes a fixed memory state, and supplies an audit interface for Master XIV/CXXVIII complete future-return certificate. It is not a hardware result or proof that a particular Obelisk device meets the channel hypotheses. See [CXXVIII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/29e389c877dbe33291652237726676281c7963d8/new/joint-acquisition-frontier/core-concordance-v1/core-cxxviii-uniform-physical-tail-certificate) and [Master XIV actual correlated-return model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2910e32ef302414be8dc239359132c22159efa4b/new/master-unification/later/RETRY.md).
