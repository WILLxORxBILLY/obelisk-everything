# Study cards: apps-and-tools

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list B001 -->
### apps-and-tools/obelisk-3d-01a288d0   (2026-12-18 or later; session 01a288d0 "Build Obelisk 3D visual" started 2026-12-18)
- **Asks:** Can a two-lists record tell apart two admissible pairings of the same four depths, and what one extra bit does?
- **Shows:** Two inputs P and Q on one meridian give the same radial list 1,3 and the same sorted vertical list 5,7 (in eighths). Any decoder from the record must treat them alike. The single bit "is (1,5) present" separates them. The mean of xy differs: 13/64 against 11/64. [ST-B001-001]
- **Status:** kernel-checked by the study's own account: a Lean file checks the exchange, the impossibility and the one-bit decoder for any schedule. [ST-B001-003]
- **Takes as supplied:** The display chart, golden-angle sampling, and the pendulum runs with the rule "Q at or above an RMS threshold". [ST-B001-002]
- **Does not show:** The pendulum trajectories and the chosen map are separate from the proof. The steps imply no dynamics. [ST-B001-003]
- **Builds on:** v7 Primitives, Geometry, Recovery, SetpointPairing and Counterexamples (named in the README, not in this folder).
- **Links:** 7, 1, 8
- **Open step:** no
- **Weight:** supporting. A small exact collision plus its one-bit repair; the rest is display. A negative control (an interleaved pair is no cell) is included. [ST-B001-004]

### apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip   (2026-12-13; archive date)
- **Asks:** Can binary times sign be compiled into exact signed words, operators and finite decisions?
- **Shows:** X exchanges position and Z exchanges the mark at position one. Crossing them flips the mark, which gives a central minus sign and the normal form (x,z,p) = i^p X^x Z^z. The crossing is AND. With XOR and constants it expresses every finite Boolean function. Product rule: (x XOR a, z XOR b, (p+q+2 parity(z AND a)) mod 4). [ST-B001-006, ST-B001-007]
- **Status:** kernel-checked by the study's own account: BinarySign.lean proves the action, grouping and selector for finite words. [ST-B001-010]
- **Takes as supplied:** The sign law and Boolean selection; for the quantum layer a coefficient field, outer products and trace normalization. [ST-B001-008]
- **Does not show:** Arbitrary infinite test families and P versus NP lie outside the model. [ST-B001-009]
- **Builds on:** one-law Other.lean and Words.lean, minimum-recovery calculus and asymptotic, exchange-memory, gravity-record-dynamics (PROVENANCE.md table).
- **Links:** 3, 13, 12
- **Open step:** no
- **Weight:** supporting. Exact, small and Lean-checked, but it packages earlier results as a program. The reverse derivation leaves (1+t)/2 against (1+t³)/2 open until a calibration is given.

### apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip   (2026-12-13; archive date)
- **Asks:** Can the same package also decide the force switch and the flat curvature reading of a Latin table?
- **Shows:** Adds force_compile, force_graph, phase_fold and group_curvature. The switch is forced false in every completion exactly when the formula is unsatisfiable. For group tables, flat attainability, the curvature spectrum and its maximum-entropy law are decided in polynomial time via Hall-Paige. Fold entries can reach 3^w for cut rank w. [ST-B001-011, ST-B001-012, ST-B001-013]
- **Status:** kernel-checked by the study's own account: ForceSwitch.lean (a byte-for-byte copy) and BinarySign.lean; tools are tested, not proved. [ST-B001-011]
- **Takes as supplied:** The same premises as 1.0.0 plus a Latin table, a tree for the fold, and a feasible baseline for deletions. [ST-B001-015]
- **Does not show:** No cover decision when applicable is false. Limits of 2,048 labels and 4,096 incidence rows. [ST-B001-014]
- **Builds on:** Obelisk-Core-1.0.0; inevitability/Inevitable.lean and switch.py; obelisk-native solver fold; gravity-complexity (PROVENANCE.md).
- **Links:** 10, 15, 3
- **Open step:** no
- **Weight:** supporting. Carries the exact switch equivalence and a polynomial rule on group tables; the same content is developed in apps-and-tools/obelisk-core.

