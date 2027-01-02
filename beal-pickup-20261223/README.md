# beal-pickup-20261223

Agent-written, 2026-12-23, kept up to date since. Committed on branch `claude/charming-lamport-jwhw0a`. Nothing
elsewhere in the collection was changed. Start with `START-HERE.md`; `RUN.md` gives every command.

The Beal Codex session is in the recovery zips, not in a plain folder:
`Codex-Obelisk-recovery-MASTER-20261222.zip` → `01-previous/Beal-arc.md` (B00 to B16),
with supplements in `05-`, `08-`, `09-`, `10-sprint30*` of the same zip and `11-` to
`14-sprint30*` of the two later zips under `20261222-codex-recovery-additions`.

- `NEW-RESULTS.md`: what was added here. Start with this file.
- `update_no_erasure.py`: kept comparisons follow from erase-nothing and F6 (section 14g).
- `update_from_grammar.py`: the update form from the grammar (section 14f).
- `turn_from_grammar.py`: the turn as the one law the closed grammar allows (section 14e).
- `turn_derived.py`: F18 derived from no new witness, kept comparisons and symmetry (section 14a).
- `b05_invariant_set.py`: B05 without a measure (section 13).
- `algorithm/run_algorithm.py`, `algorithm/Charge.obl`, `algorithm/Witness.obl`: the six-step algorithm run literally (section 15).
- `algorithm/run_algorithm2.py`, `algorithm/Grown.obl`, `lean/Grown.lean`: the forced record as a comparison: a withdrawn reading, true as a statement about a formulation (sections 15b, 15c).
- `b16_p7_sym.py`, `b16_p7_fixedA.py`, `b16_p7_collisions.py`, `b16_p7_collisions.json`, `lean/Collision7.lean`: B16 at p = 7, the first collisions (section 16).
- `b16_lattice.py`, `b16_scan.py`, `b16_general_sym.py`, `b16_p7_lattice_part1.json`, `b16_p11_lattice.json`: the exhaustive lattice method and its scans (section 16b).
- `b16_symmetric_law.py`: the symmetric law, its exclusions and checks (section 16c).
- `b16_lattice_general.py`, `b16_scan_general.py`, `b16_p7_general.json`, `b16_p7_state.json`, `b16_local7.py`, `lean/Collision37.lean`, `lean/B16SevenAll.lean`: pairs that are not symmetric; p = 7 down to 17 open lengths (section 19).
- `joint-excursion-20270101/` and `lean/ExcursionSigns.lean`: second joint wave, the reversible excursion keeps no record of itself (section 44).
- `joint-closure-20270101/` (theorem, `replay.py`, `replay.json`, `view.html`, `PLATE.svg`, `LEDGER-ENTRY.json`) and `lean/ReplacementRetrieval.lean`: joint primitive closure, replacement is not retrieval (section 43).
- `f18_dominance_test.py` (and `.out`): the plain and refined 2-adic dominance tests that fail (section 50).
- `f18_nearwindow.py`, `f18_zero_budget.py`, `f18_min_support_part.py`: spans m+1 (m <= 200) and m+2 (m <= 60), the zero-budget lemma, the parallel m = 15 run (section 51).
- `f18_window_support.py`: the window case of the m + 1 conjecture, exact for 3 <= m <= 200, and the reformulation W = A/A(1) mod N (section 50).
- `f18_min_support.py`, `lean/F18MinSupport.lean`: the least support of an exact F18 selector is m + 1, exact for 2 <= m <= 15 (section 48).
- `f18_window0_signs.py`, `f18_window0_bounds.py`: window 0 of the m + 1 conjecture for every m >= 3 (exact to m = 200,
  written bound for m >= 60); `f18_dfs_support.c`/`.py`: every m-set for m <= 18; `f18_span_dfs.c`/`.py`: spans up to m + 7; `f18_identities_check.py`,
  `f18_weightsum_test.py`, `f18_symmetric_expansion.py`, `f18_symmetric_leading.py`: identities and failed routes (section 53).
