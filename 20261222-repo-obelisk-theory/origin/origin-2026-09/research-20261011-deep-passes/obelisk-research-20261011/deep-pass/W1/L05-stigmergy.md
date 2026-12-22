# W1 · Lens L05 · Shared-state coordination (stigmergy)

**Status: PROPOSED research. Nothing here is Obelisk theory** (CANON §0 rule 1). Every assumption no ruling supplies is marked **ADDED**. No driving law, drawing rule, normalization or work law is selected (S27, §12, S45, S30). The model never sets A (S41); nothing below touches A.

**Lean:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L05Stigmergy.lean` (namespace `Obelisk.Deep.Stigmergy`). Result of the check is at the end of this file.

## The move common to all three candidates

The retained conjecture (S34, S37) reads: "Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open." E5 left the "shared object" untied and blocked on a form for work.

The theory already has a shared object: **in one A's space, all expressions of a state are enclosed by one state space** (A5, A6; S50). S24 names its boundary: "the aggregate expression". Every agent in that space contributes to the same region and the same gap. So the natural reading is:

- *shared object* ↦ the state space S(σ) (its boundary is the aggregate expression);
- *work changes it* ↦ a step between successive moments changes S;
- *that change affects subsequent work* ↦ the next places depend on S.

This reading avoids needing a form for work: it is stated on places and state spaces, which already exist. It does **not** define work (S30 keeps work distinct). Whether the step's change of S *is* the work's trace is an ADDED reading of the conjecture.

The one thing the theory lacks is the drawing rule (§12). The candidates below hold for a whole **class** of drawing rules, the *hull-type* rules, and say exactly what changes outside that class. This turns the open drawing rule into a choice with stated dynamical consequences.

**Hull-type drawing rule (ADDED, a class, not a selection).** A map D on point sets that is
- extensive: X ⊆ D(X) (the state space contains every expression, A6);
- monotone: X ⊆ Y ⇒ D(X) ⊆ D(Y);
- idempotent: D(D(X)) = D(X) (redrawing the state space around itself changes nothing).

The state space of a configuration of places X is drawn(X) := D(X ∪ cone), so the cone is always enclosed (A5). The convex hull is one instance; E3's "union of shadows" is another when shadows are nested (a shadow of a point inside a shadow lies inside that shadow). Will's fixed cylinder is a *normalization* candidate, not a drawing rule, and is not affected. Slab and finite volume (A7, A8) are kept as hypotheses where needed.

---

## L05-stigmergy-a · The aggregate expression is the shared medium (screened coupling; buried expressions are silent)

**Kind:** property (a definition of stigmergy in the theory's objects) with a theorem.

**Plain.** In one A's space, every agent's expressions are enclosed together by one state space. Call a cluster *screened* when its next expressions depend on everything else only through that state space: it does not "see" any other cluster directly, only the shared region. Stigmergy is then screening plus real dependence: the shared state space changes in a step, and the change alters what the cluster does next. The consequence: any expression already inside the state space drawn around the rest leaves **no trace** in the shared medium. It changes neither the state space nor the gap, so it cannot steer any screened cluster. Only expressions on the frontier (the aggregate expression) carry coordination. Which expressions are silent is fixed by the drawing rule, so silence is an observable handle on the open drawing rule.

**Formal** (step-by-step moments, allowed by S46):

| Line | Gloss |
|---|---|
| `P_g(s) := { place e : e ∈ config(s), expresses e ∈ cluster g }` (ADDED, as in E1) | the places of agent g's expressions at moment s |
| `P(s) := ⋃_g P_g(s) ∪ (places of unclustered content)` | all places of the state at s |
| `S(s) := drawn(P(s)) = D(P(s) ∪ cone)`, D hull-type (ADDED) | the state space at s, drawn by a hull-type rule |
| `Screened(g) :⟺ ∃ next_g, ∀ s ⋖ s⁺, P_g(s⁺) = next_g(P_g(s), S(s))` (ADDED) | g's next places depend on its own places and on the shared state space only |
| `Stigmergic(g) :⟺ Screened(g) ∧ ∃ X, S₁ ≠ S₂, next_g(X, S₁) ≠ next_g(X, S₂)` | the shared state space actually changes what g does next |
| `Buried(Q ∣ R) :⟺ Q ⊆ drawn(R)` | places Q already lie inside the state space drawn around the rest R |
| `Exposed(p ∣ X) :⟺ drawn(X \ {p}) ≠ drawn(X)` | p is on the frontier: removing it changes the state space |
| **Theorem (proved):** `Buried(Q ∣ R) ⇒ drawn(Q ∪ R) = drawn(R)` | buried places change neither the state space… |
| **Corollary (proved):** `Buried(Q ∣ R) ⇒ next_g(X, drawn(Q ∪ R)) = next_g(X, drawn(R))` for every `next_g` | …nor any screened cluster's next step, nor the gap |
| Remark: `drawn(X) ∪ drawn(Y) ⊆ drawn(X ∪ Y)` (closure property) | coexisting clusters can enclose a *joint residual* that neither encloses alone (strictly, for the convex hull) |

**What it adds.**
- The first statement of stigmergy that uses only the theory's own objects (state, state space, agents, moments) and needs no form for work.
- A precise "shared object": the state space, not an unnamed environment.
- A theorem: coordination through the medium runs only through exposed expressions.
- A measurement route for §12: the set of silent expressions differs between hull-type rules (convex hull silences more than nested shadows), so observing *which* expressions steer others without a direct link constrains the drawing rule.
- The joint residual: residual that exists only because clusters coexist. The gap is not a sum over agents (parallel to S48: L2 is never computed from agents).

**What it requires.** Step moments, or a continuous analogue (S46 leaves this to the application). A drawing rule of hull type. Agents' places (E1's x_g).

**ADDED.** (1) The state space is a function of the state's places (S50 says it surrounds them; it does not say it is determined by them). (2) The hull-type class. (3) Screening, i.e. the dynamics factors through S. (4) The reading of "work changes a shared object" as "the step changes S".

**Rulings touched.** S34/S37 (the conjecture: served, not changed). S50/§12 (drawing rule: a class, not a selection). A5, A6 (kept by construction). S27 (no law selected: `next_g` is arbitrary). S47 (agents not inside a single state: the screening is across moments, so consistent). S48 (agents; nothing is computed from them). No conflict.

**Open items served.** Stigmergy; drawing rule; measurement (via silence); the interior's role (the cone is always enclosed, so it is part of the medium but never a trace).

**Theorem it enables (Lean, proved):**
```
theorem buried_silent (Dr : ClosureOperator (Set Point)) {Xh Xr : Set Point}
    (h : Xh ⊆ Dr (Xr ∪ cone)) : Dr ((Xh ∪ Xr) ∪ cone) = Dr (Xr ∪ cone)
