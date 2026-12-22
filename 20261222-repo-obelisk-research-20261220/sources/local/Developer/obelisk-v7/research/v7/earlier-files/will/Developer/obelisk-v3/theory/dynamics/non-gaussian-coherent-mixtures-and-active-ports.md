---
title: Non-Gaussian Coherent Mixtures — Photon-Counting Ports, Order-3 Phase-Referenced Reads, Active Port Selection, and Reduction Bounds
status: candidate-model
layer: dynamics
sources:
  - Will, 2026-11-22 (task: "Breaking the Linear-Gaussian Ceiling in Obelisk"; second-pass audit request; third-pass correction list)
  - theory/dynamics/coherent-mixture-field-architecture.md
  - theory/dynamics/order3-contextuality-holonomy.md
  - theory/acquisition/rotating-polarity-staircase.md
  - theory/lenses/setpoint-coherence-ledger.md
  - theory/dynamics/reciprocal-observer.md
  - engine/coherent_bridge/obelisk_system.py
  - engine/coherent_bridge/test_non_gaussian_ports.py
  - engine/coherent_bridge/finite_mixture.py
  - engine/coherent_bridge/test_finite_mixture.py
  - lean/Mathlib/ObeliskMathlib/NonGaussianPorts.lean
  - Runnalls 2007, IEEE TAES 43(3) 989 (doi:10.1109/taes.2007.4383588)
  - Kolchinsky & Tracey 2017, Entropy 19(7) 361 (doi:10.3390/e19070361; has a published correction)
  - Becerra et al. 2013, Nature Photonics 7, 147 (doi:10.1038/nphoton.2012.316)
  - Arthurs & Kelly 1965, BSTJ 44, 725 (doi:10.1002/j.1538-7305.1965.tb01684.x)
  - Alspach & Sorenson 1972, IEEE TAC 17(4) 439 (doi:10.1109/tac.1972.1100034)
  - Helstrom 1969, J. Stat. Phys. 1, 231 (doi:10.1007/bf01007479)
  - Not found in Crossref/Semantic Scholar on 2026-11-22, cited from standard knowledge only — Glauber 1963 (Phys. Rev. 131, 2766); Robbins 1956 (3rd Berkeley Symp.); Kennedy 1973 and Dolinar 1973 (MIT RLE QPR); Lachs 1965 (Phys. Rev. 138, B1012); Delon & Desolneux 2020 (SIAM J. Imaging Sci.)
breaks_ceilings:
  - order3-non-pairwise
---

# Non-Gaussian Coherent Mixtures and Active Ports

**Plain words.** The Gaussian filter `(m, P_cl)` is exact for homodyne reads, and it is a Kalman filter. Four results follow, each with a sharp scope.

1. **Counting at a port.**
   - A *no-click* is still exactly Gaussian: it is a heterodyne reading that came out at zero. It shrinks the covariance and pulls the port mean toward `b†α = 0`.
   - A *click* is non-Gaussian unless the port amplitude was already certain. The posterior is zero on `{b†α = 0}`, and with an unknown phase it is a ring.
   - The exact state after any record is a Gaussian times a polynomial. The polynomial lives on the span of the *transported* observation rows, not on one plane per physical port.
   - R-026 silence holds exactly across a `K`-component mixture. Silence belongs to the mixture as a whole: a silent component keeps its own `(m_k, P_k)`, but its weight moves whenever another component can click.
   - Zero-probability outcomes, including every count at `ζ = 1`, have no posterior.
2. **Order 3 needs a phase reference, and the Gaussian filter's *state* can still carry it.**
   - Two 3-cell parity mixtures `E[x₁x₂x₃] = ±1` have identical prior moments `(m, R, Z, P_cl)`. So a Gaussian filter started from either prior assigns them likelihood ratio exactly 1: as a hypothesis test *inside* the filter, it is blind.
   - Every readout commuting with photon-number parity `(−1)^N` is blind as well: counting behind any interferometer, intensities, 2-copy SWAP, purity.
   - A reading separates the two iff its Husimi symbol has a nonzero top Walsh coefficient on the cube. For polynomial statistics, that means a phase-referenced cubic on all three cells.
   - **The filter fed real data is not blind.** Its posterior means `m_i = y_i/(1+ν)` satisfy `E[m₁m₂m₃] = χ/(1+ν)³`.
   - More strongly: under linear-Gaussian reads with known invertible dynamics, invertible taps (`ζ > 0`) and no process noise, the stored `(m, P_cl)` is a sufficient statistic. The exact mixture posterior is recoverable from it (Thm 2.1′).
3. **Adaptivity is worth much less here than the staircase suggests, within stated conditions.**
   - Gaussian homodyne design is open-loop for covariance objectives, because the covariance path ignores the data.
   - On a declared port, EIG and pre-tap trace reduction can pick *different* phases (counterexample in §3).
   - `ζ` only schedules information about the measured quadrature, for later homodyne reads. Its cost is in the conjugate quadrature.
   - For a fixed coherent phase alphabet under total-photon accounting, adaptivity saves at most a factor `4 ln(1/δ)/ln(1/4δ)` (5.0 at `δ = 10⁻³`). That is not the staircase's exponential gap.
4. **Reduction.**
   - Moment-matched merges keep first and second moments, the vacuum floor and silence. They do **not** keep the cubic parity signal in general; merging all components erases it.
   - Runnalls' KL bound needs positive-definite components. With atoms the latent KL is infinite, so a predictive-port bound or `W₂` is used instead.
   - Pruning symmetric partners fabricates phase. Signed truncations can break `V_phys ≥ I/2`.

None of this is canon. The theory is backed by a verification test and a Lean module. The bounded target of §6 — an exact fixed-`K` Gaussian mixture under homodyne and classical reads — is now implemented as a composition layer over `ObeliskSystem` ([`finite_mixture.py`](../../engine/coherent_bridge/finite_mixture.py), §6.1). Counting is not implemented.

**Proof status.** Three tiers of support:
- **(L)** machine-checked in [`lean/Mathlib/ObeliskMathlib/NonGaussianPorts.lean`](../../lean/Mathlib/ObeliskMathlib/NonGaussianPorts.lean), Lean 4.34 + Mathlib v4.34.0, covered by `Audit.lean`;
- **(Q)** checked in exact rational arithmetic;
- **(H)** hand proof plus floating-point checks.

§7 maps each prose claim to the exact formal statement behind it, and records what the formal statement does *not* say.

| Item | Support |
|---|---|
| §1 Thm 1.1–1.3 | (H); no-click port-mean contraction (L) |
| §1 Prop 1.4 | (H) generating functions; (Q) `n ≤ 10` |
| §1 Prop 1.5 | Robbins (L) for finitely supported priors; rest (H) |
| §1 Prop 1.6 | (H); grid `1e-6` |
| §1 Thm 1.7 | Silence (L); count sufficiency (L); rest (H) |
| §1 Closure / access | (H); `test_polynomial_factor_lives_on_transported_observation_rank`, `test_tap_off_and_zero_probability_count_outcomes`, `test_zeta_zero_retained_field_differs_from_pre_tap_posterior` |
| §2 Thm 2.1, 2.1′, 2.2–2.4 | Cube facts, posterior-mean cubic, native-port permanent (L); operator steps and sufficiency (H); engine tests |
| §3 Thm 3.1–3.5 | Trace bound, declared-port counterexample, `ζ` identities, Helstrom inequality (L); rest (H); engine and Monte Carlo tests |
| §4 Props 4.1–4.4 | Merge moments, Runnalls trace step, predictive merge, ring cancellation (L); KL convexity, `W₂` coupling (H, standard) |