- `t03-recovery-20270101/T03-PASSAGES.md`: the T03 (Beal) passages 6:44 to 7:43 and 9:55 to 10:47 AM, verbatim; `f18_level0_obstruction.py`, `f18_budget_replay.py`, `f18_level0_plate.py`: F18 under the 7:43 contract (section 47).
- `lean/OneClassLaw.lean`, `b16_cancellation_depth.py`: the one-class law at 3 and the cancellation-depth table (section 46).
- `b16_sym_classlaw.py`, `b16_sym_descent_check.py` (and `.out`): no symmetric partner at 26 or 33 (section 45); `b16_sym_local2.py`, `b16_sym_local3.py`: symmetric local tests at 2 and 3 (34 not decided); `b16_sym_local.py`: a weaker raw model; `b16_hunt_struct.py`: structured B solver (no gain).
- `b16_hunt_sym.py` (symmetric mode), `b16_hunt_queue2.sh`, `b16_hunt_rerun.py` (and `b16_hunt_sym_m<m>_*.out`): the hunt resumed (section 42).
- `b16_hunt_pipeline.py`, `b16_hunt_fixedA.py`, `b16_hunt.py`, `b16_hunt_queue.sh` (and `b16_hunt_m<m>_K<K>.out`, `b16_hunt_found_m<m>.json`), `lean/B16SevenHunt.lean`: explicit partners, 40 and 47 (section 42).
- `b16_open_local.py` (and `b16_open_local_m<m>.json`, `.out`, `b16_open_local_recheck.py`, `.out`): the seven open p = 7 lengths have no local obstruction (section 41).
- `b16_m47_wooley_cert.py` (and `.out`, `.json`, `b16_m47_wooley_recheck.out`): length 47 is a collision length by Wooley's theorem; every hypothesis certified for one short list (section 40).
- `b16_padic_z3.py`, `b16_padic_lattice.py`, `b16_padic_solver.py`: the p-adic certificate solver, earlier attempts (section 39f).
- `b16_m47_local.py`, `b16_m47_symmetric_dp.py`, `b16_omega_law.py`, `b16_binom_core.py`, `b16_m47_join_search.py` (and `.out`, `.json`): section 39.
- `cylinder_path8_check.py`, `cylinder_two_tick_check.py` (and `.out`): section 37.
- `f18_best_count_proof.py` (and `.out`): the crossover at nine for every m (section 35).
- `lean/IdealPTE.lean`: equal-size pairs of size k + 1 sharing k power sums, k <= 9 and 11; the product-free version of B15 (section 34).
- `b16_decoder_J.py` (and `.out`): the parity decoder with no extra mean (section 33).
- `b16_p5_m16.py` (and `.out`): checks of the short proof for p = 5, length 16 (section 32).
- `lean/B16FiveFinal.lean`: the p = 5 collision side, kernel-checked (section 30).
- `b16_m27.py` (and `.out`): checks of the written proof that 27 is forced (section 29).
- `b16_p11_sample.py` (and `.jsonl`), `b16_local2c_K7.out`, `b16_local3c_K5.out`: section 28.
- `lean/Forced32and64.lean`: the finite steps of the proofs for 32 and 64, kernel-checked (section 27).
- `b16_sample_large.py`, `b16_p7_sample_sym.py`, `b16_p11_sample_sym.py` (and `.jsonl` logs): large sampled searches (section 25).
- `b16_joint_p.py`, `b16_joint_sym.py`, `b16_p11_sym_joint.out`: joint searches for any prime; p = 11 (section 24).
- `b16_joint.py`, `b16_joint_highs.py`, `b16_highs_run_K5.out`, `b16_highs_found.json`, `lean/Collision23.lean`, `lean/B16SevenFinal.lean`, `b16_highs_par.out`: the joint search, its collisions and the per-class Lean theorem (section 23).
- `b16_local3c.py` (and `_validate.out`, `_K4.out`, `_p11.out`), `b16_soundness_p5.out`: 27 forced, the class-forcing lemma, prime powers (section 22).
- `b16_m32.py`, `b16_m64.py`, `b16_local2c.py`, `b16_local2c_K5.out`, `b16_powers2_p11.out`: 32 and 64 forced, the automated test, powers of two (section 21).
- `b16_filters.py` (and `.out`), `b16_scan_filtered.py`, `b16_p7_filtered_K56.out`: pruning by the law of 2e and the search for the open lengths (section 20).
- `lean/B16Seven.lean`, `b16_bruteforce.py`, `b16_crosscheck.py` (and `.out`): the rigor pass (section 18).
- `b16_exponential.py`, `b16_exponential_k4.out`, `b16_exponential_k4.json`, `lean/Collision146.lean`: the critical binary exponential tested (section 17).
- `lean/TraceTurn.lean`, `lean/build_traceturn.sh`, `lean/traceturn_check.log`: the trace's profile derived from the turn theorems (section 14v).
- `lean/Necessity.lean`: section 8's necessity in every carrier (14r), the fourth participant (14s), existence in every nondegenerate carrier (14t).
- `existence_search.py`: which starts and readings make the quarter turn (section 14s).
- `lean/Distinction.lean`, `lean/build_kernel.sh`, `lean/kernel_check.log`: section 10 in Lean on the register kernel, and a rerun of that kernel (section 14q).
- `lean/Formulation.lean`, `formulation_stops.py`: a priority or a history-reading policy can stop the steps (section 14p).
- `lean/Orders.lean`: orders of the 21 word types and which make the quarter turn (section 14n).
- `lean/QuarterTurn.lean`: the quarter-turn law for every binary reading (section 14l).
- `lean/Readings.lean`: the readings theorem of 8d, checked for periods up to 12 (section 14k).
- `lean/PairLaw.lean`: the grammar step, no priority, and the turn assembled (section 14i).
- `lean/UpdateForm.lean`, `lean/check.log`: 14g proved for every space; rerun of the earlier `Boundary.rigidity`.
- `check_drive_quotes.py`: every Drive quote checked against the repository copies.
- `START-HERE.md`: what holds, what rests on what, rules, next steps.
- `RUN.md`: exact commands for every saved output.
- `DRIVE-READ.md`: which Drive syntheses were read and where they are used.
- `b16_p7_m23.py`, `b16_p7_symmetric.py`: p = 7 searches (section 2b).
- `b16_parity_classes.py`: largest excluded length per residue class (section 2b).
- `fork_replay2.py`, `fork_occurrence_probe.py`: further Fork replays (section 9, 9b).
- `gen_parity_obl.py`: writes `B16-parity.obl`.
- `rooted/gen_native.py`, `rooted/gen_native_b14.py`: write the native programs in `rooted/`.
- `ROOTS.md`: what each result rests on (primitives, the invariant) and what it supplies.
- `rooted/`: the core results as native `.obl` programs; `obl_native.py` reads them, `validate_reader.py` checks the reader against the engine's output.
- `continuation.py`: why a next step happens (stopped-world test, readings E and I of a trace).
- `step_adds_distinction.py`: why a step must add a distinction (every comparison form, n = 2 to 5).
- `fork_occurrence.py`: why the unique answer-preserving turn occurs (census over all words).
- `FORK-LEDGER.md`: the Fork session, every result, with `fork_replay.py` and `fork_bridges.py`.
- `LEDGER.md`: all 62 results of the session, each as record, query, control, status.
- `B16-decoder.obl`: the finished B16 step in table-form .obl.
- `connectedness.py`: connectedness from the minimality step applied to resolving the collision.
- `least_and_balance.py`: balance from F16 fibre by fibre; what four turns give without minimality.
- `persistence.py`: persistence derived at the least cost from balance and non-forcing.
- `quarter_turn_*.py`: B14's premise with the native cost of least F18 turns.
- `cylinder_f18*.py`: the cylinder as an average of F18 turns (n = 2 tick, n = 4 generator,
  rate bound, coset search for n = 8).
