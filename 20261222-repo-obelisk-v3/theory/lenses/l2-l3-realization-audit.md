---
title: L2 / L3 Realization Audit — Activation, Writing and Transfer Contract, Field Departure, and the A Status
status: candidate-model
layer: measurement
sources:
  - canon/measurement.md
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/rulings.jsonl#R-002
  - canon/rulings.jsonl#R-039
  - canon/rulings.jsonl#R-040
  - canon/rulings.jsonl#R-008
  - canon/rulings.jsonl#R-013
  - canon/rulings.jsonl#R-025
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-037
  - theory/measurement-candidates.md
  - theory/lenses/l2-l3-activation-and-departure.md
  - theory/dynamics/apex-reference-extension.md
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - theory/dynamics/noisy-memory-contract.md
  - engine/coherent_bridge/obelisk_system.py
  - engine/coherent_bridge/constitutive_memory.py
  - engine/coherent_bridge/constitutive_mixture.py
  - engine/coherent_bridge/apex_native.py
  - engine/coherent_bridge/apex_engine.py
  - engine/learned_map/constitutive_trainer.py
  - engine/coherent_bridge/test_l2_l3_contract.py
breaks_ceilings: []
---

# L2 / L3 Realization Audit

**Findings first, in plain words.**

1. **A memory write is silent exactly for the activity built from its own vectors.** The memory's default ports are each cell's own footprint, so it is silent when a cell's footprint is dark. The `[R-037]` activation is a cell's share of a split of the field, and those differ when footprints overlap. Measured: a cell with share `0` still drove a write term of `0.0615`.
   - The engine now has an opt-in memory aligned with `[R-037]` (`port_basis="effect"`). It is exactly silent at zero `[R-037]` activation and keeps the declared effect weight that `cell_port()` would normalize away.
   - That alone is not a complete repair. A share-aligned memory is attached to a layout-defined measurement. Adding an overlapping cell, or changing relative cell weights, changes that measurement even though the field is carried exactly.
   - So three things cannot all hold at once: silence follows the current layout's `[R-037]` effects, the memory keeps its relationship across a transfer, and the transfer changes those effects. The engine now refuses such a transfer unless the change is declared and logged.
   - **The effect option is a different constitutive model, not a repaired native one.** Its ports lift to collective Löwdin modes of the whole layout, not to a cell's own two-peaked footprint (`[R-034]` keeps those apart). It is the candidate law whose memory-writing activity agrees with the `[R-037]` activation. Earlier native results (mediated relations, noisy-memory certificates, the Intel follow-up) belong to the native model and do not transfer to it.
   - **Decided (D1):** new configurations claiming `[R-037]` silence use `effect`; historical configurations stay pinned to `native`. Runtime and trainer resolve an undeclared basis the same way.
2. **Zero field depth means no field excitation, not no state.** `Tr(R 𝒟_δ) = 0 ⇔ R = 0`, but the complete state also holds the memory `z`. Two systems with `R = 0`, at `z = +1` and `z = −1`, give opposite readings (`+0.115` vs `−0.087`) after the same native preparation. By canon 4.4 the complete state is whatever later transitions depend on, so `z` is part of it. The field-depth quantity is therefore a **field-departure reading**, not canon `L3` (`[R-042]`); the historical `[R-008]` "no state" wording is superseded (§2.4, D2).
3. **Reference drift is not exterior writing.** The centered force splits exactly into a part that depends only on `z` and the declared reference, and a part driven by the field. Every cell-induced contribution must meet the inactive-cell condition, and the field-driven part does, exactly. The autonomous and reference forces are declared separately and stay visible in the total dynamics. In an empty field the fixed-background memory still drifts (`z: −1 → −0.968`) through its reference alone. The split exposes that drift; it does not remove it, and the algebra alone does not say what physically causes it.
4. **The two departures are different measurements.** Euclidean depth `δ` shrinks in proportion when the state is pulled toward the apex. Apex-angle depth `λ` does not change, and it is unbounded at the axis. Neither replaces the other.
   - Tapering a cell's weight by its departure does **not** make it fade: every port and effect normalizes the weight away. A cell with weight `10⁻⁹` still carries a full unit activation.
