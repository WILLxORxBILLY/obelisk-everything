# Obelisk v4 — Core Invariants Locked Floor Checkpoint

**Date:** December 8, 2026  
**Kernel Source Code (Temporary Exception — A1):** [`verification/CoreInvariants.lean`](verification/CoreInvariants.lean) (`SHA-256: 10a649d786c517067d445f1ac55d9b1a33bcbf49aa7deae2be5c1193ccacf561`)  
**Exact Rational & Rival-Control Engine (Temporary Exception — A1):** [`verification/core_invariants_verify.py`](verification/core_invariants_verify.py) (`SHA-256: 9d86c2d9d14219523c23cd27b21452d06c6b060242e630ad233e8c7c27babebf`)  
**Checksum Manifest:** [`verification/SHA256SUMS`](verification/SHA256SUMS)  
**Upstream Pointers:** [`05-upstream-pointers.md`](05-upstream-pointers.md) (`obelisk-v6` pinned through `2adb782`, zero upstream code imports)  
**Verification Standard:** Pinned `leanprover/lean4:v4.36.0` (`Init` core only — zero Mathlib, zero `import Lean.*`, zero `sorry`, zero `admit`, zero `native_decide`, zero `unsafe`/`extern`, zero custom `axiom`, zero `Classical.choice`). Contains **35 `#print axioms` checked results (31 `theorem`s + 4 `def`-level witnesses) across 45 `theorem` declarations** (plus 9 `def`-level `Iso`/`ConicalExpr` constructions): **11** zero-axiom checks (`[]`), **2** `[propext]`-only checks, and **22** `[propext, Quot.sound]` checks.

> [!IMPORTANT]
> **Scope & Temporary Verification Exception (A1):** This checkpoint locks **only** the mathematical invariants of Obelisk v4 — Combinatorial, Logical, Geometric, and Cross-Pillar Unification. Zero downstream repo, product, or tooling decisions are mixed into this floor. `CoreInvariants.lean` and `core_invariants_verify.py` live inside `context/01-invariants/verification/` as a hash-locked temporary exception to "no operational code in `obelisk-v4`" until the separate pure-code repository exists.
>
> **Active v2 Number-Free Invariants Floor (`verification/number-free/`):** Following the adversarial referee audit of v1 (`CoreInvariants_RefereeWitnesses.lean`, 13 witnesses `W1–W10` + 3 reading gaps `R1–R3`) and break-testing (`NumberFree_BreakTests.lean`), the unified number-free core [`verification/number-free/lean/ObeliskCore_NumberFree.lean`](verification/number-free/lean/ObeliskCore_NumberFree.lean) (`144` theorem declarations; `258` kernel theorem constants across `754` constants, counting compiler-generated lemmas; all kernel-checked on pinned Lean `4.36.0` core `Init` only; `230` axiom-free, `28` `[propext]`-only; `0` `sorry`, `0` `Classical.choice`, `0` `Quot.sound`, zero `Nat`/`Int` before `§8. Readout`) serves as the **active v2 invariants floor** alongside the unmodified pre-cutoff v1 snapshot (`CoreInvariants.lean` + `core_invariants_verify.py`; both files stay, and which one governs on the points where they differ is open — see [`../04-ledger/status-and-open-horizon.md`](../04-ledger/status-and-open-horizon.md) Column A item 8) under [`verification/number-free/`](verification/number-free/SESSION_HANDOFF.md), complete with `VERIFY.sh`, `scripts/audit_tail.lean`, and `SHA256SUMS`. `ObeliskCore_NumberFree.lean` closes `W1–W10` / `R1–R3` on `Cell4 = 𝔹[ℤ₂]` and adds constructive two-way Moore cyclic feedback trace (`Tr_K`, `GuardedOn`, `TracedDiagram`, `two_stay_two_under_trace`, `trace_rewrite_sound`, `markov_blanket_screen_factorization`, `certified_traceK`, `loop_closing_order`, `yanking`, `vanishing_unit`, `superposing`). *(Scope: the last four are stated as `Lens.Iso` values, a state bijection with kernel-checked proof fields, so they are `def`s by necessity and are checked constructions. `yanking` and `vanishing_unit` are explicit constructions; `superposing` and the Bekić isos behind `loop_closing_order` are `Iso.refl`, i.e. definitional equality of the compiled lenses. `two_stay_two_under_trace` holds by `rfl` from the definition of `TracedDiagram.atoms`.)* *(Post-cutoff Tier 3 capsule boundary & runtime suites — `OperadicSymTFT_Tests.lean` and `CapsuleRuntime_Consolidation.lean` — live separately under [`../03-research/verification/`](../03-research/verification/VERIFY.sh) supporting [`../03-research/operadic-symtft-capsule-hypothesis.md`](../03-research/operadic-symtft-capsule-hypothesis.md).)*

