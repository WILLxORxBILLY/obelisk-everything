# Original v6 computations

Ask Claude to use `native_jobs` with a search term, then pass one returned ID to `native_replay`. Here is a request you can give Claude.

> Find the original BM-010 jobs. Run `bm010_anchors`, give the parameter slab and join counts, and identify what the certificate leaves open. Then compare that replay with `memory_bm010_certify_dual_image_box`. Report failed checks explicitly.

The preset chooses the source, arguments, and working directory. It accepts no paths, code, environment variables, or problem data. To supply data to the original program, use [study_schema and study_run](studies.md) with that job ID. See [problem_run](problems.md) for independent calculations. Use these presets for the original instances, numerical examples, and certificate checks. A successful process exit alone establishes no scientific conclusion. Read the output, assertions, and scope. Large logs and generated files receive bounded previews. Scratch changes disappear after each call.

## What Claude can reach

The pinned `engine/` and `research/` trees contain **234 Python files**. Of those, **183** have a direct entrypoint, **45** are associated with one or more jobs, and **6** remain read-only. These counts apply to those two trees only. The direct count includes the ten certificate and test suites. Related files include imported helpers, package markers, subchecks, and notebook dependencies. A mapping records where to use or study a module. It does not measure branch coverage or make every function independently callable.

| Source area | Direct | Related | Read-only | Example job |
|---|---:|---:|---:|---|
| Engine package marker | 0 | 1 | 0 | `polarity` |
| Arena | 72 | 7 | 0 | `arena` |
| Dynamics | 12 | 0 | 0 | `dynamics_port_loops` |
| Emergence | 2 | 0 | 0 | `emergence` |
| Games | 17 | 0 | 0 | `games_chsh` |
| Information | 3 | 0 | 0 | `information_clifford_retention` |
| Memory | 24 | 19 | 0 | `memory_check` |
| Sandwich | 6 | 0 | 0 | `sandwich_four_block_orbits` |
| Seam | 4 | 0 | 1 | `tunnelling` |
| Unitary dynamics | 5 | 10 | 0 | `unitary_wilczek_zee_holonomy` |
| Abelian blind twist | 11 | 0 | 0 | `abelian_blind_twist_swap_coset` |
| Causal boundary rigidity | 2 | 0 | 0 | `causal_boundary_rigidity_petersen` |
| Code boundaries | 5 | 0 | 0 | `code_boundaries_witten_index_exact` |
| Cone lattice deficit | 4 | 8 | 5 | `cone_lattice_hex` |
| Essential classes | 2 | 0 | 0 | `essential_classes_klein` |
| L-GCT-086 | 10 | 0 | 0 | `l_gct_086_search_diag_track` |
| Record cutoffs | 4 | 0 | 0 | `record_cutoffs_six_signs` |

The six read-only programs are `engine/seam/find.py`, which retrieves arXiv records over the network, and five historical files in `research/cone-lattice-deficit/original-cells/`. Cells 05, 06, and 11 draw figures using an external graphics setup. Cell 05 looks for a plugin outside the snapshot. Cell 12 renders and publishes a report, and cell 16 rewrites that report. No external plugin or publication action is exposed.

## Interpreting a completed calculation

The recorded status concerns the process. Some experiments deliberately report negative results. In `arena_single_sheet`, the printed expectation differs from the calculated blind dimension, which is zero on the tested meshes. In `arena_fold_memory_setpoint_order_all_time`, only the uniform fit meets the tolerance. The Newton probe finds counterexamples to rules N and R, and the size-4 root witness refutes rule B2. In `seam_modcomm2`, the computed commutator and the printed comparison have opposite signs for the unequal-temperature cases. A bounded search with zero hits leaves existence open.

## Reading the memory results

- `bm009`, `bm010`, and `bm010_anchors` run the packaged exact checks. The last includes the parameter anchor midpoint checks. `memory_check` adds the objective, design, triangle and four-state checks. `dynamics` runs the dynamics and memory checks together.
- Both `memory_bm009_quadratic_cover` and `memory_bm010_quadratic_cover` are bounded search samples with two nodes and a ten-second solver budget. Use the exact certificate jobs to check global coverage. The two pinned `bm7_interval.py` copies supply interval arithmetic. Their old standalone branch-generation input is absent.
- `memory_bm010_certify_image_box` and `memory_bm010_certify_dual_image_box` reproduce unsuccessful proposals. Both archive logs in `engine/memory/bm010/computations/{image-cert-001,dual-image-cert-001}/stderr.txt` show the same failed positive multiplier assertion. The later `memory_bm010_certify_image_peak` and `memory_bm010_certify_dual_image_peak` use different proposal data.
- `memory_bm010_record_local_replay_data` requires exact agreement with historical JSON. The local macOS run failed this comparison. For example, regenerated and stored peak certificates had positive but different correction margins. The assertion remains in force. Use `bm010_anchors` to check the archived rational data directly.

## Fixed inputs and edits to the disposable copy