theorem buried_cannot_steer (Dr) (next : Set Point → Set Point → Set Point) (own) {Xh Xr}
    (h : Encloses Dr Xr Xh) : next own (drawn Dr (Xh ∪ Xr)) = next own (drawn Dr Xr)
```

**Falsifier.** In a system with a declared hull-type state space and clusters with no direct link (for example collective construction coordinated only through the structure: termite or robotic building, PW23), find a cluster whose next placements change when another cluster's expressions change *strictly inside* the drawn state space (buried, not exposed). That shows either that the coupling does not run through the state space (screening fails) or that the drawing rule is finer than the declared hull. Kind of system: collective construction, granular piles shaped by deposition, chemical deposition patterns.

**Nearest prior work.** Heylighen's "medium" (PW23) and Theraulaz–Bonabeau's response to local configurations. Formally nearest: *aggregative games* and mean-field coupling, where each unit's response depends on its own action and an aggregate of all others (a sum or mean), and Pearl/Friston-style screening off (a Markov blanket). **Where it differs:** the aggregate here is a geometric closure, not a sum. A sum has no silent contributions except zero; a closure silences every buried point exactly (idempotence), and it creates a joint residual no part owns (super-additivity). Neither feature exists in additive aggregates.

**Why it could be a breakthrough.** It closes the definitional half of the stigmergy conjecture with objects the theory already has, and it ties two open items (stigmergy and the drawing rule) so that each constrains the other: observed coordination patterns identify the drawing rule's silent set.

**Self-score: 6/10.** The theorem is simple; the value is in the definition and the coupling to §12.

---

## L05-stigmergy-b · Shrink needs erasure (sedimentary stigmergy can never close the gap)

**Kind:** theorem (conditional on the hull-type class), with a corollary on successive windows.

**Plain.** Under any hull-type drawing rule, the gap can shrink across a window only if **some place occupied at the window's start lies outside the state space at its end**: some earlier trace was erased, not merely covered. The shrink is at most the volume of the earlier state space that the later one no longer encloses (the *erased volume*). So, in a history where traces only accumulate (each state space still encloses every earlier place: deposits persist, or later expressions sit inside the earlier frontier), the gap never decreases; under every admissible normalization every reading has L3 ≤ 0, and so V ≤ 0 (T4). Stigmergy by accumulation alone can never move a system's aggregate toward A's surface. Only erasure can. This gives a geometric reason, not a selected law, for §5's direction: reducing residual space is a kind of erasing (PW26's warning, read geometrically).

**Formal:**

| Line | Gloss |
|---|---|
| `X := P(t′), Y := P(t)` for a window W = (t′, t] | places at the window's two record moments |
| `gap(X) := vol(drawn X) − π/3` | the residual volume (D3) of the drawn state space |
| `Encloses(Y, X) :⟺ X ⊆ drawn(Y)` | the later state space still encloses every earlier place (no trace erased) |
| **Lemma (proved):** `Encloses(Y, X) ⇒ drawn(X) ⊆ drawn(Y)` | keeping old places enclosed keeps the whole old state space |
| **Theorem 1 (proved):** `Encloses(Y, X) ∧ vol(drawn Y) < ∞ ⇒ gap(X) ≤ gap(Y)` | no erasure, no shrink |
| **Theorem 2 (proved):** `gap(Y) < gap(X) ⇒ ∃ p ∈ X, p ∉ drawn(Y)` | a shrink exhibits an erased trace |
| **Theorem 3 (proved):** `gap(X) − gap(Y) ≤ vol(drawn X \ drawn Y)` | the shrink is bounded by the erased volume |
| `Sedimentary(P) :⟺ ∀ k, Encloses(P(k+1), P(k))` (ADDED as a property of a history, not a law) | a history whose traces are never erased |
| **Theorem 4 (proved):** `Sedimentary(P) ⇒ k ↦ gap(P(k))` is monotone | along such a history the gap never decreases |
| **Theorem 5 (proved):** for any `n` satisfying A11, any i ≤ j, and any `WindowData` whose records show `gap(P i)` and `gap(P j)`: `L3 n W = some y ⇒ y ≤ 0` | every reading of a sedimentary history is non-positive |

**What it adds.**
- A non-trivial dynamical consequence of the state-space geometry that holds for every hull-type drawing rule and every dynamics (S27 untouched).
- A statement about successive windows: chained windows of a sedimentary history all read L3 ≤ 0, so "shrink following shrink" (HY3) requires repeated erasure.
- A quantity, the *erased volume* `vol(drawn X \ drawn Y)`, that bounds positive raw change from above. It is a geometric companion to §5's density ("the energy required to reduce a unit of residual space"): if density is ever given a form, the energy for a shrink can be charged against erased volume. This is a pointer, not a law (S30).
- A fork for §12: hull-type (monotone) rules make "shrink by addition" impossible; fitted, non-monotone rules (a least-squares surface, for instance) allow it. Will's eventual drawing rule decides whether accumulation alone can ever produce a positive reading.

**What it requires.** A hull-type drawing rule; finite volume (A8); the gaps in the records equal the drawn gaps (T11's accurate records, G13).

**ADDED.** (1) The hull-type class. (2) The state space as a function of places. (3) "Sedimentary" as a named property of a history (a hypothesis about a system, never asserted of all systems).

**Rulings touched.** S30/§5 (work, energy, residual stay distinct: the theorem links residual change only to geometry, not to work, so no conflict; the link to density is a labelled pointer). S45 (holds for every normalization). S42, T4 (V's sign follows). S50/H1 (independent: H1 concerns whether the gap reaches zero; this concerns which way it can move). S27 (no law). No conflict.

**Open items served.** Stigmergy (its first proved consequence); drawing rule (a classification with consequences); governing dynamics (a constraint every dynamics must meet under a hull-type rule); §5 direction (the geometric face of "reducing residual costs").

**Theorem it enables (Lean, proved):**
```
theorem shrink_needs_erasure (Dr : ClosureOperator (Set Point)) {X Y : Set Point}
    (hY : volume (drawn Dr Y) ≠ ⊤) (hshrink : gapOf Dr Y < gapOf Dr X) :
    ∃ p ∈ X, p ∉ drawn Dr Y
