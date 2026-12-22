---
title: Stationary Identifiability, Precision Inversion, and Loop Sign χ
status: conditional-result
layer: dynamics
sources:
  - theory/dynamics/order3-contextuality-holonomy.md
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - engine/checks_2031/check_missing_history_identities.py
  - engine/checks_2031/check_mediated_acquisition_and_reflection.py
  - lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean
  - engine/coherent_bridge/test_stationary_coupling.py
  - turn-master-1/turn_178.md
  - Dirksen, Maly & Rauhut, Covariance estimation under one-bit quantization, arXiv:2104.01280 (abstract read)
  - Chandrasekaran, Parrilo & Willsky, Latent variable graphical model selection via convex optimization, arXiv:1008.1290 (abstract read)
breaks_ceilings: []
---

# Stationary Identifiability, Precision Inversion, and Loop Sign `χ`

**Plain words.** Three sites share one frozen Gaussian law. Counting how often each pair of sites lands on the same or opposite sides of zero gives each pair's correlation. Inverting the 3 × 3 correlation matrix gives the precision, and the sign of its loop gives `χ`. Every step uses only pairwise data. The loop sign comes from combining the three pairs under one common law, not from a three-body probe. Three limits apply. Snapshots do not identify the dynamics. A hidden fourth site can reverse the observed loop. The finite-sample cost is a separate statistical question.

This note extends the two-site theorem of [`mediated-relations-and-reflection-memory.md`](mediated-relations-and-reflection-memory.md) §1.10 to three sites. Section 8 is a proved theorem about the generator the engine runs. Sections 1–7 are proved under the stated Gaussian and instrument hypotheses. The finite-sample cost of the sign-odds estimator is not a theorem.

**Notation.** `Q` is a precision (stiffness) matrix. It is never canon's fixed reference `A` (`geometry 1.1`), and it is not the engine's constitutive damping `K(z)`. `K^{ij}` is a detected sign-association block. Statuses below: **Proved** (analytic proof given here), **Lean** (algebraic step machine-checked in [`MediatedAcquisition.lean`](../../lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean)), **Checked** (numerical check in [`check_mediated_acquisition_and_reflection.py`](../../engine/checks_2031/check_mediated_acquisition_and_reflection.py) or [`check_missing_history_identities.py`](../../engine/checks_2031/check_missing_history_identities.py)). A numerical check is never a proof.

## 1. Sign-odds → correlation → precision (Proposition S1)

**Hypotheses.**
1. One common law for `q = (q₁, q₂, q₃)`: centered, nondegenerate Gaussian, `q ~ N(0, Σ)` with `Σ = β⁻¹Q⁻¹`, `Q ≻ 0`, `Q_ii = k_i > 0`, `Q_ij = −c_ij`. For the frozen-`z` Gibbs law of a quadratic potential `E = ½qᵀQq + U(z)` this holds with `Q` the `q`-Hessian.
2. Every pair `(i, j)` is acquired under that same law, with fixed sign thresholds at `0` and fixed sign references for each site.
3. Each pair's acquisition has the factorized form of §1.10 of the mediated note. In the pooled symmetric instrument `K^{ij} = Λ Γ𝒥^{ij}Γ`, so `𝓡_ij = K_{++}K_{--}/K_{+-}²`. With endpoint-specific gains `K^{ij} = Λ Γ_i𝒥^{ij}Γ_j`, so `𝓡_ij = K_{++}K_{--}/(K_{+-}K_{-+})`. (Notation as in the mediated note §1.10: `Γ` detector gains, `𝒥` mark table, `𝓡` sign-odds ratio.) All four entries must be positive.

**Conclusion.**
- `C_ij = sin[(π/2) tanh(log 𝓡_ij / 4)]` is the correlation of `(q_i, q_j)`, and `C_ii = 1`.
- If `C = [C_ij]` is invertible, `P = C⁻¹` gives the partial correlations: `−P_ij/√(P_ii P_jj) = c_ij/√(k_i k_j)`. With a common stiffness this is `c_ij/k₀`.
- `χ := sgn(c₁₂c₂₃c₃₁) = −sgn(P₁₂P₂₃P₃₁)`.

