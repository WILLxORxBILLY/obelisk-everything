# Referee Audit: Overnight Four-Cluster Upgrades (Dec 18, 2026)

**Scope:** Independent, hostile, read-only audit of clusters (a)–(d) copied to isolated scratch (`FROZEN_SHA256.txt`, `1,486` files).  
**Method:** Zero `lean`/`lake` commands executed; zero edits to any live repository (`obelisk-v7`, `obelisk-v7-ship`, `obelisk-frontier`, or existing `obelisk-v6-wt` studies). All `.lean` files audited as source text against saved `.log`/`.out` axiom outputs and filesystem timestamps; all computational claims re-checked in single-threaded Python (`PYTHONDONTWRITEBYTECODE=1 VECLIB_MAXIMUM_THREADS=1 OPENBLAS_NUM_THREADS=1`).

---

## Top-Level Verdict Table

| Cluster | Sub-item | Verdict | Target Integration |
|---|---|---|---|
| **(a) `dec18-synthesis/`** | `Fourteen.lean` (`9 <= J_1(HC_4) <= 14`) | **CLEARED FOR V2** | Palomar `hc4-nine` v2 + `hc4-walsh-complexity` v2 |
| **(a) `dec18-synthesis/`** | `LastTick.lean` (`H(d) = 2d + 1` exact, all $d \ge 1$) | **CLEARED FOR V2** | Palomar `two-port-visibility` v2 + `monitored-quantum-memory` v2 |
| **(a) `dec18-synthesis/`** | `Strict.lean` (Parity-Wyner uniqueness & strictness) | **CLEARED FOR V2** | Palomar `parity-wyner` v2 + `parity-wyner` journal v2 |
| **(a) `dec18-synthesis/`** | `Thin.lean` (Rectangular Harper, $\min(r,s)\le 3$) | **CLEARED FOR V2** | Palomar `rectangular-harper` v2 + `even-clifford-harper` v2 |
| **(a) `dec18-synthesis/`** | `InternalReader` (`InternalReader n b <-> n - 3 <= b`) | **CLEARED FOR V2** | `monitored-quantum-memory` v2 / two-field memory companion |
| **(b) `c76fusion/step-02-table/`** | `BoundaryProducts.lean` + 10-bit transport cocycle | **CLEARED WITH FIXES** | `c76-borromean-gauging` v2 (after recompile + `receipts.sha256` refresh) |
| **(c) `01a2677b` Quadrics** | `rank6-eleven/` (`T_min = 32` affine transition), `rank6-nine/` (`T_min = 31`), `nine-edit/` (`2k <= q`) | **CLEARED FOR V2** | Sequel to `hyperbolic-quadric-supersaturation` (or v2) |
| **(d) `dyadic` + `01a28846`** | `RademacherFourth.lean` (`<= (19/7)(w_2)^2`) | **CLEARED FOR V2** | `even-clifford-harper` v2 |
| **(d) `dyadic` + `01a28846`** | `step-01-imbalance-two/` (`(4,6), (5,7), (6,8)` duals) | **CLEARED WITH FIXES** | `even-clifford-harper` v2 (bundle `so14_lib.py` / `seed/` & state imported cut assumptions) |
| **(d) `dyadic` + `01a28846`** | `regeneration/` + `peak/` (finite-horizon `< 1` bit counterexample & 6-step `> 1.03` bit classical-readout escape) | **CLEARED FOR V2** | `monitored-quantum-memory` v2 |

---

## Cluster (a): `palomar/.work/dec18-synthesis/` — All 5 Items `CLEARED FOR V2`

- **Hygiene & timestamps:** Zero occurrences of `sorry`, `admit`, `native_decide`, `axiom `, `unsafe`, `extern`, or `implemented_by` across all `.lean` files (`maxHeartbeats` appears only in `Thin.lean`, `Six.lean`, `Cap.lean`, `Toggle.lean`, `AllHandoffs.lean`, `Circuits.lean`). Every `.log` mtime (`hc.log`, `clock.log`, `strict.log`, `thin.log`, `AllDepths.log`, `Horizon.log`, `Reader.log`) is newer than or contemporaneous with its `.lean` source. Standard axioms `[propext, Classical.choice, Quot.sound]` only (`Thin.firstMiss` uses `[propext]`).
- **`Fourteen.lean` (`HC4Fourteen.hc4_in_14_ands`, `window`):** Independent exhaustive Python check of `runFun` + `pVec` + `bVec` against `hc4_expand` over all `4,096` inputs produced **`0` mismatches**, and the cycle bitmasks `[785, 2145, 674, 1290, 1108, 2188]` match the 6 directed Hamiltonian 4-cycles on $K_4$.
- **`LastTick.lean` (`LastTick.exact`):** Not a combinatorial toy—for every $d = n+1 \ge 1$, `LastTick.model n` constructs a genuine finite-dimensional Hilbert-space `ClockDevice (EuclideanSpace ℂ (Fin 6 × Fin (n+1))) (n+1)` with orthogonal rank-`d` projections `pin`, unitary permutation `roll`, Kraus/port split `part`, and proved fairness `leavesEdge`, closing `horizon d = 2*d + 1` for all $d \ge 1$.
- **`Strict.lean` (`ParityWyner`):** Proves uniqueness of $z_n = a_n^n \in (0,1)$, optimal support/weight uniqueness below $z_n$ (`cand_unique_below`, `decomp_unique_below`), and strictness `wyner 2 lam < wyner n lam < (n - 1) * Real.log 2` over the real `ParityWyner` model without hidden assumptions.
- **`Thin.lean` (`Thin.projection`, `firstMiss`, `margin`):** Proves entropic `projection` (`(r+s)*log(2^n/(r+s)) <= G.energy E F n * log 2`) for arbitrary total rank $r+s > 0$ whenever $\min(r,s) \le 3$ or $2^{\min(r,s)+1} \le r+s$ (all `r=0`/`s=0` edge cases handled cleanly), isolates `(4,5)` and `(5,4)` for $r+s \le 9$, and handles $9 \le r+s \le 16$, $(r,s) \neq (8,8)$ under $2S \le rs + 4(r+s) + 1$.
- **`InternalReader` (`AllDepths.lean`, `Horizon.lean`, `Reader.lean`):** `InternalReader n b ↔ n - 3 <= b` (`sharp`) compiles both the update tape (`Port b`) and readout tape (`OutPort b`) into reversible `Persistent.Op` two-field mixed writes over arbitrary hidden registers and nonzero mark `a : V`, with zero vacuity.