theorem shrink_le_erased (Dr) (X Y) (hX : volume (drawn Dr X) ≠ ⊤) (hY : volume (drawn Dr Y) ≠ ⊤) :
    gapOf Dr X - gapOf Dr Y ≤ (volume (drawn Dr X \ drawn Dr Y)).toReal
theorem sedimentary_window_L3_nonpos … (W : WindowData M Ax)
    (h0 : W.gapStart = some (gapOf Dr (X i))) (h1 : W.gapStop = some (gapOf Dr (X j)))
    (hy : W.L3 n = some y) : y ≤ 0
```

**Falsifier.** A well-formed reading with L3 > 0 over a window in which every start place still lies inside the end state space (nothing withdrawn, nothing moved outward-to-inward across the frontier), in an application that declares a hull-type state space. Since the theorem is proved, such an observation refutes the application's declared drawing rule (it is not hull-type) or its record accuracy. The empirical hypothesis that goes with it (**HY-b, HYPOTHESIS**): *in systems that build by deposition only, positive readings occur only in windows with removal or inward motion of frontier expressions.* Kind of system: collective construction, sediment and crystal growth measured against a fixed reference shape, any repository of persistent marks (chemical trails, built structures).

**Nearest prior work.** Landauer/Szilard (erasure costs work; PW26) is the thematic neighbour; this result is purely geometric and selects no energy. Closure operators and Moore families (order theory; convex geometries, Edelman–Jamison antimatroids, where "extreme points" are the exposed elements). Pheromone evaporation in ant colony optimization (Dorigo), where without evaporation the trail cannot "forget". **Where it differs:** none of these says that a residual measured against a fixed reference shape can shrink only by uncovering earlier places, nor bounds the shrink by erased volume; the evaporation result is empirical/algorithmic, this is a theorem for a whole class of drawing rules.

**Why it could be a breakthrough.** It is the first proved law-like constraint on Obelisk dynamics that needs no selected law: under a whole class of drawing rules, positive L3 *requires* erasure. It connects three open items (stigmergy, drawing rule, §5 direction) in one theorem and gives a clean empirical fork.

**Self-score: 7/10.**

---

## L05-stigmergy-c · Stigmergic closure: a self-consistent shared state space exists, and positive stigmergy only grows the residual

**Kind:** object (the stigmergic fixed point) and theorem.

**Plain.** Suppose the content responds to the shared state space *monotonely*: more enclosed structure never leads to fewer places (the "positive" stigmergy of the literature, where a deposit stimulates more deposits). Then the step "draw the state space, then respond to it" is monotone, and by Tarski's theorem there is a **least self-consistent configuration**: one that reproduces itself exactly when its state space is drawn and responded to. Building from nothing (only the cone) climbs toward it stage by stage. Along that build the gap never decreases, so every reading is L3 ≤ 0, and the gap is capped by the self-consistent configuration's gap. Consequence: **a system whose shared-state coordination ever brings its aggregate closer to A (a positive reading) must contain a non-monotone response somewhere**, an inhibiting or erasing component: the geometric analogue of pheromone evaporation. The self-consistent configuration is also the natural candidate for the *reference state* of the joint pattern in S48's sense; whether it attracts (returns after disturbance) is not proved here.

**Formal:**

| Line | Gloss |
|---|---|
| `Rsp : (Set Point) →o (Set Point)` (ADDED; unselected) | the places the content occupies next, as a monotone function of the drawn state space |
| `Φ(X) := Rsp(drawn X)` | one step: draw the shared state space, then respond to it |
| Φ is monotone (proved) | because D and Rsp are |
| `X* := lfp Φ`; **Theorem (proved):** `Φ(X*) = X*` | a self-consistent configuration exists: it reproduces its own state space |
| `X_k := Φ^k(∅)` | the build from nothing (only the cone enclosed) |
| **Theorem (proved):** `X_k ⊆ X*` for all k | every stage of the build lies inside the self-consistent configuration |
| **Theorem (proved):** `k ↦ gap(X_k)` is monotone, and `gap(X_k) ≤ gap(X*)` | the residual only grows along the build, up to X*'s residual |
| Corollary (from b, Theorem 5): every reading along the build has L3 ≤ 0 | positive stigmergy never produces a positive reading |
| Contrapositive: `L3 > 0` on some window ⇒ the response is not monotone on that step, or traces were erased | coordination toward A needs inhibition or erasure |
| Multi-agent form: `Φ(X)_g := Rsp_g(drawn(⋃_h X_h))` on the product lattice (ADDED) | the same holds with one monotone response per agent; the fixed point is a joint configuration in which each agent is at its response to the state space all agents draw together |

**What it adds.**
- A new object: the **stigmergic fixed point**, a configuration consistent with its own shared state space. It gives the conjecture's "that change affects subsequent work" a terminus: the structure that the work, responding to its own traces, settles on.
- A direction law for a whole class of dynamics, proved without selecting any dynamics: monotone stigmergy is residual-expanding.
- A structural link to agents (S48): a candidate reference state for the joint pattern, defined by the state space rather than chosen.
- A link to internal motion (S34): since monotone responses converge monotonically, sustained cycling or circulation through the shared state space requires non-monotone responses. That is a necessary condition for endogenous cycles mediated by the medium.

**What it requires.** A hull-type drawing rule; a monotone response; finite volume at every stage and at X*. For the build to *reach* X* (rather than stay below it), Scott continuity of Φ (Kleene) is needed; that is ADDED and not used in the proved statements.

**ADDED.** (1) Hull-type class. (2) The dynamics factors through a response to the drawn state space (as in a). (3) Monotone response (a hypothesis about a system, the "positive stigmergy" case). (4) For multi-agent form: the product lattice.

**Rulings touched.** S27 (no law selected: `Rsp` is arbitrary within the monotone class). S48 (agent's reference state: the fixed point is offered as a *candidate*, the wording of S48 is not changed; it needs no cycle, so it does not depend on Q1/E1). S46 (step moments). S30 (no work law). S34 (internal motion: a necessary condition, not a mapping). No conflict.

**Open items served.** Stigmergy; governing dynamics (a theorem about a class); internal motion (non-monotonicity is necessary for medium-mediated cycles); agents (a candidate reference state); drawing rule (as in b).

**Theorem it enables (Lean, proved):**
```
theorem stigmergic_fixed_point (Dr : ClosureOperator (Set Point)) (Rsp : Set Point →o Set Point) :
    stepMap Dr Rsp (OrderHom.lfp (stepMap Dr Rsp)) = OrderHom.lfp (stepMap Dr Rsp)