Tests: [`test_non_gaussian_ports.py`](../../engine/coherent_bridge/test_non_gaussian_ports.py), 29 tests, about 1 s.

---

## 0. Setup

The notation is that of [`coherent-mixture-field-architecture.md`](coherent-mixture-field-architecture.md):
- the state is `σ = ∫ p(α)|α⟩⟨α| dα`, with `ξ = √2(Re α, Im α) ∈ ℝ^{2n}` in quadrature order `(q₁…q_n, p₁…p_n)`;
- the tap is `|α⟩|0⟩ ↦ |T_e α⟩|β⟩`, with `β = √(1−ζ) b†α` and `T_e = I + (√ζ − 1) bb†`.

The **port rows** are `H = √(1−ζ) [uᵀ; vᵀ]`, with `u = (Re b, Im b)` and `v = (−Im b, Re b)`. Then `w := Hξ = √2(Re β, Im β)` and `q := |β|² = ½‖w‖²`. `V_b = span{u, v}` is the port plane.

## 1. Exact photon counting at a passive port

The counter sees `n | α ~ Poisson(q(α))`.

**Theorem 1.1 (exact posterior).** For every outcome with `p(n) > 0`, the retained field is `∫ p(α|n)|T_eα⟩⟨T_eα| dα`, with `p(α|n) ∝ p(α) e^{−q(α)} q(α)ⁿ`. Outcomes with `p(n) = 0` have no posterior: conditioning on a null event is undefined. *Proof.* The tap output is a product state for each `α`; projecting the output on `|n⟩` multiplies the weight of `|T_eα⟩⟨T_eα|` by `|⟨n|β(α)⟩|²`. ∎

So `V_phys = I/2 + Cov_{p(·|n)} ⪰ I/2` needs only `p ≥ 0`.

**Edge cases.**
- *Tap off, `ζ = 1`.* Then `H = 0` and `q ≡ 0`, so `p(0) = 1`, `p(n ≥ 1) = 0`, and there is no update (`T_e = I`).
- *Full extraction, `ζ = 0`.* Then `T_e = I − bb†` is a projection. The posterior over the **pre-tap** amplitude is informative. The **retained** field has no amplitude and no uncertainty along `b`, so that information exists only in the record, not in the stored field state. Checked in the engine: `P_cl` and the mean along the port are 0 after a `ζ = 0` read.

**Theorem 1.2 (no click is an exact Gaussian contraction).** For a prior `N(μ, P)`:
- the posterior is `N(μ₀, P₀)`, with `S = I₂ + HPHᵀ`, `μ₀ = μ − PHᵀS⁻¹Hμ` and `P₀ = P − PHᵀS⁻¹HP ⪯ P`;
- the evidence is `p(0) = det(S)^{−1/2} exp(−½(Hμ)ᵀS⁻¹(Hμ))`;
- the port mean contracts: `Hμ₀ = S⁻¹Hμ` (L `noclick_port_mean`).

*Proof.* `e^{−q} = exp(−½‖Hξ‖²)` is the likelihood of `0 = Hξ + ε` with `ε ~ N(0, I₂)`. It equals `π Q_β(0)`, a heterodyne outcome at the origin. ∎

**Theorem 1.3 (a click is non-Gaussian).** Let `n ≥ 1` with `p(n) > 0`. The posterior is Gaussian iff `HPHᵀ = 0`, and then it equals the prior. Otherwise:
- it is zero on the intersection of `{b†α = 0}` with the prior's support, when that intersection is nonempty;
- with `b†m = 0` and circular in `V_b`, it is a ring `∝ |β|^{2n}e^{−|β|²/s}`.

*Proof.* On the affine support, the log-density is a quadratic plus `n log q`, where `q` restricted there is a nonnegative quadratic polynomial.
- `q` is constant iff `HP₀Hᵀ = 0`. Writing `M = HPHᵀ`, `HP₀Hᵀ = M(I + M)⁻¹`, which is `0` iff `M = 0`.
- A nonconstant `q` makes `∂²(n log q)` along some line a nonconstant rational function. So the log-density is not quadratic, and the posterior is not Gaussian. ∎

**Proposition 1.4 (exact moments).** Under `N(μ₀, P₀)` put `c = Hμ₀`, `Σ = HP₀Hᵀ` and `G = P₀HᵀΣ⁺`. Then:
- `E[ξ|n] = μ₀ + G(E_n w − c)`;
- `Cov[ξ|n] = P₀ − GΣGᵀ + G Cov_n(w) Gᵀ`;
- `E_n[g] = E₀[g qⁿ]/E₀[qⁿ]`;
- `p(n) = p(0)E₀[qⁿ]/n!`.

*Cumulants.* In the eigenbasis of `Σ` (eigenvalues `σ_i`, rotated means `c_i`), `log E₀e^{tq} = Σ_k a_k t^k` with `a_k = Σ_i(σ_i^k/(2k) + c_i²σ_i^{k−1}/2)`. The moments follow from `m_n = (1/n)Σ_{k≤n} k a_k m_{n−k}`, where `m_n = E₀qⁿ/n!`. *Proof.* Tilting `N(c, Σ)` by `e^{t‖w‖²/2}` gives mean `(I − tΣ)⁻¹c` and covariance `(I − tΣ)⁻¹Σ`. ∎

*Circular case* (`β ~ CN(β_p, s_p)`). Put `s = s_p/(1+s_p)`, `c = β_p/(1+s_p)` and `x = |c|²/s`:
- `p(n) = p(0)sⁿL_n(−x)`;
- `E[β|n] = c L_n^{(1)}(−x)/L_n(−x)`;
- `E[|β|²|n] = (n+1)s L_{n+1}(−x)/L_n(−x)`.

*Proof:* the generating function `Σ L_n^{(α)}(y)uⁿ = (1−u)^{−α−1}e^{−yu/(1−u)}` with `u = ts`, `y = −x`. ∎ Because `L_n^{(1)} = Σ_{k≤n}L_k` and `L_k(−x) > 0`, a click scales the port amplitude outward by a factor `> 1`. (Q): the series, the Laguerre law, `E[w qⁿ]` and the sum identity are checked exactly for `n ≤ 10` (series) and `n ≤ 8` (the rest).

**Proposition 1.5 (prior-free identities).** For any prior:
- Robbins `E[q|n] = (n+1)p(n+1)/p(n)`; (L) `robbins_finite` for finitely supported priors, linearity of the integral in general;
- `E n = I_e`;
- `E_n η′ = η − I_e`.