*Proof.* Sheppard's orthant law gives `P(q_i > 0, q_j > 0) = ¼ + (2π)⁻¹ asin C_ij` for a centered bivariate Gaussian. So the mark table is `𝒥 = ¼[[1+ω, 1−ω], [1−ω, 1+ω]]` with `ω = (2/π) asin C_ij`. In either invariant the gains cancel (**Lean** `endpoint_invariant_gain_free`, `pooled_invariant_gain_free`), leaving `𝓡 = ((1+ω)/(1−ω))²`. So `log 𝓡 = 4 artanh ω`, and solving gives `C_ij`. Write `Δ = diag(Σ)^{1/2}`. Then `C = Δ⁻¹ΣΔ⁻¹` and `P = C⁻¹ = βΔQΔ`. Hence `P_ij/√(P_ii P_jj) = Q_ij/√(Q_ii Q_jj) = −c_ij/√(k_i k_j)`. The positive factors `βΔ_iΔ_j` drop out of every sign, so `sgn P_ij = −sgn c_ij`. The product of three edges then carries the factor `(−1)³`. ∎ (**Checked**: random stiffness and couplings, `test_sign_odds_to_partial_correlations_with_unequal_stiffness`.)

**Gauge.** Flipping site `i`'s sign reference maps `q_i ↦ −q_i`. That inverts `𝓡` on both edges at `i` (`log 𝓡 ↦ −log 𝓡`) and flips their correlations and partial correlations. The loop product is unchanged (**Checked** over all `2³` flips, `test_local_sign_reference_flip_changes_edges_but_not_chi`). A single edge sign therefore needs fixed sign references at its two endpoints. The loop sign does not.

**Positive-correlation counterexample.** Take `k₀ = 2.5`, `c₁₂ = −0.02` and `c₁₃ = c₂₃ = 0.7`. All observed correlations are **positive**: `C₁₂ ≈ 0.07639` and `C₁₃ = C₂₃ ≈ 0.28934`. Precision inversion recovers `c₁₂/k₀ = −0.008` and `c₁₃/k₀ = c₂₃/k₀ = 0.28`, so `χ = −1`. Raw correlation signs misread the loop. Inverting the precision does not.

## 2. Four things "order 3" can mean (keep them apart)

| Object | What it is | Can pairwise data give it? |
|---|---|---|
| (a) One physical edge: the normalized coupling `ρ_ij = c_ij/√(k_ik_j)`, or a response `∂⟨q_j⟩/∂f_i` | One edge, read with fixed sign references at both endpoints | The normalized coupling: yes, from one pair's marginal. A response coefficient additionally needs the declared stiffness, temperature, mobility and input/output calibration (mediated note §1.10). |
| (b) The three-edge sign product `χ` | Invariant under local sign flips (§1 Gauge) | Yes, under a common law: it combines three pairwise marginals through `P = C⁻¹` (S1). Raw signs of `C` are not enough. |
| (c) Third composition/time order in a trace expansion | E.g. `tr(B³) = 6c₁₂c₂₃c₃₁` in `tr (k₀I − B)⁻¹` or `tr e^{−Qt}` | It is a property of a declared expansion of a declared readout (§7). |
| (d) Third-order statistical information invisible to pairwise marginals | `ker M₂`, XOR parity, `κ₃` ([`order3-contextuality-holonomy.md`](order3-contextuality-holonomy.md) rows 1, 2, 5) | No, for **unrestricted** distributions. Within the Gaussian family it is empty: pairwise marginals fix the whole law. |

Two corrections follow from the table.
- **Pairwise interactions can produce loop frustration.** The quadratic potential above has only pairwise terms, and it has `χ = −1`.
- **Not every relational test needs an order-≥3 mechanism.** Under S1's common law, pairwise acquisition identifies (b) and the normalized coupling in (a); a calibrated response in (a) adds declared scales, not higher-order data. Order ≥ 3 observables are needed for (d) and for parity-type structure that a model restriction does not already exclude.

## 3. Perturbation lemma: deterministic implication (Proposition S2)

