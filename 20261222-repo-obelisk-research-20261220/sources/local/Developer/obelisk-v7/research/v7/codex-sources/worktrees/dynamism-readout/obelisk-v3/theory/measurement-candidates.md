---
title: Measurement Candidates, Connected-Patch Census, and Seven Abstract Jobs (J1-J7)
status: candidate-model
layer: measurement
sources:
  - canon/measurement.md
  - canon/rulings.jsonl#R-008
  - canon/rulings.jsonl#R-013
  - canon/rulings.jsonl#R-030
  - Downloads/obelisk_invariants_report.md
  - engine/checks_2031/check_predictive_state.py
breaks_ceilings: []
---

# Measurement Candidates, Connected-Patch Census, and Seven Abstract Jobs

Per `[R-030]`, `[R-042]`, and `[R-046]`, [`canon/measurement.md`](../canon/measurement.md) defines the canonical geometric gap `G(X) = vol(S(Cfg(X))) - π/3`, operativity `L1` (`[R-040]`), adopted `L2 = η / Q⋆` with declared capacity (`[R-041]`, `[R-046]`), adopted `L3 = 1 − m_dyn · p_pur · κ_conn` against the running generator (`[R-042]`, `[R-046]`), and headline `D = L2 · (1 − L3)`. Historical and rival realizations of `L2`/`L3` stay here as explicit **candidates**; the adopted forms are canon 3.3–3.4.

## 1. Activation candidate `L2_ext`

`L2_ext ∈ [0, 1]` is an externally supplied scalar activation candidate satisfying:
- `L2_ext > 0 ⇔ L1 = 1`
- `L2_ext = 0` whenever `L1 = 0`.

**Limit:** External sourcing makes `L2_ext` non-derived; `canon/measurement.md` leaves open internal field-derived, operator-valued, or multi-actor realizations of `L2`.

**Conflicts with canon since `[R-040]`.** Canon 3.1 says that when `L1 = 0` there is no state and `L2` has no value, so the line "`L2_ext = 0` whenever `L1 = 0`" no longer holds. Canon 3.3 also allows `L2 = 0` with `L1 = 1` (a state at rest), so "`L2_ext > 0 ⇔ L1 = 1`" no longer holds either. Kept for the record only.

## 1a. Occupancy candidate `L2_occ` (not adopted)

A separately identified rival to the adopted forms of canon 3.3 (`[R-041]`, `[R-046]`). It is **not** canon `L2`.

`L2_occ(X) = (1/n) Σ_{i=1..n} [1 − ⟨0_i|ρ_i(X)|0_i⟩]`, i.e. `Q_used = Σ_i P(mode i is not in its vacuum)`, `Q_capacity = n`.

Each line below is a choice, not a consequence of the geometry or of the state space:
1. **Excitation is counted as a non-vacuum probability.** Mean occupation, energy above the ground state or other measures are alternatives. For oscillator modes mean occupation has no upper bound, so choosing a bounded measure is itself an assumption. The state space of an oscillator mode is infinite-dimensional, so a fixed state space does not by itself give a finite capacity.
2. **One counted mode per cell**, read through the non-overlapping effect directions `v_i = Π e_i` (`[R-037]`). Native footprints overlap and would count the same excitation more than once.
3. **Interior-only directions are not counted** (they belong to no cell). Counting them would make `Q_capacity` depend on the engine's interior `window`, a numerical setting.
4. **Capacity `1` per counted mode**, so `Q_capacity = n`. This follows from 1–3, not from the dimension of any space.
5. **Unit of excitation.** The per-mode vacuum is the engine's port noise floor (`V_phys = ½I + P_cl`); a domain's learned map sets the data scale, so values are reported with that map.
6. **Open against canon 3.3's representation clause.** The effect directions of kept cells change when an overlapping cell is added or relative weights change (`l2-l3-realization-audit.md` §1.2), and `n` changes when cells are added. Whether such a change is a change of numerical representation (which must not change capacity or meaning) or a change of the system is not settled.

For each mode, `⟨0|ρ|0⟩` of a Gaussian state with quadrature mean `μ` and covariance `P_cl` (vacuum covariance `½I`) is `det(I + P_cl)^(−1/2) exp(−½ μᵀ (I + P_cl)⁻¹ μ)`. Not implemented.

