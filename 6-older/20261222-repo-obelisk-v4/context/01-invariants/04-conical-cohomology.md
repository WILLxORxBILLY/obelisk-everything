# 04 — Geometric Invariants & Cross-Pillar Unification: Conical Order, $\Gamma_0$ & 2-Cell Cohomology

**Status:** Locked Pillar III & Unification (Constructively Kernel-Checked in `leanprover/lean4:v4.36.0` Core — `0` `Classical.choice`)  
**Prev:** [`03-resource-and-traces.md`](03-resource-and-traces.md) | **Next:** [`05-upstream-pointers.md`](05-upstream-pointers.md) | **Next Tier:** [`../02-software-architecture/operational-principles.md`](../02-software-architecture/operational-principles.md)

---

## 1. Conical Two-Setpoint Incidence & Mirror Duality Across $\Gamma_0$

Over any discrete integer scale bound $L > 0$, `CoreInvariants.lean` encodes two-setpoint coordinate pairs $p = (x, y) \in \mathbb{Z}^2$ on $[0, L]^2$ (note: header comments mention $[0, 1]^2$, while the formal predicates use an integer grid $[0, L]$; the two are equivalent by clearing denominators, though no theorem inside `CoreInvariants.lean` formalizes that scaling equivalence):

- **Exterior 1-Cell (`IsExteriorCell L p`):** $0 < x \le y \le L$ (contains `OnGamma0` at $x = y$; strict exterior when $0 < x < y \le L$).
- **Lateral Interface $\Gamma_0$ (`OnGamma0 L p`):** $0 < x = y \le L$.
- **Off-Axis Strict Interior (`IsStrictInterior L p`):** $0 < y < x \le L$. *(Matches `obelisk-v6` `InStrictInterior`, **not** `InInterior` $0 \le y < x$, which includes the $y = 0$ axis; see [`05-upstream-pointers.md`](05-upstream-pointers.md).)*
- **External Reference Apex (`apexPair`):** $A = (0, 0)$ outside $(0, L]^2$.
- **Mirror Setpoint Swap ($\Phi$):** $\mathrm{swapPair}(x, y) := (y, x)$.

*Partition Clarification:* Because `IsExteriorCell` ($0 < x \le y \le L$) **contains** `OnGamma0` ($0 < x = y \le L$), the positive square $(0, L]^2$ partitions into **two** disjoint regions (`IsExteriorCell` and `IsStrictInterior`), or **three** disjoint subsets when separating **strict exterior** ($0 < x < y \le L$), $\Gamma_0$ ($0 < x = y \le L$), and `IsStrictInterior` ($0 < y < x \le L$).

### Kernel-Checked Incidence Theorems
1. **Apex Non-Membership (`apex_in_neither_field`, `[propext, Quot.sound]`):** $\neg\mathrm{IsExteriorCell}(L, A) \wedge \neg\mathrm{OnGamma0}(L, A) \wedge \neg\mathrm{IsStrictInterior}(L, A)$.
   *(Scope note: checks only that `apexPair = (0, 0)` satisfies none of these three predicates; it does **not** establish uniqueness of $A$, since axis points `(x, 0)` for `x > 0` also satisfy none in the integer encoding. Uniqueness on the closed unit cone is cited from `obelisk-v6` `Apex.cone_outside_fields_iff` in [`05-upstream-pointers.md`](05-upstream-pointers.md).)*
2. **Upward Scale Pasting & Exterior 2-Cycle Acyclicity (`exterior_serial_pasting`, `no_nontrivial_exterior_cycle` `[propext, Quot.sound]` — only `no_nontrivial_exterior_cycle` in `#print axioms`):**
   - $(x, k)$ exterior and $(k, y)$ exterior $\implies (x, y)$ exterior.
   - $(x, k)$ exterior and $(k, x)$ exterior $\implies x = k$ (checks 2-cycles; longer cycles follow by transitive `exterior_serial_pasting`).