5. **Smaller corrections.**
   - Two active cells can have zero pair coactivity; silence runs one way only.
   - A dark cell still *receives* transport from its active partner; only the half sourced by the dark cell vanishes.
   - `A` *supplied* is not `A` *operative*.
   - The apex-native work fixes the added directions as interior-only, with their intensity reported separately.
   - The aggregate mean and second moment of a mixture do not depend on how it is split into components. The componentwise coherent part does: it is a property of the mixture law, not of its moments.

Every counterexample above is an executable check in [`test_l2_l3_contract.py`](../../engine/coherent_bridge/test_l2_l3_contract.py) (23 tests). Status: candidate, not canon (`[R-035]`). Lemmas and identities are hand-proved; nothing is Lean-checked.

## 0. Status of each object

| Object | Status | Where |
|---|---|---|
| `L1`, `L2`, `L3`, `(L2, L3)`, validity categories | Canon 3.1–3.5, 5.2 | `canon/measurement.md` |
| Unactivated cells do not write (`[R-026]`); activation is state-derived, `Tr(R E_i)` (`[R-037]`) | Canon 2.5; ruling | `canon/fields_and_state.md`, `rulings.jsonl` |
| Complete state includes trace; two states may share `Cfg` and differ in trace | Canon 4.3–4.4 | `canon/fields_and_state.md` |
| Native coactivity memory (N1), its centerings | Existing candidates | `mediated-relations…` §3.4, `noisy-memory-contract.md` |
| Apex boundary realization of `A`, with interior-only added directions | Adopted engine realization (`[R-038]`); identification with canon `A` stays a candidate reading | `apex-reference-extension.md`, `engine/coherent_bridge/README_apex.md` |
| Port-basis contract, transfer guard, force split, `δ`/`λ` field departures, scoping of `[R-008]` | **New here** | this note; `constitutive_memory.py`; `test_l2_l3_contract.py` |

**Notation.**
- **Field operator.** `𝐑 = F R F†`, so the field is `x = F m`.
- **Parseval vector.** `v_e = Π e_e`, with effect `E_e = v_e v_e†`. Its declared effect weight is `Tr E_e = Π_ee`, which equals `1` when `G` has full rank. Its field is the Löwdin mode `ψ_e`, which depends on the whole layout and on the relative cell weights.
- **Native port.** `b_e = S e_e/|S e_e|`. Its field is `φ_e/‖φ_e‖`, which depends on neither other cells nor any weight.
- **Activities.** `[R-037]` activation is `I_e = v_e†Rv_e`; native intensity is `n_e = b_e†Rb_e`.

**Lemma S.** For `R ⪰ 0`: `u†Ru = 0 ⇔ Ru = 0`.
*Proof.* `u†Ru = ‖R^{1/2}u‖²`. ∎

So any term built from `Ru` or `u†m` vanishes when the activity `u†Ru` does, and only for that `u`. By Cauchy–Schwarz, `|u_e†Ru_f| ≤ √(a_e a_f)`. A zero activity forces a zero coactivity. **The converse is false.** With `m_e = 1`, `m_f = i`, both cells are active and `Re(u_e†Ru_f) = 0` (`test_two_active_cells_can_have_zero_coactivity`). `[R-026]` is a necessary condition on writes, not a promise that an active cell writes.

## 1. Activation, writing and transfer (point 1)

### 1.1 What each stored `z` belongs to

`z_p` is attached to three field-level objects, all built from one declared pair of vectors `(u_e, u_f)`:
- **its gate:** the activities `a_e = u_e†Ru_e` and `a_f = u_f†Ru_f`;
- **its learning statistic:** the coactivity `q_p = Re(u_e†Ru_f)`;
- **its transport:** `T_p = u_e u_f† + u_f u_e†`, which enters `K(z) = k₀Π − Σ g(z_p)T_p`.

`port_basis` declares the vectors:

| `port_basis` | `u_e` | Gate `a_e` | Depends on |
|---|---|---|---|
| `"native"` (default) | `b_e` | footprint intensity `n_e` | the place only |
| `"effect"` (new) | `v_e = Π e_e`, unnormalized | exactly `Tr(R E_e)`, `[R-037]` | the whole layout and relative weights |