---

## Pillar I — Combinatorial Invariants (Two-Sided Screens, Markov-Blanket Lenses & 2D Tiling)

### Exact Primitives
- **0-Cell Boundary Screen (`Screen`):** Two-sided screen $\sigma = (A_\sigma, R_\sigma)$ pairing forward active writes $A_\sigma$ with backward sensory replies $R_\sigma$, equipped with monoidal unit $I = (\mathrm{Unit}, \mathrm{Unit})$, parallel tensor $X \otimes_s Y = (A_X \times A_Y, R_X \times R_Y)$, and bidirectional domain predicates $\mathrm{Dom}(X) = (\mathrm{validA}_X, \mathrm{validR}_X)$.
- **1-Cell Expression (`Lens X Y`):** Stateful Markov-blanket lens with opaque existential internal state space $S$:
  $$\mathrm{act} : S \times A_X \to A_Y, \qquad \mathrm{upd} : S \times A_X \times R_Y \to R_X \times S.$$
- **Trace-Generating Serial Composition (`e₂ ∘ₗ e₁`) & Partial Contraction (`wireK`):**
  - $S(e_2 \circ_l e_1) := S(e_1) \times S(e_2)$ (**factored product state — "two stay two" at the type level**).
  - Internalizing shared screen $K$ automatically closes the bidirectional trace $\mathrm{Tr}_K$: $k^+ = \mathrm{act}_1(s_1, x^+)$ drives $e_2$, and $k^- = (\mathrm{upd}_2(s_2, k^+, y^-)).1$ feeds directly back into $e_1$.
  - General partial contraction $e_2 \circ_K e_1 : X_1 \otimes X_2 \leftrightarrows Y_1 \otimes Y_2$ reduces canonically to $(\mathrm{id}_{Y_1} \otimes_l e_2) \circ_l \mathrm{assocR} \circ_l (e_1 \otimes_l \mathrm{id}_{X_2})$.

### Kernel-Checked Combinatorial Results
| Declaration (`CoreInvariants.lean`) | Statement & Verified Scope | Axiom Footprint |
|---|---|---|
| `Lens.comp_id_left`, `Lens.comp_id_right`, `Lens.comp_assoc` (`def`s), `Lens.braid_involutive` (`def`) | Category & symmetric monoidal braiding laws hold up to explicit state-bijection isomorphism `Lens.Iso` (`comp_assoc` and `braid_involutive` in `#print axioms`). | **None (`[]`)** |
| `Lens.interchange_law` (`def`) | **Timeless 2D Tiling:** $(f_2 \circ_l f_1) \otimes_l (g_2 \circ_l g_1) \simeq (f_2 \otimes_l g_2) \circ_l (f_1 \otimes_l g_1)$. Compiled behavior is invariant to attachment order. | **None (`[]`)** |
| `Lens.two_stay_two_factorization` (`theorem`) | Composite state transitions project losslessly onto each constituent's own `upd` across $K$; internal state spaces never merge or dissolve. | **None (`[]`)** |
| `Lens.preservesScreen_comp`, `Lens.preservesScreen_tensor`, `Lens.preservesScreen_wireK` (`theorem`s) | **Bidirectional Domain Compilation:** Forward active closure *and* backward reply closure + state invariants transport automatically across $\circ_l$, $\otimes_l$, and $\circ_K$ (`preservesScreen_comp` and `preservesScreen_wireK` in `#print axioms`). | **None (`[]`)** |
| `lens_comp_eq_setpointCoupledTick` (`theorem`) | Closing an exterior Moore lens against a sealed interior Moore lens via `Lens.comp` across $\Gamma_0$ is **definitionally equal (`rfl`)** to the local verbatim copy `setpointCoupledTick` of `obelisk-v6` `Obelisk/Readings/SetpointSignal.lean` (`coupledTick`, a `v6` Reading — not the 4-type `ObeliskCore.coupledTick`). | **None (`[]`)** |
| `markov_blanket_screen_factorization` (`theorem`) | **Deterministic Screen-Bisimulation Trajectory Equality:** Any two exterior lenses related by a screen bisimulation $R_{\mathrm{sim}}$ on screen $K$ induce bit-identical interior state trajectories ($a.2 = b.2$) and identical active screen writes for all $n \in \mathbb{N}$, regardless of private internal differences. *(Deterministic trajectory equality, not probabilistic Markov-blanket conditional independence.)* | **None (`[]`)** |