**Hypotheses.** All twelve acquired entries `K^{ij}_{ab}` are positive, so every `log 𝓡̂_ij` is defined. The estimator is the plug-in map `𝓡̂ ↦ Ĉ_ij = sin[(π/2) tanh(log 𝓡̂_ij/4)]`, and `Ĉ_ii = 1`. The true `C` has `m := λ_min(C) > 0`. The error satisfies `|log 𝓡̂_ij − log 𝓡_ij| ≤ ε` **simultaneously** for all three pairs.

**Conclusion.** `‖Ĉ − C‖₂ ≤ δ := πε/4`. If `δ < m`, then

```
‖P̂ − P‖₂ ≤ δ / (m(m − δ)),
```

so `min_{ij} |P_ij| > δ/(m(m − δ))` is sufficient for `sgn P̂_ij = sgn P_ij` on every edge, and hence for `χ̂ = χ`.

*Proof.* (i) Let `f(L) = sin[(π/2) tanh(L/4)]`. Then `f′(L) = cos[(π/2)u] · (π/8)(1 − u²)` with `u = tanh(L/4) ∈ (−1, 1)`, so `|f′| ≤ π/8`, with equality at `L = 0`. By the mean-value theorem `|Ĉ_ij − C_ij| ≤ πε/8`. (ii) `E = Ĉ − C` is symmetric with zero diagonal, so `‖E‖₂ ≤ max_i Σ_j |E_ij| ≤ (n − 1)πε/8`, which is `πε/4` for `n = 3`. For `E = η(11ᵀ − I)` the bound is attained. (iii) Weyl gives `λ_min(Ĉ) ≥ m − δ > 0`. The resolvent identity `P̂ − P = Ĉ⁻¹(C − Ĉ)C⁻¹` gives `‖P̂ − P‖ ≤ δ/((m − δ)m)`. This is the general resolvent bound: it is attained by `E = −δvvᵀ` along the minimal eigenvector `v`, but that `E` has a nonzero diagonal, so it lies outside the admissible zero-diagonal class. On that class the bound need not be attained (at `ε = 0.4` on the counterexample the bound is `1.60`; the worst correlation-entry sign vertex `|E_ij| = πε/8` gives `1.47`, and the worst log-odds sign vertex gives `1.24`). (iv) `|P̂_ij − P_ij| ≤ ‖P̂ − P‖₂`. ∎ (**Checked**: slope supremum, attainment of (ii), the bound (iii) over all admissible sign-vertex perturbations, `test_perturbation_lemma_constants_are_analytic_and_sharp`. 200 random perturbations satisfying the hypothesis also obey the bound, in `check_missing_history_identities.py`. That run is a check, not the proof.)

**What S2 does not give.** S2 is a deterministic implication. It says nothing about how likely the hypothesis `|log 𝓡̂ − log 𝓡| ≤ ε` is. A confidence statement needs a sampling model: independent paired events (or an explicit mixing time between emissions), Poisson or multinomial counts, and a tail bound for `log` of a ratio of counts, which degrades when any `K_ab` is small. Such a bound must be derived separately. Dirksen, Maly & Rauhut (arXiv:2104.01280) give non-asymptotic operator-norm bounds for the scale-invariant one-bit estimator of a centered Gaussian's correlation matrix from i.i.d. samples. Their result is the right literature for that step. Its i.i.d. hypothesis is not automatically met by a running memory (§5, and the mediated note's read-time condition). For `n` sites, (ii) gives `δ = (n − 1)πε/8`, and `m` typically shrinks as the network grows.

## 4. Hidden variables: marginal precision is not the direct triangle (Proposition S3)

Split the sites into observed `O` and hidden `H`, with joint precision `βQ`. Then

```
Σ_OO⁻¹ = β [Q_OO − Q_OH Q_HH⁻¹ Q_HO].
```

*Proof.* This is block inversion (Schur complement). For one hidden coordinate, completing the square in `x_H` gives it directly (**Lean** `eliminate_one_hidden`, for every real precision with `Q_HH ≠ 0`). ∎

Three observed correlations identify the **effective** precision on `O` through S1. That is the direct triangle only when `Q_OH = 0`.

