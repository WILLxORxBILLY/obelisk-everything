# 02 — Combinatorial Invariants: Two-Sided Screens, Markov-Blanket Lenses & 2D Tiling

**Status:** Locked Pillar I (Constructively Kernel-Checked in `leanprover/lean4:v4.36.0` Core — `0` Axioms Required)  
**Prev:** [`01-first-principles.md`](01-first-principles.md) | **Next:** [`03-resource-and-traces.md`](03-resource-and-traces.md) | **Pointers:** [`05-upstream-pointers.md`](05-upstream-pointers.md)

---

## 1. Why One-Way Maps Fail and Stateful Lenses Resolve the Trace Fork

If expressions are modeled as static one-way maps $f : X \to Y$, feedback requires drawing arbitrary outer back-edges $Y \to X$. Arbitrary cyclic graphs fail on two mathematical fronts:
1. **Markov-blanket breakdown on raw sparse/cyclic couplings:** Sparse coupling alone does not in general yield a Markov blanket in weakly coupled linear stochastic systems with non-reversible solenoidal flows ($Q \neq 0$) (Aguilera et al., `arXiv:2105.11203` / *Physics of Life Reviews* 2022), and distinct Markov-blanket definitions in that literature are non-equivalent (Biehl, Pollock & Kanai 2021, `doi:10.3390/e23030293`). On self-replicating Gray–Scott reaction-diffusion spots, conditioning on uncompiled boundary flux raises interior–exterior conditional mutual information by $+73\%$ ($0.075 \to 0.130\text{ nats}$) via a statistical collider effect, whereas a 1-radius field band screens (§3.5, Pearson 2026, `arXiv:2610.27235`).
2. **Spaghetti cross-scale coupling vs. DAG sterility:** Banning cycles altogether eliminates homeostatic regulation loops (as in Levin's TAME framework, `arXiv:2201.10346`) and recurrent quantum-game dynamics, whereas unguarded outer coupling blurs system boundaries: in quantum active inference (`arXiv:2112.15242`, Fields, Friston, Glazebrook & Levin 2021), §2.3 ties distinct system identities to **weak interaction coupling** ($H_{AB}$ weak relative to $H_A, H_B$ over short times), while §4.3 notes that an isolated pair $|AB\rangle$ is asymptotically driven to entanglement under the FEP (which Result 3, §5.2, relates asymptotically to the Principle of Unitarity).

Upgrading 0-cells to **two-sided boundary screens** $(A, R)$ and 1-cells to **stateful bidirectional lenses** (related in structure to Bayesian/optical lenses and the coupled setpoint signal law in `Obelisk/Readings/SetpointSignal.lean`) avoids the dichotomy in our combinatorial model: **outer structural assembly is hierarchical nesting across screens, while every feedback trace $\mathrm{Tr}_K$ is generated across an internalized screen $K$.**

---

## 2. Exact Combinatorial Definitions (`CoreInvariants.lean`)

### 2.1 Two-Sided 0-Cell Screens (`Screen`)
A boundary screen $X$ is an explicit register pair
$$X = (A_X,\; R_X)$$
where $A_X$ is the type of **forward active / outgoing writes** and $R_X$ is the type of **backward sensory / incoming replies**.

- **Monoidal Unit ($I$):** $I = (\mathrm{Unit}, \mathrm{Unit})$.
- **Parallel Tensor ($X \otimes_s Y$):** $X \otimes_s Y = (A_X \times A_Y,\; R_X \times R_Y)$.
- **Bidirectional Screen Admissibility (`Screen.Dom`):** $\mathrm{Dom}(X) = (\mathrm{validA}_X : A_X \to \mathrm{Prop},\; \mathrm{validR}_X : R_X \to \mathrm{Prop})$, with product domain $\mathrm{Dom}(X \otimes_s Y)$ requiring componentwise validity in both directions.

### 2.2 Stateful 1-Cell Expressions (`Lens X Y`)
An expression $e : X \leftrightarrows Y$ is a stateful Markov-blanket lens carrying an existentially encapsulated internal configuration space $S(e)$ and two total boundary maps:
$$\mathrm{act}_e : S(e) \times A_X \to A_Y, \qquad \mathrm{upd}_e : S(e) \times A_X \times R_Y \to R_X \times S(e).$$

Nothing external to $e$ has syntactic or operational access to $S(e)$.

### 2.3 Primitive Combinators & Derived Partial Contraction
1. **Identity (`Lens.id X`):** $S = \mathrm{Unit}$, $\mathrm{act}((), x) = x$, $\mathrm{upd}((), x, r) = (r, ())$.
2. **Symmetric Braiding (`Lens.braid X Y`):** Stateless swap $X \otimes_s Y \leftrightarrows Y \otimes_s X$; **Associator (`Lens.assocR X Y Z`):** stateless re-grouping $(X \otimes_s Y) \otimes_s Z \leftrightarrows X \otimes_s (Y \otimes_s Z)$.
3. **Trace-Generating Serial Composition ($e_2 \circ_l e_1 : X \leftrightarrows Y$ for $e_1 : X \leftrightarrows K$, $e_2 : K \leftrightarrows Y$):**
   - **Internal state space:** $S(e_2 \circ_l e_1) := S(e_1) \times S(e_2)$ (**factored Cartesian product — "two stay two" at the type level**).
   - **Forward pass:** $\mathrm{act}_{(e_2 \circ_l e_1)}((s_1, s_2), x^+) := \mathrm{act}_{e_2}(s_2,\; \mathrm{act}_{e_1}(s_1, x^+))$.
   - **Backward trace pass ($\mathrm{Tr}_K$):**
     $$k^+ = \mathrm{act}_{e_1}(s_1, x^+), \qquad (k^-, s_2') = \mathrm{upd}_{e_2}(s_2, k^+, y^-), \qquad (x^-, s_1') = \mathrm{upd}_{e_1}(s_1, x^+, k^-)$$
     returning $\big(x^-,\; (s_1', s_2')\big)$.
4. **Parallel Juxtaposition ($e_1 \otimes_l e_2 : X_1 \otimes_s X_2 \leftrightarrows Y_1 \otimes_s Y_2$):**
   - $S(e_1 \otimes_l e_2) := S(e_1) \times S(e_2)$, acting and updating independently on each component.
5. **General Partial Contraction ($e_2 \circ_K e_1$, `Lens.wireK`):**
   For $e_1 : X_1 \leftrightarrows Y_1 \otimes_s K$ and $e_2 : K \otimes_s X_2 \leftrightarrows Y_2$, wiring along $K$ while leaving $Y_1$ and $X_2$ open is derived canonically as:
   $$e_2 \circ_K e_1 := (\mathrm{id}_{Y_1} \otimes_l e_2) \circ_l \mathrm{assocR}_{Y_1, K, X_2} \circ_l (e_1 \otimes_l \mathrm{id}_{X_2}) : X_1 \otimes_s X_2 \leftrightarrows Y_1 \otimes_s Y_2.$$

### 2.4 Behavioral State-Isomorphism (`Lens.Iso`)
Two lenses $e_1, e_2 : X \leftrightarrows Y$ are isomorphic ($e_1 \simeq_l e_2$) when there exists an explicit bijection $\mu : S(e_1) \leftrightarrow S(e_2)$ (`leftInv`, `rightInv`) intertwining $\mathrm{act}$ and both components of $\mathrm{upd}$ at every state and boundary input. `Iso` is an equivalence relation (`Iso.refl`, `Iso.symm`, `Iso.trans`).

---

## 3. Kernel-Checked Combinatorial Results

Every declaration in this pillar succeeds purely by definitional reduction and structural induction — **depending on `0` axioms (`[]`) in the `leanprover/lean4:v4.36.0` kernel**.

| Declaration (`CoreInvariants.lean`) | Formal Statement, Verified Scope & Architectural Meaning | Axioms |
|---|---|---|
| `comp_id_right`, `comp_id_left`, `comp_assoc`, `braid_involutive` (`def`s) | $e \circ_l \mathrm{id}_X \simeq_l e$, $\mathrm{id}_Y \circ_l e \simeq_l e$, $(e_3 \circ_l e_2) \circ_l e_1 \simeq_l e_3 \circ_l (e_2 \circ_l e_1)$, and $\mathrm{braid}_{Y,X} \circ_l \mathrm{braid}_{X,Y} \simeq_l \mathrm{id}_{X \otimes_s Y}$ (`comp_assoc` and `braid_involutive` are in `#print axioms`). | **None (`[]`)** |
| **`interchange_law`** (`def`) | **Timeless 2D Tiling:** $(f_2 \circ_l f_1) \otimes_l (g_2 \circ_l g_1) \simeq_l (f_2 \otimes_l g_2) \circ_l (f_1 \otimes_l g_1)$ under $\mu((s_{f1}, s_{f2}), (s_{g1}, s_{g2})) = ((s_{f1}, s_{g1}), (s_{f2}, s_{g2}))$. Compiled behavior depends on wiring topology rather than chronological attachment order. | **None (`[]`)** |
| **`two_stay_two_factorization`** (`theorem`) | In $(e_2 \circ_l e_1).\mathrm{upd}((s_1, s_2), x^+, y^-)$, the updated composite state projects losslessly to $\big((e_1.\mathrm{upd}\, s_1\, x^+\, k^-).2,\; (e_2.\mathrm{upd}\, s_2\, k^+\, y^-).2\big)$. Constituent state spaces never merge into an unfactored joint representation. | **None (`[]`)** |
| **`preservesScreen_comp`**, `preservesScreen_tensor`, `preservesScreen_id`, `preservesScreen_assocR`, **`preservesScreen_wireK`** (`theorem`s) | Under `PreservesScreen e inv dX dY`: (1) $s \in \mathrm{inv} \wedge x^+ \in \mathrm{validA}_X \implies \mathrm{act}_e(s, x^+) \in \mathrm{validA}_Y$, and (2) $s \in \mathrm{inv} \wedge x^+ \in \mathrm{validA}_X \wedge y^- \in \mathrm{validR}_Y \implies (\mathrm{upd}_e(s, x^+, y^-)).1 \in \mathrm{validR}_X \wedge (\mathrm{upd}_e(s, x^+, y^-)).2 \in \mathrm{inv}$. Bidirectional screen closure transports across $\circ_l$, $\otimes_l$, and `wireK` under product invariants $\mathrm{inv}_1 \times \mathrm{inv}_2$ (`preservesScreen_comp` and `preservesScreen_wireK` are in `#print axioms`). | **None (`[]`)** |
| **`lens_comp_eq_setpointCoupledTick`** (`theorem`) | Define `exteriorMooreLens(port, add, ext) : I ↔ ⟨P, E⟩` and `interiorMooreLens(back, inside) : ⟨P, E⟩ ↔ I`. One update step of `interiorMooreLens ∘ₗ exteriorMooreLens` on $(s_E, s_I)$ is **definitionally equal (`rfl`)** to the local verbatim copy `setpointCoupledTick` (`(add (ext s.1) (back s.2), inside s.2 (port s.1))`) of `obelisk-v6` `Obelisk/Readings/SetpointSignal.lean`'s `coupledTick` (a `v6` Reading, not a `v6` primitive; text-pinned in [`05-upstream-pointers.md`](05-upstream-pointers.md)). *(Note: `CoreInvariants.lean` also defines a separate 4-type generalization `coupledTick` taking `add : E → E → R → E` and an extra `s.1` argument; the `rfl` bridge targets `setpointCoupledTick`, not that 4-type generalization.)* | **None (`[]`)** |
| **`markov_blanket_screen_factorization`** (`theorem`) | **Deterministic Screen-Bisimulation Trajectory Equality:** Let $e, e' : I \leftrightarrows K$ be any two exterior lenses coupled to a common interior lens $\mathrm{env} : K \leftrightarrows I$. For any screen bisimulation $R_{\mathrm{sim}} \subseteq S(e) \times S(e')$ preserving active writes $\mathrm{act}$ and closed under identical screen replies $k^- \in R_K$, iterating `env ∘ₗ e` from $(s_1, u)$ and `env ∘ₗ e'` from $(s_1', u)$ for **all** $n \in \mathbb{N}$ yields bit-identical interior states ($a_n.2 = b_n.2$) and identical active screen writes ($\mathrm{act}_e(a_n.1) = \mathrm{act}_{e'}(b_n.1)$), regardless of private representational differences between $S(e)$ and $S(e')$. *(Scoped to deterministic screen-bisimulation trajectory equality; this is not a probabilistic conditional-independence theorem.)* | **None (`[]`)** |

---

## 4. Matched Rival-Control Boundaries Caught by Pillar I (`core_invariants_verify.py`)

1. **Bidirectional `PreservesScreen` vs. One-Way Forward-Only Domain Rival:**
   A composed lens $e_2 \circ_l e_1$ whose downstream half $e_2$ maps $[0, 20] \to [0, 40]$ validly forward while emitting a negative backward reply $k^- = -5 - y^- \notin \mathrm{validR}_K$ passes every forward-only check and corrupts $e_1$'s internal state update. Bidirectional `PreservesScreen` catches the backward reply escape immediately.
2. **Screen-Factored `Lens.comp` vs. Unblanketed Off-Screen Leak Rival:**
   Two exterior implementations with distinct private state encodings (`s = 3` vs. `s = 18`, both projecting to `3 mod 5` on screen $K$) maintain bit-identical interior trajectories across 25 ticks under `Lens.comp`, whereas an uncompiled coupling with direct off-screen leakage reading raw private state diverges on tick 1.