---

## Pillar II — Logical Invariants (Graded Resource Transduction & Trace Classification)

### Exact Primitives
- **Four Canonical Modes Across Protected Sectors (`Resource Q`):** Indexed over sector set $Q$, each state carries $(M, J, C, S : Q \to \mathbb{Z})$ with `NonNeg`:
  - $M(q)$: **Mismatch** (boundary/plaquette potential),
  - $J(q)$: **Flux** (active transition budget),
  - $C(q)$: **Constraint** (locked structural specificity),
  - $S(q)$: **Slack** (dissipated multiplicity / spent degrees of freedom).
- **Total Capacity & Free Capacity:** $\mathcal{H}(q) = M(q) + J(q) + C(q) + S(q)$ and $\mathcal{F}(q) = M(q) + J(q) + C(q) = \mathcal{H}(q) - S(q)$.
- **Admissible Transition (`SectorStep r r' q ext trans`):** $\mathrm{ext} \ge 0$, **First Law** $\mathcal{H}'(q) = \mathcal{H}(q) + \mathrm{ext} + \mathrm{trans}$, **Second Law** $S'(q) \ge S(q)$.

### Kernel-Checked Logical & Dynamical Theorems
| Declaration (`CoreInvariants.lean`) | Statement & Verified Scope | Axiom Footprint |
|---|---|---|
| `Resource.sectorStep_trans`, `Resource.sectorStep_tensor` | Admissible transitions form a symmetric monoidal **resource preorder** ($\succeq$): transitive in sequence, additive over parallel juxtaposition $\otimes$. | `[propext, Quot.sound]` |
| `Resource.constraint_to_slack_admissible` vs `Resource.no_spontaneous_slack_to_constraint` | **Asymmetric Grade:** Relaxing `Constraint → Slack` ($\Delta C = -\delta, \Delta S = +\delta$) is always admissible in isolation; converting `Slack → Constraint` without drawing down $M + J$ or receiving $\mathrm{ext} > 0$ is impossible. *(Only `Resource.no_spontaneous_slack_to_constraint` in `#print axioms`; `Resource.constraint_to_slack_admissible` has no `#print axioms` line.)* | `[propext, Quot.sound]` |
| `Resource.zero_drive_stasis` | **Forward Stasis Direction:** At $M = J = \mathrm{ext} = \mathrm{trans} = 0$, any non-negative step keeping $C' \ge C$ forces stasis ($M' = 0, J' = 0, C' = C, S' = S$). *(Checks this forward implication, not an equivalence.)* | `[propext, Quot.sound]` |
| `Resource.exogenous_necessity_for_constraint_growth` | **Exogenous Boundary Necessity:** Achieving $C_n(q) - C_0(q) > M_0(q) + J_0(q)$ across any finite uncoupled chain ending in a non-negative state requires positive exogenous inflow $\mathrm{ext}_{\mathrm{total}} > 0$. | `[propext, Quot.sound]` |
| `Resource.polycausal_sector_isolation` & `Resource.coupled_transducer_conservation` | **Polycausality Without Scalar Collapse:** Arbitrary surplus $M(q_1) \ge K$ cannot buy $\Delta C(q_2) > 0$ in an uncoupled sector ($\mathrm{trans} = 0$); an explicit conservative transducer ($t_1 + t_2 = 0$) conserves $\mathcal{H}(q_1) + \mathcal{H}(q_2)$, satisfies $\Delta(S_1 + S_2) \ge 0$, and unlocks $\Delta C(q_2) > 0$ (`inhabited_cross_sector_transducer`). | `[propext, Quot.sound]` / **None (`[]`)** |
| `contractive_reaches_attractor` | **Constructive Homeostatic Convergence:** Every contractive trace (`IsContractiveTrace T V`) reaches $V(T^{V(s_0)} s_0) = 0$ in at most $V(s_0)$ ticks (and `contractive_converges_within_bound` keeps $V = 0$ thereafter). | `[propext, Quot.sound]` |
| `coherent_conserves_without_fixpoint` & `trace_regimes_disjoint` | **Coherent Non-Stationary Mode:** Coherent traces preserve $\mathrm{inv}(T^n s_0) = \mathrm{inv}(s_0)$ for all $n$ with zero static fixed point ($T s \neq s$), and Contractive / $V$-Coherent / Divergent regimes are pairwise disjoint on active states ($V(s_0) > 0$). | **None (`[]`)** / `[propext, Quot.sound]` |
| `shreesha_levin_masking_and_unmasking` | **Concrete 2-Lens Toy Witness:** Compares stateless $y = 2x$ against plastic $y = x + s$ adapted at $x_0$: outputs tie at $x_0$ and separate at any $x_1 \neq x_0$. *(A local Lean witness inspired by Shreesha & Levin 2023's computational embryogeny simulation, not a theorem from their paper.)* | `[propext, Quot.sound]` |
| `quantum_babbling_noncommutative_memory` | **Classical 3-State Machine Witness:** Single-step port marginals from `rest` tie across ports and match a memoryless reset interior, while 2-pulse sequential cross-port probes `(p₀ → p₁)` vs `(p₁ → p₀)` separate strictly (`(0, 1) ≠ (0, -1) ≠ (0, 0)`). *(A classical finite state machine, not quantum mechanics.)* | **None (`[]`)** |

---

## Pillar III — Geometric Invariants & Cross-Pillar Unification

```mermaid
flowchart TB
    Apex["External Reference A = (0, 0) — in none of the three predicates (apex_in_neither_field)"]
    Ext["Exterior 1-Cells: 0 < x <= y <= L (includes Gamma_0 at x = y; strict exterior x < y)"]
    Gam["Lateral Interface Gamma_0: 0 < x = y <= L (Fixed by Mirror Swap Phi)"]
    Int["Off-Axis Strict Interior: 0 < y < x <= L (Mirror Dual Phi(x, y) = (y, x) — v6 InStrictInterior)"]

    Apex -. "Outside (0, L]^2" .- Gam
    Ext -->|"Serial pasting (x,k)+(k,y) -> (x,y); acyclic on exterior"| Ext
    Ext <-->|"setpointCoupledTick = Lens.comp across Gamma_0"| Gam
    Gam <-->|"Exogenous grounding & non-commutative probe memory"| Int
```

*Note on Grid & Region Boundaries:* Header comments in `CoreInvariants.lean` describe $[0, 1]^2$, while the formal predicates encode an integer grid $[0, L]$ ($L > 0$); the two are related by clearing denominators, though no theorem inside `CoreInvariants.lean` formalizes that scaling equivalence. Because `IsExteriorCell` ($0 < x \le y \le L$) **contains** `OnGamma0` ($0 < x = y \le L$), the positive square $(0, L]^2$ partitions into **two** disjoint regions (`IsExteriorCell` and `IsStrictInterior`), or three disjoint subsets when separating **strict** exterior ($0 < x < y \le L$), $\Gamma_0$ ($0 < x = y \le L$), and `IsStrictInterior` ($0 < y < x \le L$). `IsStrictInterior` matches `obelisk-v6` `InStrictInterior` (off-axis), **not** `InInterior` ($0 \le y < x$).

### Kernel-Checked Geometric & Cross-Pillar Unification Results
| Declaration (`CoreInvariants.lean`) | Statement & Verified Scope | Axiom Footprint |
|---|---|---|
| `apex_in_neither_field` | Checks only that `apexPair = (0, 0)` satisfies none of `IsExteriorCell`, `OnGamma0`, or `IsStrictInterior`. *(Does not establish uniqueness in Lean; axis points `(x, 0)` for `x > 0` also satisfy none. Uniqueness on the closed unit cone is cited from `obelisk-v6` `Apex.cone_outside_fields_iff` in [`05-upstream-pointers.md`](05-upstream-pointers.md).)* | `[propext, Quot.sound]` |
| `exterior_serial_pasting` & `no_nontrivial_exterior_cycle` | Exterior cells compose transitively $(x, k) + (k, y) \to (x, y)$ and admit no non-trivial exterior **2-cycle** (`IsExteriorCell L ⟨x, k⟩ ∧ IsExteriorCell L ⟨k, x⟩ ⇒ x = k`; longer cycles follow by transitive pasting). *(Only `no_nontrivial_exterior_cycle` in `#print axioms`; `exterior_serial_pasting` has no `#print axioms` line.)* | `[propext, Quot.sound]` |
| `swapPair_involutive`, `swapPair_fixes_gamma0`, `swapPair_strict_exterior_iff_interior` | Mirror swap $\Phi(x,y)=(y,x)$ is involutive, fixes $\Gamma_0$ pointwise, and bijects strict exterior cells ($x < y$) onto off-axis strict interior sites ($y < x$). *(Only `swapPair_strict_exterior_iff_interior` in `#print axioms`; `swapPair_involutive` and `swapPair_fixes_gamma0` have no `#print axioms` lines.)* | `[propext]` *(checked)* |
| `d0_gauge_invariant`, `exact_cochain_zero_holonomy`, `nonzero_holonomy_forbids_potential` | **Discrete 2-Cell Cohomology:** 0-cell potential shifts $\phi \mapsto \phi + c$ leave $d^0\phi$ unchanged; $d^1 \circ d^0 = 0$ on all multi-hop plaquettes; any $\Omega(\square) \neq 0$ forbids *any* static potential $\phi$ ($\neg\exists \phi, \alpha = d^0\phi$). *(Only `exact_cochain_zero_holonomy` and `nonzero_holonomy_forbids_potential` in `#print axioms`; `d0_gauge_invariant` has no `#print axioms` line.)* | `[propext, Quot.sound]` |
| `holonomy_pasting_additive` | **Signed Cocycle Law:** $\Omega(P_1, P_3) = \Omega(P_1, P_2) + \Omega(P_2, P_3)$ across pasted 2-cells (broken if $|\cdot|$ is applied prematurely). | `[propext, Quot.sound]` |
| `holonomy_blind_to_exact_shift` & `plaquette2x2_zero_marginals_nonzero_charge` | $H^1$ holonomy is invariant under arbitrary coboundary shifts $d^0 b$ ($H^0$ common-mode blindness), while a $2 \times 2$ alternating plaquette has zero 1D radial/vertical marginals and non-zero charge $4m$. *(Checks one direction on $2 \times 2$ blocks; general spanning and `(n - 1)(n - 2)/2` count are cited from `obelisk-v6` in [`05-upstream-pointers.md`](05-upstream-pointers.md).)* | `[propext, Quot.sound]` |
| `ConicalExpr.paste` (`def`) & `closed_multiscale_feedback_must_cross_gamma0` (`theorem`) | **Cross-Pillar Unification 1 & 2:** Scale-indexed exterior lenses paste upward; closing any non-trivial two-scale coordinate pair $(x \to y \to x, x \neq y)$ cannot stay in `IsExteriorCell` and lands in `IsStrictInterior L ⟨y, x⟩`. *(Note: `closed_multiscale_feedback_must_cross_gamma0` takes integer coordinates `(L x y : Int)` only with no `Lens` argument; pairing it with `ConicalExpr` is a semantic interpretation.)* | `[propext]` / `[propext, Quot.sound]` |
| `lens_plaquette_cocycle_and_H0_necessity` | **Cross-Pillar Unification 3:** Parallel lens plaquettes `compilePlaquetteAt` preserve both lenses non-destructively (retaining both $P_1, P_2$ intact — no erasure or judicial dismissal), obey the 3-path signed cocycle law, vanish on shared $H^0$ bias, and require exogenous $\Gamma_0$ comparison to expose common-mode error. | `[propext, Quot.sound]` |

---

## Exact-Rational & Rival-Control Verification (`core_invariants_verify.py`)

Runs **9** exact-rational (`Fraction` / `int`, zero `float64`) checks across the 3 pillars (`EXIT = 0`: **7 matched rival-control comparisons + 2 direct/exhaustive checks**). Note that `classify_trace` (`core_invariants_verify.py:185`) is a **Python-only** executable classifier, not a Lean theorem:

1. **Direct 4-Step 2D Interchange Check (`interchange_4step_exact`):** Verifies $(f_2 \circ_l f_1) \otimes_l (g_2 \circ_l g_1)$ matches $(f_2 \otimes_l g_2) \circ_l (f_1 \otimes_l g_1)$ state-for-state across 4 nontrivial Mealy lens inputs.
2. **1-Way Forward-Only Rival vs. Bidirectional `PreservesScreen` (`bidir_closure_catches_backward_escape_missed_by_1way_rival`):** Rival passes a lens with backward reply escape $k^- < 0$; bidirectional `PreservesScreen` catches it.
3. **Unblanketed Off-Screen Leak Rival vs. Screen-Factored `Lens.comp` (`blanket_factorization_25ticks_vs_solenoidal_leak_rival`):** Unblanketed direct coupling diverges on tick 1; `Lens.comp` stays bit-identical across 25 ticks.
4. **Scalar-Collapse Rival vs. Protected-Sector `Resource` (`transduction_laws_and_polycausal_isolation_vs_scalar_rival`):** Scalar sum falsely permits cross-sector constraint growth without a coupling morphism; sector accounting blocks it until a balanced transducer ($t_1 + t_2 = 0$) is wired.
5. **Static Point-Fixpoint Compiler Rival vs. Python `classify_trace` (`trace_regimes_4way_vs_static_fixpoint_rival`):** Rival falsely rejects a conservative period-4 rotation orbit; `classify_trace` returns `COMPILED_COHERENT` while separating `COMPILED_CONTRACTIVE`, `OBSTRUCTED_DIVERGENT`, and `OBSTRUCTED_BOUNDARY`.
6. **Single-Setpoint Evaluator Rival vs. Out-of-Setpoint Probe (`shreesha_levin_unmasking_vs_single_setpoint_rival`):** Rival is fooled by plastic offset masking at $x = 5$; switched probe $x = 9$ unmasks it immediately.
7. **Exhaustive Finite-Grid Cone & Cycle Check (`conical_partition_and_gamma0_cycle_crossing_exhaustive`):** Exhaustively checks `[-1..L+1]^2` (`L = 8`) for apex non-membership, disjoint split into strict exterior / $\Gamma_0$ / strict interior, mirror swap bijection, and non-exterior 2-cycle crossing.
8. **Premature $|\cdot|$ Plaquette Rival vs. Signed Holonomy (`cohomology_d2_zero_and_signed_cocycle_vs_abs_rival`):** Rival breaks pasting additivity (`|5| + |-3| = 8 != |2|`); signed holonomy preserves exact cocycle pasting (`5 + (-3) = 2`).
9. **1D Endpoint-Marginal & `H^0` Consistency Rivals vs. 2-Cell Plaquette & $\Gamma_0$ Anchor (`H0_blindness_and_2x2_plaquette_vs_1D_marginal_rival`):** Verifies `H^0` blindness to a `+100` endpoint shift caught by $\Gamma_0$ path comparison, and verifies a $2 \times 2$ plaquette swap gives `[0, 0]` radial/vertical totals while carrying charge $4m = 28/3 \neq 0$.
