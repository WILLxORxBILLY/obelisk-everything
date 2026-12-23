# Study cards: obl-language

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list B052 -->
### obl-language/language-reference-01a288cc   (2026-12-18; from the session the folder code points to; no date in the text)
- **Asks:** What does each term of the Obelisk language mean, what inputs does it take, and where does it come from?
- **Shows:** A reference of 209 entries, each tagged: 9 Input, 52 Spec, 58 Source, 23 Derived, 62 Design, 5 Rust. One chain: case, question, profile, action, history, record, derivation. It restates recover(R,q): equal records on admissible cases force equal q. Worked example: storing q=x∧y alone fails under flips; x and y (two bits) are needed. [ST-B052-001] [ST-B052-004]
- **Status:** survey, no result of its own. It does not claim each entry is an independent primitive. [ST-B052-003]
- **Takes as supplied:** The model: items, bit, table D (symmetric, zero diagonal), positive edge, orientation and reference, preparation, actor and recipient, schedule, horizon. D may be entirely silent. [ST-B052-002]
- **Does not show:** Not a general parser; signatures are meanings and obligations. No claim that entries are independent primitives. No SAT-separating sequence is supplied; the entropy goal's universal bound is not proved. [ST-B052-003]
- **Builds on:** Obelisk v8 0.1 (SPEC.md, Rust, Lean), blueprint-01a288cc, force-complexity-01a288cc, derivation-audit-01a289f0, minimum-recovery/recursive-otherness, forcing (axiom, ChargeRefinements, ChargeGate, Native).
- **Links:** 12, 7, 9, 3, 10, 11
- **Open step:** yes. The comparison table alone leaves the order of turns open; schedule and actor/recipient roles are inputs, and choosing and scheduling new terms are separate obligations. [ST-B052-005]
- **Weight:** supporting. Derives nothing new, but states test, memory, state, cost and language in one typed vocabulary.

#### Reader of list B052: the line of argument

This one study is a dictionary laid over earlier work. It starts from a supplied table D that compares two items. Leaving one slot open gives a question. XOR of two answers gives new questions, then profiles, a pairing B and a turn. The record test (equal records, equal answers) decides recovery. Running the test over all later commands gives what must be kept. Paid AND gates give cost. Sections then keep the ternary port calculus, signed words and quantum vocabulary as separate models with explicit bridges. Throughout, it separates what a model supplies from what follows: order, actor, access and scheduling are not produced by the comparison table.

#### Reader of list B052: not read

Nothing on the reading list was left unread. Reference.md was read from line 1 to line 1376. The files it links to (v8 SPEC, blueprint, forcing Lean files, Rust sources) were not on the list and were not opened.

<!-- reading list B053 -->
### obl-language/rust-lean-review-01a288cc   (2026-12-18; date written in the root README's title; this card is part 1 of 3)
- **Asks:** Can Obelisk run in Rust with Lean, what must a compiler keep from the December 12 exchange language, and how did December 11-18 results develop?
- **Shows:** Keeping only the observation "is it o": exchange A needs 2 states, A and B 3, A, B and C infinitely many. A fork memory answering either next question keeps all 9 pairs. A fixed-width signed program cannot implement all exchange programs. Boolean functions translate into clean exchange terms. Two small Rust-Lean bridges run. Also a dated index of December 11-18 sessions and proofs. [ST-B053-001] [ST-B053-002] [ST-B053-005]
- **Status:** kernel-checked by the study's own account (new theorems, conditional on signatures); history parts not rerun. [ST-B053-001]
- **Takes as supplied:** The ternary exchange law, a proposal, with three distinct ports; a chosen menu of actions and one observation; for the fork, nine starting pairs and two scripted writes. [ST-B053-003]
- **Does not show:** No efficiency result, parser proof or closed reversible loop. No proof covers serialization, compiled code, process isolation or the whole Rust implementation. No full VM or speed claim. [ST-B053-004]
- **Builds on:** forcing/axiom (Axiom.lean, Unbounded), forcing/execution, forcing/computation, native/ (ob, Probe.lean, Results.md), obelisk-v7 core and readings, obelisk-core Swift engine, Canonicle, obelisk-v6 audit graph, minimum-recovery studies.
- **Links:** 9, 12, 13, 7, 10, 11, 14
- **Open step:** yes. The fork example assumes nothing about how an agent chooses its position, and the indexed studies report that charge and otherness alone do not force continuation, physical selection or which updates take place.
- **Weight:** central. From one law, the same observation costs 2, 3 or unbounded states as the menu grows; closes finite compilation.

#### Reader of list B053: the line of argument

The December 12 exchange law (a proposal) gives a term language. The new comparison asks what a finite implementation can keep from it. The answer depends only on the permitted actions: two exchanges leave three classes, a third forces unbounded memory. So a fixed-width signed program (the native prototype) is a special case, valid for declared inputs, questions and continuations. A compiler must justify each merge against those. The fork and approval examples repeat the same rule: state is what later permitted questions can tell apart, including permission to act. The rest of this part is a dated record. It reports that the December 11-12 packages matched their saved checks, that later results often end in "not forced without a further premise", and that an eight-day graph does not actually link session claims to proofs (zero formalizing edges from 276 session records).

#### Reader of list B053: not read

- The 24 Lean files: not read in full. Opened only compare-dec12/Orbit.lean, part of compare-dec12/Comparison.lean, and theorem lines of Probe.lean.
- dec13-18/Sessions.md, initial-lean/, languages/, native/, silence/: not on this part's reading list.
- Logs, programs and data files (.log, .tsv, .rs, .py, .wl, .ob): not opened, as the brief directs.
- Files linked outside the study folder: not opened.

<!-- reading list B054 -->
### obl-language/rust-lean-review-01a288cc, part 2 of 3: dec13-18/Sessions.md lines 1 to 1022   (2026-12-13 to 2026-12-18; the header of the file reads "December 13–18", and the dated extracts carry day numbers 13 to 18)
- **Asks:** None of its own. This slice is a dated index of short extracts from the final messages of about 40 working sessions on Obelisk, in the order of their threads.
- **Shows:** No result of its own. It lists, session by session, the claims each session reported. Themes in the extracts: otherness and what a record must keep; memory and reversibility; ports and exchange; quantum-memory bounds checked in Lean; binary x sign, the force theorem and P against NP. The file warns that some extracts were corrected later. [ST-B054-001]
- **Status:** survey, no result of its own. A navigation index; every extract is a session's own report. [ST-B054-001]
- **Takes as supplied:** The extracts are taken from original final messages; their truth is not rechecked here. The index is cut at line 1022, so the last sessions of the file are in part 3. [ST-B054-001]
- **Does not show:** That any extract is correct. It says extracts include "claims that were corrected later". Examples inside the slice: an earlier counterexample withdrawn as outside its model [ST-B054-005]; a Lean closure still open for all d [ST-B054-004].
- **Builds on:** The Codex session records named in each heading, the Lean files they cite, and the v6 and v7 repositories.
- **Links:** 7 (main); 10; 11; 3; 4; 9; 14; 15.
- **Open step:** no
- **Weight:** supporting. Useful as a map to where results sit; its sampled claims include a P=NP equivalence for the ternary exchange problem [ST-B054-002] and an open P versus NP [ST-B054-003], and no proof is given in this slice.

#### Reader of list B054: the line of argument

