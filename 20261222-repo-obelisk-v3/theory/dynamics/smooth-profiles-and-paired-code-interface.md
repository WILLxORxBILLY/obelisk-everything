---
title: Smooth Two-Anchor Native Profiles, Wide-Span Cells, and the Paired-Code Interface (Readout, Instruments, Moving Frames, Field Transfer)
status: candidate-model
layer: dynamics
sources:
  - chatgpt:6b03190c (shared session; obelisk_formalization_bundle with OBELISK_SPEC.md and PATCH_PLAN.md)
  - canon/rulings.jsonl#R-008
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-027
  - canon/rulings.jsonl#R-034
  - engine/coherent_bridge/smooth_profiles.py
  - engine/coherent_bridge/code_interface.py
  - engine/learned_map/relation_cells.py
breaks_ceilings:
  - unpaired-time-drift
---

# Smooth Two-Anchor Native Profiles, Wide-Span Cells, and the Paired-Code Interface

**Plain words.** Two pieces arrive from `chatgpt:6b03190c`.

1. **Cells that reach far now build.** A second native profile family is defined in Cartesian coordinates, so it stays smooth through the centerline. Cells whose two setpoints are far apart in scale (wide-span cells) now get profiles. The [lobe family](native-cell-profiles.md) has to reject them. Near the apex these are almost the whole exterior.
2. **Applications can act on the paired state without breaking it.** Four operations are now explicit:
   - a valid cell readout;
   - conditional updates (instruments) that keep the interior–exterior pairing exactly;
   - a transport term that keeps the pairing while the cells' coupling `B` changes;
   - a field transfer between two compiled models that records what it loses.

None of this touches canon. The parts of the bundle that would have rewritten founder rulings are listed in §7 and were not adopted.

**Proof status.**

| Item | Support |
|---|---|
| §1 peak rule for the smooth family | Hand proof (below) plus floating-point checks. Not Lean-checked |
| §3 apex behaviour | Numerical only (engine quadrature), synthetic layouts |
| §4 readout effects: `v v† ⪰ 0`, `Tr(ρ v v†) = ⟨v, ρ v⟩ ≥ 0`, `Σ E_i = I` from a Parseval frame, `Σ_i Π e_i e_i† Π = Π`, `Σ Tr(ρ E_i) = Tr ρ` | **Lean-checked** ([`TransportAndInstruments.lean`](../../lean/Mathlib/ObeliskMathlib/TransportAndInstruments.lean) §4) plus checks to `1e-12` |
| §4 interior frame vectors `ψ_i = Q Π e_i` (`F^{+1/2} = Q S⁺ Q†`) | Hand proof plus checks. Not Lean-checked |
| §4 instrument lift `W M W†`, `Tr(W X W†) = Tr X`, conditional state `W 𝓘(ρ) W† / p` decodes to `𝓘(ρ)/p`, stays in the code exactly and has trace 1; channel lift `W₂ E(W₁† Ω W₁) W₂†` | **Lean-checked** (same file, §2). Full rank is `W†W = I` (`isometry_sandwich`, `trace_conj_isometry`, `post_decode`). The partial isometry `W†W = Π` decodes to `Π X Π` and keeps `Tr(W X W†) = Tr(X Π)` (`support_sandwich`, `trace_conj_support`, `codeProj_idem_support`). Checks to `1e-12` |
| §4 equal effects, different later predictions | Numerical example only |
| §5 `C_Q` Hermitian, `C_Q Q = i Q′`, `K W = W H + i W′`, `K` Hermitian | **Lean-checked** (same file, §1) as pointwise algebra, given `Q†Q = I` and `Q′†Q + Q†Q′ = 0` |
| §5 `Q′` from the Sylvester equation; RK4 run (`6e-12` with `C_Q`, `0.46` without) | Numerical only. The product rule and the path derivative are not formalized |
| §6 `I − T†T ⪰ 0`; `Tr(TρT†) + Tr((I − T†T)ρ) = Tr ρ`; erasure `≥ 0` for `ρ ⪰ 0`; self-transfer erases nothing | **Lean-checked** (same file, §5). Isometric bases are `transfer_contraction`. Rank-deficient partial isometries `F†F = Π`, `F Π = F` are `transfer_contraction_on_support`: the defect is `Π − T†T`, which is what the engine checks. Quadrature weights are not in the Lean statement; the engine applies it as `F ↦ diag(√w) F`. Retention numbers (98.9%) are numerical |
| §9 classical channel: `√T_ij \|i⟩⟨j\|` is a complete Kraus family when `T ≥ 0` is column-stochastic, and maps `diag(p)` to `diag(Tp)` | **Lean-checked** (same file, §4). That it removes the unneeded coherences is hand-checked only |
| §9 swap transport `√J` and the compact-synthesis remark | Hand-checked only |
| η/2 split of an unnormalized paired state `R = η ρ` ([`measurement-candidates.md`](../measurement-candidates.md) §7): each sector has trace `η Tr ρ / 2`, total `η Tr ρ` | **Lean-checked** (same file, §3) for `Q†Q = I` |

