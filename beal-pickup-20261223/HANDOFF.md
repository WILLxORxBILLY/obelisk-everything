# HANDOFF (checkpoint, 2027-01-02): F18 m + 1 conjecture lane

Repository WILLxORxBILLY/obelisk-everything, branch `claude/charming-lamport-jwhw0a`, folder `beal-pickup-20261223/`.
Checkpoint taken at the user's request while three background jobs were still running. Nothing was rerun for it.

## Source pins
- Base of this work: commit `a521dd5b` (Drive fold-ins and section 53 first version `d5befd58` are before it).
- Target, chain and Newton form: `f18_process.py` (`laws_int`), `f18_min_support.py`, `f18_nearwindow.py` (`setup`, primes `PR`).
- Write-up: `NEW-RESULTS.md` section 53 (53.1 theorem and proof, 53.2 all m-sets, 53.3 identities and failed routes,
  53.4 span families, status line). Pointers added in sections 48, 52 and the open list (item 5).

## Completed (results in the logs named)
- Window 0 for every m ≥ 3 (written proof m ≥ 60 + exact m = 3..200): `f18_window0_signs.py/.out`, `f18_window0_bounds.py/.out`.
- Every m-set non-zero for m = 3..18: `f18_dfs_support.c/.py`; logs `f18_dfs_support_2_13.out`, `f18_dfs_support_14_17.out`,
  `f18_dfs_support_18.out` (+ `f18_dfs_support_T0_2_13.json`, `f18_dfs_support_T0_18_18.json`). Control: `f18_dfs_plant_control.py/.out`.
- Span families (`f18_span_dfs.c/.py`): m+1 to m = 60 (control, `f18_span_dfs_j1_2_60.json`), m+2 to 200 (`_j2.out`),
  m+3 to 80 (`_j3.out`), m+4 to 60, m+5 to 45, m+6 to 36, m+7 to 30 (`_j4.out` .. `_j7.out`, json per run).
  Flags at m = 2 are the known signed pair {1, 2}; flags at m < j are empty families.
- Identities and failed routes: `f18_identities_check.py/.out`, `f18_weightsum_test.py/.out`,
  `f18_symmetric_expansion.py/.out`, `f18_symmetric_leading.py/.out`.

## Running at the checkpoint (left untouched; their logs are committed as they stood)
Started from `beal-pickup-20261223/` with the binary built by `gcc -O3 -march=native -o f18_span_dfs_bin f18_span_dfs.c`:
- `python3 f18_span_dfs.py 3 81 120 > f18_span_dfs_j3b.out` : done through m = 90 (printed), working on m = 94.
- `python3 f18_span_dfs.py 3 121 160 2 0 > f18_span_dfs_j3c_o0.out` : even m done through 152, working on 154.
- `python3 f18_span_dfs.py 3 121 160 2 1 > f18_span_dfs_j3c_o1.out` : odd m done through 153, working on 155.
Inputs are written by the driver to `/tmp/f18span_m<m>_j<j>.txt` (regenerated each run). The json files
`f18_span_dfs_j3_81_120.json`, `..._121_160_s2o0.json`, `..._s2o1.json` appear only when a run ends.
If the container is gone, rerun exactly the commands above (or only the missing m) to finish span m + 3 to m = 160.

## Next steps
1. When the three runs end: commit their `.out`/`.json`, and change the m + 3 row of the table in 53.4 and the status line
   to "3 ≤ m ≤ 160" if no zero is reported.
2. The open problem: det[τ | P_S] ≠ 0 for every m-set S and every m. Most promising unfinished route: 2-adic, grouping the
   central pair of nodes (53.3, fifth route): v2 of the terms equals V − d(2m + 1 − 2d) − 1 + v2(Schur factor), so the
   central pair dominates and ties; the Schur factors at odd nodes near 1 relate to hook-content products.
3. Windows k ≥ 1 for every m: the two-node part still dominates for k up to about m/3, but its extra root lies below |L_m|,
   so the sign argument of 53.1 needs a new lower bound there.
4. All m-sets for m = 19 (about 7·10^10 sets, about 5 h on 4 cores): split work by (t1, t2, t3) and schedule dynamically;
   the (t1, t2) round robin leaves one worker with 43% of the work at m = 18.