**Contrast, not a candidate:** the whole-system non-vacuum probability `1 − ⟨0|ρ|0⟩` reads "is anything excited". It reaches `≈ 1` when a single one of `n` modes is excited, so it does not measure the fraction of capacity in use.

## 2. Structural organization candidates for `L3`

1. **Geometric volume candidate `L3_geom` (historical):**
   `L3_geom(X) = G(X) = vol(S(Cfg(X)) \ C) ≥ 0` (unbounded above unless a bounded drawing rule for `S` is chosen; does not satisfy `[R-042]`'s `[0, 1]` loss orientation).
2. **Historical founder departure candidate (`[R-008]`, superseded as `L3`'s definition by `[R-042]`):**
   Instantaneous departure of the expressed state from the conical surface boundary `Γ` (*"L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state"*). Superseded as the role of `L3` by `[R-042]`; geometric cell departure `d = a - b` remains canonical in [`canon/geometry.md`](../canon/geometry.md) §3.6 (and native cell coalescence in `[R-034]`), while field-departure readings `L3_δ`, `L3_λ` and why they vanish on `R = 0` without erasing retained memory `z` are audited in [`theory/lenses/l2-l3-realization-audit.md`](lenses/l2-l3-realization-audit.md) §2.
3. **Symmetry-of-dynamics / connected-information candidate (`[R-013]`):**
   Instantaneous structural asymmetry or higher-order connected information `κ_q` over the boundary-height pairing `(a, b)` (see [`theory/acquisition/complement-and-seams.md`](acquisition/complement-and-seams.md)).
4. **Connected-patch / component-count candidate (`single_configuration_census`):**
   Across the exhaustive census of `3^8 = 6,561` ternary single-instant configurations on an 8-sector cone lattice (`obelisk-v2/lab/single_configuration_census/`), total gap volume `G` collapses spatial arrangement, whereas the pair `(G, #connected_boundary_patches)` separates fragmented noise from coherent boundary footprints at fixed `G`.

## 2a. Adopted motion / purity / Poincaré-connectivity form (`L3`, formerly `L3_mpc`)

Adopted as canon 3.4 by `[R-046]` (prepared by `[R-045]`). Kept here so the three factors and their qualifications stay documented next to rival candidates.

`1 − L3(X) = m_dyn(ρ) · p_pur(ρ) · κ_conn(p_X) ∈ [0, 1]`,

with the three factors reported **separately alongside `L3` in engine output** (`readout()["L3_factors"]` via [`engine/coherent_bridge/l3_mpc.py`](../engine/coherent_bridge/l3_mpc.py)), because folding three failure modes into one scalar means `L3 = 1` alone cannot distinguish a frozen pure wave from full-power noise:

1. **Motion / time-asymmetry factor `m_dyn(ρ) = 1 − exp(−C_H(ρ)) ∈ [0, 1)`**, where `C_H(ρ) = S(𝒟_H(ρ)) − S(ρ)` is the relative entropy of coherence across the eigenspaces `𝒟_H(ρ) = Σ_λ Π_λ ρ Π_λ` of the **running** generator `H` (Marvian & Spekkens, *PRA* 2016, arXiv:1602.08049)—the Hermitian generator the system is evolving under, including learned terms when those are the argument of `evolve`. `m_dyn = 0` iff `[H, ρ] = 0`. Rewarding `C_H` alone fails because narrow spikes and disconnected islands spread across many energy levels; the spatial bottleneck factor below blocks that failure.
2. **Purity factor `p_pur(ρ) = exp(−S(ρ)) ∈ (0, 1]`**, where `S(ρ) = −Tr(ρ log ρ)` is the von Neumann entropy of `ρ = R / η`. Under distributed port noise (`G_state`), `S(ρ)` and `exp(−S(ρ))` are stable across interior `window` resolutions (`Δ ≈ 2 · 10⁻⁶` from `window = 60` to `185`).
3. **Spatial Poincaré / Fiedler bottleneck factor `κ_conn(p_X) = λ_max(Cov_{p_X}) · μ₁(p_X) ∈ [0, 1]`**, where `p_X(q)` (`∫_I p_X dV = 1`) is the normalized interior spatial density, `Cov_{p_X}` is its 3×3 spatial covariance in `I ⊂ ℝ³`, and `μ₁(p_X)` is the infimum of the mean-zero Rayleigh quotient of the density-weighted Neumann form `ℰ_p[f] = ∫_I |∇f|² p_X dV` on `L²(I, p_X dV)`:
   - *Zero modes:* a mean-zero componentwise constant function of positive variance gives zero gap when it belongs to the form domain and costs no energy. The first strictly positive eigenvalue would miss this case.
   - *Universal upper bound:* testing linear coordinates `v · (q − q̄)` gives `λ_max(Cov_p) · μ₁(p) ≤ 1` for every density `p` in `ℝ³`, with zero free parameters.
   - *Apex scale invariance:* under `T_c` (`canon/geometry.md` §4.2), `λ_max(Cov_p)` scales by `c²` and `μ₁(p)` by `c⁻²`, cancelling identically with zero bias against the apex `A`.
   - *Single-blob / bottleneck qualifications:* for log-concave / convex-shaped single blobs in `ℝ³`, the Kannan–Lovász–Simonovits bound holds with a fixed universal constant (Klartag 2023, arXiv:2303.14938), keeping `κ_conn` O(1) on one connected blob while dropping across bottlenecks. `κ_conn = 1` for an unclipped Gaussian on `ℝ³`; inside the cone wall clipping gives `< 1`. Continuous bottleneck measure, not an integer piece count.
   - *Computational method (former open (b) closed):* the continuum Rayleigh quotient is the definition. The engine evaluates `μ₁` with a finite-energy angular–radial Galerkin trial space (`r^{2i} h^j · {1, Re((x+iy)^k), Im((x+iy)^k)}`), which keeps `∫ |∇f|² p_X dV` finite on the axis `r = 0` and resolves narrow nodal trenches that pure Cartesian monomials smear (`test_l3_mpc.test_angular_galerkin_resolves_checkerboard_below_smooth`).

**Settled.** (a) running generator for `C_H`. (b) angular–radial Galerkin. Forms adopted as canon `L3` (`[R-046]`).

## 3. Temporal-comparison candidates `D_G` and `R_G`

For ordered moments `t' < t` with continuous operativity `L1 = 1` over the closed span `[t', t]`:

- **Contraction-positive gap difference:**
  `D_G(t', t) = G(t') - G(t) = -ΔG(t', t)`.
- **Bounded normalized temporal comparison:**
  `R_G(t', t) = n(D_G(t', t))`, where `n : ℝ → (-1, 1)` is strictly increasing with `n(0) = 0`.
  *(Strict monotonicity on `ℝ` into `[-1, 1]` forces open codomain `(-1, 1)`: if `n(x) = 1` then `n(x + 1) > 1`, contradiction. Bounded-domain normalizers require separate endpoint rules.)*
- **Non-additivity warning:** `R_G` is not additive across consecutive windows and is NOT equivalent to instantaneous `L3`.

## 4. Historical temporal product `V_product` versus canonical dynamism `D = L2 · (1 − L3)`

- **Historical candidate:** `V_product = L2 × R_G` (built from the two-endpoint temporal gap comparison `R_G = n(D_G)` of §3).
- **Theorem 4 ceiling on `V_product` (`obelisk_invariants_report.md`):**
  1. `π/3` cancels identically in `D_G = vol(S(t')) - vol(S(t))`, so `V_product` built from `R_G` does not depend on the cone shape or on `45°`.
  2. Across arbitrary choices of the unchosen normalizer `n : ℝ → (-1, 1)` on unbounded `D_G`, the **only** universal invariant of `V_product` is its **sign** (`+`, `0`, `-`); changing `n` can reverse the magnitude ordering of two distinct `V_product` readings.
  3. Because multiplication `(x, y) ↦ x · y` is not injective, any single product discards information relative to the pair (`verified empirically in footprint_switch/`).
- **Why Theorem 4(2) does NOT apply to canonical `D(X) = L2(X) · (1 − L3(X))` (`[R-042]`):** Canon `measurement` 3.5 defines `D(X) = L2(X) · (1 − L3(X))` from two instantaneous state readings `L2, L3 ∈ [0, 1]` whose scales are fixed by capacity and structural bounds rather than an arbitrary monotone squash function `n` on `ℝ`. Once specific realizations of `L2` and `L3` are fixed, `D` has well-defined magnitudes and orderings on `[0, 1]`. Point (3)—non-injectivity of a scalar product—still applies (`D = 0` at both `L2 = 0` and `L3 = 1`), which is why `canon/measurement.md` 3.5 keeps `(L2, L3)` primary alongside `D`.

## 5. Minimum information in historical trace (Theorem 3)

For discrete ordered moments with complete state `X_t = (C_t, R_t)` where `C_t = Cfg(X_t)` and `R_t` holds historical trace (and any remaining state components), transition sufficiency (`canon/fields_and_state.md` 4.4) implies `I(C_< ; C_> | C_t, R_t) = 0`. By the chain rule:

`I(C_< ; R_t | C_t) ≥ ε_t := I(C_< ; C_> | C_t)`

(and for finite alphabets, `H(R_t | C_t) ≥ ε_t`).
- `ε_t = 0` for all `t` iff the configuration process is first-order Markov (trace is redundant for configuration prediction).
- For any gap map `G_t = g(C_t)`, `0 ≤ ε_t^G := I(C_< ; G_> | C_t) ≤ ε_t`, and two complete states with identical `C_t` yield identical `G_t` (instantaneous `G` cannot read trace directly).

## 6. Seven Abstract Jobs (`J1–J7`, from `obelisk-v2/2031/use-case-sift-full.md`)

Every proposed application of Obelisk maps onto one of seven abstract mathematical jobs, each with a known classical/quantum twin that must serve as the equal-budget baseline:

| Job ID | Abstract Task | Obelisk Mechanism | Required Equal-Budget Baseline (Mathematical Twin) |
|---|---|---|---|
| **J1** | **Multi-scale interval dependence discovery** | Additive cell measure `κ(i, j) = I(U_i; U_j \| U_{between})` on `(a, b)` triangle + pooled binary search (`2⌈log_2 n⌉`) | D-vine copula / partial autocorrelation tree / group testing |
| **J2** | **Disjoint-footprint constraint propagation** | Persistent evidence-holding re-emission (`ẋ = -λx + Be`, negative transfer `-1/7`, `1/28` variance drop) | Exact sequential Gaussian/Kalman conditioning on the same overlap graph `G = B^⊤ B` |
| **J3** | **Low-rank complement matrix recovery** | Complement acquisition `D = η I - T` recovering dense full-rank `T` from `n + r n - r(r+1)/2` (`O(rn)` for `r ≥ 1`) scalar reads under declared `η` | Nyström / randomized SVD with diagonal shift scan |
| **J4** | **Order-3 parity / frustration / holonomy detection** | 3-site cycle holonomy `χ = s_{12}s_{23}s_{31}` (from pairwise or higher-order couplings; the marginal-precision `χ` is read via `P = C⁻¹` under a declared common law, and only a claim about a *dynamical* loop needs a fluctuation–response link, lagged data or intervention, [`stationary-identifiability-and-loop-sign.md`](dynamics/stationary-identifiability-and-loop-sign.md)), `coker_+ M_2`, or CSS surface-code syndromes | 3-body cluster expansion / sheaf cohomology / planar surface code decoder |
| **J5** | **Indivisible phase-preserving state tracking** | Coherent polar bridge `B = Q√G`, `e^{-iτK}W = W e^{-iτ√G}`, commutant observation update `QuQ† ⊕ u` | FFT-unitary RNN / complex state-space model (SSM) with equal state dimension `m` |
| **J6** | **45° orthogonal-reflection decoherence shielding** | Partner-pair readout at `45°` bisector (`other_share1 = 0`) + mirror spin-echo (`Φ`) | Standard Hahn spin-echo / dynamical decoupling / CHSH-optimal Pauli settings |
| **J7** | **Multi-domain hierarchical embedding** | ML-learned mapping into 3D `(r, θ, h)` cone with `vol(E)/vol(C) = 2` and `J_3D = (1-h)/r` | Poincaré / Lorentz hyperbolic embedding (Nickel–Kiela) and spherical/flat ML embeddings |

## 7. Activation amount versus coherent shape (`chatgpt:6b03190c`)

**Why exterior weight cannot be `L2`.** Under the balanced pairing `W = (Q; Π)/√2`, every normalized paired state puts exactly half its weight in each sector. This is the 45° sector identity, Lean-checked in `HilbertStructure.lean` ([`hilbert-space-and-cell-configuration.md`](lenses/hilbert-space-and-cell-configuration.md) §6). Total exterior probability is therefore constant on the code and cannot carry `L2`, the fraction of the system's excitation capacity in use (canon 3.3, `[R-041]`).

**Candidate split.** Keep amount and shape apart with an activation matrix

`R = η ρ ⪰ 0`,  `η = Tr R ≥ 0` (activity in declared application units),  `ρ = R/η` (normalized coherent shape, defined only for `η > 0`).

Encoded as `Ω = W R W†`, the interior and exterior blocks each have trace `η/2` (for unit-trace `ρ`) and the total is `η`: amount survives the encoding, and the split stays balanced at every `η`. This is Lean-checked for `Q†Q = I` (`interior_trace`, `exterior_trace`, `joint_trace` in [`TransportAndInstruments.lean`](../lean/Mathlib/ObeliskMathlib/TransportAndInstruments.lean)).

A closed unitary step cannot change `η`. Input, attenuation and conditioning must account for it explicitly. At `η = 0` there is no active shape, and a retained latent prior must not be reported as active evidence.

**Named readouts (candidates, not canon; `[R-035]`):**
- Activity amounts `(η, I_i = Tr(R E_i))`, with `E_i` the Parseval cell effects (formerly named `L2_active`). They are raw amounts, not canon `L2 = Q_used / Q_capacity` (`[R-041]`); the engine reports them under `readout()["activity"]`. In whitened cell coordinates these reduce to `I_i = R_ii` ([`smooth-profiles-and-paired-code-interface.md`](dynamics/smooth-profiles-and-paired-code-interface.md) §4).
- `L3_structure` summaries over `p_i = ρ_ii` (the engine reports them under `readout()["L3_candidates"]`):
  - mean departure `Σ p_i d_i` and its second moment;
  - height centroid `Σ p_i (a_i + b_i)/2`;
  - roughness `Tr(ρ L)`;
  - occupancy `N_eff = 1/Σ p_i²`.
- A centroid is unchanged when every intensity is multiplied by ten, so it cannot measure the level of activation on its own. The ordered pair `(L2, L3)` stays primary alongside `D = L2 · (1 − L3)` (canon 3.5, `[R-042]`).

This is activity *in the state*, and by `[R-037]` it is the cell activation (not canon `L2`): which cells are active, and which fire at a reading (Born rule over `E_i`), is decided by the state and its dynamics. The external gate `B diag(α)` is retired ([`l2-l3-activation-and-departure.md`](lenses/l2-l3-activation-and-departure.md) §2).

**Polarity summaries (consistent with `[R-007]`).**
- Angular moments: `m_k = Σ w_i e^{ikθ_i}` with `P_k = |m_k| / Σ w_i`.
  - `P_1` measures directional concentration.
  - `P_2` catches axial structure, such as two opposite lobes that cancel in `m_1`.
- Moduli are rotation-invariant. A signed readout needs a declared orientation `φ`, e.g. `Re(e^{−iφ} m_1)`, because `θ` carries no primitive pole label.
- Maximizing concentration alone is a degenerate objective.

## 8. A declared drawing rule for `S` (`chatgpt:6b03190c`)

Canon `measurement` 2.1 leaves `G` unevaluable until a drawing rule is declared (validity category "Missing input"). One smooth, bounded candidate:

`R_env(θ, h) = D(h) + h · tanh( Σ_i I_i d_i κ_i(θ, h) / η₀ )`,  `G = ½ ∫₀¹ ∫₀^{2π} (R_env² − D²) dθ dh`,

with declared nonnegative smooth kernels `κ_i` and `η₀ > 0`.

- `D ≤ R_env ≤ 1`, so `C ⊆ S`, as canon 2.2 requires.
- `G = 0` at zero intensity.
- `G` depends only on the current configuration (canon 4.5).
- `0 ≤ G ≤ 2π/3 = vol(E)`. This bound belongs to this policy. Canon allows envelopes beyond `r = 1`.

The statistic is nonlinear, so it is a software diagnostic, not the expectation of one fixed observable.