**Proposition 1.6 (Gaussian projection after a click).** For the zero-mean ring, `KL(p_n‖N_mm) = nψ(n+1) − n − log n! + log(n+1)`. That is `0.116, 0.251, 0.363, 0.456, 0.535` nats for `n = 1..5`, asymptotically `½ log(ne/2π)`.

**Theorem 1.7 (K-component update and silence).** Each component updates by Thm 1.2 or Prop 1.4, with weights `w_k′ ∝ w_k p_k(n)`, followed by the tap per component. Components with `p_k(n) = 0` drop out. If every component has `p_k(n) = 0`, the outcome has no posterior.

*Silence.* `I_e = 0` forces `b†m_k = 0` and `C_kb = 0` in every positive-weight component (L `mixture_silence`). Hence `P_kV_b = 0` and `q ≡ 0`, so `p(0) = 1`, `p(n ≥ 1) = 0`, and nothing changes. *Caveat (tested):* one live component raises the silent components' weights after a no-click.

**Corollary 1.8 (Kennedy receiver).** Displacing to null one known amplitude and then counting gives error `½e^{−|Δ|²}`. Homodyne gives `Q(|Δ|)` and Helstrom `½(1 − √(1 − e^{−|Δ|²}))`. At `|Δ| = 2` these are 0.0092, 0.0228 and 0.0046; at `|Δ| = 1` homodyne is better than Kennedy.

**Closure family and its rank.** "Gaussian × nonnegative polynomial" is closed under every linear map. *Proof:* conditional expectations of polynomials under a Gaussian are polynomials, and stay nonnegative. ∎
- *Covered:* evolution, loss, `T_e` at every `ζ`, the transfers, single-Kraus maps, shifts, homodyne, no-clicks and counts.
- *Excluded:* multi-Kraus instruments (the engine resets to a phase-averaged Gaussian) and process noise.

*Rank.* Let `Φ_t` be the known linear map from the reference frame to the frame of count event `t`. The polynomial factor is `Π_t q_t(H_tΦ_tξ)^{n_t}`, so it depends on `ξ` only through `Oξ`, where `O = [H₁Φ₁; H₂Φ₂; …]`. It lives on a subspace of dimension `rank O ≤ min(2n, 2·#click events)`. The number of physical ports does not bound it: one port with evolution between reads gives rank 4 = 2n for two modes (tested). With repeated taps on the same port and no evolution in between, the total count is sufficient (L `same_port_counts_sufficient`) and `rank O = 2`.

## 2. Order ≥ 3

The setup is three cells with `α = a x` and `x` uniform on `S_χ = {x₁x₂x₃ = χ}`. Both priors have `m = 0`, `R = Z = a²I` and `P_cl = diag(2a²I₃, 0)`.

**Theorem 2.1 (what identical Gaussian approximations imply).** The two *prepared priors* have the same Gaussian approximation. Therefore:
- (a) the predictive mean and variance of every port reading, every port intensity, and every one-particle Born probability coincide at the start;
- (b) a Gaussian filter started from that approximation, used as the hypothesis test between the two priors, gives likelihood ratio exactly 1 for every record. In the engine the summed log-likelihoods are bit-identical.

This is a statement about the prepared priors and the filter's *internal* hypothesis test. It is **not** a statement that systems built on Gaussian filters are blind to parity.

**Counterexample to the broad reading.** Take readings `y_i = x_i + ε_i` with `ε_i ~ N(0, ν)` independent, and a prior `N(0, I)`. The posterior means are `m_i = y_i/(1+ν)`. Since the noise is independent and zero-mean,

`E[m₁m₂m₃] = E[x₁x₂x₃]/(1+ν)³ = χ/(1+ν)³`.

(L `posterior_mean_cubic` for the class sums; the noise step is a hand step.) At `ν = 0.7` this is `±0.2035`, and 400 000 Monte Carlo draws agree to `6e-3`.

Given the parity atom, the three posterior means are independent and `E[m_i²] = 1/(1+ν)`. The cubic therefore has variance `1/(1+ν)³ − 1/(1+ν)⁶`, the same for both signs. Cantelli's inequality on the average of `n` independent triples gives error at most `5%` once `n ≥ 19((1+ν)³ − 1)`. At `ν = 0.7` that price is `75` triples. It prices this declared readout. It is not a lower bound on every readout, and the filter's internal likelihood ratio between the two Gaussian priors remains `1`.

In the engine, with three cell ports at `ζ = ½` and `a = 1.3`, the class average of the cubic of the retained real-quadrature means is `χ(√ζ K amp)³ = ±1.0096`, matching to `1e-10`. So a nonlinear readout of the filter's data-fed state recovers `χ`.

**Theorem 2.1′ (sufficiency of the Gaussian state under linear-Gaussian reads).** Assume:
- readings `y_t = h_tᵀΦ_tξ₀ + ε_t` with independent `ε_t ~ N(0, ν_t)`;
- `Φ_t` known linear maps (or affine, with known displacements), possibly with an adaptively chosen design;
- no process noise.

Then for **any** prior `π` on `ξ₀`, the posterior is `π(ξ₀)exp(jᵀξ₀ − ½ξ₀ᵀJξ₀)/Z`, with `J = Σ_tΦ_tᵀh_th_tᵀΦ_t/ν_t` and `j = Σ_tΦ_tᵀh_ty_t/ν_t`.

Run the Kalman filter from a Gaussian `N(μ₀, P₀)` whose affine support contains `supp π`. The moment-matched Gaussian always qualifies, since `supp π ⊆ mean + range(Cov)`. On that support the filter satisfies `P_T⁻¹ = P₀⁻¹ + J` and `P_T⁻¹μ_T = P₀⁻¹μ₀ + j`. So `(J, j)` restricted to the support, and with them the exact `π`-posterior, are functions of `(μ_T, P_T, μ₀, P₀)`.

*Proof.* The likelihood of a linear-Gaussian record is `exp(jᵀξ₀ − ½ξ₀ᵀJξ₀)` times a factor free of `ξ₀`. Adaptivity does not change this. Then use the information form of the Kalman update. ∎

*Stored state.* The engine stores the *retained* `(T μ⁺, TP⁺Tᵀ)`. This is invertible back to the pre-tap posterior iff every tap and transfer is invertible: `ζ > 0`, and no rank-dropping `adapt`/`refine`.

Checked: on 5 records, the exact mixture log-likelihood ratio recovered from the engine's stored state equals the direct one to `1e-9`.

*Where it fails:* at `ζ = 0` reads (§1 edge cases), under non-invertible transfers, under process noise, and under counting (a non-Gaussian likelihood).

**Theorem 2.2 (phase-insensitive blindness).** `σ₋ = e^{iπN}σ₊e^{−iπN}` (L `sminus_eq_neg`). So every effect commuting with `(−1)^N`, and every functional invariant under it, is blind (L `even_statistic_blind`). This includes:
- counting behind any passive interferometer (pair products agree: L `pair_products_equal`);
- 2-copy SWAP and purity;
- entropy.

