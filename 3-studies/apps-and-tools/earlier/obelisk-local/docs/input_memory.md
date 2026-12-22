# Memory calculations on supplied data

This page describes the `problem_run` methods. Use [study_schema and study_run](studies.md) for the source programs. The [input index](study_inputs.tsv) includes each numerical field and function signature location.

Use the [memory engines](memory.md) for exact reusable-state minimization, cut tests, copy bounds and the two-gate theorem. Use `problem_schema` and `problem_run` for the following additional calculations. The method names in the [ledger](problems.tsv) group jobs that reuse arithmetic.

## A general stochastic experiment

```json
{"job":"memory_check","data":{"preparations":[[1,0],[0,1]],"gates":[[[0,1],[1,0]]],"words":[[],[0]],"targets":[[1],[0],[0],[1]],"readout":[[1],[-1]]}}
```

Each preparation and each gate row is a probability vector. Words act on the right in the order given. Use up to 8 states, 12 preparations, 8 gates, 12 words of length at most 12 and 8 probes. Target rows are grouped by word, then preparation. A signed readout R gives probabilities (1 + state × R)/2. The example matches exactly. Replacing the third target by `["1/3"]` yields maximum error 1/3. Without a readout the numerical minimax fit achieves 1/6 for those altered targets. It optimizes the readouts for the given transitions and preparations. It does not optimize the hidden dynamics.

Exact rational fields accept integers, JSON decimals or quoted fractions such as `"1/3"` where indicated. Decimal numbers use their parsed decimal representation. Denominators are bounded to 90 bits. `otherness_trials` runs recovery on your records and targets. Use `lean_check` or `lean_trials` for a fresh proof of the encoded support.

## Geometric and algebraic tests

* `memory_four_state_hadamard` takes 2–12 vertices with n−1 coordinates and a visibility, checks rank and rounded signs, then tests both endpoints of each diamond axis. Regular simplices give exact barycentric coordinates. Degenerate zero-visibility feasibility uses a numerical linear program.
* `memory_four_state_sixty` takes two retentions, a visibility and binary words. Its matrices implement the specific rotated-square construction over the 48th cyclotomic field. Read stochasticity separately from the exact intertwining identities. Changing the second retention from 0.6 to 0.9 in the example breaks stochasticity while the identities still hold.
* `memory_bm009_core_algebra` and `memory_bm009_core_capacity` take s, r, h and k. They evaluate the exact centered relation and a numerical capacity calculation. Check regularity, residuals and the reduction hypotheses.

## Local boundary checks

The [extraction script](../scripts/vendor_boundary.py) adapts the pinned numerical and interval arithmetic at package development time. The calculation workers import ordinary modules. The original sign pattern, active contacts, chart and model equations define these particular claims.

* `memory_bm010_branch_cover` and `memory_bm010_branch_pilot` accept endpoints of the first retention a between 0.58 and 1. Choose 1–64 equal slabs whose endpoints fit the 85-decimal grid. The second retention is b = product/a. Omitting product uses 1/√3 for the product. The calculation proposes a root box, checks a contracting Krawczyk inclusion, differentiates with the product held constant, checks admissibility and strict concavity, then checks overlap at adjacent endpoints. Displayed bounds are rounded.
* For point calculations, give `a` and optionally `b` separately. Both are in [0.01,1]. Supply b when a is below 0.58. Try `{"job":"bm010_anchors","data":{"a":0.76,"b":0.7597,"radius":0.00085}}`. This recomputes and verifies the local tests for both orientations. The exact intervals use integer numerators at scale 10⁸⁵.
* For the [stationary calculation](../examples/problem_peak.json), set `stationary` to true. The product a × b stays constant. The input a now supplies an initial guess, and the returned a and b are the solved retentions. Use `seed` to choose initial r and h for either a stationary or ordinary branch solve. A numerical proposal is followed by an interval check of the three stationary equations, negative curvature and feasibility. At the example product 0.76 × 0.7597 the stationary a is approximately 0.760323073335497 and ε = r/4 is approximately 0.00486008079506639. Read the enclosing integers for exact bounds.
* Image proposals solve a numerical linear program. Certification checks the secant bound including positivity, correction margin and orientation. The individual certification jobs accept 34 proposed multipliers and optionally 31 distinct basis column indices. A witness digest identifies the full computed record. `memory_bm010_record_local_replay_data` compares the newly computed local records against an optional digest in this format. Historical JSON has its own encoding.
* Gate and image confinement return conditional bounds. The two quadratic cover jobs intersect the enclosures with an optional 30-row `box` of coordinate intervals. The order is 12 P, 6 Q, 6 UQ, 6 VQ. Specify `orientation`, starting `coordinate`, `coordinates` to visit and `passes`. At most 60 coordinate visits run per call. Bounds use a 10¹⁵ grid. The result gives numerical LP status or rational bounds and a candidate split. Divide grid numerators by the grid before resubmitting a child box. Repeated calls can cover a larger tree. One contracted box does not certify an exhaustive cover.
* `bm009` and `bm010` run the local checks, confinement and bounded contraction together. A failed prerequisite can return `unresolved`. Neither success nor failure settles a global minimax question. Use the general stochastic experiment if the contact hypotheses do not apply.
