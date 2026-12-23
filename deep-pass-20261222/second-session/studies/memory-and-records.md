# Study cards: memory-and-records

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list B039 -->
### memory-and-records/gamma-link-01a2913b   (2026-12-19; start of session 01a2913b)
- **Asks:** In the 63-port Γ graph experiment, which allocation rules keep one added-contact parity recoverable from the later permission trace?
- **Shows:** Of 342 positive products, exactly six pass; all give action 021. Parity needs six permission observations. Three changes of permission recover the state (t,b). Among permutations of 3,2,0 only 230 passes. The 230 and 021 rules generate all 24 permutations of four states. Recomputing the query each time gives 000, which fails. [ST-B039-001, ST-B039-004, ST-B039-005]
- **Status:** written proof. Lean checks the parity and inverse parts; finite Core replays. [ST-B039-001]
- **Takes as supplied:** The test menu, six writes, preparation family, a fixed query restriction, target bit, and the binding of comparison to writing. [ST-B039-002]
- **Does not show:** That future access to the parity is forced, or which constructions the execution law admits. No metric, curvature or quantum statistics follows. [ST-B039-003]
- **Builds on:** gamma-growth-01a2913b (63-port construction, 32 words); gamma-frontier-01a2913b (allocation reduction, signed defect); obelisk-v7 Primitives and Recovery.
- **Links:** 11, 7, 9, 10, 4
- **Open step:** yes. The observable action is fixed only inside a chosen menu; recomputing the query on current neighbours enacts 000 forever. [ST-B039-004]
- **Weight:** supporting. Exact selection with no cost function, but inside a supplied menu and a supplied recovery contract.

### memory-and-records/active-01a2915b   (2026-12-19; start of session 01a2915b)
- **Asks:** Do the comparison, crossing and continuation rules with one shared port force an active three-defect return (emit 1, then restore everything)?
- **Shows:** No. For any bijection on {0,1}×H with H finite: starts emitting 1 are at most the failures seen with one more call, sharp up to |H|. A two-turn example attains it. A successful active start forces a silent failing one. Longest hiding delay is d−1. An infinite-workspace exception exists. A linear signed version forces a minus sign D=−A. [ST-B039-006, ST-B039-010]
- **Status:** negative result. Written proof; local implications Lean-checked; self-reviewed, verdict "refuted". [ST-B039-006]
- **Takes as supplied:** Two calls share one bijection, one blank and the same workspace; no reset, extra register, clock or controller. The signed part adds coefficients of histories. [ST-B039-007, ST-B039-009]
- **Does not show:** No physical realization of adding histories; no independent referee or experiment. A violation of the bound cannot alone diagnose quantum mechanics. [ST-B039-008]
- **Builds on:** complete-01a2915b, reference-01a2915b mixed ports, F14, F18, F19, F21, F22, PortRecovery square law.
- **Links:** 7, 5, 9, 11, 15
- **Open step:** yes. The named rules do not make an active return happen; an added law for combining indistinguishable alternatives would be needed. [ST-B039-006]
- **Weight:** central. An exact counting bound over every reversible shared device, sharp, closing a route by counterexample.

### memory-and-records/incidence-memory-01a2915b   (2026-12-19; start of session 01a2915b)
- **Asks:** Can a wire's position in the two fields carry orientation, and can one arm alone recover the incoming sign?
- **Shows:** No single arm recovers immediately. A strict position carries one bit beyond its unordered setpoints; a boundary point cannot. 15 states are necessary and sufficient. With shared incidence and injective update, two readings of one sensor recover the state. Three streaming memory values are needed. Of 24 tables only 15 and 21 allow both update orders. [ST-B039-011, ST-B039-015]
- **Status:** written proof. 24 local Lean declarations; graph enumeration and two-order uniqueness outside the kernel. [ST-B039-011]
- **Takes as supplied:** Calibrated table 12, a wiring F, G on the sites, rational depth banks; for delay, injective update and one shared-incidence identity along the route. [ST-B039-012]
- **Does not show:** That static predicates select the dynamics, or that the boundary must support both orders of one exchange. Invertible mixed cuts alone do not suffice. [ST-B039-013, ST-B039-014]
- **Builds on:** admission-01a2915b, confluence-01a2915b table 12, reference-01a2915b, EdgeParity and SharedPorts.
- **Links:** 5, 7, 9, 11
- **Open step:** yes. Position picks which rule acts next (F outside, G inside), but that wiring is supplied, and an isolated point cannot choose among its wires. [ST-B039-013]
- **Weight:** central. Derives hidden orientation and delayed recovery from incidence, with a sharp condition and counterexamples.

### memory-and-records/retain-01a2915b   (2026-12-19; start of session 01a2915b)
- **Asks:** What operator algebra is forced by a double crossing, rail fusion and one square with a carried bit, and at what memory cost?
- **Shows:** 64 reusable transformations; a nested commutator adds the product of the two linking bits; signed 4-dimensional matrices appear as the odd part. 8 live states, 3 bits. All local bit rules give at most 128. Braid-frame closure needs 768; visible Bq half crossings need 1,536, with 8 or 16 slots. Graph count on trees: 2m+2w+z bits. [ST-B039-016, ST-B039-019, ST-B039-020]
- **Status:** written proof. Larger bounds are written, with finite checks; local facts Lean-checked. [ST-B039-018]
- **Takes as supplied:** Which leads feed the square, the carried terminal bit, the surface and excitation chart, and reuse of record 2 in two contacts. [ST-B039-017, ST-B039-018]
- **Does not show:** Unique selection by the primitives: a rival wiring gives 32 transformations and loses the sign. No physical realization or inevitability claimed. [ST-B039-017]
- **Builds on:** loops-01a2915b (earlier extension), encounter-01a2915b, wiring-01a290db, FourStates, PortRecovery.square.
- **Links:** 9, 4, 6, 11, 7
- **Open step:** yes. Contacts and their order are supplied; the report says the foundations leave incidence and readout unspecified. [ST-B039-017]
- **Weight:** central. Signed matrices and a nested sign come out of binary relations, with matching upper and lower counts.

### memory-and-records/context-1220   (2026-12-20; folder name, not a written date; the text cites Dec 19)
- **Asks:** What has to survive a contact for the next act: kept distinction, later reading, or choice of next contact?
- **Shows:** Path of three sites, labels mod 4: equality m and two-edges-available c obey c′=1−c, m′=m XOR c. On connected graphs with one minority parity, a frame-free phase exists exactly for odd vertex count and zero cycle increments mod 4. Records: 4 if requests always act, 2n if a named one may be refused. Thirty small recovery tables back the reading. [ST-B039-021, ST-B039-022, ST-B039-023]
- **Status:** written proof. Three-site mechanism Lean-checked; graph theorem written; 3 to 5 vertices enumerated. [ST-B039-021]
- **Takes as supplied:** The availability test (double crossing changes the pair), the path or graph, one permanent pivot per edge, and the observed bit. [ST-B039-021]
- **Does not show:** A reason for the first contact. The radius-13 protection rule is fitted to four preparations and fails in another phase. [ST-B039-024, ST-B039-025]
- **Builds on:** observer-01a290db, contact-01a290db, five-01a290db, axiom-return-1220, FourStates crossing, Core recovery theorem.
- **Links:** 11, 9, 7, 15, 13
- **Open step:** yes. The record selects which edges can act and the reply cycle follows any choice, but nothing forces a first event or picks between two. [ST-B039-024]
- **Weight:** central. An exact graph criterion and exact memory counts separating prediction from permission to act.

### memory-and-records/contact-memory-285a9   (2026-12-17; start of session 01a285a9)
- **Asks:** Do evolved four-color local rules, met in two-seed contacts, produce a hidden difference that later shows at the boundary?
- **Shows:** Only a locked protocol and a depth-test extension: 4096 seeds, two cohorts, 48 radius-one updates, exact event definitions. A short Lean file states four Boolean lemmas about the rule g=(a XOR b) AND (b XOR c). No counts or outcomes are in these files. [ST-B039-026, ST-B039-027]
- **Status:** conjecture or proposal. A pre-set experiment design; no result text. [ST-B039-026]
- **Takes as supplied:** Archived evolution and growth code, solitary lifetime as fitness, unit seeds at 0 and −d, positions and interventions chosen by the observer. [ST-B039-028]
- **Does not show:** Adaptive fitness, autonomous recurrence from a finite match, or any general complexity or infinite-time conclusion. [ST-B039-029]
- **Builds on:** archived Digital Creatures Evolution and grow code; an earlier exact exchange law.
- **Links:** 14, 9
- **Open step:** no.
- **Weight:** routine. A protocol without its outcomes; the endogenous study reports one evolved rule from it.

### memory-and-records/endogenous-285a9   (2026-12-17; start of session 01a285a9)
- **Asks:** Which distinctions do contacts from a bounded seed force its future dynamics to retain, and is one reading of them indivisible?
- **Shows:** Rule 90: T/2−1 marks need that many distinct states. A two-state reading of passive marks has no stochastic divider. The central two-parent contact fires at t=2^k−1, so no finite autonomous machine reproduces it. Also: a catalogue of the 32 words, links to curvature and gravity work, and a locked screen protocol. [ST-B039-030, ST-B039-031]
- **Status:** written proof. A Lean file states suffix distinctness and no finite generator. [ST-B039-030]
- **Takes as supplied:** The Rule 90 law, one seed, a chosen mark and observation times, a declared sampling law for entropy; locating and timing costs are separate. [ST-B039-032]
- **Does not show:** A non-invertible defect symmetry from the Rule 90 reading, or that contacts realize calibrated geometry, loading or metric variation. [ST-B039-033, ST-B039-034]
- **Builds on:** contact-memory-285a9, Core recovery, Divisible.lean, DefectShadowAll, recursive-curvature and gravity studies.
- **Links:** 9, 8, 12, 15
- **Open step:** yes. It asks for a test where one encountered part changes later eligibility of the same contact, on a common legal continuation. [ST-B039-034]
- **Weight:** supporting. Clean exact examples of unbounded memory and indivisible readout from one deterministic rule; other files survey.

### memory-and-records/seam-29078   (2026-12-19; start of session 01a29078)
- **Asks:** What happens when an extra send that became eligible, and was suppressed before, is allowed in the two-ring graph family?
- **Shows:** Rings 3 and n≥5 plus one participant H. Future classes: 3n with old sends only, 6n counting H eligibility, 6n(n−1) if H fires and the next menu is read. Distinguishing word length at most n+6, sharp. After H, 4 contact states for 2≤k≤n−2; for k=1 a restricted count A_m=A_{m−1}+2A_{m−2}−A_{m−3}, at least 2^ceil(m/2) profiles. [ST-B039-035, ST-B039-036]
- **Status:** written proof. Family and counting proofs in prose; some Lean and graph checks. [ST-B039-036]
- **Takes as supplied:** The prepared adjacency and attachment of H, the legal-send predicate; no schedule, compulsory firing or probability. [ST-B039-037]
- **Does not show:** Any rule that selects H over the old sends. The one-participant classification covers only that attachment model. [ST-B039-035]
- **Builds on:** splice-29078, missing-29078, origin-29078, clocks-29078, participation-trace selector.
- **Links:** 11, 9, 2
- **Open step:** yes. H is optional; both old routes can run for ever and nothing in the connected region selects the new interaction. [ST-B039-035]
- **Weight:** supporting. Exact class counts showing that admitting one interaction changes what can be told apart.

### memory-and-records/history-control-29159   (2026-12-19; start of session 01a29159)
- **Asks:** How much do three contracts for a four-profile controller cost, and can a closed seed-driven system run it for ever with finite memory?
- **Shows:** For L turns: replay costs 1+2L AND and 2+6L XOR; terminal-only 2L AND; storing the world 2L AND. A seed whose gaps grow needs at least ceil(log2 N) bits for N states. No finite deterministic autonomous machine alone gives a forever-legal output. 256 ticks: 3836 AND keeping the carry, 2816 dropping it. [ST-B039-039]
- **Status:** written proof. Two algebraic claims Lean-checked; gate counts are upper bounds. [ST-B039-039, ST-B039-042]
- **Takes as supplied:** The policy assigning ab, bc, ac, ab to the four profiles, turns A and B, the selectors or the gap-growth rule. [ST-B039-040, ST-B039-041]
- **Does not show:** Optimal circuits, any universal time lower bound, or that the pairing alone forces the growth rule. [ST-B039-042, ST-B039-041]
- **Builds on:** concord-29159 (Policy, Lexicon), history-replay-29159, seed-return-29159, concord-29078.
- **Links:** 9, 10, 11
- **Open step:** yes. Who chooses each turn is either an outside selector (two bits suffice) or a growing source that the seed specifies. [ST-B039-041]
- **Weight:** supporting. A short proof that the closed system needs unbounded memory while the supplied-selector controller needs two bits.

### memory-and-records/history-replay-29159   (2026-12-19; start of session 01a29159)
- **Asks:** Can one circuit carry the history needed to answer the four-profile permission policy under any word of turns?
- **Shows:** Three memory codes in two bits: u′=v+s·a, v′=u+s(1+v). Start costs 1 AND, 3 XOR; each tick 2 AND, 5 XOR. Breadth-first closure visits six world-memory pairs. Induction covers every finite word. From 00, histories AA and BA end in the same world but require different actions. [ST-B039-043, ST-B039-046]
- **Status:** written proof. Lean induction for the Boolean formulas; graph match tested separately. [ST-B039-043]
- **Takes as supplied:** The policy, updates, constant one, initial readings x,y and one external selector per tick. [ST-B039-045]
- **Does not show:** An optimal policy; the gate counts omit host, checking and design costs. No metric or curvature. [ST-B039-044]
- **Builds on:** concord-29159 (Policy, History, Lexicon), its reachCover theorem.
- **Links:** 9, 10, 12
- **Open step:** no.
- **Weight:** routine. A correct small implementation; history-control-29159 restates and extends it.

### memory-and-records/pairing-29199   (2026-12-19; start of session 01a29199)
- **Asks:** Which pairing of trial occurrences maximizes expected switches, and how local is the check for optimality?
- **Shows:** 18 types, 171 type pairs. Each endpoint record has one optimal type pairing. It is optimal exactly when no sub-collection of at most nine pairs can be improved; nine is sharp. Improving rewrites end at the same result (19,306 minimal bad configurations). Choosing individual partners symmetrically works only under a stated repetition condition. [ST-B039-047]
- **Status:** finite check by a program, reported. Confluence and minimality checked in C++; Lean for abstract uniqueness. [ST-B039-047, ST-B039-050]
- **Takes as supplied:** The objective (most expected switches), the calibrated integer weights, and any two occurrences being eligible. [ST-B039-048]
- **Does not show:** The historical pairing, permission to execute old pairs before new ones arrive, or a full Lean certificate. [ST-B039-049, ST-B039-050]
- **Builds on:** assess-29199, compose-contact-29199 gate, Counterexamples.lean, F22.
- **Links:** 11, 7, 14
- **Open step:** yes. Which pairs interact is fixed only by a chosen objective, and changing the objective can change the answer. [ST-B039-048]
- **Weight:** supporting. An exact, sharp locality bound, but for one supplied objective and one numeric weight set.

### memory-and-records/recur-29199   (2026-12-19; start of session 01a29199)
- **Asks:** From only which pairs of retained encounters compose below top, can positions, questions and recurrence be rebuilt?
- **Shows:** For n≥5 the unlabeled graph on three-block partitions gives the n positions, all 2^(n−1)−1 binary questions and the three each encounter carries, up to renaming positions; its automorphisms are exactly those renamings. At n=4 the graph is complete (30 candidate frames); ten fixed or seven adaptive triple tests repair it. A new cut needs seven fixed tests at n=5. [ST-B039-051, ST-B039-054]
- **Status:** written proof. Lean checks key steps; tests at sizes 5 to 8. [ST-B039-051]
- **Takes as supplied:** The whole layer of three-block encounters, and one yes/no bit per pair saying whether composition stays below top. [ST-B039-052]
- **Does not show:** Which physical copy had an effect, or that enactment or access follows from existence. Local reports without incidence cannot do it. [ST-B039-053]
- **Builds on:** identity-29199, joint-29199, Obelisk-Identity-Arrow, participation-trace invariant kernel, recurrence-audit-3e80.
- **Links:** 7, 9, 3
- **Open step:** yes. It says persistence sits in joint consequences with identifiable endpoints and does not derive which interaction is enacted. [ST-B039-053]
- **Weight:** central. Rebuilds labels and questions from one relation bit, sharp threshold n≥5 with the n=4 counterexample.

#### Reader of list B039: the line of argument
One test recurs: a record fixes an answer only if equal records never disagree. History-replay and history-control apply it to a four-profile controller: two bits suffice with an outside selector, but a closed growing source needs unbounded memory. Endogenous-285a9 gets the same from Rule 90. The five 01a2915b and 01a2913b studies apply it to shared ports. Active shows the named rules cannot force an active return. Incidence-memory shows position supplies one orientation bit, recoverable one step later. Retain shows that a carried square bit yields signed operators and the two-link sign. Gamma-link shows a recovery demand picks one action inside a menu. Context-1220, seam-29078 and pairing-29199 reach the same edge: records decide what may act, never what does. Recur-29199 runs the other way, rebuilding the labels from composition alone. Together: memory requirements are derived exactly; admission, objective and first contact remain supplied.

#### Reader of list B039: not read
- Lean files not opened: active Probe, Return, Star, Turns; incidence Probe, Wire; retain proof/Probe; context Encounter; seam ForecastCheck, Witness; history Control, Machine; pairing Probe; recur Probe. No card needed an exact theorem statement from them. Contact-memory Closure and endogenous FutureDistinction were read.
- All .obl, .json, .log and program files, as the brief says.
- Files linked from these studies but outside the reading list.

<!-- reading list B040 -->
### memory-and-records/echo-rigidity-3e80   (2026-12-11 or later; from the session named by the folder code, no date in the text)
- **Asks:** How much reversible path record must be kept so that a quantum link between batches can become a classical memory?
- **Shows:** Link dimension is w(B); least recorder is min [G:B] with w(B) ≤ m. In the k-hidden-bit model, exactly 2^(k−1) positions make it classical, recording x modulo complement, unique for k≥3. Solvable recorders: no quantum link needed for k≤4; for k≥5 a binomial layer size remains (ten at k=5). [ST-B040-001, ST-B040-005]
- **Status:** written proof. Lean checks fibre equivalence, complement criterion, fixed-point implication, factorial inequality only. [ST-B040-004]
- **Takes as supplied:** A finite reversible recorder, dephased in its position basis only at batch ends, no other history leaking; same-position words keep relative phase. The clique-tail model with a sensor. [ST-B040-002]
- **Does not show:** That equal end records exhaust what the environment can tell apart; an independent history copy could leak. No literature priority search. [ST-B040-003]
- **Builds on:** return-witness-3e80, descent-3e80-ports (clique-tail experiment), Obelisk.recovery_iff_constant_on_fibres.
- **Links:** 9, 8, 7, 15
- **Open step:** no.
- **Weight:** central. Exact minimum, uniqueness, and a solvability barrier at five bits; derives the kept record (complement pairs) instead of choosing it.

