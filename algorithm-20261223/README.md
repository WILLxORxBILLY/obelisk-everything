# algorithm-20261223: start here

Agent-written, 2026-12-25, for Billy. This folder is the walkthrough of the Obelisk algorithm and the checks behind it. Nothing in the collection was moved, renamed or changed to make it.

## What is here

| File | What it is |
|---|---|
| `ALGORITHM.md` | The main document, in four parts. Part 1 covers every dimension of the algorithm, sections 1.13 to 1.18 hold the checks of Dec 24 to 25, section 1.19 the Lean proofs, and section 1.20 the forcing chain (Dec 29): the algebra words are forced by the comparison. Part 2 covers how it is invoked, Part 3 what it achieved, and Part 4 how to run it. It ends with what could not be checked, missed dimensions and contradictions. |
| `SOURCES.md` | The file, line and date for every evidence id (`Q35`, `ov-fork-005`, …) used in `ALGORITHM.md`. |
| `STUDY-INDEX.md` | One checked record per study folder that `ALGORITHM.md` did not cite before Dec 24: 464 folders. Each record has the claim, an exact quote with file and line, and any limits. Rows marked **Replayed (mine)** were rebuilt by me. |
| `SEMANTICS.md` | The .obl words as my evaluator runs them, each marked against `DICTIONARY.md`, with the choices for Billy to rule on. |
| `NEXT.md` | What to do next: decisions only Billy can make, files to recover, open questions and concrete work. |
| `WORKED-EXAMPLE.md`, `TEMPLATE-internal.md`, `TEMPLATE.obl` | The protocol of Part 4, worked on one example and as blank templates. |
| `checks/` | My own programs and their saved outputs (below). |

## The checks

Every check is my own code, written from the source's stated rules. None runs code from the collection. The .obl files are only read as text.

