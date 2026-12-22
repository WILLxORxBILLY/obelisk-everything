# Extensions: candidate additions to the theory

**Draft 1, 2026-10-11. Every entry is PROPOSED.** None is Obelisk's theory. Each one becomes part of the theory only on Will's words. Will's standing rule (Oct 3): "Do not present your added laws as my theory."

**Each entry gives:**
- a plain statement;
- a formal statement, with a plain gloss on each line;
- what it adds;
- what it requires;
- any conflict with a ruling;
- its status.

Anything no ruling supplies is labelled **ADDED**. S31 applies throughout: an analytical law added for a construction does not enter the general theory merely because the construction uses it.

Ruling numbers: the 2026-10-11 G-rulings are now recorded as S44–S52 (RULINGS.jsonl, 2026-10-12 00:37 UTC). Both numbers are cited, e.g. G27/S48.

| ID | Extension | Open item it serves | Adds a new primitive or law? | Status |
|---|---|---|---|---|
| E1 | An agent's reference may be a repeating cycle, not only a single state | Agents; internal motion; endogenous cycles | Changes S48's wording | PROPOSED: **Q1 to Will** |
| E2 | A distance between configurations, so that "disturbed" and "returns" can be tested | Agents | ADDED metric | PROPOSED |
| E3 | Convex hull, or union of "shadows", as candidate drawing rules for the state space | §12 drawing rule | A candidate, like the cylinder | PROPOSED |
| E4 | A sufficient condition for H1: a rate law that never changes infinitely sharply | H1; governing dynamics | A conditional theorem, no selected law | PROPOSED |
| E5 | Stigmergy stated formally: the state left by work decides the next work | Stigmergy | Needs a form for work (Will) | PROPOSED, blocked on work's form |
| E6 | Directional circulation as winding around the axis | Internal motion | Needs E1 and an aggregate direction | PROPOSED |
| E7 | Theorems already implied by the rulings (gap as a distance; departure as a distance; the hemisphere room; self-duality) | — | None: consequences only | PROPOSED for Lean |
| E8 | An agent's reference may drift over moments | Agents | Changes S48's wording | PROPOSED, queued |

---

## E1. An agent's reference may be a repeating cycle

**Plain.** An agent's pattern may settle into one reference state or into a repeating cycle of states. After a disturbance it returns to that state or that cycle. A ball settling in a bowl has a single reference state. A pendulum clock, a heartbeat or a chemical clock has a reference cycle: nudged, it comes back to the same rhythm.

**Formal.** Lines marked ADDED are not supplied by any ruling.

```
x_g(s) := { place e : e ∈ config(s), expresses e ∈ cluster g }    ADDED: the agent's own expressions at moment s
d      : a distance between such configurations                   ADDED, unselected (E2)
R      := {r}  or  {r₀, r₁, …, r_{p−1}} visited in that order, repeating
                                                                  the reference: one state, or a cycle of states
dist(x, R) := min over r ∈ R of d(x, r)                            how far the pattern is from its reference
Invariant(R) : once on R, the pattern stays on R                  a cycle keeps cycling
Stable(R)    : start near R ⇒ stay near R
Attractive(R): start near R ⇒ dist(x_g(s), R) → 0
GoalDirected(g) :⟺ ∃ R (a state or a cycle), Invariant(R) ∧ Stable(R) ∧ Attractive(R)
```

**What it adds:**
- A formal home for the retained statement "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source" (S34). An endogenous cycle becomes an agent whose reference is a cycle. No new primitive is needed.
- Agreement with the standard meaning of "attractor" in dynamics: Milnor 1985 (PW18) counts points and cycles alike.
- The physiological cases in PW20, such as circadian regulation.

**What it requires:**
- the same three things PW18 lists for any test of the agent definition: a dynamics (unselected, S27), a distance between configurations (E2), and moments rich enough for convergence (S46 allows any order);
- for step-by-step moments, a cycle is a repeating finite sequence; for continuous moments, a closed orbit.

**Conflicts:**
- It changes Will's ruled wording (G27/S48), "a pattern with a reference state as an attractor". It needs his yes.
- No conflict with S27: the definition stays conditional on whatever dynamics hold, and no law is selected.

**Left out on purpose:** attractors more complex than a cycle (tori, chaotic sets). Their "return" is only to a set, which weakens "tends toward that state". They can be asked separately.

**Status:** PROPOSED. Put to Will as Q1.

---

## E2. A distance between configurations

**Plain.** "Disturbed" and "returns" need a way to say how far one configuration of an agent's expressions is from another.

**Candidates (all ADDED):**
1. **Hausdorff distance between the two point sets.** The farthest any expression of one set lies from the other set. It is simple, but one stray expression dominates.
2. **A matching distance.** The least total movement that turns one configuration into the other, e.g. a Wasserstein distance. It needs a rule for configurations with different numbers of expressions.
3. **The volume distance between the drawn state spaces**, restricted to the agent (PW11). It needs a drawing rule (E3).