### memory-and-records/quotient-3e80   (2026-12-11 or later; from the session named by the folder code, no date in the text)
- **Asks:** In a device of actors obeying crossing and silence, which states have an active past, and what is lost at the first active encounter?
- **Shows:** x has an active predecessor iff every squared actor fixes x. R = Uₐ²∘Uᵦ² retracts onto these states, which split into triangles. On 2ⁿ states at least one has no active predecessor; on four profiles exactly one. One return bit is necessary and sufficient for inversion. Turn-only histories ε and bb agree, yet the feedback map F separates them. [ST-B040-006]
- **Status:** written proof, with Lean for the core identities; triangle decomposition is a paper corollary; checks separate. [ST-B040-009]
- **Takes as supplied:** A positive plane with three nonzero endpoints, exchanges Tᵤ, total actors, endpoint law F18, silence, and the F19 crossing on whole states. [ST-B040-007]
- **Does not show:** No scheduler or compelled event; the lone transient can stay silent forever. Three states do not follow. No verified compiler translation. [ST-B040-008, ST-B040-010]
- **Builds on:** first-orbit-3e80 (Device model, Orbit.lean), generated-29078, spec F18, F19, D2. Words.md lists all 32 dictionary words with rules quoted from the candidate dictionary, not proved there.
- **Links:** 11, 9, 7, 4, 12
- **Open step:** yes. It says a run whose start lacks an active predecessor merges under either active choice, but a law compelling an actual event must still exclude indefinite silence.
- **Weight:** central. Two device laws give a canonical retraction, a unique transient, and a counting reason that some distinction must be lost.

### memory-and-records/standing-3e80   (2026-12-11 or later; from the session named by the folder code, no date in the text)
- **Asks:** What does it cost for one deterministic device to visit all 255 nonzero profiles again and again in a single history?
- **Shows:** Minimum recurrent states: 270 with a chosen orientation, 296 when equivariant under reversal R. J is used exactly 12 times in the symmetric cycle. One arrival bit b = a_C XOR a_E XOR a_G XOR (a_A AND x_B) suffices, and one product is necessary for a reversal-odd sign from two profiles. [ST-B040-011]
- **Status:** written proof for the general lower bounds; attaining cycles checked by finite programs, reported. Not fully in Lean. [ST-B040-012]
- **Takes as supplied:** The eight-anchor path D, menu of eight anchors and J = A+H, and the added demand of covering every profile in one history. [ST-B040-013]
- **Does not show:** No time direction and no unique next actor is forced; the menu is not singled out; no physical irreversibility; selector circuit not gate-optimal. [ST-B040-014]
- **Builds on:** enactment-3e80, the previous four-qubit quadratic form identification, Obelisk.recovery_iff_constant_on_fibres.
- **Links:** 11, 9, 10, 15
- **Open step:** yes. It says the recorded bit chooses which of two permitted futures to take, but the controller doing so is an added law, and a native reason for requiring coverage would have to rule out active backtracking.
- **Weight:** supporting. Exact matching bounds by parity and branch arguments, but the coverage demand that drives them is imposed.

#### Reader of list B040: the line of argument
All three ask what must be kept when the present reading is not enough, and answer with a fibre test: a target is recoverable exactly when equal records give equal targets. quotient-3e80 is the most basic. From crossing and silence it finds which states have no active past, shows merger is then unavoidable on 2ⁿ states, and prices inversion at one bit. standing-3e80 shows that demanding one history visit every profile costs extra states and one arrival bit that the profile alone cannot supply. echo-rigidity-3e80 moves the record to a quantum setting: the least recorder that removes coherent memory is x modulo complement. None forces an event or chooses the next actor. Each names that as supplied or open: a law excluding indefinite silence, a coverage demand, or a guarantee that no other history copy leaks. The studies share the fibre theorem but do not cite one another by name.

#### Reader of list B040: not read
- quotient-3e80/tmp/Check.lean: not opened.
- Core.lean, Global.lean, Internal.lean, Feedback.lean: only searched for statements or sampled. Echo.lean and Standing.lean were viewed only to see their statements. Nothing was rebuilt.
- All .obl files and data files were not opened.
- Linked earlier studies and spec files are outside this list.

<!-- reading list B041 -->
### memory-and-records/continuation-readout   (2026-12-17 to 2026-12-18; dates written in the texts)
Part 1 of 3 of this study: 32 files (README.md through four-sessions/HERE.md).
- **Asks:** When later comparisons can settle what happened; what an encounter must keep, forces, or leaves open.
- **Shows:** Full support, window reproduction and finite predictive rank force the fair law 2^(−|w|). The recursive completion bit needs exactly 3^d states. Every nonconstant real test on all words has independent delays. On finite tables pair dependence is equivalent to one-bit repair; two actors can force a third action. Fixed subspace-learning runs need exactly C(d, floor(d/2)); adaptive at most d+floor(d²/4). Reversible exchange cannot forbid its own erasure. [ST-B041-001, ST-B041-002]
- **Status:** written proof. Parts Lean-checked, parts finite checks; the finite-law analytic limit is written only. [ST-B041-001]
- **Takes as supplied:** Each note's own law: comparison pass AA,BB→ε, AB→A, BA→B; the exchange move; exact readout bits; full support; finite rank; comparable controls and capacity. [ST-B041-003]
- **Does not show:** That bare otherness forces memory, execution, selection of controls, a probability law or any physical realization. Four-dimensional seven-report sub-bit problem and fusion compositions stay open. [ST-B041-004]
- **Builds on:** obelisk-v7 convergence audit, Recovery.lean (recovery_iff_constant_on_fibres) and topological-twist; order-memory, future, refinements, paired, imprint, origin, encounter-bridge; five session rollouts.
- **Links:** 9, 7, 11, 3, 10, 14, 6, 15
- **Open step:** yes. The constructed words and exchanges show what is allowed, but choosing which one occurs needs a prior asymmetry, a supplied control or a stochastic law. [ST-B041-004]
- **Weight:** central. Exact state counts, a rank theorem forcing fairness, and counterexamples closing routes from bare otherness (e.g. rates 1/4 and 1/2 [ST-B041-005]).

#### Reader of list B041: the line of argument

All notes use one test: a record settles a target exactly when equal records never give different targets. The comparator AA,BB→ε, AB→A, BA→B gives addresses and exactly 3^d states. Running it forever gives independent delays, so no finite horizon covers all words. For probability, erasing return tests leaves the change rate free (elapsed); finite predictive rank plus window reproduction fixes it at fair (finite-law). For tables, hiding and restoring probes forces a shared third action, and pair dependence implies that condition on finite tables. Closure notes conclude that a supplied interaction can exhaust its own comparisons, but otherness alone does not show these are all comparisons. Finite-reach notes add that finite snapshots do not give reversibility. The four-session notes end at fusion: which physical compositions can read the intermediate comparison is open.

#### Reader of list B041: not read

- The 36 Lean files: not opened; no theorem statement was needed beyond the texts.
- Data, logs, programs, HTML and linked files outside the list: not opened, as the brief directs.
- The rest of the study's 76 files belong to parts 2 and 3.

<!-- reading list B042 -->
### memory-and-records/continuation-readout   (2026-12-18; written in the study's text; part 2 of 3)
- **Asks:** What must a system keep about its past to predict, undo, identify or protect a distinction; does otherness alone force reversibility?
- **Shows:** Reversibly showing a settled five-charge star for T steps needs exactly 1+40T states over it. Otherness alone permits complete erasure. Comparisons force the profile quotient, not the state count (3 or 6). Under all-window reproduction, equal AB/BA futures force fairness. [ST-B042-001] [ST-B042-004] [ST-B042-005]
- **Status:** written proof. Storage law not formalized; several sub-studies report Lean checks; nothing rerun. [ST-B042-003]
- **Takes as supplied:** A command menu, free scheduling and initialization for the storage law; elsewhere the graph rules, permission laws, a complete-state description and sampling conditions. [ST-B042-002]
- **Does not show:** No source of commands, probability law or first event is derived; no literature novelty audit; four-dimensional seven-report one-bit problem and several session turns stay open. [ST-B042-002] [ST-B042-003]
- **Builds on:** `Obelisk.recovery_iff_constant_on_fibres`; five session ledgers (JOINT, OTHERNESS, HERE, CLOCK, ONE BIT); erasure, closure, collective, dependence, actual, recursive and unresolved studies; DYNAMICS.md.
- **Links:** 9, 11, 7, 3, 8, 10, 14, 15
- **Open step:** yes. Otherness alone forces neither that an event occurs nor which one: at the complete table only the anonymous next shape is determined, and no probability law follows.
- **Weight:** central. Exact reversible-storage recurrence, fibre counterexamples to forced reversibility, and sharp limits on what comparisons determine.

#### Reader of list B042: the line of argument
One tool runs through all of it: a target is recoverable from a record exactly when equal records give equal targets. Applied to all later comparisons, it yields the coarsest exact state (identity). Applied to histories, it shows what the present forgets (future, origin, order-memory, imprint). Applied to updates, it shows that otherness alone does not force injectivity (no-trace). If reversibility is added as a premise, hidden storage gets an exact price (REVERSIBLE). The session digests (JOINT, OTHERNESS, ONE-BIT) are ledgers that point to other studies; their claims are reports, not proofs given here. Later no-trace replays supersede some open or provisional entries in the earlier ledgers (F62, B14, O51). What stays unsupplied: why every distinct predecessor must differ somewhere physical, and which interaction occurs.

#### Reader of list B042: not read
Every file on this part's list was read in full. Files of the other two parts (for example HERE.md, CLOCK.md, DYNAMICS.md) and the linked Lean, log, script and session files were not read, because they are not on this list. No proof or script was run.

<!-- reading list B043 -->
### memory-and-records/continuation-readout   (2026-12-18; written in the text: transcript cutoffs, latest 2026-12-18; synthesis/Review.md says 17 December. This card is part 3 of 3)
- **Asks:** What must a recursive comparison keep, what can it erase, which probability law does it force, and what happened that no later test can see?
- **Shows:** Recursive pair comparison permits any first-pair events above every completion profile: 6^d joint records above each nonempty final word. Erasure of return tests leaves probability p free; an added one-contact bound forces (3−√5)/2. In one recursive-storage family, finite predictive dimension exactly when p=1/2. Self-composition (P+N)²=P erases a distinction completely. Two fields recover six hidden bits from two local tests and four mixed contacts. [ST-B043-001, ST-B043-004]
- **Status:** kernel-checked by the study's own account, in part; several general arguments are "written proofs"; nothing rebuilt here. [ST-B043-001]
- **Takes as supplied:** Pairing boundary, order, tie rule, delivery of symbols between levels; native exchanges, routing, readouts; probability laws and the erasure or bound premises. [ST-B043-002, ST-B043-004]
- **Does not show:** No inevitable physical universe from positivity, no unbounded physical memory, no universal arrow of time or unconditional probability; self-squaring's act of replacement is not derived. [ST-B043-003, ST-B043-005]
- **Builds on:** v7 Obelisk/Recovery.lean; studies actual, future, order-memory, finite-law, addresses, unresolved, identity, elapsed, erased, sharing, triangle, no-trace, finite-reach, closure-verdict, four-sessions.
- **Links:** 9, 7, 11, 5, 15, 3
- **Open step:** yes. It says a comparison, an occurring event, a retained consequence and a test that reads it are separate, and no law shown selects which branch happens.
- **Weight:** central. Exact product theorem, sharp memory costs, a conditional law selection, and counterexamples closing several unconditional routes.

#### Reader of list B043: the line of argument
single (one-run reversible elimination) leads to triangle (two comparisons detect the C76 class) and paired (two fields calibrate each other). synthesis/Review shows that the visible table can return while carried profiles change. physical, sharing and refinements show what erasure leaves free in probability; Audit refutes uniqueness from composition, erasure and reuse alone. recursive and recursive-storage give 3^d memory, biased self-reproducing laws and the finite-dimension test. unresolved shows which distinctions every admissible answer keeps. self-trigger shows a supplied update can erase the distinction that enabled it. whole-theory composes these, and Joint.md adds the 6^d theorem. Together: exact costs for a named interface, while which distinctions a world keeps, and which event occurs, stay unforced.

#### Reader of list B043: not read
The Lean, Python, log, JSON, image and HTML files in this slice (not opened, per the brief), and whole-theory/Conversation.txt, Turns.tsv and Reader.html (not on the reading list). All 27 listed files were read. Parts 1 and 2 of the study belong to other batches.

<!-- reading list B044 -->
### memory-and-records/cut-recovery   (not stated; no date in the file and none in the reading list)
- **Asks:** What is the smallest menu of XOR toggles that recovers every cut pattern of a signed graph preparation on eleven sites, and can nonlinear menus beat linear ones?
- **Shows:** The audited 27-dimensional period fails: every two cosets collide on some balanced cut (123 cuts certify), so no menu periodic under it is sharp. A sharp menu meets at least 16 cosets. Nonlinear beats linear exactly when the linear optimum exceeds Q = 2^floor(n²/4). Sizes 5, 7, 9: optima 64, 4,096, 1,048,576. [ST-B044-001, ST-B044-004]
- **Status:** written proof. Partly Lean-checked; 123-cut covering and nine-coset argument are external. [ST-B044-001]
- **Takes as supplied:** The sign model: labelled sites, graph mixtures with stored probe signs, XOR toggle, fresh fair edge signs, free repeated exact law access. [ST-B044-002]
- **Does not show:** No strict eleven-site gap. The record forces no linearity, period or parent. Open: 1,073,741,824 ≤ U(11) ≤ 1,879,048,192. [ST-B044-003, ST-B044-005]
- **Builds on:** Obelisk.recovery_iff_constant_on_fibres; earlier three-check and seven-coset constructions; saved rank-31 parent; earlier K11 exclusions; two neighbouring studies.
- **Links:** 7, 10
- **Open step:** no.
- **Weight:** supporting. Exact test applications, a clean linear-versus-nonlinear criterion and a period obstruction; the eleven-site minimum stays open.

### memory-and-records/direct-record   (2026-12-16; date written in README.md)
- **Asks:** Can the record of a selection of Pauli-type product relationships (which future additions never raise the required dimension) be computed directly from the relationships?
- **Shows:** A relationship is in the record if adding it never raises cost. Direct algorithms for several families: with disjoint-cell products, k extra rows need O(kn²+n³) operations and O(n²) bits. At most five triples (≥4 cells): Pasch completion is exact; five is where the simpler component test first fails. The 26-triple family needs exactly 26 bits against 315 futures. [ST-B044-006, ST-B044-007, ST-B044-009]
- **Status:** written proof. With finite replays; Lean checks three phase identities; no general polynomial algorithm. [ST-B044-006]
- **Takes as supplied:** The experiment in Contract.md: labelled questions, compatible triples, full offset calibration, zero-offset products; the phase case also supplies all disjoint-cell products. [ST-B044-008]
- **Does not show:** No unrestricted polynomial-time solver; the general quantified test was generated but not solved; unsolved budgets give no inference. [ST-B044-010]
- **Builds on:** Contract.md (Native Rank Theorem, doubling gap, calibration), the earlier Future Closure Theorem, two-cell classification, Four-Phase Theorem, 26-triple family and 15-bit result.
- **Links:** 9, 7, 10, 8
- **Open step:** no.
- **Weight:** central. Turns "same future costs" into computable canonical records, and shows the allowed future decides what can be forgotten.

### memory-and-records/earlier/invariant-of-replay   (not stated; no date in the file and none in the reading list)
- **Asks:** Which differences between two question histories survive every common continuation, and when does repeating a question restore the whole future?
- **Shows:** The complete persistent binary invariant is the question-parity difference modulo the span L of parity differences of equal-future histories. Replay everywhere holds exactly when these invariants separate all different futures. Under two replay laws, n named questions need one run of exactly n² questions; 2^(n²−1) behaviors occur. Exact minimum raw-state counts follow. [ST-B044-011, ST-B044-013]
- **Status:** kernel-checked by the study's own account. Finite extractor is outside the kernel; arbitrary menus use classical choice. [ST-B044-015]
- **Takes as supplied:** A deterministic one-bit-per-question instrument: initial condition, ordering, common continuations, a defined response to each word. [ST-B044-012]
- **Does not show:** No quantum probability rule, complexity-class equality or physical reset. Return does not follow from bare symmetric, irreflexive otherness. [ST-B044-013, ST-B044-015]
- **Builds on:** the earlier two replay laws; the earlier sequence XZYZYXYXZ; the adjacent return-from-otherness directory.
- **Links:** 9, 3, 7, 11
- **Open step:** no.
- **Weight:** central. Derives cancellation from persistence alone, gives a complete invariant, and counterexamples separate invariant from return. [ST-B044-014]

### memory-and-records/earlier/joint-record-memory   (2026-12-11; date written in shared-cut/README.md, matches the archive date)
- **Asks:** How small a common quantum memory keeps all even Majorana monomials of bounded size within error ε, and is random discard optimal?
- **Shows:** Random discard is not optimal. The limit 1−R_t(ε) = g(a_t) exists, a_t = 1−(1−ε)^(1/(2t)), g an entropy supremum over states. Its scaled constant C_Q satisfies 1.078066172756 < C_Q ≤ 1.91227328896. For occupation-diagonal decoders the optimum lies between 1.078066172756 and 1.078066172757. [ST-B044-016, ST-B044-018, ST-B044-019]
- **Status:** written proof. Research proofs, no Lean; rational certificate and small matrix checks reported. [ST-B044-020]
- **Takes as supplied:** One fixed Majorana basis in a parity sector, common CPTP encoder and decoder, error on monomials of size at most 2t; Ruskai, Tropp, Carlen-Lieb. [ST-B044-017]
- **Does not show:** The unrestricted numerical optimum; whether coherent output subspaces beat occupation readouts; nothing for linear combinations or growing record order. [ST-B044-019, ST-B044-020]
- **Builds on:** its earlier companion note joint-records.tex (savings 1.07806548, discard refuted), which shared-cut.tex extends with a rate formula and upper bounds.
- **Links:** 9, 8, 10, 15
- **Open step:** no.
- **Weight:** supporting. Exact rate formula and a refuted conjecture, inside a specialised quantum memory problem.

### memory-and-records/earlier/memory-arrow   (2026-12-13; date written in README.md)
- **Asks:** When must an observer's memory keep an earlier distinction, if the register may be updated arbitrarily, including erased?
- **Shows:** A report table alone forces no memory. With identification at a deadline, all prefix distinctions must survive exactly when every two realized prefixes share a possible suffix; minimum states is a chromatic number. 33-row orbit at deadline 16: 2t+1 states after t reports. A register can return to blank reversibly. An optimal memory can lose a distinction it held. [ST-B044-021, ST-B044-023, ST-B044-024]
- **Status:** written proof. General criterion and auxiliary lemmas Lean-checked; applications and counts written. [ST-B044-023]
- **Takes as supplied:** Fixed schedule of tests, known family of starts, exact final identification, no side channel; a deterministic observer with free schedule knowledge. [ST-B044-022, ST-B044-025]
- **Does not show:** No physical time direction and no scientific priority. [ST-B044-025]
- **Builds on:** the earlier refinement argument on accumulated histories; the earlier 33-start orbit and comparison data (orbit.json).
- **Links:** 9, 7, 11, 15
- **Open step:** no.
- **Weight:** central. Exact iff criterion for forced memory, plus a counterexample to monotone refinement. [ST-B044-024]