This slice is a map, not an argument. Read in order, the extracts show one pattern repeated in many threads. A session assumes otherness (two things differ) and a rule for recording answers. It asks whether a stated structure is forced: memory, a second sign, a clock, geometry, a next interaction. It then either derives the structure, builds a counterexample showing it is not forced, or finds the exact extra condition that forces it. Many extracts are negative ("otherness alone does not force...") followed by the exact condition that does. Several mark closure in Lean, some mark a theorem still open (the visibility horizon 2d+1 for all d), and one withdraws a counterexample [ST-B054-005]. The P against NP thread says the ternary exchange problem is in polynomial time exactly if P=NP, and that the force theorem leaves the question open [ST-B054-002, ST-B054-003]. The extracts are too short to check any proof.

#### Reader of list B054: not read

- `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` lines 1023 to 1440: outside this part (part 3 of 3).
- All other files of the study folder (README.md, Probe.lean, Table.lean and the sibling folders): outside this batch's reading list.
- The original Codex session files that the extracts link to: not in the collection reading list.

<!-- reading list B055 -->
### obl-language/rust-lean-review-01a288cc   (2026-12-18; date written in languages/README.md, matching the session code)
Part 3 of 3: the end of a session index, an older December 8 and 9 replay, a host-language choice, a boundary language, and a silence-composition note.
- **Asks:** How should Obelisk be programmed, and what is the smallest record that keeps every permitted future answer of a signed word or exchange program?
- **Shows:** Under a fixed two-sided action menu of rank r, exactly 1+r bits are needed and suffice; one action exposes any difference. Adding the X↔Z swap raises that to three actions. One fixed two-sided word action cannot reproduce a December 8 example. Commutator silence needs exactly one extra bit to compose. [ST-B055-001, ST-B055-004, ST-B055-005]
- **Status:** kernel-checked by the study's own account. Equivalence and one-bit repair in Lean; rank count and swap theorem written. [ST-B055-001]
- **Takes as supplied:** The sign reading, the action menu, an ordered phase convention and, for interference, a coherent implementation of J and W. [ST-B055-002]
- **Does not show:** No verified parser or binary. No general language ranking from timings. No claim that h is a measurable absolute phase. [ST-B055-003]
- **Builds on:** v7 Recovery.lean, Component.Equiv and Interface.lean; forcing/grouping and forcing/transfer; December 8 CoreInvariants.lean; the number-free core handoff; obelisk-target language study.
- **Links:** 12, 9, 7, 10, 13, 6, 14
- **Open step:** yes. It says how a real session acquires its position, and so its dynamics, is not inferred by any compiler from the four replies and must be supplied.
- **Weight:** supporting. Exact minimal-memory theorem with attaining decoder, but relative to a chosen menu and reading.

### obl-language/word-spectrum-01a288cc   (2026-12-18; date written in the text, search cut off December 18 at 08:32 Central)
- **Asks:** What counts as a different word: how many meanings can a stated observation distinguish, and where do the various counts of 56 come from?
- **Shows:** Three signed probes give 216 strings, at most 56 distinct likelihood functions (attained), spanning 20 dimensions; k letters give C(k+5,5) and C(k+3,3). Another 56 counts productive binary rules, narrowed to one by an added cyclic law. It tabulates 48 bounds and history counts. [ST-B055-006, ST-B055-009]
- **Status:** finite check by a program, reported. It rechecked the 56 polynomials and rule selection; other results are attributed. [ST-B055-008]
- **Takes as supplied:** Six signed letters, a source fixed through the word, conditionally independent answers; for rule selection, comparison symmetry and added laws. [ST-B055-007]
- **Does not show:** It did no builds of original projects; screening does not establish that every cited proof is valid. The 56 types stop at length three: there is no global cap. [ST-B055-008]
- **Builds on:** PAULI words/Proof.md and Words.lean; forcing, minimum-recovery, transport and definitions studies; v7 topological-twist; a November 14 session on operational states.
- **Links:** 9, 7, 3, 8, 10, 11, 12
- **Open step:** no.
- **Weight:** supporting. Shows exactly that the count of words depends on the permitted questions; mostly collects other studies' results.

#### Reader of list B055: the line of argument
Both studies apply one test: two histories may be merged only if no permitted later question separates them. The word study shows the count changing with the question: 56 likelihoods for repeated probes, unbounded classes for longer words, extra memory for signed return or ordered execution. The language study turns the same test into a compiler. A declared boundary of actions and a reading yields the smallest record, and widening the boundary can force back a distinction already discarded. A repair bit for composition is the same pattern. Neither derives which questions are permitted or which action happens next; both take these as supplied.

#### Reader of list B055: not read
Every file on the reading list was read in full (for Sessions.md, lines 1023 to 1441 only, as assigned; parts 1 and 2 belong elsewhere). Linked files outside the list, including all Lean, program, log and data files, were not opened. The session index lines are one-line summaries, some cut off with an ellipsis; their results were not checked.

<!-- reading list B056 -->
### obl-language/silent-seed-01a2915b   (2026-12-19; session of the folder code, started 2026-12-19 20:49; no date in the text)
- **Asks:** Can a zero junction pass a direction, can the word run without an outside script, and can a bounded start need unboundedly many states?
- **Shows:** Eight F19 crossings (a swap that turns one charge by another) relay q through a zero junction and restore the sender. Six comparisons plus one membership bit select them. Coupled to two projective directions, one binary reading has infinitely many necessary futures; t_i=i(i+3)/2; length-h windows number 1+floor((h+1)²/4). [ST-B056-001] [ST-B056-002]
- **Status:** written proof. Unboundedness by induction; star word and selector by reported finite search. [ST-B056-002]
- **Takes as supplied:** F19 admission in both directions, charges at fixed sites, a two-colour membership bit, rational projective port law, the star-to-directions coupling, exact precision. [ST-B056-003]
- **Does not show:** That passage must occur; no metric, quantum coherence or field equation; no coupling derived from incidence; no feedback from the two directions; fails under finite precision. [ST-B056-004] [ST-B056-005]
- **Builds on:** endogenous-01a2915b (Boundary.obl, Junction.obl); F18, F19; obelisk-v7 Primitives, PortAxiom, SharedPortMemory, Capacity.md (delta-20261217); overlap-order-01a2915b.
- **Links:** 11, 9, 5, 10, 8, 15
- **Open step:** yes. The contacts, carrier roles and fed-back outputs must still be admitted; the rule permits a crossing but does not make it happen.
- **Weight:** central. Counterexample to "zero blocks passage", plus exact unbounded future classes from a fixed seed.

### obl-language/obl-blueprint-20261220   (2026-12-20; date written in the text)
- **Asks:** What should the .obl language, its execution law, its selector and its permanent research record be?
- **Shows:** A proposed design. It argues: XOR trees give the row space; finite recovery is decided by fibres; no anonymous deterministic selector must pick one of two swapped senders; a table-loading machine realizes any finite query, yet a refusing law realizes no nonconstant one. A two-sender rule agrees in Rust and Lean on 6,075 cases. [ST-B056-006] [ST-B056-007] [ST-B056-008]
- **Status:** conjecture or proposal. "proposed baseline for ratification"; holds short written arguments and one finite check. [ST-B056-008]
- **Takes as supplied:** D1–D7 and F1–F22 as author text; finite ordered cases; an explicit encounter law, selector and invocation; full table access in the realization. [ST-B056-009]
- **Does not show:** Universal execution, unrestricted discovery, corpus-wide proof translation, machine-independent conformance; existing proofs not replayed; positive-crossing law not shown to implement the protocol. [ST-B056-010] [ST-B056-009]
- **Builds on:** ArkenOS D/F register; fundamental-9d56c052; obelisk-v8; Observatory-01a289a3; house-29203; concordance-full-29078; active-01a2915b; its appendices (implementation, outside, pinned).
- **Links:** 12, 11, 13, 9, 7, 10, 14
- **Open step:** yes. Static comparison and transition rules admit both stopping and continuing histories, so what causes an invocation, and who supplies it, is left open.
- **Weight:** supporting. Mostly design and audit; the anonymity obstruction and the refusing-law countermodel are exact.