**Theorem 2.3 (exact separation criterion).** `Tr(Eσ₊) − Tr(Eσ₋) = ¼Σ_x x₁x₂x₃ Q_E(ax)` (L `separation_is_top_walsh` for the finite identity). Consequences:
- a phase reference is necessary;
- for polynomial `Q_E`, every cell must enter with odd degree, so degree `≥ 3` on all three cells.

Two witnesses:
- *Single port.* `κ₃(y) = 6c₁c₂c₃χ amp³`. The moment step is L `linear_moments`; the vacuum contributes no third cumulant (H).
- *Three orthogonal cell ports.* `E[y₁y₂y₃] = χ amp³` (L `triple_port_product`). One seeded draw at `a = 3`, `ζ = ½` gave a log-likelihood ratio of `21.9`.

**Proposition 2.3′ (native-port accessibility).** Let the ports be native `b_j = Se_j/‖Se_j‖` (non-orthogonal), read in sequence at phases `ϑ_j`. Because of the taps, the readings are linear in `x`: `y_j = Σ_iM_{ji}x_i + ε_j`, with `M_{ji}` the noise-free reading of port `j`, after ports `<j` have tapped, when `α = ae_i`. The noises are independent given `α`, since the outputs are separate modes. Then

`E[y₁y₂y₃] = χ · perm(M)`  (L `native_triple_product_perm` for the class sums).

**Accessibility condition:** `perm(M) ≠ 0` for the triple product. For a single native port's `κ₃`, the condition is `Π_iM_i ≠ 0`.

On the test layout at `ζ = ½`, `a = 1.3` (overlaps `|⟨b_i, b_j⟩|` = 0.49, 0.29, 0.21), `perm(M) = 1.975`. Orthogonal cell ports give `amp³ = 2.197`.

**Theorem 2.4 (harmonic ladder, one mode).** Take `α = Ae^{iθ}` and an angular law `f`.

| Readout | Harmonics seen |
|---|---|
| intensity, counting | none |
| noiseless half-circle indicator | odd only |
| noisy homodyne sign `Φ(2A cos(θ−ϑ))` | blind to all even; odd `n` iff its multiplier `≠ 0` |
| `(m, C)` | 1 |
| prior `(m, P_cl)` | 1, 2 |
| homodyne `k`-th moment | `≤ k`, parity of `k` |

The `(m, P_cl)` row is about the Gaussian approximation of a prepared law. Per Thm 2.1′, a filter state fed data is a different object.

## 3. Active port, phase and tap selection

**Theorem 3.1 (free port).** Over all unit `b` and phases `ϑ`:
- `EIG = ½ log(1 + (1−ζ)gᵀP_clg/ν)` is maximized by the top eigenvector of `P_cl`;
- the pre-tap trace reduction `‖Pg‖²/(gᵀPg + c)`, with `c = ν/(1−ζ)`, is maximized by the same vector (L `trace_reduction_le`).

**Corollary 3.1′ (declared ports: the objectives differ).** For a fixed declared `b`, `g(ϑ) = cos ϑ u + sin ϑ v = Bv` with `B = [u v]` and unit `v ∈ ℝ²`:
- EIG is maximized by the top eigenvector of `BᵀPB`;
- the pre-tap trace reduction `vᵀBᵀP²Bv / vᵀ(BᵀPB + cI)v` is maximized by the top solution of the generalized eigenproblem `BᵀP²B v = λ(BᵀPB + cI)v`.

These differ when the port plane is correlated with the rest of the state.

**Regression counterexample.** Order `(q₁, q₂, p₁, p₂)`,

`P = [[2,0,0,0],[0,1,0,0],[0,0,1,3],[0,0,3,10]]`,

port `b = e₁` (plane `(q₁, p₁)`), `c = 1`. Then `BᵀPB = diag(2, 1)` and `BᵀP²B = diag(4, 10)` (L `counterexample_blocks`).

| Direction | EIG quotient `vᵀBᵀPBv` | Trace quotient |
|---|---|---|
| `q₁` (`ϑ = 0`) | 2, the maximum (L `declared_port_eig_quotient`) | `4/3` |
| `p₁` (`ϑ = π/2`) | 1 | 5, the maximum (L `declared_port_trace_quotient`) |

Reading `p₁` lowers the large variance of the correlated `p₂`. Engine predictive variances at `ζ = ½`: 1.5 vs 1.0. A 3601-point phase grid confirms both maximizers.

**Theorem 3.2 (open-loop Gaussian design).** Assume:
- the covariance recursion does not depend on observations (Gaussian state, homodyne reads, known dynamics, no data-dependent model or dynamics updates);
- the objective is a function of the covariance path.

Then the best fixed design sequence is at least as good as any adaptive policy. *Proof:* each realized sequence's value is at most the best fixed value. ∎ Checked: `P_cl` agrees to `1e-12` across data differing by 5×.

This says nothing about objectives that depend on means (decisions, rewards, nonlinear downstream readouts). It also says nothing about systems that learn unknown couplings, or that feed data back into the dynamics or constitutive state; their covariance paths depend on data.

**Theorem 3.3 (`ζ` scheduling).** Static field, later reads homodyne with noise `ν`. For any unit quadrature `u`, write `p = uᵀ Σ u`. A tap read of `√(1−ζ) uᵀx` and then a full read of the retained `√ζ uᵀx`, both with noise `ν`, leave posterior variance `pν/(ν+p)` for every `ζ ∈ [0,1]`. The identity is scalar: it uses only that marginal variance. A real symmetric port block `BᵀPB` is orthogonally diagonalizable, so the same identity applies on its principal axes with `p_∥` and `p_⊥` the two eigenvalues. On those axes a later homodyne of the conjugate quadrature gets `½ log(1 + ζ p_⊥/ν)`. For a later measurement that is not that homodyne, only a data-processing bound holds. The weight `ζ*` for `I_∥ + w I_⊥` is `clip[(w p_⊥(ν+p_∥) − p_∥ ν)/((1+w) p_∥ p_⊥)]`. And `E_y η′ = η − I_e`.

At `ζ = 0` the pre-tap information is real, but the retained field holds none of it along `b` (§1).

**Theorem 3.4 (EIG for a K-mixture, corrected).** Given past data `D` with posterior weights `w_k(D)`:

`I(α; y | D) = I(k; y | D) + Σ_k w_k(D) ½ log(s_k/ν)`.

**Both terms depend on `D` through `w_k(D)`.** The component variances `s_k` are data-independent for Gaussian components under homodyne, but the weights are not. (Tested: two values of an earlier reading move the within term by more than 0.1 nats.)

The Kolchinsky–Tracey pairwise bounds (cited) bracket `I(k; y | D)`.

*Counting.* `I(k; N) = Σ_{n=0}^{∞} …` is an infinite sum. A finite, certified calculation keeps a tail category: let `Ñ = min(N, M+1)` and `τ = P(N > M) = 1 − Σ_{n≤M} p(n)`, both computable from the closed-form `p_k(n)`. Then

`0 ≤ I(k; N) − I(k; Ñ) ≤ τ H(k | N > M) ≤ τ log K`.

