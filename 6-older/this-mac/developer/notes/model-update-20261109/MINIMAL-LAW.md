# The minimal law (draft)

Agent-written 2026-11-09 (CST), on Billy's order "Draft them" (his pick of the button "Draft them", answering "Draft the measurement map and minimal law now?").

This is a draft for his approval. Nothing in it is fitted, and nothing is adopted. Scoring it on data goes through the ml-pipeline gates with his words at each gate. It builds only on:
- the results R1 to R9 of `notes/model-update-20261109/THE-THREAD-PROVED.md`;
- the Obelisk parts checked in `notes/model-update-20261109/USEFUL-FROM-OBELISK.md`.

**Checks.** `notes/model-update-20261109/py/minimal_law.py` is a reference implementation in the standard library. `notes/model-update-20261109/py/test_minimal_law.py` holds 9 tests, all passing; they check the propositions of §3.

**Revision 1, 2026-11-09, made before the simulation ran.**
- The first draft let activation (salience) do the work of holding a cell's place (C3). Under that, every quiet cell would fall out of reality.
- That contradicts his C-036, "people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down": quiet is maintained configuration.
- So holding work is now a separate quantity, upkeep m: the cell's routine loops.
- Activation a is salience (W-082). It scales the order's pull, the turning, the loop drive and the deposits.
- A cell leaves reality when its upkeep stops, not when its salience is low.
- The computed-activation rival (§4) is now written out, because the simulation needs it. They show the law is well defined and keeps its theorems. They test nothing about data.

## 0. The law in plain words

**Holding a place in reality takes work.**
- A cell in reality that keeps its separation from the axiom has to keep working, the way a rocket has to keep firing to hover above a horizon.
- In the geometry, a cell holding a fixed separation σ from A is a uniformly accelerated observer, at proper acceleration 1/σ. Its worldline is one of reality's levels (Rindler 1966).

**A cell that holds its place:**
- comes ever closer to its setpoint on the cone, with its gap shrinking as e^(−τ/σ), where τ is its own count of moments;
- never arrives;
- can never be reached by any signal from the order. The cone is its horizon.

**A cell that stops working falls into the order in a finite number of moments.** This is your "loops all the way down" (C-036): a cell whose loop stops leaves reality. What it carried is registered in the order, which only gains.

**Everything else a cell does is a small set of pushes on top of holding its place:**
- the pull of the order's total, read exactly through the field (R8);
- turning toward where its own picture of the order says the content lies (R3);
- a push round the exchange loop (a rival version leaves it out);
- depositing its work at its setpoint, where its acts become facts of the order (R9, R2(b));
- trading pictures with cells whose windows it shares, if both are persuadable (R7).

**New result (L4): a cell's window is exactly its audience.** A signal sent from a place in reality can ever reach a cell holding its level only if that cell faces a direction inside the sender's window. So cells facing parts of the loop more than 90° apart can never persuade each other directly while they hold their places.

## 1. Premises and choices

**Premises, from THE-THREAD-PROVED.md §1:**
- P-L, the light-cone reading;
- P-Sig, signals travel downstream;
- P-Det, the order is deterministic;
- P-Q1, reality is the outside.

**Choices made in this draft.** Each one has a rival in §4, and each is his to rule or for the data to decide.

| Id | Choice | Why | Rival |
|---|---|---|---|
| C1 | A cell's moments are its proper time τ along its worldline | It is the only clock every observer agrees on; D-9 is open | v8's activation clock, ds = (k₀ + k₁a) dt |
| C2 | Activation a ∈ [0, 1] is given from outside, per cell, as a function of moments | W-055 keeps activation given from outside; D-11 is open | activation computed by the law |
| C3 | Holding a place is done by upkeep m ∈ [0, 1], the cell's routine loops. Activation a ∈ [0, 1] is salience, a separate quantity (revision 1). | C-036 ("loops all the way down": quiet is maintained configuration); W-082 (activation is the salience of A) | activation does the holding (draft 0); activation as a clock only (v8) |
| C4 | The field a cell feels is the order's total as reality reads it at the cell: A's imprint, plus every deposit whose emission is upstream of the cell, falling as 1/(2πρ) | R8(a), (d), (e): exact once causally available, and never a signal | no field |
| C5 | A cell's stance s ∈ [−1, 1] signs how it takes the field | The coding keeps stance separate from departure (Obelisk reader); W-082 allows high activation in either stance | field felt without sign |
| C6 | A cell's picture Π is its estimate of how the order's content lies by direction; it changes only by persuasion | R3, R7; P-S, which is still to rule | persuasion plus witnessing |