**Counterexample (Proved, Lean, Checked).** Take four sites, all stiffnesses `2`, `c₁₂ = −0.02`, `c₁₃ = c₂₃ = 0.3`, `c₁₄ = c₂₄ = 0.5`, `c₃₄ = 0`, and `Q_ij = −c_ij`.
- `Q` is positive definite. Its exact `LDLᵀ` pivots are `2, 9999/5000, 193/101, 336/193` (**Lean** `exForm_ldl`, `hidden_example_pos_def`), and its eigenvalues are `≈ 1.185, 1.98, 2, 2.835`.
- The direct observed triangle has `c₁₂c₁₃c₂₃ < 0`, so `χ_direct = −1`.
- Eliminating site 4 gives `c₁₂^eff = −0.02 + 0.25/2 = 0.105`, `c₁₃^eff = c₂₃^eff = 0.3` and diagonal `(1.875, 1.875, 2)`. So `χ_eff = +1` (**Lean** `hidden_example_signs`).
- Running the full sign-odds → `C` → `P` pipeline on the observed marginal of sites 1–3 returns `+1` (**Checked**, `test_hidden_variable_elimination_reverses_the_observed_loop_sign`).

Recovering direct structure from marginals needs extra assumptions. Chandrasekaran, Parrilo & Willsky (arXiv:1008.1290) give conditions under which a latent-variable Gaussian graphical model is identifiable from observed marginals. Roughly, the conditional graph among observed variables must be sparse, and the latent effect must be spread over many observed variables. On three observed sites those conditions do not hold in general. So "observed `χ`" means the loop of the marginal precision of the declared observed set.

## 5. Scope of the 18-setting construction

The 18-setting construction is the three-site protocol built from per-pair settings of the two-site instrument. The repository holds no record of its exact setting list, so it is scoped here by what it estimates. Under one common acquisition law (§1 hypotheses 1–3) it identifies the three pairwise invariants `𝓡_ij`. From them it gives `C`, then the marginal precision of the **observed** triple, then that marginal's `χ`. One count consistent with 18 is three pairs × (five gain settings + one blank). That reading is a reconstruction, not a recovered record. The construction is **not**:
- a guarantee about direct physical edges when hidden sites couple to the observed ones (§4);
- network-size-independent: `n` sites need `n(n − 1)/2` pairs, `δ` grows like `(n − 1)ε` and `m` can shrink;
- a finite-sample cost statement (§3, "What S2 does not give");
- valid for the five-setting route on endpoint-specific detectors without the separate derivation of the mediated note §1.10(f).

## 6. Stationary snapshots do not identify dynamics (Proposition S4, Proved, Checked)

The two SDEs

```
dq = −Q q dt + √2 dW        and        dq = −q dt + √(2Σ) dW,     Σ = Q⁻¹,
```

share the stationary law `N(0, Q⁻¹)`. They have the same sign odds, the same `C`, the same `P` and the same `χ`. Their deterministic propagators are `e^{−Qt}` and `e^{−t}I`, and the second has no direct cross-response. Identical **snapshots** do not mean identical **time-series laws**. The stationary lag covariances are `Cov(q(t+τ), q(t)) = e^{−Qτ}Σ` and `e^{−τ}Σ`, which differ whenever `Q ≠ I`.

*Proof.* Both Lyapunov equations, `QΣ + ΣQ = 2I` and `Σ + Σ = 2Σ`, are solved by `Σ = Q⁻¹`. For an OU process `dq = −Mq dt + noise`, the stationary lag covariance is `e^{−Mτ}Σ`. ∎ (**Checked**, including an exact-transition simulation, `test_lag_covariances_separate_two_langevins_with_equal_snapshots`.)

So `χ` from snapshots is the loop sign of the **stationary precision**, the energy landscape of the Gibbs reading. It is the sign of a dynamical interaction loop only under an added fluctuation–response link, such as reversible gradient dynamics `dq = −μQq dt + √(2μ/β) dW`, or under lagged or interventional data.

## 7. Selective writes and the scalar cubic response

**Clamping two sites drives the third (Proved, Checked).** Under `q̇ = −Qq` with `q₁ = q₂ = a` clamped and `q₃(0) = 0`, the third site moves at `q̇₃ = c₁₃q₁ + c₂₃q₂ = (c₁₃ + c₂₃)a` and settles at `(c₁₃ + c₂₃)a/k₃`. A coactivity-driven write on pairs `(1,3)` and `(2,3)` is therefore not switched off by a pair-(1,2) clamp. Such a write is selective only when `c₁₃q₁ + c₂₃q₂ = 0` is arranged, or when `q₃` is clamped too.