*Proof.* `Ñ` is a function of `N`, so `I(k; N) = I(k; Ñ) + I(k; N | Ñ)`. On `Ñ ≤ M`, `N` is determined and the term is 0. The tail contributes `τ I(k; N | N > M) ≤ τ H(k | N > M) ≤ τ log K`. ∎

Checked, `K = 3`, `I(k;N) = 0.2576` nats:

| `M` | gap | `τH` | `τ log K` |
|---|---|---|---|
| 1 | 0.0693 | 0.388 | 0.410 |
| 3 | 0.0175 | 0.116 | 0.176 |
| 6 | 0.0012 | 0.0122 | 0.0615 |
| 10 | 1.6e-5 | 3.0e-4 | 0.0150 |

**Theorem 3.5 (fixed coherent phase alphabet, total-photon accounting).** Setting:
- known hypotheses `α_z = Ae^{2πiz/N}`, `N ≥ 3`, uniform prior, worst-case error `δ < ¼`;
- resource = total photon number, with fresh copies combinable by an interferometer and any adaptive tap/feedback sequence allowed.

Then:
- any strategy needs `E ≥ ln(1/4δ)/(4 sin²(π/N))` (Helstrom on an adjacent pair; L `helstrom_ge_quarter` for the last inequality);
- one nonadaptive heterodyne succeeds at `E = ln(1/δ)/sin²(π/N)`;
- adaptive sign-bisection needs `k ln(k/2δ)/(2 sin²(π/N))`.

At `N = 16`, `δ = 10⁻³`: 36.3, 181.5, 399.4; Monte Carlo agrees.