The Lean file has 54 theorems, 0 `sorry`, and uses only the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The count is the column-0 `theorem` declarations in that file. It was 50 at `cc8dfad`. `transfer_contraction_on_support` and the three partial-isometry lemmas (`support_sandwich`, `trace_conj_support`, `codeProj_idem_support`) are the four added since. All numerical checks are in [`test_smooth_profiles.py`](../../engine/coherent_bridge/test_smooth_profiles.py), [`test_code_interface.py`](../../engine/coherent_bridge/test_code_interface.py) and [`test_relation_cells.py`](../../engine/learned_map/test_relation_cells.py). None of this is canon.

**Provenance.** The bundle's own code was not run here. It was blocked by the session's permission check, so its recorded numbers are its own. Everything below was re-derived and re-implemented from the spec's formulas in this repo's bridge conventions. The bundle's three input snapshots are byte-identical to current `canon/`. It did not see `theory/`, `engine/` or `lean/`, which is why it re-derives W, K, `K_H` and the 45° sector identity, all already Lean-checked here.

## 1. The smooth family ([`smooth_profiles.py`](../../engine/coherent_bridge/smooth_profiles.py))

Take a cell with setpoint heights `a ≥ b`, departure `d = a − b`, and `δ = d/√2`. At the setpoint midpoint `M ∈ Γ`, use the orthonormal frame `e_t = (−cos θ, −sin θ, 1)/√2` (along the generator, toward the apex), `e_n = (−cos θ, −sin θ, −1)/√2` (inward) and `e_y` (azimuthal). With local coordinates `t, n, y`:

`V_P = (t² − δ²)² / (w_t²(w_t² + 4δ²)) + n²/w_n² + y²/w_y²`,  `w_n² = w_n0² + (κδ)²`,  `φ_P = e^{−V_P/2} / ‖·‖`.