## 2. The law

**State of the world.**
- The order: A's imprint Q_A, and the list of deposits. Each deposit has an emission event in reality, a landing point on the cone and a direction. The order only gains.
- Reality: cells K, each with:
  - position x_K and unit velocity u_K, with ⟨u, u⟩ = −1;
  - activation a_K(τ), given;
  - stance s_K;
  - persuadability π_K;
  - picture Π_K;
  - its history, its memory of past states.

**Derived for each cell, from R9:**
- separation σ_K = √⟨x_K, x_K⟩;
- direction θ_K;
- setpoint s*_K = ((D + ρ)/2)(1, u_θ);
- gap g_K = (ρ − D)/√2;
- window α_K = arccos(D/ρ).

**Motion.** Each cell follows a timelike worldline: dx/dτ = u, du/dτ = P_u F, where P_u F = F + ⟨F, u⟩u keeps the acceleration orthogonal to the velocity. The push F has four terms:

```
F = m_K x_K / σ_K²                                   hold its place      [C3; C-036; R4; R9(d)]
  + κ_E a_K s_K E_K(x_K)                              the order's pull    [C4, C5; R8]
  + β a_K sin(φ(Π_K) − θ_K) e_θ                       turn to its picture [C6; R3; his T5 "orient itself about"]
  − γ a_K e_θ                                         loop drive          [P1 of the horizontal-plane proof; rival γ = 0]

E_K(x) = [Q_A + Σ{w_d : emission of d upstream of x}] / (2π ρ) · (radial unit, in the lateral plane)
φ(Π)   = direction of Σ_k Π_k e^{iθ_k}, the lean of the cell's picture
e_θ    = (0, −sin θ, cos θ), the turn round the axis (loop order is decreasing θ)
```

**Deposits (stigmergy).** A cell emits content at rate r·a_K per moment. Each unit is emitted from x_K and lands at its setpoint s*_K by a light ray, in the cell's sector [R9(a, b); R2(b); stigmergy, `sources/primary/later-current-position.md:259`].

**Pictures (persuasion).** For each other cell J, K reads J's state at the latest event of J's history that is upstream of x_K. K updates by dΠ_K = κ_P π_K π_J (Π_J^ret − Π_K) dτ, but only if:
- that event exists, which is causality (R2, R3);
- the two cells' windows overlap there, |θ_J − θ_K| < α_J + α_K, which is shared reference (R9; Davidson's triangulation).

The product π_K π_J is zero if either cell is unpersuadable [R7(a), (c)]. It is the simplest form meeting R7, and the rivals in §4 replace it.

**Exit.** A cell that reaches the cone leaves reality. Its content (weight w_exit) is registered, emitted from its last place in reality [C-036; R8(b)].
- In the code, reaching the cone means σ < 10⁻⁴. That is a numerical stand-in for the law's condition.
- The code also takes substeps, so that rapidity changes by less than 0.02 per substep.

## 3. What the law provably keeps