Why the effect vector is unnormalized:
- `cell_port()` returns `v_e/|v_e|`. Its activity is `I_e/Π_ee`. On a layout with a duplicated place (`Π_00 = ½`) that is twice the `[R-037]` value (`test_effect_ports_keep_the_declared_effect_weight`). Silence would survive, but the gate magnitude and `T_p` would be rescaled.
- The stability margin uses `‖T_p‖ ≤ |u_e||u_f| + |γ_p|`. This equals `1 + |γ|` for unit ports.
- The dual probe and clamp use the same `u`.

**Dark receiving direction.** `T_p m = u_e(u_f†m) + u_f(u_e†m)`. If `a_e = 0`, then `u_e†m = 0` and `Ru_e = 0`, so:
- the `z` write is exactly `0`;
- the half sourced by `e` vanishes;
- but `T_p m = u_e(u_f†m) ≠ 0`: the active cell `f` transports amplitude into `e`'s direction (`test_dark_receiving_direction_still_receives_transport`).

`[R-026]` is not breached: the work is done by the active cell, through the relation. The earlier version of this note wrongly said the whole field term vanishes.

### 1.2 Representation-only transfer versus a change of measurement

`refine_cells` and `adapt` carry the field exactly by `T = F_new†WF_old`, so `𝐑 ↦ P_new𝐑P_new`, with no loss when the old span sits inside the new one. That is a statement about the field. For a memory, what must survive is operator data: `E_e = u_e u_e†`, `E_f = u_f u_f†` and `T_p = u_e u_f† + u_f u_e†`. The engine's guard uses the conservative sufficient criterion `T u_e^old = u_e^new` and `T u_f^old = u_f^new`: the carried vectors equal the new layout's ports for the same places. Then the gate, the statistic and the transport are preserved exactly, and `z` keeps its meaning. The criterion is a chosen convention, not a characterization: a common phase `e^{iφ}` on both vectors changes them but leaves all three operators unchanged. (Independent phases do not: they change `T_p`.)

| Transfer (field fully retained) | native | effect |
|---|---|---|
| Permutation of cells, same weights | representation-only | representation-only |
| Add an overlapping cell | representation-only (mismatch `2·10⁻¹⁵`, `q` `1.440 → 1.440`) | **changes the measurement** (mismatch `0.159`, `q` on the carried field `1.440 → 1.420`) |
| Change relative declared weights | representation-only | **changes the measurement** |
| `refine_cells` without `new_weights` | — | replaces non-uniform declared weights by uniform ones: **changes the measurement** |

Native ports pass because `φ_e/‖φ_e‖` lies in the new span and is independent of weights. Effect ports fail because the Löwdin modes of the kept cells change.

**Precise incompatibility (effect basis).** Write the three requirements as:
- **(i)** the gate is the current layout's `[R-037]` effects;
- **(ii)** `z` keeps its relationship across the transfer;
- **(iii)** the transfer changes the effect vector of `e` or `f`.

(i) and (ii) require `T u^old = u^new`, which (iii) negates. So no memory satisfies all three. The two ways out each give up one:
- keep the carried vectors, which gives up (i): the gate is then an old-layout effect, not the current `[R-037]` activation;
- re-attach to the new effects, which gives up (ii): `z` keeps its value but now couples a different relationship.

**Engine behaviour** (`ConstitutiveMemorySystem._check_relationship_transfer`):
- Every transfer records `last_transfer_relationship` (per-pair mismatch, coactivity before and after, `representation_only`).
- A non-representation transfer **raises**, unless the caller declares `reattach_label=…` or an explicit `pair_map`.
- A declared change keeps `z`, logs the mismatch in `target.reattachments`, and the log is carried on later transfers. A declaration means "we knowingly changed the relationship"; it does not make the transfer representation-only.
- The native default never trips the guard for kept places. Existing `pair_map` remappings to other places are now logged instead of silent.

Regression: `RelationshipTransfer` (four tests) and `ActivationWriteAlignment` (five tests).

### 1.3 One declared model everywhere (D1, decided)

The native memory is place-stable but gated by footprint intensity, so it is not `[R-026]`-compliant under the `[R-037]` definition when footprints overlap (`test_native_memory_writes_from_an_r037_inactive_cell`). The effect memory is compliant but layout-relative, and it learns a different relationship (collective frame modes, not native footprints). Both stay named, distinct models.

