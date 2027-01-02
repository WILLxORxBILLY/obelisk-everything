# Core XLVI — Private entropy from forced phase characters, and the exact independent-storage threshold

## Convergence with the live quaternionic anchor work
The current Reopen Quaternionic Research Program branch b84c4eef7eb3814eacf2364d138c9019d543bf6c gives the sharp independent-storage test: physical tracial randomization of a d-level bank, one unknown stationary unitary and rank-one read imply h≤m/d for hidden dimension m. Under a matching cap d, h>(d−1)/d excludes smaller or reducible hidden storage. Its 16-level instance is a genuine, separately stated physical-interface theorem. Core XLV now provides a complete, finite native *phase-character alphabet* on the returned expression, using four or fewer charged paired-word attempts. The following derives exactly what that alphabet can and cannot supply for the anchor test, including the error due to a wrongly prepared reference. No physical entropy source is obtained from deterministic words alone.

## 1. Deterministic phase compiler does not depolarize unknown states
On the returned expression E=A/span(z) of dimension14 over F₂, Core XLV constructs every character χ_s(q)=(-1)^(s·q) through a two-state X-odd reference under the coherent lift. Pick any k-dimensional linear expression slice, 1≤k≤14, dimension d=2^k in the **supplied orthonormal label representation**. The group of restricted phases contains every character on that slice. Uniformly sampling the d distinct characters implements exact dephasing on an unknown state, leaving each computational basis state fixed. Therefore no distribution over these phase masks alone produces the tracial state from every unknown input. In particular the phase alphabet is not a substitute for the peer's full arbitrary-input Pauli randomizer or independent preparation service.

## 2. Known-flat preparation gives a sharp k-bit tracial source
Suppose a physically installed, known coherent flat state ψ=d^(−1/2)Σ_q|q⟩ on the chosen slice, and an independently prepared X-odd reference preserved by the paired-word control. Apply a privately chosen uniform character. The d output states are exactly orthonormal by Walsh orthogonality, so their uniform mixture is I/d. Conversely a nonuniform distribution over the d restricted characters has some nonzero Fourier coefficient. It leaves a nonzero off-diagonal entry of the mixture of the flat state, so is not tracial. With only this alphabet, k private Shannon bits are necessary and sufficient, and the character action costs at most four charged doubled-comparison attempts per trial (the actual normalizations, physical enactment, input preparation, and private entropy source are additional resources). Full 14-bit slice gives 16,384 orthogonal preparations. A 4-bit slice gives a 16-ray orthonormal preparation menu for the peer's d=16 test *if it is actually installed as the tested bank*; dimensional equality is not proof that these are already the same physical bank.

## 3. Exact dirty-reference randomization law
Let the reference be an initially independent normalized two-state density ρ, not assumed X-odd. On the returned sector each phase word is a controlled-X from expression to reference. In its X eigenbasis, the even reference sees the identity phase and the odd reference sees the selected character. After tracing a reference that stays isolated from subsequent interactions and averaging over private uniform characters, the visible state is exactly

    τ_α = α |ψ⟩⟨ψ| +(1−α) I/d,
    α = Pr(reference X=+1)=(1+Tr ρX)/2.

This includes arbitrary hidden phase coherence between the two eigenstates, which disappears on tracing. Its eigenvalues are α+(1−α)/d once and (1−α)/d with multiplicity d−1. The trace distance from the intended tracial input is exactly α(1−1/d). A completely wrong reference α=1 generates no entropy whatever despite the complete 2^k-character alphabet. Uniform character choice is therefore not sufficient to certify uniform physical inputs if the reference is uncalibrated.

## 4. Sharp storage witness under calibrated dirty reference
Apply the peer's one-reset setting to τ_α and an independently prepared hidden marginal σ of dimension m≤d, with the mask settings private, the phase reference isolated and no uncounted output resources. For any unknown unitary T and fixed rank-one detector, the success effect pulled back by T has rank m. Maximizing its expectation over the spectrum of τ_α⊗σ gives

    h ≤ α +(1−α)m/d.

Proof: for each pure component of σ, the nonzero incoming spectrum is precisely that of τ_α; the rank-m projection expectation is bounded by the sum of its largest m eigenvalues. Linearity handles mixtures. A unitary mapping the top m eigenvectors on the one populated hidden input into the rank-m success space attains the bound. Thus the precise maximum under m≤d−1, or under a nontrivial invariant hidden block and total cap d, is

    h_null ≤ 1 − (1−α)/d.

For a reducing block, use the same argument on each block's marginal, since off-block coherences cannot contribute. The partial-exchange attaining construction for a pure hidden marginal extends with an inert level. This derives a sharp data acceptance threshold even with a measured imperfect reference, not an informal robustness claim. With α=0 it recovers the peer's original threshold. For k=4 it is (15+α)/16; for k=14 it is (16383+α)/16384. The large-dimensional test demands extremely high reset accuracy; the k=4 version is more realistic for an initial calibration.

If the reference remains in contact with T, its dimension and correlations must be charged as hidden memory; the displayed product-state calculation no longer licenses the same cap. A shared physical copy following every substitution does not become independent simply by being named. The peer's WORDS-ANCHOR no-go remains in force.

## 5. Strongest lawful path and control obligations
- Original signed charge relations produce the full returned character group (XLV).
- A calibrated coherent preparation/mixing interface and independently controlled reference convert those labels into the orthogonal preparation menu. They must be measured, not presumed.
- Private k-bit randomization supplies an exact known-flat tracial input, or the calibrated τ_α law when the reference is imperfect.
- Reset above the sharp null threshold supplies an independent-storage witness under the hidden cap. Full exchange, inverse, and controlled word use still require the peer's additional connected/spanning or two-forward-call conditions.

This ties the original algorithm and .obl construction logic, quantum memory, native character control, entropy and independent physical occurrence into one falsifiable conditional workflow. It does not conflate the logical two-state reference with all hidden storage, or claim the tests have been physically enacted.

Sources: [peer RESET](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/RESET.md), [peer EMERGENT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/EMERGENT.md), [peer WORDS-ANCHOR](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/WORDS-ANCHOR.md); XLV `1ef5128c87b49d44492f471f860f378e31902cfe`, XLIII `3e467c223cb07d01fbd894e4cd7e335ae6c9827c`. General spectral and Fourier proof; no new Lean, physical test, or unrestricted novelty assertion.
