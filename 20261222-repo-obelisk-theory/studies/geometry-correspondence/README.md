# Geometry correspondence fixture

Run `/usr/bin/python3 tools/research.py run geometry-correspondence` from the workspace root. The [spec](spec.json) fixes assumptions, expectations and limits; reusable implementation is in [fixtures.py](../../tools/fixtures.py).

Lineage: `.arkenos/runs/20261104-method-integration/check_math_examples.py` (read-only prior illustrative check). This fixture preserves its exact `Fraction` grid, reflected Euclidean/Lorentzian pairing, positive-sheet Klein affine incidence, exact spacelike normalization, null-boundary witness and naive-pairing-swap counterexample. It adds explicit null-normalization refusal and empty/negative sign-consensus cases. It does not import or execute the historical output-writing script.

For beta((x,y,s),(a,b,t)) = xa + yb - st, E(u,p) = beta((x,y,-s),p). On s > 0, E(u,p) = s(ax/s + by/s + t), so the signs match. Normalization only accepts a supplied positive rational norm whose square equals beta(p,p); it does not silently approximate irrational norms or normalize null vectors.

Expected: every enumerated exact identity passes, the normalized witness is (5/4,0,3/4), unreflected substitution reverses the chosen cut, and all seven qualification cases match. These are finite mathematical/instrument checks, not empirical evidence, universal proofs, activation definitions or novelty claims. Coordinates and the positive-sheet assumption are stipulated, not inferred from data.