Decision: use `effect` for new configurations that claim `[R-037]` silence, and pin historical ones to `native`. The basis is one declared model setting everywhere it runs:
- `ConstitutiveMemorySystem(port_basis=None)` resolves to `effect` when an apex reference is declared (`[R-038]`), else `native`.
- `ConstitutiveTrainerConfig.port_basis` defaults to `None` and resolves by the same rule (`ConstitutivePortTrainer.port_basis`). Pair geometry, reference coactivity, the stability bound, engine replay and the equilibrium checks all use that one value. A runtime-only default would otherwise fit the native law and replay the effect law.
- The Intel follow-up (`lab/intel_port_forecast/followup_constitutive.py`) is pinned to `port_basis="native"`; its results belong to the native model.
- Regression: `OneDeclaredModelEverywhere` (runtime and trainer resolve alike; fit and engine replay agree to `10⁻¹⁰` under the undeclared default and under the native pin).

## 2. Departure and `[R-008]` (points 2 and 4)

### 2.1 Exact identities

Let `σ = r + h − 1`, `ψ` the polar angle from the apex (`tan ψ = r/(1 − h)`), and `q ∈ I°`. Write `Φ(q)` as a cell `(a', b') = (1 − r, h)`. Then:
- `d(Φq) = δ(q) := 1 − h − r`;
- `Δs(Φq) = λ(q) := log((1 − h)/r) = −log tan ψ`;
- for a cell, `Δs = log tan ψ_P = log(1 + d/D_a)`;
- under the contraction `T_c`: `δ(T_c q) = c·δ(q)` and `λ(T_c q) = λ(q)`.

All are checked pointwise on the quadrature (`test_mirror_and_scaling_identities`). The candidate names `L3_δ`, `L3_λ` below are labels for field-departure readings, not a claim that either is `L3` (§2.4).

### 2.2 Two distinct candidate measurements

| | `L3_δ = Tr(R 𝒟_δ)` | `L3_λ = Tr(R 𝒟_λ)` |
|---|---|---|
| Weight | Euclidean depth below `Γ` (Φ-mirror of `d`) | log apex angle (Φ-mirror of `Δs`) |
| Range of weight | `(0, 1]` | `(0, ∞)` |
| Operator | bounded, `‖𝒟_δ‖ ≤ 1`, all of `L²` | unbounded at the axis; finite on every bounded field (`λ` integrable) |
| Under `T_c` | degree 1: scales by `c` | degree 0: invariant |
| `A`-mode as `α → −∞` (Ritz, `N = 14`) | `≈ 0.1/|α| → 0` | `→ 0.643` (cap average of `−log tan ψ`) |

Here `𝒟_f = F† diag(w_q f) F`. These are two different measurements of the same state. A family of nonzero states with `⟨δ⟩ → 0`, like the `A`-mode as `α → −∞`, does not contradict the exact-zero condition: every member has positive depth. The earlier recommendation to switch from `δ` to `λ` when `A` is installed is withdrawn: that would change what `L3` means at a boundary chosen by the reader, not by the state. Which one canon's "departure from the cone surface boundary" names is a decision (D3).

**Shared properties.**
- **Linear in `R`**, so mixtures aggregate exactly.
- **Independent of cell weights.**
- **Exactly invariant under a field-retaining refinement** (`10⁻¹²`). The cell-frame `Σ d_i I_i` moves by more than `10⁻³` on the same field (`test_field_depth_is_layout_invariant_and_cell_frame_departure_is_not`).
- **Positive on every span** (`min eig > 0.1` on the fixture).

### 2.3 What the field-depth theorem says, scoped

**Theorem.** On any represented span, including the apex-enriched one (`ĝ ∈ L²`), `f > 0` a.e. on `I` gives `Tr(R 𝒟_f) ≥ λ_min(𝒟_f) Tr R`. Hence `Tr(R 𝒟_f) = 0 ⇔ R = 0`.

This is **absence of field excitation.** It holds because `Γ` is a null set: a field confined to the boundary has zero norm.

### 2.4 It is not absence of the complete state

The complete state of the memory engine is `X = (m, P_cl; z)`. Take `R = 0` with `z = +1` and with `z = −1`: both have `L3_δ = L3_λ = 0`. After the same native preparation (dual probe `ε = 0.5`, evolve `0.7`), the readings are `+0.115` and `−0.087` (`test_zero_field_depth_does_not_mean_no_complete_state`). These are different complete states, both at zero field departure.

