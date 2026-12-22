# 03 — Logical Invariants: Graded Resource Transduction, Trace Regimes & Probe Witnesses

**Status:** Locked Pillar II (Constructively Kernel-Checked in `leanprover/lean4:v4.36.0` Core — `0` `Classical.choice`)  
**Prev:** [`02-combinatorial-lenses.md`](02-combinatorial-lenses.md) | **Next:** [`04-conical-cohomology.md`](04-conical-cohomology.md) | **Pointers:** [`05-upstream-pointers.md`](05-upstream-pointers.md)

---

## 1. Resource-Theoretic Preorder Over Protected Sectors

In physics, kinetic, potential, structural (bond), and thermal energy are not four disconnected scoreboards because they convert into one another across couplings subject to conservation and directional irreversibility.

Modeling polycausality as an uncoupled Cartesian product $\prod_c V_c$ misses inter-modal conversion; collapsing it into a single scalar $\mathbb{R}$ destroys polycausality. In `CoreInvariants.lean`, Pillar II formalizes this accounting via a **resource-theoretic preorder over protected sectors $Q$** (loosely analogous to energy conservation and irreversibility, and aligned with the monoidal convertibility-preorder tradition of Lieb–Yngvason 1999 and Coecke–Fritz–Spekkens 2016). *(Scope note: neither gauge invariance nor sector superselection is formalized on `Resource Q` in `CoreInvariants.lean`; discrete coboundary gauge invariance lives in Pillar III on 1-cochains.)*

### 1.1 The Four Canonical Modes (`Resource Q`)
Every sector $q \in Q$ carries an exact integer state quad $(M(q), J(q), C(q), S(q))$ (with exact `Fraction` rationals in `core_invariants_verify.py`) and non-negativity invariant `NonNeg` ($M, J, C, S \ge 0$):

| Physical Analog | Abstract Combinatorial Mode | Role on the Cell Complex |
|---|---|---|
| **Potential** | **Mismatch ($M$)** | Unresolved boundary difference ($d^0\phi$) or non-closing 2-cell plaquette defect ($\Omega \neq 0$) available to drive transitions. |
| **Kinetic** | **Flux ($J$)** | Active transition/evaluation budget currently traversing morphisms. |
| **Structural (Bond)** | **Constraint ($C$)** | Locked structural specificity — reduction of free degrees of freedom via domain narrowing, invariant satisfaction, or compiled wiring. |
| **Thermodynamic (Heat)** | **Slack ($S$)** | Remaining indeterminacy / multiplicity or irreversibly spent degrees of freedom (including burned exogenous probes). |

Define two linear functionals per sector $q \in Q$:
- **Total Sector Capacity:** $\mathcal{H}(r, q) := M(q) + J(q) + C(q) + S(q)$.
- **Structured / Free Capacity:** $\mathcal{F}(r, q) := M(q) + J(q) + C(q) = \mathcal{H}(r, q) - S(q)$.

### 1.2 Admissible Transitions (`SectorStep r r' q ext trans`)
A transition $r \to r'$ in sector $q$ with exogenous boundary inflow $\mathrm{ext} \in \mathbb{Z}$ across $\Gamma_0$ and cross-sector transducer transfer $\mathrm{trans} \in \mathbb{Z}$ (`trans = 0` when uncoupled) satisfies:
1. **Non-Negative Exogenous Inflow:** $\mathrm{ext} \ge 0$.
2. **First Law (Accounting Closure):** $\mathcal{H}(r', q) = \mathcal{H}(r, q) + \mathrm{ext} + \mathrm{trans}$.
3. **Second Law (Asymmetric Grade):** $S'(q) \ge S(q)$ (equivalently, in a closed uncoupled step $\mathrm{ext} = \mathrm{trans} = 0$, structured capacity never increases: $\mathcal{F}(r', q) \le \mathcal{F}(r, q)$).

---

## 2. Kernel-Checked Resource-Transduction Theorems

