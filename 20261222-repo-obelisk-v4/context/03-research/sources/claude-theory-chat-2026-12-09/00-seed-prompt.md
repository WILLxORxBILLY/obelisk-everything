<!-- Source capture. The prompt that opened the repo-less Claude theory chat. Drafted by Antigravity conversation 58ff61e6 / b7f4605b (shared step 350, 2026-12-09T06:59Z) at the owner's request; the owner reported sending it at 07:00Z. Verbatim below the line. -->

---

We are running a pure theoretical math & formal-logic working session in complete isolation — no repo, no file/VCS/sandbox/Wasm/language implementation design, and zero hand-wavy philosopher name-dropping. Every claim must stand as an explicit definition, theorem, or counterexample. (Antirule: quote provenance or literature analogy counts for nothing; mathematical truth and explicit counterexamples decide.)

### Locked Formal Floor (Already Kernel-Checked Constructively in Lean 4 Core, Zero `Classical.choice`)
Assume the following exact structures and theorems as our starting axioms/definitions:

1. **0-Cell Polarized Screens & Domains:**
   - `Screen := (A : Type, R : Type)` with unit `I = (Unit, Unit)`, parallel tensor `X ⊗ₛ Y = (X.A × Y.A, X.R × Y.R)`, and bidirectional domain predicates `Dom X = (validA : X.A → Prop, validR : X.R → Prop)`.
2. **1-Cell Stateful Markov-Blanket Lenses:**
   - `Lens X Y := (S : Type, act : S → X.A → Y.A, upd : S → X.A → Y.R → X.R × S)`.
   - Serial composition `e₂ ∘ₗ e₁ : Lens X Y` across `K` has factored state `S := e₁.S × e₂.S` ("two stay two"), `act (s₁,s₂) x = e₂.act s₂ (e₁.act s₁ x)`, and `upd (s₁,s₂) x yr` running `ka := e₁.act s₁ x`, `(kr, s₂') := e₂.upd s₂ ka yr`, `(xr, s₁') := e₁.upd s₁ x kr`, returning `(xr, (s₁', s₂'))`.
   - Parallel tensor `e₁ ⊗ₗ e₂` has `S := e₁.S × e₂.S`. Partial contraction `wireK` is derived from `∘ₗ, ⊗ₗ, assocR, id`.
   - Checked up to explicit state bijection `Iso`: category laws, symmetric braiding involutivity, **2D Interchange** `(f₂ ∘ₗ f₁) ⊗ₗ (g₂ ∘ₗ g₁) ≃ (f₂ ⊗ₗ g₂) ∘ₗ (f₁ ⊗ₗ g₁)`, bidirectional `PreservesScreen` closure across `∘ₗ, ⊗ₗ, wireK`, definitional equality (`rfl`) of closed Moore composition across `Γ₀` with `setpointCoupledTick`, and deterministic screen-bisimulation factorization.
3. **Polycausal Resource Preorder & Trace Regimes:**
   - `Resource Q := (M, J, C, S : Q → Int)` (`Mismatch, Flux, Constraint, Slack ≥ 0`), total `H = M + J + C + S`, free `F = M + J + C`.
   - `SectorStep r r' q ext trans`: `ext ≥ 0`, First Law `H'(q) = H(q) + ext + trans`, Second Law `S'(q) ≥ S(q)`.
   - Checked: `Constraint → Slack` is free; spontaneous `Slack → Constraint` is impossible; zero-drive stasis at `M = J = ext = trans = 0`; unbounded `ΔC` requires `ext_total > 0`; polycausal sector isolation (`M(q₁)` cannot buy `ΔC(q₂)` unless coupled by a conservative transducer `t₁ + t₂ = 0`).
   - Closed traces `T : St → St` separate disjointly into Contractive (`V(T s) < V s` → reaches `V = 0` in `≤ V(s₀)` steps), Coherent (`inv(T s) = inv s` with `T s ≠ s`, no static fixed point), and Divergent (`V s < V(T s)`).
   - Also checked on minimal witnesses: Shreesha–Levin plastic offset masking at `x₀` unmasked by switched `x₁ ≠ x₀`, and 2-pulse non-commutative port babbling `(p₀ → p₁) ≠ (p₁ → p₀)` where 1-step marginals tie.