The source archive stays intact. See `src/obelisk_local/presets.py` for the exact argument tuples, entrypoints, literal replacements, and dependencies. Jobs without arguments use the script defaults unless listed here.

- **Arena.** Both all-g rank sweeps use size 4 and a 25-second internal cap. `arena_certs_allg_factor_n4` first runs the pinned `step2.py` to generate its missing `det_n4.json`. It reverses that file's ascending coefficient list for the SymPy polynomial constructor, which takes descending powers. This keeps the constant term equal to the computed determinant at zero. Cone spectral verification runs through size 5. ExactC performs the cone and area modular checks at size 4 and zero coupling with a 15-second cap. Schur and Newton probes run through size 7. The taper probe caps its resultant sweep at size 3 after size 4 hit the CPU limit. A three-prime modular sweep at size 3 also exceeded that limit. This preset keeps only 10009, selected after the partial run showed two examples in that field. Treat them as illustrative witnesses. Separate `arena_certs_s2_taper_root4` and `arena_certs_s2_taper_joint4` check the size-4 witness and joint condition.
- **Refinement.** Contact refinement, host refinement, and observation run sizes 4 and 8. Write-reset refinement and the cross-check use size 4. Residues include the convex check. Mirror controls, generated-setpoint backing, and absolute pads include their deep numerical branches. The write-reset blind checks use the published quartets.
- **Execution context.** The BM-009 localization replay starts in the BM-009 tree so its two child results resolve to the same scratch directory. The two resolution scripts use their own directory and the group resolution builds through degree 3. The swap partition calculation reads the pinned `core/ObeliskV6/Bridges/OmegaExtension.lean` instead of its historical absolute path. The swap coset script imports this calculation. The apex example, Wilczek–Zee calculation and polarity test run as Python modules for package imports.
- **Four-block orbits.** The independent code-boundaries replay uses its default dimension 2. For four blocks, use `sandwich_four_block_orbits`. The original exhaustive product exceeded the CPU limit. The disposable copy retains all ranks, residue spaces, and conjugacy classes. It caches basis spans, lifted words, and group actions, and rejects a nonorthogonal prefix as soon as the offending pair appears. The original final fixed-code test remains in place. Additional assertions require the archived 935 orbits with rank counts 8, 91, 378, and 458.
- **Seam.** The fermion calculation uses 4,096 momentum points in place of 40,000 to limit memory.
- **Cone lattice.** The sieve in cell 01 uses 20,000 terms in place of 2,000,000. The square calculation runs numerical cells 02–04 and 07–10 in order. The hexagonal calculation runs 02, 03, 07–09 and 13–15. Both rebuild shared state from those pinned cells. Heights run through 6,000 in place of 20,000 and the fit starts at 2,000. Cell 14 uses 200,000 terms in place of 2,000,000. Labels reflect these limits. Cells 10 and 15 stop before plotting. The independent `cone_lattice_deficit_recheck` has its own default height and slope list.
- **L-GCT-086.** The search presets use seed 129 and one trial. Block searches use rank 2, dimension 6. Ratio and track use chart r1 in dimension 6. LS5 stops after four attempts, including runs with zero hits. LS6 uses the free chart in dimension 6. LSFind uses a 3 by 4 problem and dimension 4. The archived rotation input files are absent. The rotation preset generates one new r1 instance with the original `diag_track.run` and seed 129, then applies one rotation with seed 777 in place of five. Its result describes that new instance.

Run `.runtime/bin/python -I -B scripts/audit_presets.py` from the package root to verify the snapshot hashes, file coverage, job references, and literal patch targets. The audit parses the edited source without running the research programs.

## Averaged faces at size 3

`arena_certs_s2_elim3_sheets` also computes the remaining quantities in `engine/arena/certs/s2/elim3.wl` using SymPy. It reuses the two archived pencils, their first adjugate columns, and the mass-weighted readings in bins 0 and 1. The determinant of those readings gives J. Taking the distinct factors that depend on λ gives Jr of degree 9 in λ. The degree-5 sheet polynomial gE and Jr give the second resultant R2. The main factors of the two resultants have degrees (32, 19) and (48, 37) in (a, b).

The routine checks the full R2 factor degrees and multiplicities over the rationals. It verifies six candidate factors and divides them out exactly at 67 distinct values of b. The Sylvester determinant bounds the b-degree of R2 by 66. The order-37 forward differences of the quotient are constant and nonzero, so the quotient interpolates a polynomial T of b-degree 37. The product of the proposed factors and T also has b-degree at most 66. Agreement at all 67 values establishes the polynomial identity up to scalar normalization.

The specializations b = 17 and a = 17 retain the full respective degrees of T and are irreducible. Any remaining factorization would split T into a product of a function of a and a function of b. A nonzero two-by-two minor at 17 and 18 excludes that split. The calculation also checks total degree 93 for R2. This reproduces the algebraic witness without executing Wolfram code. Whether both main factors vanish at any point with 1 < a < b remains unresolved by this calculation.