theorem build_gap_monotone (Dr) (Rsp) (hfin : ∀ k, volume (drawn Dr ((⇑(stepMap Dr Rsp))^[k] ∅)) ≠ ⊤) :
    Monotone (fun k => gapOf Dr ((⇑(stepMap Dr Rsp))^[k] ∅))
theorem build_gap_le_lfp (Dr) (Rsp) (hfin : volume (drawn Dr (OrderHom.lfp (stepMap Dr Rsp))) ≠ ⊤) (k) :
    gapOf Dr ((⇑(stepMap Dr Rsp))^[k] ∅) ≤ gapOf Dr (OrderHom.lfp (stepMap Dr Rsp))
```

**Falsifier.** A system whose responses to its traces are independently shown to be monotone (traces only stimulate more expression and never inhibit or remove any), with a declared hull-type state space, that nonetheless shows a positive reading during its build. Equivalently on the other side: a system that shows sustained positive readings while coordinating only through a shared structure, in which no inhibitory or erasing response can be found. Kind of system: collective construction without removal (deposition-only building), trail systems with and without decay (the decay rate can be set to zero experimentally), self-assembly by irreversible attachment.

**Nearest prior work.** Tarski–Knaster fixed points and Kleene iteration (order theory). Theraulaz–Bonabeau's self-reinforcing building and the ACO result that evaporation is needed to forget poor trails. Niche construction's "inherited modified environment" (Odling-Smee et al.). Monotone dynamical systems (Hirsch; Smith), where monotone flows have no attracting non-trivial cycles. **Where it differs:** the lattice here is the set of configurations ordered by inclusion, the coupling is a geometric closure around a fixed reference cone, and the conclusion is about the sign of the residual's change (L3), which none of these frameworks has. The monotone-systems "no stable cycles" result is the closest formal relative of the internal-motion corollary; the Obelisk statement needs only order, not a flow.

**Why it could be a breakthrough.** It gives stigmergy an end state (the self-consistent configuration), a direction (positive stigmergy expands the residual), and a necessary condition for both shrink and cycles (non-monotonicity). Together with b it says: *to approach A through a shared medium, a system must both build and erase*. That is a statement about any system, provable, and checkable.

**Self-score: 7.5/10.**

---

## Lean check

File: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L05Stigmergy.lean`.
Checked with `deep-pass/tools/leancheck.sh` on 2026-10-11: **EXIT_STATUS=0, no `sorry`.** Two deprecation warnings only (`push_neg`, `Set.diff_subset`). `#print axioms` for `shrink_needs_erasure`, `shrink_le_erased`, `sedimentary_window_L3_nonpos`, `buried_cannot_steer`, `stigmergic_fixed_point`, `build_gap_monotone` and `build_gap_le_lfp`: each uses only `[propext, Classical.choice, Quot.sound]`.

**Non-vacuity.** The rule hypothesis is met by `convexHull ℝ` (`hull_is_instance`). The finiteness hypotheses hold whenever the places stay in a bounded set, because the convex hull of a bounded set is bounded. A model of the sedimentary hypothesis is a constant history. A model of the monotone response is the constant response `Rsp X = X₀`. Wave 3 should add an explicit bounded-instance lemma.

**Honest limits.**
- The proofs are short. Their weight is in the definitions: the state space as the shared medium, and the hull-type class.
- Every result is conditional on the ADDED hull-type class.
- That the stigmergic fixed point attracts (S48's "returns when disturbed") is not proved.