### memory-and-records/earlier/memory-without-readout   (not stated; no date in the file and none in the reading list)
- **Asks:** What must an exact reusable record retain if no observation is chosen in advance, only the legal substitutions?
- **Shows:** Every nonconstant binary question separates a pair under some context exactly when the pair's image graph is connected. One unary substitution forces full retention exactly when it is a single prime-length cycle. For binary flips every pair needs two flips (d ≥ 4), one (d = 2). Minimum number of flip directions is d+1. [ST-B044-026, ST-B044-029]
- **Status:** written proof. Only the common cut equivalence is Lean-formalized; four- and six-dimensional cases checked by program. [ST-B044-030]
- **Takes as supplied:** Which substitutions are legal and that the record must be correct under them; in the flip part, a binary space with nondegenerate alternating form. [ST-B044-027]
- **Does not show:** No single context wins against all questions; no literature priority claim; composition alone permits trivial records. [ST-B044-027, ST-B044-028, ST-B044-030]
- **Builds on:** ../memory-from-composition/fold.md (the repository flip); an earlier reduction whose left/right ambiguity it corrects.
- **Links:** 9, 7, 3
- **Open step:** no.
- **Weight:** supporting. Short exact criterion with sharp depth and direction counts; substitutions remain an input.

#### Reader of list B044: the line of argument

All six apply one test: a record must keep exactly what some allowed future can still tell apart. memory-arrow gives the deadline form: full memory is forced exactly when every two prefixes share a suffix. memory-without-readout drops the chosen question and asks for every question; retention becomes graph connectivity under legal substitutions. invariant-of-replay asks only which binary differences persist, gets parity modulo equal futures, and shows return is equivalent to those bits separating all futures. direct-record computes the record where the future is "add relationships and pay dimension", and shows that widening the allowed future enlarges what must be kept. cut-recovery prices the test for one signed-graph model. joint-record-memory prices approximate quantum records.

In common: the future, substitutions or deadline is supplied. None of the six derives which continuation actually happens. I saw no citation by name among the six; this common thread is a reading of their statements, not a proved link.

#### Reader of list B044: not read

- direct-record/Phase.lean, the 14 Lean files of invariant-of-replay, memory-arrow/Memory.lean, memory-without-readout/Cuts.lean: not opened; no statement was copied from them.
- One file of direct-record that is an exact copy of a file in computation/commutation-elimination, and nine exact copies in joint-record-memory: skipped as the list directs.
- All data, log and program files, PDFs and HTML pages: excluded by the brief.
- Contract.md in direct-record: linked by the text, not in the reading list.

<!-- reading list B045 -->
### memory-and-records/earlier/minimum-recovery   (2026-12-11 to 2026-12-13; archive timestamps of zips holding identical copies of some of its files; no date in the texts)
- **Asks:** What is the least a record, probe or premise must hold to recover each step from binary otherness (two answers differing) up to physics?
- **Shows:** A target is recoverable exactly when equal records never differ on it. One pair forces a triangle of questions, not a third object. Four rules need a four-value report to compose. Six boundary classifications need four existing predicates, or three recoded bits. Static answers cannot certify that any comparison ran. Probability and geometry need extra premises; countermodels show this. [ST-B045-001, ST-B045-002, ST-B045-004]
- **Status:** kernel-checked by the study's own account. Some lower bounds and smooth geometry are written arguments. [ST-B045-005]
- **Takes as supplied:** A symmetric, zero-diagonal binary comparison with a positive pair; a lifting rule if term readers must obey it; separate calibration, clock and physical identifications further on. [ST-B045-003]
- **Does not show:** No unconditional route to quantum probability or gravity; no universal recovery of the whole corpus; no physical observability of the assumed data. [ST-B045-004, ST-B045-005]
- **Builds on:** forcing/Cohen.lean, one-law, otherness, four-probes, forcing/Lift.lean, local-reversal, focusing, selection, inevitability/critical.md, the v6 and v2 checkouts.
- **Links:** 7, 3, 4, 5, 8, 10, 11, 15
- **Open step:** yes. Static comparisons fix neither that a comparison ran, nor which reports occur together, nor whether traces merge by XOR or OR.
- **Weight:** central. One exact recovery test, reused with sharp counts and explicit countermodels from the first distinction to gravity.

#### Reader of list B045: the line of argument
One test drives everything (perp): recoverable means the record's agreement pairs never split the target. Calculus: XOR alone misses AND; one conditional sign adds it. Recursive-otherness, composition and critical-cover: one edge gives a triangle of questions; four rules need the Klein four-group report; a forced third depends on which comparisons are linked. Presence and lifting: consequences never fix which objects exist or which operation on them is realized. Occurrence and realization: they never fix that anything ran or co-occurred. From-otherness, tie, reverse/BinarySign: signed exchanges follow from cycles of four rules; the Born law (quantum probability rule) equals a supplied tie requirement. Geometry, sufficiency, reverse/Gravity: metric and clock need calibrated records. The falsification folder then attacks the chain with 36 reports: conditional theorems stand, unconditional reconstruction does not. Asymptotic restates P versus NP with sequences of input pairs; it proves no lower bound.

#### Reader of list B045: not read
- 22 text files listed as exact copies of files in zips, per the reading list: top README.md and Sources.md, repo/RESULT.md, entropy/Counting.md, and the text files under balance, counts, focusing, four-probes, frontier, gravity, identity, local-reversal, origin, reciprocity, relation, reverse (README, numbers), selection, visibility, witness.
- The 48 Lean files: none opened. Statements are taken from the prose.
- Logs, data and program files (.log, .json, .py, .sh and others): not opened, apart from the small .txt outputs on the list.

<!-- reading list B046 -->
### memory-and-records/earlier/Obelisk-exchange-memory.zip   (2026-12-12; date written in the text)
- **Asks:** After rounds of the partner exchange, how many backup bits must a decoder with at most L ternary exchanges keep to recover the start exactly?
- **Shows:** 2^p rational starts, 2^q exchanges (q>=2), any positive round count: worst case max(0,p-q) bits. 2^64 starts, ten exchanges: worst case 60 or 61; every set needs at least 54; one changing wire needs exactly 61 on every set. Finite interpolation in m exchanges. [ST-B046-001, ST-B046-004]
- **Status:** written proof. Lean checks only covering and bit counts under assumed capacity and interpolation. [ST-B046-003]
- **Takes as supplied:** The simultaneous round, rational projective ports, the straight-line decoder with skip on equal anchors; program bank, constant precision and label encoding uncharged. [ST-B046-002]
- **Does not show:** Whether ten exchanges need 60 or 61 bits; no full Lean proof, hardware storage or heat, or priority claim. [ST-B046-004, ST-B046-003]
- **Builds on:** forcing/reversibility (Balanced.lean, Record.lean), forcing/recursion projective representation, forcing/execution, forcing/composition; its earlier 53-bit note (evidence/prior/Recovery.md).
- **Links:** 9, 10, 7, 5, 15
- **Open step:** no. The round is supplied; it studies only how to go back.
- **Weight:** central. Exact memory-against-computation law with matching bounds; a non-monotone example rules out a universal arrow from backup cost. [ST-B046-005]

### memory-and-records/earlier/Obelisk-measurement-memory.zip   (2026-12-12; date written in the text)
- **Asks:** If measuring a direction changes its future, what in the record still identifies where it started, even with the clock and report names lost?
- **Shows:** Equality pattern of reports up to clock changes is a complete invariant. Full history fixes every start exactly when 1<g<=P-1 (g gain, P=lcm(Q,2), Q bins); P-1<g<=P leaves two; otherwise a continuum. Three counts identify all 72 preparations; 30 consecutive reports necessary and sufficient for eight starts. [ST-B046-006, ST-B046-007]
- **Status:** written proof. Parts Lean-checked (eight starts, triple count), parts finite enumeration; separate Bell-state example. [ST-B046-006]
- **Takes as supplied:** A cell-dependent write on the exact hidden offset, which the recorded bins do not give; eight chosen starts; uncharged program bank. [ST-B046-008]
- **Does not show:** No gravitational interaction, no claim nature implements the write, no noise; three counts chosen by search on this family. [ST-B046-009]
- **Builds on:** December 12 persistent-memory study (the eight-start construction); its own Backup, Persistent, Precision Lean files; Witsenhausen zero-error side information.
- **Links:** 9, 7, 8, 11, 15
- **Open step:** yes. The write and the number of rounds between readings are imposed from outside, and a different choice of write changes what the record can recover.
- **Weight:** central. Sharp exact-recovery window and a complete invariant; the scalar triple count fails under tag changes (10,350 of 40,320 permutations work). [ST-B046-010]

### memory-and-records/earlier/Obelisk-minimum-recovery.zip   (2026-12-11; archive date)
- **Asks:** How much of Obelisk must be kept to recover the rest?
- **Shows:** Two endpoint comparisons of XZXZ and ZXZX detect exactly the eight signed words acting faithfully. Of the six boundary classifications, four (apex, exterior site, closed region, cell) recover all six, costing 19 existing theorems; three cannot. Inlining 362 statements needs 0 extra helper theorems. [ST-B046-012, ST-B046-011]
- **Status:** kernel-checked by the study's own account (orbit theorem, decoder); minimality of the two queries is on paper; carries a correction. [ST-B046-013]
- **Takes as supplied:** The two involution laws for the orbit test; chart, positivity, complex coefficients and composition each have their own hypotheses. [ST-B046-014]
- **Does not show:** The orbit test fails on the four named distinctions themselves; inlining counts give no minimum for recovering the mathematics; orbit-to-chart step not in Lean. [ST-B046-013, ST-B046-015, ST-B046-014]
- **Builds on:** obelisk-v6 (THEORY.md, FormBoundary, Word.mul, Lemmas 0-11), axiom-backend extraction, recursive otherness.
- **Links:** 4, 7, 5, 6, 14
- **Open step:** no. A recovery and dependency count; no motion or actor.
- **Weight:** supporting. Clean iff criterion and counterexample (swaps on names commute, order two); theorem counts depend on the saved proof graph. [ST-B046-015]

### memory-and-records/earlier/Obelisk-pair-memory.zip   (2026-12-12; date written in the text)
- **Asks:** How much memory must two separated stations hold to reproduce the answers about a hidden offset between two charge profiles?
- **Shows:** Unequal questions alone look the same for every offset; one one-sided exchange separates all 4^n. Local dimension D: log2 D>=n, log2 D+E>=2n (E entanglement of formation). Consistency on compatible pairs forces 4^n for n>=2. Two cells, dimension four: error at least 1/15. [ST-B046-016, ST-B046-017]
- **Status:** written proof. Some algebra Lean-checked; finite matrix checks. An earlier version of the pair-memory folder. [ST-B046-016]
- **Takes as supplied:** The one-sided relabeling as a new control, the response table to simulate, local quantum mechanics. [ST-B046-018]
- **Does not show:** Whether nature realizes the one-sided permutation, whether the profile persists, or available memory; no hardware, no priority. [ST-B046-019]
- **Builds on:** shared-probe (Origin.lean), recursive otherness, obelisk-v6 charge cell; Paulsen et al., Bennett and Wiesner.
- **Links:** 9, 4, 8, 15
- **Open step:** yes. The one-sided exchange that exposes the relation must be performed by someone; the study only assumes it can be.
- **Weight:** superseded. The folder pair-memory has the same theorems, named, plus the menu classification and pooling note.

### memory-and-records/earlier/Obelisk-Self-Reference.zip   (2026-12-13; archive date)
- **Asks:** not stated in the one unique file; it is a check transcript (its write-up is a copy filed under another unit).
- **Shows:** Lean reports axiom propext for rewire, no_first, no_pair. Finite checks: 15 live outputs, 8 ordered or 4 unordered live decompositions each; 144 nine-cycles x 63 nonzero states; permutation (7,8,6,0,1,2,3,4,5) gives all 63 nonzero states period 9. [ST-B046-020, ST-B046-021, ST-B046-022]
- **Status:** finite check by a program, reported. A log with Lean axiom lines. [ST-B046-021]
- **Takes as supplied:** not stated in this file. [ST-B046-020]
- **Does not show:** not stated in this file; no interpretation is given. [ST-B046-020]
- **Builds on:** memory-and-records/Obelisk-Self-Reference (duplicate files, not reread).
- **Links:** 4, 11, 3
- **Open step:** no. The log says nothing about what happens next.
- **Weight:** routine. A replay transcript; the mathematics is judged in the unit that holds the write-up.

### memory-and-records/earlier/pair-memory   (2026-12-12; date written in the text)
- **Asks:** The same two-station memory question, plus: which selections of the 15 compatible triples force how many qubits, and what pooling loses.
- **Shows:** Of 32,768 two-cell menus 28,626 need dimension 4, six (Petersen sets) need 8, 4,136 need 16. Six lines in a grid force 16; five never do. Pooled readings with k of q+1 settings (q=2^n) leave ambiguity 1/k; all q+1 give zero. Entanglement budget log2 D+E>=2n. [ST-B046-023, ST-B046-024]
- **Status:** written proof with finite certificates; classification not fully formalized in Lean. [ST-B046-026]
- **Takes as supplied:** The offset-calibrated response table, fixed detectors, no communication, local quantum mechanics. [ST-B046-025]
- **Does not show:** No full Lean proof, hardware or priority; pooling bound only for the fixed setting partition; dimension bounds are common budgets for both stations. [ST-B046-026]
- **Builds on:** Obelisk-pair-memory.zip (earlier version), shared-probe (Charge, Rate, Selection), minimum-recovery, two-qubit contextuality literature.
- **Links:** 9, 8, 7, 4, 15
- **Open step:** yes. The relative exchange and the choice of questions come from outside; the study leaves open whether anything realizes them.
- **Weight:** central. Exact classification with no dimensions 5-7 or 9-15, and a sharp limit on recovery from pooled data. [ST-B046-027]

### memory-and-records/earlier/persistence-from-otherness   (not stated; no date in the text, no archive or session date)
- **Asks:** Does bare otherness (a symmetric relation, false on the diagonal) force distinctions to persist in a question-and-answer machine?
- **Shows:** No. Nine change records force at least four states; exactly four is unique and preserves every observable future; any machine erasing one needs at least five. For any finite depth a resetting machine fits all native trials. One name-symmetric 110 observation on XZYX forces three names. [ST-B046-028, ST-B046-029]
- **Status:** kernel-checked by the study's own account. Lean modules, standard axioms; finite checks in Python. [ST-B046-028]
- **Takes as supplied:** Deterministic instrument, one start state, the nine native records; choosing the smallest realization is an added modeling choice. [ST-B046-030]
- **Does not show:** No quantum probability law, no physical measurement; no finite battery certifies persistence with unrestricted hidden memory. [ST-B046-031, ST-B046-032]
- **Builds on:** its input folder (Cut, Factor, Local, Persistence, Record, Return, Terms, Triangle) from earlier packages; the native Obelisk rule.
- **Links:** 9, 3, 7, 11, 4
- **Open step:** yes. Which question is asked next is chosen by the experimenter, and the update is only forced once the smallest realization is chosen.
- **Weight:** central. Lower bounds with no persistence assumed, plus counterexamples showing otherness alone permits erasure. [ST-B046-028]

#### Reader of list B046: the line of argument

Persistence-from-otherness comes logically first: otherness alone does not force memory to last; persistence appears only after choosing the smallest realization or assuming name symmetry. Minimum-recovery asks which few facts recover the signed words and boundary classes. The other studies then price memory once dynamics are supplied. Exchange-memory trades backup bits against decoder exchanges after the partner round. Measurement-memory asks which record survives a changed state and a lost clock. Pair-memory (zip, then the named folder) prices a relation between two separated stations, with and without reuse. Across them one test recurs: the record suffices exactly when equal records never need different answers. In each, the operation that changes the state or asks the question is put in from outside. Self-reference here is only a check log.

#### Reader of list B046: not read

- Lean files of all studies: not opened; statements were taken from the texts.
- Data, log and program files other than the listed ones: not opened.
- Exact copies listed in the reading list (one in exchange-memory, three in Self-Reference): not reread.
- pair-memory folder Audit.md, Quantum.md, Routes.md: read in the zip version, then checked by diff; differences are headings and paragraph placement.

<!-- reading list B047 -->
### memory-and-records/earlier/persistent-memory   (2026-12-12; date written in README)
- **Asks:** One label is saved before the recovery time is known. What distinctions must it keep so the start can be recovered at any possible time?
- **Shows:** Under x -> -3x and budgets 1..L, any r selected times cost exactly r bits. With nine bins per wire, eight starts need one bit per time, three across seven. With readouts shared by at most two starts, worst-case labels are min{2 ceil(h/2), 2 lcm(Q,2)}. One start per word, L>=2: h - log2 h + O_L(1) bits. Zero exchanges: one partition serves H iff it serves gcd H. [ST-B047-001, ST-B047-004, ST-B047-005]
- **Status:** written proof. Lean covers some lemmas and instances; finite replays reported. [ST-B047-001]
- **Takes as supplied:** The exchange dynamics, the known start at encoding, the time revealed to the decoder, exact real constants; program bank, constants, encoding and clock are free. [ST-B047-002]
- **Does not show:** No physical storage, heat law, gravity equation or theory of everything. 992-start example: minimum between 17 and 31 labels, open. No literature priority search. [ST-B047-003]
- **Builds on:** `exchange-memory` (interpolation, Generic.md, Chain.md, one_gate.py, Audit.md), v6 `Balanced.lean`, `Backup.lean`; cited outside theorems: cyclotomic degree, Brooks.
- **Links:** 9, 7, 10, 8, 4, 5
- **Open step:** yes. It prices not knowing which later time will be asked (the label is fixed first), but the time comes from outside: nothing says who chooses it.
- **Weight:** central. Exact costs for memory over later questions, matching bounds, counterexamples, few supplied operations.

### memory-and-records/ent-orth-cost   (not stated; text cites December 17 and 18 work, so on or after 2026-12-18)
- **Asks:** What must be retained so the next comparison can be answered, and how does that relate to the number of paid products (AND steps)?
- **Shows:** For a binary rule g = c+ux+vy+kxy on two-bit rows, parity e obeys e(g(r,s)) = u e(r) + v e(s) + k(r0 s0 + r1 s1). k=1 forces four retained states, k=0 leaves two; the same k is the crossing (product) cost. Subset incidence with flips and reset: D=2,3,4 needs 16, 64, 256 states. [ST-B047-006, ST-B047-007]
- **Status:** finite check by a program, reported. Its own synthesis of earlier Lean results; partial isolated recheck. [ST-B047-006, ST-B047-010]
- **Takes as supplied:** The actions, records and binary table; the recovery target as a separate input; free XOR and constants; the reset operation, uncharged. [ST-B047-008]
- **Does not show:** Neither P against NP premise follows. The all-width equality was not recompiled. The crossing lower bound is at most the input dimension. [ST-B047-009, ST-B047-010]
- **Builds on:** blueprint-01a288cc/cost.md, minimum-recovery, shared-probe, axiom-return-1220, frontier-01a290db, fundamental-9d56c052, obelisk-v8, obelisk-core, multi-cut-complexity joint54, pnp-cycle3/5/7, obelisk-v7 PanelCost.
- **Links:** 10, 9, 7, 3, 14
- **Open step:** no.
- **Weight:** supporting. Joins retained memory and product cost through one bit k; the deeper bounds come from earlier files.

