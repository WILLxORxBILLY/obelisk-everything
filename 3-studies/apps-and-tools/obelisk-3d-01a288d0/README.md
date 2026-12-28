# Obelisk in 3D

Open [Obelisk.html](Obelisk.html) in a browser. The file works offline. Drag to rotate, pinch or scroll to zoom, and press the play button to step through each construction. The Field button hides the 144 background examples. Select Meridian for a straight view of the square.

## Windows

The opening view plays two recorded Esbiko experiments through the same display rule. Click a timeline row to inspect a time and meridian. The miniature rods use the pendulum angles at the beginning of each window on fixed display pivots. The columns below show RMS angle on a square root scale. Changing the threshold or width recomputes the record. Use Save CSV to export that run.

Both 80-second runs use ten 1 m pendulums of 0.18 kg, released from rest. The first starts at 30° and all others at zero. The two parameter sets differ only in the connection switch. Esbiko supplies the dynamics. The chosen map assigns pendulum i to meridian i and selects Q at or above the RMS threshold, otherwise P. The angular layout does not connect pendulums 1 and 10.

The capture contains a full state every 2 seconds and overlapping trajectory samples from all ten channels every 20 seconds. An interrupted control changed parameters after 8 seconds and was excluded in full. The completed captures are [coupled](windows/coupled.json) and [uncoupled](windows/uncoupled.json). No session credentials are needed.

After checking duplicate readings, linearly interpolate in degrees to 12 Hz and round to seven decimal places. For each of 949 starts from 0 through 79 s, take the next 12 samples including the start, excluding the right endpoint. Compute the square root of their mean square for each pendulum. These overlapping windows share 11 samples with their neighbors.

At 1° the coupled run has 16 individual pairing changes, 9 distinct field patterns and at most 9 meridians simultaneously in Q. In 759 windows at least one of meridians 2 through 10 is in Q. In the uncoupled run only the first is ever in Q. These results depend on the chosen threshold and display rule. The endpoint lists are invariant by construction. For k meridians in Q, averaging the twenty sites gives (13 − k/5)/64.

[Summary](windows/summary.json) · [Both runs as CSV](windows/default.csv) · [Animated GLB](Obelisk.glb) · [Private 3dCMS scene](https://3dcms.info/?sourceId=src-693faa3e)

Run `python3 windows/compile.py` to rebuild the HTML from the template and the captured trajectories. Run `python3 windows/export.py` with NumPy to rebuild the coupled animation. Its step keys preserve every pairing change at 12 windows per second. The [Lean check](checks/lean-windows.txt) verifies the pointwise one-bit decoder for arbitrary schedules. The numerical trajectories and chosen mapping are separate from this proof. The browser test compares both default replays with all 18,980 CSV readings.

## Geometry

The displayed site starts at the v7 reference cell (3/4, 1/2). The radial and vertical setpoints are (1/2, 1/2) and (3/4, 1/4). The interior partner is (1/2, 1/4). Moving the sliders preserves 0 ≤ h < 1 and 1 − h ≤ r ≤ 1. Reducing height raises the radius to the new minimum when needed.

The supplied display chart sends (r, θ, h) to (r cos θ, r sin θ, h) in ℝ³ with an orthographic camera. The display uses a deterministic illustrative sample with a golden-angle turn, plus boundary guides. None of these angles or sampling weights is forced by the metric-free definitions. The steps reveal a construction. They imply no dynamics.

## Pairing test

The admissible inputs are exactly the two equally weighted two-cell configurations below, on one meridian. All depths in the table are in eighths. A pair (x, y) gives the cell (r, h) = (y, 1 − x).

| Input | Pairs | Radial list | Sorted vertical list | Mean of xy | Is (1,5) present? |
|---|---|---|---|---|---|
| P | (1,5), (3,7) | 1,3 | 5,7 | 13/64 | Yes |
| Q | (1,7), (3,5) | 1,3 | 5,7 | 11/64 | No |

The target is the input identity. The record contains the two separate sorted lists. There are no future observations. Any decoder using only the record has to give both inputs the same answer. Any adequate refinement therefore needs at least two distinct values over that record. One membership bit suffices by the last column. The mean is an independent joint readout. As a negative control, (5,3) in eighths violates x ≤ y and cannot be used as a cell.

## Checks

- `bash verify.sh` checks [Probe.lean](Probe.lean) with the shared v7 cache. [Lean output](checks/lean.txt) includes the imported results, their axiom lists and the concrete exchange, negative control, impossibility and decoder proofs.
- `python3 replay.py` checks the two rational means, the native request, its SHA-256 replay and the local compiler output against the saved files. The finite engines receive the derived lists and probe column.
- `bash test.sh` uses the local Chromium installation and Playwright to exercise both modes, the camera and the construction sequence. It checks the drawing formulas on all 5,050 slider positions, including the boundary.

Source definitions in the read-only v7 checkout are in core/Obelisk/Primitives.lean, Geometry.lean, Recovery.lean, Readings/SetpointPairing.lean and Readings/Counterexamples.lean. The HTML is portable. The verification scripts use the original local environment.