---

## Cluster (b): `c76fusion/step-02-table/` (`BoundaryProducts.lean`) — `CLEARED WITH FIXES`

- **Timestamp / provenance mismatch (MUST FIX BEFORE V2 LANDING):**
  - `BoundaryProducts.lean.out` (`01:11:29`) and `receipts.sha256` (`01:14:14`) **predate** `build_boundary_products.py` (`01:31:51`) and `BoundaryProducts.lean` (`01:32:14`). `shasum -a 256 -c receipts.sha256` fails on those two files (24/26 pass).
  - The `01:32` regeneration was **not** byte-identical: it added `import ObeliskV6.Bridges.QuaternionFourClass`, five new theorems (`guarded_q8_four_squares`, `quaternion_square_count_is_guarded`, `dihedral_square_count_not_guarded`, `guarded_q8_assoc`, `table_splits_transport_does_not`), and 5 `#print axioms` lines not present in `BoundaryProducts.lean.out`.
- **Lean & Python audit:** Zero `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `extern`, `implemented_by` (`set_option maxHeartbeats 40000000` at line 10; `decide` used only on finite ground terms). `law_shape`, `cochain_determined`, `nine_signs_fail`, `transport_blind`, `one_sign_recovers`, and `squares_split` faithfully match `REPORT.md`. Independent single-threaded Python verification confirmed rank 39 over the 49 nonzero pairs ($2^{10} = 1024$ normalized $\mathbb{F}_2$-cocycles), 1024 distinct 10-probe tuples, 512-tuple collisions upon dropping any 1 of the 10 probes, and `phiD` (12 involutions, `(2,0)^2 = (0,0)`) vs. `phiQ` (4 involutions, `(2,0)^2 = (0,1)`).
- **Required fixes:** (1) Re-run `bin/lean1` on `BoundaryProducts.lean` to capture all 13 `#print axioms` lines in `BoundaryProducts.lean.out`; (2) refresh `receipts.sha256` (and optionally remove unused `formula_placeholder` at line 1110 and reduce `maxHeartbeats`).

---

## Cluster (c): `01a2677b` Quadrics (`rank6-eleven/`, `rank6-nine/`, `nine-edit/`) — `CLEARED FOR V2`

- **Lean audit:** Across all **113** `.lean` files (`17` + `20` + `76`), **0** forbidden tokens appear (`maxHeartbeats` appears in 25 + 26 + 5 files). All **786** `depends on axioms:` lines across `.log` files use only `{propext, Classical.choice, Quot.sound}`. Assembled `RankSixEleven.log` (`02:55`) and `kernel11-replay.log` (`PASS RankSixEleven 296 224`, `PASS RankSixNine 392 298`, `PASS NineEditBoundary 57 57`) postdate their sources cleanly.
- **Signatures & `2k <= q`:** `RankSixEleven.lean` (`rankSixEleven`, `affinePlateau`, `liveRecovery`, `sevenCap`, `pivotRepair`, `pivotBits`), `RankSixNine.lean` (`rankSixNine`, `nineBoundary`, `nineRecovery`), and `NineEditBoundary.lean` (`nineBoundary`, `halfClose`..`halfIntrinsic` for `16 <= q`, `2k <= q`) are non-vacuous and match `REPORT.md`. *(Minor non-blocking doc note: `nine-edit/REPORT.md` still calls `q = 16` radius 9 open even though `NineEditBoundary.lean` already closes it.)*
- **Independent $\mathbb{F}_2^6$ Python verification:** Exhaustively checked all `25,245` admissible 4-sets for $p = 1$ (`1,590,435` total across 63 pivots): every one has `|S| = 36`, `T = 32` (`8+8+8+8`), and Hamming distance `d_H in {23, 25, 27}` (`17,640` / `7,500` / `105` for $p=1$). Confirmed exact witnesses for `T_min = 28` (`d_H = 7`), `31` (`d_H = 9`), `34` (`d_H = 11`), and `32` (`d_H > 9`).