**L1. Holding a place is exact.** With upkeep m_K = 1 and no other push, a cell started on its level stays on it. Its gap shrinks as g(τ) = g(0)·e^(−τ/σ), and its direction is fixed.
- *Proof.* The level worldline is x = σ(sinh t, cosh t·u). Then u = (cosh t, sinh t·u) is orthogonal to x, and du/dτ = x/σ², since dτ = σ dt. The push x/σ² is already orthogonal to u, so P_u leaves it unchanged, and the solution is unique. The gap is (ρ − D)/√2 = σe^(−t)/√2 with t = τ/σ.
- *What follows.* The closing rate is −g/σ, proportional to the gap. That meets Obelisk's `positive_gap_barrier` exactly, so the gap never reaches zero. His "the edges never really meet" holds for every cell that keeps working.
- *Check.* `test_M1_…`: over 8 units of depth (about 2.2 of the cell's own moments, at σ = 0.8), the separation is constant to 6 places, and the gap ratio matches e^(−τ/σ) to 5.

**L2. Stopping is leaving.** With upkeep m_K = 0 and no other push, a cell enters the order in a finite number of moments.
- *Proof.* The worldline is a straight timelike line, x(τ) = x₀ + τv with v_D > |v⊥|. Then D − ρ ≥ (D₀ − ρ₀) + τ(v_D − |v⊥|), which becomes positive once τ > (ρ₀ − D₀)/(v_D − |v⊥|).
- *Check.* `test_M2_…`: the cell exits; the order's total rises by its weight; the deposit is emitted from reality.
- *Not proved.* For 0 < m < 1, exit is seen in runs but not proved in general.

**L3. No signal from the order, and none faster than light.**
- Every worldline stays timelike, because P_u keeps ⟨u, u⟩ = −1, and every step is causal.
- The field and the pictures read only events upstream of the cell.
- So R2, R3 and R8(e) hold by construction.
- *Checks.* `test_M3_…`: timelike, causal steps; the order only gains; every deposit is emitted from reality. `test_M5_…`: two runs differ only in whether J deposits. A second cell K stays identical, bit for bit, until J's first emission is upstream of K, and differs only after that.

**L4. The window is the audience (new).** Let e be an event in reality, and let a cell hold its level σ in direction θ, so that its worldline is q(t) = σ(sinh t, cosh t·u_θ). Then e is ever upstream of the cell exactly when |θ − θ_e| < α(e), apart from the boundary case. In words: the sender's window is the set of directions of steady cells it can ever reach.
- *Proof.*
  - Write a = ρ_e cos(θ − θ_e) and b = D_e. Then ⟨q(t) − e, q(t) − e⟩ = σ² + σ_e² − 2σ(a cosh t − b sinh t).
  - Being upstream persists along a future-directed worldline: if e ≼ q(t₁), then e ≼ q(t) for all t > t₁.
  - So e reaches the cell at some time exactly when it reaches all late events, that is, when the expression is ≤ 0 for large t.
  - Its leading term is −σ(a − b)eᵗ. That is negative for large t if and only if a > b, which is cos(θ − θ_e) > D_e/ρ_e = cos α(e).
- *Consequences.*
  - α ≤ 90°, with equality only at A's level. So steady cells facing parts of the loop more than 90° apart can never signal each other. Input and output are 180° apart, and so are inner and outer.
  - A steady cell's window narrows as it nears its setpoint (cos α = tanh t). So the closer a cell gets to the ideal, the narrower the audience its new signals can reach.
  - Two-way persuasion between steady cells needs each to lie inside the other's window at the moment of sending.
- *Check.* `test_M8_…`: 400 random events and directions, away from the boundary. The criterion matches the exact causal test every time. A numerically stable form is used where coordinates grow past 10¹⁴.

**L5. The order only gains, and deposits land on setpoints by light.**
- *Proof.* Content is added and never removed. Each deposit's landing point is s*(x), which by R9(a) lies on the cone and is joined to x by a light ray.
- *Checks.* `test_M3_…` and `test_M4_…`.

**L6. Persuasion needs both cells persuadable, and a shared window.** If π_K = 0 or π_J = 0, J never changes K's picture. If their windows miss each other, there is no update either. R7 and R9's overlap are kept.
- *Checks.* `test_M6_…` and `test_M7_…`.

## 4. Rival versions, to be compared on data

Each rival removes or replaces one term. The comparison is the empirical part: what the data decide, not what he has to rule.

| Rival | Change | Tests |
|---|---|---|
| No holding | Activation only as a clock; no holding term (v8's choice) | C3; L1, L2 |
| Activation computed | Salience is a state: it decays to a baseline a0 over τ_a moments, and rises by η for each unit of another cell's deposit that becomes upstream of the cell (capped at 1). A trigger sets one cell's salience. | C2, D-11 |
| No field | κ_E = 0 | R8's first-order influence |
| No orientation | β = 0 | T5, "orient itself about" |
| No loop direction | γ = 0 (undirected) | P1. The BLM event study preferred undirected; the four-movement test does not stand (D-3). |
| Witnessing | Cells also update from deposits they can see, without persuasion | P-S |
| Perceived ≠ actual | Uptake uses the receiver's estimate of π_J | R7(d) |
| Lossy pictures | Pictures decay without input | Information preservation |
| Additive persuasion | π_K + π_J instead of π_K π_J | The form of the coupling |
| Bounded confidence | Hegselmann–Krause (2002): update only within a set distance | Obelisk's coded rival (M5.3 of the search) |
| Persistence | Nothing changes | Must be beaten |

## 5. Predictions that can fail

These come from the law, or directly from R1 to R9 where marked.

1. **Totals are not stale; details are** (R8). Cells respond to the order's total as soon as the deposits that make it are upstream of them. They respond to its arrangement late, through pictures.
2. **Unpersuadable sources move no one, however loud** (R7). Stance changes do not follow exposure to sources whose outputs never vary with events.
3. **Far-apart directions never persuade each other directly** (L4). Influence between cells facing parts of the loop more than 90° apart runs only through the order (field and deposits) or through cells in between. A cell's direct audience narrows as its gap closes.
4. **Stopping is absorption** (L2). Cells whose upkeep stops leave reality, and their content registers as fact. Low salience alone does not do this (revision 1). Cells close to the cone need the most upkeep to stay; acceleration 1/σ is largest for small σ.
5. **The gap closes like e^(−τ/σ) for steady cells** (L1): slowly, and never to zero.
6. **Countermovement without a countermovement cell.** Cells of opposite stance read the same field and pull opposite ways. Cells with old pictures turn toward where the content used to be. There is no hand-placed fifth cell (v8's C).

## 6. Parameters (declared, none fitted)

| Symbol | Meaning |
|---|---|
| Q_A | A's imprint, the order's starting total |
| κ_E | how strongly a cell feels the order's field |
| β | how strongly a cell turns toward its picture's lean |
| γ | loop drive (rival 0) |
| r | deposit rate per unit of activation |
| κ_P | persuasion rate |
| w_exit | content registered when a cell leaves |
| m_K, a_K(τ), s_K, π_K | per-cell upkeep, activation (given), stance and persuadability, all measured (MEASUREMENT-MAP.md) |
| a0, τ_a, η | computed-activation rival only: baseline salience (the outside load), decay time, rise per unit read |

## 7. What this draft does not settle

- **The clock (D-9)** and **activation given or computed (D-11):** C1 and C2 are choices with rivals.
- **What the field's units count:** what one unit of content is. This is in the measurement map, and it is his ruling.
- **For 0 < m < 1, whether every cell eventually exits:** seen in runs, not proved.
- **The cone's shape (D-5):**
  - L2, L3 and L5's causal parts, and L6, hold for any shape.
  - L1, L4 and R9's formulas use the round section.
- **Whether the law can produce the basic facts at all.** That is the next step: a simulation with every parameter declared before it runs, needing no data and no fitting. It asks for:
  - one turn round the loop after a trigger;
  - countermovement after attention;
  - persistence when the outside load is high (2020).

  If it cannot produce these, the law is wrong before any data are touched.

## Sources

- W. Rindler, "Kruskal space and the uniformly accelerated frame", Am. J. Phys. 34 (1966) 1174, doi:10.1119/1.1972547: uniformly accelerated observers and their horizon. Checked in OpenAlex.
- N. E. Friedkin, E. C. Johnsen, "Social influence and opinions", J. Math. Sociol. 15 (1990) 193, doi:10.1080/0022250x.1990.9990069: anchored influence, background to the picture update. Checked in OpenAlex.
- R. Hegselmann, U. Krause, "Opinion dynamics and bounded confidence models, analysis, and simulation", JASSS 5 (2002): the bounded-confidence rival. OpenAlex match "likely".
- Obelisk parts with paths: `USEFUL-FROM-OBELISK.md` §2 (C-036, `positive_gap_barrier`, stigmergy, W-055, W-082).