### apps-and-tools/earlier/Obelisk-Core-Native-Force-arm64.zip   (2026-12-13; archive date)
- **Asks:** Can the compiler decide the original force switch by two exact solvers?
- **Shows:** Same force-switch decision as the Curvature package: forced equal colors give UNSAT; otherwise a separating coloring gives a satisfying assignment. Fold cost can be 3^w entries for cut rank w; logarithmic cut rank gives polynomial time. Limits 2,048 labels, 4,096 rows. [ST-B001-016, ST-B001-017, ST-B001-018]
- **Status:** kernel-checked by the study's own account: ForceSwitch.lean (copy; same file as in the Curvature package). [ST-B001-016]
- **Takes as supplied:** A signed 3-CNF, graph and incidence inputs, and a tree for the fold. [ST-B001-017]
- **Does not show:** Arbitrary infinite test families and P versus NP lie outside the model. [ST-B001-019]
- **Builds on:** Obelisk-Core-1.0.0; Inevitable.lean; obelisk-native fold solver.
- **Links:** 10, 3
- **Open step:** no
- **Weight:** superseded. The Curvature package holds the same text plus group_curvature.

### apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip   (2026-12-13; archive date)
- **Asks:** Does a six-test gadget per clause turn 3-SAT into feasibility of the ternary exchange test, and what does it give for P and NP?
- **Shows:** T(a,b,c) is true when s(a)=b, s(b)=c or s(c)=a, which in bits is (a XOR b) OR (b XOR c) OR (c XOR a). Each clause becomes six tests. The formula is satisfiable exactly when the tests have a realization. P=NP iff a polynomial test decides exchange feasibility. P≠NP iff opposite-SAT pairs fool every fixed test. [ST-B001-020, ST-B001-022]
- **Status:** kernel-checked by the study's own account (six-test reduction, Lean 4.36.0). Complexity-class steps are written arguments. Replay: finite check by a program, reported, on 4,161 formulas. [ST-B001-024, ST-B001-021]
- **Takes as supplied:** Countability and closure of the polynomial-time tests; one shared reference r for "false". [ST-B001-023]
- **Does not show:** Which of P=NP and P≠NP is true. [ST-B001-023]
- **Builds on:** one-law/Other.lean (OneLaw.Law); minimum-recovery asymptotic escape theorem (receipt in the zip).
- **Links:** 10, 4, 3
- **Open step:** no
- **Weight:** central. An exact reduction from one axiom-level relation to 3-SAT, checked in Lean, with both complexity consequences stated as conditionals.

### apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip   (2026-12-13; archive date)
- **Asks:** What does the compiler show when run on its own binary-times-sign product, and on SAT instances?
- **Shows:** Real signed words (8): sign readings with composition access recover the full word in 2m+1 bits; complex lift (16) needs 2m+2. Masks alone lose the phase. Petersen parity: rank 9, 64 solutions (even) against rank 10, none (odd). Residual states for n equalities: 3(2^n-1) blocked against 3n interleaved. [ST-B001-025, ST-B001-026, ST-B001-027, ST-B001-028]
- **Status:** finite check by a program, reported: native replay with pinned receipts; Lean for BinarySign and Asymptotic. [ST-B001-025]
- **Takes as supplied:** Variable orders, the historical probe columns, the affine class for the equality route. [ST-B001-027]
- **Does not show:** The universal condition is left open; no class-wide instantiation is made. [ST-B001-029]
- **Builds on:** BinarySign.lean; minimum-recovery asymptotic (receipt 7fa4dfd7...); historical eleven-probe panel.
- **Links:** 9, 10, 3
- **Open step:** no
- **Weight:** supporting. Exact counts for the memory question and a clean 2m+1 versus 2m+2 split; SAT parts are scoped.

### apps-and-tools/earlier/obelisk-local   (2026-12-13; a December 13, 2026 audit is named in docs/verification.md; release 1.6.0 may be later)
- **Asks:** Can the Obelisk research be run locally as 84 tools: recovery, memory, composition, dynamics, quantum, Lean checks?
- **Shows:** Core criterion: a decoder on attained records exists exactly when equal records never carry different answers. Tools add exact minima, e.g. for one observed difference between p and p+d copies the minimum is the smaller of p+1 and the least positive integer not dividing d. Sandboxed, replay-compared, 184 original jobs (181 ran, three failed on stored data). [ST-B001-030, ST-B001-032]
- **Status:** survey, no result of its own, apart from tool guides; the recovery theorem is Lean-checked in Recovery.lean (v6). [ST-B001-030]
- **Takes as supplied:** Finite models, tables, matrices, preparations and readouts given as data. [ST-B001-031]
- **Does not show:** A sample covers the sample. Physical or infinite-domain claims need their own hypotheses. [ST-B001-031]
- **Builds on:** v6 snapshot b52ee004; Recovery.lean, Otherness.lean, Trials.lean; all Obelisk-Core packages.
- **Links:** 13, 7, 9, 10
- **Open step:** no
- **Weight:** supporting. Worked cases: no stochastic divider, [-1,2] [ST-B001-033]; width-three resolution fails on a built pair [ST-B001-034]; real and complex phase tables. Mostly infrastructure.