---

## Cluster (d): `dyadic/step-01-imbalance-two/` & `01a28846` (`regeneration/` + `peak/`)

### d1. `dyadic/step-01-imbalance-two/` + `cert_so14_{46,57,68}.json` — `CLEARED WITH FIXES`
- **`RademacherFourth.lean` (`CLEARED FOR V2`):** Zero forbidden tokens, `.out` mtime 14s after `.lean`, all 8 theorems on `[propext, Classical.choice, Quot.sound]`, faithfully proving `moment4 = 3*(moment2)^2 - 2*pureFourth <= (19/7)*(moment2)^2` with sharp witnesses and `Obelisk.CliffordCube.action_square`.
- **Dual certificates:** Re-ran `verify_imbalance2_certs.py` and `check_cuts_physical.py` single-threaded (with `PYTHONPATH` to `obelisk-frontier/lanes/dyadic` and `seed/seven-mode-dyadic`): exact zero rational residual and nonnegative multipliers confirmed for `(4,6) <= 32` (`31.86179654`), `(5,7) <= 83/2` (`41.44782371`), `(6,8) <= 52` (`51.93598011`), and relative residuals `>= -1.287e-15` on one random 128-D sample per pair.
- **Fixes/Gaps:** (1) `verify_imbalance2_certs.py` is not standalone without `so14_lib.py` and `seed/seven-mode-dyadic/`; (2) the validity of the imported chirality-extended Gram/spin/scalar cut families (`gA, gB, bA, bB, u, pA, pB, mA, mB`, `iq[...]`) is imported from `so14_lib.py`/`chirality.py`/`verify.py` rather than proved inside `step-01-imbalance-two/` (`check_cuts_physical.py` skips scalar cuts and notes *"This does not prove the cuts"*).

### d2. `01a28846` (`regeneration/` + `regeneration/peak/`) — `CLEARED FOR V2`
- **Hostile Lean audit (all 7 files):** Zero forbidden tokens, all `.log` mtimes 1–6s after `.lean`, standard axioms only, and **zero vacuous hypotheses** (`Regen.posterior`, `Peak.safety`, `Peak.balance`, `ledger/Entropy.lean` proving $h_2(t) \le 2\sqrt{t(1-t)}$ cleanly; `peak/REPORT.md` §8 honestly discloses that the matrix/entropy derivation is written prose).
- **Independent Python checks:**
  - Finite-horizon counterexample ($N = 1\dots 4$): completeness error `<= 3.26e-16`, unitality error `<= 3.14e-16`, conjugate-basis display `(0.5, 0.5)`, `max_tv < 2e-4`, and hidden cost $1 - S(\sigma)$ strictly `< 1` bit at every cut (`1 - max_cost` from `5.438e-4` down to `1.427e-12`). `M = 10^8` initial-cost check (`L_0 = 0.9999999927865248 < 1`) also holds.
  - 6-interaction classical-readout escape: exact $\sum w_i n_i n_i^T = I/2$, exhaustive 4,096-vertex $\max \|v\|^2 = 4989585769/12207031250 < 0.64^2$, circular mean `< 3.29`, and $P_{\text{lb}} = 1.036235 > 1.03$ bits. *(Minor non-blocking typo in `peak/REPORT.md` §6 line 156: `0.9154548…` vs. `0.9122765` for $1 - h_2((1-\kappa)/2 + \varepsilon)$.)*

---

## Integration Map (Palomar v2 & Paper v2)

- **Ship immediately into Palomar v2 (`obelisk-palomar`) + Jan/Feb paper v2s:**
  - Cluster (a): `Fourteen.lean` -> `hc4-nine` / `hc4-walsh-complexity`; `LastTick.lean` -> `two-port-visibility` / `monitored-quantum-memory`; `Strict.lean` -> `parity-wyner`; `Thin.lean` -> `rectangular-harper` / `even-clifford-harper`; `InternalReader` -> `monitored-quantum-memory` v2.
  - Cluster (c): `rank6-eleven/`, `rank6-nine/`, `nine-edit/` (`2k <= q`) -> `hyperbolic-quadric-supersaturation` sequel or v2.
  - Cluster (d): `RademacherFourth.lean` -> `even-clifford-harper` v2; `regeneration/` + `peak/` -> `monitored-quantum-memory` v2.
- **Hold only for minor packaging fixes first:**
  - Cluster (b): Re-compile `BoundaryProducts.lean` and refresh `receipts.sha256` before merging into `c76-borromean-gauging` v2.
  - Cluster (d1): Bundle `so14_lib.py` / `seed/seven-mode-dyadic/` and explicitly cite the imported cut-family proofs in `even-clifford-harper` v2.