Canon 4.4 defines the complete state as whatever subsequent transitions depend on, with trace as one of its parts. `z` changes later responses, so it belongs to the complete state. Calling it trace classifies it within that state; it does not remove it. Hence:
- `Tr(R 𝒟_f) = 0` is a zero condition for **field excitation only**. It cannot establish that the complete state has disappeared; that fits `[R-042]` retiring `[R-008]`'s "no state" wording as `L3`'s definition (D2).
- No functional of `R` alone can do better: it takes the same value at `(R, z) = (0, +1)` and `(0, −1)`, which are distinct complete states.
- `z` changes the response operator `K(z)` while the expressed field is empty. Canon `L3` now names loss of active coherent organization (`[R-042]`), form open; whether a future realization should see retained `z` remains an open form choice, not a claim that field depth is `L3`.
- That does not license adding an arbitrary positive `z` term just to force a zero condition on a field-departure reading.

### 2.5 Continuity in `d`: tapers that normalization cancels

The smooth family keeps a full unit profile as `d → 0⁺`. A unit state sits at mean cell departure `< 2·10⁻⁹`, while its field depth stays at the width floor `≈ 0.09` (`test_smooth_family_has_full_states_at_vanishing_departure`).

The earlier suggestion, a cell weight proportional to `d`, **does not fade the cell**:
- `G_ee = w_e‖φ_e‖²`, but the native port `S e_e/|S e_e|` and the Parseval split both divide `w_e` out;
- a state is prepared at its own `η`;
- with `w = 1`, `d = 10⁻³` or `10⁻⁹`, the single-cell activation and port intensity are both exactly `1` (`test_a_weight_taper_is_cancelled_by_normalization`).

`N3`'s "norm → 0 like `d`" does not reach the engine either, because profiles are unit-normalized before the weights apply. Continuous fading needs a factor in an object that is **not** renormalized, for example:
- an unnormalized effect or port weight, so that `Σ_e I_e < η` and the remainder is accounted for;
- a `d`-dependent coupling into the dynamics.

Both change what activation means, so neither is picked here (D6).

## 3. Reference drift versus exterior writing (point 3)

For every centering:

`ż = F_auto(z) + F_field(z, R)`
- `F_auto = −U′(z) − g′(z) q_ref(z) = −V_auto′(z)`
- `F_field = g′(z) q(R)`

| centering | `q_ref(z)` | `V_auto` |
|---|---|---|
| `none` | `0` | `U` |
| `fixed_background` | `q(R_bg)` | `U + g(z) q(R_bg)` (from `−½Tr[R_bg K(z)]`, constant dropped) |
| `stationary_noise` | `q_bg(z)` | `U + Ψ(z)` |

`ConstitutiveMemorySystem.force_decomposition` and `autonomous_potential` expose the split.

Three separate checks replace the old blanket T3:

1. **Field-induced silence (`[R-026]`).** `F_field = 0` whenever an endpoint's activity is zero, for every centering. `F_auto` is independent of `R` to `10⁻¹³`, and the parts sum to the total to `10⁻¹²` (`test_split_is_exact_and_only_the_field_part_sees_activity`).
2. **The autonomous part is a declared gradient.** `F_auto = −dV_auto/dz`, matched by finite difference to `10⁻⁶`. It is the memory relaxing in its declared landscape, not a cell writing.
3. **Empty-field retention, as a declared property** (`test_empty_field_retention_is_a_declared_property_of_the_centering`):

| centering | `F_auto(−1)` | `F_auto(+1)` | At its declared reference field |
|---|---|---|---|
| `none` | `0` | `0` | (empty field) `0` |
| `fixed_background` (fixture `R_bg`) | `+0.0601` | `+0.0601` | — |
| `stationary_noise` (`q = 0.3`) | `−0.0041` | `−0.0523` | `F(±1, C_∞(±1)) = 0` to `10⁻¹⁰` |

The stationary reference declares a noise-filled field, so an empty field is outside its declaration. The fixed reference is a deliberate bias (`noisy-memory-contract.md` §2.3).

The empty-field drift `−1 → −0.968` has `F_field = 0` at every step (`test_empty_field_drift_is_reference_not_writing`). It is reference drift. Opt-in centering stays available.