**What it adds:** a test for GoalDirected once a dynamics is given.

**What it requires:** a selected distance (ADDED).

**Conflicts:**
- S48 and Σ-P14 make GoalDirected primitive, with no detector supplied, by the same discipline as operativity (§1).
- So E2 is best kept as an *application* instrument, not theory. Recommendation: application level.

**Status:** PROPOSED.

---

## E3. Candidate drawing rules for the state space

**Plain.** The theory requires the state space to:
- contain the cone and every expression;
- stay between the base and apex levels;
- have finite volume.

It does not say how to draw it (§12; G08/S50). Two rules meet the requirements and behave sensibly:
- **Hull rule:** the smallest convex region containing the cone and every expression.
- **Shadow rule:** for each expression, the smallest convex region containing the cone and that one expression (its "shadow"). The state space is the union of all the shadows.

**Formal:**

```
S_hull(σ)   := conv( cone ∪ { place e : e ∈ config σ } )              hull rule
S_shadow(σ) := ⋃ over e ∈ config σ of conv( cone ∪ {place e} ) ∪ cone   shadow rule
```

**Properties of both rules** (DERIVED; proofs sketched in PRIOR-WORK PW12; not yet in Lean):

| # | Property | Plain gloss |
|---|---|---|
| P1 | Each meets A5 (contains the cone), A6 (contains every expression point) and A7 (stays in 0 ≤ h ≤ 1). Each meets A8 (finite volume) when the expressions' distances from the axis are bounded. | They are admissible state spaces. |
| P2 | Adding an expression never shrinks the state space. Moving an expression outward along its ray never shrinks it. | More departure never makes the gap smaller. |
| P3 | With finitely many expressions: gap = 0 ⇔ every expression has departure 0. | The gap closes exactly when everything sits on the surface. |
| P4 | Under the shadow rule, one far expression enlarges only its own shadow. Under the hull rule, it can enlarge the region between itself and every other expression. | The shadow rule is less dominated by one outlier. |

**Consequence for H1:** under either rule, H1 (the gap is never zero) holds exactly when, at every moment, at least one expression sits strictly off the surface.

**What it adds:**
- the first computable gap;
- a link between single departures and the aggregate gap that P2 makes one-directional;
- a sharp reading of H1 in terms of expressions.

**What it requires:**
- a selected drawing rule. §12 keeps it open, so this would be a *candidate*, as Will's cylinder is a candidate normalization (G11/S45);
- bounded departures, for finite volume.

**Conflicts:** none, if it is kept a candidate and not theory.

**Costs:**
- Convexity fills hollows, which the theory may want to see.
- The rules ignore how many expressions sit at a place, i.e. multiplicity.
- Alpha shapes (PW12) would follow hollows, at the price of a chosen radius.

**Status:** PROPOSED, as candidates only.

---

## E4. A sufficient condition for H1

**Plain.** Suppose moments run continuously and the gap changes smoothly, at a rate that never changes infinitely sharply as the gap changes. Then a positive gap can approach zero but never reach it. H1 then holds automatically. A gap reaches zero in finite time only if its rate law is infinitely sharp at zero, or if the gap jumps.

**Formal (a conditional theorem; it selects no law):**

```
Moments ≅ an interval of ℝ                     ADDED (application choice under S46)
g : moments → ℝ≥0, differentiable               ADDED: the gap changes smoothly
g′(t) = f(t, g(t))                              the gap's rate depends only on the moment and the gap
|f(t,a) − f(t,b)| ≤ L·|a − b|                   the rate changes at most proportionally as the gap changes
f(t, 0) ≥ 0                                     at zero gap, the gap cannot turn negative (T9)
Theorem: g(t₀) > 0 ⇒ ∀ t ≥ t₀, g(t) ≥ g(t₀)·e^(−L(t−t₀)) > 0     H1 on [t₀, ∞)
```

**What it adds:**
- A precise boundary between "approached, never reached" and "reached in finite time".
- A test in terms of records. Over equal windows, the *fraction* of the gap removed stays bounded below 1. A history in which the fraction removed per window climbs toward 100% as the gap shrinks is the signature of a non-Lipschitz law (HYPOTHESES HY1).
- A Lean target: Mathlib has Grönwall's inequality.

**What it requires:**
- continuous moments and a smooth gap (application choices);
- the gap having a rate law of its own. In general the gap's rate may depend on more than the gap. The theorem then needs f's dependence on the gap to be Lipschitz, uniformly in the rest.

**Conflicts:** none.
- It is a conditional result, not a selected driving law (S27), and its assumptions do not enter the general theory (S31).
- The older record's decaying trajectory q(t) = q₀·exp(−τ∫a·u) (M13) is one member of this class (history).

