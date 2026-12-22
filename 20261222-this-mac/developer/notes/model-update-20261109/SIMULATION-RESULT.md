# Simulation check of the minimal law: result

Agent-written 2026-11-09 (CST).

**What was run.** The plan is `SIMULATION-PLAN.md`; its sha256 (e10dcdba…28ee3, in `SIMULATION-PLAN.sha256`) was checked just before the run. The law is `MINIMAL-LAW.md` revision 1, with code in `py/minimal_law.py` and `py/sim_check.py`.

**When.** The declared runs R0 to R3b ran once, at 10:14:55 CST. Outputs are in `sim-run/results.json` and `sim-run/deposits.json`.

**Not done.** No data were used, nothing was fitted, and the model folders were not touched.

## 1. The declared result: all three facts fail

| Criterion | Result | Numbers |
|---|---|---|
| F1, one turn round the loop (R1) | **Fails** | Only the outer quadrant has any excess. Input, inner and output have none, so they have no peak. |
| F2, countermovement after attention (R1) | **Fails** | The counter cells emitted nothing extra. |
| F3, more persistence under a high outside load | **Fails** | p(R3) = 0.0 against p(R1) = 0.5, on 2 extra deposits in each run |
| Sanity: no cell leaves reality | Holds | No exits in any run |
| Sanity: the law's invariant tests | Hold | 9 of 9 at the time of the run. A 10th, M10, was added after the run to lock the finding below. |

**What happened in R1.**
- The triggered cell P0 emitted 2 deposits, at depths 1.00 and 2.72, and no other cell emitted any.
- R0, where activation is given as drafted, and R2, with no loop drive, behaved the same: only P0 emitted. That was declared in advance as expected for R0 and R2.

## 2. Why: the cells drift out of each other's reach

The first suspect was that the trigger was too weak to spread. That is not the cause.

**The scan (exploration, after the declared run).**
- I raised the cascade strength η from 0.15 to 0.5, 1 and 2, with a loop drive of 0.5 and of 2: six settings in all (`sim-explore/scan.json`).
- In every setting, no cell outside the outer quadrant emitted anything extra.

**The cause is exact geometry.** A cell that holds its place on a level of reality moves steadily downstream and outward, and the cells beside it do the same. So they draw apart faster than their signals can close the gap. Proposition L4 shows the consequence: a signal can reach a steady cell only if that cell lies inside the sender's window, and steady cells' windows narrow as they go.

**The worked numbers** (`py/test_minimal_law.py`, test M10; picture in `sim-run/why-the-loop-cannot-turn.png`):
- Suppose the trigger cell sends at depth 0.6, the moment of the trigger, at level σ = 1. Its window is then 59°.
- The neighbour 30° round hears it at depth 1.80 at the earliest. By then that neighbour's own window is 29°, under 30°, so nothing it sends can ever reach the next cell.
- A cell 60° away is never reached at all.
- The relay therefore stops after one hop, whatever the strength of the cascade.
- In the declared run P0 first emitted at depth 1.00, and that signal reaches its neighbour only at depth 3.73, after the run had ended.

**Two smaller points from the scan.**
- F2 "passed" at the stronger settings, but only because the counter cell C0 starts at the same place as P0, so it reads P0's deposits at once. That is not a mechanism.
- F3 came out mixed, on one to three deposits per run. Neither tells anything.

## 3. What this means for the law

The failure is not a setting. It follows from three things holding together:
1. **Influence travels along the downstream order.** This is the premise P-Sig.
2. **Cells in reality hold their levels.** This is the holding term, which is what keeps "the edges never really meet" true for each cell.
3. **Reality is the outside** (his ruling of 08:44).

Under these three, cells that keep their places lose touch with one another, the way observers in an expanding space lose sight of each other over a horizon. A movement's loop cannot turn by cells persuading their neighbours.

So for the law to produce a turn round the loop, one of these has to give.

**1. Persuasion runs over reality's own moments, not along depth.**
- The model's own premise text already says "Depth is the order of derivation from A, not calendar time" (FORMAL-MODEL §13.1, S10).
- The law instead let depth do the work of moments for reality's cells. If persuasion runs over reality's own moments, the law needs a separate moment index for reality.
- R3's staleness and L4's audience would then lose their geometric grounds. They would need a finite speed of communication of their own, to be measured.

**2. Cells do not hold a fixed separation from A.** For example, their upkeep could hold some other quantity. Then cells drift, and each crosses into the order in the end, which C-036 allows as "leaving". This changes what holding a place means.

**3. The loop turns through the order, not between cells.** As things stand this is blocked too. R8(e) lets only the order's deterministic part act at once. Registered deposits act only through totals that travel no faster than signals, and A's imprint carries no news of an event.

**The question this leaves, which only he can rule:** does persuasion between cells travel along the cone's downstream order (depth), or does it run over reality's own moments, separate from depth?

## 4. Files

- `SIMULATION-PLAN.md` and `SIMULATION-PLAN.sha256`: the plan, frozen before the run.
- `sim-run/results.json` and `sim-run/deposits.json`: the declared runs.
- `sim-explore/scan.json`: the exploration, labelled as such.
- `sim-run/why-the-loop-cannot-turn.png`: the picture of section 2.
- `py/minimal_law.py`, `py/sim_check.py`, `py/test_minimal_law.py` (10 tests).

**Wording corrected 2026-11-09 10:58 CST.** Billy: "also remember that we're modeling across moments (of ____) rather than definitionally across time". Where this file said "time" for reality's dynamics ("its own time", "reality's own time", "ordinary time"), it now says "moments". The moment index is a variable he has not yet named, not calendar time by definition.
