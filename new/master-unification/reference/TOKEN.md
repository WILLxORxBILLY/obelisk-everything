# A returned marker cannot be a hidden continuous phase standard

[Core XI §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) · [The paired alternative](READER.md)

## Bare source

Suppose only bare outputs Pθ are supplied, with any fixed finite number of copies. Grant an arbitrary finite-dimensional reference ρ with a continuous circle action. A covariant instrument on copies and reference has a neutral classical outcome and must return the same reference **marginal** at every θ. Even allowing correlations with other outputs, its outcome probabilities are independent of θ.

Here is a finite-dimensional proof to specify the exact return quantifier. By covariance fix the probe at P₀ and move the reference round its entire orbit ρₜ. The same quantum instrument now induces one channel T on the reference fixing every ρₜ, with outcome subchannels summing to T. Restrict to the support of their average ω. This support is invariant under every subchannel Kraus operator since Tω=ω. It carries a faithful stationary density.

The fixed space of the unital adjoint T* is the commutant of these Kraus operators and their adjoints. Indeed for a fixed X, sum (XK−KX)* (XK−KX) over Kraus operators K. The result is T*(X*X)−X*X, positive with zero ω expectation, hence zero. Apply also to X*. The converse follows from normalization. Thus the fixed space is a finite-dimensional star algebra, unitarily of the form ⊕ᵢ M_{rᵢ}⊗I_{sᵢ}. Each Kraus operator has blocks I⊗Kᵢ. Each block channel has a stationary density τᵢ, for example by averaging iterates. The matrices ⊕ᵢ Xᵢ⊗τᵢ are all stationary, and exhaust the stationary space because T−I and its adjoint have equal nullity. This argument also rules out hidden stationary inter-block coherences.

Every outcome probability therefore depends only on the trace weights of these central blocks. On the orbit each such trace is a sum of eigenvalues of ρ, since every ρₜ is block diagonal. It varies continuously in a finite set and hence is constant. This proves the claim, including mixed references and marginal-only return. A promise of return for just two isolated inputs does not give this connected-orbit proof.

This is the nondisturbance mechanism of established no-broadcasting results, compare [Marvian and Spekkens](https://arxiv.org/abs/1812.08766) and [Lostaglio and Müller](https://arxiv.org/abs/1812.08214). The distinction here is its application to the actual h=3 orbit versus the pre-decoding construction. A fixed finite group, approximate return or an unbounded system requires a separate argument.

## If consumption is allowed

For the direct **single expectation** of f with a known affine rescaling, integer phase-weight gap eight in the reference is necessary, and four bare copies are necessary. Each bare density has modes 0,±2. A joint invariant observable pairs a data mode with the opposite reference mode. The sharp orbit has a nonzero eighth harmonic. Neither a shorter data word nor a reference lacking the corresponding coherence can supply it. This is a Fourier selection rule. Nonlinear processing of several other expectation values is a different task.

One expendable real two-plane carrying angle 4θ attains both bounds with arbitrary invariant joint effects. Prepare a known unit ray there. With A,D=JA choose z=⟨A⟩+i⟨D⟩ and orient so it transforms with weight two. The token's analogous complex coordinate w transforms with weight eight, with initial value 1. Then

    u⁴+v⁴ = (3|z|⁴ + Re(z⁴ conjugate(w)))/4

at that calibration. Each term is an expectation on four data copies and the one token. Use the tensor product of the corresponding linear observables and take the real Hermitian part. Cold fourth powers are already invariant. Add the terms and divide by 16. A known norm bound permits conversion into one bounded binary effect by shift and scaling. A one-dimensional reference density is invariant, so the plane is minimal in real dimension. This argument grants a weight-four transformation law, preparation and measurement, without deriving them from the 32 words.

## Why the paired reader evades this limit

A returned Q marker never supplies an eighth harmonic. The [encoded preparation](CROSSED.md) carries multiple phase weights whose sums can cancel while their column products disagree. For instance four positive-product columns can have zero total weight in every group. The logical rotation at the source acts differently from rotating the four already encoded preparations at the reader. A covariant encoder with only invariant ancillary states applied to bare data could not realize this task, by pulling the distinguishing effect back through the encoder. The retained resource is the relation between independent joint preparations under a common local phase convention, together with actual access before decoding.