#### Reader of list B047: the line of argument

Both studies apply the same test: a record must fix the answer to every question that may still be asked. persistent-memory varies the question by recovery time. A label is a graph colouring or a cover by success sets; limits on the decoder (at most L exchanges) or on the readout (Q bins) make the separate one-bit needs add up. Its inner dependencies are: the exchange model (Cube), then a bound on exceptions (Capacity, or the degree bound in ManyGates), then the price of timing (Timing). Precision and Resolution replace the decoder limit by rounding and use matchings. Controls shows where no price arises (enough gates, gcd of times).

ent-orth-cost varies the question by partner and action. One bit k of a binary rule decides both how much must be kept and whether a product must be paid. It then quotes earlier Cycle 5 bounds tying cost plus readings to dimension. It does not cite persistent-memory. Together they suggest (my join, not a claim of either) that retained state depends on which later operations are allowed, and that price limits change it.

#### Reader of list B047: not read

- persistent-memory: data, log, program, figure and Lean files (including Persistent.lean, Precision.lean, Backup.lean, Index.html, bounds.py, check.py): not on the reading list; the brief says not to open them.
- ent-orth-cost: Slice.lean (no theorem statement needed beyond the README's account).
- Linked studies outside the two folders: not on the list.

<!-- reading list B048 -->
## Cards for batch B048 (family memory-and-records)

### memory-and-records/ent-orth-history-plan   (2026-12-19; date written in the text, the fork's own date; the older exchanges inside it are dated 2026-12-04 to 2026-12-18)
- **Asks:** How did the orthogonality, entropy, bit-recovery and circuit-cost ideas develop from December on, and which links between them hold?
- **Shows:** The ENT ORTH fork and an earlier four-state experiment lose the same one bit; one reference reply repairs it. [ST-B048-001] Cycle 17's numbers reproduced (largest enumerated middle rank 6, smallest target rank 16), but the step that puts any circuit into that enumeration is open. [ST-B048-002] The bound 9 ≤ J₁(HC₄) ≤ 14 is unchanged; the study finds no step to 10. The fork's 7032 reply re-derives the signed law and the cone from answer tables.
- **Status:** survey, no result of its own. A history and link audit; derivations come from the folders it cites, and its own rechecks are reported as finite checks. [ST-B048-003]
- **Takes as supplied:** The recorded sessions and cited folders as the record; for the cone, cancellation, reuse of answers and the full pairwise comparison, including each reply with itself. [ST-B048-004]
- **Does not show:** That the circuit enumeration covers every circuit. It is a broad screen, not a full reading. A rank-six folding step was withdrawn after a counterexample. [ST-B048-002] [ST-B048-005]
- **Builds on:** pnp-cycle17, pnp-cycle18, axiom-return-1220, observatory-20261219, minimum-recovery, frontier-01a290db, the December 11 sessions.
- **Links:** 7, 3, 5, 15, 10
- **Open step:** yes. The fork ends by saying the permissions that govern recursive comparison still have to be derived; it does not say which interaction occurs next. [ST-B048-004]
- **Weight:** supporting. It joins the record test to the circuit program and the cone; the new exact mathematics sits in studies it points to.

### memory-and-records/exchange-visibility   (not stated; no date in the two files, no archive date in the list, so not stated)
- **Asks:** Can the exchange law force a protected anchor to stay put, and must two programs sharing one handoff register produce a nonzero response?
- **Shows:** The exchange law can force perfect transmission through chosen anchors but leaves the order of the two programs free. [ST-B048-006] A fixed order can still give zero area. [ST-B048-007] If two exchange operations must stay recoverable after up to t unknown register substitutions, changing the shared anchor needs a change spanning at least 2t+1 registers; for one error the exact threshold is three. [ST-B048-009] Two calls to the unknown operation suffice; one cannot.
- **Status:** written proof, with kernel-checked parts by the study's own account. Lean 4.36.0 checks 27 results in the first file and 50 theorems in the second. [ST-B048-006] [ST-B048-009]
- **Takes as supplied:** The guarded exchange axiom, a frame of three ports, and the harmonic projective line over the reals or rationals as one allowed model. [ST-B048-008]
- **Does not show:** A mandated network, a fault model, a matter source, a spacetime metric or a law coupling source to curvature. Gravitational backreaction does not follow. [ST-B048-010]
- **Builds on:** The guarded port axiom (PortAxiom.lean), Obelisk.recovery_iff_constant_on_fibres, earlier orientation, coherence, mixed-response and verdict studies.
- **Links:** 9, 11, 7, 15
- **Open step:** yes. The exchange axiom does not say which exchanges run or whether a sign is copied, reversed or ignored; mutual dependence alone lets the anchor move only by a large enough batch. [ST-B048-006] [ST-B048-009]
- **Weight:** supporting. Exact thresholds and a clean negative on order, but they add limits to a model more than a new base.

### memory-and-records/memory-from-composition 2   (not stated; no date in the three files read)
- **Asks:** What must a record keep when equal copies can be substituted under the same one-copy extension, before either neighbour is supplied?
- **Shows:** If equal records can be substituted, the first three records (readings of two and four copies) must all differ, so a binary reading hides at least one distinction. [ST-B048-011] The Nine Records result gives an injection of nine indices into the records, with no finiteness assumed. [ST-B048-012] Seventeen named theorems are listed; this folder's text gives only their names. [ST-B048-013]
- **Status:** kernel-checked by the study's own account for the copy and nine-record results; the ordered-pair, graph and symplectic parts are written proofs only. [ST-B048-013]
- **Takes as supplied:** The one-copy extension rule, the single-mark readout, binary join and cyclic symmetry on distinct triples. The method is classical syntactic semigroup theory. [ST-B048-015]
- **Does not show:** Publication priority; also not a full Lean version of the ordered-pair and coloring arguments. Finite checks cover only 2,556 count pairs through 72. [ST-B048-013] [ST-B048-014]
- **Builds on:** shared-probe, minimality-from-otherness, order-rank, Obelisk-Memory-from-Composition-v2 (six copies not read again).
- **Links:** 9, 7
- **Open step:** no.
- **Weight:** supporting. A sharp lower bound on retained distinctions, but this copy gives mostly names and checks; proofs sit in files not read here.

### memory-and-records/memory-invariant   (2026-12-12; date written in the text)
- **Asks:** How small can the memory be if every requested combination of questions must give the same answers, and what decides the cost?
- **Shows:** If both stations fit below dimension 2q, each has a q-dimensional block that works at every offset, so no common dimension strictly between 2ⁿ and 2ⁿ⁺¹ is optimal. [ST-B048-016] The minimum equals 2 to the power cell count plus the largest neighbour shortage; a six-cell path costs 64 per station, the same five links as a star cost 1,024. Fewer directions can cost more memory when they lose their anticommuting partners. [ST-B048-017]
- **Status:** written proof, finite check by a program, reported. Lean checks the finite arithmetic steps only; graph census of 33,866 graphs. [ST-B048-020]
- **Takes as supplied:** A specified test: fixed binary detectors, no messages, no free shared randomness, every retained resource counted, and a rule that turns the graph into a menu. [ST-B048-018]
- **Does not show:** Whether a menu with κ ≥ n+2 can be implemented below 2^κ by general devices. It claims no universal physical cost. [ST-B048-019]
- **Builds on:** The earlier two-cell experiment (earlier/Menus.md; eight copies of pair-memory not read again), recovery_iff_constant_on_fibres, Pauli binary symplectic arguments.
- **Links:** 9, 7, 10
- **Open step:** no.
- **Weight:** central. Exact dichotomy and closed formula for retained memory, with a counterexample that fewer demands can cost more.

#### Reader of list B048: the line of argument

Record, loss, repair, memory. All four studies use the one test: a record fixes an answer exactly when equal records never go with different answers. The history audit shows that the same lost bit, and its repair by one reference reply, appears in the fork and in an earlier four-state experiment. The exchange-visibility files ask what a repair can protect over time. A shared anchor can be held through any chain of repairable steps, but it can move by a large enough batch (2t+1 registers), and the exchange law leaves the order of programs free. The memory studies fix the cost of what must be kept. In memory-from-composition, equal copies force at least one hidden distinction. In memory-invariant, the common dimension is either 2ⁿ or at least 2ⁿ⁺¹, and a graph rule gives the exact value. Together they join the record test (7) to the memory question (9) and, through paid steps, to cost (10). What they do not do is say which interaction occurs, who acts, or why a clock or gravity follows; each study states that limit itself.

#### Reader of list B048: not read

- memory-and-records/ent-orth-history-plan/evidence/*.tsv, .log, .py, .sh files: data, logs and programs; the reading list excluded them.
- memory-and-records/memory-from-composition 2: six text files that are exact copies of files in Obelisk-Memory-from-Composition-v2; the list said not to read them again. The reader Index.html holding the 17 theorem statements is not in my list, so those statements are not read here.
- memory-and-records/memory-invariant/Bounds.lean: Lean file; not needed to copy a theorem statement. The 38 data and program files and eight copies of pair-memory text were not read.
- exchange-visibility: Live.lean, Anchor.lean, Roles.lean, Signal.lean, Sensors.lean, .json, .log and Python files: not opened.

<!-- reading list B049 -->
### memory-and-records/minimum-recovery   (not stated; no study date, though it links a review dated 2026-12-17)
- **Asks:** What can feedback and adaptive questioning replace when noisy reads of hidden bits are used to recover a record?
- **Shows:** Two noisy bits: the parity x⊕y never lowers optimal risk, at any horizon. Rows (r,s,t,r⊕s): fourth question ties through five reads, then gains p(1−2p)(1−p)^4 at six. Fresh distinct-address windows: adaptive risk equals uniform-count risk. 48 tables: 192 column pairs, 54 essential, 138 removable. [ST-B049-001, ST-B049-004]
- **Status:** written proof. Lean checks local cases and induction; minimax and simulation arguments written; censuses computed. [ST-B049-001]
- **Takes as supplied:** Known flip probability 0<p<1/2, unit cost per read, full-state loss, finite tables, the observer model, fresh independent windows. [ST-B049-002, ST-B049-005]
- **Does not show:** Which experiment nature implements; rereads are not covered by the simulator equality; the repeated-read coefficient is not in closed form. [ST-B049-005]
- **Builds on:** Obelisk.recovery_iff_constant_on_fibres; repair-lattice (Detector table, archive); SESSION-JOINS-2026-12-17; lifting/WINDOW-THRESHOLD, WINDOW-LIMIT, DISK-EXPONENT.
- **Links:** 7, 8, 9, 10
- **Open step:** yes. It gives the observer's next question (take two leading hypotheses, ask a coordinate on which they differ), with no claim about what nature does.
- **Weight:** central. Exact all-horizon redundancy, plus an exact counterexample showing that redundancy fails to compose.

### memory-and-records/nist-recovery   (2026-12-18; date written in the reports)
- **Asks:** On finite NIST data, which distinctions must be kept to answer later questions, and does Obelisk's geometry or engine beat matched classical methods?
- **Shows:** A block record serves every append exactly when it determines Dz (D: Hamming distances between candidates' answer words); minimum rank D rational coordinates, repair rank([R;D])−rank(R). Cone policy is plain balancing. Conditional final reads beat fixed ones. Matched classical controls reproduce the native scores; no native advantage established. [ST-B049-006, ST-B049-007, ST-B049-008]
- **Status:** written proof. Core dimension arguments written; Lean checks general lemmas; counts, timings, data are program runs. [ST-B049-007]
- **Takes as supplied:** Published finite supports, chosen targets and question menus, synthetic one-unit transfers, a scoring oracle, additive records, two-question deployment. [ST-B049-009]
- **Does not show:** No native CPU or memory advantage, quantum claim or generalization beyond the task law; no optimality over all encodings. Finding rows and learning targets still cost. [ST-B049-009]
- **Builds on:** Obelisk recovery and guarded continuation (v7); local core_krylov; earlier session-review, minimum-recovery, q32, repair-lattice and boundary studies; Route 14.
- **Links:** 9, 7, 8, 10, 11, 14
- **Open step:** yes. It asks whether the retained record can select and obtain its own next observation before the source disappears; later parts choose one conditional read using a supplied controller.
- **Weight:** central. Exact rank criterion for memory under all appends, counterexamples to fixed reads and collision counting, and a self-correction. [ST-B049-010]

### memory-and-records/Obelisk-Compulsory-Memory   (not stated)
- **Asks:** Must a two-way encounter leave a detectable distinction, or can it be undone without trace?
- **Shows:** Binary model, comparison symmetry across preparations: encountered output pairs never equal clean legal pairs. Either fusion, L(x,y)=u(x+y)=L(y,x), or every local output is nonclean. Counterexample: a reversible two-way pulse E has E²=I, so two applications leave no record. [ST-B049-011, ST-B049-013]
- **Status:** kernel-checked by the study's own account. Encounter.lean checks classification and echo; readout and route applications written. [ST-B049-011]
- **Takes as supplied:** Binary vector space with nondegenerate alternating comparison, injective clean states, neutral u(0), same two-input rule, comparison symmetry across clean and encountered preparations. [ST-B049-012]
- **Does not show:** It does not derive the interaction law, the operational cut or irreversible history from bare charge and otherness. [ST-B049-014]
- **Builds on:** interaction-without-agreement (two-input criterion); internal-history; four modules copied from the identity study.
- **Links:** 5, 9, 4, 3, 11
- **Open step:** yes. A qualifying encounter must end in fusion or local records at its cut, but a second application can remove them; which encounter occurs is not derived.
- **Weight:** central. Classifies all qualifying encounters from symmetry, and shows by exact counterexample that records need not persist.

#### Reader of list B049: the line of argument
All three use one test: a record answers a question exactly when equal records never go with different answers. Compulsory memory asks when an encounter itself makes a distinction: at its output, yes, under a supplied symmetry; permanently, no (E²=I). Minimum recovery asks which reads are redundant. Parity of two noisy bits is redundant at every horizon, yet the same kind of redundant column matters at six reads once a third bit competes for budget. So redundancy depends on the whole decision, not the pair. nist-recovery carries this to data: what must be kept is fixed by the later questions and appends (rank D), shared tables change what one record must hold, and the best next read can depend on the record. Its engine and cone rules are repeatedly matched by classical controls.

#### Reader of list B049: not read
- Lean files (all three studies), logs, data, programs: not opened; theorem status is taken from the reports.
- The exact copies listed in the reading list (4 in minimum-recovery, 5 in nist-recovery): skipped as instructed.

<!-- reading list B050 -->
### memory-and-records/Obelisk-Copying.zip   (2026-12-12; archive date)
- **Asks:** What does each bridge from otherness to the signed exchange cost, and when can repeated copies be cancelled?
- **Shows:** Least rules are exactly H and -H, given two distinctions. Uniform internal copying vanishes exactly the differences some repetition vanishes. The sharp internal copy count is N(k)=k for k odd or divisible by 8, else 2k. [ST-B050-001, ST-B050-002, ST-B050-003]
- **Status:** kernel-checked by the study's own account. Clean Lean replays reported; physical reading conditional. [ST-B050-002]
- **Takes as supplied:** The signed record construction, commutative addition with reversal as inverse, the exchange law, additive maps with slot symmetries, and visibility inequalities. [ST-B050-004]
- **Does not show:** That otherness alone forces the record construction, the exchange or a measurement's meaning. Exchanges alone leave an obstruction of exact order 2m. [ST-B050-004, ST-B050-005]
- **Builds on:** consequences/Quarter.lean, reduction/ (Count.lean, IncidenceH.lean, Key.lean), axiom/, Obelisk v6. The copy/ folder's text duplicates computation studies.
- **Links:** 4, 3, 7, 9, 15
- **Open step:** no.
- **Weight:** central. Exact minimum theorem, plus a sharp answer to the cancellation question that the bridges note left open.

### memory-and-records/Obelisk-Grouping.zip   (2026-12-12; date in the text)
- **Asks:** After two pieces are compared separately, can the two replies replace the pieces when comparing the whole?
- **Shows:** A three-block silence test is necessary and sufficient for a recoding with one combination law; the minimal code is a unique abelian group. Two-block tests fail. In the signed model, five silent pairs fix the integer matrix H up to orientation. [ST-B050-006, ST-B050-007, ST-B050-009]
- **Status:** kernel-checked by the study's own account. Optimality of linear conditions and axiom scope are written arguments. [ST-B050-007]
- **Takes as supplied:** Reversible input blocks, a silent label, silent self and empty comparisons, a reference producing every label; for the table, detection and signed records. [ST-B050-008]
- **Does not show:** That the port axiom forces aggregation: a reading with the same atoms and signs gives different totals. Probabilities remain an extra step. [ST-B050-010]
- **Builds on:** axiom/Axiom.lean, consequences/Quarter.lean, reduction/Copies.lean and Count.lean, Obelisk v6.
- **Links:** 7, 4, 9, 6
- **Open step:** no.
- **Weight:** central. Exact if-and-only-if from silence alone, with sharpness and a counterexample against the unrestricted inference.

### memory-and-records/Obelisk-Internal-History   (date not stated)
- **Asks:** When must an internal observer distinguish C from AB?
- **Shows:** Given name symmetry and reversibility, AB differs from C exactly when some same-endpoint histories are distinguishable. One comparison bit (8 states) is a minimal detector. A symmetric, order-sensitive operation group needs at least 16 elements, attained by marked lifts in Q8 x C2. [ST-B050-011, ST-B050-012]
- **Status:** written proof. Lean covers the core equivalence and detector; minimality and group bound are written. [ST-B050-015]
- **Takes as supplied:** The four-position binary model, an installed direct C, permutation symmetry of all experiments, reversibility of histories. [ST-B050-012, ST-B050-013]
- **Does not show:** That C or the symmetry follow from otherness. Translations alone give AB=C everywhere, so charge and otherness cannot force persistence. No gravitational inference. [ST-B050-013, ST-B050-014]
- **Builds on:** obelisk-v7 convergence study, charge-observer study.
- **Links:** 9, 7, 11, 4
- **Open step:** no.
- **Weight:** central. Exact equivalence, a countermodel and sharp state and group bounds.

### memory-and-records/Obelisk-Memory-from-Composition-v2   (date not stated)
- **Asks:** What must a reusable block retain beyond its current answer?
- **Shows:** Memory is forced exactly where equal readouts fail to compose (minimum 3 records). Q(2) differing from Q(4) forces 3. Single difference: min{p+1, least non-divisor of d}. Failed reassociation needs extra state; symmetric three-mark table needs 5, 9 or 18 records by contract. [ST-B050-016, ST-B050-018]
- **Status:** written proof. Lean covers congruence, copy and nine-record bounds; ordered-pair and graph bounds are paper. v3 corrects core.md. [ST-B050-020]
- **Takes as supplied:** The witnessed difference and the availability of composition or substitution; for symmetry results, renaming invariance. [ST-B050-017]
- **Does not show:** Any physical carrier, energy cost or mechanism. No equivariant mark answer exists for unordered distinct triples, whatever the memory. [ST-B050-019]
- **Builds on:** shared-probe/input comparison algebra, Linial graph colouring, syntactic semigroups, order-rank project.
- **Links:** 9, 7, 3, 11
- **Open step:** no.
- **Weight:** central. Derives memory from one failed congruence, with exact minima. The contextual-quotient definition here is corrected in v3.

### memory-and-records/Obelisk-Memory-from-Composition-v3   (date not stated)
- **Asks:** Same as v2's core: when is the current readout not a sufficient reusable summary?
- **Shows:** Only core.md differs from v2. The contextual equivalence now also requires equal current observation: o(x)=o(y), and for words "the empty context and every finite right-context word". v2 omitted this. [ST-B050-021]
- **Status:** taken back or corrected. A correction of the Contextual Quotient definition; other theorems unchanged. [ST-B050-021]
- **Takes as supplied:** The initial distinction and composition. [ST-B050-022]
- **Does not show:** Where the distinction or composition come from. [ST-B050-022]
- **Builds on:** Memory-from-Composition-v2 (nine other files are exact copies).
- **Links:** 9, 7
- **Open step:** no.
- **Weight:** supporting. Fixes a definition that would otherwise not preserve the readout.

### memory-and-records/Obelisk-Neutral-Records   (date not stated)
- **Asks:** What record of charge routes survives neutral fusion, and what can a geometric response see?
- **Shows:** n pairs under one global flip give 2^(n-1) classes. Order-two readers force memory dimension at least 2^n. Under contact premises, equal-energy gains are universal iff two 00 entries agree. The split J=L+R-B is blind to every route coherence. [ST-B050-023, ST-B050-025]
- **Status:** written proof. Lean checks factorization, one-pair matrices, contact algebra; quantum bounds are paper proofs. [ST-B050-026]
- **Takes as supplied:** Orthogonal charge states, neutral superpositions, regular contact joins, two removable banks, probability-weighted mean on mixtures. [ST-B050-024]
- **Does not show:** No experiment or global spacetime; the assumptions do not follow from positivity or otherness. Without the mixture premise an extra gain survives. [ST-B050-024, ST-B050-026]
- **Builds on:** gravity-fusion (Fusion.lean, Sparse.lean, Neutral.lean), Braunstein-Pati, Mars-Senovilla.
- **Links:** 15, 7, 9, 5
- **Open step:** no.
- **Weight:** supporting. Exact memory bounds, but the physics rests on many supplied premises.

### memory-and-records/Obelisk-Question-Histories.zip   (2026-12-13; archive date)
- **Asks:** If histories are open questions identified by all answers, what continuations and returns survive?
- **Shows:** Two copies cancel. When B(a,v)=1 every target is reachable, so one profile. No acceptance rule gives nine returning classes. Nine-step return needs six linear registers (four bits with arbitrary logic). Keeping both answers needs 144 states. [ST-B050-027, ST-B050-028, ST-B050-030]
- **Status:** negative result. Lean checks cancellation and reach; quotient, minimality and 144-state arguments are written. [ST-B050-027]
- **Takes as supplied:** Recursive disagreement as the only composition; for the simulation, registers, seed, letter actions and acceptance. [ST-B050-029]
- **Does not show:** That the nine-step return comes from charge and otherness: the register machine is only an existence result. [ST-B050-029]
- **Builds on:** recursive-otherness/Terms.lean, frontier/Recover.lean, continuation/Continuation.tex.
- **Links:** 9, 3, 7, 11
- **Open step:** yes: the reachability rule excludes no continuation, so it does not determine what happens next.
- **Weight:** central. Shows by exact argument that quotienting by answers destroys the signed count and the reach test.

### memory-and-records/Obelisk-Self-Reference   (date not stated)
- **Asks:** Can the completed comparison algebra recover which objects were original?
- **Shows:** No. Only span of named profiles is fixed. Individually recoverable, two-colorable originals survive deleting any edge's endpoints, so n at least r+2; at r+1 an odd cycle is forced. A six-cycle shows symmetry alone forces no odd cycle. [ST-B050-031, ST-B050-033, ST-B050-034]
- **Status:** written proof. Algebra, deletion theorem and six-cycle in Lean; rank inequalities and cycle family written. [ST-B050-031]
- **Takes as supplied:** Symmetric zero-diagonal comparison, open-question completion, identifying equal profiles; minimality and recovery as conditions. [ST-B050-032]
- **Does not show:** The original set, any law requiring minimal size or recovery, time ordering or physical selection. [ST-B050-032]
- **Builds on:** recursive-otherness/Terms.lean, identity/Identity.lean; two other files here copy other studies.
- **Links:** 3, 5, 9
- **Open step:** no.
- **Weight:** supporting. A clean impossibility and a sharp odd-cycle threshold, conditional on individual recovery.

### memory-and-records/Obelisk-Transfer.zip   (2026-12-12; date in the text)
- **Asks:** When does silence of pieces decide silence of wholes, and what program computes the count?
- **Shows:** Equal separate replies can give wholes 1 and T^4. Under coverage, transfer equals each probe commuting with its conjugates. A two-register chain yields H; a letter needs 5 symbols; tests of at most 4 cells force the table; fixed circuits fail. [ST-B050-035, ST-B050-038, ST-B050-039]
- **Status:** kernel-checked by the study's own account. Lean for general claims; finite checks separate. [ST-B050-038]
- **Takes as supplied:** A candidate exchange sentence on a ternary table, three ports, commutator as observation, reference coverage, four chosen instructions. [ST-B050-036]
- **Does not show:** That charge and otherness select the silence tests; no probability meaning. Weights stay free beyond the zero set. [ST-B050-037]
- **Builds on:** axiom/Axiom.lean and One.lean, grouping/CountFromContrast.lean, Grouping note.
- **Links:** 4, 7, 10, 11, 9
- **Open step:** no.
- **Weight:** central. Counterexample, exact criterion, and rigidity of the five-symbol table from silence alone.

### memory-and-records/Obelisk-Visibility   (date not stated)
- **Asks:** Can comparisons alone tell which question profiles are actually represented by objects?
- **Shows:** No: any selection of added objects leaves all old answers identical. On a 64-row table, subset-of-probes counts determine presence exactly from size 3. Positive-witness tests on original probes and XOR pooling both fail. [ST-B050-040, ST-B050-041, ST-B050-043]
- **Status:** kernel-checked by the study's own account. Lean plus finite audit; minimality and inversion are written. [ST-B050-040]
- **Takes as supplied:** Finite names, symmetric zero-diagonal comparison; counting and access to the supplied domain are extra operations. [ST-B050-042]
- **Does not show:** That bare otherness yields actuality or counts; claims of physical existence are outside. Lower bound 3 is for this table. [ST-B050-042]
- **Builds on:** recursive-otherness/Terms.lean, presence/Dual.lean, Presence.lean, Example.lean.
- **Links:** 7, 9, 3, 15
- **Open step:** no.
- **Weight:** central. Proves an exact limit on what comparisons see and the least extra access that repairs it.

### memory-and-records/reciprocal-records   (2026-12-16; date in the text)
- **Asks:** Can an encounter alone force each participant's local state to record the other?
- **Shows:** In dimension 2 and even dimensions at least 6, three conditions force each local state to fix the whole ordered input pair. In dimension 4 the exact minimum is 30 states for 120 inputs. A reversible rule also satisfies recording. [ST-B050-044, ST-B050-046]
- **Status:** written proof. Dimension-4 lower bound is exhaustive computation; no Lean. [ST-B050-047]
- **Takes as supplied:** Binary nondegenerate comparison, same local law both sides, equality symmetry, role sensitivity, a varying shared answer, and the encounter. [ST-B050-045]
- **Does not show:** Why an encounter happens, how long a record lasts, or a time direction. Dropping any premise gives a counterexample. [ST-B050-045]
- **Builds on:** Otherness-Departure and Otherness-Actuality studies.
- **Links:** 11, 9, 7, 15
- **Open step:** yes: it assumes an encounter occurs and derives what each side must retain, not which encounter happens.
- **Weight:** central. Forces full records from mild conditions, with an exact exception and countermodels for each premise.

#### Reader of list B050: the line of argument

The thread is one test: equal records must never lead to different answers in any context. Memory-from-Composition states it most bare (v3 corrects v2's quotient). Grouping and Transfer ask when replies compose, and get a three-block silence criterion, then, with commutators, a two-register program computing the signed count. Copying asks what the exchange and cancellation cost, giving least rules H and -H and a sharp copy bound. Question-Histories shows that identifying histories by answers erases the count. Self-Reference and Visibility show that answers cannot recover which objects were original or present without extra access. Internal-History and reciprocal-records add symmetry and force retained distinctions. Neutral-Records faces physics. Throughout, the initial distinction, composition and interaction remain supplied.

#### Reader of list B050: not read

- Lean files (all studies), program files, `.log`, `.json`, `.obl`, figures: the brief says not to open them; no theorem statement had to be copied.
- Obelisk-Copying `copy/README.md` and the other 13 exact copies listed as duplicates (computation studies), and the duplicates noted for v3, Question-Histories and Self-Reference: the reading list says not to read them again.
- PDFs (Grouping.pdf, Transfer.pdf): the `.tex` sources were read.
- `check.sh`, `SHA256SUMS` and the other studies' `verify` or `audit` outputs not listed for reading.

<!-- reading list B051 -->
### memory-and-records/relational-memory   (date: not stated; no date in the text, no archive date or session code in the reading list)
- **Asks:** Can a record of which of two histories happened live in the relation between two parts, while neither part alone shows it?
- **Shows:** Histories XZ and XYX, P uniform on Z,Y, H on 0,X: each part alone zero information, pair one bit. Pair-only record exactly when a balanced flow has nonzero net current. For independent inputs with two active P values, joint laws agree exactly when H starts uniform on four values (history erased). Exactly four product preparations. [ST-B051-001, ST-B051-004, ST-B051-005]
- **Status:** kernel-checked by the study's own account. Lean for splits, shear, flow; four preparations by finite enumeration. [ST-B051-001]
- **Takes as supplied:** The sixteen-state rule P' = P+i, H' = H+B(P,i)i; splitting its two coordinates into participants; the input laws and independent draws. [ST-B051-002]
- **Does not show:** Where the rule comes from or why a preparation is adopted; no physical separation, time or current. Otherness alone picks no interaction, input law or partition. [ST-B051-003]
- **Builds on:** input/Twist.lean (the sixteen-state instrument); Reuse.lean (XZ and XYX coincide at the fresh origin) and 18 copied dependencies.
- **Links:** 7, 8, 4, 9, 11
- **Open step:** yes. It says otherness by itself specifies no interaction, input law or partition, and the calculation does not say why the system would adopt a preparation.
- **Weight:** supporting. Exact if-and-only-if conditions for a record held only jointly, inside one supplied sixteen-state rule.

### memory-and-records/universal-record   (2026-12-16; written in the README)
- **Asks:** What is the least record of a set of product relationships that predicts the exact dimension β after any later additions?
- **Shows:** C(S), the relationships that can never again raise cost, is canonical and minimal. Two cells: 23,713 records, 15 bits; some pairs split only at five additions (both cost 4, then 4 against 16). Floor question: (1+o(1)) m log2 m bits, m=4^n. Disjoint products fixed: n²/2+O(n); separation by at most n−1 triples. [ST-B051-006, ST-B051-009, ST-B051-010, ST-B051-011]
- **Status:** written proof. Lean checks only the abstract closure, update and lower bound; counts by program. [ST-B051-006]
- **Takes as supplied:** Fixed cells, label addresses, calibrations and universe U of triples; futures only add triples; observable β; a classical predictor. [ST-B051-007]
- **Does not show:** No efficient general algorithm; no priority claim; sharp size for all budgets is open; deletions, new cells or changed calibrations need a new test. [ST-B051-008]
- **Builds on:** Contract.md (the fixed experiment, Native Rank Theorem); Arithmetic.md (Two-Rank Theorem); the earlier maximal affordable extensions result; the earlier two-cell classification; the Four-Phase Theorem.
- **Links:** 9, 7, 10, 6, 15
- **Open step:** no. It quantifies over every possible future addition and does not say which one occurs.
- **Weight:** central. Exact minimal state for all futures, exact counts, and matching leading-order size bounds in two cases.

#### Reader of list B051: the line of argument

Both apply one test: a record suffices exactly when equal records never give different answers. Universal-record asks it over all later additions. Its answer is the closure C(S): minimal by number of states, updated by C(S ∪ T) = C(C(S) ∪ C(T)). The closure argument is abstract and uses no monotonicity. The quantum content enters through β, the replacement test and the size bounds: present cost (two bits on two cells) is far from enough (15 bits). Relational-memory asks a different question, where a record sits. In a supplied sixteen-state rule, the history bit is in neither part and fully in the pair, and pair-only records are balanced flows with net current. Neither study says what happens next or why a given preparation or addition occurs. Neither cites the other.

#### Reader of list B051: not read

- universal-record/Contract.md and Arithmetic.md: the reading list marks two text files as exact copies held in other studies (direct-record, commutation-elimination); not reread.
- universal-record/Menus.lean and Phase.lean: program files; no statement copied beyond the README's account.
- relational-memory/Reuse.lean and the input/ folder: program files; not opened.
- Current.lean, JointBit.lean, Shear.lean and Record.lean were opened to check statements.
- Linked logs, figures, viewers, data and Python files: not opened.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-B039-001` | 2026-12-19 |  | `3-studies/memory-and-records/gamma-link-01a2913b/Report.md` : 5 | In the 63-port Γ experiment, take one query produced by a positive pair of original ports and use its contacts to the nine writer templates as the allocation rule. Require only that the parity of the  |
| `ST-B039-004` | 2026-12-19 |  | `3-studies/memory-and-records/gamma-link-01a2913b/Report.md` : 73 | If instead one uses the latest enabled sender and its current tied sensors, each such sensor measures the predecessor. It sees exactly two R of the active group, the same two as the sender. Their XOR  |
| `ST-B039-005` | 2026-12-19 |  | `3-studies/memory-and-records/gamma-link-01a2913b/Report.md` : 33 | recover parity ⇔ recover the count ⇔ expose every adjacent cut. |
| `ST-B039-002` | 2026-12-19 |  | `3-studies/memory-and-records/gamma-link-01a2913b/Report.md` : 21 | The admitted test menu, six writes, preparation family, use of a fixed query restriction, target bit and binding of comparison to writing are hypotheses. |
| `ST-B039-003` | 2026-12-19 |  | `3-studies/memory-and-records/gamma-link-01a2913b/Report.md` : 136 | The parity query exists by F7. Requiring future access to it is a contract. Continued C,D composition alone admits the refreshed rule with no ability to recover it. |
| `ST-B039-006` | 2026-12-19 |  | `3-studies/memory-and-records/active-01a2915b/Proof.md` : 5 | The named Obelisk rules do not entail active three-defect return. In the shared reversible wiring below, there is an exact obstruction even when a router can change the interior record. On a finite cl |
| `ST-B039-010` | 2026-12-19 |  | `3-studies/memory-and-records/active-01a2915b/Proof.md` : 109 | The F19 braid can hold exactly while the active recoupling fails. F21 permits a short test for the failure. F22 cannot quotient it away when the test is admitted. |
| `ST-B039-007` | 2026-12-19 |  | `3-studies/memory-and-records/active-01a2915b/Proof.md` : 17 | Let U be **any bijection** of {0,1} × H and G its inverse. The two ports use the same U, same blank convention and literally the same current h. No reset, extra register, global clock, metric, chosen  |
| `ST-B039-009` | 2026-12-19 |  | `3-studies/memory-and-records/active-01a2915b/Signed.md` : 7 | Consider an explicitly stronger execution rule. Histories ending on the same complete port add their coefficients in a field. Each port acts linearly on two copies of a nonzero finite-dimensional work |
| `ST-B039-008` | 2026-12-19 |  | `3-studies/memory-and-records/active-01a2915b/Evidence.md` : 46 | The proof does not supply a physical realization of that addition. |
| `ST-B039-011` | 2026-12-19 |  | `3-studies/memory-and-records/incidence-memory-01a2915b/Proof.md` : 5 | Immediate recovery from either single arm is false as a consequence of two fields, shared incidence and reciprocal fusion. A position in the strict fields can carry one independent binary distinction  |
| `ST-B039-015` | 2026-12-19 |  | `3-studies/memory-and-records/incidence-memory-01a2915b/Proof.md` : 120 | **The two-order theorem.** Among the 24 calibrated tables, both maps are injective exactly for 15 and 21. Both have the same conserved second output, which determines β. |
| `ST-B039-012` | 2026-12-19 |  | `3-studies/memory-and-records/incidence-memory-01a2915b/Proof.md` : 94 | Let s be a complete state, p(s) its position, and W an authorized update. Assume s↦p(Ws) is injective and the same shared-incidence identity holds throughout the route. |
| `ST-B039-013` | 2026-12-19 |  | `3-studies/memory-and-records/incidence-memory-01a2915b/Proof.md` : 90 | F and G are a supplied wiring on the permitted sites. The example is a countermodel to necessity, not a claim that static predicates select the dynamics. |
| `ST-B039-014` | 2026-12-19 |  | `3-studies/memory-and-records/incidence-memory-01a2915b/Proof.md` : 126 | Of 362,880 unrestricted label permutations, 6,480 preserve both mixed maps. Of those, 3,888 still change both coordinates on four direct crossing edges. Thus the implication does not follow from bare  |
| `ST-B039-016` | 2026-12-19 |  | `3-studies/memory-and-records/retain-01a2915b/Report.md` : 5 | On three named records, the official double crossing, rail fusion and a single square with a carried bit generate exactly the previous 64-element extension. The nested commutator returns every label a |
| `ST-B039-019` | 2026-12-19 |  | `3-studies/memory-and-records/retain-01a2915b/Strict.md` : 7 | **The minimum group order is 1,536. The minimum worst-case number of live slots over one visible triple is eight if initialization with seam zero suffices. |
| `ST-B039-020` | 2026-12-19 |  | `3-studies/memory-and-records/retain-01a2915b/Braid.md` : 50 | **Lower bound.** The marked quotient has U=[F,L]=[C,L]=W nontrivial. In a strict braid record suppose UW were identity. Conjugate that identity by T. |
| `ST-B039-018` | 2026-12-19 |  | `3-studies/memory-and-records/retain-01a2915b/Evidence.md` : 31 | Here the admissible test includes a carried binary terminal. Erasing it is falsified by the nested word. The model changes when that terminal is inaccessible. |
| `ST-B039-017` | 2026-12-19 |  | `3-studies/memory-and-records/retain-01a2915b/Report.md` : 7 | The locked primitives alone leave the incidence and readout unspecified. Even requiring the same double crossing, conserved fusion, a shared middle record, the official square and a bit passed between |
| `ST-B039-021` | 2026-12-20 |  | `3-studies/memory-and-records/context-1220/Cycle.md` : 40 | **Result of this pass.** Take a connected simple graph on n≥3 named sites, one minority low bit, every such initial labeling, and one permanent pivot endpoint per edge. Allow any incident mixed edge. |
| `ST-B039-022` | 2026-12-20 |  | `3-studies/memory-and-records/context-1220/README.md` : 56 | Allow a site-dependent correction and require independence from a common change of label frame. Then a four-phase reading exists exactly for odd vertex count and zero signed increment around every cyc |
| `ST-B039-023` | 2026-12-20 |  | `3-studies/memory-and-records/context-1220/README.md` : 62 | In the three-site example, four reusable records predict the whole equality stream when every request results in a legal contact. Six are needed when a named request can be refused. In the whole graph |
| `ST-B039-024` | 2026-12-20 |  | `3-studies/memory-and-records/context-1220/README.md` : 54 | The record selects the available edges. No ordering instruction is needed to determine the next answer. The last line is precisely exchange S followed by comparison with the input D in the reply algeb |
| `ST-B039-025` | 2026-12-20 |  | `3-studies/memory-and-records/context-1220/Protection.md` : 44 | The exact radius-thirteen rule also fails to generalize across phase. In phase 3 the single packets lose at 11 and the paired arrival loses at 25. A capacity to keep a distinction alive on a specified |
| `ST-B039-026` | 2026-12-17 |  | `3-studies/memory-and-records/contact-memory-285a9/Protocol.md` : 2 | Each independent evolution starts at null, four colors, 512 mutation proposals, maxSteps 160 and maxRadius 64. Record checkpoint 256, endpoint 512 and a deterministic shuffle of unused nonempty symmet |
| `ST-B039-027` | 2026-12-17 |  | `3-studies/memory-and-records/contact-memory-285a9/Protocol.md` : 3 | Primary event is different natural outputs at 0 at s+3. Count once per lineage as well as all pairs. |
| `ST-B039-028` | 2026-12-17 |  | `3-studies/memory-and-records/contact-memory-285a9/Protocol.md` : 4 | This tests dependence, not adaptive fitness. One native automaton update is one synchronous step. No additional register, origin detector, decoder or externally set direction enters development. Posit |
| `ST-B039-029` | 2026-12-17 |  | `3-studies/memory-and-records/contact-memory-285a9/Protocol.md` : 5 | A finite match alone is not proof of autonomous recurrence. No general complexity or infinite-time conclusion from a screen. |
| `ST-B039-030` | 2026-12-17 |  | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` : 38 | The middle columns coincide. Multiplication on the left by any matrix \(K\) preserves that equality. The last columns differ, so no stochastic divider from the middle to the end exists. |
| `ST-B039-031` | 2026-12-17 |  | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` : 13 | Every pair of rows has a one-bit witness. Preserving answers to **all** of the declared columns needs \(M\) distinct states and thus \(\lceil\log_2 M\rceil\) fixed-length bits. |
| `ST-B039-032` | 2026-12-17 |  | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` : 13 | This counts a sufficient record for the declared two-argument task. Locating the mark, timing the read and computing the record carry their own costs. |
| `ST-B039-033` | 2026-12-17 |  | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` : 50 | The Rule 90 reading uses passive marks and deterministic occupancy. The Ising defect uses a signed operator, entrywise squared moduli and a verified fusion relation. The CA supplies an instance of ind |
| `ST-B039-034` | 2026-12-17 |  | `3-studies/memory-and-records/endogenous-285a9/Physics.md` : 33 | The seed experiment can establish growing operational necessity and test discrete response, while the missing deductions are that its contacts realize calibrated common geometry, active loading, and a |
| `ST-B039-035` | 2026-12-19 |  | `3-studies/memory-and-records/seam-29078/Read.md` : 23 | H is optional. Both old routes can continue indefinitely. The connected pre-send region has no rule selecting H over them. |
| `ST-B039-036` | 2026-12-19 |  | `3-studies/memory-and-records/seam-29078/Read.md` : 37 | * Allow H and read the next menu. Exactly 6n(n−1) classes. |
| `ST-B039-037` | 2026-12-19 |  | `3-studies/memory-and-records/seam-29078/Read.md` : 13 | Add H adjacent to U₀, every V mover, and just Tₖ, with 1 ≤ k < n. Write h for the D–H bit. There are 6n pre-send configurations (i,j,h) for each attachment. The prepared adjacency is an input. |
| `ST-B039-039` | 2026-12-19 |  | `3-studies/memory-and-records/history-control-29159/README.md` : 38 | Hence no finite deterministic autonomous machine alone produces a forever-legal output for this run. This is a written proof. It concerns the closed system. |
| `ST-B039-042` | 2026-12-19 |  | `3-studies/memory-and-records/history-control-29159/README.md` : 15 | These are upper bounds from actual graphs. Neither shortcut proves optimality under all encodings. |
| `ST-B039-040` | 2026-12-19 |  | `3-studies/memory-and-records/history-control-29159/README.md` : 7 | The [old contract](../concord-29159/Policy.obl) assigns ab, bc, ac, ab to 00, 01, 10, 11. A sends (x,y) to (x,x+y) and B to (x+y,y). |
| `ST-B039-041` | 2026-12-19 |  | `3-studies/memory-and-records/history-control-29159/README.md` : 38 | The supplied-selector controller still needs only two persistent bits. The extra distinctions reside in the source. The seed specifies the gap-growth rule. The pairing alone does not force that rule. |
| `ST-B039-043` | 2026-12-19 |  | `3-studies/memory-and-records/history-replay-29159/README.md` : 20 | For a word of length L the streaming implementation uses two persistent memory bits and constant temporary workspace, with L updates and L+1 outputs. |
| `ST-B039-046` | 2026-12-19 |  | `3-studies/memory-and-records/history-replay-29159/README.md` : 30 | From 00 compare histories AA and BA. Both end in 00. AA ends in memory 1 with output b. BA ends in memory 2 with output a. The present profile annihilates this pair in the sense of perp. The action se |
| `ST-B039-045` | 2026-12-19 |  | `3-studies/memory-and-records/history-replay-29159/README.md` : 34 | Here world, supplied word and observed action are independently declared. [Backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md) requires an explicit coupling and |
| `ST-B039-044` | 2026-12-19 |  | `3-studies/memory-and-records/history-replay-29159/README.md` : 24 | The procedure reconstructs the cover of this policy given its initialization and updates. It does not search for an optimal policy. |
| `ST-B039-047` | 2026-12-19 |  | `3-studies/memory-and-records/pairing-29199/Result.md` : 15 | For these weights every record has one optimal type pairing. A pairing is optimal iff none of its submultisets of at most nine pairs admits a strictly improving re-pairing. Nine is sharp. |
| `ST-B039-050` | 2026-12-19 |  | `3-studies/memory-and-records/pairing-29199/Result.md` : 33 | These checks do not amount to a Lean formalization of the full certificate or a self-executing language runtime. |
| `ST-B039-048` | 2026-12-19 |  | `3-studies/memory-and-records/pairing-29199/Result.md` : 7 | We do not try to reconstruct the historical pairing. The [old cylinder collision](../assess-29199/Assessment.md) rules that out. We ask for the pairing of available trial occurrences giving the greate |
| `ST-B039-049` | 2026-12-19 |  | `3-studies/memory-and-records/pairing-29199/Result.md` : 21 | This applies to disjoint even batches with unrestricted re-pairing. It does not license irrevocably executing old pairs before new arrivals. |
| `ST-B039-051` | 2026-12-19 |  | `3-studies/memory-and-records/recur-29199/Result.md` : 15 | For n≥5 the unlabeled graph determines the n structural positions, all 2^(n−1)−1 binary questions modulo complement and exactly which three questions each encounter carries, up to a simultaneous permu |
| `ST-B039-054` | 2026-12-19 |  | `3-studies/memory-and-records/recur-29199/Result.md` : 49 | Six encounters correspond to the edges of a tetrahedron. Disjoint edges induce the same complementary cut, so all six encounters touch one another. The graph is complete. |
| `ST-B039-052` | 2026-12-19 |  | `3-studies/memory-and-records/recur-29199/Result.md` : 9 | Complete availability and comparability of this layer are assumptions. The code accepts just an adjacency list. It is a reconstruction under the stated promise |
| `ST-B039-053` | 2026-12-19 |  | `3-studies/memory-and-records/recur-29199/Result.md` : 57 | Even the full graph does not tell which physical copy supplied identical effects or how two separately permuted sessions correspond without a common interaction. The result relocates persistence to jo |
| `ST-B040-001` | 2026-12-11 |  | `3-studies/memory-and-records/echo-rigidity-3e80/Proof.md` : 39 | **Exactly 2^(k−1) reversible positions are necessary and sufficient to reduce the link to classical memory. For k≥3 the minimum recorder is unique up to relabelling on reachable positions. It records  |
| `ST-B040-005` | 2026-12-11 |  | `3-studies/memory-and-records/echo-rigidity-3e80/Proof.md` : 61 | At k=5 a solvable recorder of any size still leaves a ten-dimensional quantum link. This is the full unrecorded maximum. |
| `ST-B040-004` | 2026-12-11 |  | `3-studies/memory-and-records/echo-rigidity-3e80/Proof.md` : 77 | [Lean](Echo.lean) checks the fibre equivalence, complement criterion, fixed-point implication and factorial inequality. The subgroup, quantum and solvability proofs above are mathematical arguments. |
| `ST-B040-002` | 2026-12-11 |  | `3-studies/memory-and-records/echo-rigidity-3e80/Proof.md` : 13 | In particular, two words ending at the same recorder position retain relative phase. This is a physical access assumption. Reversible updates of the recorder coexist with irreversible loss of interfer |
| `ST-B040-003` | 2026-12-11 |  | `3-studies/memory-and-records/echo-rigidity-3e80/Proof.md` : 75 | The exact remaining physical dependency is whether equal endpoint records exhaust all distinguishability in the environment. The same observed endpoints admit a laboratory leaking an independent histo |
| `ST-B040-006` | 2026-12-11 |  | `3-studies/memory-and-records/quotient-3e80/Report.md` : 14 | R is a canonical map onto the active image. Any two distinct actors in either order give the same map. Every state outside the image loses its distinction from R x at the first active encounter, which |
| `ST-B040-009` | 2026-12-11 |  | `3-studies/memory-and-records/quotient-3e80/Report.md` : 34 | No scheduler follows from any counting argument. Even the unique transient can take its silent actor forever. |
| `ST-B040-007` | 2026-12-11 |  | `3-studies/memory-and-records/quotient-3e80/Report.md` : 16 | **Assumptions.** A chosen positive plane gives the three nonzero endpoints a,b,c. Tᵤ fixes u and exchanges the others. Each actor is total on X. Its endpoint follows [F18](../../../ArkenOS/qntm-oblsk/ |
| `ST-B040-008` | 2026-12-11 |  | `3-studies/memory-and-records/quotient-3e80/Report.md` : 65 | The abstract Lean proofs and the executable tables are separate checks, with no claim of a verified compiler translation. |
| `ST-B040-010` | 2026-12-11 |  | `3-studies/memory-and-records/quotient-3e80/Report.md` : 31 | An onto three-label quotient of the full plane respecting other in every argument context is impossible. Pick representatives i,j,k for the three labels. Their sum l must share one label, say i. Trans |
| `ST-B040-011` | 2026-12-11 |  | `3-studies/memory-and-records/standing-3e80/Proof.md` : 38 | A closed covering walk must enter and leave each branch. It therefore needs at least 74 color-zero visits in the half-walk, giving 2 × 2 × 74 = 296. |
| `ST-B040-012` | 2026-12-11 |  | `3-studies/memory-and-records/standing-3e80/Proof.md` : 76 | The general lower bounds are written proofs. [Standing.lean](Standing.lean) verifies the two-context repair, half-period arithmetic, counting implication, parity contradiction and invariant iteration. |
| `ST-B040-013` | 2026-12-11 |  | `3-studies/memory-and-records/standing-3e80/Proof.md` : 5 | The earlier question asked whether every profile has some reaching word. Here one deterministic device must repeatedly visit **all 255 nonzero profiles in a single history**. This is an additional com |
| `ST-B040-014` | 2026-12-11 |  | `3-studies/memory-and-records/standing-3e80/Proof.md` : 64 | Even imposing coverage and both optimal costs does not select a time direction. The inverse cycle obeys the same native turn permissions and reversal symmetry and uses J the same number of times. The  |
| `ST-B041-001` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/four-sessions/HERE.md` : 119 | The manuscript proves that full support, exact reproduction in every comparison window conditional on emission count, and finite predictive linear rank force fair i.i.d. |
| `ST-B041-002` | not stated |  | `3-studies/memory-and-records/continuation-readout/addresses/README.md` : 92 | Thus **exactly 3^d** distinct response states occur on K_d. By **Obelisk.recovery_iff_constant_on_fibres**, an added tag suffices exactly when it separates the different remainder sequences. |
| `ST-B041-003` | not stated |  | `3-studies/memory-and-records/continuation-readout/addresses/README.md` : 21 | Any response with the even-word recursion, a common reply for an unmatched final letter and a different empty reply has exactly these equivalence classes. Only the two different answers and how they r |
| `ST-B041-004` | not stated |  | `3-studies/memory-and-records/continuation-readout/addresses/README.md` : 120 | The exact open physical implication is whether the actual interactions entail a persistent, nonconstant recursive reply together with executable selection of its controls. Mere otherness, the return g |
| `ST-B041-005` | not stated |  | `3-studies/memory-and-records/continuation-readout/elapsed/README.md` : 7 | **Verdict — refuted.** Change rates 1/4 and 1/2 pass, give the same structural reading including both complete clock functions, and disagree already on the next event. |
| `ST-B042-001` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/four-sessions/README.md` : 10 | To display the same named star through T steps while allowing every starting graph, the implementation needs **1 + 40T distinct states over that star**. |
| `ST-B042-004` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/no-trace/README.md` : 5 | An interaction can erase a real distinction between participants without creating a single new positive relation, without separating any previously identical comparison rows, and without leaving any i |
| `ST-B042-005` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/identity/README.md` : 5 | Every property recoverable from all exact implementations is fixed by the recursive comparison profile. The same experiments can also admit implementations with different numbers of underlying states. |
| `ST-B042-003` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/four-sessions/README.md` : 86 | This pass did not run Lean, replay native fixtures, modify the frozen projects or audit novelty against outside literature. New proofs are written mathematics backed by local enumeration and construct |
| `ST-B042-002` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/four-sessions/REVERSIBLE.md` : 11 | The same initialization must work for all continuations. There is no reset or discarded register between letters. T bounds the specification. Permutations have no time argument. The menu and all-word  |
| `ST-B043-001` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/whole-theory/Joint.md` : 3 | On the full domain of finite words, every exact completion profile permits every prescribed finite sequence of first-pair decisions. This holds even when the earlier profile is fully specified. There  |
| `ST-B043-004` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/refinements/README.md` : 5 | There is a conditional uniqueness theorem without any equal-weight premise. Allow arbitrary history dependence. Suppose that erasure of every finite return test is consistent and that one more contact |
| `ST-B043-002` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/recursive/README.md` : 11 | This supplies a phase, an order convention, a rule about ties and a way for one level to deliver a symbol to another. No independent preparations are required. No theorem here forces those conventions |
| `ST-B043-003` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/whole-theory/README.md` : 174 | The research does not establish an inevitable physical universe from positivity, an unbounded physical memory allocator, a universal arrow of time or an unconditional probability measure. It establish |
| `ST-B043-005` | 2026-12-18 |  | `3-studies/memory-and-records/continuation-readout/self-trigger/README.md` : 37 | The construction proves compatibility of self-application with total historical erasure. It does not derive the physical act of replacement, XOR composition, an initial preparation, or a universal law |
| `ST-B044-001` | not stated |  | `3-studies/memory-and-records/cut-recovery/signed/plucker/obelisk-k11-reduction/Results.md` : 3 | Every two of its cosets collide on a balanced cut. An inclusion-minimal family of 123 cuts certifies this. Any sharp menu, including one with no symmetries or periods, must meet at least 16 of its cos |
| `ST-B044-004` | not stated |  | `3-studies/memory-and-records/cut-recovery/signed/plucker/obelisk-k11-reduction/Results.md` : 50 | Indeed if L=Q, one cut already proves U=L. Otherwise a minimum linear menu has dimension r>q. Each pattern on a cut of size d has exactly 2^(r−d) representatives, at least two. Deleting any one row pr |
| `ST-B044-002` | not stated |  | `3-studies/memory-and-records/cut-recovery/signed/plucker/obelisk-k11-reduction/Results.md` : 13 | **Supplied physical model.** A reproducible preparation is an arbitrary mixture of graphs g on n labelled sites and stored binary signs for each allowed local probe. The net toggle T is binary XOR on  |
| `ST-B044-003` | not stated |  | `3-studies/memory-and-records/cut-recovery/signed/plucker/obelisk-k11-reduction/Results.md` : 156 | The record does not prescribe linearity, Walsh sparsity, a parent, a period, a site group or four mandatory rows. It does not establish a strict eleven-site gap. |
| `ST-B044-005` | not stated |  | `3-studies/memory-and-records/cut-recovery/signed/plucker/obelisk-k11-reduction/Results.md` : 175 | These necessary conditions retain arbitrary nonlinear menus. The outstanding step is proving that these simultaneous constraints are inconsistent or finding a compatible table. The verified range rema |
| `ST-B044-006` | 2026-12-16 |  | `3-studies/memory-and-records/direct-record/README.md` : 5 | **A relationship belongs to the record if adding it can never again increase the required dimension.** There are now direct algorithms for several families, including two that work without materializi |
| `ST-B044-007` | 2026-12-16 |  | `3-studies/memory-and-records/direct-record/README.md` : 120 | **Elimination alone gives both a canonical predictive record and a test for any new triple.** With k extra rows, O(kn²+n³) elementary digit operations and O(n²) retained bits suffice. |
| `ST-B044-009` | 2026-12-16 |  | `3-studies/memory-and-records/direct-record/README.md` : 96 | **With all 315 triples available as future additions, C(S)=S for every S⊆M.** Exactly 26 predictive bits are required on this input domain. The previous 15-bit result allowed future tests only from M. |
| `ST-B044-008` | 2026-12-16 |  | `3-studies/memory-and-records/direct-record/README.md` : 118 | Include every disjoint-cell product, either explicitly or via the canonical generating base. Each extra relationship becomes one signed row of even support over ℤ/4. |
| `ST-B044-010` | 2026-12-16 |  | `3-studies/memory-and-records/direct-record/README.md` : 169 | Unknown yields no inference. The example parsed with 1,472 variables in each block. The replay evaluated every device equation and line predicate on a known Pauli assignment. It did not solve the gene |
| `ST-B044-011` | not stated |  | `3-studies/memory-and-records/earlier/invariant-of-replay/README.md` : 5 | **Count each question modulo two. Remove every combination of parity differences that equal observable futures already force you to ignore. What remains is exactly what persistent binary comparisons c |
| `ST-B044-013` | not stated |  | `3-studies/memory-and-records/earlier/invariant-of-replay/README.md` : 72 | This makes the remaining load-bearing requirement explicit. If every observable distinction must be accessible through some persistent binary comparison, observable return is inevitable. Bare symmetri |
| `ST-B044-015` | not stated |  | `3-studies/memory-and-records/earlier/invariant-of-replay/README.md` : 243 | The results concern deterministic question histories. They establish no quantum probability rule, ordinary complexity-class equality or physical reset mechanism. |
| `ST-B044-012` | not stated |  | `3-studies/memory-and-records/earlier/invariant-of-replay/README.md` : 13 | The initial condition, ordering, ability to apply common continuations and a well-defined response to each word are inputs. No prior physical identity of two preparations is established here. |
| `ST-B044-014` | not stated |  | `3-studies/memory-and-records/earlier/invariant-of-replay/README.md` : 80 | Yet Z and ZZ have the same future. A persistent test must therefore ignore the parity of Z. The parity of X survives and is readable. **Exactly one independent bit remains.** This example separates ex |
| `ST-B044-016` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/joint-record-memory/joint-memory-complete.zip!joint-record-memory/shared-cut/shared-cut.tex` : 47 | \lead{Result.} A collective encoder can save at least $7.8066\%$ more memory than random discard at leading order. The scaled limit exists. Its exact value reduces to an entropy inequality on finite m |
| `ST-B044-018` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/joint-record-memory/joint-memory-complete.zip!joint-record-memory/joint-records.tex` : 44 | The conjecture that random discard has the optimal leading coefficient is \textbf{false}. |
| `ST-B044-019` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/joint-record-memory/joint-memory-complete.zip!joint-record-memory/shared-cut/shared-cut.tex` : 79 | \par\lead{What remains.} The optimum for decoder outcomes diagonal in occupation bases is between $1.078066172756$ and $1.078066172757$. It is open here whether coherent output subspaces can raise it. |
| `ST-B044-020` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/joint-record-memory/joint-memory-complete.zip!joint-record-memory/shared-cut/README.md` : 3 | The analytic results are research proofs, without a Lean certification. The unrestricted multiplier is characterized variationally and bounded. Its numerical optimum is undetermined. |
| `ST-B044-017` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/joint-record-memory/joint-memory-complete.zip!joint-record-memory/shared-cut/shared-cut.tex` : 50 | In either parity sector of $2m$ Majoranas, $D=2^{m-1}$. Let $P_S$ be a Hermitian unitary monomial on an even subset $S$. Minimize the dimension $k$ of a common memory |
| `ST-B044-021` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/memory-arrow/README.md` : 8 | **Result.** A table of distinctions alone forces no observer memory. Exact identification at a chosen deadline can force perfect memory through that deadline. Even this requirement does not force irre |
| `ST-B044-023` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/memory-arrow/README.md` : 20 | **Every successful register preserves all prefix distinctions if and only if every two realized prefixes have a common possible suffix.** |
| `ST-B044-024` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/memory-arrow/README.md` : 76 | This is a failure of monotone refinement in an optimal exact computation. It also shows why increasing counts by themselves cannot prove persistence. |
| `ST-B044-022` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/memory-arrow/README.md` : 18 | Assume a fixed schedule of tests, a known family of starts and exact final identification. At a cut write $P(x)$ for the prefix of reports and $S(x)$ for the remaining reports. |
| `ST-B044-025` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/memory-arrow/README.md` : 86 | The modeled observer is deterministic, with free schedule knowledge and exact reports. None of these arguments derives a physical time direction or establishes scientific priority. |
| `ST-B044-026` | not stated |  | `3-studies/memory-and-records/earlier/memory-without-readout/README.md` : 11 | **Every nonconstant binary question separates this pair under some common context if and only if this graph is connected.** |
| `ST-B044-029` | not stated |  | `3-studies/memory-and-records/earlier/memory-without-readout/README.md` : 23 | A constant map preserves every partition. Any other noninjective map preserves its own nontrivial kernel partition. A permutation with several cycles preserves its orbit partition (the identity preser |
| `ST-B044-030` | not stated |  | `3-studies/memory-and-records/earlier/memory-without-readout/README.md` : 87 | The general algebraic proofs above are handwritten. Only the common cut equivalence is formalized. No literature priority claim is made. |
| `ST-B044-027` | not stated |  | `3-studies/memory-and-records/earlier/memory-without-readout/README.md` : 5 | We can drop the choice of what to observe. We still have to specify which substitutions are legal and require correctness under them. Composition alone permits constant operations, constant answers an |
| `ST-B044-028` | not stated |  | `3-studies/memory-and-records/earlier/memory-without-readout/README.md` : 15 | The context may depend on the question and the pair. No single context is claimed to win against all questions. |
| `ST-B045-001` | not stated |  | `3-studies/memory-and-records/earlier/minimum-recovery/basis/README.md` : 44 | With retained record \(R\) and target \(T\), a decoder on attainable records exists exactly when \(R(x)=R(y)\) always gives \(T(x)=T(y)\). |
| `ST-B045-002` | not stated |  | `3-studies/memory-and-records/earlier/minimum-recovery/recursive-otherness/README.md` : 3 | **For open questions, yes. For the original objects, no.** A single pair determines a triangle in the calculus of its comparisons. Even unlimited recursion on the answers alone can stay binary. |
| `ST-B045-004` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/minimum-recovery/falsification/README.md` : 5 | **The unconditional reconstruction fails.** A direct detector can preserve the exchange symmetries and every orthogonality tie while disagreeing with the quantum probability law. Farther along the cha |
| `ST-B045-005` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/minimum-recovery/falsification/README.md` : 98 | The smooth geometry, interpretation of channels, and general lower bounds include written arguments. The wave calculation uses SymPy. The builds do not establish the physical observability of the assu |
| `ST-B045-003` | not stated |  | `3-studies/memory-and-records/earlier/minimum-recovery/basis/README.md` : 23 | If canonical term comparison is a definition, there are three static clauses. If otherness on original names is defined specifically as inequality, reciprocity and diagonal silence follow and the only |
| `ST-B046-001` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-exchange-memory.zip!exchange-memory/Generic.md` : 13 | **Exact values.** For $N=2^p$ and $L=2^q\ge4$, the answer in the worst case is $\max(0,p-q)$ bits for every $n\ge1$. |
| `ST-B046-004` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-exchange-memory.zip!exchange-memory/README.md` : 27 | The open question for ten exchanges is whether the worst case needs 60 or 61 bits. |
| `ST-B046-003` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-exchange-memory.zip!exchange-memory/README.md` : 13 | These are written theorems. [Lean](Formal/Backup.lean) checks the covering and bit-count arguments under explicit capacity and interpolation hypotheses. |
| `ST-B046-002` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-exchange-memory.zip!exchange-memory/README.md` : 41 | The program bank, precision of its constants and cost of encoding the label are uncharged. |
| `ST-B046-005` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-exchange-memory.zip!exchange-memory/README.md` : 77 | These results rule out a universal monotone arrow of time based solely on this terminal backup cost. |
| `ST-B046-006` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-measurement-memory.zip!measurement-memory/README.md` : 7 | **Keep the pattern of which readings agree, together with the time relations you trust.** In this study time zero may be lost, the clock may change to a different constant stride visiting every slot,  |
| `ST-B046-007` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-measurement-memory.zip!measurement-memory/Window.md` : 3 | **A full history determines every initial direction exactly if and only if the gain is greater than one and at most $P-1$.** Here $P=\operatorname{lcm}(Q,2)$ for $Q\ge2$ bins on each of four wires. |
| `ST-B046-008` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-measurement-memory.zip!measurement-memory/README.md` : 13 | We added a specific rule after each observation. Retain one ninth of a direction's offset from the midpoint of its observed cell, and then apply four of the old rounds. This assumes a cell-dependent o |
| `ST-B046-009` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-measurement-memory.zip!measurement-memory/README.md` : 102 | These are mathematical models. They do not derive a gravitational interaction or establish that nature implements this intervention. No scientific priority claim is made. |
| `ST-B046-010` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-measurement-memory.zip!measurement-memory/Controls/README.md` : 3 | **The progression count separates the eight original rows in 10,350 of the 40,320 possible permutations of their tags.** Swapping just two tags can destroy the separation while preserving all seven de |
| `ST-B046-012` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip!minimum-recovery/README.md` : 14 | **The endpoints agree with each other and differ from $p$ if and only if the operations on the reachable states realize exactly Obelisk’s eight signed words, faithfully.** [Lean proof](Orbit.lean#L32) |
| `ST-B046-011` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip!minimum-recovery/repo/RESULT.md` : 3 | **For the six classifications in [the main theorem](../../../obelisk-v6/THEORY.md#3-the-main-theorem), keep four existing answers.** Use the apex, exterior site, closed region and cell. Their current  |
| `ST-B046-013` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip!minimum-recovery/README.md` : 3 | **Correction.** [Read the repo-based result and checked lower bound first](repo/RESULT.md). The orbit test below applies to signed actions. It fails on the four named distinctions themselves. The inli |
| `ST-B046-014` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip!minimum-recovery/README.md` : 60 | The passage from the orbit through formal sums to the chart is a mathematical derivation here. The Lean orbit theorem stops at the faithful action. |
| `ST-B046-015` | 2026-12-11 |  | `3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip!minimum-recovery/repo/RESULT.md` : 65 | The earlier orbit proposal fails on the very [names Obelisk exchanges](../../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L53). The two swaps have disjoint support, so their product squa |
| `ST-B046-016` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-pair-memory.zip!pair-memory/README.md` : 5 | **One exchange can make the whole relationship visible. For the full table of single questions, entanglement halves the required log dimension at each station. Requiring consistency for every compatib |
| `ST-B046-017` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-pair-memory.zip!pair-memory/README.md` : 28 | Any two different questions have exactly the same two-bit histogram for every d. For nonzero distinct x,y the two functionals are linearly independent, giving all four answers equally often. |
| `ST-B046-018` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-pair-memory.zip!pair-memory/README.md` : 36 | Permit this relabeling on the right only. This is a new control. Simultaneously renaming both sides would merely change coordinates. |
| `ST-B046-019` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/Obelisk-pair-memory.zip!pair-memory/README.md` : 70 | The comparison law supplies the control as a mathematical permutation and the cancellation once it is available. It leaves open whether anything in nature realizes that permutation on one side, whethe |
| `ST-B046-020` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/Obelisk-Self-Reference.zip!forcing/self-reference/check.txt` : 5 | 15 live outputs, each with 8 ordered or 4 unordered live decompositions. |
| `ST-B046-021` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/Obelisk-Self-Reference.zip!forcing/self-reference/check.txt` : 8 | 144 nine-cycles x 63 nonzero states checked. Old step matches all 64 states. |
| `ST-B046-022` | 2026-12-13 |  | `3-studies/memory-and-records/earlier/Obelisk-Self-Reference.zip!forcing/self-reference/check.txt` : 10 | State periods for (7, 8, 6, 0, 1, 2, 3, 4, 5) [(1, 1), (9, 63)] |
| `ST-B046-023` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/pair-memory/Menus.md` : 5 | There are fifteen compatible triples on two Obelisk charge cells. Require exact reuse on any subset. Out of all 32,768 subsets, exactly six require a common budget of three qubits per station. They ar |
| `ST-B046-024` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/pair-memory/README.md` : 22 | Of 32,768 two-cell menus, 28,626 need two qubits, six need three, and 4,136 need four. Here a menu lists exactly which triples must support a consistent pair of answers. Both stations have the same di |
| `ST-B046-026` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/pair-memory/Menus.md` : 110 | The all-size arguments are written mathematics supported by finite certificates. The new classification is not fully formalized in Lean. |
| `ST-B046-025` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/pair-memory/Quantum.md` : 13 | Preparing the state, demanding (1), providing a fixed interface for the full set of later questions and imposing local quantum mechanics are further assumptions. |
| `ST-B046-027` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/pair-memory/pooling/The-cost-of-losing-the-pair.md` : 60 | If some nonzero question x is uncovered, use differences d drawn uniformly on B(x,d)=0 versus B(x,d)=1, again with p independent uniform. In each measured setting the extra functional B(x,·) is indepe |
| `ST-B046-028` | not stated |  | `3-studies/memory-and-records/earlier/persistence-from-otherness/README.md` : 5 | **A distinction can be real, measurable and erasable.** Bare otherness cannot force persistence. In the three-question Obelisk experiment, however, the smallest possible deterministic realization has  |
| `ST-B046-029` | not stated |  | `3-studies/memory-and-records/earlier/persistence-from-otherness/README.md` : 24 | The number of reachable internal states is unrestricted. No symmetry, injectivity, return, binary invariant or persistence condition is imposed. |
| `ST-B046-030` | not stated |  | `3-studies/memory-and-records/earlier/persistence-from-otherness/README.md` : 34 | **Selecting the smallest realization is an additional modeling choice.** It would be circular to infer that every physical system has selected it. |
| `ST-B046-031` | not stated |  | `3-studies/memory-and-records/earlier/persistence-from-otherness/README.md` : 203 | These results concern deterministic experiments with repeated preparations and ordered questions. They establish no quantum probability law and use no assumption about P versus NP. |
| `ST-B046-032` | not stated |  | `3-studies/memory-and-records/earlier/persistence-from-otherness/README.md` : 114 | No finite battery by itself certifies persistence when hidden memory is unrestricted. |
| `ST-B047-001` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/persistent-memory/README.md` : 9 | For every fixed positive exchange budget, there are starts where each time separately needs one bit, and any $r$ selected times need exactly $r$ fixed bits. The times can be enormous. |
| `ST-B047-004` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/persistent-memory/Precision.md` : 3 | **Each of seven observation times needs just one backup bit on its own. A single backup that serves all seven must identify the start completely, using three bits.** |
| `ST-B047-005` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/persistent-memory/Resolution.md` : 60 | **Increasing the number of equal bins per wire can increase the backup cost on the same starts at the same time.** This can happen when the new grid does not refine the old one. |
| `ST-B047-002` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/persistent-memory/README.md` : 18 | The program bank, constants, encoding and clock are free. If $K$ is the smallest number of distinct labels, the fixed backup cost is $\lceil\log_2 K\rceil$. These proofs concern that specific cost. Th |
| `ST-B047-003` | 2026-12-12 |  | `3-studies/memory-and-records/earlier/persistent-memory/README.md` : 18 | They give no physical storage requirement, heat law, gravitational field equation or evidence of a theory of everything. |
| `ST-B047-006` | not stated |  | `3-studies/memory-and-records/ent-orth-cost/README.md` : 21 | Replacing r by its complement changes the last line by k e(s). With s=01 the change is exactly k for either complementary pair. Thus k=1 forces all four states and k=0 leaves exactly two. In the separ |
| `ST-B047-007` | not stated |  | `3-studies/memory-and-records/ent-orth-cost/README.md` : 23 | For AND with fixed 01 the next parity is just b. It costs zero crossings given b and is impossible given only e. |
| `ST-B047-010` | not stated |  | `3-studies/memory-and-records/ent-orth-cost/README.md` : 49 | The exact all-width equality uses the [existing Cycle 5 audit](../pnp-cycle5/ObeliskNativeAlgorithms.lean.out) and source inspection. I did not recompile that equality successfully. |
| `ST-B047-008` | not stated |  | `3-studies/memory-and-records/ent-orth-cost/README.md` : 35 | The machine takes reset as given and charges no circuit for its implementation. |
| `ST-B047-009` | not stated |  | `3-studies/memory-and-records/ent-orth-cost/README.md` : 37 | Neither premise follows from the state counts here. |
| `ST-B048-001` | 2026-12-19 |  | `3-studies/memory-and-records/ent-orth-history-plan/README.md` : 3 | They discard **the same bit**. The fork proves that one reference reply repairs the loss. |
| `ST-B048-002` | 2026-12-19 |  | `3-studies/memory-and-records/ent-orth-history-plan/cycle17.md` : 5 | The remaining issue is whether the derivation placing a hypothetical circuit into that enumeration covers it with the required rank preserved. |
| `ST-B048-003` | 2026-12-20 |  | `3-studies/memory-and-records/ent-orth-history-plan/evidence/7032.md` : 1286 | The general cone classification, the integral transformation classification and the interpretation of the comparison protocol are written mathematical proofs. |
| `ST-B048-004` | 2026-12-20 |  | `3-studies/memory-and-records/ent-orth-history-plan/evidence/7032.md` : 1292 | The remaining burden is to derive the permissions governing recursive comparison itself. |
| `ST-B048-005` | 2026-12-18 |  | `3-studies/memory-and-records/ent-orth-history-plan/evidence/episodes.md` : 399 | **I withdraw the general rank-six folding theorem and the fifth-direction reduction that depended on it.** |
| `ST-B048-006` | not stated |  | `3-studies/memory-and-records/exchange-visibility/indispensable/Results.md` : 3 | The exchange law can force perfect transmission through a chosen sequence of anchors. It leaves the order of the two programs free. |
| `ST-B048-007` | not stated |  | `3-studies/memory-and-records/exchange-visibility/indispensable/Results.md` : 52 | Even a completely determined order can be the wrong order for a nonzero response. |
| `ST-B048-009` | not stated |  | `3-studies/memory-and-records/exchange-visibility/mutual-reference/Results.md` : 5 | changing that anchor requires a transition spanning at least $2t+1$ observable registers. For one error the exact threshold is three. |
| `ST-B048-008` | not stated |  | `3-studies/memory-and-records/exchange-visibility/indispensable/Results.md` : 58 | This is one allowed realization. The guarded axiom does not select it. |
| `ST-B048-010` | not stated |  | `3-studies/memory-and-records/exchange-visibility/mutual-reference/Results.md` : 220 | Neither route derives a mandated network, a fault model, an independent matter source, a spacetime metric, or a law coupling that source to curvature. |
| `ST-B048-011` | not stated |  | `3-studies/memory-and-records/memory-from-composition 2/README.md` : 5 | If equal records can be substituted under the same one-copy extension, the first three records must all differ. A binary reading therefore hides at least one distinction. |
| `ST-B048-012` | not stated |  | `3-studies/memory-and-records/memory-from-composition 2/checks.md` : 7 | It constructs an injection of all nine indices into the records. It does not require a finite record type. |
| `ST-B048-013` | not stated |  | `3-studies/memory-and-records/memory-from-composition 2/checks.md` : 9 | The general ordered-pair argument, the graph bounds and the symplectic calculation are mathematical proofs in the reader. They have not been fully translated into Lean. |
| `ST-B048-015` | not stated |  | `3-studies/memory-and-records/memory-from-composition 2/checks.md` : 27 | The general technique of identifying two words precisely when no surrounding distinguishes them belongs to classical syntactic semigroup theory. |
| `ST-B048-014` | not stated |  | `3-studies/memory-and-records/memory-from-composition 2/checks.md` : 13 | enumerates every one-copy extension map on one through seven states, with the initial state named zero, and checks the minima for all 2,556 distinct positive count pairs through 72. |
| `ST-B048-016` | 2026-12-12 |  | `3-studies/memory-and-records/memory-invariant/README.md` : 41 | If both stations fit in dimensions strictly below 2q, each has a q-dimensional block that works at every offset. These blocks alone realize the experiment. |
| `ST-B048-017` | 2026-12-12 |  | `3-studies/memory-and-records/memory-invariant/README.md` : 97 | Fewer directions can cost more memory when they lose their anticommuting partners. |
| `ST-B048-020` | 2026-12-12 |  | `3-studies/memory-and-records/memory-invariant/README.md` : 161 | The analytic arguments above are written proofs. |
| `ST-B048-018` | 2026-12-12 |  | `3-studies/memory-and-records/memory-invariant/README.md` : 21 | Both stations have fixed binary single-question detectors, no messages and no free shared randomness. Count every retained resource. |
| `ST-B048-019` | 2026-12-12 |  | `3-studies/memory-and-records/memory-invariant/README.md` : 157 | The open question is whether an arbitrary menu with κ≥n+2 can be implemented below 2^κ by general devices. The doubling proof alone cannot rule that out. |
| `ST-B049-001` | not stated |  | `3-studies/memory-and-records/minimum-recovery/adaptive/README.md` : 15 | This is an equality of optimal worst-case risks. A direct parity read has its own noise. Any two of the three coordinates work by relabelling. By **Obelisk.recovery_iff_constant_on_fibres**, any two r |
| `ST-B049-004` | not stated |  | `3-studies/memory-and-records/minimum-recovery/adaptive/README.md` : 66 | The fourth question relates only the first two bits. Its value changes because a policy can spend the remaining budget on the third bit depending on the evidence so far. The fixed-horizon theorem for  |
| `ST-B049-002` | not stated |  | `3-studies/memory-and-records/minimum-recovery/adaptive/README.md` : 11 | A fixed unknown pair of bits is interrogated n times. Each answer is independently flipped with known probability \(0<p<1/2\). A probe is chosen before its fresh error, with all past answers available |
| `ST-B049-005` | not stated |  | `3-studies/memory-and-records/minimum-recovery/adaptive/README.md` : 5 | Risk comparisons are separate statistical claims. Assumptions on the observer below define experiments. They make no claim about which experiment nature implements. |
| `ST-B049-006` | 2026-12-18 |  | `3-studies/memory-and-records/nist-recovery/alpha/costs/joint/discover/REPORT.md` : 55 | For a block z, the full vector Dz is an exact characterization of equivalence under all appends. Necessity follows by appending more copies of any i than either block's total weight. The unique majori |
| `ST-B049-007` | 2026-12-18 |  | `3-studies/memory-and-records/nist-recovery/alpha/costs/joint/discover/REPORT.md` : 59 | The equivalence relation is therefore exactly equality of Dz. Any additive rational record on the free multiset monoid is a matrix map. If it has fewer coordinates than rank D, its rational kernel con |
| `ST-B049-008` | 2026-12-18 |  | `3-studies/memory-and-records/nist-recovery/alpha/REPORT.md` : 5 | Given identical histories, any deterministic cone policy defines a classical tree by labeling each history with its chosen question and terminal guess. An exhaustive optimal tree contains that policy. |
| `ST-B049-009` | 2026-12-18 |  | `3-studies/memory-and-records/nist-recovery/alpha/costs/joint/discover/incremental/synthesis/Synthesis.md` : 16 | I ran the division above without giving the decoder weights, raw shots, or new sums. The scorer held those out for equality checks. It provided the selected new coefficient rows to the decoder. Findin |
| `ST-B049-010` | 2026-12-18 |  | `3-studies/memory-and-records/nist-recovery/alpha/costs/joint/discover/incremental/synthesis/final-read/learn/unseen/REPORT.md` : 5 | **Preserving distinctions transferred to a genuinely new task. Counting them equally missed which ones mattered.** Holding the known target B at its optimum, native Obelisk’s collision tie-break beat  |
| `ST-B049-011` | not stated |  | `3-studies/memory-and-records/Obelisk-Compulsory-Memory/README.md` : 20 | Then the set of encountered output pairs and the set of clean legal pairs are disjoint. In particular the encounter cannot restore both original operational states. |
| `ST-B049-013` | not stated |  | `3-studies/memory-and-records/Obelisk-Compulsory-Memory/README.md` : 61 | But \(E^2=I\) on the entire state space. Two applications return all registers, with no need for an erasure operation. |
| `ST-B049-012` | not stated |  | `3-studies/memory-and-records/Obelisk-Compulsory-Memory/README.md` : 13 | We require comparison symmetry **across the clean and encountered preparations**. |
| `ST-B049-014` | not stated |  | `3-studies/memory-and-records/Obelisk-Compulsory-Memory/README.md` : 73 | These are conditional results in a binary model with a common comparison symmetry. They do not derive the interaction law, the operational cut, or irreversible history from bare charge and otherness. |
| `ST-B050-001` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Copying.zip!forcing/refinement/README.md` : 3 | **The exchanges alone fail at a fixed label. There is an exact combinatorial repair.** Permit a proof after uniformly copying the contents of each bracket and the label. This identifies precisely the  |
| `ST-B050-002` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Copying.zip!forcing/bridges/README.md` : 3 | The sharpest reduction here concerns the exchange on signed collections. A label occurs once. Two yes-or-no distinctions at that label select the least rule up to reversing all its outputs. If the emp |
| `ST-B050-003` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Copying.zip!forcing/refinement/README.md` : 42 | Given that $kD\in R_z$, let $N(k)$ be the least positive number of internal copies guaranteed to work **simultaneously for every label and word**. |
| `ST-B050-004` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Copying.zip!forcing/refinement/README.md` : 86 | The earlier [conditional two-outcome Born formula](../reduction/Key.lean) uses this count. The result here explains which comparisons reach it. Deriving the signed record construction, the exchange, o |
| `ST-B050-005` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Copying.zip!forcing/bridges/README.md` : 102 | In the integer span of the moves, $k\Delta$ vanishes **exactly when** $2m$ divides $k$. This holds for either exchange alone and even for both together with $[0]=0$. |
| `ST-B050-006` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Grouping.zip!forcing/grouping/README.md` : 13 | Take three blocks at any one probe on either side of the comparison. Match the three individual labels at the reference in the first slot. The **three-block test** requires that if the original triple |
| `ST-B050-007` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Grouping.zip!forcing/grouping/README.md` : 15 | The test is necessary and sufficient for some recoding of the labels to detect silence exactly and combine replies by one law in both slots. |
| `ST-B050-009` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Grouping.zip!forcing/grouping/README.md` : 17 | Two-block tests fail in this general class, even with a working combination law at every probe. This lower bound concerns tests that transfer the silence of joined blocks across probes given matching  |
| `ST-B050-008` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Grouping.zip!forcing/grouping/README.md` : 11 | Assume reversible input blocks, a label for silence, silent self-comparisons and silent comparisons with the empty block on either side. Assume a reference that can produce every individual label in t |
| `ST-B050-010` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Grouping.zip!forcing/grouping/Grouping.tex` : 55 | The one-operator axiom concerns exchanges of ports. Either reading can be attached to the same derived record frame without changing any port exchange. The example rules out a universal inference for  |
| `ST-B050-011` | not stated |  | `3-studies/memory-and-records/Obelisk-Internal-History/README.md` : 10 | In particular, if order can ever be detected between A and B, a single mirror symmetry exchanging them while fixing C already suffices for this pair. |
| `ST-B050-012` | not stated |  | `3-studies/memory-and-records/Obelisk-Internal-History/README.md` : 5 | In the four-position binary model, assume that complete experiments are interchangeable under permutations of the three active names, and that reusable operations are reversible at the level of observ |
| `ST-B050-015` | not stated |  | `3-studies/memory-and-records/Obelisk-Internal-History/README.md` : 61 | [Lean log](check.log) covers the core equivalence, the order and quantitative implications, the four-position countermodel and the reversible comparison detector including its order blindness. [Exact  |
| `ST-B050-013` | not stated |  | `3-studies/memory-and-records/Obelisk-Internal-History/README.md` : 12 | Assume that a direct C is actually installed. For an active name q the visible update is translation \(x\mapsto x+q\) on \(V=\mathbb F_2^2=\{0,A,B,C\}\), with \(A+B=C\). The comparison \(B(x,q)\) is o |
| `ST-B050-014` | not stated |  | `3-studies/memory-and-records/Obelisk-Internal-History/README.md` : 32 | * The reversible four-position translations alone have full permutation symmetry and \(AB=C\) as maps on every input. With no intervention or record during execution, all later questions, including ad |
| `ST-B050-016` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v2/README.md` : 5 | **The absolute core is a failed congruence square.** Two reusable records share a current observation, one common context sends them to different observations, and every reusable implementation must r |
| `ST-B050-018` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v2/copies.md` : 11 | **Three distinguishable records are necessary and sufficient.** If the only standalone readout is binary, two of those records must have the same reading. |
| `ST-B050-020` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v2/checks.md` : 11 | The general ordered-pair argument, the graph bounds and the symplectic calculation are mathematical proofs in the reader. They have not been fully translated into Lean. |
| `ST-B050-017` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v2/core.md` : 102 | The theorem does not derive the initial distinction or the availability of composition. It says exactly what follows once both exist. |
| `ST-B050-019` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v2/symmetry.md` : 39 | If the three distinct inputs must be completely unordered, **no amount of internal memory** lets a deterministic machine choose one of the three marks equivariantly. |
| `ST-B050-021` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v3/core.md` : 95 | \text{the empty context and every finite right-context word give the same observation from \(x\) and \(y\)}. |
| `ST-B050-022` | not stated |  | `3-studies/memory-and-records/Obelisk-Memory-from-Composition-v3/core.md` : 103 | The theorem does not derive the initial distinction or the availability of composition. It says exactly what follows once both exist. Bare otherness permits a constant summary. |
| `ST-B050-023` | not stated |  | `3-studies/memory-and-records/Obelisk-Neutral-Records/README.md` : 67 | For the quantum application reorder the legs as \(\|s\rangle_p\|\bar s\rangle_q\). Tracing out either bank annihilates every \(\|s,\bar s\rangle\langle t,\bar t\|\) with \(s\ne t\). Thus the geometric res |
| `ST-B050-025` | not stated |  | `3-studies/memory-and-records/Obelisk-Neutral-Records/README.md` : 41 | Storing the input code attains equality. This proves a dimension cost. It does not say all coherent phases must be preserved. |
| `ST-B050-026` | not stated |  | `3-studies/memory-and-records/Obelisk-Neutral-Records/README.md` : 85 | The [Lean replay](check.log) verifies classical factorization, the one-pair matrix calculation, the contact algebra and its half-turn and two-bank consequences. The quantum support counting, memory bo |
| `ST-B050-024` | not stated |  | `3-studies/memory-and-records/Obelisk-Neutral-Records/README.md` : 5 | The conclusions below depend on the reader. We distinguish the full outgoing system, a detector invariant under one simultaneous reversal, and a specific geometric response obeying contact conditions. |
| `ST-B050-027` | 2026-12-13 |  | `3-studies/memory-and-records/Obelisk-Question-Histories.zip!forcing/question-histories/README.md` : 17 | Whenever $B(a,v)=1$, **every target is reachable**. For each requested $w$ take |
| `ST-B050-028` | 2026-12-13 |  | `3-studies/memory-and-records/Obelisk-Question-Histories.zip!forcing/question-histories/README.md` : 11 | Two profiles agree exactly when the sum of their starting histories belongs to the subgroup of translations preserving $C$. Thus the profile set is a binary vector space quotient. Every profile return |
| `ST-B050-030` | 2026-12-13 |  | `3-studies/memory-and-records/Obelisk-Question-Histories.zip!forcing/question-histories/README.md` : 37 | Thus retaining both answers requires and suffices to have **144 states**, or eight bits with fixed-width encoding. |
| `ST-B050-029` | 2026-12-13 |  | `3-studies/memory-and-records/Obelisk-Question-Histories.zip!forcing/question-histories/README.md` : 31 | The register wiring, seed, letter actions and acceptance are additional choices. The machine is an existence result for simulation. |
| `ST-B050-031` | not stated |  | `3-studies/memory-and-records/Obelisk-Self-Reference/minimum-recovery/origin/README.md` : 3 | **No.** The completed algebra determines what can be reconstructed from named objects. A given profile can be supplied as an original and also reconstructed from the others. The two descriptions can a |
| `ST-B050-033` | not stated |  | `3-studies/memory-and-records/Obelisk-Self-Reference/minimum-recovery/origin/README.md` : 72 | **Deletion theorem.** If $S$ is individually recoverable and its graph admits two colors, deleting **both** endpoints of any edge leaves the same full span. |
| `ST-B050-034` | not stated |  | `3-studies/memory-and-records/Obelisk-Self-Reference/minimum-recovery/origin/README.md` : 88 | The requirement alone does not force an odd cycle of originals. [Six.lean](Six.lean) verifies a six-cycle with a symmetry moving every nonzero profile, all six originals interchangeable, and every ori |
| `ST-B050-032` | not stated |  | `3-studies/memory-and-records/Obelisk-Self-Reference/minimum-recovery/origin/README.md` : 111 | The completed comparison algebra specifies neither the original set nor a law requiring minimal size or individual recovery. The numerical threshold answers a conditional minimization question. No tim |
| `ST-B050-035` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Transfer.zip!forcing/transfer/README.md` : 19 | At F, the blocks (G,G) and (GF,G) each reply (T²,T²), yet the wholes reply 1 and T⁴. |
| `ST-B050-038` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Transfer.zip!forcing/transfer/Transfer.tex` : 299 | \panel{pale}{\textbf{Rigidity.} Correct answers on all rectangles of at most four cells force the entire signed table on page 6 up to a single renaming of its five symbols. |
| `ST-B050-039` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Transfer.zip!forcing/transfer/Transfer.tex` : 270 | \panel{cream}{\textbf{No, in the specified circuit model.} Even a fixed expression with arbitrary constant programs, multiplication and inversion, supplied with any finite collection of \(n\)-th power |
| `ST-B050-036` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Transfer.zip!forcing/transfer/README.md` : 11 | The reference condition on page 2 says every possible reply can occur at one fixed probe. This holds for the two groups studied here. It is a hypothesis of the general criterion. |
| `ST-B050-037` | 2026-12-12 |  | `3-studies/memory-and-records/Obelisk-Transfer.zip!forcing/transfer/README.md` : 11 | Whether charge and otherness select the required silence tests remains open. The count is an integer, with no physical probability interpretation assumed. |
| `ST-B050-040` | not stated |  | `3-studies/memory-and-records/Obelisk-Visibility/visibility/README.md` : 3 | **Otherness can distinguish one answer pattern from another. It cannot distinguish a pattern from itself when only its status as a represented object changes.** Which objects can supply answers become |
| `ST-B050-041` | not stated |  | `3-studies/memory-and-records/Obelisk-Visibility/visibility/README.md` : 39 | **The least $k$ that determines the presence of $F$ for every conservative selection is three. The same records determine the presence of every profile. |
| `ST-B050-043` | not stated |  | `3-studies/memory-and-records/Obelisk-Visibility/visibility/README.md` : 94 | Merely XORing answers across the supplied objects also loses information. |
| `ST-B050-042` | not stated |  | `3-studies/memory-and-records/Obelisk-Visibility/visibility/README.md` : 75 | This is finite character orthogonality, with no probability assumption. The whole family of counts is informationally equivalent to the multiset of represented profiles here. It is therefore not legit |
| `ST-B050-044` | 2026-12-16 |  | `3-studies/memory-and-records/reciprocal-records/README.md` : 10 | In the finite binary model below, in dimensions 2 and every even dimension at least 6, the following conditions force each participant's local state to determine the **entire ordered input pair**. |
| `ST-B050-046` | 2026-12-16 |  | `3-studies/memory-and-records/reciprocal-records/README.md` : 52 | For $d=4$ the exact minimum is **30** local states. There are 120 ordered inputs. It is possible to know the sum and separate the roles while leaving four inputs per state. |
| `ST-B050-047` | 2026-12-16 |  | `3-studies/memory-and-records/reciprocal-records/README.md` : 94 | [check.py](check.py) independently builds the fixed-sum graphs for every sum in dimensions four and six and directly checks all 14,400 tests of the exceptional equality relation against the four-dimen |
| `ST-B050-045` | 2026-12-16 |  | `3-studies/memory-and-records/reciprocal-records/README.md` : 16 | The last condition is existential. No preferred probe, output value, stored copy, subsequent use, or goal of recovery is required. It is still a substantive restriction on the interaction. The theorem |
| `ST-B051-001` | not stated |  | `3-studies/memory-and-records/relational-memory/README.md` : 23 | The P outputs have identical distributions. So do the H outputs. The two columns of pairs have no entry in common. Thus under equal priors each participant alone has zero information about the history |
| `ST-B051-004` | not stated |  | `3-studies/memory-and-records/relational-memory/README.md` : 39 | Uniformity over the four H values instead wipes out all history information, even with the same reversible updates. |
| `ST-B051-005` | not stated |  | `3-studies/memory-and-records/relational-memory/README.md` : 48 | Consequently a record visible only in the pair is exactly a balanced flow with a nonzero net current. |
| `ST-B051-002` | not stated |  | `3-studies/memory-and-records/relational-memory/README.md` : 7 | Here we treat them as participants with separate access to their own final values. This partition is a modeling choice. There is no claim of a physical separation, or that bare otherness singles out t |
| `ST-B051-003` | not stated |  | `3-studies/memory-and-records/relational-memory/README.md` : 65 | The unconditional claim fails even inside this model. The necessity is conditional on the rule and preparation. Otherness by itself specifies no interaction, input law or partition. |
| `ST-B051-006` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/README.md` : 5 | **Keep the set of relationships that can never again raise the cost.** This is a canonical and minimal record for predicting the exact dimension β after arbitrary future additions in the |
| `ST-B051-009` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/README.md` : 54 | For an explicit witness start with nothing on the left and triple 1 on the right. Both cost 4. No set of up to four additions separates them. Adding triples **2, 4, 5, 10, 12** to both gives 4 on the  |
| `ST-B051-010` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/Size.md` : 5 | (1+o(1)) m log₂ m bits. |
| `ST-B051-011` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/Phases.md` : 9 | Any two inequivalent selections have a common separating continuation of at most **n−1 triples**, each involving at most four cells. |
| `ST-B051-007` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/README.md` : 7 | This answers a specific version of the invariant question. The number of cells, label addresses, all single-question calibrations and the universe U of allowed triples stay fixed. A future may add any |
| `ST-B051-008` | 2026-12-16 |  | `3-studies/memory-and-records/universal-record/README.md` : 85 | The exact invariant and its finite construction do not establish an efficient general algorithm. No priority claim is made. Extending the notion of future beyond adding compatible triples would requir |