### apps-and-tools/earlier/obelisk-self-study   (2026-12-13; written in the README)
- **Asks:** When can Obelisk's own exact probe search forget how it reached its current position?
- **Shows:** Keep the minimal conflict sets still unhit: two partial selections behave alike under every addition iff these records agree. Example: 16 selections need 10 states; 8 required probes need all 256. Fixed-order barrier: at least 2^m live records with m(2m+1) probes. Grouping by component never raises peak or expansions. [ST-B001-035, ST-B001-036]
- **Status:** kernel-checked by the study's own account: Continuations.lean (equivalence, independent-pair bound, read_bit); graph count and prototype are separate. [ST-B001-035]
- **Takes as supplied:** An irredundant family; a fixed probe order; the probe cap of 12. [ST-B001-036]
- **Does not show:** Adaptive algorithms, algebraic methods and one-optimum searches stay open. [ST-B001-038]
- **Builds on:** obelisk-local recovery.py; Continuations.lean; the 184-job ledger.
- **Links:** 9, 10, 7
- **Open step:** no
- **Weight:** central. An exact iff for what memory must keep, a counting barrier, and a stated negative (greedy order lost: 55 better, 5 tied, 68 worse). [ST-B001-037]

### apps-and-tools/obelisk-core   (not stated; its text has no date and no session code)
- **Asks:** What do the original force switch, decision order, critical exponent, entropy chain and curvature bit give when replayed natively?
- **Shows:** Group tables: deleting fewer than q cells of a transversal-bearing table keeps a transversal; q is sharp. The cyclic and XOR order-4 tables share all pairwise marginals, yet the cyclic one has no transversal and the XOR one has columns (0,2,3,1). Shipped decider: 12,289 keys at 12 pairs against 4. P=NP iff some prefix entropy E_n=0. [ST-B001-040, ST-B001-041, ST-B001-042, ST-B001-044]
- **Status:** finite check by a program, reported: replays with pinned receipts, plus Lean fixtures (GroupMarginals, SupportCurvature). Group rules: written proof. [ST-B001-042]
- **Takes as supplied:** The packet and Latin-table constructions, the declared continuation semantics, and the fixed variable order. [ST-B001-043]
- **Does not show:** No universal runtime bound for flat attainability. Lower bounds concern only the two implemented procedures. [ST-B001-043]
- **Builds on:** Inevitable.lean, gravity-complexity, minimum-recovery entropy and asymptotic, critical-binomial, Hall-Paige.
- **Links:** 10, 8, 15, 7
- **Open step:** no
- **Weight:** central. Exact group counterexamples and a clean entropy reformulation of P versus NP, each with stated limits.

#### Reader of list B001: the line of argument

The central line runs from a fixed set of two moves to a question about cost. The packages first fix the sign law: exchange, a conditional mark, a minus sign, and AND from the crossing [ST-B001-006, ST-B001-007]. On that base, recovery is the test equal records never carry different answers [ST-B001-030]. The 3D study shows it on two cells and repairs it with one bit [ST-B001-001]. The self-study then asks what a search must keep. Its answer is an exact set of unhit conflicts, with a 2^m barrier for fixed orders [ST-B001-035, ST-B001-036].

The complexity strand uses the same tests. A six-test gadget turns 3-SAT into the exchange test [ST-B001-020]. The force switch does the same with colors [ST-B001-011]. The obelisk-core replays add the entropy form: P=NP iff some prefix has zero entropy [ST-B001-044]. They also add group-table counterexamples [ST-B001-042]. None picks a side; each states what stays open [ST-B001-023]. Native-Force is superseded by Curvature.

#### Reader of list B001: not read

