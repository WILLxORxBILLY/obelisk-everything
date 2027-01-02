# A sharp barrier for substitution between tested ports

[Audit](BRIDGE.md) · [Error transfer](TRANSFER.md) · [Exact arithmetic](controls.py)

Perfect localization at two instants does not prove an uninterrupted material history. The [peer obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/CONTINUITY.md#6-scope-and-reproduction) permits a temporary swap out and back. Here is the minimum dynamical resource for such a failure, including a strictly cheaper operation than two ordinary complete swaps.

## Contract and sharp answer

Fix a named D-level material system S throughout the gap. A referee retains the other half of a maximally entangled input. At the first cut the system carries the input in a calibrated frame and factors from pure memory. At the second cut it carries U applied to that same arbitrary input and again factors from memory. The final memory need not equal the initial one. These are precisely the perfect exposed-cut conclusions of the matched test for F=1, T>0, H=0 with independent repetitions. Include all inaccessible systems in an initially purified apparatus. Between the cuts grant a piecewise continuous joint Hamiltonian B(t) on system and memory, no access to the referee, and charge

    ℒ = ∫ (λ_max B(t) − λ_min B(t)) dt / (2ℏ).

This is a physical action in angle units. It is not inferred from elapsed time or turn count. No microscopic continuity is assumed outside this named factorization. With arbitrary finite memory and arbitrary such control the following are the **exact minimum actions**, for every unitary U.

| Forbidden event at some intermediate instant | Minimum ℒ |
|---|---:|
| The system channel is entanglement breaking | 2 arccos(1/√D) |
| The system channel is constant, independent of the input | 2 arccos(1/D) |
| The system is reset to a prescribed pure state | π |

In particular a correct port experiment with *no* speed or action premise allows complete substitution. With a bound strictly below the second threshold it excludes full substitution at every instant. With a bound below the first it also guarantees surviving entanglement with the reference at every instant. This is a statement about coherent information on the named system. It does not identify microscopic particles.

## Lower bounds

A pure vector path has projective length equal to integrated energy deviation divided by ℏ, bounded by ℒ by the variance bound for a bounded spectrum. For completeness, after choosing parallel phase the projected speed is ‖(B−⟨B⟩)ψ‖/ℏ by the evolution equation. The spherical angle between unit endpoints is at most path length, and taking the absolute endpoint overlap only decreases the angle. The deviation bound follows from (B−λ_min)(λ_max−B)≥0. This is the standard [Anandan–Aharonov geometry](https://doi.org/10.1103/PhysRevLett.65.1697).

For an intermediate entanglement-breaking channel the reduced Choi state is separable. Its overlap with either maximally entangled endpoint projector is at most 1/D by Cauchy–Schwarz on each product ket. For a constant channel it is I/D⊗σ and both overlaps equal 1/D². Projecting onto the endpoint Bell line with arbitrary memory bounds the overlap of the purifications. Apply the angle bound on both halves and add. For a prescribed pure reset choose a system input mapped at ingress orthogonally to that ray and an input mapped at egress orthogonally to it. These may be different. Each half must pay π/2 because the Hamiltonian bound is uniform over all inputs.

A more general consequence is that Choi Schmidt number ≤k at some time costs at least 2 arccos √(k/D), since each rank-k pure component has squared overlap ≤k/D with either Bell vector by its Schmidt expansion.

## Attainment for all endpoint gates

Write F_V ψ=Vψ⊗m_V for V=I,U. Suppose an intermediate isometry Z has F_V† Z = c I for both V, 0≤c<1. The map (Z−c F_V)/√(1−c²) is an isometry orthogonal to F_V. Rotate on these two copies of the whole input space by arccos c and act trivially elsewhere. The generator of the rotation has extreme eigenvalues ±1 in angle units. First use the rotation for I, then reverse the one for U. This gives the exact required channel on every input including external references. The two rotations need not commute. Scalar phases on the memory may be chosen freely.

* For a constant channel take two D-level memory factors, Zψ=Φ_{S,M₁}⊗ψ_{M₂}, and m_V with components conjugate(Vⱼₖ)/√D in basis (j,k). Direct contraction gives c=1/D. The intermediate state on S is maximally mixed. A preinstalled common standard blank can be obtained by a fixed choice of memory coordinates.
* For an entanglement-breaking channel choose an eigenbasis of U, set Z|j⟩=|j⟩|j⟩ and m_V to the vector of conjugate eigenvalues of V divided by √D. Then c=1/√D. At the midpoint the reduced channel dephases completely.
* For a pure reset take Zψ=|blank⟩⊗ψ in a memory subspace orthogonal to both fixed endpoint memory vectors. Then c=0.

These are physical control upper bounds under the stated free Hamiltonian choice. No implementation of these Hamiltonians by the original syntax is presumed. A generic exact replacement at output rank r needs at least Dr environment dimensions because its normalized Choi rank is Dr. If r<D a missing support vector forces π by the pure-reset argument. Thus attaining the faster constant-channel boundary requires at least D² memory dimensions and the construction reaches it. Requiring a clean return to one fixed initial memory vector for U≠I changes the upper-bound contract.

## Noisy endpoints

Take τ₂ and a,b,d,δ from [the transfer proof](TRANSFER.md), on the work path without inserted audit pulses. At ingress the Bell vector is within 2√a of a product Bell endpoint. At the second port embed memory by n↦(W₀n, √(I−W₀†W₀)n), using this fixed mathematical embedding only for comparison. The true Choi vector is within √a+√b of the controlled middle. Dropping the second memory component costs √d. Normalizing the two remaining h± costs at most 2√δ by the terminal estimate. Hence the second port is within (√3+2)√δ of the controlled Choi vector for Y*. That vector has maximal overlap √((1+|γ|)/2) with a Bell endpoint times memory, by aligning the two energy phases and taking the normalized sum of the phase-aligned memory vectors. For a certified lower bound g on |γ| the two angular allowances can be taken to be

    β₀ = 2 asin(min(1,√δ)),
    β₁ = 2 asin(min(1,(√3+2)√δ/2)) + acos √((1+g)/2).

Cap each at π/2. A forbidden event having ideal one-sided angle θ now requires at least (θ−β₀)₊ + (θ−β₁)₊ by triangle inequalities. Apply to the first two rows of the table with θ equal to half the displayed cost. This is a sufficient stability certificate, with sharp thresholds at perfect data. It requires a calibrated bound on the action of the **entire** relevant dilation. No estimate of system energy alone bounds a hidden swap generator. Drift must be controlled at the level of the process at the cuts, not just the final readout.
