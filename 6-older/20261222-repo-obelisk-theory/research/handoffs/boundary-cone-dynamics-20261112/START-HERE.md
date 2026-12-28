# Boundary-Cone Dynamics — Complete Package (2026-11-11 to 2026-11-12)

*(Agent-written index, 2026-11-12, on Billy's order to fold all research reports, code, and local verification scripts into `notes/`.)*

This folder contains the complete four-part derivation, owner rulings, numerical testbeds, and local verification runs moving Obelisk boundary-cone dynamics beyond the 1925 Ising model on the $A$-cone surface ($\partial A$).

## Recommended Reading Order

1. **[`Obelisk_Part4_Closed_Governing_Law_Package.md`](./Obelisk_Part4_Closed_Governing_Law_Package.md)** — **Start here.** The complete synthesis, owner rulings registry, closed dimensionless governing law (`W-083`), verified `v3` run table, diagnostic observables, and Lean formalization readiness.
2. **[`obelisk_testbed_v3.py`](./obelisk_testbed_v3.py)** & **[`obelisk_testbed_v3_run_output.txt`](./obelisk_testbed_v3_run_output.txt)** — The closed boundary law implementation (32 ring + 64-patch cone runs; executed locally with Python 3.13; max energy residual $5.2 \times 10^{-16}$; zero constraint violations).

## Full Chronological Archive (Parts 1–3 & Local Verification)

| File | Role |
| :--- | :--- |
| [`Obelisk Boundary-Cone Dynamics_ Cross-Field Mathematical Map, Candidate Formulations, and Stress-Tests.md`](./Obelisk%20Boundary-Cone%20Dynamics_%20Cross-Field%20Mathematical%20Map%2C%20Candidate%20Formulations%2C%20and%20Stress-Tests.md) | **Part 1 Report:** Cross-field mathematical map (QFT, radiative transfer, KRR, HMMs), candidate formulations, and stress tests. |
| [`Obelisk Part 2 Formulation (A+), Broad-Tent Bridging, and the Cycle Question.md`](./Obelisk%20Part%202%20Formulation%20%28A%2B%29%2C%20Broad-Tent%20Bridging%2C%20and%20the%20Cycle%20Question.md) | **Part 2 Report:** 3D Euclidean cone surface (`A+`), repo loop orientation reconciliation ($0^\circ \to 270^\circ \to 180^\circ \to 90^\circ$), broad-tent bridging, and cycle analysis. |
| [`obelisk_testbed.py`](./obelisk_testbed.py) | **Part 2 Testbed:** Initial `A+` and 4-pole ring testbed. |
| [`tier1_tier2_check.py`](./tier1_tier2_check.py) | **Local Integration Check:** Verified unified Tier 1 + Tier 2 cone rotation under uniform spatial lattice (`lattice='space'`). |
| [`tier1_tier2_cal.py`](./tier1_tier2_cal.py) | **Local Calibration Script:** Parameter calibration across unified cone shells. |
| [`Obelisk Part 3 Opposition, Moment Fields, Vertical Alignment, and Apex.md`](./Obelisk%20Part%203%20Opposition%2C%20Moment%20Fields%2C%20Vertical%20Alignment%2C%20and%20Apex.md) | **Part 3 Report:** Spin-1 opposition (`O1`) for `W-082`, twisted dipole moment field, cone-normalized vertical log-ratio band, and 6.25% apex bridge leverage. |
| [`obelisk_testbed_v2.py`](./obelisk_testbed_v2.py) | **Part 3 Testbed:** Unified 48-run testbed for opposition, moment fields, vertical band, and bridging forms. |