## 4. `A`, interior-only modes, mixtures (point 5)

**`A` status, kept in four separate steps** (apex note §3):

Since `[R-038]`, `A` is installed in `ObeliskSystem` itself through `reference=ApexReference(...)`; `reference=None` is the legacy cell span. `ObeliskSystem.a_status()` reports the four stages separately.

| Step | `ObeliskSystem(reference=None)` (legacy) | `ObeliskSystem(reference=ApexReference(finite α))` |
|---|---|---|
| 1. `A` supplied | yes (axiom label) | yes (label + declared `apex_alpha` with provenance) |
| 2. Apex realization selected | no (`H¹` form, `α = ∞`) | yes |
| 3. Installed in the running dynamics | no (`friedrichs_cell_span_compression`) | yes (`finite_apex_alpha`), through memory, mixtures, trainer and transfers |
| 4. State's readings of the installed channel | — | state readings only (`E|q|²`, non-cell intensity); no verdict |

**Legacy systems.** The axiom label reaches no computation (`test_axiom_string_reaches_no_computation`), so `A` is supplied but not installed.
- Canon 3.1 now defines `L1` (`[R-040]`): `1` when `A` fixes the condition at the apex that defines the system's states, `0` otherwise, and `L1 = 0` means no state.
- The model requires a fixed `A`. Every run has a fixed `A` and every run reads `L1 = 1`. The apex condition in force is a declared `apex_alpha`, or the legacy cell span's `α = ∞`. `L1 = 0` is the conceptual case of no reference at all and never occurs in a run.
- `readout()["L1"]` reports `1` with the apex condition in force as its basis; `a_status()` reports the stages separately.
- An earlier revision of this note reported the legacy cell span as `L1 = 0` because `A` did not "fix" its default `α = ∞`. The model requires a fixed `A`, not any particular one, so that distinction is withdrawn.

**Interior-only modes.** `apex_native` fixes the convention: the added directions (regular modes, `ĝ`) have no exterior partner, and the exterior-to-interior map is unchanged.
- Cell intensities use the engine's Parseval effects on the cell block. The added directions' intensity is reported separately as `non_cell_intensity`, and the ledger `Σ_i I_i + η_⊥ = η` closes to `10⁻¹⁵`.
- So `L2` on the enriched space is `(η, I, η_⊥)`. Cell probabilities `I_i/η` do not sum to `1`, and `η_⊥/η` is a "no cell" outcome, never renormalized away.
- At full angular resolution, `52–62%` of the intensity is non-cell by `t = 0.4`.
- With `reference=ApexReference(...)`, `ObeliskSystem.activation()` reports `non_cell_intensity` and `non_cell_fraction` beside the cell intensities. A legacy system has no added directions, so its `η_⊥ = 0` holds by construction, not by measurement.
- Constitutive memory now runs on the enriched support (`test_apex_engine.py`); its damping on the interior-only directions is `k_perp`. The undeclared memory basis there is `effect` (§1.3).
- For a reading of how much of the state sits in the apex bound state, `N_A = ⟨e_A, R e_A⟩`, the cell–cell cross terms pair two cells. Cross terms with interior-only directions involve no second cell and are reported separately. Canon no longer asks `L2` to read this (`[R-039]`).

**Aggregate versus componentwise.** For `R_agg = Σ_k w_k R_k`:
- The aggregate mean `m̄` and aggregate covariance are moments of the mixture law, so they are decomposition-free. The split `R_agg = m̄m̄† + C_agg` is therefore well-defined.
- The componentwise coherent part `Σ_k w_k|v†m_k|² = |v†m̄|² + v†C_btw v` depends on the mixture law beyond its first two moments.
- Example: branches `m` and `−m` at weight `½` have the same `m̄ = 0` and the same `R` as one phase-averaged state, yet a componentwise coherent part `> 0.5` against an aggregate part of `0` (`test_componentwise_coherence_is_not_a_function_of_the_moments`).
- A phase-referenced reading sees `m̄`; the componentwise split shows only in the law's non-Gaussian structure.
- The common `z` uses `R_agg`. It writes only through components in which both endpoints are co-active: split branches give coactivity `< 10⁻¹⁴` while both aggregate activities are `> 0.3`.

