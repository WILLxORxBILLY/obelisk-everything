# The rebuilt law as an activation field: simulation plan, declared before any run

Agent-written 2026-11-09 (CST), on Billy's order "Rebuild and rerun" (his pick of the button "Rebuild and rerun").

**What is rebuilt.** The point cells of `MINIMAL-LAW.md` are replaced by activation fields over fixed cells, running over moments, as `wave-pass/SYNTHESIS.md` §5 calls for. Two rival families are run:
- **C**, a classical threshold field;
- **P**, a phase-bearing Dirac walk.

**What is checked.** The same three facts as `SIMULATION-PLAN.md`:
- F1, one turn round the loop after a trigger;
- F2, countermovement after attention;
- F3, more persistence under a higher outside load.

No data are used and nothing is fitted. The plan is frozen by its sha256, recorded in `FIELD-SIMULATION-PLAN.sha256` before any run. Each run is done once.

## 1. What is common to both families

**The space.** One level of reality, as a ring of N = 24 fixed cells round the compass (P-Dom, the flat annulus, one level).
- Cell j sits at direction 15°·j.
- Outer is j = 0, output is j = 6, inner is j = 12 and input is j = 18.
- The loop runs outer → input → inner → output, which is decreasing j.
- The funnel, and depth as a second dimension, are not run here (§6).

**Moments.** s = 0, 1, …, 300, an integer index whose name is left blank, as Billy put it.
- Every update at moment s + 1 reads only states at moment s, and only from cells 0 or 1 apart.
- So influence moves at most one cell per moment: a strict cone (P-Sig′).

**The order.** It holds A's imprint, Q_A = 1, and every deposit, and it only gains (R8(b)).
- **How cell i reads the order** (R8, retarded): Q_read(i, s) = Q_A + Σ_j C_j(s − d(i, j)).
  - C_j(t) is cell j's total deposits up to moment t.
  - d is the distance round the ring.
- **What is newly read** is ΔQ_read(i, s) = Q_read(i, s) − Q_read(i, s − 1).

**The trigger.** At moment s = 10, an event at the outer cell j = 0.

**Quadrants** (by cell):
- outer: j ∈ {21, 22, 23, 0, 1, 2};
- output: j ∈ {3, …, 8};
- inner: j ∈ {9, …, 14};
- input: j ∈ {15, …, 20}.

## 2. Family C: the classical threshold field (the default)

**Two species on the same 24 cells:**
- the movement, M, stance +1;
- the counter, K, stance −1.

**Each cell of each species has three variables:**
- activation a ∈ {0, 1};
- a refractory count;
- fatigue F ≥ 0.

**The update for species X at cell i, from moment s to s + 1:**
- **Input:** u = w_f·a_X(i+1, s) + w_b·a_X(i−1, s) + G + I_X(i, s) + D_X(i, s).
  - **The coupling term.** This is the meld, or cable, coupling within a species. Cell i + 1 is cell i's upstream neighbour in loop order. Then w_f = 1.5 and w_b = 0.5 when χ = 0.5, and w_f = w_b = 1.0 when χ = 0.
  - **G** is the outside load.
  - **I** is the trigger: 2.0 into M at cell 0 at s = 10, and nothing into K.
  - **The order's drive.** D_M = κ_E·ΔQ_read(i, s), with κ_E = 0.05: salience rising with newly read content (W-082, R8). D_K = κ_K·ΔQ^M_read(i, s), with κ_K = 0.5: the counter rises with newly read movement content only. This is the declared reaction mechanism.
- **Firing:** a_X(i, s + 1) = 1 if u ≥ θ + F_X(i, s) and the refractory count is 0. Otherwise it is 0. θ = 0.9.
- **After firing:** refractory for R = 3 moments.
- **Fatigue:** F(s + 1) = F(s)·(1 − 1/τ_F) + φ·a(s), with τ_F = 100 and φ = 0.15.
- **Deposits:** each firing deposits 1 unit into the order, from its cell, in that moment.