| Declaration (`CoreInvariants.lean`) | Formal Statement, Verified Scope & Consequence | Axioms |
|---|---|---|
| `sectorStep_trans`, `sectorStep_tensor` | Sequential transitions compose with additive inflows $(\mathrm{ext}_1 + \mathrm{ext}_2, \mathrm{trans}_1 + \mathrm{trans}_2)$ and transitive slack growth; parallel transitions add cleanly over componentwise resource sum $r_1 + r_2$ ($\otimes$). Admissible steps form a symmetric monoidal **resource preorder** ($\succeq$). | `[propext, Quot.sound]` |
| `constraint_to_slack_admissible` | **Free Relaxation:** For any $\delta \ge 0$, dropping $C'(q) = C(q) - \delta$ into $S'(q) = S(q) + \delta$ is admissible in isolation ($\mathrm{ext} = \mathrm{trans} = 0$). *(No `#print axioms` line; uses `Int` arithmetic.)* | *(standard)* |
| **`constraint_growth_bound`** & **`no_spontaneous_slack_to_constraint`** | In any uncoupled step ($\mathrm{trans} = 0$): $$C'(q) - C(q) \le \mathrm{ext} - \big((M'(q) - M(q)) + (J'(q) - J(q))\big).$$ In a closed step ($\mathrm{ext} = 0$) where neither Mismatch nor Flux is drawn down ($M' \ge M \wedge J' \ge J$), $C'(q) \le C(q)$ strictly: **`Slack` cannot convert spontaneously into `Constraint`**. | `[propext, Quot.sound]` |
| **`zero_drive_stasis`** | **Forward Stasis Direction:** When $M(q) = 0$, $J(q) = 0$, and $\mathrm{ext} = \mathrm{trans} = 0$, any non-negative transition preserving existing structure ($C'(q) \ge C(q)$) forces stasis: $M'(q) = 0 \wedge J'(q) = 0 \wedge C'(q) = C(q) \wedge S'(q) = S(q)$. *(Checks this forward implication, not an equivalence.)* | `[propext, Quot.sound]` |
| **`exogenous_necessity_for_constraint_growth`** | **Exogenous $\Gamma_0$ Boundary Necessity:** Across any finite chain of uncoupled transitions $r_0 \to \dots \to r_n$ ending in a valid non-negative state $r_n$, achieving cumulative structural growth $C_n(q) - C_0(q) > M_0(q) + J_0(q)$ implies strictly positive cumulative exogenous inflow: $\mathrm{ext}_{\mathrm{total}} > 0$. | `[propext, Quot.sound]` |
| **`polycausal_sector_isolation`** | **Why Polycausality Does Not Collapse to a Scalar:** Let $q_1 \neq q_2$ with $q_2$ uncoupled ($\mathrm{trans}(q_2) = 0$). Even if $M(q_1) \ge K$ for arbitrarily large $K$, whenever $M(q_2) = J(q_2) = \mathrm{ext}(q_2) = 0$ and $r'$ is non-negative, $C'(q_2) \le C(q_2)$. Surplus in one sector cannot buy structure in an uncoupled sector. | `[propext, Quot.sound]` |
| **`coupled_transducer_conservation`** & `inhabited_cross_sector_transducer` | When an explicit 1-cell transducer couples $q_1 \leftrightarrow q_2$ conservatively ($t_1 + t_2 = 0$, $\mathrm{ext}_1 = \mathrm{ext}_2 = 0$), joint capacity $\mathcal{H}(q_1) + \mathcal{H}(q_2)$ is strictly conserved, joint slack $S(q_1) + S(q_2)$ is non-decreasing, and drawing down $M(q_1)$ *can* fund strict growth $C'(q_2) > C(q_2)$ (constructive witness: $M_1 : 10 \to 4$ funding $C_2 : 0 \to 5$ + $S_2 : 0 \to 1$). | `[propext, Quot.sound]` / **None (`[]`)** |

---

## 3. Trace Regimes & Concrete Boundary-Probe Witnesses

When two stateful lenses compose across an internalized screen $K$ (or an expression couples across $\Gamma_0$ to an interior lens), holding outer inputs fixed induces an autonomous step map $T : \mathrm{St} \to \mathrm{St}$ on the factored product state $\mathrm{St} = S_1 \times S_2$.

### 3.1 Classical 3-State Boundary-Probe Witness (`quantum_babbling_noncommutative_memory`)
Motivated by the question of whether two observers without a calibrated shared reference frame across $K$ (Fields & Marcianò 2019, *Quantum Reports* 1(2):252–259, `arXiv:1911.09331` — Theorem 1 re-identification, Theorem 2 identification operators) can still detect hidden interior state order from boundary probes:
- **Theorem (`quantum_babbling_noncommutative_memory`, `0` axioms):** Constructs an explicit **classical 3-state finite machine** (`BabblePort ∈ {p0, p1}`, `HiddenMode ∈ {rest, primed0, primed1}`) vs. a memoryless reset interior such that:
  1. Single-step replies from `rest` tie identically across both ports (`0 = 0`) and match memoryless output (`0`),
  2. Sequential two-pulse cross-port probing is strictly non-commutative: $\mathrm{twoPulseReply}(p_0, p_1) = (0, 1) \neq (0, -1) = \mathrm{twoPulseReply}(p_1, p_0)$, and
  3. Separates stateful interior memory from memoryless response $(0, 0)$ without reading private interior state.
  *(Scope note: despite the historical theorem name, this Lean witness is a classical 3-state finite machine, not quantum mechanics.)*

### 3.2 Closed-Trace Regimes (Lean) & `classify_trace` (Python Only)
Equip $\mathrm{St}$ with a natural-number mismatch functional $V : \mathrm{St} \to \mathbb{N}$ ($V(s) = 0$ marking the zero-mismatch attractor) and an invariant observable $\mathrm{inv} : \mathrm{St} \to W$. `CoreInvariants.lean` defines three disjoint regimes over `T : St → St`, while the executable multi-branch classifier **`classify_trace`** (`core_invariants_verify.py:185`) lives **in Python only (not in Lean)**:

1. **Contractive / Homeostatic (`IsContractiveTrace T V`):**
   $(\forall s,\; V(s) = 0 \implies V(T(s)) = 0) \;\wedge\; (\forall s,\; V(s) > 0 \implies V(T(s)) < V(s))$.
   - **Theorem (`contractive_reaches_attractor`, `[propext, Quot.sound]`):** Reaches $V(T^{V(s_0)}(s_0)) = 0$ in at most $V(s_0)$ ticks (and `contractive_converges_within_bound` locks $V = 0$ thereafter). *(Informally labeled "Levin TOTE" in the Lean docstring; homeostatic competency loops appear in Levin's TAME `arXiv:2201.10346`, while "TOTE" is Miller, Galanter & Pribram's term.)*
2. **Coherent / Conservative (`IsCoherentTrace T inv`):**
   $(\forall s,\; \mathrm{inv}(T(s)) = \mathrm{inv}(s)) \;\wedge\; (\forall s,\; T(s) \neq s)$.
   - **Theorem (`coherent_conserves_without_fixpoint`, `0` axioms):** Preserves $\mathrm{inv}(T^n(s_0)) = \mathrm{inv}(s_0)$ for all $n \in \mathbb{N}$ while having **zero static fixed points** ($T(T^n(s_0)) \neq T^n(s_0)$). Shows why naive static point-fixpoint compilation ($T(s) = s$) falsely rejects conservative non-stationary orbits such as Poincaré-recurrent quantum zero-sum dynamics (Jain, Piliouras & Sim 2022, `arXiv:2211.01681`; `inhabited_coherent_trace` constructs an explicit witness over $\mathbb{Z}$).
3. **Divergent (`IsDivergentTrace T V`):**
   $\forall s,\; V(s) < V(T(s))$.
   - **Theorem (`divergent_unbounded_growth`):** Mismatch grows without bound: $V(T^n(s_0)) \ge V(s_0) + n$.
   - **Theorem (`trace_regimes_disjoint`, `[propext, Quot.sound]`):** On any active initial state $V(s_0) > 0$, Contractive, $V$-Coherent, and Divergent trace regimes are pairwise mutually exclusive.

### 3.3 Concrete 2-Lens Competency-Masking Witness (`shreesha_levin_masking_and_unmasking`)
Shreesha & Levin (2023, *Entropy* 25(1):131, `doi:10.3390/e25010131`) report in a computational artificial-embryogeny simulation that cellular competency can mask underlying genomic defects from selection; out-of-setpoint unmasking is our extrapolation tested via concrete rational and Lean witnesses:
- **Theorem (`shreesha_levin_masking_and_unmasking`, `[propext, Quot.sound]`):** Compares stateless linear lens `trueLinearLens` ($y = 2x$) against plastic offset lens `maskedPlasticLens` ($y = x + s$, updating $s \mapsto y_{\mathrm{target}} - x$). After one plastic update at familiar probe $x_0$, both match identically at $x_0$ ($x_0 + s^* = 2x_0$), while any switched exogenous probe $x_1 \neq x_0$ applied prior to re-equilibration yields $x_1 + s^* \neq 2x_1$, exposing the structural difference deterministically. *(Scope note: this is a concrete 2-lens toy witness in Lean, not a theorem from Shreesha & Levin 2023.)*