3. **Mirror Involution Across $\Gamma_0$ (`swapPair_involutive`, `swapPair_fixes_gamma0`, `swapPair_strict_exterior_iff_interior` `[propext]` — only `swapPair_strict_exterior_iff_interior` in `#print axioms`):**
   $\Phi \circ \Phi = \mathrm{id}$, $\Phi$ fixes $\Gamma_0$ pointwise, and $\Phi$ bijects strict exterior cells ($0 < x < y \le L$) onto off-axis strict interior sites ($0 < y < x \le L$).

---

## 2. Discrete 2-Cell Plaquette Cohomology

Let $V$ be any type of 0-cell port vertices and $\alpha : V \times V \to \mathbb{Z}$ (or exact rationals in `core_invariants_verify.py`) a 1-cochain assigning a signed displacement/affinity to each 1-cell step.
- **0-Cell Coboundary ($d^0\phi$):** For a 0-cell potential $\phi : V \to \mathbb{Z}$, $(d^0\phi)(x, y) := \phi(y) - \phi(x)$.
- **Path Sum:** $\mathrm{pathSum}(\alpha, x, [k_1, \dots, k_m], y) := \alpha(x, k_1) + \dots + \alpha(k_m, y)$.
- **Signed 2-Cell Plaquette Curvature (Holonomy):** Comparing two parallel or differently factored pathways $P_1 = (x \to \mathrm{ks}_1 \to y)$ and $P_2 = (x \to \mathrm{ks}_2 \to y)$ sharing outer endpoints $(x, y)$:
  $$\Omega(\alpha; x, \mathrm{ks}_1, \mathrm{ks}_2, y) := \mathrm{pathSum}(\alpha, x, \mathrm{ks}_1, y) - \mathrm{pathSum}(\alpha, x, \mathrm{ks}_2, y).$$

### Kernel-Checked Cohomological Theorems

| Declaration (`CoreInvariants.lean`) | Formal Statement, Verified Scope & Meaning | Axioms |
|---|---|---|
| `d0_gauge_invariant` | Shifting a 0-cell potential by any global constant $\phi \mapsto \phi + c$ leaves $d^0\phi$ identically unchanged. *(No `#print axioms` line; `Int` arithmetic.)* | *(standard)* |
| `pathSum_d0` & **`exact_cochain_zero_holonomy`** | **Exactness ($d^1 \circ d^0 = 0$):** Along any intermediate vertex list $\mathrm{ks}$, $\mathrm{pathSum}(d^0\phi, x, \mathrm{ks}, y) = \phi(y) - \phi(x)$, so $\Omega(d^0\phi; x, \mathrm{ks}_1, \mathrm{ks}_2, y) = 0$ identically for all path lengths. *(Only `exact_cochain_zero_holonomy` in `#print axioms`; `pathSum_d0` has no `#print axioms` line.)* | `[propext, Quot.sound]` |
| **`nonzero_holonomy_forbids_potential`** | **Cohomological Driving:** If $\Omega(\alpha; x, \mathrm{ks}_1, \mathrm{ks}_2, y) \neq 0$ on *any* 2-cell plaquette, then $\neg\exists \phi : V \to \mathbb{Z},\; \alpha = d^0\phi$ (witnessed constructively by `inhabited_nonexact_plaquette`). Non-zero plaquette curvature cannot be gauged away by static port potentials; it indicates structural incompatibility requiring flux or rewrite. | `[propext, Quot.sound]` |
| **`holonomy_pasting_additive`** | **Signed 1-Cocycle Law:** Across three parallel/factored pathways $(\mathrm{ks}_1, \mathrm{ks}_2, \mathrm{ks}_3)$ between $(x, y)$: $$\Omega(\alpha; x, \mathrm{ks}_1, \mathrm{ks}_3, y) = \Omega(\alpha; x, \mathrm{ks}_1, \mathrm{ks}_2, y) + \Omega(\alpha; x, \mathrm{ks}_2, \mathrm{ks}_3, y).$$ *Matched rival catch:* Taking $|\cdot|$ prematurely breaks pasting additivity whenever adjacent defects have opposing signs (e.g., $|5| + |-3| = 8 \neq |2|$). | `[propext, Quot.sound]` |
| **`holonomy_blind_to_exact_shift`** | **$H^0$ Common-Mode Blindness:** Adding *any* exact potential shift $d^0 b$ leaves every 2-cell holonomy $\Omega(\alpha + d^0 b) = \Omega(\alpha)$ unchanged. Internal consistency ($\Omega = 0$) has zero power against common-mode bias shared across paths. | `[propext, Quot.sound]` |
| **`plaquette2x2_zero_marginals_nonzero_charge`** | **$2 \times 2$ Marginal Invisibility:** On a $2 \times 2$ cell block with alternating perturbation $\pm m$ ($m \neq 0$), both radial row totals vanish ($m - m = 0$) and both vertical column totals vanish ($m - m = 0$), while the 2-cell plaquette pairing charge equals $4m \neq 0$. *(Checks this one direction in Lean; general spanning and the `(n - 1)(n - 2)/2` count are cited from `obelisk-v6` `EndpointKernel.lean` and `Plaquette.lean` in [`05-upstream-pointers.md`](05-upstream-pointers.md).)* | `[propext, Quot.sound]` |

