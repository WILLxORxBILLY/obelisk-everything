# Reading a returned frame with quaternionic cells

[Signed descent](SIGNED-DESCENT.md) forces 256 possible signed operators above the identity grade transformation. How can these be told apart when the charged labels themselves are skew, hence unavailable as real observables?

Here is one operational contract. Supply the real 16-dimensional representation of the signed algebra, trace-one positive preparations, and ordinary real positive-operator measurements. Extend hot-product lifts multiplicatively to the full algebra. The extension exists because each lift is canonical conjugation corrected by a character, hence conjugation by an orthogonal operator. It is unique because the axis units generate the algebra. A returned frame acts by conjugation by J_t, multiplying J_s by (−1)^B(t,s). The scalar ambiguity ±J_t cancels. Nothing here detects a central spin sign as a phase, assigns fermion parity, or verifies that a specified source occurrence was used.

There are three different prices.

* **Exact expectations on a reproducible input.** Eight fixed local readouts suffice, with optimal minimum absolute bias 1/2 on these tests.
* **One copy of the calibration output.** With uniform hidden frame, accessible information is exactly 1.25−h₂(3/4) ≈ **0.43872 bits**, although the Holevo quantity is two bits and the frame entropy is eight.
* **One use on an optimized input with a protected real reference of dimension m.** The best uniform full-frame guessing probability is **min(1,m/16)**, allowing joint readout and arbitrary input preparation.

## Optimal common bias on the local panel

Use the two orthogonal quaternionic cells of [Foundations §3](../joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md). In the first use J_s for s=6,33,36,37 as A₁,…,A₄. In the second use 9,18,115,143 as C₁,…,C₄. All eight masks are singular and independent. Within either list the symmetric involutions anticommute pairwise, and across lists they commute. For a,c in {−1,+1}⁴ write

    D_a = I + Σ aᵢ Aᵢ / 2,       F_c = I + Σ cᵢ Cᵢ / 2.
    ρ_(a,c) = D_a F_c / 16.

Each sum after I squares to I. The commuting product is positive and its trace is 16 by grade orthogonality. Each state has rank four with nonzero eigenvalues 1/4. Prepare the all-plus state. The two sign vectors after the return are the eight character evaluations, which determine t by nondegeneracy of B. Measuring Aᵢ or Cᵢ gives expectation aᵢ/2 or cᵢ/2 respectively. These are ordinary local symmetric operators. The joint hidden sector does not obstruct frame calibration.

For any state, its four A expectations form a vector of Euclidean norm at most one. Every real linear combination of the Aᵢ squares to its coefficient norm squared times I. The same holds for C. This bounds the smallest of the eight absolute biases by 1/2, as attained. With independent re-preparations and a fixed reproducible return, repeat each commuting pair Aᵢ,Cᵢ on N copies and take empirical signs. By Hoeffding and a union bound the total error is at most 8 exp(−N/8), using 4N outputs. No single-use guarantee follows from exact expectations.

## Accessible information of the calibration ensemble

Let t be uniform, so the eight signs are independent fair bits. Averaging gives I/16. The entropy difference is 4−2=2 bits. For a finite POVM with output Y, apply

    I(a,c ; Y) = I(a ; Y) + I(c ; Y | a).

Each nonzero outcome gives a posterior on a proportional to 1 + a·r/2 with ‖r‖₂≤1. Indeed averaging over c leaves D_a/16 and r consists of the four A expectations in the trace-normalized effect. Conditional on fixed a, the posterior on c has the same form with the C expectations in the normalized positive operator D_a^(1/2) Eᵧ D_a^(1/2). No factorization of the effect is required.

The divergence from the uniform four-bit prior of any such posterior is

    E[(1+U) log₂(1+U)] = E[1 − h₂((1+U)/2)],
    U = Σ εᵢ rᵢ / 2

for independent uniform signs ε. By symmetry and the power series of the logarithm, the last integrand is Σ_{k≥1} U^(2k) / (ln(2)·2k(2k−1)), including the endpoints by continuity and monotone convergence. Its expectation is largest when |rᵢ|=1/2 for all i. First scale to norm one. At fixed s=rᵢ²+rⱼ² each even moment of the two-term unscaled sum equals

    ((s+2rᵢrⱼ)^k + (s−2rᵢrⱼ)^k)/2.

Expanding gives a polynomial with nonnegative coefficients in (rᵢrⱼ)², maximized by equal magnitudes, strictly for the fourth moment when magnitudes were unequal. Adding the independent symmetric remainder preserves this comparison by the binomial expansion. A maximum exists by continuity, so no unequal pair survives at a maximum. The resulting |U| equals 1 with probability 1/8, 1/2 with probability 1/2, and zero otherwise. Each of the two mutual information terms is at most 1/8+(1−h₂(3/4))/2. General measurements give the same bound by finite outcome partitions.

For attainment, take the 256 effects E_(u,v) = D_u F_v / 256. They sum to I and have conditional probabilities (1+a·u/4)(1+c·v/4)/256. Thus both posterior bounds are tight simultaneously. The outcome labels themselves guess the full frame with probability 1/64. No other decoder with this ensemble does better, since ρ≤I/4 and the sum of traces of its decision effects is 16.

## Changing the probe contract

For one use, allow an arbitrary state on the bank and an untouched real reference of dimension m, followed by a joint measurement. These are the only available output systems. Every output density operator is ≤I, so for 256 equally likely alternatives the guessing probability is ≤16m/256. For m≤16 take

    Φ = Σ_{i=1}^m eᵢ ⊗ eᵢ / √m,      Φ_t = (J_t ⊗ I)Φ.

Averaging conjugations by J_t annihilates every nonidentity basis grade since every nonzero mask has a nontrivial character. Thus the average of the orbit projectors is I/(16m), using the reference marginal I/m. The scaled projectors (m/16)|Φ_t⟩⟨Φ_t| form a POVM attaining m/16. For m≥16 use a 16-dimensional subspace. This is the real orthogonal bank instance of the dense coding correspondence. See R. F. Werner, [All teleportation and dense coding schemes](https://doi.org/10.1088/0305-4470/34/35/332). The reference carries entanglement across the unknown action. Supplying such a register, preparation and readout is a substantive additional assumption.

## Replay

Run `python3 -B calibration.py`. It constructs four hyperbolic pairs from the same comparison bank. In the resulting binary coordinates x,z, the real signed permutation sends e_i to (−1)^(θ(t)+z(t)·i) e_(i+x(t)). Here θ is the upper triangular quadratic correction for the alternating difference of η and z(t)·x(u). The code checks all 65,536 ordered matrix products against η, then verifies the calibration state, biases, twirl, overlap probabilities and all 16 Bell resolutions by integer arithmetic. The last printed decimal only evaluates the information formula. The inequalities above are written proofs. Neither real preparation nor measurement is an instruction in the native replay.