**Status:** PROPOSED. **Proved in the research copy** of the Lean project (`lean-test/Obelisk/Research.lean`: `gap_lower_bound`, `H1_of_lipschitz`). It uses only Lean's standard axioms, and every condition is a hypothesis of the theorem. It is not in the approved project.

---

## E5. Stigmergy, stated formally

**Plain.** Work changes the shared state, and the state that work leaves behind is what decides the next work. Several agents can coordinate this way with no direct link between them: each responds only to the shared state.

**Formal (step-by-step moments; all ADDED):**

```
σ_{k+1} = F(σ_k, w_k)        the next state follows from the current state and the work done in the step
w_k = Π(σ_k)                 the work done at each step is decided by the state at that step
Stigmergy(F, Π) :⟺ Π is not constant ∧ F depends on w
                             work changes the state, and the state changes later work
Shared:  w_k = (Π_g(σ_k))_g  each agent g's work depends only on the shared state (indirect coordination)
```

**What it adds:** it makes the retained conjecture (S34, S37) statable and testable. It matches Heylighen's general definition (PW23): the trace left by an action stimulates a later action.

**What it requires:**
- **a form for work.** The theory has none (S34, S41; LEAN.md §4: "They cannot be stated until work and motion have a form"). That form is Will's decision;
- a form for the governing dynamics (F), which stays unselected (S27). E5 states a *property* of dynamics, not a law.

**Conflicts:** none, provided F and Π stay unselected.
- Careful with words: "work as an input to F" would borrow the input/output axis words, so the gloss says "the work done in the step".

**Status:** PROPOSED. Blocked on Will's decision about work's form.

---

## E6. Directional circulation as winding around the axis

**Plain.** If an agent's reference is a cycle (E1), its expressions may travel around the central axis as they cycle. The net number of turns per cycle is a whole number. When it is not zero, the agent circulates: it moves through the directions global, output, local, input in order, or in the reverse order.

**Formal:**

```
θ_g(s) := aggregate direction of x_g(s)            ADDED: e.g. a circular mean of the expressions' directions
wind(g) := (1/2π) · Σ over one cycle of Δθ_g      net turns per cycle (an integer)
Circulates(g) :⟺ wind(g) ≠ 0
```

**What it adds:** a geometric meaning for "directional circulation" (S34), built on the true-scale direction (G29/S49).

**What it requires:**
- E1;
- an aggregate direction (ADDED). It is undefined when the expressions' directions cancel.

**Conflicts:** none known.

**Status:** PROPOSED.

---

## E7. Theorems the rulings already imply (no new theory)

These follow from the approved definitions alone (PRIOR-WORK, DERIVED). They are candidates for the Lean project.

| # | Statement | Plain | Source | Lean (research copy) |
|---|---|---|---|---|
| E7a | `cone ⊆ S → vol(S Δ cone) = residualVolume`; `|gap σ₁ − gap σ₂| ≤ vol(S₁ Δ S₂)` | The gap is a distance to the cone, and it changes by no more than the state space moved. | PW11 | **Proved:** `symmDiff_cone_eq_residual`, `residualVolume_eq_symmDiff`, `gap_change_le` |
| E7b | For 0 ≤ h ≤ 1: departure = √2 · (distance to the cone extended beyond the base) | Departure is a true distance, up to √2. | PW9 | Numerical check only |
| E7c | At every height the room's slice has the area of the unit hemisphere's slice; the room's volume is 2π/3 | The room under Will's cylinder has a hemisphere's slices. | PW1 | **Proved:** `room_slice_eq_hemisphere_slice`, `volume_hemisphere`, `volume_room_eq_hemisphere` |
| E7d | The dual of the slope-k round cone is the slope-1/k cone; only k = 1 (45°) is self-dual | The 45° cone is its own dual. | PW2 | **Proved:** `dual_roundCone`, `dual_roundCone_one`, `selfDual_iff`, `mem_cone_iff_roundCone` |
| E7e | departure = −λ_min of the point's 2×2 matrix | Departure measures distance from positive semidefiniteness. | PW3 | Numerical check only |

All proofs build in `lean-test/` with no `sorry` and only Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The approved project in the formalization folder was not modified.

**What it adds:** proved facts, with no assumptions added.

**What it requires:** Will's word to put them into the formal files. Three of the five are already proved in the research copy.

**Conflicts:** none.

**Status:** PROPOSED.

---

## E8. A reference that drifts (queued)

**Plain.** An agent's reference state may itself move slowly over moments, as in allostasis and rheostasis (PW20).

**Formal (sketch):** replace the fixed R with R(s), which changes more slowly than the pattern returns to it.

**Requires:**
- a comparison of timescales (ADDED);
- a way to tell a drifting reference from a failing agent.

**Conflicts:** it changes S48's wording.

**Status:** PROPOSED, queued behind Q1.