Scope: this concerns *localizing a known alphabet*. It does not cover learning unknown labels or couplings (the staircase's discovery bound still applies), nonlinear downstream readouts, constitutive feedback that replenishes or amplifies the field, or other resource accountings such as counting queries at fixed per-read energy.

## 4. Reduction

**Proposition 4.1 (positivity).** Nonnegative reductions keep `V_phys ⪰ I/2`. Signed ones need not: `(1.2)N(0, 0.1) − (0.2)N(0, 1)` gives `V_phys = 0.42`.

**Proposition 4.2 (moment-matched merge).**
- *Moments.* It preserves the mixture's first and second moments `(m, R, Z, P_cl)` (L `merge_second_moment`), positivity, and exact silence.
- *Not the third-order signal.* For an equal-weight symmetric pair the cubic `E[ξ₁ξ₂ξ₃]` is preserved, since a two-point law has the Gaussian third moment. Merging three of the four parity atoms changes it from `6.214` to `3.452`. Merging all four sets it to `0` and erases `χ`. Reductions for order-3 work must therefore either match third moments or never merge across components that carry the parity.
- *Runnalls KL bound.* `KL(f‖f′) ≤ ½[W log det P_m − w_i log det P_i − w_j log det P_j]` **requires `P_i, P_j ≻ 0`** (then `P_m ≻ 0`). More generally, all three must be nondegenerate on a common affine support. The proof is joint convexity plus the trace cancellation (L `runnalls_trace`).
- *Atomic counterexample.* Two atoms (`P = 0`, the engine's known-amplitude components) merged into a Gaussian: `KL(atoms ‖ Gaussian) = ∞`, because the atoms have no density. Here the merge is rank 1, so the bound is the undefined form `∞ − ∞`.
- *Use instead* `W₂² ≤ w_iW₂²(N_i, N_m) + w_jW₂²(N_j, N_m)`, finite, `1.387` in the example. Or the **predictive-port bound**: for homodyne, each component's predictive is `N(hμ_k, s_k)` with `s_k = hP_khᵀ + ν ≥ ν > 0`. Merging commutes with taking predictives (L `predictive_merge_commutes`), so `KL(pred_f ‖ pred_f′) ≤ ½[W log s_m − w_i log s_i − w_j log s_j]`. In the example this is `0.0039 ≤ 0.250`. This bounds distortion of the next reading's law, not of the latent. No such commutation holds for count predictives.

Checked with positive-definite components: KL `0.224 ≤ 0.721`; 1-D `W₂² = 0.0629 ≤ 0.832`.

**Proposition 4.3 (pruning).** Dropping weight `ε` gives `TV ≤ ε` but moves `m` by `ε(m − m_j)/(1 − ε)`. Never prune one of a symmetric pair.

**Proposition 4.4 (symmetric rings).** For the specific construction of `K` circular Gaussians at `re^{2πij/K}` (approximating a phase-uniform ring), `E[β^pβ̄^q] = 0` for `0 < |p−q| < K` (L `ring_phase_moment_vanishes`) and `|Eβ^K| = r^K`. Within this construction:
- `K = 2` fabricates `Z`;
- `K = 3` fabricates a third harmonic;
- `K ≥ 4` is the minimum that fabricates no phase moment of order `≤ 3`.

This is not a general bound on mixtures used for order-3 work; the parity mixtures of §2 are not rings.

**Compounding.** KL and TV contract under every Markov kernel. `W₂` contracts only under maps with Lipschitz constant at most `1`, which covers taps, loss, unitary evolution, and contracting transfers. Displacement is an isometry.

Bayesian conditioning is not one of those maps. A single shared observation can nearly double total variation: if the prior sign `η` equals `−1` with probability `p` and `0` otherwise, and the observation reveals the atom, the fiber ratio of posterior TV to prior TV is `2/(1+p)`, which approaches `2`. The constant `2` is therefore sharp for one step, and `2ⁿ` is useless as an `n`-step budget.

Expected KL does not increase. For priors `μ, ν` and a common kernel, the chain rule gives
```
KL(μ ‖ ν) = KL(m_μ ‖ m_ν) + E_{m_μ}[KL(μ_y ‖ ν_y)].
```
The first term on the right is nonnegative, so `E[KL(μ_y ‖ ν_y)] ≤ KL(μ ‖ ν)` after one observation and hence after any number of them. Pinsker's inequality `TV ≤ √(KL/2)` then yields
```
E[TV(μ_y, ν_y)] ≤ √(KL(μ ‖ ν)/2),
```
with the expectation under `μ`'s observation law. The budget starts from the given pair of priors and applies through the common observation protocol. Inserting additional reductions creates new errors that need their own accounting.

## 5. Registry rows (narrowed and entered in `DEAD_ENDS.md`)

- `gaussian-prior-moment-parity-blindness`.
  - Two prepared priors with equal `(m, P_cl)` give identical initial predictive moments, and the Gaussian filter's *internal* likelihood ratio between them is 1.
  - It does **not** say the filter's data-fed state loses parity. Under Thm 2.1′'s conditions that state is sufficient.
  - Breaks with: a readout of the filter state (prior reweighting, or a cubic of means) or an exact mixture filter.
- `phase-insensitive-parity-blindness`. Effects commuting with `(−1)^N` cannot separate states related by a global `π` phase rotation. Breaks with: a homodyne or displacement reference.
- `fixed-alphabet-energy-collapse`.
  - Scope: localizing a *fixed, known coherent phase alphabet* under total-photon accounting with worst-case error. There, adaptivity saves at most `4 ln(1/δ)/ln(1/4δ)`.
  - Not covered: learning unknown couplings or labels, nonlinear downstream readouts, constitutive feedback that replenishes the field, or per-query accounting.
- `gaussian-design-open-loop`.
  - Scope: covariance-path objectives when the covariance recursion is observation-independent.
  - Not covered: mean-dependent objectives, unknown couplings learned online, nonlinear downstream readouts, or constitutive feedback into the dynamics.

## 6. Scope, gaps, and the next bounded implementation target

**Gaps.**
- Counting is not implemented in `ObeliskSystem`; the test reimplements the count update.
- The fixed-`K` homodyne/classical mixture is implemented (§6.1); merging, pruning, adaptive `K`, counting and constitutive coupling are not.
- No predictive advantage over Kalman/PSR/HMM baselines is shown.
- Thm 3.3's parallel identity is the marginal variance along the measured quadrature. A real symmetric port block always has principal axes, so that hypothesis is free.
- The Kolchinsky–Tracey bounds, Dolinar optimality and the Lachs law are cited.
- The compounding of reduction errors through taps and transfers is the contraction above. Through shared observations it is the KL budget above.

**Next target: exact finite-mixture homodyne integration** (bounded; not a counting engine, not a benchmark). *Implemented 2026-11-22, see §6.1. It is a composition layer over `ObeliskSystem`, not a change to the class. All four acceptance tests are in `test_finite_mixture.py`, including R-026 silence across components with the reweighting caveat.*

- *State.* `K` components `(w_k, μ_k, P_k)` over the same logical modes. Each passive homodyne read runs the engine's Kalman/Joseph update per component with the shared `h` and noise `ν`. Each weight is multiplied by its component predictive `N(y; hμ_k, s_k)`, then normalized in log space. The tap `T_e` acts per component.
- *Other operations.* Evolution, loss, writes and transfers act per component. No merging and no pruning.
- *Acceptance tests:*
  - `K = 1` reproduces `passive_port_observe` exactly;
  - the 8-point parity cube's likelihood ratio equals direct enumeration;
  - R-026 silence across components (Thm 1.7), including the reweighting caveat;
  - `V_phys ⪰ I/2` per component.

**Native-port accessibility (specified cubic product witness).** Before claiming an order-3 read through the triple product `y₁y₂y₃` on a layout, compute `M` from the engine as in Prop 2.3′, and require `|perm(M)|` (triple product) or `Π_i|M_i|` (single port) to exceed the noise floor. With orthogonal cell ports, `perm = amp³`. Note: `perm(M) ≠ 0` is a sufficient condition for the specific cubic product witness `y₁y₂y₃`, not a general impossibility bound — a zero-permanent invertible readout (e.g., `M = diag(R_{π/4}, 1)` with `perm(M) = 0`) can still separate parity via another cubic statistic such as `(y₁² − y₂²) y₃`, whose class average has magnitude `2χ` (with the standard rotation `R_{π/4} = [[c, −s], [s, c]]`, `y₁ = (x₁ − x₂)/√2`, `y₂ = (x₁ + x₂)/√2`, the product is `−2 x₁x₂x₃`, so the sign is `−2χ`; the opposite rotation convention gives `+2χ`; the magnitude and the conclusion are unchanged).

**Fair control: Gaussian plus readout.** Any comparison of the mixture integrator against the Gaussian filter must give the control the same data, ports, phases, `ζ` schedule, number of preparations and photon budget. It must also give the control a declared readout of its state:
- (i) the prior-reweighting readout of Thm 2.1′;
- (ii) simple nonlinear readouts, such as the sign of `Π_i m_i`.

Under Thm 2.1′'s conditions (every `ζ > 0`, invertible transfers, no process noise, homodyne only), control (i) and the mixture integrator must give **identical** decisions. Any measured advantage must be attributed to a condition that fails:
- a `ζ = 0` read;
- a rank-dropping transfer;
- process noise;
- counting;
- closed-loop design that uses the mixture's predictive.

### 6.1 Implemented: exact fixed-`K` finite mixture (2026-11-22)

**Plain words.** `FiniteCoherentMixture` holds `K` Gaussian coherent-state components `(π_k, μ_k, P_k)` on one `ObeliskSystem`'s geometry. Every component goes through the same native operation, run by the engine's own method on a private workspace. Only readings move the weights. Nothing is merged, pruned or resampled.

Code: [`finite_mixture.py`](../../engine/coherent_bridge/finite_mixture.py). Tests: [`test_finite_mixture.py`](../../engine/coherent_bridge/test_finite_mixture.py), 17 tests (16 in `FiniteMixtureTests`, 1 in `DecoderAfterRefineTests`), about 0.5 s. Example: [`example_finite_mixture.py`](../../engine/coherent_bridge/example_finite_mixture.py).

**State.** `p(ξ) = Σ_k π_k N(ξ; μ_k, P_k)`, with `ξ = √2(Re α, Im α)` on `supp(G)`:
- means are given as complex amplitudes (the `set_gaussian_state` convention), or as quadratures through `from_quadratures`;
- every `P_k ⪰ 0`; singular `P_k` and atoms `P_k = 0` are allowed;
- a component with weight off `supp(G)` is rejected, not silently projected;
- weights must be finite, nonnegative and sum to 1 (they are not renormalized for you).

The host system is never mutated. The workspace is a shallow copy with shared geometry, its own `(m, P_cl)` and its own telemetry. Subclasses such as `ConstitutiveMemorySystem` are rejected, since constitutive coupling is out of scope.

**Operations.** Each row is exact for this family.

| Operation | Engine call per component | Weights |
|---|---|---|
| `classical_observe` | `predict_classical_port_reading`, then `classical_port_observe` | `log π_k + log N(y; μ_yk, S_k) − log p(y)`, scored before conditioning |
| `passive_observe(y)` | `predict_port_reading`, then `passive_port_observe` (vacuum `½` + `obs_var`, then `T_e`) | same |
| `passive_observe(None)` | the tap channel `α ↦ T_eα` (public `ObeliskSystem.apply_unread_tap`) | unchanged |
| `coherent_write` | `coherent_write` | unchanged |
| `evolve` | `evolve` (Van Loan step, declared `ProcessNoise`) | unchanged |
| `refine_cells`, `adapt` | `_transfer_to` once for `T`; then `m_k ↦ Tm_k`, `P_k ↦ T_rP_kT_rᵀ` | unchanged |

`p(y)` uses log-sum-exp, and `log_evidence` accumulates it. As an internal check, each component's engine log-likelihood must equal the score it was weighted by.

**Edge cases.**
- *Missing classical datum* (`None` or non-finite): conditioning is skipped, as in `ObeliskSystem`.
- *Unread passive tap* (`y=None`): the tap happened, so its unconditional channel `T_e` acts, and no weight moves. Tested: this equals the `p(y)`-average of the read updates in the first two aggregate moments, to `1e-8` on a 601-point grid. A non-finite `y` for a passive tap is invalid input, not missing data.
- *`ζ = 1`*: `h = 0` and `T_e = I`. The weights and states are unchanged up to `Π` round-off (`< 1e-13`), and `log p(y)` is the vacuum-plus-detector density.
- *`ζ = 0`*: the component is conditioned on the output, then the rank-dropping map empties the port plane in every component.
- *Deterministic predictive law* (`S_k = 0` at positive weight, e.g. a noiseless classical read of an atom): rejected before anything changes, with the threshold `classical_port_observe` uses. No jitter is added. A density cannot be mixed with an atom without a mixed measure.
- *R-026 silence across components*: a component with zero port intensity keeps its `(m_k, P_k)` to `1e-12`, but its weight moves when another component's predictive differs (tested).
- *Zero-weight components* are inert. Their weight stays exactly 0, they receive every unconditional map, they are never conditioned, and they do not enter the evidence. Tested: the evidence and weights equal those of the mixture without the component.
- *Energy is not weight.* Loss scales each `η_k` by `e^{−2γu}` with the weights untouched. Transfers and taps report retained and lost energy separately.

**Aggregate.** `aggregate_moments()` returns `μ̄`, `P̄ = Σπ_k[P_k + (μ_k − μ̄)(μ_k − μ̄)ᵀ]` (within and between terms separately), `m̄`, `R̄ = Σπ_kR_k`, and `|R̄ − (m̄m̄† + C(P̄))|` (`< 1e-12`). `as_gaussian_system()` returns the moment-matched projection on a fresh workspace, for compatibility only. It is not the mixture.

**Transfers.**
- *Relabeling* (permuted cells): isometric on the support, with lost trace `< 1e-12`. Each component's predictive at old native port `σ(j)` equals the one at new port `j` to `1e-10`.
- *Exact split refinement* (one cell replaced by two copies at half weight, the split invariance of the architecture note §6): isometric, with `η` kept to `1e-10`.
- *Coarsening onto shifted cells*: reported `lossy`, with `retained + lost = η`. The weights are unchanged.

`isometric_on_support` (a property of the map) and `lost_trace` (a property of the state) are both reported.

**Gaussian-reference decoder (control for Thm 2.1′).** `GaussianReferenceDecoder` receives the same hypotheses `(π_k, μ_k, P_k)`. It runs **one** engine Gaussian filter from a reference prior (default: the hypotheses' moment-matched Gaussian, whose affine support contains every hypothesis). It records the affine state map `ξ_t = d_t + B_t z`, `z = Uᵀ(ξ₀ − μ₀)`, by pushing points through each applied native operation with `P = 0`. Data-dependent writes are included: the final `(μ_T, P_T)` alone do not determine this map, so it is kept as control metadata.

`decode()`:
1. pulls `(μ_T, P_T)` back through `B_T` (QR solves);
2. forms `Λ = P_init⁻¹ − P₀⁻¹` and `η = P_init⁻¹μ_init − P₀⁻¹μ₀` on the support;
3. integrates each hypothesis against `L ∝ exp(−½zᵀΛz + ηᵀz)` in closed form, `log ∫N(z; m, Q)L dz`, valid for singular `Q` and atoms.

It reports `applicable = False`, with reasons and no weights, when any of these holds:
- process noise was used;
- `B_T` loses rank (a `ζ = 0` read or a rank-dropping transfer);
- a hypothesis lies outside the reference support;
- the pulled-back covariance is singular.

Inapplicability establishes nothing about advantage.

*Agreement found (expected under the theorem).* A 3-component random mixture with one atom and one rank-3 component ran through:
- evolution with loss;
- passive reads at `ζ ∈ {0.6, 0.4, 0.5, 0.3}` with phases;
- classical reads;
- an unread tap and a missing classical datum;
- a data-dependent write;
- an isometric relabeling transfer.

Over that run the posterior weights agree to `2.2e-16` (asserted `1e-9`), and the implied log evidence agrees to `2e-14`.

**Independent likelihood check, with and without process noise.** The mixture's weights and evidence equal a batch calculation to `1.2e-15`. The batch calculation stacks every latent Gaussian and marginalizes all readings jointly, with no Kalman recursion. This verifies the process-noise path on its own, without the no-process-noise sufficiency claim.

**Native-port parity preparation (Prop 2.3′).** The setup is `parity_cube_components` (8 atoms `α = ax`, `a = 1.3`) on the full-rank 3-cell layout, with `native_readout_matrix` computed from the engine's native ports at `ζ = ½`. Results:
- `perm(M) = 1.9752`, and the class averages of `y₁y₂y₃` are `χ perm(M)`;
- the two parity halves have identical `(m, P_cl)`;
- after one 3-port shot, the mixture posterior equals direct enumeration to `5.6e-16`, and the decoder agrees.

Scope, unchanged from §6:
- a nonzero permanent certifies this cubic product witness only;
- a zero permanent would not show that every readout is uninformative;
- retaining a third-order statistic is not a claim of nonclassicality or of computational advantage.

**Native capabilities this layer exercises:** `set_gaussian_state`, `predict_classical_port_reading`, `classical_port_observe`, `predict_port_reading`, `passive_port_observe`, the unread tap via the public `apply_unread_tap`, `coherent_write`, `evolve`/`van_loan_step`, `_transfer_to`/`field_transfer`, `native_port`/`cell_port`.

**Not exercised:** interior/exterior field queries, activation reads, one-particle instruments, `reciprocal_update`, `readout`, `memory_kernel`. So the workspace's `construction_audit()` would not pass, and it is not padded with dummy calls; `capabilities()` states this.

**What is exact, what is claimed.** The mixture is the exact posterior for its declared family and operations, up to floating point. This is a claim about inference correctness only:
- no task advantage over Kalman, PSR or HMM baselines is shown;
- no hardware claim is made.

**Out of scope:** merging, pruning, adaptive `K`, resampling, photon counting, unknown or component-specific dynamics, constitutive-memory coupling, and placement training.

## 7. Audit record

### 7.1 Lean module, build and axiom audit

[`NonGaussianPorts.lean`](../../lean/Mathlib/ObeliskMathlib/NonGaussianPorts.lean) is imported by `ObeliskMathlib.lean` and `Audit.lean`. `lake build` in `lean/Mathlib` (2026-11-22) ended:

```
✔ [8943/8946] Built ObeliskMathlib.NonGaussianPorts (107s)
info: ../Canon/Obelisk/Axioms.lean:108:0: axiom audit passed: 195 constants under `Obelisk` (60 stated theorems), none uses an axiom outside [propext, …
info: ../Lenses/QubitChart.lean:403:0: axiom audit passed: 511 constants under `Obelisk` (151 stated theorems), none uses an axiom outside [propext, …
info: ObeliskMathlib/Audit.lean:47:0: axiom audit passed: 838 constants under `ObeliskMathlib` (443 stated theorems), none uses an axiom outside [propext, …
Build completed successfully (8946 jobs).
```

The log has no warnings. `#print axioms` for every theorem in the module:

```
robbins_pointwise, robbins_finite, same_port_counts_sufficient, mixture_silence, noclick_port_mean,
parity_partition, even_statistic_blind, pair_products_equal, separation_is_top_walsh, linear_moments,
triple_port_product, trace_reduction_le, zeta_schedules, zeta_star_foc, helstrom_ge_quarter,
ring_cancel, ring_phase_moment_vanishes, merge_second_moment, runnalls_trace, posterior_mean_cubic,
native_triple_product_perm, counterexample_blocks, declared_port_eig_quotient,
declared_port_trace_quotient, predictive_merge_commutes
    : [propext, Classical.choice, Quot.sound]
sminus_eq_neg, splus_parity, sminus_parity
    : no axioms
```

### 7.2 Claim → formal statement map

Each row gives a prose claim, the narrower statement actually checked, and what the prose adds beyond it.

| Prose claim | What is formally checked | What the prose adds |
|---|---|---|
| No-click pulls the port mean to the dark set (Thm 1.2) | `noclick_port_mean`: `H(μ − PHᵀS⁻¹Hμ) = S⁻¹Hμ` for invertible `S = 1 + HPHᵀ` | That this `μ₀` is the exact posterior mean (Gaussian conditioning, H); that `S ⪰ I` makes it a contraction (H) |
| Robbins `E[q\|n] = (n+1)p(n+1)/p(n)` (Prop 1.5) | `robbins_finite`: the identity of finite weighted sums of Poisson terms | Any prior (integral linearity, H); the reading as a conditional expectation (H) |
| Total count sufficient for same-port repeats | `same_port_counts_sufficient`: product of two likelihoods `= a₁^{n₁}a₂^{n₂}·exp(−(a₁+a₂)q) q^{n₁+n₂}` | That successive taps scale `q` by known factors (H, from `T_e`) |
| R-026 silence across K components (Thm 1.7) | `mixture_silence`: zero weighted port intensity ⇒ `⟨b, m_i⟩ = 0 ∧ C_i b = 0` for positive weights | `C_ib = 0 ⇒ P_iV_b = 0` (real form, H); no update and no disturbance (CoherentMixture tap lemmas plus H) |
| Parity flip = global phase flip; even statistics blind (Thm 2.2) | `sminus_eq_neg`, `even_statistic_blind`, `pair_products_equal`, `parity_partition` on the integer cube | The operator statement `σ₋ = e^{iπN}σ₊e^{−iπN}` and effects commuting with `(−1)^N` (H) |
| Exact separation criterion (Thm 2.3) | `separation_is_top_walsh`: class-sum difference = signed 8-term sum, for any real function on triples | That `Tr(Eσ)` is the class average of the Husimi symbol (H) |
| `κ₃ = 6c₁c₂c₃χ amp³`; `E[y₁y₂y₃] = χ amp³` | `linear_moments`, `triple_port_product`: class sums of powers and products of linear forms | Vacuum noise independent and Gaussian, so no third cumulant (H) |
| Filter states fed data carry parity (Thm 2.1 counterexample) | `posterior_mean_cubic`: class sums of `Π xᵢ/(1+ν)` | Expectation over independent zero-mean noise (H); the sufficiency theorem 2.1′ (H, plus a numerical LR check) |
| Native-port accessibility `E[y₁y₂y₃] = χ perm M` | `native_triple_product_perm` for any real `3×3` `M` | That engine readings are linear in `x` with this `M` (tested to `1e-12`) |
| Free-port trace reduction optimal at top eigenvector (Thm 3.1) | `trace_reduction_le`: `E[λ²]/(E[λ]+c) ≤ L²/(L+c)` for weights summing to 1 and `0 ≤ λ ≤ L` | The spectral reduction from `gᵀP²g`, `gᵀPg` to eigenvalue weights (H) |
| Declared-port objectives differ (Cor 3.1′) | `counterexample_blocks` (blocks of the given `P` over `ℚ`), `declared_port_eig_quotient`, `declared_port_trace_quotient` | That `g(ϑ) = Bv` and that the quotients are EIG / trace reduction (H, tested) |
| `ζ` only schedules parallel information (Thm 3.3) | `zeta_schedules`: `v₁ν/(ν + ζv₁) = pν/(ν+p)` for `v₁ = pν/(ν + (1−ζ)p)` | That these are the sequential Gaussian posterior variances, and the log form of information (H) |
| `ζ*` formula | `zeta_star_foc`: the first-order identity at `ζ*` | Concavity and clipping (H) |
| Energy floor for any strategy (Thm 3.5) | `helstrom_ge_quarter`: `F/4 ≤ (1 − √(1−F))/2` on `[0,1]` | Helstrom's theorem, coherent overlaps, copy equivalence, reduction to a pair (H, standard) |
| Merge keeps second moments; Runnalls trace step (Prop 4.2) | `merge_second_moment`, `runnalls_trace` | Joint convexity of KL; the PD requirement (H) |
| Predictive-port merge bound | `predictive_merge_commutes`: scalar merge identity | Runnalls applied to the 1-D predictive laws (H, tested) |
| Ring cancellation (Prop 4.4) | `ring_phase_moment_vanishes`: `Σ_j(ω^j)^d = 0` for `K ∤ d` | The rotation covariance of circular components (H) |

### 7.3 Corrections in the third pass (Will's list, 2026-11-22)

| # | Earlier claim | Correction |
|---|---|---|
| 1 | "The Gaussian filter throws parity away; likelihood ratio 1 for any data" | Restricted to the filter's internal test between two prepared priors with equal Gaussian approximations. Added the counterexample `E[m₁m₂m₃] = χ/(1+ν)³`, its engine analogue, and Thm 2.1′ (sufficiency of the stored state when taps and transfers are invertible) |
| 2 | Declared-port best phase = top eigenvector of `BᵀPB` for both objectives | True for EIG only; trace reduction uses `BᵀP²Bv = λ(BᵀPB + cI)v`. Regression counterexample added (L + test) |
| 3 | "Only `I(k;y)` depends on data"; "`I(k;n)` is an exact finite sum" | Both terms depend on data via posterior weights; counting needs a tail category, with the certificate `0 ≤ gap ≤ τH(k\|N>M) ≤ τ log K` (proved and tested) |
| 4 | Runnalls bound without hypotheses; merges "no phase fabricated" read as order-free; `K ≥ 4` general | PD/common-support requirement; atomic infinite-KL counterexample; predictive-port and `W₂` alternatives; third-order signal not preserved (tested); `K ≥ 4` restricted to the symmetric-ring construction |
| 5 | Closure "`T_e` at every `ζ`" without access distinction; "`≤ 2P` per physical port"; "channels contract `W₂`" | Pre-tap posterior vs retained field at `ζ = 0`; `ζ = 1` and zero-probability outcomes handled (helpers return no posterior); rank of transported observation rows; `W₂` contraction only for Lipschitz `≤ 1` maps |
| 6 | Dead-end rows as broad ceilings | Narrowed to their hypotheses; neither the open-loop nor the energy row rules out learning unknown couplings, nonlinear downstream readouts or constitutive feedback |

The second-pass corrections (Walsh criterion, parity commutation, noisy sign law, Holevo qualification, exact staircase factor, declared ports, linear-map closure, support wording, Thm 3.5 hypotheses, seeded LLR) still stand. No numerical value from earlier versions changed.
