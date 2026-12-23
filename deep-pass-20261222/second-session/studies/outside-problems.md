# Study cards: outside-problems

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list B085 -->
### outside-problems/obelisk-paper-discovery-20261220   (2026-12-20; folder name and latest dated source path in the text)
This card is part 1 of 3: the catalogue, the six-mode check output and four recovered files.

- **Asks:** Which papers, results, conversation sources and archived studies exist across the Obelisk work, and what does each claim?
- **Shows:** 269 entries: 159 manuscripts, 13 branch editions, 37 further results, 29 conversation sources, 31 archive sources. Among them: in three cone drawings a move never raises volume exactly when each target lies in the moved cell's region or the cone; six fermionic modes have minimum purity 23/128. [ST-B085-001, ST-B085-002, ST-B085-004]
- **Status:** survey, no result of its own. "Labels describe the cited evidence"; nothing was replayed for this card. [ST-B085-001]
- **Takes as supplied:** Each source's own report. For the never-raises equivalence: the three named drawings and move targets in the slab (between floor and top-point height). [ST-B085-003]
- **Does not show:** Entries can overlap. The six-mode script checks finite arithmetic only; the reduction and orbit classification are written arguments. [ST-B085-001, ST-B085-005]
- **Builds on:** Reconciliation.md, Coverage.md, Papers.csv; the Exchange and Reconstruction notes; recovered files 116410, 117681, 118400, 118978 (read here); Lean module WeekFacts (tracker #31, #42).
- **Links:** 14, 7, 9, 5, 1
- **Open step:** yes. The recovered 2026-10-19 synthesis takes state as whatever the next moment depends on, and leaves open whether the trace shapes the state space or only where the next configuration lands.
- **Weight:** supporting. An index; its value is locating results. The never-raises equivalence inside it is exact and closes a question.

Notes on the four recovered files (read in full):
- 116410-SYNTHESIS.md (2026-10-19): a threading and change ledger, "not a theory change". It records TC-016, state = configuration + trace + unknown remainder. It reports that for any n >= 2, each expression can carry 1/n of the shadow gap while g_shadow/g_density is arbitrarily large, and a wrong-sign case (observed change +0.0212, true -0.0657).
- 117681-RESULTS.md (2026-10-27): the never-raises equivalence, reported proved in Lean (114 declarations; axioms propext, Classical.choice, Quot.sound). Straight down can raise the tent and sector volume, never the sweep. Straight pull can raise the sector, never the tent or sweep.
- 118400-RESULTS.md (2026-10-27): synthetic run on a shared squeeze of measurements. With 10 writers, a 3% squeeze that shrinks distance against height already fails the counting rule.
- 118978-RESULTS.md (2026-10-27): synthetic run. Blur raised the estimated gap at all 72 grid places under the tent and sweep; this is guaranteed only for the tent without the height cap.

Catalogue caution: MS004 gives 14 AND gates sufficient for HC4, while the BR05 branch abstract still says 9 <= J1(HC4) <= 15. The catalogue says to use the later fourteen-gate construction.

#### Reader of list B085: the line of argument
The catalogue is a map, not an argument. Its entries fall into several lines: charge and exchange from pair comparisons; recovery as constancy on fibres (equal records, same answer); memory needed for future tests; separate mathematics and quantum-information papers; and an October cone-drawing line. In the recovered files, the cone line runs: three candidate drawings, an exact never-raises criterion, then synthetic tests of whether blur or shared squeeze would let a measurement tell the drawings apart. None of this selects a drawing. The 2026-10-19 synthesis joins geometry to memory by placing the trace outside the cone and outside the volume gap.

#### Reader of list B085: not read
- Parts 2 and 3 of this study (the other recovered files: 119029, 119074, 119134, 119155, 119528, 119585, 119805, 120177, 120588, 120619, 120706, 125736, 130280) are not in this batch's list.
- Sources that the catalogue links (manuscripts, transcripts, PDFs, Reconciliation.md, Coverage.md) were not opened.

<!-- reading list B086 -->
### outside-problems/obelisk-paper-discovery-20261220   (2026-10-27; dates written in the texts) (part 2 of 3)
- **Asks:** What can be proved, or tested on made-up data, about three rules (tent, sector, sweep) giving each cell a drawn region around the cone?
- **Shows:** Lean, all three rules: covered cells add nothing; separated wedges (side bands a region can reach) make gaps add; turning two cells apart never lowers volume. "Lowering never raises volume" fails for tent and sector, holds for sweep. Synthetic runs: independent stands (starting places) beat repeated looks; writers settling on own targets mislead group answers; anchors (known reference passages) remove straight reader squeezes, not curved ones. [ST-B086-001]
- **Status:** kernel-checked by the study's own account for the Lean parts; the simulations are reported finite runs. [ST-B086-002]
- **Takes as supplied:** The three rules (unselected), and for motion a declared test law: each cell moves to shrink the drawn region fastest. Readers, noise and writers are invented. [ST-B086-003]
- **Does not show:** No derivative of volume in Lean, so the pull reading is prose; nothing about real writers, readers or text. [ST-B086-004]
- **Builds on:** Trackers #17, #29, #30, #43, #52, #55, #64, #73, #75, #76; CellRules.lean, WeekFacts.lean, NeverRaisesInstances.lean, Wedges.lean.
- **Links:** 1, 11, 7, 14
- **Open step:** yes. Under the declared law, the turning part of two cells' pull is toward each other or zero, never apart; which drawing rule holds is left to a real-motion test.
- **Weight:** central. Exact theorems for all three rules; a mirror argument fixes the sign of sideways interaction without any closed form.

#### Reader of list B086: the line of argument
Four Lean reports fix exact geometry. Heredity (a covered cell's region lies inside its coverer's) makes dropping covered cells exact (119155). A tangent-plane argument bounds every region by a wedge, so separated cells add (120177). Mirroring shows turning apart never lowers volume (120619, imports Wedges). The "never raises" equivalences survive restriction to true cells (120706). Seven simulations ask whether motion could choose the rule: repeated looks keep a bias floor, pooled stands do not (119074, 119585); settlers defeat the checks (119029, 119134); neighbours matter beyond 30 degrees (119805); ordering readers miss a hundredth of blur, and anchors cannot detect unequal treatment (120588, 119528).

#### Reader of list B086: not read
Parts 1 and 3 of this study: not in this batch. Lean sources, review files, scripts, logs and data named in the 11 result files: not on the reading list and not opened. All 11 listed files were read in full.

<!-- reading list B087 -->
### outside-problems/obelisk-paper-discovery-20261220 (part 3 of 3)   (2026-10-19 for the envelope synthesis, written in its text; manuscript date not stated, its text reaches "September23" seals)
- **Asks:** Two recovered documents. Should a density boundary replace the hard-max envelope (the outer surface over all expressions)? Can the three layers L1, L2, L3 be built consistently as finite mathematics?
- **Shows:** (a) With n≥2 and any T, some configuration has shadow/density volume ratio above T while each expression holds exactly 1/n of the gap; no reverse constant exists either. (b) Manuscript: a conditional construction joins the layers for arbitrary finite admissibility data meeting a representability condition. [ST-B087-001, ST-B087-002]
- **Status:** written proof. Envelope note is a proposal; manuscript's newest edition awaits acceptance. [ST-B087-001, ST-B087-002]
- **Takes as supplied:** The chain V=L2×L3 with L1 as precondition; declared interface choices and update laws; synthetic configurations; for (a) a frozen Gaussian level-set construction. [ST-B087-003]
- **Does not show:** No cone optimality without a stated comparison class. Whether trace shapes the state space or only the next configuration is open. No empirical validation. [ST-B087-004, ST-B087-005]
- **Builds on:** Envelope run reports W1, W2, W3 and CURRENT-POSITION; manuscript includes CONJECTURE.md, MODEL.md, PROOF.md and proofs/*.md, not in this slice; issues #425, #439, #441.
- **Links:** 1, 5, 7, 11, 14, 15
- **Open step:** yes. The envelope note leaves open whether trace shapes states or only the next configuration (TC-016); the manuscript chooses no universal dynamics law and calls interaction mechanism application-dependent.
- **Weight:** routine. One exact negative about a display choice; the manuscript summarizes proofs that are not in this slice.

### outside-problems/beta-spectrum   (2026-12-16, written in the README)
- **Asks:** When products across disjoint cells are fixed, what is the exact memory dimension per station β, and how can added triples change it?
- **Shows:** β=2^(2n−w), w the largest number of odd phases mod 4; a binary-code maximum. Qubit costs: n and n+2 to 2n. Threshold question NP-complete on succinct input. Removing one triple from the 57 or 247 examples leaves only costs 2ⁿ or 4ⁿ. [ST-B087-006, ST-B087-007]
- **Status:** written proof; local algebra Lean-checked; group bounds and censuses by executable checks. [ST-B087-009]
- **Takes as supplied:** The existing experiment of Contract.md; n cells with 4ⁿ labels; a native comparison of binary cross products; forced disjoint products. [ST-B087-008]
- **Does not show:** No efficient algorithm for arbitrary triples, no publication priority, not that every unrestricted optimum is a power of two. [ST-B087-009]
- **Builds on:** Contract.md, the Native Rank proof, the earlier Last Triple calculation, the 57- and 247-triple examples; Max Cut hardness (Garey, Johnson, Stockmeyer 1976).
- **Links:** 10, 4, 6, 15, 9, 14
- **Open step:** no.
- **Weight:** central. Exact cost formula, a closed family of continuations, and a counterexample: equal zero form spaces, costs 16 and 64. [ST-B087-010]

#### Reader of list B087: the line of argument

The two studies do not depend on each other. Beta-spectrum is self-contained exact mathematics: once disjoint products are forced, cost reduces to solving signed equations mod 4, hence to a binary code. The Central Rank Theorem extends the rank formula when commutators are central and forms descend. The two-addition theorem settles every continuation of two sharp starting families. The 26-triple against 57-triple collision shows the pairwise form data alone cannot fix cost.

The paper-discovery slice holds two older recovered texts. One rejects a density surface as a replacement envelope. The other records a conditional three-layer construction and says which choices stay unsupplied.

#### Reader of list B087: not read

- `beta-spectrum/Contract.md`: not on the reading list; the list says one text file is an exact copy of a file in computation/commutation-elimination.
- `beta-spectrum/Phase.lean`, programs, JSON, logs, plates: not needed under the brief.
- Parts 1 and 2 of obelisk-paper-discovery-20261220 and the other files in its `recovered-seagate` folder: not in this list.
- The files the manuscript pulls in with `!include`: not in this list.

<!-- reading list B088 -->
### outside-problems/c76-fusion-2cat   (part 1 of 3; on or after 2026-12-19; a date written in concordance/README.md, other files read give none)
- **Asks:** After gauging a proper subgroup of Q8 x C2, can the boundary still tell the C76 twist (a marked bulk 4-cocycle) from zero twist, and with which operations?
- **Shows:** All 7 order-eight subgroups detect C76 by fusion; the other 11 agree on tested diagonal tables. Stated generated returns collide at every finite depth. Added operations detect it; one matched line recovers the twist from exact probabilities, absent a background promise, exactly when coherence c > 1/2. Bare click rates differ by 1/2097152 (minimum 8 wires, 2 returns, 4 reflections in the stated geometry), yet no finite record of fresh trials is conclusive. [ST-B088-001, ST-B088-004]
- **Status:** kernel-checked by the study's own account. Lean cores; physical translations and censuses written or Python. [ST-B088-005]
- **Takes as supplied:** Two-site quaternion boundary model, Lin-Wang-Zheng fusion formula, gate menu, sampler, reflection calibration, reset, and each added projector, line, cup or joint measurement. [ST-B088-002]
- **Does not show:** That the bulk class grants any added operation or a device; no formal fusion 2-category; no bare click exclusive to C76. [ST-B088-003, ST-B088-005]
- **Builds on:** Lin-Wang-Zheng arXiv:2611.40806; obelisk-v7 ComparisonTheorem.lean and recovery theorem; q8xz2.py; CosetTransport; sibling studies such as duality, moving-cuts, shared-reference, local-cup, three-returns, endpoint-depth.
- **Links:** 6, 7, 11, 9, 10, 8, 14, 12, 15
- **Open step:** yes. The boundary data and conservation laws do not select the interaction: which gate, sampler or measurement occurs is supplied, and identity and reflection give different records. [ST-B088-002]
- **Weight:** central. Exact separations, all-depth collisions and sharp minima show which added operation makes a hidden twist readable.

#### Reader of list B088: the line of argument
The gauging census (with a Lean companion) shows C76 survives in boundary fusion data. The later files ask whether an experiment can read it. Sign readings and closed traces settle the categorical question (one extra bit). Then supplied access is removed step by step: wire duals and adjunction, adaptive sampled returns, and probabilities all collide because a parity sector or sign sum is conserved. Each repair names the missing resource: an equal-copy projector, a coherent line (sharp threshold c > 1/2), a joint measurement, a cyclic cup preparation. With sampled returns and reflections only, rates separate but every finite transcript collides. Eight wires, two returns and four reflections are sharp in their stated models. A two-return circuit kills all commuting histories, so that obstruction route fails; its amplitudes are identical in both worlds. The concordance adds: the smallest record depends on which futures are allowed. In sum: existence of a distinction in the fusion data does not grant the operation that observes it.

#### Reader of list B088: not read
- Parts 2 and 3 of this study: not in this list.
- The 133 Lean files: none opened; theorem statements are taken from the texts.
- Programs, data, logs, .obl files and images (about 353 files): excluded by the brief.
- 79 text files that are exact copies of files elsewhere: the list says not to read them.
- Linked files outside my list (such as duality, moving-cuts, three-returns): not read here.

<!-- reading list B089 -->
### outside-problems/c76-fusion-2cat   (not stated; no date in the slice's text and none in the reading list)
Part 2 of 3: the `obelisk-gauging-reduction` READMEs from `duality` to `obl-composition/source`.
- **Asks:** Which boundary operations, records and repeated trials can tell the untwisted theory from the C76 twist, and at what exact minimum cost?
- **Shows:** Wire duality, four invariant interactions and canonical monoidal maps are each blind at every finite depth. Added operations separate: width-four split (trace 6 versus 2), tag control (7 versus 5). With added gates, two sampled returns give click probability [t=s]/536870912. Native calls leave common mass at least 2⁻ᵈ. Involutive electric transport needs exactly d = log₂(|K|/|D|) signs. [ST-B089-001, ST-B089-002, ST-B089-005]
- **Status:** kernel-checked by the study's own account. Lean for stated finite semantics; diagram reductions and censuses lie outside it. [ST-B089-001]
- **Takes as supplied:** The two-site boundary, seed, duals, exact readout and sampled instrument; where used, extra gates, coherent diagram sums, weighted strips or vacuum loss. [ST-B089-003]
- **Does not show:** No Hamiltonian derived from the bulk class, no hardware realization or error tolerance, no theorem about all operations of a fusion 2-category. [ST-B089-003]
- **Builds on:** the parent fusion table; adjunction, born-effects, bare-returns, classical-returns, closed-dynamics, strip-intersection, three-returns, coherence and tensor-coherence studies; fundamental-9d56c052 compiler; open-probs Stage 5.
- **Links:** 7, 6, 11, 10, 9, 14, 5, 12, 15
- **Open step:** yes. The static record fixes no execution law: which interaction is admitted or selected, and whether a second test runs or is reported, stays open. [ST-B089-004]
- **Weight:** central. Exact blindness proofs at unbounded depth, paired with minimal separating repairs and counterexamples to self-enactment.

#### Reader of list B089: the line of argument
One test recurs: two worlds that give equal records cannot be decoded. Endpoint sign corrections make wire duality, invariant gates, copy rephasing, monoidal maps and mixed preparations blind at all depths. Each collision then names the missing operation, and a small witness restores detection: a vacuum split, a non-invariant gate, a tag swap, a tag control, a natural coupling, or two coherence conversions.

The sampled-return line prices the experiment. Moving a shared cut is blind; a coherent sum of two cup diagrams needs two returns. No fixed deadline works, but unbounded independent retries do. For the eight-wire grammar, an exclusive click needs at least three returns; at three fixed cuts physical strips cannot give one, while one freely weighted strip can.

`general` and `joint` count the signs needed exactly. `execution` shows that none of this records authorizes or selects a run. `obl-composition` also reports that the compiler under-certifies one two-gate lower bound: its emitted theorem is weaker than requested.

#### Reader of list B089: not read
- Parts 1 and 3 of this study: not in this batch.
- Lean, `.obl`, program, log and data files linked from the 21 READMEs: not opened; no card statement needed one.

<!-- reading list B090 -->
### outside-problems/c76-fusion-2cat   (2026-12-19 as earliest bound; dates written in the text: a 2026-12-17 session file and a 20261219 folder)
Part 3 of 3: the gauging-reduction overview, the synthesis map with its ten reading notes, and the substudies phase-reference, products, separate-returns, shared-reference, tensor-coherence, three-returns, unlabelled.

- **Asks:** Which boundary records and operations tell the C76 bulk (a chosen twist on Q8 x C2) from the zero bulk, and at what minimum cost?
- **Shows:** Equal records collide; one added operation can separate. One shared closure is blind at every depth; two closures give 20 versus 4. One addressed return gives 5/1024 versus 1/1024. Two free-object copies give 6 versus 2. Exact rates 49521 and 49265 over 536870912 select the program; fresh sampled transcripts cannot certify it (stated premises). [ST-B090-001, ST-B090-004, ST-B090-005]
- **Status:** kernel-checked by the study's own account. Physical readings are written deductions; some censuses are external computations. [ST-B090-001]
- **Takes as supplied:** The two bulk worlds, the marked two-site boundary, each menu's operations and normalizations, and one world bit shared by instrument and boundary; exact rates for program selection. [ST-B090-002]
- **Does not show:** No selection of a nonzero cocycle, microscopic coupling, hardware, or generation of the added operations from earlier ones. Retained coherent memory across further bare returns stays open. [ST-B090-002, ST-B090-003]
- **Builds on:** parent c76-fusion-2cat census (verify.py, lean-gauging/C76GaugingSeparation.lean); Lin-Wang-Zheng Theorem 3.1; v7 Recovery theorem; v8 fibre; earlier substudies (noisy-effects, naturality, invariant-composition, noncommuting-interference, commuting-panel, strip-intersection, bare-returns); Governor files.
- **Links:** 7, 6, 11, 9, 8, 15
- **Open step:** yes. It asks whether a permitted live instrument on retained coherent memory reaches a finite event with zero weight in one world and positive weight in the other; no earlier boundary operation is shown to supply the needed interaction.
- **Weight:** central. Many exact collisions, each with a counterexample or bounded minimal repair, all instances of one recovery theorem.

Details by substudy (each menu has its own operations; minima do not compare):

- Overview (gauging): gauge A = C4 x C2; one binary test on squares of the four invertibles separates. Five models: the A object ring decides "is it C76?"; the pair (N, J) identifies all five. Ranks 2, 3, 4 of the elementary ladder: the triangle test fails from rank 3, the outside-loop test survives.
- unlabelled: ordinary powers give 8^n/8 in both worlds at every length; the equal-action subspace of two copies has dimension 6 or 2.
- products: at rank 3, 10 bits for the marked table, 6 up to lift changes, 3 for the scalar class. Scalar phases with quarter-turn rephasing cannot separate the dihedral and quaternion laws; one kernel square does.
- tensor-coherence: 16 sign rules, 8 detect (p XOR q XOR r = 1); return 2 means C76, 6 or -2 means zero.
- shared-reference: single 2/2, reset 4/4, same live reference 20/4 (signed traces, not probabilities).
- phase-reference: generated references cancel the sign; with private random phases, agreement 8199/16384 versus 8191/16384.
- separate-returns: all cuts of width at most three collide; one four-wire addressed return separates, gap 1/256.
- three-returns: in the enumerated families, no added native return gives an exclusive click; rates may still differ. A supplied sum of diagrams does (21 or 43 terms).

#### Reader of list B090: the line of argument

All substudies use one test: a decoder exists exactly when equal records never go with different targets. Each proves a collision for one record, then adds one operation or observation that splits it, then asks whether older operations could produce that addition. The answer is usually no or unknown. Ordinary powers, one shared closure, boundary-generated phase references and widths up to three are blind. Two copies with a shared projection, two closures sharing a reference, an addressed return, or a coherent gate separate. The synthesis composes two ends: exact rates select and run the correct reversible program, while no finite fresh sampled history certifies it. So what remains is where the distinguishing record comes from, that is, which interaction actually occurs and reaches the controller.

#### Reader of list B090: not read

- Parts 1 and 2 of this study, including the other substudy folders: not in this reading list.
- Lean files, programs, data, logs, figures and index.html pages in this part: not opened; the brief says not to unless a line must be copied. No theorem was rebuilt or checked against its statement.
- External files named by absolute paths on another machine: not part of the list.

<!-- reading list B091 -->
### outside-problems/em-audit-2026-12-18   (2026-12-18 to 2026-12-19; dates written in the audit texts)
- **Asks:** Do the Lean files, Python checks and papers behind about 20 filed Obelisk problem-studies (em-p1 to p13, A1 to A3, P-versus-NP cycles 2 to 7) hold up when rebuilt cold and read against their sources?
- **Shows:** Eleven audit reports. Most Lean files compile with only the standard axioms (propext, Classical.choice, Quot.sound). Some do not: em-p1, em-p4, em-p5, A1, A2, A3 General ECC, and em-p2 CarbonHelixProbe fail, and em-p1, A1, A2 and A3 General ECC carry sorryAx. The cycle 5 file failed in wave 2 and compiled in wave 3. P versus NP stays open: cycles 3 to 7 give superpolynomial bounds only at bounded depth and linear bounds otherwise. [ST-B091-001, ST-B091-003, ST-B091-005]
- **Status:** survey, no result of its own. It reports other studies' kernel checks and finite checks. [ST-B091-001]
- **Takes as supplied:** The audited Lean files, the Python scripts, and the paper statements. Some steps, such as the Pauli trace expansion, are accepted as paper proofs plus Python checks. [ST-B091-002]
- **Does not show:** That P differs from NP. The bridge to it is an if-then statement whose superpolynomial hypothesis is never discharged. Dead route C1 to C6 results are negative. [ST-B091-003, ST-B091-004]
- **Builds on:** em-p1 to em-p13, A1 to A3, completeness-pnp-cycle2, pnp-cycle3 to 7 (named in the reports).
- **Links:** 10, 14, 7
- **Open step:** no
- **Weight:** supporting. It sorts which of the filed results are exact and which are only checked in Python or fail; it proves nothing new.

#### Reader of list B091: the line of argument
This one study is a second look at a set of earlier problem-studies. It rebuilds each Lean file cold and runs the Python checks. It then compares each claim with its source paper. The outcome is a map of what stands. Exact results include the 24-cell contextuality threshold of 1/2, the 576 and 11,520 group sizes for the C4 helix, and the twisted gauging identity. The P-versus-NP cycles give exact bounded-depth bounds and linear unrestricted bounds. They also give a list of dead routes (C1 to C6), including the failed multi-cut reuse route, where one change gate crosses almost all balanced cuts. A repair step is visible: cycle 5 failed to compile and then compiled. [ST-B091-001, ST-B091-004, ST-B091-005]

#### Reader of list B091: not read
Nothing was left unread. All 11 files in the reading list were read in full. No .lean, .json or program files were opened.

<!-- reading list B092 -->
### outside-problems/em-p12-p13-css-kms   (not stated; an audit folder dated 2026-12-18 already reads it)
Part 1 of 3: `p12-css-permutation-groups/source/main.tex` lines 1-3777. That text is the outside paper (Koh and others, "Achieving the limits of automorphism gates"), not the study's own result. The study's answer is in the local Lean files; only headers and theorem statements were opened.
- **Asks:** Can self-dual CSS codes (quantum codes with separate X and Z checks, alike up to relabelling) realize every binary symplectic or orthogonal logical action by qubit permutations, for 6 <= k <= 8?
- **Shows:** Yes, by explicit strictly self-dual codes: [[66,6,4]] gives all 23,040 of O(6,F2); [[318,6]] all 1,451,520 of Sp(6,F2); [[319,7]] all 1,451,520 of O(7,F2). For O(8,F2), order 185,794,560, the Lean theorem proves generation; the [[2478,8]] code is only named there. [ST-B092-001] [ST-B092-002] [ST-B092-004]
- **Status:** kernel-checked by the study's own account for k=6, 7; k=8 realization rests on an outside certificate. [ST-B092-001] [ST-B092-002]
- **Takes as supplied:** The paper's framework and upper bounds (no self-dual code gets full Sp(k) for k>=8 or O(k) for k>=9), and its open question. [ST-B092-003]
- **Does not show:** No O(8) code-realization theorem in Lean. The probe's smallest-length checks use a typed-in orbit table. The paper's other theorems are not reproved. [ST-B092-002] [ST-B092-005]
- **Builds on:** arXiv:2609.19250; `Probe.lean` imports `Obelisk.recovery_iff_constant_on_fibres` (the record-fixes-answer test) and `ObeliskV6.Bridges.LagrangianNotions`.
- **Links:** 14, 7, 15
- **Open step:** no.
- **Weight:** supporting. Settles an outside finite question with explicit witnesses; it adds no step to the core chain.

Further notes on the slice:
- The paper states, for CSS codes that are not self-dual and do not split into independent codes: permutations give at most GL(k,F2), transversal gates (one-qubit gates on each qubit) at most the S-and-CZ group of order 2^{k(k+1)/2}, both together at most the Siegel parabolic. Its proofs for stabilizer codes use finite-group classification.
- `Probe.lean` also restates one example as a record collision: two permutation actions share one parity record and differ on whether all of O(6,F2) is realized. The two candidates are a hand-defined two-element type.
- The certificate files and scripts that the audits name (`cert_*.json`, `verify_all_p12.py`, `o8_code_2478.json`, `prove_o6_min_n.py`) were not found by name searches for `cert_o6*`, `cert_sp6*`, `verify_p12*`, `prove_o6_min_n.py`, `o8_code*` in the collection.
- `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_em_p9_p13.md` found that `CSSPermGroups_base.lean` does not build the concrete codes. The wave3 audit reports that `CSSPermGroups.lean` compiles with six headline theorems on standard axioms. Neither was rebuilt here.

#### Reader of list B092: the line of argument
The paper bounds which logical gates come free from relabelling and one-qubit gates, and leaves 6 <= k <= 8 open for self-dual codes. The local Lean work takes those bounds as given and supplies witnesses: a general "generators realized implies whole group realized" step, transvection generation (a transvection adds one fixed vector when a pairing bit is 1) for Sp(6), O(6), O(8), a one-extra-qubit lift from Sp(6) to O(7), a gluing theorem for two codes, and explicit codes with kernel-checked permutations. The probe file then reads the minimum length through the Obelisk test: equal records with different answers force an added invariant. That reading rests on a supplied orbit table.

#### Reader of list B092: not read
- `p12-css-permutation-groups/source/main.tex` lines 3778-9338: other parts of this study.
- `p13-kms-lp-regularity` (its `.tex` sources and three Lean files): not in this part's reading list.
- `CSSPermGroups.lean`, `CSSPermGroups_base.lean`, `Probe.lean`: only headers, theorem statements and a few passages opened; proofs not read or built.
- `source/structure.tex` and the figure PDFs: not in the reading list.
- Audit files: only the passages on this study, found by search.

<!-- reading list B093 -->
### outside-problems/em-p12-p13-css-kms   (not stated; no date in the slice read, none in the reading list)

Part 2 of 3. This slice is lines 3778 to 8172 of `p12-css-permutation-groups/source/main.tex`, the LaTeX of a paper titled "Achieving the limits of automorphism gates" (author block at the head of the file: Koh, Majidy and others). It is the outside paper the study takes as material. The slice holds no check or result of the collection's own.

- **Asks:** How large can the logical group be when a quantum error-correcting code is acted on by one-qubit gates and qubit permutations only, and what block length does that need?
- **Shows:** For a stabilizer code with k>=3 logical qubits, that group has order at most |P(2k,F2)| (the Siegel parabolic: symplectic maps keeping one Lagrangian), with equality only for its conjugates, attained. For k=2 at most 72. On self-dual CSS codes, permutation actions preserve a symplectic or orthogonal form. Reaching all logical CX needs n>=2^k-1, except the (2,2,1) code. [ST-B093-001, ST-B093-004]
- **Status:** written proof (the paper's own). One case, k=4 with distance at least 2, is a reported SAT run. [ST-B093-005]
- **Takes as supplied:** A published classification of large maximal subgroups (Yin 2025), GAP/ATLAS group data, Zsigmondy's theorem, and, for distance at least 2 and k not 4, an outside phantom-code bound. [ST-B093-002]
- **Does not show:** For self-dual codes (m=0), attainment up to k=4 (symplectic) or k=5 (orthogonal) and non-attainment from k=8 or 9; k=6 (symplectic) and k=6 to 8 (orthogonal) are left open here. [ST-B093-003]
- **Builds on:** Koh et al. on phantom codes (`koh2026entangling`), Chakraborty no-go work (`chakraborty2026nogo`), Morris (`morris2026constraints`), Yin (`yin2025large`); earlier sections of the same paper (part 1).
- **Links:** 14, 15
- **Open step:** no.
- **Weight:** supporting. Exact bounds with attaining codes and obstructions, but they are an outside paper's results, taken as input.

Other exact items in this slice, all in the paper's words and not rebuilt:

- CSS phantom codes (every addressable logical CX done by permuting qubits) that are permutationally self-dual do not exist for k>=3 (line 4185).
- Indecomposable (not splittable over two disjoint qubit sets) strictly self-dual CSS codes have transversal logical group exactly S3 (line 4268). Indecomposable non-strictly-self-dual ones have an elementary abelian 2-group.
- With block-to-block CX added, the full Clifford group arises only for strictly self-dual codes with k=1 (line 4609). A decomposable code is given as a counterexample without the indecomposability premise (line 4713).
- Indecomposable stabilizer codes: transversal group is inside the unipotent radical, or C3, or S3 (line 6221).
- The key obstruction: an inverted prime-order (p>=5) logical action has a square characteristic polynomial (line 6805). It rules out G2(2) at k=3.
- Complete-hypergraph codes: one physical qubit per subset of size at most t stores its parity, so every level-t diagonal logical gate is transversal (line 8030).
- Two slips seen while reading, not affecting the statements: the proof at line 4388 cites the non-SSD theorem for SSD actions; line 6175 says "transversal gate" where the permutation gate is meant.

#### Reader of list B093: the line of argument

Within this slice: CSS permutation actions preserve a form, so self-dual codes are confined to flagged symplectic or orthogonal groups; an order-17 element with a characteristic-polynomial parity test blocks saturation at large k. Transversal groups follow from an all-or-nothing splitting argument on indecomposable codes. The stabilizer automorphism bound then rules out every larger subgroup: reducible ones by induction and gauge-fixing, orthogonal ones by an order-5 element, G2(2) by the square-polynomial lemma. Constructions attain the bounds. For the collection this is the target paper of the study's problem 12; what the study itself checked lies outside this slice.

#### Reader of list B093: not read

- `p12-css-permutation-groups/source/main.tex` lines 1-3777 and 8173-end: not in this part's range. I looked only at the title and author block (lines 1-70), a few search hits (lines 160, 167, 274, 2623) and lines 8172-8180.
- `CSSPermGroups.lean`, `CSSPermGroups_base.lean`, `Probe.lean`, `source/structure.tex`, figures, and the `p13-kms-lp-regularity` folder: not in this reading list.

<!-- reading list B094 -->
### outside-problems/em-p12-p13-css-kms   (not stated; no write date in part 3; its sources cite arXiv 2609 items)
- **Asks:** Part 3 of 3. Source texts: how large can logical groups and code sizes of stabilizer codes be, and does hypercontractivity (norm improvement) give entropy contraction without L_p-regularity?
- **Shows:** Source papers only. Code constructions (some "verified by exhaustive search"); block length n >= sum over s=1..t of C(k,s) for all level-t diagonal gates by diagonal physical gates; universality criteria; alpha_1 >= lambda/(2+log||sigma^-1||_inf) for primitive KMS-symmetric semigroups. [ST-B094-001, ST-B094-002]
- **Status:** survey, no result of its own. This slice is three source papers' text and a LaTeX preamble. [ST-B094-001]
- **Takes as supplied:** The source papers as the problem statements: regularity (a comparison of energy forms across p) is not known to follow from KMS symmetry (a weighted self-adjointness). [ST-B094-004]
- **Does not show:** Nothing here settles either problem. The block length bound assumes diagonal physical gates. The 2013 source already says regularity fails for some non-reversible generators. [ST-B094-003, ST-B094-005]
- **Builds on:** Koh et al., "Achieving the limits of automorphism gates"; Gao and Wang, entropy contraction from hypercontractivity; Kastoryano and Temme (2013).
- **Links:** 14, 15, 8
- **Open step:** no.
- **Weight:** routine. Source material for the two problems; the study's own mathematics is in other parts and files.

### outside-problems/em-p13-kms-local   (not stated; cites arXiv:2609.20753)
- **Asks:** Does KMS symmetry imply strong L_p-regularity for primitive quantum Markov semigroups?
- **Shows:** No. A 2x2 single-jump generator with sigma = diag(3^8, 2^8)/6817, X_0 = [[14,1],[1,8]], p = 4: E_2(X_4) - E_4(X_0) = 1397624716/17853723 > 0, ratio about 1.017749. [ST-B094-006, ST-B094-009]
- **Status:** written proof (explicit counterexample). Draft says "disproved"; reports exact-rational Python and Lean checks. [ST-B094-008]
- **Takes as supplied:** The Kastoryano-Temme definition of strong L_p-regularity and the KMS inner product. [ST-B094-007]
- **Does not show:** Draft states no limits of its own; marked strictly local, "do not publish". [ST-B094-008]
- **Builds on:** arXiv:2609.20753 Section 3.1; Kastoryano-Temme Propositions 8 and 13. Names reproduce_p13.py and P13_KMSRegularity.lean, which are not in this folder.
- **Links:** 14, 15, 8
- **Open step:** no.
- **Weight:** supporting. A small exact counterexample that closes a stated implication.

Note from this reading (not the study's words): the 2013 source defines "reversible" as KMS symmetry and conjectures that reversible generators are strongly regular. If the counterexample holds, it also refutes that clause of the conjecture. The draft does not say this.

### outside-problems/em-p4-pauli-quadrics   (not stated; text cites a Dec 11, 2026 revision, so written after it)
- **Asks:** Which Pauli quadrics have contextuality fraction (least share of violated parity lines) above 1/5, and what bounds, rates and optimal configurations exist through N = 8?
- **Shows:** Claims: above 1/5 for Q^- (N>=4), W (N>=4), Q^+ (N>=5); gap below 1/2 is Theta(2^-N/2); Q^-(7,2) has no proper subset with ratio >= 5/17; all 240 optima on Q^+(7,2) without solvers; single optimum orbits 391,680, 1,175,040, 2,350,080. [ST-B094-010]
- **Status:** kernel-checked by the study's own account. "245 formally verified theorems" in nine modules, plus a Python script. [ST-B094-014]
- **Takes as supplied:** The literature's one-fifth floor by doily (15-line configuration) averaging, and published exact values deg 315, 1575, 6975. [ST-B094-011]
- **Does not show:** No exact degree for N >= 5 beyond Q^+(9,2), only bounds. The rank-6 bound V >= 135,779 holds only for assignments with rank(H+3I) <= 6. [ST-B094-012]
- **Builds on:** arXiv:2610.26465 (Li, Gupta, Ganesh), Jonah, Donahue, arXiv:2407.02928. The named Lean modules and reproduce_finding.py are not in this folder.
- **Links:** 14, 15
- **Open step:** no.
- **Weight:** supporting. Many exact claims on an outside problem, but Theorem 4 as written has a gap (below).

Gap found in this reading (my check, not the study's). Theorem 4 assumes an upper bound v_H <= U on the violations inside one section, then states V >= bound [ST-B094-013]. A global optimum need not obey v_H <= U; U is the best value of the section alone, which bounds v_H from below, or is only a witness. The bound falls as v_H grows: for N=5, v_H = 1732 gives only 6443, below 6522. So "V >= 6,552 > 6,522" is not shown to be a lower bound on the degree; the same holds for N=6,7,8. Also, the printed inequality has an extra factor q^4. The listed numbers come out only without it.

#### Reader of list B094: the line of argument
These three do not depend on each other. All are outside problems taken on as tests of method (link 14). The KMS draft answers the question that the Gao-Wang source in em-p12-p13 leaves as "not known": symmetry alone does not give regularity. Gao and Wang get the entropy bound without regularity, so the counterexample closes a route, not that bound. The em-p12-p13 folder also holds Lean files for both of its problems; this slice is only source text. The quadrics draft is a separate finite-geometry study. Its method is averaging over sections, spectral moments and exact certificates. Its weighted-section step needs repair before its improved bounds count.

#### Reader of list B094: not read
- `p12-css-permutation-groups/source/main.tex` lines 1 to 8172: belong to parts 1 and 2 (I saw only the title, authors and start of the abstract).
- Lean files and `source/figures` in em-p12-p13-css-kms: not in my list. I saw only the opening header comments of CSSPermGroups.lean, KMSRegularity.lean and M4AlphaComparison.lean; the cards do not rely on them.
- All listed files were otherwise read in full.

<!-- reading list B095 -->
### outside-problems/em-p5-fermionic-mre-bound   (not stated; the text has no date, only arXiv id 2610.02075, and the list gives no archive date or session)
- **Asks:** Is the upper bound M_2 <= N ln(4/3) - ln(16/9) on the "magic" Rényi entropy of fixed-parity fermionic states ever attained at finite even N?
- **Shows:** Tight only at N=2. For even N>=4, nu_2 >= (3/4)^(N-2)(1+delta_*(N)), delta_*(N)=(2^(N/2)-2)/((2^(N-1)-2)A_floor(N/4)). Exact optima: nu_2=1 for N<=6, 11/32 for N=8,10. Exact-rational constructions at N=12,14,16: 23/128, 121/1024, 1237/16384. [ST-B095-001]
- **Status:** kernel-checked by the study's own account. Theorem 1 "formally verified in Lean 4"; no Lean file here. [ST-B095-005]
- **Takes as supplied:** The source paper's one-step inequality (Lemma SII.2), terminal identity (Eq. S44) and four-copy representation; Spin(8)/Spin(10) identities for N=8,10. [ST-B095-002]
- **Does not show:** The asymptotic prefactor in [16/9, 8]; global optimality for N>=12. N=18 is only a numerical upper bound. It is an unsubmitted draft. [ST-B095-003] [ST-B095-004]
- **Builds on:** Hoshino, Matsuda, Ashida, arXiv:2610.02075 (Sec. II, SM Sec. SII). Names no earlier study.
- **Links:** 14, 15, 8
- **Open step:** no
- **Weight:** supporting. Closes finite-N tightness with an explicit gap by a short positivity-plus-Parseval argument (Parseval: squared coefficients sum to 2^(N/2)).

### outside-problems/em-p9-p11-bell-udp-selftest   (not stated; no date in the Lean headers or papers, only arXiv ids 2609 and 2610)
- **Asks:** Three outside questions: are all quadratic Bell-sampling constraints trivial (P9); does pure-among-pure imply pure-among-all for Pauli tomography (P10); does correlation C=I4 self-test four anticommuting involutions (P11)?
- **Shows:** P9: every quadratic Bell constraint on a pure state reduces to stabilizer and subsystem-purity constraints. P10: the 119-Pauli set Q⁻(7,2) is universally UDA (pure state unique among all states); a 36-Pauli witness refutes "T8-free implies UDP". P11: C=I4 alone does not self-test; a 4x8 Bell inequality (classical 12, quantum 16) restores it. [ST-B095-006] [ST-B095-008] [ST-B095-009] [ST-B095-010]
- **Status:** kernel-checked by the study's own account. Lean 4.36.0, "zero sorry"; P9 header says "Completely resolves". [ST-B095-006]
- **Takes as supplied:** P9's core theorem takes the two-copy multiplicative law and stabilizer-freeness as hypotheses. The Lean probe imports Obelisk.Recovery from outside the folder. [ST-B095-007]
- **Does not show:** The files state no limits. Card reader's note: P10 does not claim UDP implies UDA in general; no listed theorem states the assembled e4 identity or that the 91-Pauli scheme is UDP.
- **Builds on:** arXiv:2609.27565 (Aguilar, Jerbi, Eisert, Bittel), arXiv:2610.12320 (Li, Sun, Zeng), arXiv:2609.10078 (Hance); Obelisk.Recovery. The four .tex files are these outside papers, not study results.
- **Links:** 14, 7, 15, 4, 10
- **Open step:** no
- **Weight:** central. Frobenius identity plus pigeonhole gives T^2=T from little; exact counterexamples close two naive routes.

### outside-problems/entangled-d4-2-and-distinct-1d-span-closure   (not stated; the README has no date and the list gives no archive date or session)
- **Asks:** Can the last sub-cases of three-mode fermionic quadratic recovery (F<=0) at reservoir ranks (3,4) be eliminated?
- **Shows:** Excludes d4=2, Z_e<=0 at split corner (2,5) (kernel dimension at most 3<5); rank(x,y) on K_- at most 1 on all one-dimensional spans; positive-plus-square obstruction kills (3,3), (4,3) lifts. States the split case and distinct-E one-dimensional span are 100% complete. (4,4), Z_e=0 gets identities only. [ST-B095-011]
- **Status:** kernel-checked by the study's own account. 23/23 theorems standard-axioms-only; some steps rest on numerical trials. [ST-B095-012]
- **Takes as supplied:** Sibling packages' results. Lean theorems are largely arithmetic with key facts as hypotheses, e.g. vanishing of the traceless neutral kernel. [ST-B095-013]
- **Does not show:** The README lists no limits. Card reader's note: the Even-Schur collision and two profile eliminations are numerical minima or random trials, not proofs. [ST-B095-012] [ST-B095-014]
- **Builds on:** ../lowrank-three-reduction/remaining-branches, ../split-and-common-line-closure, ../one-dimensional-span-and-exterior-dual-closure, ../split-corner-25-gibbs-marginal-closure; Obelisk recovery and memory theorems.
- **Links:** 14, 7, 9, 8
- **Open step:** no
- **Weight:** routine. Narrow case elimination inside one inequality; parts are numerical and the Lean layer assumes the analytic facts.

#### Reader of list B095: the line of argument
These three are separate attacks on outside problems; none names another. Two share the method of testing a claim on records. P10 states the Obelisk criterion (a record fixes an answer exactly when equal records never differ) and turns "unique determination of a state" into it, then collides: a 36-Pauli witness refutes one naive criterion. P11 refutes a literal self-testing condition by commuting models, then repairs it with more questions (4x8 instead of 4x4). The fermionic d4 study also records its case split as five probes, each needed (Obelisk recovery). P5 is a self-contained positivity bound.

#### Reader of list B095: not read
- Lean files: read only headers, theorem name lists and selected statements in all five em-p9 Lean files and in EntangledD42AndDistinct1DSpanClosure.lean. No proofs checked.
- p9-quadratic-bell/sources/arxiv_src/figure_prototype.pdf: a figure, not on the list.
- All listed text files (.tex, .md) were read in full.

<!-- reading list B096 -->
### outside-problems/fourth-moment-all-n   (not stated; no study-level date. Review 01 cites a "December 18 synthesis", so that file is 2026-12-18 or later)
- **Asks:** Sharp fourth-moment and entropy bounds for Clifford (anticommuting-generator) algebras, and whether two contacts and returns can themselves build the Clifford experiment.
- **Shows:** n delayed comparisons force an internal 2^n matrix algebra [ST-B096-001]; contact laws alone force no size [ST-B096-002]. Rank-sixteen equality forces a four-mode factor with one parameter [ST-B096-003]. Also: joint counts of order t+1 are needed and suffice to fix rank for N_t <= N < 3*2^t (N_t = 5*2^(t-1)+5t+24, t>=7); O4 (the odd fourth-moment bound) on restricted families, then all nine generators; 233 of 283 nine-mode entropy certificates fail a corrected normalization.
- **Status:** written proof. Delay induction and some arithmetic in Lean; rank certificates computer-assisted, lift written. [ST-B096-001, ST-B096-004]
- **Takes as supplied:** Metric reading M=N*, coherent reusable switch, unique-contact law, Clifford representation, generator heat, and for rank sixteen the physical inequalities of the signed four-copy lift. [ST-B096-004, ST-B096-005]
- **Does not show:** No general O4 proof in odd.md, no universal sharp log-Sobolev or dyadic Harper, no all-mode 1/ln 2 compression; no selection between histories from identical inputs. [ST-B096-005]
- **Builds on:** even.md, constant-one, product-all-n, the nine-mode and seven/eight-mode rank studies, gamma-half-01a2913b Report, factor-01a2913b, carry-descent, organization-from-contact, obelisk-v7 eight-mode proof and Recovery.lean.
- **Links:** 14, 8, 11, 4, 7, 9, 15
- **Open step:** yes: the unique-contact rule commits to the only admissible contact, but nothing selects between histories from identical complete inputs, and forming the wiring is left open.
- **Weight:** central | Forces tensor factors from few tests, gives exact counterexamples to forcing, and classifies an equality set.

### outside-problems/local-paper-packages-2026-12-19   (2026-12-19; date written in each main.tex)
- **Asks:** Nine papers, each answering a posted question: contextuality, a quantum code, fermion entropy, gauging, Renyi chain rule, zesting, Bell constraints, Pauli determinedness, entangled references.
- **Shows:** 24-cell threshold 1/2; code frame needs exactly 4 bits, Clifford order 11,520; fermion GM2 between 0 and (1/2)log(125/81) when one party has one mode; twisted gauging identity needs conjugate characters; Sibson chain rule fails [ST-B096-007]; G-crossed zesting always extends; Bell conjecture proved; UDP iff UDA up to |T|=2^(n-1), n>=3; forced entanglement [ST-B096-006]; marginal constant 1+k(1-a)/a.
- **Status:** kernel-checked by the study's own account. Scope varies; papers 7, 8, 9 formalize cores only. [ST-B096-008, ST-B096-010]
- **Takes as supplied:** Each source paper's definitions and conventions. Paper 1 formalizes its models over the rationals; paper 7 proves the quantum reduction outside Lean. [ST-B096-008, ST-B096-010]
- **Does not show:** Exact PPT-restricted optimum (paper 9); mixed-state Bell constraints (paper 7); UDP iff UDA for all supports beyond two qubits (paper 8 only narrows it). [ST-B096-009]
- **Builds on:** External papers named in each; Obelisk.recovery_iff_constant_on_fibres (paper 3).
- **Links:** 14, 15, 7, 8, 6, 4
- **Open step:** no
- **Weight:** supporting | Many exact closures and refutations on outside questions; they apply the method more than extend the base.

#### Reader of list B096: the line of argument

Both studies take outside questions and demand exact answers or exact collisions. The fourth-moment study starts from a two-copy exterior identity (in the sibling even.md, not read here), derives odd-output and rank bounds, then asks what equality remembers: a forced matrix factor and one parameter. It turns back to the base question: contacts exist that build the Clifford frame at every size, yet the bare contact laws compel none. The missing item is how the carrier passes between actions and what stays coherent. The paper packages reuse the same moves (anticommuting replica swaps make fermion multi-entropy non-zero; record non-decodability; rational witnesses) on nine separate questions. No paper in this set depends on another.

#### Reader of list B096: not read

- The 22 Lean files of the paper packages: not opened; no statement was copied.
- Data, logs and programs in both studies (1 and 9 files): excluded by the brief.
- Files that the texts link to outside my list (for example even.md, Coherence.md, Across.md, Theorem.md, Access.md, turns/*.txt): not on the reading list.
- All listed files were read in full.

<!-- reading list B097 -->
## Cards B097 (family outside-problems, 6 studies)

### outside-problems/location-completion   (date not stated; no date in the two files or the list)
- **Asks:** For a rank-six symmetric zero-diagonal comparison table with 36 nonzero profiles, what is the least score, which orbits reach it, and can a record tell the orbits apart?
- **Shows:** The minimum is 58, reached by exactly six symplectic orbits (A to F). With minimum Walsh coefficient at least −14 the exact minimum is 59. Two orbits, E and F, have score 58, Δ = 1, minimum X = −18 and equal pair counts, yet different orbit targets, so at least two auxiliary symbols are needed. A second file enumerates 180 masks at 59 triples, split 120 and 60. [ST-B097-001, ST-B097-003, ST-B097-005]
- **Status:** kernel-checked by the study's own account, for the main report: 1,632 theorems checked. The 180-mask join is a program result, not kernel-certified. [ST-B097-004, ST-B097-005]
- **Takes as supplied:** A basis, a centre in a tie, and the drawing coordinates. No canonical basis or unique closest elliptic locus is claimed. Python, SciPy, C++ and the native binaries sit outside the trust base. [ST-B097-002, ST-B097-004]
- **Does not show:** Every score-59 orbit is not classified; the 59 witness only gives sharpness. The 180-mask join cannot exclude an omitted mask. [ST-B097-002, ST-B097-005]
- **Builds on:** The earlier rank-six work, `Repair58.lean`, `Complete58.lean`, `orbits.log`, and `Obelisk.recovery_iff_constant_on_fibres`.
- **Links:** 7, 14
- **Open step:** no
- **Weight:** central. An exact minimum with six orbits, plus a clean collision (E against F) that fixes the repair at two symbols.

### outside-problems/lowrank-three-closure   (date not stated; no date in the two files or the list)
- **Asks:** Near the reservoir optimum of the three-pair fermion problem, is the entropy surplus F = S(A) − S(B) − c·Tr(ρE) never positive?
- **Shows:** For every fixed n there is a neighbourhood of the orbit of τ_b under quadratic fermion rotations where every joint state has F ≤ 0. Only the reservoir marginal must lie in it. For three pairs F ≤ −‖Y‖²/16. The proof uses an invertible signal compression and an exact local dual; zero directions are only rotations and scalar shifts. [ST-B097-006, ST-B097-009]
- **Status:** written proof. A local theorem by implicit function; no kernel claim. [ST-B097-009]
- **Takes as supplied:** The constant c = (ln 2)·C_occ = 0.7472585281… and the occupation optimum a ≈ 0.53555819, b ≈ 0.01946846. [ST-B097-007]
- **Does not show:** No radius uniform in n. Remote marginals are open. The global three-pair inequality and the unrestricted coefficient are not proved. `style.tex` is page layout only. [ST-B097-008]
- **Builds on:** The earlier occupation certificate [1], the parity rank note [2], the v7 mixed-three comparison [3] (as the text names them).
- **Links:** 14
- **Open step:** no
- **Weight:** supporting. An exact local bound, but only local and with c taken as given.

### outside-problems/lowrank-three-reduction   (date not stated; no date in the three files or the list)
- **Asks:** Is the global mixed three-mode entropy inequality true, and what do collisions and exclusions say about which records can decide it?
- **Shows:** The global inequality stays open. The folder gives four things: a sign collision, a physical rank collision, a spectral exclusion for two reservoir families (F ≤ −0.08 nats at overlap ≥ 4/5), and a failure of the per-mode chain inequality at the third mode. One bit fixes each ambiguous fibre. `nine.md`: eight signals cannot cover; the minimum on a sphere family is nine, on a great circle four. `odd.md`: odd rank five needs a triple unit singular value. [ST-B097-010, ST-B097-011, ST-B097-013, ST-B097-014]
- **Status:** negative result. Collisions and exclusions, with interval and program checks reported; the inequality itself is unproved. [ST-B097-010]
- **Takes as supplied:** Factor signatures, spectral lists, rotation, hopping and the order of conditioning. [ST-B097-012]
- **Does not show:** The global mixed inequality; physical realizability of the signed witnesses; the sharp constant; exclusion of every compatible odd spectrum. [ST-B097-010, ST-B097-014]
- **Builds on:** `../lowrank-three-closure`, the prior occupation certificate, `Obelisk.recovery_iff_constant_on_fibres`, the Eight Tests Theorem (`base/budget.md`).
- **Links:** 7, 14
- **Open step:** no
- **Weight:** supporting. Sharp counterexamples show exactly which records fail; no closing proof.

### outside-problems/Obelisk-Seven-Mode-Entropy   (2026-12; footer of eight-mode.tex says "December 2026")
- **Asks:** In eight Majorana modes, is D = τ(X² ln X²) ≤ E = τ(X·N(X)) for even normalized X, and do the scalar tests rule out a violation?
- **Shows:** A law passes every scalar test at b = 31/100, q = 41/200, 1.0004999276 < β < 1.0004999277, with entropy above formal energy by more than 0.0018. A new linear inequality from a Lemma (‖LR‖ ≤ (3/2)‖R‖) is violated by more than 77/10000, so it removes this point. [ST-B097-015, ST-B097-016]
- **Status:** negative result. The scalar relaxation admits a point; exact rational check, reported. [ST-B097-017]
- **Takes as supplied:** The variational reduction of an earlier paper (Theorems 1 and 2), taken as motivation. [ST-B097-018]
- **Does not show:** No matrix eigenvalue multiplicities, hopping matrix or operator. Whether the linear cuts exclude every maximizing violation is unresolved. [ST-B097-017, ST-B097-019]
- **Builds on:** "Stationary Clifford entropy in arbitrary dimension" (Theorems 1 and 2).
- **Links:** 14
- **Open step:** no
- **Weight:** supporting. An exact counterexample to the scalar route and one new cut; the main inequality stays open.

### outside-problems/one-dimensional-span-and-exterior-dual-closure   (date not stated; no date in the README or the list)
- **Asks:** For three-mode fermion recovery at reservoir ranks (3, 4), can the one-dimensional cyclic-span cases of the stationary-point equations be excluded?
- **Shows:** Five "pillars". Tied depths x₁ ≠ x₂ contradict q₂ ≠ 0. The doubly degenerate case is closed for w ≤ 2, 3, 4. A two-row negative cone and a split-exterior Gibbs sandwich bound the partition ratio. A 5-probe record is sufficient and irreducible for recovery. The README calls the repeated-C E-degenerate case closed "with zero caveats". [ST-B097-020, ST-B097-021, ST-B097-023]
- **Status:** kernel-checked by the study's own account, for the 20 Lean theorems; the Lean file states the discrete and arithmetic steps. Other steps rest on written proof and trials. [ST-B097-021]
- **Takes as supplied:** The reduction from the earlier `split-and-common-line-closure` study, and an empirical maximum real signal rank of 12 used inside one step. [ST-B097-024]
- **Does not show:** A step called unconditional rests on 5,000 random trials; the Lean theorems do not rebuild the matrix premises. [ST-B097-022]
- **Builds on:** `split-and-common-line-closure`, `Obelisk.recovery_iff_constant_on_fibres`, `ObeliskSearch.memory_iff`.
- **Links:** 7, 14
- **Open step:** no
- **Weight:** supporting. Several short exact eliminations, but a "zero caveats" claim overstates the trials and empirical rank.

### outside-problems/open-probs-filed   (date not stated; no date in the four files or the list)
- **Asks:** Four filed open problems: Sibson mutual-information variational form, easy coefficients of rotation-symmetric Boolean functions, twisted gauging, and Pauli residuals of the Carbon-helix code.
- **Shows:** Sibson: no finite outer norm L^r recovers I_α on a dependent source; the repair is r = ∞. ECC: the conjecture is proved for every degree d ≥ 1. Gauging: the unnormalized sum is the identity if and only if G is Abelian. Carbon-helix: signed synthesis costs up to 6 QEC cycles (86.56% of 11,520 penalised) unless Paulis are tracked. [ST-B097-025, ST-B097-027, ST-B097-028, ST-B097-029]
- **Status:** kernel-checked by the study's own account, for the Sibson file: 43 theorems, standard axioms only. The other files claim Lean and program checks. [ST-B097-026]
- **Takes as supplied:** Each problem comes from a cited paper; the Carbon-helix text relies on a software Pauli frame. [ST-B097-029]
- **Does not show:** Without a Pauli frame or physical corrections, the cost does not stay at 4 cycles. Other open directions (the case Λ ≥ 1, general channels) remain open. [ST-B097-029]
- **Builds on:** arXiv:2405.08352; the Chirvasitu–Cusick and Cusick papers; arXiv:2501.12514; arXiv:2609.03194 and arXiv:2404.02280.
- **Links:** 14
- **Open step:** no
- **Weight:** routine. Four separate outside problems; exact, but they sit off the Obelisk chain.

#### Reader of list B097: the line of argument

These six studies sit outside the main chain and mostly use the test of link 7: a record decides an answer exactly when equal records never give different answers. `location-completion` is the cleanest case. It fixes the minimum at 58 with six orbits, and the E against F collision sets the repair at two symbols. `lowrank-three-closure`, `lowrank-three-reduction`, `one-dimensional-span...` and `Obelisk-Seven-Mode-Entropy` all attack one family of entropy inequalities for fermion modes. The first gives a local bound, the second gives collisions and exclusions, the third closes special cases, and the fourth shows scalar tests alone admit a false point. None proves the global inequality. `open-probs-filed` holds four unrelated problems, with Lean accounts for some. Together they show the method (supply a thing, test, collide, repair) working on outside problems, and where it stops: local bounds, supplied choices and trials stand in for a global proof.

#### Reader of list B097: not read

- `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/OneDimSpanAndExteriorDualClosure.lean`: opened only in part (theorem names and the statements at lines 410-440 and 595-612), to see what the Lean file proves.
- `3-studies/outside-problems/open-probs-filed/P02-c4-helix-paulis-ext/CarbonHelixProbe.lean`: not opened; 9,629 lines, and its theorems were not needed for the card.
- Data, logs, programs and `.html` files named in the texts (`atoms.csv`, `verify.py`, `solve.py`, `cert.py`, `Consequences.lean`, and others): not opened, by the brief.

<!-- reading list B098 -->
### outside-problems/public-record-magic-limit   (part 1 of 4; no study date stated; a text in it cites a transcript dated 2026-12-20, so its latest layer is that day or later)
- **Asks:** What do stabilizer-only encoders lose under a noisy public record, and how large can signed Pauli norms on paired requests and incidence cubes be?
- **Shows:** Limiting contrast: stabilizer storage 4eps^2, unrestricted 4eps(1-eps). The pair-shell lower bound is false: W2 >= 1/sqrt(29), G2 <= min{1,(3/r)^(1/4)}. Odd cube amplitude: liminf at least e^(-1/2); below 1.60576 for all signings and states, dimension at least five. [ST-B098-001] [ST-B098-002] [ST-B098-003]
- **Status:** written proof. Partly Lean-checked, with finite program checks; limit proofs are written mathematics. [ST-B098-005]
- **Takes as supplied:** The channel and instrument model; in the cube game the architecture, incidence signs, law, fixed axis and angle, and permitted flips. [ST-B098-004]
- **Does not show:** The leading cube constant (conjectured about 0.606531) is open; no unrestricted obstruction or persistent advantage from the circuits. [ST-B098-003] [ST-B098-004]
- **Builds on:** record-future files (Imperfect.md, Public.md, Rates.md, Stabilizer.md, Histogram.lean); the paired-word criterion and Collapse.lean; week-rundown 2026-12-16 VERDICTS.md; Zamora arXiv:2611.26705; an open-probs ledger.
- **Links:** 15, 14, 7, 9, 6
- **Open step:** no
- **Weight:** central. Exact noise laws, a counterexample that closes a route, and sharp thresholds; the main cube constant stays open.

Further exact results inside this part (same study, too many for the fields above):
- Eight charges at 20% noise: any stabilizer encoder has signed mean contrast at most 13148/78125 = 0.1682944; a three-qubit device gives about 23.8076807% (Lean, by the study's account).
- Binary-input symmetric channels: unrestricted limit A(R)^d, stabilizer limit min{R, 2E[T]}^d.
- Finite tests of the paired-word criterion become two independent-set counts; the orthogonality bound can be off by an unbounded factor.
- Mean sign of a returning word of length q: exp[-q^2 r/(6M)] + o(1).
- One graph coefficient at any diverging multiple of the length, or one middle-layer walk count, has the same limiting rate as the signed norm; at the original length one histogram loses an exponential factor.
- A status mismatch: the actual_prefix file says its Lean check was still running; the product file says that check failed and was fixed in a new file.

#### Reader of list B098: the line of argument
The top file compares stabilizer and unrestricted storage under a public noisy record. The paired-word criterion (finite counting certificate) then leads to the pair shell, where one common state per physical coordinate kills the universal lower bound. The hypercube example that does this leaves a rate question. It narrows to power r^(-1/2) and then to one constant: is the scaled amplitude e^(-1/2)? The upper end falls from sqrt(3) to sqrt(e), to (1-10^-10)sqrt(e), 1.64847, 1.647639 (the last two cited here from earlier files), and 1.60576. Side branches show what cannot work: absolute matrix powers, raw traces below length scale M, one histogram at length 2Mr, unlabeled six-letter statistics, and real cross-Gram data alone. Reformulations (commuting-pair sum, one graph coefficient, middle-layer deletion average) restate the open inequality without solving it.

#### Reader of list B098: not read
All 37 files under "Read in full" were read. Not opened: the 107 Lean files (no theorem statement was copied); programs, data, logs and images; and the other text files of this study that are not on this part's list (for example Proof.md, Pruning.md, Rate.md, Threshold.md, Synthesis.md), which I take to belong to parts 2 to 4. No proof was rebuilt and no program was run.

<!-- reading list B099 -->
### outside-problems/public-record-magic-limit   (2026-12-20; session file paths written in Lineage.md, which name 2026-12-17 and 2026-12-20; this is part 2 of 4)
- **Asks:** For the signed Pauli operator on the odd binary cube, does the squared norm stay below 1/e? Can the vector optimum W_2 be made strictly larger than the quantum optimum G_2?
- **Shows:** This part is a ladder of refinements on that one open question. It certifies G_2<W_2 for every r≥51, down from 53. The signed norm is below 1.576322 (was 1.60576); its square is below 2.484791047684. Composing two signed prefix records costs exactly M-1 shared changes (paid AND gates). The product lower limit stays 1/e. [ST-B099-001] [ST-B099-005]
- **Status:** written proof. Finite steps are Lean-checked by the study's account; asymptotic steps are written. [ST-B099-003]
- **Takes as supplied:** The window, four-face record, auxiliary prices and two-point tests. Grounding.md adds binary incidence, the Pauli realization, trace, and the clock h=N⌈log r⌉ as extra structure. [ST-B099-002]
- **Does not show:** Equality, or a persistent advantage. The 1/e ceiling is open and the least separating dimension is unknown. Positivity plus overlap identities cannot exclude a formal squared value of 1; that imitation fails powered stationarity at word length three. [ST-B099-003] [ST-B099-004]
- **Builds on:** Earlier folders on the same path: public-record LP, cocycle, separation, hypercube-rate, sharp, leading, blocks, product, extremal, returns, prefix, conditional; complex-pair-shell and shell. This part's own folders run from conditional through composition, rigidity, projected, joint, linked to flux/response.
- **Links:** 14, 10, 12, 7, 9, 8
- **Open step:** no
- **Weight:** supporting. The paid-AND cost theorem (M-1, with a rank lower bound) is exact and closes one question; the main 1/e bound stays open.

#### Reader of list B099: the line of argument

All of this part works on one question: how large can the signed Pauli norm on the odd cube get, and does it beat the product value 1/e? It attacks from three sides. First, it narrows the ceiling: a rotation budget, a four-face certificate and a two-signing elimination push the amplitude cap from 1.64847 to 1.60576 to 1.576322, and move the separation threshold from 53 to 51. Second, it reduces the question: a powered trace is moved to a positive angular measure, then to a disjoint-star test with a sublinear radius; the shared-star term is isolated, not killed. Third, it prices the work in paid steps. Signed prefix composition needs exactly M-1 changes, a signed return keeps 2^(N+1) future classes, and a named random panel acts like a classical noisy channel. The counterexamples fix the limits: positivity at small widths cannot exclude a squared value of 1, and a fixed length gives a false positive of 1.017 on the raw trace. The 32-word dictionary only records the cases (collision, repair, cost), so it links to chain items 7, 10 and 12.

#### Reader of list B099: not read

All 32 listed files were read in full. Not read: the files of this study that belong to parts 1, 3 and 4 of the split (about 66 other text files); and the 67 data, log and program files (.obl, .json, .py, .lean, .txt, .tsv, html), which the brief says to leave closed.

<!-- reading list B100 -->
### outside-problems/public-record-magic-limit   (part 3 of 4; 2026-12-18 or later; date from the screening window "2026-12-17 07:13:41 to 2026-12-18 07:13:41 UTC" written in the sharp-level README, the deeper layers carry no date)
- **Asks:** Does the scaled optimum of the signed-cube Pauli pair game tend to 1/e, or can entanglement beat the product benchmark? This part is a stack of reductions and tests.
- **Shows:** Uniform edge weights are within 60/r of the best weights. For unrestricted states the scaled value lies between 0.606531 and 1.732051 and the limit is undecided. For every maximizing signing the log trace of the long power falls short of the dimension bound by at least 0.028397 nats per site. [ST-B100-001, ST-B100-002]
- **Status:** written proof. Kernel checks cover finite and algebraic steps only, not the whole theorem. [ST-B100-003]
- **Takes as supplied:** Odd cube dimension, the real gauge and free signs, a norm-maximizing signing, the flat five-direction example, reference states, cutoffs and gauge menus. The study calls such choices supplied. [ST-B100-004]
- **Does not show:** Neither convergence nor equality with either endpoint is established for unrestricted states. No family with a lasting advantage is built. At r=3 two prefix gauges with equal spectrum give different gains. [ST-B100-002, ST-B100-004]
- **Builds on:** Earlier layers named in the text: Prefix.md (conditioning bound), Moments.md, Cutoffs.md, Barrier.md, Certificates.md, the one-component reduction, the paired-word identity, Star.lean, Energy.lean, Sharp.lean.
- **Links:** 14, 7, 8, 9
- **Open step:** yes. The next step named is a bound on the signed alignment sum of the two long-power Pauli arrays on retained differences, by (1/e+o(1))^M, or a maximizing subsequence above it; the acting tests are measurements with an independent reference state. [ST-B100-005]
- **Weight:** supporting. Many sharp necessary conditions, an exact entropy sandwich and counterexamples; none closes the 1/e question.

#### Reader of list B100: the line of argument

This part runs from the oldest layer to the newest. First, a doubled cube with signed Pauli requests has pair value of order r^{-1/2}, and a lower bound shows a collision (W stays 1/2 while G falls) that a full fixed-weight shell removes. Next, uniform edge weights are shown asymptotically optimal, with the product optimum e^{-1/2} as lower endpoint and sqrt3 as upper. Block depth up to 2^{o(sqrt r)} cannot beat e^{-1/2}. Entangled families that avoid product overlap still tie the benchmark. The question becomes a norm of a signed operator on one cube component, tested on its long power. Layer by layer, sparse prediction, two-copy Bell tests and spectral multiplicity give necessary conditions on that power. Entropy and pressure bounds then give the 0.028397 saving. The newest layer measures cancellation between prefix and continuation and leaves one signed sum open. Each layer ends with a collision that the record cannot split, and a minimal repair of one bit. The whole stack reduces the constant to one estimate and settles nothing further.

#### Reader of list B100: not read

All 27 text files on the reading list were read in full. Linked files that the text points to (Certificate.md, Barrier.md, Cutoffs.md, Certificates.md, Probe.lean, explore.html, receipts, scripts, images) are outside this list and were not opened. Parts 1, 2 and 4 of this study are in other lists.

<!-- reading list B101 -->
### outside-problems/public-record-magic-limit   (not stated; no date in the two files or the list) -- part 4 of 4
- **Asks:** How much coherent (quantum) memory is needed to beat stabilizer storage (the classically simulable kind) while a public record stays fixed? When does phase rephasing fail to rescue?
- **Shows:** Smallest case: 2 charges, 1 qubit (4t(1-t) against 2t). Eight charges, t=1/5: 3 qubits; 2 give at most 3/28. Erasure channels never violate. At zero qubits, visibility collapses iff signed operator norm G tends to 0; a signed paired-word count on the anticommutation graph decides this. [ST-B101-001, ST-B101-002]
- **Status:** kernel-checked by the study's own account, in part. The rest is written mathematics plus computational checks. [ST-B101-004]
- **Takes as supplied:** Even binary inputs, a public report law on every input, private record with classical flags and k=2^r levels, a later readback-or-swap choice; size, channel and error budget are chosen. [ST-B101-003, ST-B101-005]
- **Does not show:** Lean does not cover the general tree and Gram reductions, the crossing arguments or the circuit reading. The test stays exponential. Rank or radical size alone decides nothing. [ST-B101-004, ST-B101-005]
- **Builds on:** `lean-ceiling/StabilizerCeiling.lean` (the eight-charge ceiling); Obelisk's recovery theorem (`recovery_iff_constant_on_fibres`); `cocycle/README.md` builds on the parent `README.md` and answers its stated next test.
- **Links:** 14, 7, 8, 15
- **Open step:** no. Its stated next steps are mathematical (a polynomial-size certificate for the collapse test), not what happens next or who acts.
- **Weight:** central. Exact minimal memory, an exact collapse criterion, and counterexamples that kill rank and clique-number laws.

### outside-problems/split-and-common-line-closure   (not stated; no date in the file or the list)
- **Asks:** Can the two remaining open branches of three-mode fermionic quadratic recovery (an entropy inequality F<=0) at reservoir ranks (3,4) be closed?
- **Shows:** Universal signal partial-trace rank bound 26+2d4 (d4 = ground-state kernel dimension). Simple ground states at (2,5) excluded (28<29); (4,4) forces d4=3 and is closed, with Z_e=0 only for commuting or equal-C fields; all c_n=c_f degenerate fields excluded. Two loci remain. [ST-B101-006, ST-B101-007, ST-B101-008]
- **Status:** written proof. Lean and numerics reported; residual loci remain. [ST-B101-006]
- **Takes as supplied:** The earlier reduction to two minimum-rank corners (4,4) and (2,5), where the 32-dimensional partial trace must be injective. [ST-B101-010]
- **Does not show:** Open: (2,5) with d4=3, or charge-entangled kernel at d4=2; degenerate 1D span with two-fold c_f=c_h not equal c_n, or a_f=a_h. [ST-B101-007, ST-B101-008]
- **Builds on:** `lowrank-three-reduction/remaining-branches/report.md`, `lowrank-three-reduction/`, `lowrank-three-closure/`, `obelisk-v7`.
- **Links:** 14, 15, 8, 7, 9
- **Open step:** no. It is about closing cases of an inequality.
- **Weight:** supporting. Real case eliminations by dimension counting, but a narrowing. The Lean rank lemma is arithmetic on supplied bounds. [ST-B101-009]

### outside-problems/split-corner-25-gibbs-marginal-closure   (not stated; no date in the file or the list)
- **Asks:** Can the residual split corner (r+,r-)=(2,5), d4=3, Z_e>0 of three-mode fermionic quadratic recovery be excluded?
- **Shows:** Claims the window closed. All commuting or diagonal split fields are excluded for every Z_e by three sign cases. For non-commuting fields, a Gibbs-marginal deficit is reported positive: 0.5267, 0.1128, 0.1998 (nu=0), 0.5417 (nu=1). [ST-B101-015, ST-B101-012, ST-B101-013]
- **Status:** written proof by the study's account ("Complete local mathematical resolution", 21/21 Lean); non-commuting values come from numerical optimization. [ST-B101-011, ST-B101-013]
- **Takes as supplied:** The split case (P_U A e=0), ranks (3,4), corner (2,5), d4=3, Z_e>0. The Lean master theorem assumes the positive deficit. [ST-B101-015, ST-B101-014]
- **Does not show:** The README lists no limits. From the Lean statement (read here, not rebuilt): positivity of the deficit is a hypothesis, not proved there. [ST-B101-014]
- **Builds on:** Obelisk `recovery_iff_constant_on_fibres` and `ObeliskSearch.memory_iff`; the residual corner left by `split-and-common-line-closure` (the README does not name that folder).
- **Links:** 14, 15, 8, 9, 7
- **Open step:** no. It is about excluding one case window.
- **Weight:** supporting. The diagonal exclusion is exact; the general non-commuting step rests on numerical minima (Differential Evolution), which prove no global bound.

#### Reader of list B101: the line of argument

All three take an outside quantum problem and ask what a record must keep. The magic-limit study is self-contained: exact readback forces distinct levels, a row with k levels gives at most k-1 pair score, and this fixes the minimal memory. Its phase question leads to the signed operator norm, and the cocycle file then replaces that norm by a paired-word count. Its bounded-clique family answers the parent's next test: collapse does not need growing cliques.

The two split studies are one chain on fermionic recovery. The first narrows two branches after `lowrank-three-closure`. The second attacks one leftover window, (2,5) with d4=3. In both, the Lean lemmas I inspected take matrix-level facts as scalar or counting hypotheses, so the matrix steps rest on the written text and numerics. One, `common_line_2d_shared_eigenvector_implies_commuting` (Lean line 321), only states that real numbers commute. The second does not address the degenerate 1D locus left by the first. Its title also does not cover the charge-entangled d4=2 alternative.

#### Reader of list B101: not read

- `SplitAndCommonLineClosure.lean` and `SplitCorner25GibbsMarginalClosure.lean`: only theorem names, the second file's header and selected statements.
- Lean files, scripts, logs and run records linked from the two magic-limit READMEs: not opened (not in the list).
- Parts 1 to 3 of `public-record-magic-limit`: not in this batch.
- Nothing was rebuilt or rerun.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-B085-001` | 2026-12-20 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/Catalogue.md` : 5 | Each entry identifies a source or result. Editions, companion arguments and earlier claims can overlap. Labels describe the cited evidence. The branch section transcribes the article abstracts. |
| `ST-B085-002` | 2026-12-20 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/Catalogue.md` : 2079 | For each tent, sector and sweep drawing, a move with targets in the slab never raises volume on any finite configuration iff each target lies in the moved cell's own region or the cone. An explicit tw |
| `ST-B085-004` | 2026-12-20 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/Catalogue.md` : 1229 | For six complex fermionic modes and either fixed parity, the minimum balanced self-convolution purity is 23/128. The maximum Rényi magic is ln(128/23). The note identifies one optimizing Spin(12) orbi |
| `ST-B085-003` | 2026-10-27 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/117681-RESULTS.md` : 44 | Each is §7's `neverRaises_iff_containsTargets` with `NeighbourSeparates` discharged. The one assumption is `hM`: the move's targets lie in the slab (T3 assumes the same). |
| `ST-B085-005` | not stated |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/six-mode-check.txt` : 5 | Finite arithmetic only. The reduction to this family and the orbit classification are written arguments. |
| `ST-B086-001` | 2026-10-27 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/120619-RESULTS.md` : 38 | Since turning away never shrinks the region, the turning part of each cell's pull is toward the other cell or zero: never away. |
| `ST-B086-002` | 2026-10-27 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/119155-RESULTS.md` : 35 | "Proved" means: proved in Lean, `lake build Obelisk.Heredity` succeeds, and the axiom report names only `propext`, `Classical.choice`, `Quot.sound` (36 of 36 declarations; none `sorryAx`; no `sorry`,  |
| `ST-B086-003` | 2026-10-27 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/120619-RESULTS.md` : 90 | **Nothing is adopted.** No drawing rule is selected (W-031: tent as the working default). W-030's recorded scope, as the recorder wrote it, adopts the shrink-fastest motion "ONLY as a declared synthet |
| `ST-B086-004` | 2026-10-27 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/120619-RESULTS.md` : 81 | **What Lean does not check.** The pull itself: Lean has no derivative of the drawn volume (no closed form for a raised cell or a pair, and the pair's volume is not differentiable at the moment two reg |
| `ST-B087-001` | 2026-10-19 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/125736-FINAL-SYNTHESIS.md` : 92 | There are distinct-ray configurations in which every expression accounts for exactly 1/n of the shadow gap on deletion, and `g_shadow/g_density > T`. |
| `ST-B087-002` | not stated |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/130280-MANUSCRIPT.md` : 11 | the general realization chapter constructs the joined semantic, activation-record, cone, contact and observation interfaces for arbitrary finite admissibility data satisfying an exact representability |
| `ST-B087-003` | not stated |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/130280-MANUSCRIPT.md` : 3 | Their inherited scalar chain is V=L2×L3 on the operative, observed domain. A later gap coordinate is auxiliary geometry. It does not replace any layer. |
| `ST-B087-004` | not stated |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/130280-MANUSCRIPT.md` : 135 | Cone optimality and robustness are comparison-dependent mathematical hypotheses: no general optimization theorem is asserted without a specified competing class, controls and objective. |
| `ST-B087-005` | 2026-10-19 |  | `3-studies/outside-problems/obelisk-paper-discovery-20261220/archives/recovered-seagate/125736-FINAL-SYNTHESIS.md` : 142 | **Not settled:** whether trace shapes the state space or only the next configuration (TC-016 stays |
| `ST-B087-006` | 2026-12-16 |  | `3-studies/outside-problems/beta-spectrum/README.md` : 7 | β = 2^(2n − w). |
| `ST-B087-007` | 2026-12-16 |  | `3-studies/outside-problems/beta-spectrum/README.md` : 5 | **When products across disjoint cells are fixed, the full memory cost is a binary code calculation.** Choose one phase tᵢ in {0,1,2,3} per cell. Each triple gives a signed equation modulo four. |
| `ST-B087-009` | 2026-12-16 |  | `3-studies/outside-problems/beta-spectrum/README.md` : 103 | The local algebra is formalized. The dimension argument and representation theory are written proofs. Finite group bounds and censuses use exact executable checks. No universal efficient algorithm for |
| `ST-B087-008` | 2026-12-16 |  | `3-studies/outside-problems/beta-spectrum/README.md` : 17 | Require the disjoint products, meaning that questions with disjoint cell supports must multiply to the question at their sum on the zero support. |
| `ST-B087-010` | not stated |  | `3-studies/outside-problems/beta-spectrum/Continuations.md` : 81 | The native alternating-form space E, including all its singular members, does not determine β for arbitrary triples. |
| `ST-B088-001` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/README.md` : 3 | **Yes. Every order-eight subgroup detects C76 by fusion of simple bimodule objects, for every boundary choice.** For the four quaternion subgroups, even the composition of 1-endomorphisms of a survivi |
| `ST-B088-004` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/born-effects/README.md` : 3 | **The generated boundary measurements collide at every finite depth.** Taking the dagger and computing a probability does not create an independent vacuum contraction. The bra and ket of a generated e |
| `ST-B088-005` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/lean-gauging/README.md` : 31 | The full table census, the simple-object counts 12 → 11 and 20 → 20, the enumeration of 119 boundary classes per twist, and the 4,224 mixed comparisons remain exact Python results. |
| `ST-B088-002` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/closed-dynamics/README.md` : 138 | Energy conservation, the vacuum and duality alone do not specify a time evolution. Identity and reflection obey the same conservation law and yield different records. |
| `ST-B088-003` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/commuting-panel/README.md` : 5 | The all-depth commuting-panel obstruction is false over the integers and over both odd primes. An exclusive C76 click is still open. |
| `ST-B089-001` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/duality/README.md` : 3 | **With duality of the boundary wires alone, detection is impossible at every finite depth.** This includes the unlabelled free preparation, composition, duals, evaluation, coevaluation, repeated whole |
| `ST-B089-002` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/general/README.md` : 12 | **Exactly d binary signs identify an arbitrary return class.** Pick representatives of a basis of V and measure them. This minimum holds even with adaptive choice and arbitrary binary postprocessing. |
| `ST-B089-005` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/native-forward/README.md` : 3 | **No finite deadline permits perfect recovery.** After at most d native sampled calls the two worlds share probability mass at least 2⁻ᵈ, even with feedback, retained quantum memory and all classical  |
| `ST-B089-003` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/hidden-forward/README.md` : 15 | The proof assumes the boundary implements these gates, ordinary cups and caps, local vacuum reflections, and the same [moving sampled returns](../moving-cuts/README.md). It does not deduce a microscop |
| `ST-B089-004` | not stated |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/execution/README.md` : 5 | **No execution law follows from the static boundary record.** The same contractions admit a reader that reports both ports, a reader that merges them, a connected second test, a discarded complement a |
| `ST-B090-001` | 2026-12-19 |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/synthesis-map/README.md` : 3 | **The boundary can select and run the correct reversible program from exact rates. No sound controller using only the earlier sampled transcript and finite fresh bare trials can certify even the first |
| `ST-B090-004` | 2026-12-19 |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/shared-reference/README.md` : 3 | **A reference carried by the boundary under one shared closure cannot detect C76, at any finite depth.** |
| `ST-B090-005` | 2026-12-19 |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/README.md` : 3 | **One binary fusion test suffices.** Gauge the normal subgroup A = ⟨i,t⟩ ≅ C₄ × C₂ of Q₈ × C₂. Among the four invertible simple objects, ask if any square differs from the unit. No for zero, yes for C |
| `ST-B090-002` | 2026-12-19 |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/synthesis-map/README.md` : 119 | The proof takes one Boolean world parameter for the instrument and the marked boundary. It explicitly assumes this alignment. It does not derive a microscopic coupling or the existence of a rate oracl |
| `ST-B090-003` | 2026-12-19 |  | `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/synthesis-map/README.md` : 155 | The geometry does not select a nonzero cocycle. Both bulks allow coherent composition. |
| `ST-B091-001` | 2026-12-19 |  | `3-studies/outside-problems/em-audit-2026-12-18/wave4/audit_pnp_cycle6_7.md` : 84 | VERDICT: **PUBLISH-READY** (as a verified Cycle-6/7 intermediate lower-bound & dead-route milestone; `ClassP ≠ ClassNP` remains **OPEN / CONDITIONAL** on `ω(poly(n))`). |
| `ST-B091-003` | 2026-12-19 |  | `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_pnp_cycle3_5.md` : 85 | Neither cycle discharges that superpolynomial `PanelCost.J 1` hypothesis; both only reach `PanelCost.J 1 = Ω(M)` (linear). |
| `ST-B091-005` | 2026-12-19 |  | `3-studies/outside-problems/em-audit-2026-12-18/wave3/audit_p11_p12_exts.md` : 45 | The 00:44 edit resolved all prior compile errors. |
| `ST-B091-002` | 2026-12-19 |  | `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_em_p9_p13.md` : 52 | The Pauli trace expansion (Eq. (28) of `arXiv:2610.12320`) and block-diagonalization of $\mathcal{C}(\mathcal{H})$ are proved on paper and verified in Python. |
| `ST-B091-004` | 2026-12-19 |  | `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_pnp_cycle2.md` : 67 | the hypothesis $\kappa / L = o(1/m^2)$ is false for unrestricted `{⊕, ∧, 1}` circuits |
| `ST-B092-001` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups.lean` : 6 | Standalone Lean 4.36.0 formalization (zero external imports, zero `sorry`, zero `admit`, zero `native_decide`, zero custom axioms) settling the open intermediate range `6 ≤ k ≤ 8` of arXiv:2609.19250  |
| `ST-B092-002` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups.lean` : 5373 | The 8 canonical involution generators `o8Gens` (7 adjacent transpositions + `T_{0123}`, physically realized by the `[[2478, 8, d ≥ 3]]` SSD CSS code via `ssd_diagonal_glue`) generate EVERY matrix `M ∈ |
| `ST-B092-004` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups.lean` : 5130 | The explicit `[[318, 6, d ≥ 6]]` strictly self-dual CSS code `(H318, L318)` has `1_318 ∈ C`, canonical symplectic logical basis `L318 L318^T = Ω_3`, and realizes EVERY matrix `M ∈ Sp(6, 𝔽₂)` (all 1,45 |
| `ST-B092-003` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 488 | No PSD code realizes the full $\Sp(k,\mathbb{F}_2)$ for $k\ge8$, and none the full $O(k,\mathbb{F}_2)$ for $k\ge9$ (\cref{thm:css_codes_perm_logical_group_psd}). Tightness in the intermediate range $6 |
| `ST-B092-005` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/Probe.lean` : 78 | The complete catalog of all 9 nonzero-parity transitive `Sp(6, 𝔽₂)`-orbits of degree ≤ 350 (all index-2 subgroups — degrees 56, 72, 126, 240 — have identically zero mod-2 Brauer parity): each entry is |
| `ST-B093-001` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 6348 | Let $\mathcal{C}$ be a stabilizer code encoding $k \geq 3$ logical qubits and $\mathcal{L}$ be an arbitrary logical basis of $\mathcal{C}$. Then $\abs{\mathrm{Aut}_\mathcal{L}(\mathcal{C})} \leq \abs{ |
| `ST-B093-004` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 4185 | Therefore, \Cref{thm:css_codes_perm_logical_group} implies that no PSD CSS phantom codes can exist at $k \geq 3$. |
| `ST-B093-005` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 7152 | For $k=4$, we computationally verify that no $\db{\le 14, 4, \ge 2}$ stabilizer code exists that support all addressable logical CXs by automorphisms, allowing any logical basis, by constructing SAT i |
| `ST-B093-002` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 5412 | We specialize the classification of large maximal subgroups of projective symplectic groups in Ref.~\cite[Thm.~1.3]{yin2025large} to $\mathrm{P}\Sp(2k,\mathbb F_q)$, and then set $q=2$. |
| `ST-B093-003` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 3996 | Equality is achievable for $k \le 4$ but not possible for $k\ge 8$. |
| `ST-B094-001` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 9199 | Suppose that every element of \(\mathbf D_k^{(t)}\) is realized, modulo logical \(Z\)-type Paulis, by the logical action of a code-preserving tensor product of arbitrary physical diagonal single-qubit |
| `ST-B094-002` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 8901 | Indeed, this code illustrates that the product structure of logical groups of CSS codes, either $\mathrm{Aut}_\mathcal{L}(\mathcal{C}) = \mathrm{Trans}_\mathcal{L}(\mathcal{C}) \rtimes \mathrm{Perm}_\ |
| `ST-B094-004` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p13-kms-lp-regularity/source/HC_EC_AT.tex` : 478 | $\alpha_1\geq\alpha_2$ under strong $L_p$-regularity \cite[Propositions~8 and~13]{r13}, a condition satisfied by GNS-symmetric semigroups but not known to follow from KMS symmetry. |
| `ST-B094-003` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex` : 9246 | \cref{thm:stab_codes_trans_any_clifford_hierarchy_level_n_scaling} assumes that the logical gates are implemented by physical diagonal single-qubit gates, \cref{thm:stab_codes_trans_saturating_n_scali |
| `ST-B094-005` | not stated |  | `3-studies/outside-problems/em-p12-p13-css-kms/p13-kms-lp-regularity/source_r13/main.tex` : 711 | It should be pointed out, that strong $L_p$ regularity cannot hold for all non-reversible Liouvillians, as we have come up with simple numerical counterexamples. |
| `ST-B094-006` | not stated |  | `3-studies/outside-problems/em-p13-kms-local/FINDING_DRAFT.md` : 51 | Thus **KMS symmetry does not imply strong $L_p$-regularity**, even for primitive $2 \times 2$ quantum Markov semigroups. |
| `ST-B094-009` | not stated |  | `3-studies/outside-problems/em-p13-kms-local/FINDING_DRAFT.md` : 49 | $$\mathcal{E}_2(X_4) - \mathcal{E}_4(X_0) = \frac{1397624716}{17853723} > 0 \qquad \left(\frac{\mathcal{E}_2(X_4)}{\mathcal{E}_4(X_0)} \approx 1.017749 > 1\right).$$ |
| `ST-B094-008` | not stated |  | `3-studies/outside-problems/em-p13-kms-local/FINDING_DRAFT.md` : 3 | **Status:** Solved (disproved by explicit $2 \times 2$ counterexample; strictly local draft — **do not publish**). |
| `ST-B094-007` | not stated |  | `3-studies/outside-problems/em-p13-kms-local/FINDING_DRAFT.md` : 19 | Strong $L_p$-regularity requires $\mathcal{E}_2(X_p) \le \mathcal{E}_p(X)$ for all $p \in (1, \infty)$ and all $X > 0$. This holds for all GNS-symmetric QMS (KT13 Proposition 8), and `HC_EC_AT.tex` no |
| `ST-B094-010` | not stated |  | `3-studies/outside-problems/em-p4-pauli-quadrics/finding_draft.md` : 5 | We classify all Pauli quadrics $\mathcal{Q}^\pm(2N-1,2)$ and $W(2N-1,2)$ with $\deg/L > 1/5$, resolve **Open Problems 1–4** of arXiv:2610.26465 (Dec 2026), prove the first upper bounds on $W(9..15,2)$ |
| `ST-B094-014` | not stated |  | `3-studies/outside-problems/em-p4-pauli-quadrics/finding_draft.md` : 148 | Across nine standalone sanitized Lean 4.36.0 modules (`PauliQuadricBounds.lean` [89 theorems], `FourthPowerClosure.lean` [9], `Rank3Gram.lean` [8], `TwoAdicBridge.lean` [18], `SiegelKramersBridge.lean |
| `ST-B094-011` | not stated |  | `3-studies/outside-problems/em-p4-pauli-quadrics/finding_draft.md` : 20 | In the original Oct 2026 version of Li, Gupta, and Ganesh (`arXiv:2610.26465v1`), doily averaging established $\deg(\mathcal{C}) \ge \lceil L(\mathcal{C})/5 \rceil$ for all $N \ge 3$ |
| `ST-B094-012` | not stated |  | `3-studies/outside-problems/em-p4-pauli-quadrics/finding_draft.md` : 144 | Any assignment on $\mathcal{Q}^-(11,2)$ with $\operatorname{rank}(H(x) + 3I_{64}) \le 6$ ($3$ Kramers doublets $\mu_1+\mu_2+\mu_3 = 96$, $\mu_1^2+\mu_2^2+\mu_3^2 = 64{,}768$) satisfies **$V \ge 135{,} |
| `ST-B094-013` | not stated |  | `3-studies/outside-problems/em-p4-pauli-quadrics/finding_draft.md` : 92 | - **$N = 5$ ($\mathcal{Q}^-(9,2)$)**: $v_H \le 1{,}575$ ($\deg W(7,2)$) $\implies v_C \ge 4{,}977 \implies V \ge \mathbf{6{,}552} > 6{,}522$ ($\alpha = 13/10$); |
| `ST-B095-001` | not stated |  | `3-studies/outside-problems/em-p5-fermionic-mre-bound/FINDING_DRAFT.md` : 33 | In particular, the universal upper bound $M_2(\psi) \le N\ln(4/3) - \ln(16/9)$ is tight for finite even $N$ **if and only if $N = 2$**. |
| `ST-B095-005` | not stated |  | `3-studies/outside-problems/em-p5-fermionic-mre-bound/FINDING_DRAFT.md` : 11 | The full theorem from Jordan-Wigner Fock space to the strict quantitative gap is formally verified in Lean 4 (standard axioms only) |
| `ST-B095-002` | not stated |  | `3-studies/outside-problems/em-p5-fermionic-mre-bound/FINDING_DRAFT.md` : 45 | By the authors' one-step inequality (Lemma SII.2) and terminal identity (Eq. S44), |
| `ST-B095-003` | not stated |  | `3-studies/outside-problems/em-p5-fermionic-mre-bound/FINDING_DRAFT.md` : 135 | - **Exact asymptotic constant:** While Theorem 1 settles finite-$N$ tightness completely, determining the exact asymptotic prefactor $C_\infty := \liminf_{N\to\infty,\,N\text{ even}} \frac{\min_\psi \ |
| `ST-B095-004` | not stated |  | `3-studies/outside-problems/em-p5-fermionic-mre-bound/FINDING_DRAFT.md` : 136 | - **Global optimality proofs for $N \ge 12$:** Proving analytically that $\min \nu_2$ equals $23/128$ at $N = 12$, $121/1024$ at $N = 14$, and $1237/16384$ at $N = 16$ (for instance via $\mathrm{Spin} |
| `ST-B095-006` | not stated |  | `3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p9-quadratic-bell/P9_QuadraticBellRigidity.lean` : 5 | Completely resolves the open conjecture of arXiv:2609.27565 for all n-qubit pure states (all n >= 1): Every quadratic Bell constraint (M, c) on supp(b_psi) reduces, up to Clifford/affine transformatio |
| `ST-B095-008` | not stated |  | `3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p10-udp-uda/QMinusSOS.lean` : 14 | ≥ (116/17)·(∑ a_u²)² > 0 (for all nonzero A ∈ V_{Q⁻(7,2)}), hence Q⁻(7, 2) is PROVABLY UNIVERSALLY UDA! |
| `ST-B095-009` | not stated |  | `3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p10-udp-uda/Probe.lean` : 15 | 2. Exact Integer 36-Pauli T_8-Free Rank-2 Witness `M36 ∈ M_16(ℤ)` (disproving "T_8-free ⇒ universal UDP" at n = 4!): |
| `ST-B095-010` | not stated |  | `3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p11-four-involutions/P11_FourInvolutions.lean` : 12 | 1. **Exact Refutation of Literal `(C = I_4, x = y = 0)` & Classical Dimension Floor (`d_min^comm = 8`):** |
| `ST-B095-007` | not stated |  | `3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p9-quadratic-bell/P9_QuadraticBellRigidity.lean` : 268 | Suppose `x : V → [0, 1]` satisfies: 1. Multiplicative two-copy Clifford law: `x(u) = x(S u) * x(T u)` for all `u ∈ V`, 2. Stabilizer-freeness: `x(w) < 1` for every `w ≠ 0`. |
| `ST-B095-011` | not stated |  | `3-studies/outside-problems/entangled-d4-2-and-distinct-1d-span-closure/README.md` : 7 | Together with `../split-and-common-line-closure/`, `../one-dimensional-span-and-exterior-dual-closure/`, and `../split-corner-25-gibbs-marginal-closure/`, this package completes the closure of **100%  |
| `ST-B095-012` | not stated |  | `3-studies/outside-problems/entangled-d4-2-and-distinct-1d-span-closure/README.md` : 12 | Under $n_-(S_{\mathrm{full}}) \le 1$ ($M_9 \succeq 0$) and Weyl monotonicity $n_{\le 0}(S_{\mathrm{full}}) \le \sum_{i=1}^3 n_{\le 0}(S_i)$, requiring $\dim K_{-,0}^{\mathrm{traceless}} \ge 3$ forces  |
| `ST-B095-013` | not stated |  | `3-studies/outside-problems/entangled-d4-2-and-distinct-1d-span-closure/EntangledD42AndDistinct1DSpanClosure.lean` : 112 | theorem d4_2_Ze_nonpositive_excluded (dim_K dim_K0 dim_K0_tr rk_xy d4 : ℕ) (hsum : dim_K = dim_K0 + d4) (hk0 : dim_K0 ≤ dim_K0_tr + rk_xy) (htr0 : dim_K0_tr = 0) |
| `ST-B095-014` | not stated |  | `3-studies/outside-problems/entangled-d4-2-and-distinct-1d-span-closure/README.md` : 25 | Without Even Schur, non-commuting rotations violate $y_{\mathrm{eval}} > 1$ down to $0.2527 < 1$, proving Even Schur strictly indispensable. |
| `ST-B096-001` | not stated |  | `3-studies/outside-problems/fourth-moment-all-n/contact-return-generation/Proof.md` : 27 | **Conclusion.** The unital operation algebra contains a copy of $M_{2^n}(\mathbb C)$ with the same identity. The carrier dimension is $2^n m$ for an integer $m\ge1$. |
| `ST-B096-002` | not stated |  | `3-studies/outside-problems/fourth-moment-all-n/contact-return-generation/README.md` : 9 | Such contacts **exist at every finite size**. The isolated contact laws do **not** compel that size. The missing variable is how the same carrier is passed from one action to the next, including what  |
| `ST-B096-003` | not stated |  | `3-studies/outside-problems/fourth-moment-all-n/session-foundations-01a283f2/README.md` : 9 | **It forces an entire four-mode matrix factor to pass through unchanged.** The remaining five modes are a single parity line. Up to orthogonal rotations, that line has one real parameter. |
| `ST-B096-004` | not stated |  | `3-studies/outside-problems/fourth-moment-all-n/session-foundations-01a283f2/Rigidity.md` : 14 | **Theorem.** Assuming the physical inequalities of the [rank-16 reduction](../nine-mode-rank-sixteen-chirality/method.md), the following describe exactly the same projections. |
| `ST-B096-005` | not stated |  | `3-studies/outside-problems/fourth-moment-all-n/endogenous-enactment/README.md` : 27 | The rule includes commitment to take the unique admissible contact. Nothing in the construction selects two different histories from identical complete inputs. It gives no physical phase-access theore |
| `ST-B096-007` | 2026-12-19 |  | `3-studies/outside-problems/local-paper-packages-2026-12-19/paper-05-sibson-chain-rule/main.tex` : 22 | For every finite $\alpha \in (0,1)\cup(1,\infty)$, the chain rule fails strictly—with unbounded multiplicative violation ratio—for all nine Section~6 divergence-minimization variants |
| `ST-B096-006` | 2026-12-19 |  | `3-studies/outside-problems/local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/main.tex` : 45 | we prove that every optimal reference $S_{B_1 B_2}$ violates positive partial transposition across the entire open interval $0 < \alpha < 1/2$ |
| `ST-B096-008` | 2026-12-19 |  | `3-studies/outside-problems/local-paper-packages-2026-12-19/paper-01-24cell-contextuality/main.tex` : 76 | In \texttt{TwentyFourCellContextuality.lean}, ontological models are formalized over $\mathbb{Q}$ (\texttt{Fin K -> Rat}, \texttt{lam : Rat}) rather than $\mathbb{R}$. |
| `ST-B096-010` | 2026-12-19 |  | `3-studies/outside-problems/local-paper-packages-2026-12-19/paper-07-quadratic-bell-rigidity/main.tex` : 53 | (The quantum-state reduction $\|0\rangle^{\otimes k}\otimes\|\phi\rangle$, two-copy Clifford conjugation law, and spanning of $\operatorname{supp}(\mathsf{P}_\phi)$ are proved analytically and verified  |
| `ST-B096-009` | 2026-12-19 |  | `3-studies/outside-problems/local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/main.tex` : 269 | determining the exact closed-form value of $Q_{\mathrm{PPT},2}^3$ remains an open problem. |
| `ST-B097-001` | not stated |  | `3-studies/outside-problems/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/REPORT.md` : 3 | The minimum is 58, attained by exactly six symplectic orbits. Restrict the minimum Walsh coefficient to −14 and the exact minimum rises to 59. |
| `ST-B097-003` | not stated |  | `3-studies/outside-problems/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/REPORT.md` : 148 | The exact collision is E versus F. Both have score 58, Δ = 1, minimum X = −18, the same inner and outer pair counts and the same closest hyperbolic distance. |
| `ST-B097-005` | not stated |  | `3-studies/outside-problems/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/equality59/plane-proof/orbit-proof/affine-pass/phase-audit/final-cut/REPORT.md` : 3 | For the 172 normalized deletion representatives at rank six, the direct integer enumeration gives 180 masks with at most 59 triples. All have 59. They split 120 and 60 under explicit symmetries. This  |
| `ST-B097-004` | not stated |  | `3-studies/outside-problems/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/REPORT.md` : 138 | Python, SciPy, C++ and the native Obelisk binaries are outside the logical trust base. |
| `ST-B097-002` | not stated |  | `3-studies/outside-problems/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/REPORT.md` : 148 | The choice of a basis, a centre in a tie, and the drawing coordinates is supplied. The theorem does not assert a canonical basis or a unique closest elliptic locus. |
| `ST-B097-006` | not stated |  | `3-studies/outside-problems/lowrank-three-closure/fixtures/curvature/bound.tex` : 14 | \panel{For every fixed $n$, there is a neighborhood of the orbit of $\tau_b$ under quadratic fermion rotations in which every joint state satisfies $F\le0$. Only the reservoir marginal must be in the  |
| `ST-B097-009` | not stated |  | `3-studies/outside-problems/lowrank-three-closure/fixtures/curvature/bound.tex` : 23 | The eight-dimensional equality space for three pairs carries an invertible signal compression. This gives an exact local optimization in the reservoir log variable. Normal-ordered words diagonalize it |
| `ST-B097-007` | not stated |  | `3-studies/outside-problems/lowrank-three-closure/fixtures/curvature/bound.tex` : 8 | For a total-parity invariant density $\rho$ put $A=\rho_A$, $B=\rho_B$. Use natural logs and $c=(\ln2)C_{\rm occ}=0.7472585281\ldots$. |
| `ST-B097-008` | not stated |  | `3-studies/outside-problems/lowrank-three-closure/fixtures/curvature/bound.tex` : 20 | Remote marginals remain a separate issue. Neither the global three-pair inequality nor the unrestricted coefficient is proved. |
| `ST-B097-010` | not stated |  | `3-studies/outside-problems/lowrank-three-reduction/README.md` : 3 | The global mixed inequality is open. This folder supplies a sign collision for a precise quadratic projection of the first variation, a physical collision for recovery of the surplus, a spectral exclu |
| `ST-B097-011` | not stated |  | `3-studies/outside-problems/lowrank-three-reduction/README.md` : 96 | It fails already at the third mode of a product $\rho=A\otimes B$ of two three-mode marginals. |
| `ST-B097-013` | not stated |  | `3-studies/outside-problems/lowrank-three-reduction/oriented-recovery/nine.md` : 59 | Together with the quantum cap obstruction it excludes all eight-output rules. |
| `ST-B097-014` | not stated |  | `3-studies/outside-problems/lowrank-three-reduction/odd.md` : 19 | Thus odd rank five needs a triple unit singular value and odd rank four needs a double. Odd rank two only needs the top singular value at least one. |
| `ST-B097-012` | not stated |  | `3-studies/outside-problems/lowrank-three-reduction/README.md` : 133 | The factor signatures, spectral lists, rotation, hopping and order of conditioning were supplied choices. |
| `ST-B097-015` | 2026-12 (footer, text) |  | `3-studies/outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex` : 28 | A law on 27 pairs of positive spectral values and signed quadratic values satisfies the scalar stationarity tests below, including both higher projections, all adjacent-degree equations with shared co |
| `ST-B097-016` | 2026-12 (footer, text) |  | `3-studies/outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex` : 49 | The scalar tests in Sections 2--4 are simultaneously feasible at $b=31/100$, $q=41/200$ and $1.0004999276<\beta<1.0004999277$. Every Clifford realization would also satisfy |
| `ST-B097-017` | 2026-12 (footer, text) |  | `3-studies/outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex` : 56 | Thus no refinement of a cover using only the stated scalar constraints can exclude the whole compact window. The law does not supply matrix eigenvalue multiplicities, a complete hopping matrix or an o |
| `ST-B097-018` | 2026-12 (footer, text) |  | `3-studies/outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex` : 40 | We take this reduction as motivation. The finite feasibility result below can be verified independently of it. |
| `ST-B097-019` | 2026-12 (footer, text) |  | `3-studies/outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex` : 250 | Each fixed direction gives a linear cut. Whether these tests exclude all maximizing violations remains unresolved. |
| `ST-B097-020` | not stated |  | `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/README.md` : 27 | Together with Pillar I, **100% of the Repeated-$C$ $E$-degenerate One-Dimensional Cyclic Span ($C n \parallel n$, $m > 0$, $\dim K_- \ge 6$, $c_f = c_h$) is unconditionally closed with zero caveats**. |
| `ST-B097-021` | not stated |  | `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/README.md` : 45 | `20` theorems (`22/22` `#print axioms` clean, `0` `sorryAx`, `0` warnings under `-DwarningAsError=true`), proving 5-probe 6-regime sufficiency and irreducibility via `Obelisk.recovery_iff_constant_on_ |
| `ST-B097-023` | not stated |  | `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/README.md` : 10 | forcing $A_c = q_2 / (x_1 x_2)$ and $q_2 (q_2 + x_1 + x_2) = 0$, contradicting $q_2 \ne 0$ and $(x_1 + q_2) + x_2 > 0$. |
| `ST-B097-024` | not stated |  | `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/README.md` : 24 | violating partial-trace injectivity $4^2 = 16 \le 2^2 + 3^2 = 13$ (empirical maximum real signal rank on $\operatorname{Herm}(\mathcal{V}_0)$ is $12$). |
| `ST-B097-022` | not stated |  | `3-studies/outside-problems/one-dimensional-span-and-exterior-dual-closure/README.md` : 25 | forcing $\lambda_{\min}(M_{28}) < 0$ unconditionally (verified across $5,000$ trials, $\max \lambda_{\min}(M_{28}) = -0.468544 < 0$). |
| `ST-B097-025` | not stated |  | `3-studies/outside-problems/open-probs-filed/A2-sibson-variational-equality/POST.md` : 35 | **No finite outer norm $L^r(P_U)$ ($1 \le r < \infty$) can recover $I_\alpha(X, Y)$ on any dependent source:** For every finite $\alpha > 1$ and every finite $r \ge 1$ (with $I_\alpha(X, Y) < \infty$) |
| `ST-B097-027` | not stated |  | `3-studies/outside-problems/open-probs-filed/A3-quadratic-and-general-ecc/GENERAL_ECC_PROOF.md` : 5 | We prove the **General Easy Coefficients Conjecture** for rotation symmetric (RS) Boolean functions of **arbitrary algebraic degree $d \ge 1$** |
| `ST-B097-028` | not stated |  | `3-studies/outside-problems/open-probs-filed/P06-twisted-gauging-identity/EXTENSIONS.md` : 80 | which equals the identity operator $\mathbb{I}$ **if and only if $G$ is Abelian**. For non-Abelian $G$ (e.g. $G = S_3$ or $D_8$), every conjugacy class $[h]$ of size $\|[h]\| > 1$ is overcounted by $\|[h |
| `ST-B097-029` | not stated |  | `3-studies/outside-problems/open-probs-filed/P02-c4-helix-residual-paulis/carbon-helix-extension/CARBON_HELIX_POST.md` : 8 | to a maximum of $6$ cycles (`{0: 12, 1: 96, 2: 504, 3: 2160, 4: 5724, 5: 2988, 6: 36}`), penalizing $9{,}972 / 11{,}520$ ($86.56\%$) of signed Cliffords unless residual Paulis are tracked in a $4$-bit |
| `ST-B097-026` | not stated |  | `3-studies/outside-problems/open-probs-filed/A2-sibson-variational-equality/POST.md` : 168 | All **43 theorems** across 14 sections (~8,370 lines) are formally verified in Lean 4.36.0 (`lean -j1 -DwarningAsError=true`, exit code 0, zero warnings, zero `sorry`, zero `admit`, zero `native_decid |
| `ST-B098-001` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/README.md` : 3 | For independent bit noise of crossover $0<\epsilon<1/2$, the unlimited-memory stabilizer ceiling on interval contrast is **$4\epsilon^2$ in the limit**. Unrestricted storage reaches $4\epsilon(1-\epsi |
| `ST-B098-002` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/complex-pair-shell/README.md` : 10 | The lower bound holds for **every distribution on all** $\binom n2$ **pairs**. The upper bound uses a distribution supported on the $nr/2$ incident pairs and holds for every signing. In particular $G_ |
| `ST-B098-003` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/README.md` : 3 | **For all odd incidence cubes of dimension at least five, every signing and every state, the scaled amplitude is below 1.60576.** This improves the previous 1.647639. The conjectured asymptotic value  |
| `ST-B098-005` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/README.md` : 271 | The limit proofs and the reduction from instruments are written mathematics. The finite checks do not constitute a formal proof of those steps. |
| `ST-B098-004` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/README.md` : 122 | The architecture, freely chosen incidence signs, law, fixed axis and angle, search vector and permitted future flips are supplied. The cutoff on absolute powers concerns one estimation method. An unre |
| `ST-B099-001` | 2026-12-20 |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/rigidity/composition/projected/joint/linked/flux/response/README.md` : 3 | **The full complex pair shell now has a certified strict separation $G_2<W_2$ for every $r\ge51$, improving 53.** The least dimension remains open. |
| `ST-B099-005` | 2026-12-20 |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/rigidity/composition/projected/joint/README.md` : 39 | Compose arbitrary signed prefix records in the best real sign convention \| exactly $M-1$ shared changes |
| `ST-B099-003` | 2026-12-20 |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/rigidity/composition/projected/joint/linked/flux/README.md` : 5 | **Result.** The shared-star contribution to Q can be isolated. There is an equivalent test for the conjecture using only disjoint stars at sublinear cube distance, with polynomial error amplification. |
| `ST-B099-002` | 2026-12-20 |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/rigidity/composition/projected/joint/linked/flux/response/README.md` : 46 | The window, four-face record, auxiliary prices and two-point tests are supplied choices. |
| `ST-B099-004` | 2026-12-20 |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/alignment/pairing/residual/character/shuffle/recheck/rigidity/composition/projected/joint/linked/README.md` : 3 | A physical powered state must carry a four-letter correction of order at least $1/r$ within a bounded neighborhood. Its coefficient has lower limit at least $1/[e(e+2)]$. Full conditional positivity a |
| `ST-B100-001` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/README.md` : 3 | The log pressure loses at least 0.028397 nats per site asymptotically against the dimension bound for every maximizing signing. |
| `ST-B100-002` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/README.md` : 20 | The lower endpoint is about 0.606531. The upper endpoint is about 1.732051. Neither convergence nor equality with either endpoint has been established for unrestricted states. |
| `ST-B100-003` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/README.md` : 50 | The rotation construction, martingale estimate, quantum entropy inequalities, analytic rescaling, sharp asymptotics and weighted comparison construction are written proofs. The full theorem has not be |
| `ST-B100-004` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/README.md` : 46 | At $r=3$, flat prefix gauges 0 and 29 have the same absolute coefficients, the same spectrum and the same length. With continuation 0 their scaled fourth-root gains are 0.99471096 and 0.02933321. Matc |
| `ST-B100-005` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal/returns/prefix/simultaneous/prediction/mixed/diagonal/positive/multiplicity/conditioning/pressure/filters/conditional/README.md` : 54 | Bound the signed sum $\sum_d p_d q_d/p_0$ by $(1/e+o(1))^M$ or produce a maximizing subsequence exceeding that base by a fixed amount. |
| `ST-B101-001` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/README.md` : 3 | With exact private basis readback, the smallest possible instance is **two charges and one stored qubit**. The original eight-charge, 20% experiment needs **three stored qubits**. These are register s |
| `ST-B101-002` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/README.md` : 3 | **The marked anticommutation graph suffices.** For every finite menu, counting paired words determines the full signed operator norm at each integer weighting. A single finite count length per graph,  |
| `ST-B101-004` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/README.md` : 193 | The circuit interpretation, implementation of the matched LP, general tree and Gram reductions, intermediate-size witnesses, continuum crossing arguments and full cocycle classification are written ma |
| `ST-B101-003` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/README.md` : 16 | Use the even binary strings $E$ of length $n$, $N=2^{n-1}$. The instrument must emit the prescribed classical report $g$ on **every** basis input $x$. The private record contains unrestricted classica |
| `ST-B101-005` | not stated |  | `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/README.md` : 204 | The record did not choose the system size, the channel, the permitted decoding error or the cocycle lifts. At two inputs the dephased signs share exactly the same state and have opposite targets. |
| `ST-B101-006` | not stated |  | `3-studies/outside-problems/split-and-common-line-closure/README.md` : 3 | Self-contained, cold-compiled Lean 4.36.0 (`0` errors, `0` warnings, `0` `sorryAx`), full-block numerical matrix verification, and native `obelisk-core` / `obelisk-local` SHA-256 suite resolving and s |
| `ST-B101-007` | not stated |  | `3-studies/outside-problems/split-and-common-line-closure/README.md` : 52 | \| **1. Split Case ($P_U A e = 0$)** \| Corner $(2, 5)$ at $d_4 = 3$ (or charge-entangled $\dim K_- \ge 6$ at $d_4 = 2$) \| Narrowed residual sub-locus \| |
| `ST-B101-008` | not stated |  | `3-studies/outside-problems/split-and-common-line-closure/README.md` : 55 | \| **2. Degenerate 1D Span ($C n \parallel n, m > 0$)** \| Two-fold $c_f = c_h \ne c_n$ ($q \ne 0$) or doubly degenerate $a_f = a_h$ \| Narrowed 1D scalar locus (`(w_f, w_h) = (3, 1)`, $\lambda = g_n$) \| |
| `ST-B101-010` | not stated |  | `3-studies/outside-problems/split-and-common-line-closure/README.md` : 9 | At reservoir ranks $(3, 4)$ ($U = \operatorname{supp} C \subset \mathbb{C}^4$, $\dim U = 3$, $e \in U^\perp$, $\\|e\\| = 1$), `../lowrank-three-closure/` reduced all non-Gaussian six-sector minimizers t |
| `ST-B101-009` | not stated |  | `3-studies/outside-problems/split-and-common-line-closure/SplitAndCommonLineClosure.lean` : 119 | (hsum : rk_tot ≤ rk_neutral_plus + rk_neutral_minus + rk_off_minus + rk_off_plus) |
| `ST-B101-015` | not stated |  | `3-studies/outside-problems/split-corner-25-gibbs-marginal-closure/README.md` : 3 | closing the residual `Z_e = b + d > 0` Split Corner `(r_+, r_-) = (2, 5)`, `d_4 = 3` window in three-mode fermionic quadratic recovery (`P_U A e = 0`, reservoir ranks `(3, 4)`). |
| `ST-B101-012` | not stated |  | `3-studies/outside-problems/split-corner-25-gibbs-marginal-closure/README.md` : 13 | - Eliminates `100%` of commuting/diagonal Split fields (`[C, D_U] = [C, B_U] = [A_U, C] = 0`) for **all** `Z_e \in \mathbb{R}` without invoking `M_{\mathrm{even}} \succeq 0` or Gibbs weights: |
| `ST-B101-013` | not stated |  | `3-studies/outside-problems/split-corner-25-gibbs-marginal-closure/README.md` : 24 | yields a strictly positive global Master Violation across the entire `22`D non-commuting complex manifold (`0.5267` under global Differential Evolution on active `W_2`, `0.1128` subspace-independent o |
| `ST-B101-011` | not stated |  | `3-studies/outside-problems/split-corner-25-gibbs-marginal-closure/README.md` : 3 | Complete local mathematical resolution, cold-compiled zero-`sorry` Lean 4.36.0 formalization (`SplitCorner25GibbsMarginalClosure.lean`, `19` theorems + `2` Obelisk canon checks = `21/21` `#print axiom |
| `ST-B101-014` | not stated |  | `3-studies/outside-problems/split-corner-25-gibbs-marginal-closure/SplitCorner25GibbsMarginalClosure.lean` : 491 | (hdeficit : min (B3 - A2) (eta_S * B_S) + min B1 y_res_cap < A3) : |