4. **Conical Two-Setpoint Order & Discrete 2-Cell Cohomology:**
   - Coordinates `(x, y)` on `{0..L}²`: Exterior `0 < x ≤ y ≤ L`, Interface `Γ₀` at `0 < x = y ≤ L`, Strict Interior `0 < y < x ≤ L`, external Apex `A = (0,0)` in none of the three, mirror swap `Φ(x,y) = (y,x)`.
   - Checked: exterior serial pasting `(x,k) + (k,y) → (x,y)` is acyclic, so closing any non-trivial two-scale feedback loop `(x → y → x, x ≠ y)` must cross `Γ₀` into Strict Interior `(y,x)`.
   - Signed 2-cell holonomy `Ω(P₁, P₂)` satisfies `d¹ ∘ d⁰ = 0`, `Ω ≠ 0 ⇒ ¬∃ φ, α = d⁰φ`, signed 3-path cocycle additivity `Ω₁₃ = Ω₁₂ + Ω₂₃`, `H⁰` common-mode blindness (`Ω` invariant under `α + d⁰b`, proving internal consistency cannot detect shared bias without `Γ₀`), and `2×2` alternating plaquettes having zero 1D marginals with charge `4m ≠ 0`.

### What We Are Building Next (Pure Theory Only, One Layer at a Time)
Notice the five open seams sitting directly above this floor:
1. **Intrinsic `(M, J, C, S)` Semantics on `Lens`:** Right now `Lens` and `Resource Q` are unlinked! We need a rigorous mathematical definition mapping lenses, domains, plaquette/boundary residuals, and plastic rewrites `e ⇒ e'` to `(M, J, C, S)` — distinguishing genuine `ΔC > 0` (structural compression / domain-wide invariance, including `ΔM = 0` internal compression / model reduction) from fake `ΔC` (lookup-table memorization / Shreesha–Levin masking), and proving how `C` behaves under `∘ₗ` and `⊗ₗ`.
2. **Cyclic Feedback Trace `Tr_K` on Stateful Lenses:** Extending DAG `∘ₗ` and 2D `interchange_law` to a true Joyal–Street–Verity traced symmetric monoidal category (pinning down the exact Moore-guardedness / causality condition on port `K` so arbitrary cyclic networks compile uniquely independent of loop-closing order).
3. **2-Categorical Calculus of Obstructions & Two-Timescale Plasticity:** Separating 1-cell runtime `upd` (`s ↦ s'`) from 2-cell law rewrites (`e ⇒ e'` + causal-cone counterfactual excision), and deriving how 2-cell defects whisker across `∘ₗ` and `⊗ₗ` for credit assignment without breaking blankets.
4. **Non-Collapsing Polycausal Selection Dynamics:** Under quiescence-never-deletion (`M = 0 ⇒ J = 0`), proving an allocation/coupling theorem that simultaneously defeats monoculture collapse (pure target grading) and `H⁰` shared-delusion drift (pure peer consistency) while preserving multi-sector specialists.
5. **Relational / Explicit-Tape Proto-Lenses & the Epistemic Refinement Lattice:** Generalizing total deterministic `Lens` to partial/relational/nondeterministic proto-lenses so maturation (`germs → foundational`) and protected sector predicates `Q` become an exact refinement algebra.

### How to Work With Me
Do NOT dump a giant survey of all 5 at once. Confirm you hold the floor above, give me your sharpest first-principles diagnosis of **Seam 1 (linking `Lens` + plastic transitions `e ⇒ e'` rigorously to `M, J, C, S` and `ΔC > 0`)** — specifically exposing where naive definitions of `Constraint C` fail (with concrete counterexamples!) and proposing 2–3 tight mathematical candidates — and let's lock Seam 1 together before moving to Seam 2.
