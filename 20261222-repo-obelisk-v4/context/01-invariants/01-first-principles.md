# 01 — First Principles: Polycausal, Non-Time-Primary Evolution

**Status:** Locked Floor Premise & Derivation Framework (Design Argument; Formalized in `CoreInvariants.lean`)  
**Next:** [`02-combinatorial-lenses.md`](02-combinatorial-lenses.md) | **Overview:** [`00-checkpoint-overview.md`](00-checkpoint-overview.md)

---

## 1. Starting Premises

Four foundational premises define the domain before any choice of representation, version control, formal language, or tag taxonomy:

1. **Existence of the Primitive Unit:** Expressions exist as discrete, addressable units of structure and action.
2. **Dual Modes of Interaction:** Expressions may both **compete** and **compose**.
3. **Multi-Driver Mediation:** Generative growth, decay, and evolution of expressions are mediated by multiple distinct causal drivers (analogous in role to kinetic, thermodynamic, potential, and structural inputs in nature).
4. **Polycausality (Non-Primacy of Chronological Time):** Chronological time is neither the sole nor the primary driver of evolution. Adaptation, persistence, and structural growth are driven **computationally polycausally**.

---

## 2. Five Design Consequences (Prose Argument)

*Scope Note:* Consequences 1–5 below are **prose design arguments** motivating the architecture from Premises 1–4; they are **not** themselves kernel-checked Lean theorems. Their formal counterparts live in [`verification/CoreInvariants.lean`](verification/CoreInvariants.lean) (linked in §3), where, for example, `Resource.zero_drive_stasis` checks only the forward stasis direction (`M = J = ext = trans = 0` with `C' ≥ C` implies stasis), not an `"if and only if"` equivalence.

### Consequence 1 — No Universal Scalar Fitness and No Global Clock
If multiple distinct, non-fungible drivers mediate growth and decay, no single scalar function $F(e) \in \mathbb{R}$ can rank all expressions on one total axis. An expression may sit at low structural strain while starving for active flux, or consume high flux while carrying unresolved boundary mismatch.

Simultaneously, because time is not a primary causal variable, **elapsed ticks cannot be a coordinate of state or a trigger for evolution**. Nothing moves merely because $t \mapsto t + 1$. Where all local drives and exogenous inflows vanish (and existing structure is not relaxed), stasis holds identically (`Resource.zero_drive_stasis`).

### Consequence 2 — Every Expression Must Possess an Inside and a Boundary
A structureless point cannot couple selectively to distinct causal drivers, absorb perturbations, or compose with neighbors without dissolving into them. Every expression must therefore partition into:
- an **opaque internal configuration** $S(e)$, and
- an **explicit boundary interface** across which active outputs leave and sensory replies/gradients enter.

This induces a **two-scale split in dynamics**:
1. **Within-boundary reorganization** (how an expression deforms $S(e)$ internally to absorb stress while remaining the same unit), and
2. **Cross-boundary coupling** (how distinct expressions interact across shared interfaces without merging their private interiors).

### Consequence 3 — Competition and Composition Are Two Faces of Boundary Contact
Neither competition nor composition requires an external referee issuing judicial dismissals:
- **Competition** occurs when two expressions (or two composite pathways) span the **same** outer boundary slots — contesting the same gradient and exposing any discrepancy between their responses as tension across a closed loop.
- **Composition** occurs when one expression's outgoing boundary feeds another expression's incoming boundary — coupling them into a nested assembly that taps gradients or locks in constraints neither unit could span alone, while keeping both constituent units intact.

### Consequence 4 — Persistence Is Configurational, Not Chronological; Decay Is Quiescence, Not Erasure
While local computation or search takes steps sequentially during execution, whether an expression or composite assembly *compiles and persists* is determined strictly by the **structural compatibility and balance of gradients on its current configuration** — invariant to its birth timestamp or the order in which commuting pieces assembled.

Correspondingly, **decay is not deletion or judicial invalidation**. An expression decays when driving flux through its boundary drops to zero (drained by a dominating pathway or blocked by an undischarged obstruction). Because it becomes *quiescent* rather than erased, arrival of a new partner or shifted external gradient can re-energize it without resurrecting lost structure from scratch.

### Consequence 5 — Polycausality Induces Residual Curvature as a Signal for Adaptation
Because distinct causal sectors do not collapse onto a single conservative potential, composing pathways around closed loops can yield **non-zero residual mismatch (2-cell curvature / obstruction)** that no static relabeling of port levels can cancel.

That residual is not noise to average away and not a failure state requiring deletion: it is the **structural site where adaptation can fire** — either driving local internal reorganization inside a participating boundary, partitioning applicability domains, or creating a typed boundary gap that invites a new bridging expression.

---

## 3. How the Formal Floor Realizes These Design Goals

The formal floor is checked constructively in pinned `leanprover/lean4:v4.36.0` (`Init` core only — zero Mathlib, zero `Classical.choice`, zero `sorry`, zero custom axioms) with **35 `#print axioms` checked results (31 `theorem`s + 4 `def`-level witnesses) across 45 `theorem` declarations** in [`verification/CoreInvariants.lean`](verification/CoreInvariants.lean), paired with **9** exact-rational verification checks (7 matched rival-control comparisons + 2 direct/exhaustive checks) in [`verification/core_invariants_verify.py`](verification/core_invariants_verify.py) (temporary verification exception **A1**, checksummed in [`verification/SHA256SUMS`](verification/SHA256SUMS)):

- **Combinatorial realization ([`02-combinatorial-lenses.md`](02-combinatorial-lenses.md)):** Formalizes boundaries as two-sided screens $(A, R)$, expressions as stateful Markov-blanket lenses (`act`, `upd`) whose serial composition *generates* feedback traces $\mathrm{Tr}_K$ while preserving factored internal state $S_1 \times S_2$ ("two stay two"), 2D order-independent tiling (`interchange_law`), and deterministic screen-bisimulation trajectory equality (`markov_blanket_screen_factorization`).
- **Logical realization ([`03-resource-and-traces.md`](03-resource-and-traces.md)):** Formalizes the resource-theoretic preorder over protected sectors $Q$ (**Mismatch $M$, Flux $J$, Constraint $C$, Slack $S$**), analyzes closed-trace regimes (Contractive, Coherent, Divergent) in Lean alongside Python's `classify_trace`, and establishes concrete boundary-probe and competency-unmasking witnesses (`shreesha_levin_masking_and_unmasking`, `quantum_babbling_noncommutative_memory`).
- **Geometric realization ([`04-conical-cohomology.md`](04-conical-cohomology.md)):** Formalizes conical two-setpoint scale incidence on an integer grid $[0, L]$ ($0 < x \le y \le L$ exterior containing $\Gamma_0$ at $x = y$, off-axis strict interior dual $0 < y < x \le L$, external apex $A = (0, 0)$), establishes that non-trivial two-scale coordinate loops cannot stay exterior and land in `IsStrictInterior`, and checks discrete 2-cell plaquette cohomology ($d^1 \circ d^0 = 0$, signed cocycle pasting, $H^0$ common-mode blindness, and $2 \times 2$ marginal invisibility).