---

## 3. Cross-Pillar Unification (Combinatorial $\times$ Logical $\times$ Geometric)

Binding Pillars I, II, and III into a typed object `ConicalExpr L Γ x y` — pairing an exterior cell proof `IsExteriorCell L ⟨x, y⟩` with a stateful Markov-blanket lens `Lens (Γ x) (Γ y)` over a scale-indexed screen family $\Gamma : \mathbb{Z} \to \mathrm{Screen}$ — yields three unifying results:

1. **Conical Scale Pasting of Stateful Lenses (`ConicalExpr.paste`, `[propext]`):**
   Any two exterior expressions $e_1 : \Gamma(x) \leftrightarrows \Gamma(k)$ and $e_2 : \Gamma(k) \leftrightarrows \Gamma(y)$ paste upward into a valid exterior expression $e_2 \circ_l e_1 : \Gamma(x) \leftrightarrows \Gamma(y)$ with factored internal state $S(e_1) \times S(e_2)$ ("two stay two") and closed internal feedback trace $\mathrm{Tr}_{\Gamma(k)}$.
2. **Coordinate Return Pair Lands in Strict Interior (`closed_multiscale_feedback_must_cross_gamma0`, `[propext, Quot.sound]`):**
   For any integer coordinates $(L, x, y)$ with `IsExteriorCell L ⟨x, y⟩` and $x \neq y$ (hence $0 < x < y \le L$), the reversed pair $\langle y, x\rangle$ satisfies $\neg\mathrm{IsExteriorCell}(L, \langle y, x\rangle)$ and `IsStrictInterior L ⟨y, x⟩` — the mirror dual $\Phi\langle x, y\rangle$ across $\Gamma_0$. *(Scope note: the Lean theorem signature takes integer coordinates `(L x y : Int)` only with no `Lens` parameter; interpreting this as a return morphism crossing $\Gamma_0$ is a semantic pairing with `ConicalExpr`.)*
3. **Non-Destructive Lens Plaquette Compilation & $\Gamma_0$ Grounding (`compilePlaquetteAt` & `lens_plaquette_cocycle_and_H0_necessity`, `[propext, Quot.sound]`):**
   For parallel lenses $P_1, P_2 : X \leftrightarrows Y$ observed in an abelian port chart $z : A_Y \to \mathbb{Z}$, `compilePlaquetteAt` returns `PlaquetteOutcome` (`glued P₁ P₂` when $\delta = z(P_1(x)) - z(P_2(x)) = 0$, or `obstructed P₁ P₂ x δ` when $\delta \neq 0$), **retaining both $P_1$ and $P_2$ intact in every branch** (no erasure or judicial dismissal). Signed lens defects obey the 3-path cocycle identity $\delta(P_1, P_3) = \delta(P_1, P_2) + \delta(P_2, P_3)$; when both $P_1$ and $P_2$ share an omitted-physics bias $b \neq 0$ relative to exogenous truth $y_{\mathrm{true}}$, internal compilation sees $\delta(P_1, P_2) = 0$ (`glued`), while exogenous $\Gamma_0$ evaluation exposes $z(P_i(x)) - y_{\mathrm{true}} = b \neq 0$ on both.