- **Peaks.** `P_r = M + δ e_t` and `P_v = M − δ e_t`. Every term of `V_P` is `≥ 0`, and all three vanish only at `t = ±δ, n = y = 0`. So `P_r` and `P_v` are the only global maxima, with equal heights. This is the `[R-034]` peak rule.
- **Partner.** `Φ(P) = M + δ e_n` sets the inward width through `κδ`. It is not a peak.
- **Regularity.** The profile is smooth on `ℝ³` and continuous on the closed cone with finite stiffness, as canon 2.10.3 requires. There is no angular factor that could tear at `r = 0`.
- **`d = 0` ([R-008]).** Silent by default, as in the lobe family: zero column, outside `supp(G)`. `coalesced_policy="merged"` keeps the bundle's alternative, a single smooth peak at `P`, as a declared non-default choice.
- **Model choices (not canon).** The widths (`w_t = 0.16`, `w_y = 0.18`, `w_n0 = 0.12`, `κ = 0.7`, the bundle's run values), equal peak heights, and Gaussian-type tails.

Quadrature is genuine cone volume: `dV = D² u dD du dθ` with `r = D u`. It uses Gauss–Legendre in `D` and `u` and a periodic rule in `θ`. Its weights sum to `π/3`, and G and A converge under refinement.

## 2. What it fixes: wide-span cells

A cell's **scale span** is `log(D_b/D_a) = s(a) − s(b) = −log J_3D` (canon 4.1 and 5.1). The lobe family needs `D_b ≤ 2 D_a`, a span of at most `log 2`. That excludes:
- 97% of the exterior slice at `h = 0.9`, and 99.97% at `h = 0.99`;
- half of `E` by volume. The buildable half has volume exactly `π/3 = vol(C)`.

The smooth family has no such bound. Two of the bundle's three height pairs, (0.68, 0.34) and (0.88, 0.59), are wide-span; that is 8 of its 12 test cells. So is its compiler's worked example (levels 0.2 and 0.8, `D_b = 0.8 > 0.4`). All of them build.

## 3. Near A: angle washes out, span survives

Fixed widths set a physical length, so this family is not self-similar under the apex contraction `T_c`. The lobe family is: its `G` is identical at every scale and `A` scales as `1/c²`, both checked to `1e-12`.

- **Angle.** Contract a 4-cell angular ring at `(0.42, 0.12)` toward A by `c = 1, ½, ¼, 0.1`. The condition number of G goes 1.01 → 1.65 → 14.7 → 253. Cells that differ only in angle become hard to tell apart near A.
- **Span.** At `a = 0.95`, a 4-angle ring with narrow span (`b = 0.9`, span 0.69) has condition number 262. Wide-span rings (`b = 0.05, 0.35, 0.65`; spans 2.94, 2.56, 1.95) have 9.5, 4.6 and 9.3.
- **All 16 together.** G has one dominant eigenvalue (9.67), the lobe every cell shares near the apex. It has 14 more modes between 0.15 and 1.3, and one small residual (0.011) from the narrow-span group.

Reading. Near A, every cell shares one common mode at the apex. What tells cells apart is where their deep setpoints land, i.e. their scale span. This holds on a family that can actually build those cells. It depends on the declared widths and is shown on synthetic layouts only.

**Open: height as complexity.** In `chatgpt:6b03190c` Will proposed that moving up toward A tracks complexity, because more of each slice is exterior. The slice share `2h − h²` is real (canon `E`; [`symmetry-and-geometry.md`](../lenses/symmetry-and-geometry.md) §2). It does not reach anything the bridge uses:
- the volume-preserving cylinder twin reshuffles heights and keeps `G` identical (theorem N2);
- the lobe family is exactly self-similar under `T_c`.

A formal reading that does reach the construction is **scale span**:
- it is `T_c`-invariant;
- it is bounded above by `s(h) = −log(1 − h)`, so the widest spans exist only near A;
- it carries the distinctions near A above;
- it agrees with `[R-022]`, since in the [setpoint ledger](../lenses/setpoint-coherence-ledger.md) wide-span cells lose up to one bit of coherence.

The alternative, from the bundle, is a declared placement rule that puts compositionally broader relations higher. That is a modeling choice, not something the geometry supplies. Neither reading has been ruled on.

**No valid test yet.** The first attempt does not count: it invoked only native-cell `G`/`L` matrices, without A, the two fields, the paired bridge or `[R-025]` feedback (Will, 2026-11-22). For the record only: in [`lab/_invalid/oscillator_network_benchmark/`](../../lab/_invalid/oscillator_network_benchmark/README.md) (INVALID), placement is learned against the task with the tiers hidden. On a network where tier and frequency are decoupled, the learned span does not track hub rank (Spearman −0.04 to −0.12), and its relation to frequency flips sign with the amount of data. With the search budget matched, a model with no geometry also beats every Obelisk arm in 30 of 30 runs. Stiffness `L` beats overlap `√G` under the same placement search (24 of 30 runs). That is consistent with geometry entering only through the metric, but the effect is too small to carry the cone. The simulator is close to a diagonal-frequency model, so this bounds the claim for that kind of domain; it does not settle it in general.

## 4. Readout and instruments ([`code_interface.py`](../../engine/coherent_bridge/code_interface.py))

The repo's conventions are compact state `a ∈ supp(G)`, field `x = Q a`, and `W = (Q; Π)/√2`.

- **The whitened amplitudes already are a valid readout.**
  - The interior frame vectors `ψ_i = F^{+1/2} φ_i` (`F = BB†`) satisfy `ψ_i = Q Π e_i`. So `|⟨ψ_i, x⟩|² = |a_i|²`, and the effects `E_i = Π e_i e_iᵀ Π` sum to `Π_cell`.
  - Raw native returns `B†x = S a` are not a readout: `Σ|(Sa)_i|² = a†Ga ≠ 1` in general.
  - *Proof.* `F^{+1/2} = Q S⁺ Q†` on `im Q`, and `B e_i = Q S e_i`, so `ψ_i = Q S⁺ S e_i = Q Π e_i`. ∎
- **Instruments keep the pairing.**
  - For Kraus operators `M_{y,k}` with `Σ M†M = I` on `supp(G)`, outcome `y` has probability `p_y = Tr 𝓘_y(ρ)`. The conditional joint state is `W 𝓘_y(ρ) W† / p_y`, reached by the lifted operators `W M W†`.
  - It lies in the paired code exactly. On paired states it agrees with the commutant rule `QuQ† ⊕ u` ([`coherent-polar-bridge.md`](coherent-polar-bridge.md) §7). A zero-likelihood outcome is a model mismatch, not a `0/0`.
- **The update rule must be declared.** Two instruments with the same effects (`|0⟩⟨0|`, `|1⟩⟨1|` on `|+⟩`) both give first probabilities ½, ½. The next `|+⟩` readout then gives ½ under the collapse-to-outcome update and 1 under `M_y = |+⟩⟨y|`. "Read, then feed back" is incomplete until that update rule is stated.
- **Phase reference.** Adding a vector to a density matrix is ambiguous (`z` and `−z` give the same `ρ`). The [reciprocal observer](reciprocal-observer.md) writes to the amplitude `a` itself, so its additive correction is well defined. The ambiguity arises only for an implementation that stores `ρ` alone.

## 5. Moving frame: keeping the pairing while `B` changes

If `B(u) = Q(u) S(u)` moves at full rank, then `Q` moves too. Define

`C_Q = i Q′Q† − i Q Q′† − i Q (Q†Q′) Q†`  and  `K = [[Q J Q† + C_Q, B], [B†, J]]`,  `J = H − S`.

Then `C_Q` is Hermitian, `C_Q Q = i Q′`, and `K W = W H + i W′`. So `iΨ′ = KΨ` keeps `Ψ = W a` exactly while `i a′ = H a`.

*Proof.*
- Hermitian and `C_Q Q = iQ′`: `Q†Q = I` gives `Q′†Q = −Q†Q′`, from which both follow.
- `K W = W H + i W′`:
  - Top block: `QJ + iQ′ + QS = QH + iQ′`.
  - Bottom block: `B†Q + J = S + J = H`. ∎

`Q′` comes from the polar derivative without singular-vector labels. Solve `S Ω + Ω S = F − F†` with `F = Q†B′`, then `Q′ = QΩ + (I − QQ†) B′ S⁻¹`.

On a 7×4 path `B(u) = B₀ + u B₁`, integrating with RK4 matches the paired target to `6e-12` with `C_Q` and misses by `0.46` without it. This is the explicit fix for the `unpaired-time-drift` ceiling ([`DEAD_ENDS.md`](../DEAD_ENDS.md)) when the coupling itself adapts. A rank change cannot be carried this way; use §6.

## 6. Field transfer with an erasure record

For two compiled profile sets on one quadrature, the field bases are `F = X S⁺`. Their columns are `Q e_j`, sampled at the quadrature points.

- **Transfer.** `T = F_newᵀ diag(w) F_old` is a contraction, `Π_old − T†T ⪰ 0`. The retained state is `T ρ T†`.
- **Loss is recorded.** The missing trace goes to an explicit erasure entry instead of being normalized away. Widening every tangent width from 0.16 to 0.20 on a 6-cell model retains 98.9% and records 1.1% lost. The same model transferred to itself retains 100%.

The alternative policy is to keep the named logical coordinates while their fields change. That is also legitimate, but it is a different policy and must be declared.

## 7. What was not adopted, and why

The bundle's `PATCH_PLAN.md` (not copied into the repo) proposed canon amendments. With no canon edits in this fold-in, these stay out:

- **Rewriting `[R-008]`** ("zero departure means the readout vanishes, not that there is no state"). Its counterexample comes from its own width floors. The lobe family meets `[R-008]` exactly (theorem N3), and the smooth family is silenced at `d = 0` by default.
- ~~Redefining "unactivated" as "zero amplitude right now".~~ **Reversed by `[R-037]`.** The objection was that free evolution moves amplitude into such a cell, which would then write. Under the quantum path that is the cell becoming activated, not a defect. Activation is `I_i = Tr(R E_i)`, and the external gate `B diag(α)` is retired ([`l2-l3-activation-and-departure.md`](../lenses/l2-l3-activation-and-departure.md) §2).
- **Replacing canon 1.1–1.2, rewording 4.1, the "closure is the unit cylinder" sentence, and the renames** (`s_geo`, `u`, `S_env`, `g_env`, `G_B`, `Σ`).

**Open for a founder ruling.** Canon `fields_and_state` 1.2 writes `dμ/dλ` with `μ` on configuration space and `λ` spatial. The bundle's push-forward repair is mathematically right: average a configuration-dependent spatial measure `ξ_X` over `μ` first, then take its density. The notation collisions (`s` for both scale and evolution step; `S` and `G` for both region/gap and Gram objects) are also real. Neither is changed here.

## 8. Relations to cells ([`relation_cells.py`](../../engine/learned_map/relation_cells.py))

A relation between two ontology levels becomes the cell `a = max`, `b = min`, `P = (1 − b, θ, a)`, so its two setpoints sit at its two levels. Most relations reaching from near A to deep levels are wide-span (§2).

The module guards four things:
- the relation's direction, which sorting would lose;
- profile collisions between distinct relations;
- the absent-reference case (no A);
- `d = 0`, which gives a coalesced cell.

Per `[R-027]` it does **not** choose the levels. Those come from the learned placement map fit on training folds; hand-set coordinates are the registered `hand-tuned-domain-coords` dead end.

## 9. Three smaller facts from the bundle (hand-checked; the channel's Kraus identities also Lean-checked)

- **The swap's `L²` transport needs `√J`, and it does not preserve stiffness.**
  - The norm-preserving map carried by `Φ` is `(U_Φ f)(P) = √((1 − h)/r) · f(Φ(P))`, with `J_3D = (1 − h)/r` (canon 5.1).
  - It is a different object from the profile polar `Q`.
  - It need not keep finite gradient energy. `f ≡ 1` on the interior maps to `g = √((1 − h)/r)` on `E`, with `|∂_h g|² r = 1/(4(1 − h))`. Its integral over `E` is `∫₀¹ 2π h / (4(1 − h)) dh`, which diverges logarithmically at the apex.
  - Geometric bijection, norm preservation and finite-energy transport each need their own proof.
- **More cells need not add stable resolution.**
  - A continuum of unit-norm profiles over a finite exterior measure gives a Hilbert–Schmidt, hence compact, synthesis operator.
  - If its rank is infinite, its singular values go to zero. So a retained subspace with a declared cutoff is required, and adding cells can add redundancy instead of capacity.
  - The smooth family's angular collapse near A (§3) is a concrete instance.
- **Ordinary stochastic transitions fit as a channel.** A bare unitary read in one fixed basis gives only doubly stochastic transitions `|U_ij|²`. Any column-stochastic `T` is the channel with Kraus operators `√T_ij |i⟩⟨j|`. On diagonal states it applies `T` exactly, and it removes the coherences it does not need. Completeness `Σ_{i,j} M_ij† M_ij = I` and `diag(p) ↦ diag(Tp)` are Lean-checked (`stochKraus_complete`, `stochKraus_diagonal` in [`TransportAndInstruments.lean`](../../lean/Mathlib/ObeliskMathlib/TransportAndInstruments.lean)). This is the classical limit an application can fall back to.