- `cylinder_two_mirror.py`: second run of the cylinder join (general two-mirror law, F18 check).
- `cylinder_join.py`: the entropy frame joined to the angular quarter turn on the cylinder.
- `entropy_geometry.py`: the entropy part of the record, replayed, with the angle form.
- `b16_p5_classification.py`: the complete answer for p = 5.
- `b16_digits.py`: the digit law (what the record forces modulo small prime powers).
- `b16_parity_decoder.py`: the decoder that reads the powers of 2, with its tests.
- `B16-parity.obl`: the parity law for lengths 4 and 3 in table-form .obl.
- `b16_local2.py`, `b16_lift.py`, `b16_m13.py`, `b16_m13_search.py`, `b16_structured2.py`:
  the last open lengths for p = 5 (16 excluded, 13 found).
- `b16_parity.py`, `b16_parity_check.py`, `b16_local.py`, `b16_structured.py`: the range of
  the forcing (parity theorem, local tests, collision search).
- `b16_decoder.py`, `b16_sharpness.py`, `f18_process.py`, `f18_mixture.py`,
  `finite_checks.py`, `obl_mini.py`, `gen_b16_obl.py`: the checks. `*.out`: their output.

Run again (plain Python 3, no packages):

    python3 b16_decoder.py
    python3 finite_checks.py
    python3 f18_process.py 130
    python3 f18_mixture.py 16 24
    python3 b16_sharpness.py
    python3 b16_parity.py && python3 b16_parity_check.py && python3 b16_parity_decoder.py
    python3 b16_local.py 5 34 2:5 3:3 5:2
    python3 b16_structured.py 5 12,3,3 14,4,3 17,3,2
    python3 gen_b16_obl.py && python3 obl_mini.py B16-decoder.obl