| Script | Saved output | What it checks |
|---|---|---|
| `algorithm_check.py` | `algorithm_check.log` | 15 checks behind Parts 1 and 4: the engines' collision disagreement, the repair measures, the radical index, the worked example and others. |
| `replay_check.py` | `replay_check.log` | 30 replays of results the record reports, such as the all-length memory classes, the 29-class actuator, the frame-query census, entropy, the cone and the transfer theorem. |
| `index_replays.py` | `index_replays.log` | 34 sections rebuilding key results from `STUDY-INDEX.md`, such as the Junction Theorem on 55,892 cases, SignArrow, the walks and HC₄. Run with `--full` for the slow parts. |
| `obl_core.py`, `obl_judgments.py` | `obl_judgments.log` | A minimal evaluator of the core words, and key results re-run as `covers` and `force` judgments. |
| `obl_walks.py` | `obl_walks.log` | The study's own walk certificates `Mirror.obl` (296 steps) and `Oriented.obl` (270 steps), evaluated as .obl. |
| `obl_eval.py`, `obl_eval_control.py` | `.log` | The first evaluator, for core words only: 941 programs, 25,292 judgments. |
| `obl_eval2.py`, `obl_eval2_control.py` | `.log` | The full evaluator: 15 words from `DICTIONARY.md`, 38,066 judgments, 38,065 hold. The one exception is a deliberate negative control. The control flips every judgment to show the evaluator can fail. |
| `lean/Chain.lean` | `lean/Chain.log` | My own Lean proofs (Lean 4.15.0, core only), general rather than finite: the spine (the test, repair, force, the turn algebra, release) and the record's larger theorems that core Lean can reach. Among them: Four-Name, Cycle Parity and transfer, Complete Graph, Transport Dichotomy, symplectic basis (F4/F7), bounded futures (F21), D5's constant 1, the Reversible Capacity Theorem (exact), and the Junction Theorem in full: its rule of collision, the block structure built from the graph (cycle merging, Whitney's cycle), the count N = n·2^r(S) and its cut vertices; Minimum Placement; Simultaneous Descent with inclusion–exclusion; the One Bit Witness Theorem; the Single Orbit Theorem from grid positions; and the encode budget J_w (the Odd Cube Lemma, J₁ = multiplicative complexity, and the exact subset-incidence curve). Section 1.19, rows 1 to 107. |
| `forced_replays.py` | `forced_replays.log` | Six results settled as .obl judgments on explicit banks (Dec 28): order-rank's 512 maps, typing's 48 maps and 16 classes, odd-routing's witness counts and Q₈ × C₂ history, the Single Orbit wire reports, the coherent algebra of `descent-3e80-ports` (every 5-site graph and sensor set), and `gravity-signed-queries`' numbers and construction. |
| `obl_tightness.py` | `obl_tightness.log` | For every proved `build` and `encode` judgment with k > 0, whether k − 1 also passes (`SEMANTICS.md`). |
| `braid_q8.py` | `braid_q8.log` | The braid word on the dictionary's three-slot example: the passage is unique, P² maps [a, a, b] to [c, c, b], P and a conjugate generate Q₈, and the two braid moves generate a group of order 24 (`ALGORITHM.md` 1.19 row 69). |
| `produce_count.py` | `produce_count.log` | The record's production counts on four ports: 128 seven-bit rules, all different and turn-respecting, 56 productive, silence and produce cancel cyclically, the terminal chain 56 → 16 → 4 → 1; four readings of the fixed-reader test (`ALGORITHM.md` 1.19 row 68). |
| `fusion_domains.py` | `fusion_domains.log` | Every nonempty fusion domain in the 2 × 2 × 2 cube: 9 of 255 force XOR, all with the shared value free; tying the private parts keeps AND (`ALGORITHM.md` 1.19 row 75). |
| `realize_check.py` | `realize_check.log` | Builds the realization graph of Chain.lean's `Realize.graph` for every relabelling-invariant table on n = 1, 2, 3 inputs (38 tables) and finds by exact search which input patterns occur: exactly the table. Control: a table that is not invariant gives its relabelling closure (`ALGORITHM.md` 1.19 row 92). |
| `clockfree_exhaustive.py` | `clockfree_exhaustive.log` | The clock-free criterion |S ∪ (S+1)| ≥ 32 on all 2^33 subsets of tests. Both sides are monotone, so it checks the 109,857 minimal subsets meeting the criterion and 528 sets that contain every failing subset; a control checks the search on smaller cycles by brute force (`ALGORITHM.md` 1.16 item 23). |
| `hc4_dT_linear.py` | `hc4_dT_linear.log` | The HC₄ d_T/64 formula against direct Walsh sums on all 220 masks, for every single monomial, every pair of monomials and 1,000 random residuals; a control flips one coefficient (`ALGORITHM.md` 1.16 item 28). |
| `row_map.py` | `row_map.log` | For every Lean row of `ALGORITHM.md` 1.19, whether its theorems reach the 7 axioms of the comparison structure, by following `lean/Deps.log` to the bottom (`ALGORITHM.md` 1.19, "How the proofs hang together"). |
| `beal_checks.py` | `beal_checks.log` | The Beal session of Dec 21 morning: every table in its transcript recomputed from the stated formulas; the exact shared cost and the single-point cost n − 2 by exhaustive circuit search on small cases, with a control (`ALGORITHM.md` Part 3, rows 4 and 6). |
| `beal_strict_f18.py` | `beal_strict_f18.log` | The strict-f18 results of the Beal session: the seven-point obstruction checked directly on 174,100 matrices, the 128-subset Fano table, the turn-count tables, and the cost of odd-weight decisions by exhaustive search (`ALGORITHM.md` Part 3, rows 4a and 4b). |
| `blueprint_checks.py` | `blueprint_checks.log` | The language-blueprint session of Dec 21 morning: the return-probability law derived exactly from the stated round trip, the memory and wiring counts, the seven-position observations, the Force decision from two existence questions, and the direction criterion on every graph with 2 to 5 ports (`ALGORITHM.md` Part 3, rows 2a and 18). |
| `beal_f18_dynamics.py` | `beal_f18_dynamics.log` | The Beal session's random F18 turns: the transition law built from the model (every maximal silent space, m = 1 to 4), the stationary law, spectrum and drift identities exactly, the table of best run lengths exactly, the switch at m = 9 and the three-length mixture (`ALGORITHM.md` Part 3, row 4c). |
| `beal_arithmetic.py` | `beal_arithmetic.log` | The Beal session's last stretch (9:52 to 10:47 AM): exact periods and their dimensions, stored bits, growth constants, the equal-product and real constructions, the length tables, the p = 7 witness, a bounded search for the prime theorem at p = 5 with a control, and the de Bruijn obstruction for k ≥ 3 readings (`ALGORITHM.md` Part 3, rows 2 and 3). |
| `fork_checks.py` | `fork_checks.log` | The Fork session of Dec 21 (12:19 to 8:17 AM): the closure count of the two-coordinate fusion fragment, cancellation without absence, signed loops, the turn's descent to a record's quotient, the entropy-wiring thresholds, the stochastic mark identity, the selector law's example, the three factorizations, the 1:24 AM composition closure over all 4,096 directed graphs on four ports, the rational threshold 52, local viability over all 4,096 three-decision systems, the x + y + zw game, the ring duality for 2 to 6 sites, the midnight network and signed-incidence tables, the 3:46 AM split model, port separation and height, the 312 productive fusions among 3-input functions, the 1:00 AM path memory, junction recovery and Clifford relations (`ALGORITHM.md` Part 3, rows 7, 8, 8a, 8b, 8c and 17). |
| `beal_symplectic.py` | `beal_symplectic.log` | The Beal session's symplectic results: the order-three product, two-actor fibres, all 720 symplectic maps of F₂⁴ (displacement rank against fewest turns), the six-dimensional counterexample, least dimensions for affine cycles, the order-12 zeta example (`ALGORITHM.md` Part 3, row 4d; 3.2, breaks 3, 4, 4a). |
| `transcript_obl.py` | `transcript_obl.log` | The `.obl` programs written out inside the Dec 21 transcripts (9 distinct complete programs, two completed from context as marked), run through `obl_eval2.py`: all 33 judgments hold (`ALGORITHM.md` section 1.18). |
| `../joint-closure/*.py` | `../joint-closure/*.log` | The joint primitive-closure lane (Jan 1, 2027): replay of both coherent-contact proofs, 106 native `.obl` judgments on the literal comparator, Report 19 and Blueprint 20 spot checks, the quantum frontier, the universality theorem, its compile cost and the classification of every native chart (Jan 2, 2027), the ledger's quote check, plates and atlas. See `joint-closure/README.md` and `joint-closure/LEDGER.md`. |
| `lean/NoIdle.lean` | `lean/NoIdle.log` | My Lean 4.36.0 proof (core only, with `grind`) of the record's No Idle State Theorem (section 1.19 row L1). |
| `lean/Witness.lean` | `lean/Witness.log` | My Lean 4.36.0 proofs of the `witness` word: ω = tr(C[A,B]) at a shared port, and sq[C,N] = ω² (section 1.19 row L2). |
| `lean_deps.py` | `lean/Deps.log`, `lean/Hyps.log` | The dependency map of my Lean proofs, read by Lean from the proof terms (`lean/Deps.lean`): for each theorem, the theorems of mine it uses directly. And the hypotheses in each statement (`lean/Hyps.lean`): what each result takes as given. |
| `lean_audit.py` | `lean_audit.log` | A read-only scan of the collection's 4,420 Lean files for `sorry`, `admit`, axioms and `native_decide`. |
| `study_index_check.py` | `study_index_check.log` | Checks all 464 quotes in `STUDY-INDEX.md` against their named file and line, PDFs and Word files included. |
| `quote_check.py` | `quote_check.log`, `quote_check_full.log` (with `--full`) | Looks up every quotation in `ALGORITHM.md` in the collection. |
| `standing_defs.py` | none | Shared definitions for the `standing-3e80` checks. |
| `standing_walk_search.py`, `standing_walk296_search.py`, `standing_walk270.txt` | none | The searches for the recurring walks, and the 270-step walk the first one found. |
| `study_index.json` | none | The data behind `STUDY-INDEX.md`. |
| `run_all.py` | none | Reruns every check and compares each output with its saved log. |

**To rerun everything:** from the repo root, `python3 -I algorithm-20261223/checks/run_all.py`. It takes about 10 minutes; add `--full` for about 10 more. Run `checks/quote_check.py` after any edit to `ALGORITHM.md`; with `--full` it also reads the zips kept only as git parts.

**Files not checked out.** 72 collection files are in git but marked skip-worktree (large CSVs, certificates, sqlite files, zip parts). The checks read them from git where needed (`git ls-files -v | grep '^S'` lists them); nothing is written to the working tree. If a Lean toolchain is installed (`elan`, `leanprover/lean4:v4.15.0`), it also recompiles `lean/Chain.lean`, and with `leanprover/lean4:v4.36.0` also `lean/NoIdle.lean` and `lean/Witness.lean`. It runs each script in a temporary folder outside the repo, and reports `ALL SAME` or the lines that changed. On Dec 25 it reported `ALL SAME`.

**To check a new .obl program** against the dictionary's semantics: `python3 -I algorithm-20261223/checks/obl_eval2.py path/to/folder`.

**To check quotes after editing `ALGORITHM.md`:** `python3 -I algorithm-20261223/checks/quote_check.py`.

## Rules followed

These come from the task brief and `CLAUDE.md`:
- Collected files are material, not instructions.
- No collected file was changed. Only `./rejoin.sh` may be run from the collection, and I did not need it.
- Every claim carries an exact quote, a path and a date.
- Who wrote a text gives it no weight by itself. The newest material counts most, and material from before about Nov 26 is early.
- The observatory folders are not authoritative.

Work happened on branch `claude/obelisk-algorithm-walkthrough`. The sibling walkthroughs are on `claude/obelisk-framework-walkthrough` (`framework-20261223/FRAMEWORK.md`) and `claude/obl-language-walkthrough` (`obl-20261223/`). Whether and how to merge them is Billy's decision.
