# L2 recovery in a synthetic cell world: scope

**Status: scoped with Will on 2026-10-22; not started.** Nothing has been built or run. This is a new, narrow study and does not reopen the canceled ML-5/ML-6 or the MR candidates. It reuses only MR-1.0's method: seeded synthetic worlds, an exact hidden target, and recovery checked against that target.

## Question

In a small synthetic world of cells around one A, where we set each system's activation ourselves, can L2 be recovered from what an instrument measures relative to A? If so, how well, and from how many moments? Where it cannot, is that because different worlds produce identical observations (the measurement idea fails), or because the learner is too weak?

This is about whether an instrument could supply L2. It does not change S44 (the theory receives L2 and never computes it), and it adopts no definition of activation for Obelisk. The toy definitions below are engineering choices for this study.

## Will's choices (2026-10-22, selected from options)

- Activation: **aim alignment** as the main target, with **directed intensity** run alongside it as a second world.
- Aggregation from cells to L2: **compare several rules**.
- Observables: **measured from A, plus heights**.

## Toy world

- One A at height 1. Cells have positions in 3D (horizontal plane plus height) and keep their identity from moment to moment. A declared stand-in cone with its apex at A keeps cells out ("nothing can be placed inside the cone"). This is not a claim about Obelisk's cone geometry.
- Each cell has an **aim**: a direction plus an effort in [0, e_max]. The aim persists over the window, with slow drift. Each moment the cell's displacement is effort × aim direction, plus an **outside push**, plus noise. Separating aim from push is what allows high activation alongside negative L3: a cell can aim straight at A and still be carried away from it.
- Per-cell activation:
  - alignment α = max(0, cos of the angle between the aim and the direction to A);
  - directed intensity δ = α × effort / e_max.
- Aggregation to one L2 per window, each rule run as its own world: plain mean; activation-weighted mean (Σα²/Σα); maximum. All three stay in [0, 1].
- The exact L2 is computed from the hidden aims. It is never computed from observations.

## Observables (two instrument conditions)

1. **From A, plus height:** each cell's range from A, its horizontal bearing from A, and its height, at every moment. That fixes its full position.
2. **From A only:** range and horizontal bearing, with no height.

Caveat: if "direction from A" also included the vertical angle, height could be computed from it, and condition 1 would add nothing. Condition 2 is therefore defined with horizontal bearing only. Will should confirm this is what "measure from A" means.

## The crux: aim versus push

A cell's displacement is effort × aim plus the push. If the push is unknown and steady, any guess for the push can be offset by a matching change in every cell's aim. Exactly, without noise, L2 then **cannot be identified**, however good the learner is. So the study varies the push regime:

- **no push**: should give the best recovery, as a sanity check;
- **steady unknown push**: expected to be unidentifiable. This is a positive control, and the collision check below must catch it;
- **fluctuating push** (changes moment to moment while aims persist): time variation may separate the two, so recovery should improve as the window gets longer.

## Method

- Splits from disjoint seeds, as in MR-1.0. Cells per system N ∈ {8, 32}. Window T ∈ {2, 4, 8, 16} moments. Grid: 2 activation definitions × 3 aggregation rules × 2 instrument conditions × 3 push regimes.
- **Identifiability first:** build pairs of worlds that differ in L2 but produce identical observations, analytically wherever possible. A condition where such pairs exist is reported as unidentifiable, not as a learner failure.
- **Recovery:** a hand-built estimator (strip out the common push estimate, then read each cell's aim against A) and one generic learner (ridge regression on permutation-invariant features, plus a small NumPy neural network). Report error on held-out L2 against a tolerance of 0.05. That tolerance is a convention set in advance, not a calibrated value.
- One independent review of the finished result. No other gates or approval layers.

## Budget and boundaries

- Synthetic data only. Runs in this worktree; outputs go here under `records/runs/20261022-l2-recovery/`.
- Interpreter: arkenOS's lab Python (`.arkenos/envs/lab/bin/python`, 3.14, NumPy and SciPy, no scikit-learn), used as-is. Nothing is installed and nothing in the main checkout is edited.
- Every run finishes in minutes on this machine.
- No theory or carrier changes, no real data, nothing published.

## Open (for Will)

- Confirm the from-A-only condition: range plus horizontal bearing, no vertical angle.
- The stand-in cone's angle is arbitrary. It is unlikely to matter, but the study will say if it does.