## 5. Decisions for Will (plain words first; my pick first)

- **D1 (decided).** New configurations claiming `[R-037]` silence use `effect`; historical ones stay `native`. Both remain named, distinct constitutive models (§1.3).
- **D2 (settled for `L3`'s role by `[R-042]`).** Canon `L3` is loss of active coherent organization (stasis, disorder, spatial fragmentation), form open—not surface departure. `[R-008]`'s *"if that departure is zero there is no state"* is superseded as `L3`'s definition; geometric `d = a - b` stays in `geometry` 3.6. Field-depth readings `L3_δ` / `L3_λ` remain **field-departure candidates** under their own names: they still do not erase retained memory `z`, and no memory term is added just to force a zero condition.
- **D3. Which depth is "departure": straight-line depth below the surface (`δ`), or angle as seen from the apex (`λ`)?** Report both until you rule.
  - *Pick:* `δ`, the literal mirror of canon `d`.
- **D4. Should a near-surface cell fade continuously?** Only an unnormalized weight can do it, and that changes activation's accounting. No pick; this needs your intent.
- **D5 (decided, `[R-039]`–`[R-041]`, forms closed `[R-046]`).** Canon 3.3 reads: `L2(X) = Q_used(X) / Q_capacity` with `Q_used = η = Tr(R)` and `Q_capacity = Q⋆ > 0` declared with the system; `0` at rest, `1` at full capacity, undefined when `L1 = 0`, Underspecified without declared `Q⋆`. The phrase "existential engagement with `A` across co-actors" is gone. Per-cell amounts `I_i` remain activity, not `L2`. Rival occupancy candidate `L2_occ` (`measurement-candidates.md` §1a) is not adopted.

## 6. The resulting contract and the claims it supports

**Activation / write / transfer contract.**

1. **Activation** is `I_e = Tr(R E_e)` on the cell block (`[R-037]`), with the declared effect weight `Π_ee`. Interior-only intensity `η_⊥` is reported beside it and never renormalized in.
2. **Writing.** Every write term is built from the same vectors that define its gate. Then `a_e = 0 ⇒` the field-induced write is exactly `0` (Lemma S). It does not imply that an active cell writes, nor that transport into a dark direction vanishes.
3. **Memory ownership.** `z_p` belongs to the field-level triple (gate, coactivity, transport) of its declared `(u_e, u_f)`. `port_basis` declares which.
4. **Transfer.** The engine treats a transfer as representation-only for `z_p` when `T u = u^new` for both endpoints (a sufficient convention; the invariant data are `E_e`, `E_f`, `T_p`). Otherwise it is a change of measurement: refused unless declared, and logged when declared. Field retention alone does not make a transfer representation-only for the memory.
5. **Force split.** `F = F_auto + F_field`. Every cell-induced contribution meets the inactive-cell condition; `F_field` does, exactly. Autonomous and reference forces are declared separately and stay visible in the total, where they can still weaken, erase or switch a retained relationship. Empty-field retention is a declared property of `F_auto`.
6. **One model per run.** `port_basis` is a single declared setting, resolved identically by runtime and trainer and recorded in saved state.

**Claims supported** (each backed by a check in `test_l2_l3_contract.py`):
- exact zero-activation silence of the effect-basis write, including the effect weight;
- exact preservation of native relationships under adding cells and reweighting, and of both bases under permutation;
- refusal, or a logged declaration, whenever an effect relationship would change;
- `Tr(R 𝒟_f) = 0 ⇔ R = 0` (field excitation), and its failure to detect retained memory;
- the same resolved basis for fit and replay in runtime and trainer;
- exact force decomposition and the per-centering empty-field drift;
- layout invariance of field depth;
- normalization cancelling a weight taper;
- the aggregate-versus-componentwise distinction.

**Not claimed.**
- That either field-departure reading is canon `L3` (`[R-042]` opens the form; `L3_mpc` is the motion/purity/connectivity candidate in [`measurement-candidates.md`](../measurement-candidates.md) §2a).
- That the native memory's results (retention, noise certificates, Intel) carry over to the effect law.
- Any reading that ties `L2` to `A`; canon 3.3 no longer asks for one (`[R-039]`, `[R-040]`).
- A preference between `δ` and `λ`.
- Any task advantage. No benchmark was run.