**Scalar cubic response (Proved, Checked).** `tr (k₀I − εB)⁻¹ = Σ_n εⁿ tr(Bⁿ)/k₀^{n+1}` has `ε³` coefficient `tr(B³)/k₀⁴ = 6c₁₂c₂₃c₃₁/k₀⁴`. That coefficient is gauge-invariant. It is also a property of the declared **preparation basis** (all three sites prepared and read in the site basis), the **memory/noise regime** (frozen couplings, linear response), and an independently declared **quadratic readout** (`tr`, as opposed to `tr(W ·)`). A different readout `W` changes the coefficient (`test_scalar_cubic_response_coefficient_is_readout_dependent`). This result does not define canonical `G`, which remains `vol(S) − π/3` (`measurement 2.4`).

## 8. When the stationary covariance recovers the coupling (proved)

The Gibbs reading `Σ ∝ Q⁻¹` assumes reversible gradient dynamics. The engine does not. `ObeliskSystem.stationary_covariance` and `ConstitutiveMemorySystem` (through the same method, with `K_loss = generator(z)`) hermitize `K` and `H`, project them by `Π`, and solve the real Lyapunov equation `F P + P Fᵀ + D_r = 0` on `supp(G)`, where `F = real_rep(−(K + iH))` and `D_r` is the quadrature diffusion of `ξ = √2 (Re α, Im α)`. `𝒦 = K + iH` here is not canon's fixed reference `A`.

The complex covariance `C = E[α αᴴ]` is `complex_covariance(P)`. It solves

```
(K + iH) C + C (K − iH) = D_c,    D_c = complex_covariance(D_r).
```

This is the equation below. It holds for circular and non-circular `D_r`. The anomalous moment `Z = E[α αᵀ]` vanishes for circular noise, and then `P = real_rep(C)`. For non-circular noise `Z` need not vanish, and then `P ≠ real_rep(C)`. Inverting `P` is not inverting `C`.

**Theorem (residual).** Let `K` be invertible and `τ ≠ 0`. The Gibbs candidate `τ K⁻¹` satisfies

```
(K + iH)(τ K⁻¹) + (τ K⁻¹)(K − iH) = 2τ I + iτ (H K⁻¹ − K⁻¹ H).
```