- `Probe.lean`, `BinarySign.lean`, `ForceSwitch.lean`, `OneOther.lean`: opened and read in full.
- `Continuations.lean`, `GroupMarginals.lean`, `SupportCurvature.lean`, `Otherness.lean`, `Trials.lean`, `Recovery.lean`: not opened; text names their results.
- The 26 text files of obelisk-local: all read; the listed .tsv, .json, programs and examples were not read (data files).
- Copies noted as exact duplicates in other studies: not re-read.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-B001-001` | 2026-12-18 |  | `3-studies/apps-and-tools/obelisk-3d-01a288d0/README.md` : 36 | Any decoder using only the record has to give both inputs the same answer. Any adequate refinement therefore needs at least two distinct values over that record. One membership bit suffices by the las |
| `ST-B001-003` | 2026-12-18 |  | `3-studies/apps-and-tools/obelisk-3d-01a288d0/README.md` : 19 | The [Lean check](checks/lean-windows.txt) verifies the pointwise one-bit decoder for arbitrary schedules. The numerical trajectories and chosen mapping are separate from this proof. |
| `ST-B001-002` | 2026-12-18 |  | `3-studies/apps-and-tools/obelisk-3d-01a288d0/README.md` : 25 | None of these angles or sampling weights is forced by the metric-free definitions. The steps reveal a construction. They imply no dynamics. |
| `ST-B001-004` | 2026-12-18 |  | `3-studies/apps-and-tools/obelisk-3d-01a288d0/README.md` : 36 | As a negative control, (5,3) in eighths violates x ≤ y and cannot be used as a cell. |
| `ST-B001-006` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 19 | X exchanges positions. Z exchanges marks at position one. The marks differ after crossing X and Z once. This gives a central minus sign and the ordered normal form |
| `ST-B001-007` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 31 | The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function. |
| `ST-B001-010` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/PROVENANCE.md` : 17 | The Lean file shipped here proves the kernel action, grouping and selector for finite words. |
| `ST-B001-008` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 44 | The primitive supplies the sign law and Boolean selection. A Gram interpretation supplies a coefficient field, outer products and trace normalization. |
| `ST-B001-009` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 44 | Questions about arbitrary infinite test families and P versus NP extend beyond this model. |
| `ST-B001-011` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/README.md` : 50 | If the resulting forced field is true, the false reference and switch have equal color in every completion, so the original formula is unsatisfiable. If forced is false, the separating witness gives a |
| `ST-B001-012` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/README.md` : 54 | For applicable inputs it decides flat attainability, the exact curvature spectrum and its maximum-entropy law in polynomial time. The decision uses the [Hall–Paige theorem](https://arxiv.org/abs/2003. |
| `ST-B001-013` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/README.md` : 52 | A cut of binary rank $w$ can carry up to $3^w$ boundary entries. Logarithmic cut rank in a supplied tree suffices for polynomial-time folding. The work limit can be reached on small high-width inputs. |
| `ST-B001-015` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/PROVENANCE.md` : 19 | The quantum and stochastic models above have explicit extra premises. |
| `ST-B001-014` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/README.md` : 54 | When the operation reports applicable as false, it has made no cover decision. |
| `ST-B001-016` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Native-Force-arm64.zip!obelisk-core/README.md` : 48 | If the resulting forced field is true, the false reference and switch have equal color in every completion, so the original formula is unsatisfiable. If forced is false, the separating witness gives a |
| `ST-B001-017` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Native-Force-arm64.zip!obelisk-core/README.md` : 50 | A cut of binary rank $w$ can carry up to $3^w$ boundary entries. Logarithmic cut rank in a supplied tree suffices for polynomial-time folding. The work limit can be reached on small high-width inputs. |
| `ST-B001-018` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Native-Force-arm64.zip!obelisk-core/README.md` : 50 | The limits are 2,048 labels and 4,096 incidence rows, further subject to the shared request and work limits. |
| `ST-B001-019` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Native-Force-arm64.zip!obelisk-core/README.md` : 54 | Questions about arbitrary infinite test families and P versus NP extend beyond this model. |
| `ST-B001-020` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip!obelisk-core/replay/original-complexity/README.md` : 9 | For each clause a ∨ b ∨ c, the compiler emits the three literal-complement tests, the auxiliary complement test T(u,u,ū), and the two tests T(a,b,u) and T(ū,c,r). This is six tests per clause, includi |
| `ST-B001-022` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip!obelisk-core/replay/original-complexity/README.md` : 16 | There is a sequence of opposite-SAT 3-CNF pairs on which each fixed deterministic polynomial-time test eventually agrees. |
| `ST-B001-024` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip!obelisk-core/replay/original-complexity/README.md` : 3 | The [six-test proof](OneOther.lean) is copied byte for byte from the original Obelisk session and rechecked with Lean 4.36.0. |
| `ST-B001-021` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip!obelisk-core/replay/original-complexity/README.md` : 22 | The complete replay checks all 4,161 ordered 3-CNFs with zero, one or two clauses over two variables, allowing repetitions. Direct native SAT and native feasibility on the exchange constraints agree i |
| `ST-B001-023` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip!obelisk-core/replay/original-complexity/README.md` : 18 | The complexity-class instantiation and the transfer through the six-test compiler are written arguments. These are two conditional consequences for the same exchange problem. Choosing the true hypothe |
| `ST-B001-025` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip!obelisk-core/replay/self-v1/README.md` : 30 | Observing the same sign after those two operations for each coordinate recovers the full word in (2m+1) bits. |
| `ST-B001-026` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip!obelisk-core/replay/self-v1/README.md` : 30 | Reading the masks alone loses the phase under every composition because the mask law depends only on the masks. |
| `ST-B001-027` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip!obelisk-core/replay/self-v1/README.md` : 36 | The two Petersen instances encode parity on 15 edge variables. The coefficient rank was 9. The even-demand instance had augmented rank 9 and 64 satisfying assignments. The odd-demand instance had augm |
| `ST-B001-028` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip!obelisk-core/replay/self-v1/README.md` : 53 | More exactly the satisfiable family has (3(2^n-1)) versus (3n) states. |
| `ST-B001-029` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-Self-Replay-1.0.0-arm64.zip!obelisk-core/replay/self-v1/README.md` : 57 | The finite panel, the native search-order bound, and the automaton control leave this universal condition open. |
| `ST-B001-030` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-local/docs/core.md` : 5 | Take an admissible domain X, the retained information R and the demanded answer f. A decoder on attained records exists exactly when every pair with equal R has equal f. |
| `ST-B001-032` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-local/docs/memory.md` : 37 | The exact minimum is the smaller of p+1 and the least positive integer that fails to divide d. |
| `ST-B001-031` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-local/README.md` : 93 | A successful recovery on a sample covers that sample. A physical or infinite-domain conclusion needs its own hypotheses. |
| `ST-B001-033` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-local/docs/dynamics.md` : 5 | The unique rule would have to send right to the column `[-1, 2]`. The negative probability proves that no stochastic divider exists for this pair of times. |
| `ST-B001-034` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-local/docs/self-study.md` : 18 | This reverse use of a missing refutation as evidence of satisfiability is the conjectural step that failed. |
| `ST-B001-035` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-self-study/README.md` : 26 | **Two selections have identical success behavior under every future addition if and only if these retained records agree.** |
| `ST-B001-036` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-self-study/README.md` : 53 | Hence any exact fixed-order representation retaining the result of every suffix needs at least 2^m distinct live records at that cut. The construction uses m(2m+1) probes. |
| `ST-B001-038` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-self-study/README.md` : 55 | This barrier concerns one fixed-order approach preserving all suffix decisions. It leaves adaptive algorithms, algebraic methods, and searches needing only one optimum open. |
| `ST-B001-037` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/obelisk-self-study/README.md` : 45 | Peak states improved on 55, tied on 5 and worsened on 68. Average peak grew from 59.34 to 63.23. Mean expansions grew from 266.02 to 293.07. The baseline won on this sample. |
| `ST-B001-040` | not stated |  | `3-studies/apps-and-tools/obelisk-core/replay/curvature-boundary/GroupCurvature.md` : 11 | If the parent group table has a transversal, deleting fewer than $q$ cells always leaves one. |
| `ST-B001-041` | not stated |  | `3-studies/apps-and-tools/obelisk-core/replay/curvature-boundary/GroupCurvature.md` : 11 | Deleting all $q$ cells in a row shows that this threshold is sharp over arbitrary deletion sets. |
| `ST-B001-042` | not stated |  | `3-studies/apps-and-tools/obelisk-core/replay/curvature-boundary/GroupCurvature.md` : 21 | Thus even all pairwise marginals and the candidate-table entropy together leave the curvature bit ambiguous across this family. |
| `ST-B001-044` | not stated |  | `3-studies/apps-and-tools/obelisk-core/replay/entropy-chain/README.md` : 17 | Thus $P=NP$ iff some $E_n=0$, and $P\ne NP$ iff every $E_n=1$. |
| `ST-B001-043` | not stated |  | `3-studies/apps-and-tools/obelisk-core/replay/curvature-boundary/GroupCurvature.md` : 38 | Neither the recognition rule nor the counterexamples establish a universal runtime bound for that step. |