#### Reader of list B056: the line of argument

Silent-seed gives a worked case: a permitted crossing moves a direction through a zero junction, yet a rival word of equal cost shows the start does not fix the word. A current comparison panel plus one bit can select the word; repeated finite selection is periodic, and growth comes only from the attached exact directions. The blueprint, one day later, generalizes the same gap: algebra fixes what can replace what, not what is enacted or selected. Its pinned appendix lists silent-seed as evidence. Both end on the same open step, admission and invocation. One cross-check done here by algebra: the blueprint's window count 1+H+floor((H−1)²/4) equals silent-seed's 1+floor((h+1)²/4), for the same map (x+1,y−1) or (0,x+1).

Other exact blueprint items: a complete pooled answer about a four-entry table hides 81 ownership patterns (7 extra bits). Its appendix reports from source reading that a repeated line can certify a false shared port, and that a negative `encode` certificate drops width and budget.

#### Reader of list B056: not read

Every file on the reading list was read in full, including Encounter.lean. Not opened: the data, log, program, .obl and receipt files in both folders, and files outside the two folders that they cite.

<!-- reading list B057 -->
### obl-language/obl-final-20261220   (2026-12-20; date written in Report.md)
- **Asks:** What must a record keep, a release reveal, and an inquiry do, so that promised future operations stay possible?
- **Shows:** One test covers record and release. Pairwise preservation plus symmetry gives only identity and the turn x+B(a,x)a. A successful public binary inquiry is constant-reply preparations then one split. (T,P') has exactly P's distinctions. Task 85 costs two requests to answer, three to keep both contacts ready, six to restore. [ST-B057-001, 002, 003]
- **Status:** kernel-checked by the study's own account. Also written proofs (locality on trees) and finite searches. [ST-B057-003]
- **Takes as supplied:** A domain, probes, outcome equality, two values; for A1 a separated alternating space and symmetry; for A2 an accepted obligation. [ST-B057-004]
- **Does not show:** That anything occurs or progresses; not every conversation was read; no identity or hardware recreation. [ST-B057-005]
- **Builds on:** obl-blueprint-20261220, obl-settlement-20261220, obl-reconciliation-20261220, obl-a1-a2-derivation, ArkenOS D7, F12, F22, Grand150.
- **Links:** 11, 7, 9, 10, 12, 13, 4, 15
- **Open step:** yes. A1 only says what can happen; acting needs an accepted obligation, and tied plans stay open unless a promised future use picks one.
- **Weight:** central. Derives the turn from symmetry, fixes the form of public inquiry, proves state conservation, and gives exact costs.

### obl-language/obl-reconciliation-20261220   (2026-12-20; date written in Blueprint.md)
- **Asks:** When can one message serve several readers, and what should a continuing expression remember, select and release?
- **Shows:** A common legal message exists exactly when no same-view, different-answer pair falls in one forced-equal class; finite alphabets are a graph colouring. Three ownership rows admit no common label of any size. In 62 banks trusted storage needs 87 bits. Two counts of 56 have no reversal-compatible bijection. [ST-B057-006, 007, 010]
- **Status:** kernel-checked by the study's own account (release theorem); much else finite checks and proposals. [ST-B057-006]
- **Takes as supplied:** The disclosure ceiling, selection objective (worst remaining size, then price), persistence policy and language release are proposals. [ST-B057-008]
- **Does not show:** That static comparison enacts anything (it says it does not); complete archive reading; parser fidelity; cross-host migration. [ST-B057-009]
- **Builds on:** obl-blueprint-20261220, obl-settlement-20261220, Pass62, BlindSpots62, ActiveObservatory, F22, v8, the 32-word dictionary.
- **Links:** 7, 9, 13, 12, 11, 6
- **Open step:** yes. An admitted external event creates an opportunity, a stated rule selects from the visible menu, ties abstain; a third party's readiness can change the choice.
- **Weight:** central. Exact release criterion on any domain; its selection rule is replaced by obl-final.

### obl-language/obl-settlement-20261220   (2026-12-20; from the folder name, no date in the text)
- **Asks:** Under guarded positive crossing on a chain, is the adjacent block record the exact minimal state at every length?
- **Shows:** Yes. Every fully merged block reaches a solid frame (all neighbours compare positive) and has full endpoint span. So the adjacent block record is exactly the minimum language quotient for every n under the guarded, position-named F19 rule. [ST-B057-011]
- **Status:** written proof. "The audited proof of the all-length endpoint lemma"; no finite search. [ST-B057-013]
- **Takes as supplied:** Formal basis over F2, alternating B (degeneracy allowed), crossing (x,y) to (x+y,x) only on positive pairs. [ST-B057-012]
- **Does not show:** Anything beyond the guarded, position-named rule; a silent swap or another guard is outside it. [ST-B057-011]
- **Builds on:** AdjacentQuotient.md in the same folder; the parent's induction and triangular invariant.
- **Links:** 9, 11, 5
- **Open step:** no.
- **Weight:** central. All-length proof by a triangular form and descent; closes the minimal-state question for this rule.

### obl-language/language-crosswalk-29078   (2026-12-19; session of the folder code)
- **Asks:** Which source answers which question about what .obl must preserve?
- **Shows:** Agreement depends on the promised output: two charge-experiment histories, FCE and CFE, have the same total charge and different central marks, so identifying them passes for charge alone and fails with the mark. F22 gives state update; enactment stays open. [ST-B057-014, 016]
- **Status:** survey, no result of its own. "A source audit" with no new build. [ST-B057-017]
- **Takes as supplied:** The charge experiment assumes restart, substitution and terminal readout. [ST-B057-015]
- **Does not show:** Which .obl terms and boundary permissions supply those operations; no conformance claim. [ST-B057-015, 017]
- **Builds on:** ArkenOS D1-D7 and F1-F22, blueprint-01a288cc, fundamental-9d56c052, v8 spec, charge-bridge-29078, live-29078.
- **Links:** 12, 7, 11, 14
- **Open step:** yes. State update follows from a legal action, but enacting an arbitrary generated query is left open.
- **Weight:** routine. A map of sources with one clear D4 example.

### obl-language/reground-29199   (2026-12-19; session of the folder code)
- **Asks:** Which claims about .obl follow from its stated sources without temporal words?
- **Shows:** The record (XOR, AND) of two bits has three values, exactly the sums 0,1,2, the unordered pair. With b(x)=a(Tx) for a supplied involution T, all invariant probabilities agree on the mean of a exactly when that record is constant. The actual type-5 readings leave the whole interval [1/2,1]. [ST-B057-019, 018]
- **Status:** written proof; four Lean results reported for the half-adder statements. [ST-B057-019]
- **Takes as supplied:** The involution and stationarity; D4 needs a specified target and domain. [ST-B057-020]
- **Does not show:** Orientation of the mixed pair; any law of occurrence or selection from comparison; a full manual reading of the rollout. [ST-B057-021]
- **Builds on:** ArkenOS D4, D6, D7, F2, F11, F12, F14, F20; frozen recovery theorem; law-29199/Orbit.obl.
- **Links:** 3, 7, 10, 11
- **Open step:** yes. It states that comparison alone supplies neither a law for what can happen nor a mechanism for autonomous selection.
- **Weight:** supporting. Small exact criterion that replaces time or random phase with an explicit symmetry premise.

### obl-language/arkenos-source-3e80   (2026-12-11; session of the folder code)
- **Asks:** What does a free constant one change in the exact shared AND cost?
- **Shows:** Zero-Row Theorem: cost without a free one equals cost with it after appending an all-zero test case, C0(P,T)=C1(P+,T+), impossibility included. With probes on every nonzero n-bit vector, the constant-one answer costs 0 ANDs with a free one and exactly n-1 without. [ST-B057-022, 023]
- **Status:** kernel-checked by the study's own account (elimination direction in Lean), with a written degree proof. [ST-B057-022]
- **Takes as supplied:** Nonempty jointly available Boolean probe bank, finite domain and target list; only AND gates are charged. [ST-B057-024]
- **Does not show:** Preservation of derivation trees or intermediate values; the added row is no runtime probe or new state. [ST-B057-025]
- **Builds on:** F17 register, ArkenOS transcript, compose-audit-3e80/Strict.lean.
- **Links:** 10, 3
- **Open step:** no.
- **Weight:** central. Exact reduction of one cost to another plus a sharp n-1 separation; short and general.

### obl-language/native-formation-3e80   (2026-12-11; session of the folder code)
- **Asks:** Which state generates all four states, must anything act there, and how large is a reversible replay?
- **Shows:** No update sends a nonzero state back to z, while words from z reach all four, so z is the unique generator. Under the symmetry the only legal fixed actor at z is a, giving silence. 57+28=85 words are pairwise separate, so 85 dimensions are needed; permutations achieve 85 through depth 56. [ST-B057-026, 027]
- **Status:** kernel-checked by the study's own account: 29 judgments, ten Replay theorems, bounds with 60 axiom checks. [ST-B057-027]
- **Takes as supplied:** One fixed reversible update per actor, no fresh environment, exact visible labels through length 56, only z supplied. [ST-B057-028]
- **Does not show:** Enlargement if the domain is only the recurrent triangle; that an active move executes; hidden-state crossing under full silence. [ST-B057-029, 030]
- **Builds on:** formation-3e80 (Formation.lean, interactive atlas), Obelisk.recovery_iff_constant_on_fibres.
- **Links:** 11, 9, 12, 15
- **Open step:** yes. A deterministic policy respecting the symmetry stays silent at z, and the existence of an active transition does not compel execution.
- **Weight:** supporting. Matching lower and upper bounds and an exact symmetry obstruction, on one specific three-actor table.

### obl-language/fundamental-9d56c052   (not stated; it names a 2026-12-19 ledger)
- **Asks:** Can .obl be a closed 32-word deterministic language with certificates and hardware output?
- **Shows:** A specification of 32 words with value domains, exact rules and least-witness choices, plus Rust compiler, Lean certificates and quantum and circuit emitters. Reports 81 certificate theorems over five examples. XOR alone cannot form AND. P versus NP is left conditional on a PanelCost.J 1 lower bound. [ST-B057-031, 034]
- **Status:** kernel-checked by the study's own account: four Lean modules, zero custom axioms; determinism is specified. [ST-B057-032]
- **Takes as supplied:** A fixed case order, declared carriers and ports; a line needs two distinct ends. [ST-B057-033]
- **Does not show:** Any P/NP separation. Parser fidelity to Lean is not proved here. [ST-B057-034]
- **Builds on:** obelisk-v7 PanelCost and Asymptotic, pnp-cycle5..7, word-memory-01a288cc, v8 disposition ledger.
- **Links:** 12, 10, 6, 7
- **Open step:** no.
- **Weight:** supporting. The reference surface for the language; mostly definitions and collected results from elsewhere.

### obl-language/obl-a1-a2-derivation   (not stated; preserved by obl-final of 2026-12-20)
- **Asks:** What forces the turn (A1), and when does a view force a choice (A2)?
- **Shows:** If an action may only leave x or add a, and preserves B on all targets, the selector is zero or B(a,x): the F18 turn is the unique nonidentity map. A one-bit instrument answers q exactly when it equals q XOR a constant on the class. Preserving one comparison forces nothing. [ST-B057-035, 037]
- **Status:** kernel-checked by the study's own account (selector equivalence, with bilinear identities as hypotheses). Amendment "pending author choice". [ST-B057-035]
- **Takes as supplied:** F2 comparison, F8 bilinear extension, and the leave-or-add restriction. [ST-B057-036]
- **Does not show:** Occurrence from values; any commitment to seek questions without a supplied goal. [ST-B057-038]
- **Builds on:** D6 amendment, F2, F8, F18, F19, obl-reconciliation-20261220 decisions 03, 04, 16.
- **Links:** 11, 4, 7
- **Open step:** yes. A value specifies no event; a rule that a service is or is not invoked is an extra premise.
- **Weight:** superseded. obl-final derives the leave-or-add restriction from symmetry instead of assuming it.

#### Reader of list B057: the line of argument

The base is D7: XOR free, AND paid, and recovery meaning equal records never give different answers. arkenos-source prices the constant one exactly. reground shows what the XOR-AND record keeps. fundamental writes the 32-word surface.

On motion, a1-a2 derives the turn under an assumed restriction; obl-final removes that assumption using symmetry. EndpointSpan proves the minimal state of guarded crossing at all lengths, and obl-final uses it for locality.

reconciliation applies the same test to several readers and gets an exact release criterion. obl-final joins record, release, inquiry and custody, and replaces reconciliation's split-first selection rule.

native-formation, reground, crosswalk and obl-final agree on one limit: comparison says what can happen, not that it does. Acting needs a further premise.

#### Reader of list B057: not read

- All Lean files (.lean) in every listed study: not opened; no card statement depends on a quoted Lean statement. Theorem statements come from the prose.
- All data, log, program, .obl, JSON, TSV and HTML files: excluded by the brief.
- Linked documents outside the reading list (for example AdjacentQuotient.md, obl-blueprint-20261220, ArkenOS spec files): not on the list.
- Every file listed under "Read in full" was read completely.

<!-- reading list B058 -->
### obl-language/obl-complete-edition   (2026-12-20; date written in the study's text)
This card covers part 1 of 3: Blueprint.md, the technical chapters.

- **Asks:** What must a .obl implementation preserve, reveal and keep possible, so one finite calculation can be answered, checked, released and continued?
- **Shows:** Preserving B and commuting with symmetries fixing visible a forces identity or the turn x+B(a,x)a. A public binary inquiry succeeds exactly by common constant-reply preparations, then one decisive split. Under reversible requests, transcript plus final state keeps exactly the initial distinctions. Task 85: 2 requests answer, 3 keep both contacts, 6 restore. [ST-B058-001, ST-B058-002]
- **Status:** conjecture or proposal. A design review; inner theorems are Lean-linked, other bounds finite searches. [ST-B058-004]
- **Takes as supplied:** A domain, probes, how outcomes are distinguished, two-valued outcomes, access, action law, resource model and progress obligation. A symmetric, self-silent comparison. [ST-B058-003]
- **Does not show:** A verified compiler, the minimax lower bound, device capture, universal determinism of the historical code, or that any interaction occurs. No owner authorized the sample transfer. [ST-B058-004, ST-B058-005]
- **Builds on:** D1-D7 and F1-F22 (F23-F24 withdrawn); obl-a1-a2-derivation; obl-final-20261220; obl-settlement-20261220; obl-reconciliation-20261220; obl-implementation-edition; house-29203; Observatory-01a289a3; Grand150; fundamental-9d56c052; obelisk-v8.
- **Links:** 12, 13, 11, 9, 7, 10, 3, 14, 15
- **Open step:** yes. A turn is only a conditional transition; progress needs an accepted obligation, a unique viable act then forces the choice, several leave a set, and algebra alone cannot force enactment.
- **Weight:** central. Joins exact theorems on the turn, inquiry form, completeness and state conservation, with countermodels.

#### Reader of list B058: the line of argument

A supplied comparison gives XOR; a paid product (AND) plus a unit gives every query constant on indistinguishable cases, or a twin pair refutes it (section 4). One test, "equal records, equal answers", then judges representation, state, audience and action. Symmetry forces identity or the turn, but no occurrence (6). Under a whole-transcript disclosure ceiling, a public inquiry is preparation plus one split (6, 8). The future promised decides which of two equal answers to use (8). Reversibility makes transcript and final state equivalent to the initial state, which prices resumption after loss: two private bits for task 85 (9). Section 10 asks whether those bits can be acquired in time: order 12 needs up to 10 requests, order 21 up to 9. Erasure minima go 87, 100, 102 private bits for zero, one, two lost columns. The rest is engineering contract: determinism, records, proof admission, release gates.

Caution for the account: the 2, 3, 6 lower bounds rest on external searches; native and Lean checks cover the upper constructions (section 8).

#### Reader of list B058: not read

- README.md was read (not required). Adder.lean was read (34 lines).
- Complete.md, Coverage.md, Decisions.md, Foundations.md, Implementation.md, Worked.md: not on this part's list (other parts of the study).
- Adder.obl, output/, and all linked sibling studies, Lean files, logs and programs outside this folder: not opened, so no linked proof or check was inspected.

<!-- reading list B059 -->
### obl-language/obl-complete-edition   (2026-12-20; date written in the text, line 1697; part 2 of 3: Complete.md lines 1 to 2984)
- **Asks:** From one comparison between items, what follows for language, inquiry, memory and interaction, and what must still be supplied to build it?
- **Shows:** One test (equal records need equal answers) covers compression, inference and memory. With full comparison preservation and no extra reference, actor-only motion is identity or the actor's turn. Public binary inquiry is constant-reply preparations then one decisive request. Request transcript plus final state keeps exactly the initial behavioral distinctions, given reversible requests. Task 85 costs, at worst, 2 requests to answer, 3 to keep both contacts, 6 to restore the frame. [ST-B059-001, ST-B059-002]
- **Status:** kernel-checked by the study's own account. Core theorems cite Lean; lower bounds by search; design proposed. [ST-B059-004]
- **Takes as supplied:** A symmetric, self-silent comparison with a witnessed positive pair; aligned readings; AND as a paid resource; execution law, admission and accepted obligation. [ST-B059-003]
- **Does not show:** No forced enactment. Lean checks do not prove the compiler, the minimax lower bound or a live device. Production, authority and physical claims stay closed. [ST-B059-004, ST-B059-005]
- **Builds on:** the register D1-D7 and F1-F22 (F23-F24 withdrawn); obl-a1-a2-derivation; obl-settlement-20261220; obl-reconciliation-20261220; obl-final-20261220; obl-implementation-edition; fundamental-9d56c052; obelisk-v8.
- **Links:** 12, 7, 9, 11, 10, 13, 3, 4, 6, 14, 15
- **Open step:** yes. The algebra gives only a conditional transition; progress needs an added commitment (proposed: an accepted obligation), and whether enactment follows from a deeper foundation stays open.
- **Weight:** central. It joins the chain in one text, with exact theorems, countermodels locating each premise, and finite optima.

#### Reader of list B059: the line of argument
A witnessed positive pair and XOR give four local profiles, neutrality and, with the comparison extended to sums, an alternating form. XOR alone is linear, so AND is added and priced. Recovery (equal records, equal answers) then gives force, derivation and finite completeness on supplied readings. Applied to all futures it gives state and memory (F21, F22). Adding a comparison-preservation and symmetry premise fixes the turn; the crossing keeps the ordered product. A countermodel shows the equations force no occurrence, so admission, duty and selection are separate. Selection then works backward from the obligation: keep only moves whose every reply can still finish. This replaces split-the-most-uncertainty-first; task 85 shows the promised next use picking between two equally good inquiries. Reversible requests give the conservation law, which prices what a successor must hold, and task 85 adds the price of acquiring it before loss. The later sections turn this into a build design, gates and decisions still needing an owner.

#### Reader of list B059: not read
- Complete.md lines 2985 to 3215: outside this reading list.
- The study's other files (Adder.lean, Adder.obl, Blueprint.md, Coverage.md, Decisions.md, Foundations.md, Implementation.md, README.md, Worked.md, output/pdf): not on this list.
- Files that Complete.md links to (Lean, .obl, JSON and other studies): not on this list, so no linked proof or receipt was checked.

<!-- reading list B060 -->
### obl-language/obl-complete-edition   (2026-12-20; date written in the study's text, Complete.md line 1697 and Blueprint.md line 3, "20 December 2026 · Private design review · Implementation edition"; this card is part 3 of 3)
- **Asks:** What follows from a supplied comparison, what needs extra premises, how much can a three-input adder be cheapened, and what can a first implementation trust?
- **Shows:** Adder: direct carry uses 2 products; `a XOR ((a XOR b) AND (a XOR c))` uses 1; 0 is impossible. Sum plus carry needs 2 bits; also keeping a needs 3; all inputs need 8 labels. Elsewhere: expository chain, 18 invariants, 20 decisions, 32 words, and a source audit finding backend discrepancies. [ST-B060-001, ST-B060-004]
- **Status:** kernel-checked by the study's own account, for the adder identity and lower bound only; the rest is exposition, proposals and audit. [ST-B060-001]
- **Takes as supplied:** Items, a binary comparison with self-silence, reciprocity and a positive witness; the three readings together; separately, controlled products, execution, selection and progress laws. [ST-B060-002]
- **Does not show:** No general proof that accepted source is translated correctly, no secure migration between owners, no enforcing production service; whether positivity alone gives the comparison conditions. [ST-B060-003, ST-B060-002]
- **Builds on:** obl-implementation-edition (TwoTap, 99 reviews, graph), obl-final-20261220 (A1 Rigidity.lean, A2 First.lean, custody, Task 85), obl-blueprint, obl-settlement, obl-reconciliation-20261220, obl-a1-a2-derivation, Grand150, fundamental-9d56c052, gamma-compose, obelisk-v8, the ArkenOS register.
- **Links:** 7, 3, 4, 9, 10, 11, 12, 13, 14.
- **Open step:** yes. It recommends an accepted obligation to progress (act once a mandate and a permissible solution exist) and a viability-first choice of action; both are proposed, and whether enactment follows from deeper premises is open. [ST-B060-005]
- **Weight:** supporting. A compact restatement of the chain with one small exact lower bound; no new general theorem in this part.

Other points in this part, in the study's terms:
- The turn rigidity claim (only identity or the actor's turn survive full comparison preservation and the named symmetry) is stated as a conditional theorem; its proof is in obl-final-20261220.
- The guarded crossing (move only on a positive pair) has a three-step cycle; the fixed-actor turn has a two-step cycle.
- Audit counterexamples: a line witness with A=B reports a junction that C does not share; a failed `encode` export drops width and budget; a 64 by 64 form of 32 edge blocks has 2^64 profiles, more than a u64 holds. These are read from source, without a run.

#### Reader of list B060: the line of argument
This part sits on top of other editions. Its foundation chapter orders the premises: a supplied comparison gives queries; XOR (`other`) gives the linear layer; AND (`change`) is an added paid resource; one test (equal records need equal answers) gives recovery, force and state; running anything needs further laws of admission, choice and progress. The adder shows the three separate questions on eight rows: value, cost, and what a record keeps. The decision register and audit turn this into rules to adopt and gaps in the code. The general results it cites (A1, A2, custody) are proved elsewhere and should be carded from those studies.

#### Reader of list B060: not read
- `Implementation.md` lines 13 to 123 were not opened separately; a diff shows they equal Complete.md lines 3018 to 3128, which I read (only a trailing blank line differs).
- `Blueprint.md` and Complete.md lines 1 to 2984: not in this list (other parts); only searched for date strings.
- `Adder.obl`, `Adder.json`, logs, scripts, `output/pdf`: data and program files. `Adder.lean` was read whole.
- Sibling studies and linked outside paths: not in this list. No proof was rerun.

<!-- reading list B061 -->
### obl-language/obl-implementation-edition   (2026-12-20; date written in the study's text)
- **Asks:** How should `.obl` be built so that a calculation's question, answer, limits, proof, disclosure and next use can all be checked by another process?
- **Shows:** A bounded private build plan. Keep only differences that promised futures, disclosure and continuation need. Task 85: one bit costs two requests to answer, three to keep both contacts ready, six to restore the frame. Resuming needs two private bits; with two public requests, order 21 fits seven private requests for a right or unconstrained checkpoint, order 12 needs eight, a left guarantee is impossible at seven. [ST-B061-001, ST-B061-002]
- **Status:** conjecture or proposal. Design proposal; finite Python, Rust and Lean checks; lower bounds computational. [ST-B061-004]
- **Takes as supplied:** A case domain, probes, how outcomes differ, two-valued outcomes, access and cost model, the accepted obligation, and A1's symmetry hypotheses. [ST-B061-003]
- **Does not show:** No proof of the compiler; the TwoTap Lean checks miss the minimax lower bound and any live device. No pilot, deployment or release authorized. No universal interpreter in the authored language. [ST-B061-004]
- **Builds on:** ArkenOS register D1–D7, F1–F22 (F23–F24 withdrawn); obl-final-20261220 (Rigidity, First, Conservation, Futures); obl-settlement-20261220; obl-reconciliation-20261220; obl-a1-a2-derivation; obl-blueprint-20261220; house-29203; Observatory and Grand150 studies.
- **Links:** 12, 11, 9, 7, 10, 13, 3, 14
- **Open step:** yes. A1 gives only a conditional transition; an accepted obligation with a unique viable first act forces it, several viable acts leave a set needing arbitration fixed beforehand, and self-enactment stays open.
- **Weight:** supporting. Joins exact results proved elsewhere into one acceptance test; its own new result is a finite bound on task 85.

Also stated in the text, with proofs or checks it points to (useful for the account):
- A1: preserving all comparisons and commuting with every preserving involution that fixes a visible actor a allows exactly identity or the turn T_a(x) = x + B(a,x)a (Blueprint section 6, Rigidity.lean).
- Public binary inquiry: success exactly when a common constant-reply preparation is followed by one request whose reply is the answer or its complement (section 6, First.lean).
- Reversible requests: transcript plus final state keeps exactly the initial behavioral distinctions (section 9, Conservation.lean).
- Negative results: task 63 needs five public transcripts with two private labels although counting suggests four [ST-B061-005]; scoring by worst remaining support can pick the wrong question (section 6).

#### Reader of list B061: the line of argument
This edition is a junction, not a new root. It starts from the query calculus (XOR `other`, AND `change`, the test R → Q: equal records never go with different answers). It adds supplied things one at a time: probes, a symmetry hypothesis that leaves identity or the turn, an accepted obligation that turns a transition into a duty, an audience limit, and a price. The same test then runs over later requests (memory), over readers (release), and over paid steps (resuming after loss). Task 85 is the worked example that joins these. The theorems rest on sibling studies and their Lean files; the new finite work is the acquisition bound and the TwoTap circuit. It says plainly that nothing in the static premises makes any request occur.

#### Reader of list B061: not read
- `TwoTap.lean`: only theorem lines listed by search (first part), not read through; the text relies on it only as a finite check.
- `TwoTap.obl` and `output/`: program and data files, not on the reading list.
- Files linked from the text outside this folder (sibling editions, ArkenOS, receipts, logs, database): not on the reading list. Several files the README names (index.html, evidence.sqlite, scripts, logs) are not in this folder.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-B052-001` | 2026-12-18 |  | `3-studies/obl-language/language-reference-01a288cc/Reference.md` : 3 | A case is one possible situation. A question reads it. A profile says how a question answers across probes. An action changes a state. A history records what happened. A record retains what an authori |
| `ST-B052-004` | 2026-12-18 |  | `3-studies/obl-language/language-reference-01a288cc/Reference.md` : 21 | Take complete cases xy = 00, 01, 10, 11. Ask q=x∧y with permitted commands flip x and flip y. Reading x=0 forces q=0. Reading x=1 leaves two answers. With both inputs present, change(read(x),read(y))  |
| `ST-B052-003` | 2026-12-18 |  | `3-studies/obl-language/language-reference-01a288cc/Reference.md` : 1278 | These are JSON requests to the Rust bootstrap. The mathematical signatures elsewhere describe meanings and obligations. They are not a general parser. |
| `ST-B052-002` | 2026-12-18 |  | `3-studies/obl-language/language-reference-01a288cc/Reference.md` : 186 | The model supplies D(u,v)=D(v,u) and D(u,u)=0. Distinct items can compare silently. These assumptions alone admit an entirely silent table. |
| `ST-B052-005` | 2026-12-18 |  | `3-studies/obl-language/language-reference-01a288cc/Reference.md` : 17 | Start at profile a with B(a,b)=1. Turn by a, then b, and the state goes a → a → a⊕b. Reverse the schedule and it goes a → a⊕b → b. Each transition is deterministic. The comparison table alone leaves t |
| `ST-B053-001` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/compare-dec12/README.md` : 3 | **Use the December 12 exchange terms as the source language and the newer boundary declarations to specify what an implementation must preserve.** A fixed-width signed program is a useful implementati |
| `ST-B053-002` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/README.md` : 22 | Thus any memory that answers both possible next questions must be injective on all nine pairs. Storing the pair attains nine states and supports every subsequent sequence by update. |
| `ST-B053-005` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/compare-dec12/README.md` : 36 | [No finite record](Orbit.lean#L83) can preserve all these answers. The proof uses neither a numerical chart nor unrestricted new constants. At horizon 2N primitive steps at least N+1 states are requir |
| `ST-B053-003` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/compare-dec12/README.md` : 18 | The [one-axiom study](../../forcing/axiom/README.md#L28) describes the law as a proposal. I have not assumed that bare otherness uniquely selects it, that its nondegenerate models have exactly the his |
| `ST-B053-004` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/compare-dec12/README.md` : 54 | This is a representability result, with no efficiency guarantee, proof of the Python parser, or construction of a closed reversible loop that discards old inputs. |
| `ST-B054-001` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 3 | Short extracts are navigation aids, including claims that were corrected later. The main and fork conversations are grouped by thread. |
| `ST-B054-005` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 144 | I missed the Four-Cell Theorem. It closes the transfer gap within its stated model. My previous counterexample does not satisfy that model. |
| `ST-B054-004` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 207 | The all-\(d\) lower-bound construction remains unformalized, so I have not closed \(H(d)=2d+1\) in Lean. |
| `ST-B054-002` | 2026-12-13 |  | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 964 | No. We proved that Obelisk’s ternary exchange problem is solvable in polynomial time exactly if \(P=NP\). |
| `ST-B054-003` | 2026-12-13 |  | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 971 | The force theorem leaves \(P\) vs. \(NP\) unresolved. It proves that, for every encoded formula, the switch is forced false exactly when the |
| `ST-B055-001` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/native/Results.md` : 17 | Two words have identical observations after all allowed futures exactly when their h and every aₜ·b agree. In particular one step always suffices to expose an initially invisible difference if it is e |
| `ST-B055-004` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/initial-lean/README.md` : 56 | Consequently **no assignment of p0 to one fixed two-sided word action can reproduce these replies using the word alone**, even if p1 may read an arbitrary integer function of that word. |
| `ST-B055-005` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/silence/README.md` : 26 | Thus exactly one extra bit is necessary and sufficient given the full reply. |
| `ST-B055-002` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/native/Results.md` : 5 | Supply h as the sole observation and a fixed menu of always permitted actions W ↦ LWR. Arbitrary finite sequences, including the empty one, are legal. |
| `ST-B055-003` | 2026-12-18 |  | `3-studies/obl-language/rust-lean-review-01a288cc/native/Results.md` : 100 | The smallest outstanding proof obligation for backend verification is to prove that elimination reconstructs each requested row and that each serialized read and flip mask implements its equation. |
| `ST-B055-006` | 2026-12-18 |  | `3-studies/obl-language/word-spectrum-01a288cc/README.md` : 24 | The six multiplicities add to k. Scalar multiplication forgets their order. At the allowed source with numerators (5,7,11,19,17,13) over 24, the centered squared norm is 25/48. Unique prime factorizat |
| `ST-B055-009` | 2026-12-18 |  | `3-studies/obl-language/word-spectrum-01a288cc/README.md` : 66 | Exactly one productive rule survives. It returns x XOR y on positive comparison and zero otherwise. Cyclic cancellation is an added law. |
| `ST-B055-008` | 2026-12-18 |  | `3-studies/obl-language/word-spectrum-01a288cc/README.md` : 95 | Screening does not establish that every proof is valid or that deleted or unavailable sessions were recovered. Counts repeat across forks, so a repeated transcript adds no independent proof. |
| `ST-B055-007` | 2026-12-18 |  | `3-studies/obl-language/word-spectrum-01a288cc/README.md` : 13 | The alphabet is X+, Y+, Z+, X−, Y−, Z−. The source setting is held fixed throughout the word. Answers are conditionally independent given the setting and the supplied questions. |
| `ST-B056-001` | 2026-12-19 |  | `3-studies/obl-language/silent-seed-01a2915b/Study.md` : 7 | An admitted F19 crossing can move a pre-existing independent direction through an initially zero junction and restore the sender. This falsifies the claim that the zero alone forbids passage. There is |
| `ST-B056-002` | 2026-12-19 |  | `3-studies/obl-language/silent-seed-01a2915b/Study.md` : 7 | Coupling an event of this finite system to two exact projective directions gives a bounded initial description whose single binary reading has infinitely many necessary futures. Finite precision or an |
| `ST-B056-003` | 2026-12-19 |  | `3-studies/obl-language/silent-seed-01a2915b/Study.md` : 9 | The last is a construction using the existing exchange realization and a supplied coupling. There is no inference from incidence to that particular coupling. |
| `ST-B056-004` | 2026-12-19 |  | `3-studies/obl-language/silent-seed-01a2915b/Study.md` : 139 | There is no deduction of a metric, quantum coherence or a gravitational field equation from the bit count. The unifying statement is operational. |
| `ST-B056-005` | 2026-12-19 |  | `3-studies/obl-language/silent-seed-01a2915b/Study.md` : 25 | Can it **relay** a direction incident elsewhere? Yes, given admission of the contacts. The stronger claim that such passage must occur is refuted by the rival and the blocked rule. |
| `ST-B056-006` | 2026-12-20 |  | `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md` : 305 | An anonymous deterministic selector f must respect relabeling. Then f(v)=f(σv)=σf(v). Neither individual sender is fixed. There is no such selector obliged to return exactly one of them. |
| `ST-B056-007` | 2026-12-20 |  | `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md` : 298 | Take the identical static bank and a law that declines every delivery, returning one fixed reply for every request. A nonconstant q cannot occur as a residual in that machine. |
| `ST-B056-008` | 2026-12-20 |  | `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md` : 20 | For a proposed two-sender interaction, Rust and Lean agree byte for byte on 6,075 cases, including 416 unresolved anonymous ties and 976 accepted actions that leave the mathematical support unchanged. |
| `ST-B056-009` | 2026-12-20 |  | `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md` : 296 | This construction deliberately spends complete access to the table. A finite Boolean multiplexer for a valid one-hot request e is XORᵢ(eᵢ AND q(xᵢ)). Validation, recording the delivery and the trigger |
| `ST-B056-010` | 2026-12-20 |  | `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md` : 629 | The fresh Rust and Lean checks apply only to the new two-sender model. Existing proofs and compiler runs were examined through source and stored evidence. |
| `ST-B057-003` | 2026-12-20 |  | `3-studies/obl-language/obl-final-20261220/Report.md` : 127 | A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q or its com |
| `ST-B057-004` | 2026-12-20 |  | `3-studies/obl-language/obl-final-20261220/Report.md` : 30 | To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. |
| `ST-B057-005` | 2026-12-20 |  | `3-studies/obl-language/obl-final-20261220/Report.md` : 101 | A1 gives a conditional transition. Progress needs a further commitment. |
| `ST-B057-006` | 2026-12-20 |  | `3-studies/obl-language/obl-reconciliation-20261220/Release.md` : 15 | A legal message exists with an unrestricted alphabet if and only if no conflict has its two ends in one forced class. |
| `ST-B057-008` | 2026-12-20 |  | `3-studies/obl-language/obl-reconciliation-20261220/Blueprint.md` : 23 | The historical record does not authorize adopting my objective, disclosure ceiling, persistence policy or all of the compatibility syntax as foundational laws. |
| `ST-B057-009` | 2026-12-20 |  | `3-studies/obl-language/obl-reconciliation-20261220/Blueprint.md` : 141 | Thus the strong implication from static comparison to automatic enactment fails. Intrinsic progress under further motivated assumptions remains a research question. |
| `ST-B057-011` | 2026-12-20 |  | `3-studies/obl-language/obl-settlement-20261220/foundations/EndpointSpan.md` : 29 | Thus every fully merged block admits a reachable solid frame and has full endpoint span. The adjacent block record is exactly the minimum language quotient for every n under this guarded, position-nam |
| `ST-B057-013` | 2026-12-20 |  | `3-studies/obl-language/obl-settlement-20261220/foundations/EndpointSpan.md` : 3 | The proof works in the formal basis over F₂, including degenerate alternating B. It uses no fixture or finite search. |
| `ST-B057-012` | 2026-12-20 |  | `3-studies/obl-language/obl-settlement-20261220/foundations/EndpointSpan.md` : 5 | A frame is **solid** when every neighboring comparison is positive. A legal crossing R on a positive pair is (x,y)↦(x+y,x), with inverse R². |
| `ST-B057-017` | 2026-12-19 |  | `3-studies/obl-language/language-crosswalk-29078/Language.md` : 24 | This crosswalk is a source audit. It makes no new build or conformance claim. |
| `ST-B057-015` | 2026-12-19 |  | `3-studies/obl-language/language-crosswalk-29078/Language.md` : 18 | The experiment assumes restart, substitution and terminal readout. The conditional measurement costs stand. It has yet to be shown which .obl terms, realizations and boundary permissions supply those  |
| `ST-B057-019` | 2026-12-19 |  | `3-studies/obl-language/reground-29199/Read.md` : 30 | Its three values distinguish exactly the possible sums 0,1,2. A record R determines K iff it determines the integer sum. There is no decoder of the first input on the full domain. |
| `ST-B057-020` | 2026-12-19 |  | `3-studies/obl-language/reground-29199/Read.md` : 34 | Supply an involution T on a finite nonempty domain and set b(x)=a(Tx). |
| `ST-B057-021` | 2026-12-19 |  | `3-studies/obl-language/reground-29199/Read.md` : 9 | explicitly requires a law for what can happen, and a selection mechanism for autonomous execution. Static comparison alone supplies neither. |
| `ST-B057-022` | 2026-12-11 |  | `3-studies/obl-language/arkenos-source-3e80/Read.md` : 9 | Append a single test case ★ where every probe and every requested output is zero, keeping all actual cases unchanged. |
| `ST-B057-024` | 2026-12-11 |  | `3-studies/obl-language/arkenos-source-3e80/Read.md` : 7 | Let P be a nonempty bank of jointly available Boolean probes on a finite case domain. Let T be a finite list of required Boolean outputs. Charge one per shared binary AND. |
| `ST-B057-025` | 2026-12-11 |  | `3-studies/obl-language/arkenos-source-3e80/Read.md` : 31 | The transformation preserves truth tables on the supplied cases. It can change the derivation tree and intermediate values. |
| `ST-B057-027` | 2026-12-11 |  | `3-studies/obl-language/native-formation-3e80/Proof.md` : 37 | Thus 85 total dimensions suffice. A separate visible four-label register needs 28 auxiliary levels since 28 mutually orthogonal witnesses share label c. |
| `ST-B057-028` | 2026-12-11 |  | `3-studies/obl-language/native-formation-3e80/Proof.md` : 25 | Use a fixed reversible update per actor with no fresh environment, exact visible labels after every word of length at most 56 and only z supplied initially. |
| `ST-B057-032` | not stated |  | `3-studies/obl-language/fundamental-9d56c052/README.md` : 16 | All four modules verify via `lean -j1 -DwarningAsError=true` with zero custom axioms and zero `sorryAx`: |
| `ST-B057-033` | not stated |  | `3-studies/obl-language/fundamental-9d56c052/DICTIONARY.md` : 20 | Every finite realization domain `case([x_0, ..., x_{N-1}])` carries a fixed linear index order `0 .. N-1`. |
| `ST-B057-034` | not stated |  | `3-studies/obl-language/fundamental-9d56c052/README.md` : 43 | `ClassP ≠ ClassNP` remains **strictly conditional** on a superpolynomial `PanelCost.J 1` lower bound. |
| `ST-B057-035` | not stated |  | `3-studies/obl-language/obl-a1-a2-derivation/Findings.md` : 13 | Either f is zero or f=b. Both work. This derives the F18 turn as the unique nonidentity map within these constraints, even allowing arbitrary nonlinear selectors. |
| `ST-B057-036` | not stated |  | `3-studies/obl-language/obl-a1-a2-derivation/Findings.md` : 9 | With the additional F2 comparison assumptions and F8 bilinear extension, fix an actor a. Assume the intervention can only leave a target x alone or add a to it. |
| `ST-B057-038` | not stated |  | `3-studies/obl-language/obl-a1-a2-derivation/Findings.md` : 31 | A standing commitment to seek questions without a supplied goal is a further foundational choice. |
| `ST-B058-001` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Blueprint.md` : 26 | Let a formulation say which differences must survive, which differences may be revealed, and which future operations must remain possible. Compile the smallest adequate record, inquiry and release for |
| `ST-B058-002` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Blueprint.md` : 323 | Require preservation of B between **every pair** of targets. Require F to commute with each comparison-preserving involution that fixes a. |
| `ST-B058-004` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Blueprint.md` : 719 | The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. |
| `ST-B058-003` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Blueprint.md` : 66 | To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. |
| `ST-B058-005` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Blueprint.md` : 576 | Algebra alone therefore cannot entail automatic enactment. A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, |
| `ST-B059-001` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Complete.md` : 1730 | With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn. Nontriviality selects the turn. Admission, order and occurrence require more. |
| `ST-B059-002` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Complete.md` : 2064 | **Theorem. A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q |
| `ST-B059-004` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Complete.md` : 2413 | The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. |
| `ST-B059-003` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Complete.md` : 1747 | The comparison model below starts with a witnessed positive pair, symmetry and self-silence. Deriving the latter two from bare existence would be an additional result. |
| `ST-B059-005` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Complete.md` : 2270 | Algebra alone therefore cannot entail automatic enactment. A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, |
| `ST-B060-001` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Foundations.md` : 751 | The required carry on those four rows is 0, 0, 0, 1. It fails the test. **Zero products are impossible under this input contract. One is sufficient.** A supplier that already provides the carry has ch |
| `ST-B060-004` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Implementation.md` : 93 | For the identical ordered case rows `R=[0,1,1,0]`, `q=[0,0,1,1]`, the Fundamental `covers` kernel scans first index then second and returns collision `(0,3)`. v8 pushes the first conflict encountered  |
| `ST-B060-002` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Foundations.md` : 56 | Whether positivity alone can ultimately account for reciprocity, self-silence and binary comparison is a deeper theoretical question. The current mathematical development explicitly assumes them. |
| `ST-B060-003` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Foundations.md` : 1474 | A general proof that all accepted source is translated correctly, secure migration between independent owners, and a production service that enforces all permissions remain engineering work. |
| `ST-B060-005` | 2026-12-20 |  | `3-studies/obl-language/obl-complete-edition/Foundations.md` : 1086 | That is a proposed law of the live architecture. Whether enactment itself ultimately emerges necessarily from a deeper foundation remains open. |
| `ST-B061-001` | 2026-12-20 |  | `3-studies/obl-language/obl-implementation-edition/Blueprint.md` : 11 | Compute in `.obl` over what the participant can actually know, check the exact claim under explicit premises, admit only actions whose every possible reply leaves a way to finish, then commit the evid |
| `ST-B061-002` | 2026-12-20 |  | `3-studies/obl-language/obl-implementation-edition/Blueprint.md` : 669 | Both preserve four possible futures per answer. Both therefore require four extra labels in the worst case. With two public and seven private requests, 21 works for a right or unconstrained checkpoint |
| `ST-B061-004` | 2026-12-20 |  | `3-studies/obl-language/obl-implementation-edition/Blueprint.md` : 719 | The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. |
| `ST-B061-003` | 2026-12-20 |  | `3-studies/obl-language/obl-implementation-edition/Blueprint.md` : 66 | To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. |
| `ST-B061-005` | 2026-12-20 |  | `3-studies/obl-language/obl-implementation-edition/Blueprint.md` : 614 | Eight classes and two private labels suggest four public transcripts might suffice. **Task 63 needs five.** Even a numerically adequate encoding can be impossible with the available actions. This is t |