Against isotropic noise `D_c = 2τ I`, the candidate solves the Lyapunov equation if and only if `[H, K⁻¹] = 0`. (**Lean** `gibbs_lyapunov_defect`, `gibbs_solves_iff`, for every finite matrix. The identity does not use hermiticity. The engine's adjoint is `K − iH` because the code hermitizes `K` and `H` before the step.)

**Real part (Lean).** If `K` and `H` are Hermitian and `K ≻ 0`, an eigenvalue `λ` of `𝒦 = K + iH` with eigenvector `v` has `Re λ = vᴴ K v / ‖v‖² > 0`. (**Lean** `posdef_generator_eigenvalue_re`.)

**Uniqueness (still hand).** The Lyapunov map `X ↦ 𝒦 X + X 𝒦ᴴ` then has eigenvalues `λ_i + conj(λ_j)`. Each has real part `Re λ_i + Re λ_j > 0`, so none vanishes, and `C` is unique. That identification of the Lyapunov spectrum is not in Lean. The engine raises unless the real drift is strictly Hurwitz on `supp(G)`. Off that support `P` is zero and `K` is not recovered.

**When the inverse works.** If `[H, K⁻¹] = 0`, `D_c = 2τ I` on the support, and `K ≻ 0` is Hermitian, uniqueness gives `C = τ K⁻¹`, so `K = τ C⁻¹`. The engine's scalar loss `K = γ Π` (`γ > 0`) commutes with every Hermitian `H` on the support. With that isotropic noise, `C = (τ/γ) I` for every `H`: the equal-time complex covariance does not see `H`, and the inverse recovers `K = γ I`.

**When the residual blocks the inverse.** If `[H, K⁻¹] ≠ 0`, then `τ K⁻¹` is not stationary and `τ C⁻¹ ≠ K`. That is a counterexample to the shortcut. It is not a proof that `K` is invisible.

**Recovery when `H` and `D_c` are known.** For any matrices,

```
(K + iH) C + C (K − iH) = D_c  ⟺  K C + C K = D_c − i [H, C].
```

(**Lean** `stationary_coupling_rearrangement`.) In a basis where `C = diag(s_i)` with every `s_i > 0`, the `(i, j)` entry of the left side is `(s_i + s_j) K_ij`. Each entry of `K` is that quotient, and two solutions of the same equation are equal. (**Lean** `coupling_entries_from_diagonal_covariance`, `coupling_unique_for_diagonal_covariance`: the already-diagonal case only.) A positive definite Hermitian `C` has such a basis by the spectral theorem; that reduction is not in Lean. The `2×2` witness `C = diag(1, 2)`, `H = [[0, 1], [1, 0]]`, `K = [[1, 1/2], [1/2, 1]]` is Lean (`witness_hamiltonian_does_not_commute`, `witness_naive_inverse_is_not_the_coupling`, `witness_sylvester_recovers_the_coupling`): `H` does not commute with `C`, `K` is not `C⁻¹`, and the Sylvester quotient returns `K₀₁`. This uses the known `H` and the known `D_c`. It does not identify the dynamics from snapshots alone (§6). It does not apply while `z` is still moving, because `R` is then not the frozen stationary covariance.

**What is not enough.**

- The quadrature matrix `P` equals `real_rep(C)` only when `Z = 0`. Otherwise inverting `P` does not recover `K`.
- Standardized correlations, the sign-odds route of §1, fix `C_ij / √(C_ii C_jj)` under the Gaussian arcsine model. They do not fix the magnitudes, and they do not fix `K` once `H` fails to commute with `K`.
- Coloured noise (`D_c` not a multiple of `I`) makes `C` depend on `H` even for `K = γ I`. Then `C = D_c / (2γ)` is false, and the Sylvester quotient is what recovers `γ I`.
- One coactivity `q = ½ Tr(T C)`. For the one-coupling family `K_g = k₀ I − g T`, [`noisy-memory-contract.md`](noisy-memory-contract.md) §2.2 proves `q(g)` is nondecreasing in `g` with no commutation hypothesis. The same trace identity is strictly positive when the stationary covariance is positive definite, the damping `K_g` is positive definite, and `T ≠ 0`: the Lyapunov solution `S` for `T` is then nonzero, and `Tr[C S K S]` does not vanish. On any interval where that derivative stays positive, a calibrated stationary value of this one scalar determines `g`. Full covariance is sufficient for the Sylvester recovery and is not necessary inside that family.

**Checked on the engine.** [`test_stationary_coupling.py`](../../engine/coherent_bridge/test_stationary_coupling.py) runs `ConstitutiveMemorySystem.generator` and `stationary_covariance`, and `ObeliskSystem.stationary_covariance`, against two independent computations: a Kronecker solve of the complex Lyapunov equation (`numpy.linalg.solve`, not the engine's Bartels–Stewart call) and a long frozen `evolve_for` / `evolve` whose covariance comes from Van Loan steps. The noncommuting constitutive generator fails the inverse and passes the Sylvester quotient, including under non-circular `D_r`. Scalar `γ` with isotropic noise gives `C = (τ/γ) I` for two different `H`. The same `γ` with coloured noise makes `C` depend on `H`.

**What one port returns.** `native_port` is the cell footprint `S e_j` in the active mode coordinates. `port_intensity` is the expectation `bᴴ R b` read off the internal state. `predict_port_reading` is one homodyne mean and variance. Neither is `Σ`, and neither is `q` by itself.

**Acquiring `q` for the declared one-pair family.** The template is `T = b_e b_fᴴ + b_f b_eᴴ`. For Hermitian `C`,

```
q = ½ Tr(T C) = Re(b_eᴴ C b_f).
```

That is the coactivity of the covariance, not of `R = m mᴴ + C`. Three intensities determine it. With `u₊ = (b_e + b_f) / ‖b_e + b_f‖`,

```
q = (‖b_e + b_f‖²  u₊ᴴ C u₊  −  b_eᴴ C b_e  −  b_fᴴ C b_f) / 2.
```

On a zero-mean preparation the homodyne law supplies those intensities. At retained power `ζ < 1` and a known detector variance, take the state part of `predict_port_reading` (its predictive variance with the vacuum `1/2` and the detector variance removed) at phases `0` and `π/2`. Their average, divided by `1 − ζ`, equals `bᴴ C b`. Both phases are required when the anomalous covariance is nonzero: one phase is then not the intensity. The same three forms come from `predict_classical_port_reading` at scale `√2`, whose variance has no vacuum floor. The port call accepts the normalized sum; it does not have to be a third cell.

A sample is one draw from that predictive law. `passive_port_observe` and `classical_port_observe` then update the state, so the next reading on the same copy is not another draw from the frozen stationary law. The shots are fresh preparations at fixed `z`, mean held at zero. For `N` i.i.d. centered readings of variance `σ²`, the second-moment estimator has variance `2 (σ²)² / N`. That variance propagates through the combination above to `σ_q`, and

```
σ_g ≈ σ_q / q′(g).
```

Strict increase makes `g` unique. It does not make the estimate cheap. On the native one-pair fixture with noncommuting `H` and non-circular noise, frozen at `z = 0.4`, `g ≈ 0.38`, `q ≈ 0.037`, and `q′ ≈ 0.068`. The two port intensities are about `0.066` and `0.110`, both below the homodyne vacuum `1/2`.

**Sum and difference.** The same fixture supports a second identity, kept beside the three-intensity one. For unit ports,

```
q = (‖b_e+b_f‖² I(u_+) − ‖b_e−b_f‖² I(u_−)) / 4.
```

Either norm below `1e-8` is a degenerate direction and the design stops. Each `I(u)` is still the average of the two phase state-variances. For independent known-zero Gaussian readings, `M_j = mean(y^2)` has variance `2 V_j^2 / n_j`, so

```
Var(q̂) = 2 Σ_j a_j² V_j² / n_j,    n_j ∝ |a_j| V_j.
```

With both phases kept, `‖b_e‖ = ‖b_f‖ = 1`, and a common floor `ν`, the cross term and the anomalous split cancel and the optimal allocation gives

```
N Var(q̂) = 2 ((I_e + I_f)/2 + ν)².
```

That identity was checked on this fixture, where `‖Z‖ ≈ 0.09`, not only for circular noise. The estimator sees the readings, the settings, and the calibration. A pilot estimates the `V_j`; its shots are counted; the allocation is then frozen. The calibration may solve the known Lyapunov equation at a candidate `g`. It does not receive the coupling that prepared the state. Plug-in Gaussian intervals on `q`, pushed through the monotone map, are reported as such; the delta-method `σ_g ≈ σ_q / q′(ĝ)` is labeled an approximation.

On this fixture, detector variance `0.05`, and `σ_g = 0.05`: the optimal two-port homodyne (`ν = 1/2 + 0.05`) takes about `7.0×10⁴` fresh readings; the classical port at scale `√2` (`ν = 0.05`) takes about `3.3×10³`; the optimally allocated three-port homodyne takes about `3.7×10⁵`, against about `4.5×10⁵` for the earlier equal split. The best local homodyne, `P' r = λ (P + ν I) r` with `F_* = |λ|² / 2`, is about `2.2×10⁴` readings when the direction is chosen at the true coupling and then held fixed. Every unit row is a phase-0 port on these active modes, so the eigenproblem is inside the supported class. Along that frozen port, `V(g)` is strictly increasing on the model bracket, so the local law has no second crossing there (`test_coactivity_acquisition`).

Most of the gap from `4.5×10⁵` down to `2.2×10⁴` is the design of the statistic. What remains is the gap from the two-port identity, about `7.0×10⁴`, to that best homodyne. A point estimate from a short pilot selects the bracket edge, where the variance curve is flat.

**A nominal interval, not a confidence set.** The pilot is the two-port, and its length is data-dependent: after each batch it rebuilds a nominal delta-method interval (`z = 1.96` times the plug-in standard error) and searches local homodyne directions at sample points inside that interval. It stops early when one sampled direction is strictly monotone on those points and its worst-case Fisher on the sample is large enough that the remaining shots beat spending the whole budget on the two-port. Otherwise it stops at half the budget and stays with the two-port. The search is not a proof that no other port would qualify. On a 9-point sample of the whole model bracket, none of the local directions cleared the two-port floor. On width-`0.72` samples centered on the grid, one did, at every center that was tried. Those are search results.

The port's point estimate is inverted only inside the pilot interval. The interval that is reported afterwards is a new nominal delta-method band around the final estimate. It does not widen for the stopping rule or for the choice of port, so a hit rate of `8/8` or `7/8` on eight trials does not validate a 95% coverage claim. Certifying a half-width of `0.36` from the two-port Fisher is an approximate pilot-cost calculation: about `1.7×10⁴` readings at the quiet end of the bracket, and about `740` near `g = 0.85`. The equal-budget sample on this fixture, 3000 readings, six trials, standard error of the RMSE in parentheses, is a sample and not a coverage proof. Nominal-interval hit rates are counted, not validated.

| True g | Switched | Hit rate of the nominal band | RMSE, this rule | RMSE, all two-port | RMSE, oracle port |
|---|---|---|---|---|---|
| −0.8 | 2/6 | 5/6 | 0.240 (0.046) | 0.275 (0.079) | 0.240 (0.092) |
| −0.4 | 2/6 | 6/6 | 0.283 (0.073) | 0.364 (0.099) | 0.328 (0.093) |
| 0 | 0/6 | 6/6 | 0.294 (0.060) | 0.532 (0.061) | 0.307 (0.050) |
| 0.4 | 4/6 | 6/6 | 0.211 (0.049) | 0.170 (0.066) | 0.071 (0.009) |
| 0.85 | 6/6 | 4/6 | 0.079 (0.022) | 0.162 (0.045) | 0.028 (0.009) |
| 1.05 | 6/6 | 6/6 | 0.030 (0.006) | 0.038 (0.013) | 0.035 (0.009) |

At `g = 0` the RMSE gap also clears both listed standard errors, and no trial switched. That row is not a port result. The fallback and the all-two-port baseline draw from the same homodyne law and call the same second-moment estimator. They differ in allocation and in which readings that estimator keeps. The baseline spends 16 equal pilot readings, freezes `n_j` from those, and forms `q̂` from the other 2984 only. The fallback, having not switched, spends its first 500 readings equally, freezes `n_j` from that batch, and forms `q̂` from all 3000.

At `g = 0.85` this six-trial comparison shows a lower RMSE for the rule that switched every trial. Comparing that difference with the two individual standard errors does not establish a performance advantage. At `g = 1.05` the rule also switched every trial, and the RMSE gap stays inside the standard errors. At `g = 0.4` it switched on four of six trials and the RMSE is not smaller. From `g = −0.8` and `g = −0.4` it mostly stayed with the two-port, and those RMSE gaps stay inside the standard errors. The oracle column uses the true coupling and is not a procedure.

Each reading is one fresh stationary preparation. Preparation energy is `Tr(C)` per copy. A homodyne tap's extracted energy is the expected port intensity that leaves; a classical reading extracts none. Settling time is zero: the copy is the exact stationary law. The damping time `1/κ` is the scale that was not waited.

Unknown detector variance biases the subtracted floor. Unknown `D`, a moving `z`, and a mean that has not been removed stay outside the claim. The mirror does not act on these mode coordinates, so this protocol does not inherit the surface-blindness theorem.

`L2` is the whole system's excitation divided by its fixed finite capacity, and it is undefined when there is no system state (`measurement` 3.3). A coactivity, a correlation, and a symmetry-channel occupancy are not that fraction.

## 9. Conditional summary / retrieval entropy identity

When a summary `Z` is formed from the record `X` and retrieved evidence `E`, the general conditional-entropy difference is

```
H(Y | Z) − H(Y | X) = I(Y; X, E | Z) − I(Y; E | X) − I(Y; Z | X, E).
```

The final term vanishes under conditional independence `Y ⊥ Z | (X, E)`, in particular for any deterministic or noisy function of `(X, E)` that carries no extra information about `Y`. So `Z` can incorporate retrieved evidence `E` without requiring `Z = g(X)`. (**Checked** on random Dirichlet joints, `check_missing_history_identities.py`.)