**Why these values (declared, not tuned):**
- **w_f = 1.5 ≥ θ > w_b = 0.5.** A single upstream active neighbour fires a cell; a downstream one alone cannot. That is the chiral term W2 proves is needed for a direction.
- **The rival χ = 0.** It has w = 1.0 ≥ θ both ways.
- **Fatigue.** A wave with no load should fade after several laps. In the record, surges faded in calm years, and persistence rose with background tension (exploratory; PROOF-DYNAMICS §13). For an unloaded steady wave, fatigue approaches φ/(1 − 0.99²⁴) ≈ 0.70 > w_f − θ = 0.6, so it dies. A load of G = 0.3 keeps u ≥ θ + F, so a loaded wave does not die.
- **Loads.** G = 0.3 stays below θ, so there is no spontaneous firing, and w_b + G = 0.8 < θ keeps the backward block.
- **κ_K = 0.5.** A counter cell fires once 2 or more units of movement content arrive in one moment.

**Runs:**

| Run | χ | G | Trigger |
|---|---|---|---|
| C1 | 0.5 | 0.0 | yes |
| C1b | 0.5 | 0.0 | no |
| C2 | 0.0 | 0.0 | yes |
| C2b | 0.0 | 0.0 | no |
| C3 | 0.5 | 0.3 | yes |
| C3b | 0.5 | 0.3 | no |

## 3. Family P: the phase-bearing Dirac walk on the ring

**The law.** The 1+1 Dirac quantum walk of W1 (`wave-pass/code/W1/walk.py`), on the 24 cells.
- **Coin angle:** θ_x = θ0 − g·2 Re(conj(R_x)·L_x), the scalar (Gross–Neveu type) self-coupling of W1 check 3(c), with θ0 = 0.2 and g = 2.0.
- **Gauge phase per link:** a = Φ/N.
  - Φ = (Q_A + Σ deposits)/κ, with κ = 1. This is the Chern–Simons premise, P-CS: the order's total acts as enclosed flux.
- **Deposits** follow the mean-field reading: 1 unit per moment times the total density, emitted in proportion to each cell's density.

**The trigger.** At s = 10, a normalised amplitude is placed at cell 0, and the walk runs from there.
- **P1:** a symmetric spinor, R = L = 1/√2.
- **P2:** a chiral spinor, R = 0 and L = 1. L moves to lower j, which is loop order. Here the direction is put in by the starting condition.

**What the family cannot express.** The walk is closed and unitary: it has no load, no fading and no second species. So F2 and F3 are recorded as not expressible in this family as specified. That is a result, not a skipped check.

## 4. What is measured

- **Activity per quadrant per moment:**
  - for C, the number of firing cells (M and K kept separately);
  - for P, the density Σ|ψ|² over the quadrant.
- **First arrival in a quadrant after the trigger:** the first moment s ≥ 10 at which the quadrant's M activity is ≥ 1 for C, or its density is ≥ 0.01 for P.

## 5. Pass criteria, fixed now

**F1, one turn round the loop.** Both of:
- the first arrivals come in strict loop order, outer < input < inner < output, with no ties;
- the turning is sustained: for C, M activity is present in all four quadrants within the moments 58 to 82 (two laps after the trigger). P is unitary and is sustained automatically.

F1 is evaluated for C1, C2, C3, P1 and P2.

**F2, countermovement after attention (C1).** Both of:
- K's first activity comes strictly later than M's first activity;
- K's total activity is greater than 0.

**F3, persistence under load.** p is the activity of M and K at moments ≥ 110, divided by their activity at moments ≥ 10. F3 passes if p(C3) > p(C1).

**Expected, and not evidence.** These follow from the declared structure, and are stated now so that they are not read as findings:
- C1 passes F1, because the chiral term blocks the backward wave.
- C2 fails F1 with a tie between input and output, because the two waves are mirror images (W2).
- P1 fails F1 with a tie between input and output (W1, item 9).
- P2 passes F1, because the direction is in the starting condition.
- F2 is expected by construction of the reaction mechanism. The check is whether the counter actually reaches threshold.
- F3 is expected from the fatigue principle and the loads.

**What is open.** The law has interacting parts: two species, retarded reading of the order, fatigue, refractoriness and the load. Nothing above guarantees they do not interfere, for example by firing spuriously or blocking a wave. The run decides.

**Sanity.**
- The runs without a trigger show no activity.
- P keeps its norm to 1e-9, and keeps nothing outside the light cone.
- The law's invariant tests pass.

## 6. What this does not test

- The funnel, and the direction along depth (`wave-pass/SYNTHESIS.md` §2).
- Pictures and attributed persuasion (R7). On one ring with one stance per species there is no sender to attribute, so only the meld is exercised.
- Any data.
- What the moment index is.
