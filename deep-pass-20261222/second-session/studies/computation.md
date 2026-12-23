# Study cards: computation

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list B002 -->
### computation/force-complexity-01a288cc   (2026-12-18; session start date, the text covers Dec 11 to 18 2026)
- **Asks:** What did the December work define: a language of questions, forcing, and costs? Which complexity results survive, and which need correction?
- **Shows:** A question is a function on realizations. For finite S, "S proves b" equals "b is in the double complement of S" equals equal records never give different answers [ST-B002-002]. P = NP holds exactly when some m has E_m = 0 (the fair-pair uncertainty over the first m polynomial tests). Force equivalence settles neither side [ST-B002-003]. [ST-B002-001]
- **Status:** written proof, with one correction: the nonuniform-circuit theorem is valid but vacuous [ST-B002-004]
- **Takes as supplied:** Standard P, NP definitions; the earlier Lean files; countable enumeration of clocked programs. The report itself reran no proof [ST-B002-005].
- **Does not show:** A uniform efficient search rule, a general uniform bound, or one encoding for all claims. Zero collisions on a sample prove nothing about all inputs [ST-B002-005].
- **Builds on:** Cohen.lean, ForceSwitch.lean, OneOther.lean, Perp, Calculus, Asymptotic, PanelEntropy, PanelCost, HC4Nine, the Dec 17 full-chain report; observer/README.md (eight-state tours, two-contact decoder).
- **Links:** 7, 10, 9, 8
- **Open step:** yes. It asks what one rule can keep through successive interactions: a record rule with few classes per layer that preserves viability.
- **Weight:** central. It joins the criterion for forced answers to the price of forming them, and records a failed route (nonuniform exhaustion).

### computation/bsd-reading-01a2913b   (2026-12-19; session start date)
- **Asks:** A long arithmetic manuscript is read as data. Which pure structures in it carry over to exact recovery of wiring from readings, without a metric or clock?
- **Shows:** For a three-direction frame, six ordered readings plus four exchange readings recover any homogeneous quadratic response on the 2x2 operator [ST-B002-006]. Four extra tests are necessary [ST-B002-007]. On N endpoints, exact fixed panels have 2, 9, 20, 35, 54 splits for N = 4, 6, 8, 10, 12 (the report's table). The reading notes (P001 to P841) each give a transfer.
- **Status:** written proof, with finite checks by a program, reported. Lean file covers the decoder and exchanges.
- **Takes as supplied:** Ordered Majorana endpoints in fixed vacuum parity, a supplied adjacency order, an aggregate interval score. Difference measurements count as extra experiments [ST-B002-006].
- **Does not show:** Anything about the source manuscript's own theorem. Its results do not rest on it [ST-B002-008], and no independent check of every lemma was made [ST-B002-010]. A smaller record fails off the pairing family [ST-B002-009].
- **Builds on:** frontier-01a290db, whole-board-01a290db, Distinctions.lean, ExteriorField.lean, Majorana pairing files; the reading notes P001 to P841 (each: proof steps, one invalid inference, one transfer).
- **Links:** 4, 11, 6, 9
- **Open step:** yes. It asks which record can serve as the next participant: the signed matching survives each braid and parity measurement; the full span grows with k replies.
- **Weight:** central. An exact inverse (four extra readings, split-by-split lower bounds) and an exact record hierarchy are rare in this collection.

### computation/riemann-flow-01a2913b   (2026-12-19; session start date)
- **Asks:** Can a record of exterior readings fix the count of off-line zeros of the completed zeta function, and can a signed finite-band record control periodic Navier-Stokes?
- **Shows:** For samples tending to infinity with divergent reciprocal sum, the largest count of negative directions in the matrix of mixed readings equals the number of distinct zeros right of the critical line [ST-B002-011]. Navier-Stokes blow-up is equivalent to infinitely many budget-doubling stages ending in finite time [ST-B002-013]. A 7-mode field family has 128 fields and 16 states.
- **Status:** written proof; finite check by a program, reported (48 interval pivots all positive). Not formalized in Lean. Neither problem is resolved [ST-B002-015].
- **Takes as supplied:** The classical factorization of xi, the H1 continuation result, Fourier geometry of the torus, and controlled sign or phase interventions for the recovery part.
- **Does not show:** Positivity of every prefix for xi (the open step) [ST-B002-012]. Finite data cannot decide it [ST-B002-014]. Exclusion of finite accumulation of stages is also open.
- **Builds on:** selection-01a2913b, Recovery.lean, frontier-01a290db; classical results by other authors cited in the text.
- **Links:** 14, 7, 9, 15
- **Open step:** no.
- **Weight:** supporting. The index theorem and the exact stage equivalence are real equivalences, but each only restates the open problem.

### computation/selection-01a2913b   (2026-12-19; session start date)
- **Asks:** When a four-state record advances by cyclic addition instead of XOR, how large must the hidden environment be, and how much of the history can be read from it?
- **Shows:** Minimum environment dimension is 2 for XOR, 2^n for cyclic addition with one use each, 2^k with k single uses, and 1 with two uses [ST-B002-016]. Every perfect one-use realization keeps the even/odd distinction [ST-B002-017]. Only the last parity is recoverable in every implementation. A phase of an eighth root of unity is forced [ST-B002-018].
- **Status:** written proof; Lean covers the support argument given the zero-entry implication. Finite checks by a program, reported [ST-B002-020].
- **Takes as supplied:** Fixed-order gate slots, a calibrated Bell basis, fixed complex gates, a closed-system count of the environment.
- **Does not show:** Priority, an external physical law, arbitrary quantum operations from the boundary, or contact without an enabling relation [ST-B002-019].
- **Builds on:** frontier-01a290db (Cycle.md), bsd-reading-01a2913b, origin-survival Shared.md.
- **Links:** 9, 11, 5, 15
- **Open step:** yes. It says which encounter's distinction a next contact can read: the spare pair's response, fixed by the two code subspaces.
- **Weight:** central. It gives exact minima, a clean lower bound, and a negative result (no real four-dimensional circuit, whatever the use count).

### computation/hc4-one-01a29159   (2026-12-19; session start date)
- **Asks:** For directed Hamiltonian-cycle parity on four vertices, how many products are needed once the two historical nine-product near misses share their first eight?
- **Shows:** Given all eight common products for free, at least six more products are needed. Any implementation keeping the common ordered prefix costs at least 14, and retaining all nine of either candidate costs at least 15; the unrestricted interval stays 9 to 14 [ST-B002-021]. Key steps: signed sum 100 is divisible by 4 but not 8 [ST-B002-022], and one product kills a gate [ST-B002-023].
- **Status:** kernel-checked by the study's own account, but only the elimination step; HC4 values are hypotheses checked by program [ST-B002-024]
- **Takes as supplied:** The December recursion model (Rec.lean), the 258-input witness set, the established edge order and masks, and the finite checks [ST-B002-024].
- **Does not show:** The unrestricted cost (still 9 to 14), or that a probe count alone is a gate bound.
- **Builds on:** PanelCost.lean, Recursive.lean, HC4Nine.lean, the full-chain report, the December correction.
- **Links:** 10, 7
- **Open step:** no.
- **Weight:** supporting. An exact conditional lower bound with a tight construction, but it does not close the unrestricted interval.

#### Reader of list B002: the line of argument
The five studies form one thread about what a record fixes and what that costs. The force study states the logic: a question follows from a record exactly when equal records never give different answers. It prices answers with entropy and paid gates, and it keeps a correction. HC4-one then supplies a hard price: at least six more products given the shared eight. The BSD reading and the selection study treat records physically. The first shows which extra readings recover a response, with exact panel sizes and a growing record span. The second shows that carrying costs 2^n dimensions, that only the last parity is universally readable, and that real circuits fail. Riemann-flow applies the same recovery question to two outside problems. Each yields an exact equivalence that restates the open step. None closes a problem.

#### Reader of list B002: not read
- `bsd-reading-01a2913b/proof/Probe.lean`, `selection-01a2913b/proof/Probe.lean`, and the three HC4 Lean files: not opened; the text states their theorems and I copied no Lean statement.
- No data, log or program files were opened. Every other listed file was read in full.

<!-- reading list B003 -->
### computation/pnp-resume-01a29159   (2026-12-18; latest date written in the study's text, whose entries start 2026-12-12)
- **Asks:** What do the P versus NP threads actually establish, and does any checked result supply a separation of the two classes?
- **Shows:** P = NP exactly when the two classes have the same annihilators; with a supplied NP-complete language and exhausting P panels, exactly when some stage has zero residual entropy. [ST-B003-002] A whole continuation record costs 3^n−n−1 crossings, but one supplied continuation can stay cheap. [ST-B003-003] The Cycle 18 list computation is correct, yet not tied to a circuit. [ST-B003-004] A hidden sign decodes with zero AND gates. [ST-B003-005]
- **Status:** negative result. No separating sequence is found; the Cycle 18 closure is narrower than its title. [ST-B003-001, ST-B003-004]
- **Takes as supplied:** An NP-complete language and exhausting P panels in the StandardComplexity machine model; for the observer, a stated eight-state tour encoding. [ST-B003-002, ST-B003-005]
- **Does not show:** No checked result gives the sequence or growing family needed to separate the classes. The decoding count excludes dynamics, controller, preparation, sensing and storage costs. [ST-B003-001, ST-B003-005]
- **Builds on:** StandardComplexity.lean (asymptotic orthogonality), PanelCost and PanelEntropy, Cycles 7 and 14 to 18, multi-cut-complexity, the HC₄ studies, force-complexity-01a288cc.
- **Links:** 10, 7, 8, 9, 11, 3
- **Open step:** yes. A hidden distinction that picks the next encounter, chosen inside the controller, becomes recoverable from the visible record that encounter produces.
- **Weight:** central. An exact two-way reformulation, plus counterexamples showing that degree, Walsh and cut routes stop short of separation.

### computation/commutation-elimination   (2026-12-17; written in README line 3)
- **Asks:** Which extra compatible triples can never change the minimum local dimension β under any future addition, and can every competing commutation form be eliminated exactly?
- **Shows:** The free triples form a canonical record. Two parity bits per fundamental dependency decide whether a rival form can stay alive while the calibration form fails; independent wedge constraints then remove the rest. The four-cell example has five inputs, 22 additions, and β from 16 to at least 32. At most 2^k branches, with k bounded by n(2n−1). [ST-B003-006]
- **Status:** written proof. Four Kernels, Two Charges, Competing Forms theorems; finite program checks reported. [ST-B003-006, ST-B003-008]
- **Takes as supplied:** The fixed Obelisk experiment with all future additions from U; for all-price claims, a completed word table giving the order bound. [ST-B003-007]
- **Does not show:** Worst-case polynomial time and unrestricted all-price elimination are unproved. The identity gives records, not actual intermediate prices after every future. [ST-B003-009, ST-B003-008]
- **Builds on:** the earlier beta-relations Native Rank argument, the Future Closure Theorem, the direct-record package, Contract.md.
- **Links:** 9, 10
- **Open step:** no.
- **Weight:** central. An exact canonical record from local tests, fixed-parameter cost, and a complete result for all 1,596 double deletions.

### computation/completeness-pnp-cycle2   (not stated; no date in the text or the reading list)
- **Asks:** In the second completeness cycle, which AND-gate lower-bound routes survive: multi-cut reuse, orbit 9222, HC₄ with nine gates, quadratic reuse, and the standard-class bridge?
- **Shows:** Free XOR hashing lets a 3-AND conjunction reach full rank 16 across all three cuts at m=12, so cut rank alone cannot force superlinear size. [ST-B003-010] Lean excludes any nine-gate hc4 circuit with kernel dimension at least 3. [ST-B003-011] Lean gives MC(tri2) ≤ 8. [ST-B003-012] The bridge to P ≠ NP is conditional. [ST-B003-014]
- **Status:** kernel-checked by the study's own account. Lean theorems with standard axioms; orbit-9222 charts and censuses are Python only. [ST-B003-011]
- **Takes as supplied:** The formal-chart zero-correction-kernel model for orbit 9222; for the bridge, an NP language with superpolynomial slice cost or outside the sign class. [ST-B003-013, ST-B003-014]
- **Does not show:** No 7-AND impossibility for tri2; hc4 regimes d=0, non-uniform d=1 and general d=2 stay open. No separation of P from NP. [ST-B003-012, ST-B003-014]
- **Builds on:** Cycle 1, StandardComplexity, PanelCost, SignCircuitCut, TripleCutRank and SQS, the Lane3 frontier duality.
- **Links:** 10, 7, 9
- **Open step:** no.
- **Weight:** supporting. Exact finite bounds and a conditional bridge; the main cut-rank route is shown insufficient on its own.

### computation/hc4-clever-fix   (not stated; no date in the text or the reading list)
- **Asks:** How few readings of the same fixed Walsh spectrum give every parity decision for an unknown shift, when the target is unknown or known at acquisition?
- **Shows:** Unknown target: 14 readings suffice and 13 cannot, even with nonlinear two-input decoders. [ST-B003-015] Known target: six readings for 57 parities, seven for the six unit parities. [ST-B003-016] The six unit parities cannot come from the first two observations of an exact six-reading tree. [ST-B003-018]
- **Status:** finite check by a program, reported. Python bounds; Obelisk checked 63 minima and 63 pairs separately. [ST-B003-019]
- **Takes as supplied:** The same 64 shifts, Walsh bit and free decoder as hc4-native-repair; costs are counts of observations of the unknown shift. [ST-B003-017]
- **Does not show:** The whole 14-reading set was not searched in one Obelisk invocation; circuit cost of generating spectra is not counted. [ST-B003-019, ST-B003-017]
- **Builds on:** hc4-native-repair.
- **Links:** 7, 10
- **Open step:** no.
- **Weight:** supporting. An exact count by exhaustive finite check, but only for this catalog.

#### Reader of list B003: the line of argument
These four studies all ask what a record, a reading or a gate must carry, and each gives an exact answer only under stated limits. The pnp-resume audit fixes the target: P differs from NP exactly when one sequence of opposite-answer pairs defeats every fixed polynomial test, and no checked result supplies it. It also finds that a whole continuation record is exponentially costly while one continuation need not be. The cycle-two reports then test cost routes on explicit functions. Cut rank fails against free XOR hashing. The nine-gate kernel route for HC₄ closes only part of the branches. The hc4-clever-fix study is a small exact count in the same Walsh setting: 14 readings when the target is unknown, six or seven when known. The commutation-elimination study is separate in subject but similar in spirit. It decides exactly which future additions cannot change a minimum price, with an order certificate for the general case. None of the four closes the separation question. The strongest exact results are the equivalence and the canonical record.

#### Reader of list B003: not read
- Lean files not opened, because no theorem statement had to be copied: pnp-resume-01a29159/FilterOnly.lean, HC4D0Cycle18.lean, context/Check.lean, context/Indicator.lean, context/Standard.lean, orthogonality/Audit.lean; and the seven Lean files of completeness-pnp-cycle2 (FeedbackRankFibre, MultiCutReuse, Top3AndSQS, Orbit9222Walsh, HC4Cycle2, QuadraticReuseAndBargZemor, UnifiedComplexityDuality).
- Files the texts point to but the list did not include (data, logs, programs, JSON, HTML): not opened.
- Every file under "Read in full" was read from first line to last.

<!-- reading list B004 -->
### computation/hc4-cubic-mixing   (2026-12-22; archive date, no date in the text)
- **Asks:** Can circuits that share products across the six slices still copy every cubic test of H, so that the cubic rank tests cannot give a lower bound?
- **Shows:** Yes. With Q(z)=z₀z₁+z₂z₃+z₄z₅ and a shear a=z+Lr, b=a+r, H+Q(a)Q(b) has z-degree at most two, for each of 2^36 matrices L, at cost at most seven ANDs. A nine-AND circuit matches all 1,280 cubic entries and 651 variation ranks, yet differs from H on 1,948 inputs. The older spectral test catches it. [ST-B004-001, ST-B004-003]
- **Status:** written proof | finite check by a program, reported. Python checks tables, ranks and cover; "No Lean proof is claimed." [ST-B004-005]
- **Takes as supplied:** The coordinates and cost model of hc4-frontier-cut: Boolean ANDs, with free XOR, constants and reuse. [ST-B004-002]
- **Does not show:** No exclusion of every nine-product circuit. The tests look at one scalar output without charging products separately. [ST-B004-004]
- **Builds on:** hc4-frontier-cut; multi-cut-complexity/hc4-kernel-and-scaling (HC4Nine.lean cycle masks).
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. An exact counterexample: it shows the cubic rank route to a lower bound fails, and it supplies the 18-set cover reused by hc4-residual-audit.

### computation/hc4-frontier-cut   (2026-12-22; archive date, no date in the text)
- **Asks:** If a circuit may use every Boolean function of the six pair differences r for free, how many ANDs does directed Hamiltonian parity on four vertices still need?
- **Shows:** At least six ANDs. Any circuit spending five products only on r costs at least eleven, so that strategy cannot give nine or ten. Proof: of 651 four-direction spaces, none has variation rank at most one (315 have rank 2, 336 have rank 4), while a three-product output has rank at most one. A decoy with eight products passes every coordinate rank test yet is not H (1,936 outputs differ). [ST-B004-006, ST-B004-009, ST-B004-008]
- **Status:** written proof | finite check by a program, reported. "has not been formalized in Lean". [ST-B004-011]
- **Takes as supplied:** Free XOR, constants, reuse and arbitrary functions of r; the earlier bounds of 9 below and 14 above. [ST-B004-007]
- **Does not show:** The unrestricted cost stays at 9 to 14. It is an obstruction to one lower-bound method; P versus NP remains open. [ST-B004-010]
- **Builds on:** multi-cut-complexity/hc4-kernel-and-scaling (HC4Nine.lean); obelisk-frontier hcfour (HC4Fourteen.lean); hc4-one-01a29159.
- **Links:** 10
- **Open step:** no
- **Weight:** central. A finite exact bound with a counterexample showing that dimension counting fails; hc4-cubic-mixing and hc4-residual-audit depend on it.

### computation/hc4-native-repair   (2026-12-22; archive date, no date in the text)
- **Asks:** What is the exact price, in Walsh readings, of recovering which of the 64 affine shifts of H is present?
- **Shows:** One decision costs two readings, since no single reading is nonconstant (952 distinct columns, all degree two). Joint recovery of all 64 shifts costs six readings (frequencies 19,26,37,44,81,103). Among joint sets of six, at most ten decisions keep cost two, achieved by 23,30,85,135,1079,308. [ST-B004-014, ST-B004-015, ST-B004-016]
- **Status:** finite check by a program, reported. Global bound checked in optimal.py; the native kernel replays each request. [ST-B004-016]
- **Takes as supplied:** The residual is one of the 64 shifts; readings are distinct, nonadaptive, with free decoding. An observation cost, not AND count. [ST-B004-012, ST-B004-013]
- **Does not show:** Optimal mean or worst-case cost; any gate lower bound for HC₄; P versus NP. [ST-B004-017]
- **Builds on:** hc4-residual-audit.
- **Links:** 7
- **Open step:** no
- **Weight:** supporting. An exact finite count of what a record must hold to fix the answer (six bits, two per decision); it feeds hc4-obl-compose.

### computation/hc4-obl-compose   (2026-12-22; archive date, no date in the text)
- **Asks:** Can the 64 shifted readings be kept as a small closed set of slots that survives basis turns, and run as an .obl program?
- **Shows:** The smallest permutation-closed slot set has 18 slots: exhaustion of all 256 unions of the eight orbits of turns. Equal records on Q (states 0 and 1) split after a turn by B; the quotient for Q has 64 classes. Lowered circuit: 3 AND, 350 XOR, 9 INV. [ST-B004-018, ST-B004-022, ST-B004-023]
- **Status:** finite check by a program, reported, with kernel-checked local turn arithmetic in Probe.lean by the study's own account. Orbit minimum checked in Python. [ST-B004-019]
- **Takes as supplied:** The comparison table, the permitted turns and their order. No metric, phase rule or physical timing law. [ST-B004-020]
- **Does not show:** Not a minimum over arbitrary encodings. It does not compute H or u from an unknown circuit; the compiler is not proved correct. [ST-B004-021, ST-B004-024]
- **Builds on:** hc4-native-repair; hc4-clever-fix; fundamental-9d56c052; obelisk-v8.
- **Links:** 9, 11, 12
- **Open step:** yes. The turns are chosen from outside; the study checks which slots must be kept after a turn but not who picks the turn.
- **Weight:** supporting. An exact finite minimum (18) with a collision example showing a record must outlive later questions; scope is narrow.

### computation/hc4-residual-audit   (2026-12-22; archive date, no date in the text)
- **Asks:** After the cubic tests, what extra test makes a Boolean output exactly H?
- **Shows:** For any Boolean f on twelve bits, f=H exactly when (1) f matches H's cubic data on every translate of the 18 six-sets and (2) W_f agrees with W_H modulo 128 at 157 frequencies. The second test is linear: 78 triples fix 66 quadratic and 12 linear unknowns by substitution. At modulus 64 the 64 shifts pass. [ST-B004-025, ST-B004-027, ST-B004-028]
- **Status:** written proof | finite check by a program, reported. "has not been checked in Lean". [ST-B004-030]
- **Takes as supplied:** The cover and slice equivalence of hc4-cubic-mixing; the monomial list of H. [ST-B004-025]
- **Does not show:** No lower bound on gates meeting the conditions; no minimal frequency count. The generalization to n=2d+4 variables is only a sufficient criterion. [ST-B004-026, ST-B004-029]
- **Builds on:** hc4-cubic-mixing; hc4-frontier-cut (native driver).
- **Links:** 10
- **Open step:** no
- **Weight:** central. An exact characterization: two checkable conditions are equivalent to equality, with a sharp power-of-two counterexample at modulus 64.

### computation/hc4-thread-crosswalk   (2026-12-22; archive date, no date in the text; it cites rollout lines 8012-9050 of a linked session)
- **Asks:** When does a derived profile count as a participant, and does its presence change which interaction is permitted?
- **Shows:** I equals A+Δ as a comparison profile, so the ninth row adds no dimension. Of 16,512 two-participant extensions, exactly twelve qualify. Menus differ in 48 of 72 comparisons; in the mask-126 case with I only E→D survives. [ST-B004-031, ST-B004-033, ST-B004-034]
- **Status:** finite check by a program, reported; 13 declarations in a generated certificate. [ST-B004-035]
- **Takes as supplied:** The eight-port program supplies the nine-entry roster; the 18-slot implementation takes externally chosen turns. [ST-B004-035, ST-B004-032]
- **Does not show:** It does not derive H, spontaneous enlistment, a timing rule or a physical storage bound. [ST-B004-036]
- **Builds on:** hc4-obl-compose; missing-29078; participation-trace/selector.
- **Links:** 11
- **Open step:** yes. It shows a derived participant changes the permitted menu of ordered sends; who enlists it and who chooses the send is not derived.
- **Weight:** supporting. An exact finite census linking the record to the open step, but it relies on a supplied roster.

#### Reader of list B004: the line of argument
The six studies run in one chain on the four-vertex Hamiltonian parity function H. First, hc4-frontier-cut shows that free functions of the six pair differences still leave a six-AND cost, and that dimension counting fails because a decoy passes every rank test. hc4-cubic-mixing then shows that shared products can copy every cubic test with seven or nine ANDs, so only the spectral test separates them; it also gives an 18-set cover. hc4-residual-audit turns this into an exact test: cubic data plus 157 Walsh readings modulo 128 fix H, while modulus 64 leaves 64 shifts. hc4-native-repair prices those shifts: two readings per decision, six jointly. hc4-obl-compose keeps them as 18 slots closed under turns, and hc4-thread-crosswalk moves to the open step, where a derived participant changes the permitted menu. None gives a gate lower bound; P versus NP stays open.

#### Reader of list B004: not read
- `.obl`, `.json`, `.log` and program files of all six studies: not opened, as the brief says.
- Lean files not opened (the texts give their results in words): hc4-obl-compose ForceDictionary.lean, Fundamental.lean, Probe.lean, SharedCert.lean, StandardComplexity.lean, UnifiedDots.lean; hc4-thread-crosswalk Derived.lean.

<!-- reading list B005 -->
### computation/multi-cut-complexity (part 1 of 3)   (2026-12; not stated in the files read. Sibling files SEVEN.md and Review.md name windows from 2026-12-14 to 2026-12-18, seen only in a grep line, so the month is the best support)
This card covers part 1 of 3 of a long study: the top ledger, the source map, the full-chain report, the directed-cycle-parity (HC) reports, and the S₄ sign-template (s4-compose) reports.
- **Asks:** Which lower charges on AND count are valid for Boolean circuits with free XOR and reuse, and how large a bound can be proved for explicit targets such as directed cycle parity and the 32-input S₄ sign template?
- **Shows:** A conjunction of t fresh inputs XORed with any function g costs exactly C(g)+t−1 ANDs, with C the minimum AND count. This gives explicit families with C ≥ n+Ω(√log n), and with an outside disperser bound 5n/4−O(log n). Several proposed cut charges fail by exact counterexample. Directed cycle parity: four vertices 9 ≤ J₁ ≤ 15; five vertices J₁ ≥ 16. For S₄, a 31-AND circuit has at most two literal products. [ST-B005-001, ST-B005-004, ST-B005-005]
- **Status:** written proof. Lemma and bounds are written, with finite program checks; two HC₄ exclusions are Lean-checked. [ST-B005-002, ST-B005-004]
- **Takes as supplied:** Free XOR, constants and fan-out in a single-output model. The 5n/4 family takes an outside directional-disperser bound. The S₄ results assume an inherited normalised-prefix chart, moment formulas, and listed raw embeddings. [ST-B005-001, ST-B005-005]
- **Does not show:** No ω(n) bound. Nothing on general Boolean HC, unrestricted A₅ satisfiability or an NP circuit separation. HC₄ at nine gates and the unrestricted S₄ 31-AND question stay open. [ST-B005-003, ST-B005-005]
- **Builds on:** sink-rank-two (HC₄ Walsh proof); s4-top-four/target.json; joint83/five and joint83/six; kernelpush; slack; recursive; the obelisk-algorithm suite; the vp-vnp and eth source papers; Lean files in obelisk-v6 and obelisk-v7.
- **Links:** 10 (main); also 7 and 9.
- **Open step:** no
- **Weight:** central. An exact elimination lemma, plus counterexamples that kill several charges, fixes what a valid price on AND steps can be.

#### Reader of list B005: the line of argument

The top report proves one exact cost law: adding a fresh conjunction adds exactly its AND count. Every later piece asks whether a bigger charge can be built on that base. The ledger tests charges built from cut ranks, entropies and face tests, and refutes each by a small circuit. A no-go shows fixed nonnegative cut prices cap near 4n/3. The full-chain report separates the price of a decision, a record and a list of answers, and gives the exact width curves. The HC reports move to specific targets. Walsh spectrum residues and a derivative count give HC₄ ≥ 9 and HC₅ ≥ 16. The S₄ reports extend this to 31 ANDs. They remove literal products, whole prefix patterns and the sparse families of raw spaces, and show 29 ANDs for a promise version. Every route stops short of ω(n). The study's results are exact finite facts and sharp negative results, not a superlinear bound.

#### Reader of list B005: not read

- All 108 Lean files in the study: not opened, since the text did not rely on a theorem statement I needed to copy.
- The `sources/` copies of upstream papers and Lean files, the `.txt` search aids, and the `certs/` proof files: data or reference copies.
- All `.json`, `.log`, `.py`, `.cpp`, `.sh`, `.html` and `.js` files: not text to read under the brief.
- The 7 exact-copy text files: duplicates, skipped by instruction.
- Other text files of this study outside my list (for example s4-compose/SEVEN.md, review24/Review.md, joint54/REPORT54.md, joint83/*, kernelpush, slack, recursive): not in this part. Two date lines in SEVEN.md and Review.md were seen only through a grep.
- Parts 2 and 3 of the study: assigned elsewhere.

<!-- reading list B006 -->
### computation/multi-cut-complexity   (2026-12-18; dates written in the study's text, Dec 17-18, 2026 in SEVEN.md and review24/Review.md). This card is part 2 of 3: the S4 joint54 and joint83 exclusions, the small-family controls, the multi-output and algorithm reports.
- **Asks:** Can 31 AND gates match the S4 satisfiability target? Which patterns of the first three gates survive, and what do the records fail to force?
- **Shows:** Of 199 normalized first-three-gate patterns, 151 are excluded, 48 stay open (38 rank-five, 10 rank-six). A 31-AND circuit has operands that form a basis, so raw rank is 4, 5 or 6. 4,993 explicit 31-AND circuits match the low-order records. For F_m = XOR of a_i b_i c_i, J_1=J_2=2m and J_3=2m-1. [ST-B006-001] [ST-B006-002] [ST-B006-004]
- **Status:** finite check by a program, reported. Exclusions are written reductions plus enumerations; the Lean kernel checks only packed identities and some lemmas. [ST-B006-003]
- **Takes as supplied:** the circuit-to-prefix reduction (operands form a basis at 31 ANDs), the two- and three-indicator expansions, and the normalized ledger of patterns. All exclusions hold only under these premises. [ST-B006-002]
- **Does not show:** any pattern excluded globally, or any unrestricted lower bound of 32. No end-to-end Lean proof of the 151 exclusions. The rank-six part of the recursive report was withdrawn and replaced. [ST-B006-003] [ST-B006-005]
- **Builds on:** joint48 ledger, joint83 five and six expansions, deficient/RESULT.md, s4-top-four target, recursive/correction2709, the Obelisk recovery theorem (Recursive.lean, Probe.lean).
- **Links:** 10, 7, 14
- **Open step:** no
- **Weight:** supporting. Many exact finite exclusions and counterexamples that narrow a route, but nothing closes the 32-AND question and the premises are supplied.

#### Reader of list B006: the line of argument

Part 2 narrows the question whether 31 ANDs can reproduce the S4 target. The first three gates give a raw rank of 4, 5 or 6 (REPORT83). Rank four and five patterns fall to a shared lift and the 25,148 forced planes, leaving 48 patterns (REPORT54). Later reports test raw spaces in bulk (rawkernel, kernelpush, slack, quotient1), and one correction withdraws a rank-six step (CORRECTION, correction2709). Small controls and counterexamples show what each record cannot force: 4,993 circuits match the low-order Walsh data (s4-compose REPORT), and one extra bit repairs each collision. The top-four, cubic and frame reports exclude affine pair-product families only. Transport and Review exclude two-block translated products for d up to 16, and d=1 to 11 by rank. The multi-output report is separate: exact costs 2m, 2m and 2m-1. The algorithm reports show a decision program fooled by two runs and signed cut prices that fail. The sum is a map of dead routes with no global result. [ST-B006-001] [ST-B006-004]

#### Reader of list B006: not read

None of the files on the reading list was left unread; all 33 were read from first line to last. Files that exist in the folders but were not on this list (for example joint54/allblocks, compression86, exterior9222, jointproducts, joint83/audit, radical, rank4, joint83/REPORT.md, joint83/RESULT.md) belong to the other parts and were not opened. No .obl, .json, .log, program or Lean files were opened.

<!-- reading list B007 -->
### computation/multi-cut-complexity   (part 3 of 3; date not stated; no date in the text, no archive date, no session code in the list)
- **Asks:** In a circuit model where only AND gates are paid and an encoder passes w wires to a free decoder, how many wires buy a saving on disjoint cubics, and when does a short Walsh record decide the saving?
- **Shows:** For F_m = XOR of a_i b_i c_i, J_w(F_m) = 2m - floor(2(w-1)/3) for w <= 3m-2, then 1 at w = 3m-1 and 0 at w = 3m. Saving j gates needs width 1 + ceil(3j/2). Two five-bit functions have equal normalized Walsh residues, costs (3,2) and (3,3); one extra bit separates them. Directed HC4 needs at least nine AND gates (rank gap 30 against at most 28). [ST-B007-001, ST-B007-002, ST-B007-003]
- **Status:** written proof. The width theorem is a written proof; the terminal-sink step is Lean-checked by the study's account, the HC4 rank gap is a written argument plus exact finite arithmetic. [ST-B007-001, ST-B007-003]
- **Takes as supplied:** A free decoder, affine preprocessing, the choice of record and the signed HC4 substitutions. [ST-B007-004]
- **Does not show:** The optimal unrestricted encoder cost for HC4, or a proved saving for HC4 or the two-quartic row. No matching upper bound for HC4 here. [ST-B007-005]
- **Builds on:** `Sink.lean`, `SinkRankTwo.lean`, the multi-output-amortization quadratic width proof, the Obelisk fibre theorem. This slice also holds `sources/eth/README.md`, a README claiming a 2^o(n) time 3-SAT algorithm with a Lean proof of ETH being false (Lean 4.33.1, axioms propext, Classical.choice, Quot.sound); its own text says no machine checks that the statement file matches the paper. [ST-B007-006]
- **Links:** 10, 7, 9
- **Open step:** no.
- **Weight:** central. An exact closed formula for cost against width, plus a counterexample showing any fixed number of spectral residue bits fails, and one extra bit repairs it.

### computation/Obelisk-Computation-Prior-Art.zip   (2026-12-12; archive date of most files, the boundary file is 2026-12-11)
- **Asks:** What can networks built only from the otherness relation compute, how small is a NAND gate, what survives copying, and what must a boundary record keep?
- **Shows:** With three active charges (X, Z, XZ) otherness networks give every finite truth table; with two they cannot give NAND, by parity of three valid assignments. A direct NAND needs four private vertices, unique up to swapping inputs; the 17-edge gate matches an earlier OR diagram. Fusing copies erases otherness; batch sizes with no common divisor above 1 restore every distinction. A boundary relation R_G is a complete invariant, needing (3^n+3)/6 bits worst case (9,842 for n = 10). [ST-B007-007, ST-B007-008, ST-B007-011, ST-B007-015, ST-B007-018, ST-B007-019]
- **Status:** kernel-checked by the study's own account for the gate, circuit, copying and two-charge proofs (clean replay in check.txt); the four-vertex lower bound is a written proof and the classification is a finite check by a program, reported. [ST-B007-013]
- **Takes as supplied:** Finite wiring with shared ports and hidden internal ports; for copying, the charge table and the signed exchange as granted. [ST-B007-009, ST-B007-016]
- **Does not show:** Execution dynamics, unbounded memory, efficiency of simulation or quantum universality; a way to keep every distinction without extra identification; any bound on a single instance. [ST-B007-010, ST-B007-017, ST-B007-020]
- **Builds on:** ChargeRefinements.lean (the v6 table), Binary.lean, ChargeGate.lean, ChargeCircuit.lean, Fan.lean, the earlier three-message construction, Greenwell and Lovasz 1974 and later gadget papers named in Computation.md. [ST-B007-012]
- **Links:** 10, 3, 11
- **Open step:** no.
- **Weight:** supporting. Exact small results (universality, minimum gate, complete invariant); the universality part is already known in the literature by the study's own account.

#### Reader of list B007: the line of argument

The two studies meet at one question: what does a restricted device compute, and what is the least it must record. The sink-reduction study fixes a paid-step model and proves an exact cost formula for disjoint cubics against width. It then shows by an explicit pair that a short spectral record cannot decide the saving, and that one extra bit repairs it. The rank-two report pushes the same method to directed HC4 and gets at least nine paid gates. The otherness study supplies a second model, where gates are graph colouring constraints. It proves universality for three active charges, failure for two, and a minimum four-vertex NAND. Its copy and boundary files are the same record-versus-future-answers idea: a record fixes the answer exactly when equal records never go with different ones. The boundary relation is the exact record, with a worst-case size of (3^n+3)/6 bits. Neither study proves a complexity separation. The ETH README in the first study is a separate claim that sits beside this work, not a step in it.

#### Reader of list B007: not read

- `/home/user/obelisk-everything/3-studies/computation/multi-cut-complexity/`: the 60 other text files of this study (parts 1 and 2) belong to other slices and are not in this list.
- Lean files `Binary.lean`, `ChargeCircuit.lean`, `ChargeGate.lean`, `Fan.lean`, `ChargeRefinements.lean`: not opened; no theorem statement needed copying.
- Programs, logs and data (`verify.py`, `search.py`, `compare_gates.py`, `*.json`, `*.log`): the brief says not to open them.

<!-- reading list B008 -->
### computation/Obelisk-Execution.zip   (2026-12-11 to 2026-12-12; dates written in the texts and archive dates)
- **Asks:** How much do one ternary exchange of ports and a few stated further premises force: number system, incidence, quantum form, motion, copying, execution? (13 sub-studies in `forcing/`)
- **Shows:** One sentence plus three distinct ports forces infinitely many ports; closure is the rational projective line (assembly written). Further premises give: the binary-form cone, Born form, single-qubit rotations, copying exactly with live control. Four-label XOR fusion is derived separately from comparisons. No total internal evaluator of one-port programs exists. [ST-B008-001] [ST-B008-002] [ST-B008-005]
- **Status:** kernel-checked by the study's own account. Core lemmas in Lean; field models, density, several assemblies and a countermodel are written arguments. [ST-B008-002]
- **Takes as supplied:** The axiom itself; three distinct ports; and, per branch, charge compatibility, real harmonic exchange, pooling or the signed-record equation, differentiable time, a register gate catalog. [ST-B008-003]
- **Does not show:** No global charge labels, real completion, metric or all of v6. No interaction between qubits, no physical devices. The table selects no physical interpretation. [ST-B008-004] [ST-B008-005]
- **Builds on:** Obelisk v6 (commits b52ee00 and ceac0e4), `Cohen.lean`; in-folder chain universal, incidence, axiom, consequences, reconstruction, reduction, second, dynamics, bisection, recursion, duplication, composition, execution.
- **Links:** 3, 4, 5, 7, 8, 10, 11, 13, 15
- **Open step:** yes. The same exchange table admits machines with and without a varying register controlling an update, so it does not say which interaction is available; an exchange also leaves the path of motion open.
- **Weight:** central. Derives a number system from one sentence, gives exact iff criteria, and closes routes by counterexample.

Sub-results, for the index (same study):
- universal: with charge compatibility, the two answers agree (exactly four ports) or differ (rational line). The global charge rule fails over the reals.
- incidence: real harmonic exchange at every pair recovers every interior ray of the cone of binary forms; the two named exchanges alone do not (a permutation counterexample).
- axiom: the exchange laws of `universal` become consequences of one sentence.
- consequences: a fixed-point-free pairing J; two probes recover reduced histories and one never does; a noncommutative division ring breaks uniqueness of intersection (written).
- reconstruction: a detector respecting three definite answers, with bounds and quadratic pooling, has complex-qubit form; six comparisons are minimal in its class.
- reduction: the one equation [a+b]+[a-b] <-> [z+Ha]+[z+Hb] fixes every nonconstant real reading up to baseline and scale.
- second: symmetric difference is the only fusion returning endpoint changes of overlap labels I, O, D.
- dynamics: three preserved cyclic products force a Hamiltonian generator; a repeatable square root of a signed control gives dense rotations.
- bisection: exactly one binary obstruction to halving an exchange.
- recursion: an exact squaring identity on operations; over the rationals the quarter-turn cannot be halved, and implementing it needs 2 uses of the live argument.
- duplication: a ten-step reversible copier; copying is excluded exactly when no live control is allowed.
- composition: requiring one comparison to survive the squaring reply and any one fixed exchange makes every surviving test constant.
- execution: clean in-place replacement by F is possible exactly when some expressible G undoes F; circuit bounds 47n^2 gates, 4+floor(log_{5/4} n) temporary ports (written, with a checker).

#### Reader of list B008: the line of argument

`universal` derives the rational line from exchange laws. `axiom` compresses those laws into one sentence. `consequences` uses it to get the partner map J. J feeds the signed records, from which `reconstruction` gets the qubit form and `reduction` replaces its separate premises with one equation, which is itself an added choice. `second` separately gets the four charges, and `dynamics` and `bisection` ask what motion and halving need. `recursion` finds the squaring identity; `duplication`, `composition` and `execution` turn it into a single finding: the table is silent on whether a varying port may control another. Allowing it gives copying and full evaluation by separate circuits; forbidding it gives single use. The diagonal argument excludes self-evaluation either way. `incidence` supplies the cone under the full real harmonic rule, and the countermodel shows the one axiom alone does not give uniqueness of intersection.

#### Reader of list B008: not read

- The Lean files (139 listed): not opened, except `forcing/axiom/Axiom.lean`. Statements are taken from the texts and replay logs; nothing was rebuilt.
- Program, script, SQL, checksum and other data files: not opened, as the brief directs.

<!-- reading list B009 -->
### computation/odd-routing   (2026-12-16 to 2026-12-18; dates written in Local.md, Review18.md and session-synthesis/README.md)
- **Asks:** What must a record keep to answer a later comparison when the only moves are reversible mixed writes that return all borrowed registers?
- **Shows:** Persistence forces distinctions but not one code for them. At minimum size a nonidentity transport forces the history group Q₈ × C₂. A matched crossed comparison of two histories is answerable from persistent endpoints through five results exactly when the machine has that regular Q₈ × C₂ action. An earlier four-result claim is valid but its premise is impossible in this class. Letting a report join the next step lowers the probe count without hiding other answers. [ST-B009-001, ST-B009-002, ST-B009-003, ST-B009-004]
- **Status:** kernel-checked by the study's own account. Lean checks the circuits and criteria; group identification is a written deduction. [ST-B009-002]
- **Takes as supplied:** The four-label mixed table, strict write instructions, fixed gate order, the initial active pair, and the choice of who hands off. The decoder is given no labels, ordering or clock. [ST-B009-003, ST-B009-005]
- **Does not show:** It shows existence, not arbitrary externally chosen continuations or emergence of the wiring from the mixed table. Two fields alone have not been shown to compel the comparison or its answer. [ST-B009-005]
- **Builds on:** obelisk-v7 Recovery (Obelisk.recovery_iff_constant_on_fibres), routed-history, return-action and the Persistent register. Inside the study the order is Permissions, Composition, Arbitrary, Roles, Local, Privilege, Emergence, Autonomous, Overlap, Identity, Participation, DerivedContinuation, Review18, then the sub-folders and session-synthesis.
- **Links:** 9, 11, 7, 15
- **Open step:** yes. The original table permits a second encounter and leaves its selection open; the next test is to make two comparable live pairs from one encounter using only the two fields, then restore every loan.
- **Weight:** central. Exact criteria and sharp counts derive the quaternion history from few tests, with rival machines and negative results showing where each route fails. [ST-B009-004]

### computation/pnp-ceiling   (not stated; no date in the text and none in the reading list)
- **Asks:** What is the most that comparing linear identities among shifted copies of a function can prove about the AND-gate count of one decision?
- **Shows:** Comparisons by linear identities among translates of an odd-weight function give a sound lower bound of at most n−1 on every odd target, and that is tight. One added triple-parity table decodes the entire centered truth table; equal tables mean the functions are translates. Every decision can be padded to saturate every linear comparison rank, with no P versus NP assumption. [ST-B009-006, ST-B009-007, ST-B009-009]
- **Status:** written proof. Mostly written proofs; programs check small cases; Lean covers only an abstract lemma. [ST-B009-010]
- **Takes as supplied:** Constants, XOR and fan-out are free; cost is binary AND gates in any ordered straight-line program; inputs lie in F₂ⁿ with n ≥ 2; diagnostics are identities tested at every x. [ST-B009-008]
- **Does not show:** No superpolynomial lower bound. It remains to prove that all short ordered banks miss the terminal vector for a specified efficiently verifiable family. [ST-B009-009]
- **Builds on:** pnp-transversal (the common-map proof) and the archive's closed route 80, both named in the README and not in this folder.
- **Links:** 10
- **Open step:** no
- **Weight:** central. An exact tight ceiling n−1 plus an embedding of every decision shows by counterexample that this route fails. [ST-B009-006, ST-B009-009]

### computation/pnp-controlled-turns   (not stated; no date in the text and none in the reading list)
- **Asks:** When one decision must also cover every choice of which turns to run, what is the exact AND cost, and when does a cheaper control set exist?
- **Shows:** With edge set E of size r and switches aᵢⱼ choosing which shears run, computing the one-bit reading F from x,y,a costs exactly m+r AND gates, as does preparing all fixed settings jointly. General theorem: if k crossings separate a set S of controls, then |S| ≤ 2^k. A rectangle-shaped switch set with the same single-edge access cuts the cost at m=16 from 80 to at most 33. [ST-B009-011, ST-B009-012, ST-B009-013]
- **Status:** kernel-checked by the study's own account. RecCost.bound is kernel checked; the m+r bounds are written deductions. [ST-B009-014]
- **Takes as supplied:** An independent switch bit aᵢⱼ for each edge, free XOR and constants, one cost per AND, and a circuit that reads the whole input from its first gate. [ST-B009-015]
- **Does not show:** No general circuit separation; the lower bound is linear in the input length 2m+r. It does not assert that HC₄ supplies the switches. [ST-B009-015]
- **Builds on:** pnp-port-reduction (the connected menu and sign-sum argument), hc4-one-01a29159 (Descent.lean and Rec.lean).
- **Links:** 10, 11
- **Open step:** no
- **Weight:** supporting. Exact m+r count with a matching lower bound and a kernel-checked separated-shift theorem; the rectangle control limits its reach. [ST-B009-013]

### computation/pnp-cycle10   (not stated; no date in the text and none in the reading list)
- **Asks:** Can global 2-adic divisibility of Walsh sums, with free XORs and unlimited reuse, give lower bounds on AND gates for maps with many outputs?
- **Shows:** With s AND gates, free XORs and arbitrary reuse, every Walsh sum of the function is divisible by 2^(n−s). For m outputs, if each nonzero output mask has a Walsh sum not divisible by 2^(v+1), then (n−v) + (m−1) ≤ s. An audit on 𝔽₂₅₆ (n = 8) gives s ≥ 13 for the inverse map and s ≥ 10 for the cube map. [ST-B009-016, ST-B009-017, ST-B009-018]
- **Status:** kernel-checked by the study's own account. 4 of 4 theorems pass on the three standard axioms; the audit is a program. [ST-B009-019]
- **Takes as supplied:** Named target maps (inverse and cube) over 𝔽₁₆ and 𝔽₂₅₆, free XORs, and a Walsh witness for every nonzero output mask. [ST-B009-017, ST-B009-018]
- **Does not show:** The method caps at s ≤ n for one output and 2n−1 for n outputs, so it cannot give superlinear bounds. The report calls the crossing from linear to superlinear strictly open. [ST-B009-020]
- **Builds on:** Cycle 8 (the 2n−3 and 3n/2−2 bounds) and cycles 3 to 9.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. A kernel-checked divisibility bound that independently reproduces known linear bounds without restriction, yet is capped at 2n−1. [ST-B009-020]

### computation/pnp-cycle11   (not stated; no date in the text and none in the reading list)
- **Asks:** Can exact finite lemmas settle the gap-7 orbit 9222 and the d = 0 case of HC₄ Dag 12 9?
- **Shows:** Seven kernel-checked lemmas: a perturbed rank bound M₀.rank ≤ 2(g−w) + Δ.rank; a budget slack bound; for HC₄ Dag 12 9 with d = 0, an affine-subspace size bound; and in one branch (s₁ = sg_t) ↔ (s₂ % 2 = 0). Margin audit on orbit 9222: at margin 0, 36 of 64 charts die by the 448 budget alone and 28 by mod-16 Walsh divisibility, leaving none. [ST-B009-021, ST-B009-022, ST-B009-023]
- **Status:** kernel-checked by the study's own account. 7 of 7 theorems on the three standard axioms; margin audit is a program. [ST-B009-024]
- **Takes as supplied:** The earlier orbit 9222 certificates (64 charts), the 448 Walsh budget, and the HC₄ Dag 12 9 setup, read-only from earlier cycles. [ST-B009-023]
- **Does not show:** Margins of 2 or more under nonzero correction kernels stay open, as do the 14 classified d = 0 profiles for MC(HC₄) ≥ 10. [ST-B009-025]
- **Builds on:** completeness-pnp-cycle2 (p3a-orbit9222, p3b-hc4-tri4) and pnp-cycle3 to 10.
- **Links:** 10
- **Open step:** no
- **Weight:** routine. Finite-case bookkeeping on two named targets; exact lemmas, but they close only a few branches. [ST-B009-025]

### computation/pnp-cycle12   (not stated; no date in the text and none in the reading list)
- **Asks:** Do orbit 9222 completions survive when the Walsh budget is allowed slack up to 4, and what does a₁ = 9 force for HC₄ Dag 12 9?
- **Shows:** For orbit 9222, all 195,708 completions at slack 0, 2 and 4 (budgets up to 452) fail mod-16 Walsh divisibility, so none survive. For HC₄ Dag 12 9 with d = 0, a₁ = 9 has no active pairs (84 active triples) and forces L₀ = L₂ = 0 with an exact mod-8 reduction. [ST-B009-026, ST-B009-027]
- **Status:** finite check by a program, reported. Scripts enumerate completions; the report names no kernel check. [ST-B009-026]
- **Takes as supplied:** The 64 orbit 9222 certificates and budgets from earlier cycles, read-only, and slack limited to 0, 2 and 4 weight units. [ST-B009-026]
- **Does not show:** 8 charts above budget 452 remain (4 at 454, 4 at 460); full elimination of all 14 d = 0 profiles, plus d = 1 and d = 2, is open. [ST-B009-028, ST-B009-029]
- **Builds on:** pnp-cycle11, completeness-pnp-cycle2 (p3a-orbit9222, p3b-hc4-tri4).
- **Links:** 10
- **Open step:** no
- **Weight:** routine. A larger finite sweep of the same budget filter; it extends cycle 11 without a general argument. [ST-B009-028]

#### Reader of list B009: the line of argument

Odd-routing is the large piece. It asks what a record must keep when every move is a reversible mixed write and all borrowed registers must come back. Its strongest results are exact criteria. A record answers a later question exactly when equal records never give different answers. At minimum size, a transport that respects fresh writes forces the history group Q₈ × C₂. One crossed comparison of two histories through five results forces the same group. Counterexamples show where easier routes fail: rival machines, reflections, simultaneous retirements, cyclic plans, and a bit that cannot be erased. The closing synthesis counts the probes needed to read all 36 arrangements: 9 with no probe reading the report, 7 with one, 6 with two.

The five P-versus-NP studies sit at link 10. The ceiling study shows that linear comparisons stop at n−1, since every decision embeds. The controlled-turns study gives an exact m+r price and a separated-shift theorem. Cycles 10 to 12 are bookkeeping on the same price question: Walsh divisibility gives bounds up to 2n−1, and finite cases remain open. None of them separates P from NP.

#### Reader of list B009: not read

- The 183 Lean files in odd-routing and the files `odd.word`, `pure.word`, `rotation.word`, and every `.py`, `.sh`, `.log`, `.json`, `.html`, `.tsv` and `.cjs` file: not opened, as the brief says to read only text files and to open Lean only to copy a statement; no statement needed copying.
- pnp-ceiling: `Probe.lean`, `Lift.obl`, `NineA.obl`, `NineB.obl`, `Point.obl`, `Triple.obl`, `verify.py`, `receipts.json`, `compare.svg`: not opened (program, data or Lean files).
- pnp-controlled-turns: `Scalar.lean`, `Controlled0.obl`, `Controlled256.obl`, `results.json`, `cost.svg`: not opened.
- pnp-cycle10: `GlobalWalshTwoAdic.lean` and the linked `.py`, `.json` and `.out` files: not opened.
- pnp-cycle11: `FiniteTargetsCycle11.lean` and the linked `.py` and `.json` files: not opened.
- pnp-cycle12: the linked `.py` and `.json` files: not opened.
- Files that the texts link to in other folders (obelisk-v7, pnp-transversal, pnp-port-reduction, hc4-one-01a29159, session-synthesis `Session.html` and `turns.tsv`): not in my list, not opened.

<!-- reading list B010 -->
### computation/pnp-cycle13   (not stated; no date in the text and none in the reading list)
- **Asks:** Does any completion with extra Walsh slack 6 to 12 (budgets 454 to 460) survive on the 64 charts of orbit 9222?
- **Shows:** An exact meet-in-the-middle search over all 64 charts finds zero survivors at slack 6, 8, 10 and 12. At slack 10 and 12, 44 and 180 matches of mod-16 divisibility all fail the capacity rule w_s >= d_s. With cycle 12 (slack 0, 2, 4; 195,708 completions), none survive for any budget up to 460. [ST-B010-001, ST-B010-002]
- **Status:** finite check by a program, reported. Exact search over all charts, no caps. [ST-B010-002]
- **Takes as supplied:** The stored certificates of the 64 charts of orbit 9222, and the rank floor d_s = rank(M_s)/2 taken from the formal-chart matrix M_s. [ST-B010-003]
- **Does not show:** A correction kernel that lowers rank(M_s) itself by at least 2 is the one loophole left at budgets 458 and 460. [ST-B010-003]
- **Builds on:** pnp-cycle12 (slack 0, 2, 4) and the orbit 9222 certificate file of completeness-pnp-cycle2.
- **Links:** 10
- **Open step:** no
- **Weight:** routine. A bounded sweep of one orbit; exact, but it closes only budgets up to 460.

### computation/pnp-cycle14   (not stated; no date in the text and none in the reading list)
- **Asks:** Can HC_4 on Dag 12 9 be ruled out for the 16 indicator-weighted profiles and for several d = 0 profiles, using integer degree 3 and the terminal gate?
- **Shows:** Over the integers each Y has multilinear degree at most 3. This forces the F2 degree of H to be at most 4 and, with gamma2Rank_ne_30, removes all 16 [c0,c1,c2] profiles. Also the last gate cannot be read by any gate, so D.b 8 = 1, which removes a1 = 9 and every dimA = 2 profile. In total 7 of 14 d = 0 profiles go. [ST-B010-004, ST-B010-006, ST-B010-007]
- **Status:** kernel-checked by the study's own account. 31 of 31 theorems, 4 Lean modules; degree claim run on 1,500 trials. [ST-B010-008]
- **Takes as supplied:** The indicator-weighted model with codimension at most 2 for every gate, and the exact SinkTwo.Dag 12 9 form with strict triangularity. [ST-B010-005]
- **Does not show:** Seven d = 0 profiles stay open: [7],[5],[3],[1],[3,3],[3,1],[1,1]. Its profile list was later corrected by cycle 15. [ST-B010-007, ST-B010-012]
- **Builds on:** Cycle 11 profile list; Nine.Target.noEight; HC4Nine.lean; SinkRankTwo.lean; pnp-cycle3 to 13.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. Exact structural eliminations inside one fixed circuit shape; the terminal-gate functional is reused later.

### computation/pnp-cycle15   (not stated; no date in the text and none in the reading list)
- **Asks:** Can the d = 0 profiles of HC_4 on Dag 12 9 be removed by a dimension count on odd covers of gates?
- **Shows:** Every odd-active coset of size a_v loses at least a_v + 1 of its 2 a_v dimensions. Since the map from T_0 is injective, this gives the sum of a_v at most 6 + dimA - |A|. With the terminal-gate result, 9 of 14 d = 0 profiles go, five of them for every Boolean function on 12 bits. It also corrects an earlier profile list. [ST-B010-009, ST-B010-010, ST-B010-012]
- **Status:** kernel-checked by the study's own account. 9 of 9 theorems in HC4D0Closure.lean, no sorry. [ST-B010-009]
- **Takes as supplied:** That the d = 0 stratum makes the map from T_0 into the nine gates injective, with dim T_0 = 12 - dim A. [ST-B010-011]
- **Does not show:** Profiles [5], [3], [1], [3,1], [1,1] stay open; [3] has margin 2. [ST-B010-013]
- **Builds on:** pnp-cycle14 (terminal-gate functional, |A| at most 3); Cycle 11 profile list.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. A clean dimension law valid for all functions; its table is overtaken by cycles 16 and 17.

### computation/pnp-cycle16   (not stated; no date in the text and none in the reading list)
- **Asks:** Can a sharper dimension count, from the sink wires and wire-transpose duality, remove more d = 0 profiles of HC_4 on Dag 12 9?
- **Shows:** Every gate is live, so every sink has D.b = 1; this sharpens the bound 18 to 17 and removes profile [5] (12 <= 11 is false). Now 10 of 14 d = 0 profiles are removed. Profile [3,1] sits at exactly zero slack (11 = 11). No depth-1 gate can lie in a singleton coset. [ST-B010-014, ST-B010-016]
- **Status:** kernel-checked by the study's own account. 17 of 17 theorems in HC4D0Cycle16.lean, 1,200 lines. [ST-B010-014]
- **Takes as supplied:** That every gate of a Dag 12 9 computing HC_4 is live, from HC4Nine.Target.noEight. [ST-B010-015]
- **Does not show:** Profiles [3], [1], [3,1], [1,1] stay open; the support for [3] is only random trials. [ST-B010-017]
- **Builds on:** pnp-cycle15 (the 18 bound, odd-cover law); pnp-cycle14 (sink functional); HC4Nine.Target.noEight.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. One more exact step: the slack falls from +1 to -1 for [5], and [3,1] is pinned at zero.

### computation/pnp-cycle17   (not stated; no date in the text and none in the reading list)
- **Asks:** Can the two remaining dim(A_lin) = 1 profiles, (1,[3,1]) and (1,[1,1]), be removed for HC_4 on Dag 12 9?
- **Shows:** Both are removed, so 12 of 14 d = 0 profiles are gone and none with dim(A_lin) at least 1 remain. For [3,1] a rank count gives 8 > 6 = rank(pol(Target.phase)). It uses a 3-gate counting barrier, 64 x 4 = 256 > 8 x 28 = 224. [1,1] falls to GL(2,F2) rigidity plus an exhaustive check of 16,115,200 configurations. [ST-B010-018, ST-B010-019, ST-B010-020, ST-B010-021]
- **Status:** kernel-checked by the study's own account. 15 of 15 theorems in HC4D0Cycle17.lean; the [1,1] step also uses a program check. [ST-B010-018, ST-B010-021]
- **Takes as supplied:** The d = 0 setting (ker D.M = {0}), the cycle 16 wire-transpose duality, and the symmetry reduction used for the exhaustive check. [ST-B010-022]
- **Does not show:** Only (0,[3]) and (0,[1]) remain open. [ST-B010-022]
- **Builds on:** pnp-cycle16 (duality, zero-slack rigidity); pnp-cycle15; pnp-cycle14.
- **Links:** 10
- **Open step:** no
- **Weight:** central. Closes 12 of 14 profiles with a counting barrier and a rank contradiction; the finite check is exact but computed.

### computation/pnp-cycle3   (not stated; no date in the text and none in the reading list)
- **Asks:** How many formula-gate changes must a sign circuit use for a subset-incidence test if the depth of query mixing is held constant?
- **Shows:** At constant query-mixing depth the number p of formula-only change gates is superpolynomial in 8 times m choose 3, for eval_S and eval_K. Step one shows the incidence matrix squares to the identity and has full rank 2^m. Single-cut rank cannot go past depth log2 m, and one subspace route (C1) is dead. [ST-B010-023, ST-B010-026, ST-B010-027]
- **Status:** kernel-checked by the study's own account. 19 headline theorems, standard axioms only. [ST-B010-024]
- **Takes as supplied:** The earlier SignCircuitCut framework (Prog, Decider, change and other gates) and the 0-AND coordinate-copying wiring. [ST-B010-025]
- **Does not show:** No bound past depth log2 m; no bound from the cocycle subspace alone. [ST-B010-026, ST-B010-027]
- **Builds on:** ObeliskV6.Analysis.Information.SignCircuitCut; UnifiedComplexityDuality.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. A first clean lower bound with a stated barrier; cycle 4 goes past its depth limit.

### computation/pnp-cycle4   (not stated; no date in the text and none in the reading list)
- **Asks:** Can the depth barrier of cycle 3 be broken, so that unrestricted-depth circuits need order-M change gates across every balanced cut?
- **Shows:** Force-closed exact-one chains give s^3 witnesses, and the subset-incidence operator embeds with no wiring change gates. Across every balanced majority cut at least floor(s^3/2) change gates are needed, order M. Unrestricted feedback rank is at least 2s^3 - 2. The cocycle rival fails because 3^(s^3) is odd. [ST-B010-028, ST-B010-029, ST-B010-032]
- **Status:** kernel-checked by the study's own account. 34 headline theorems; one choice-free, the rest standard axioms. [ST-B010-028]
- **Takes as supplied:** The Obelisk force logic (ForceDictionary, Calculus, Asymptotic) and the Exact-One chain wiring; cut-reuse per gate is left as the worst case. [ST-B010-030]
- **Does not show:** Dividing by the worst-case cut reuse leaves only order M; superpolynomial needs smaller effective reuse. [ST-B010-030, ST-B010-031]
- **Builds on:** pnp-cycle3 (QueryMixingDepth); ForceDictionary; UnifiedComplexityDuality.
- **Links:** 10, 7
- **Open step:** no
- **Weight:** central. Breaks the log depth barrier with exact counts and a parity argument; yields the linear-in-m bound.

### computation/pnp-cycle5   (not stated; no date in the text and none in the reading list)
- **Asks:** What exact shape do optimal gate-count circuits and the panel cost curve take for the subset-incidence operator?
- **Shows:** Every optimal (2D - 1)-gate DAG for the subset-incidence operator has injective M, singleton top fibres at all 4^D frequencies. The panel cost over output width w is exactly 2D - min(w, 2D), so PanelCost.J (s^3) is at least s^3 on eval_S and eval_K. One broadcast gate crosses 922 of 924 balanced cuts (k = 6). [ST-B010-033, ST-B010-034, ST-B010-036]
- **Status:** kernel-checked by the study's own account. 24 of 24 headline theorems, standard axioms only. [ST-B010-035]
- **Takes as supplied:** The panel-cost and SinkTwo.Dag frameworks of earlier cycles, and the live obelisk-cli for part of the checking. [ST-B010-035]
- **Does not show:** P not equal to NP stays strictly conditional on a superpolynomial PanelCost.J 1 bound. [ST-B010-037]
- **Builds on:** pnp-cycle4; pnp-cycle3; V8 and SinkTwo.Dag developments.
- **Links:** 10, 14
- **Open step:** no
- **Weight:** supporting. Exact curves and a rigidity theorem for the optimal circuits; the order-m wall is unchanged.

### computation/pnp-cycle6   (not stated; no date in the text and none in the reading list)
- **Asks:** What does a shared lift X force on a family of tests, and does it push the lower bound past order M?
- **Shows:** Any form B Xt + X Bt + X N Xt vanishes on the kernel of Xt, so its rank is at most 2 rank X, also for XORs of tests. On one tensor the pair-XOR rank 76 exceeds the slice rank 74, giving 38 instead of 37. Dead route C3 has lift rank 1. [ST-B010-038, ST-B010-039, ST-B010-040]
- **Status:** kernel-checked by the study's own account. 8 of 8 headline theorems, standard axioms only. [ST-B010-038]
- **Takes as supplied:** The V8 matrix model over bits, and the Cycle 5 anchor rank 2D result. [ST-B010-040]
- **Does not show:** One shared-lift layer gives at most order M, only a better constant. [ST-B010-041]
- **Builds on:** pnp-cycle5 (anchor symplectic rank 2D, dead route C3).
- **Links:** 10
- **Open step:** no
- **Weight:** routine. A clean isotropy lemma and a constant sharpened from 37 to 38; no change in order.

### computation/pnp-cycle7   (not stated; no date in the text and none in the reading list)
- **Asks:** Can native Obelisk tools beat the n/2 ceiling and the one-times-n barrier for circuit size, and what does it cost?
- **Shows:** For r copies of HC_4 on n = 12r wires, PanelCost.J_1 is at least 8r + 1, which is (2/3)n + 1. A counting argument gives n + 1, n + 7 and n + 27 for large enough n. Shared tags recover iff they colour the collision graph. All proved bounds are linear in n. [ST-B010-042, ST-B010-043, ST-B010-045]
- **Status:** kernel-checked by the study's own account. 30 theorems across 3 Lean modules, standard axioms only. [ST-B010-042]
- **Takes as supplied:** The disperser bounds 3q <= 2 J_1 + 2d and 5n/4 - d need a directional affine disperser, which is not built. [ST-B010-046]
- **Does not show:** No superpolynomial bound; the disperser constructions are open, and 48 of 199 first-gate patterns of S_4 stay open. [ST-B010-045, ST-B010-046]
- **Builds on:** pnp-cycle3 to 6; Obelisk.Recovery; the governor notes; HC4Nine.lean.
- **Links:** 10, 7
- **Open step:** no
- **Weight:** central. Several exact bounds from a mod-8 group law and a recovery-iff-fibre argument; moves past n/2.

### computation/pnp-cycle8   (not stated; no date in the text and none in the reading list)
- **Asks:** Can explicit fields give unconditional multi-output circuit lower bounds, and where does the method stop?
- **Shows:** Over the field of size 2^(2^k) the cube map is an explicit disperser, since H W (H + W) is nonzero. The 5-AND shared inverter is tight at n = 4, and the inversion needs at least 2n - 3 ANDs (13 at n = 8, 29 at n = 16). Also 3n/2 - 2 for the cube map. [ST-B010-047, ST-B010-048, ST-B010-049]
- **Status:** kernel-checked by the study's own account. 16 of 16 headline theorems, standard axioms only. [ST-B010-049]
- **Takes as supplied:** That the output-tail quotient and prefix flats work on one affine equation per gate. [ST-B010-050]
- **Does not show:** Each gate buys one equation, so the method stays at order n; breaking it needs a nonlinear invariant. [ST-B010-050]
- **Builds on:** pnp-cycle7; obelisk_shared_tag_chromatic_iff; Obelisk.recovery_iff_constant_on_fibres.
- **Links:** 10, 7
- **Open step:** no
- **Weight:** central. Explicit algebraic families with an exact inversion bound, tight at n = 4; and the wall is stated.

### computation/pnp-cycle9   (not stated; no date in the text and none in the reading list)
- **Asks:** Can nonlinear zero loci of AND gates beat the one-equation-per-gate wall of cycle 8?
- **Shows:** An AND of two independent linear forms is zero on exactly 3/4 of the points, not 1/2. Every execution fibre satisfies p + nlRank <= p + r. On the 256-element field the surviving points at p = 8 are 26.3 on average, against 1 for the linear route. The heuristic ceiling rises to about 2.409 n. [ST-B010-051, ST-B010-052, ST-B010-053]
- **Status:** kernel-checked by the study's own account. 7 of 7 headline theorems, standard axioms only. [ST-B010-051]
- **Takes as supplied:** That the gate fibres can be taken as zero loci of ideals, and a random sweep on 25 gate sequences for the numbers. [ST-B010-053]
- **Does not show:** Cardinality-only quotienting decays exponentially and cannot give more than linear; a global invariant is needed. [ST-B010-054]
- **Builds on:** pnp-cycle8 (the wall); WiedemannTower.
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. An exact 3/4 count and a fibre bound; heuristic gains, and the study names its own dead route c8.

#### Reader of list B010: the line of argument

These twelve studies are two runs in one program: lower bounds on circuit size for P against NP, in the Obelisk setting. Cycles 3 to 9 form the general run. Cycle 3 shows a superpolynomial bound only at constant query-mixing depth, and states the log depth wall. Cycle 4 passes that wall with force-closed witnesses and gets order-M bounds across every balanced cut. Cycle 5 gives exact curves and rigidity for the optimal circuits, and cycle 6 adds a shared-lift rank lemma. Cycle 7 breaks the n/2 ceiling with a mod-8 group law, and cycle 8 makes the dispersers explicit over fields. Cycle 9 tries a 3/4 nonlinear count. Each stops at linear size and says so.

Cycles 13 to 17 are the second run: a closed finite question, HC_4 on 9-gate circuits. They remove the d = 0 profiles, 7, 9, 10 and then 12 of 14, and leave two. Cycle 13 is a separate finite audit of one orbit.

#### Reader of list B010: not read

Every REPORT.md on the list was read in full. Not opened by instruction: the Lean files (HC4Dag129D0A9, HC4DividedSquareKill, HC4MaxDim6, HC4UniversalClosure, HC4D0Closure, HC4D0Cycle16, HC4D0Cycle17, QueryMixingDepth, ForceClosureMultiCut, ObeliskNativeAlgorithms, SharedLiftDimensionAndReuse, GovernorMod8AndCollisionReuse, ObeliskBreakthroughs, StandaloneComplexityBridge, Cycle8ExplicitDisperserAndChromaticLift, WiedemannTowerAndInversion, NonlinearIdealFibreQuotient). Every theorem statement used was taken from the REPORT text, not from the Lean source. The Python scripts, JSON and receipts the reports name are not in the folders and were not read.

<!-- reading list B011 -->
Date note for every card: the text carries no date, and the reading list gives no archive date or session code. So each date is "not stated".

### computation/pnp-directed-72   (not stated; no date in text or list)
- **Asks:** Does the one-bit target for an 18-edge matching, over 108 independent bits, need 72 binary ANDs, even with free mixing and reuse?
- **Shows:** Four ANDs per edge give 72 as an upper bound. A written lower bound says 72 is needed. After a sweep removes the ordinary gates, at most h ≤ 3 exceptional events remain. A counting step then finds at least 384 directed agreements per path, against a mean of at most 343. [ST-B011-001, ST-B011-003, ST-B011-004]
- **Status:** written proof. Lean checks cancellation, the cross determinant and the numerical contradiction; the sweep is written. [ST-B011-006]
- **Takes as supplied:** Boolean ring over F₂; all 108 input bits independent; constants, XOR, fan-out and reuse are free; only binary ANDs are charged. [ST-B011-002]
- **Does not show:** The general m+n claim stays open when four marked gates, or even three, need several separate cancellations. [ST-B011-005]
- **Builds on:** pnp-factored-exact (compensating-reading reduction); pnp-shared-selectors (the earlier sweep, specialized to a matching).
- **Links:** 10
- **Open step:** no
- **Weight:** superseded. The later exact bound m+n for all bipartite graphs gives 72 here (m=n=36) with a simpler count.

### computation/pnp-factored-exact   (not stated; no date in text or list)
- **Asks:** What is the exact AND cost of F = x·y + H, where H = (u·b)(v·c) and the m indices are split into two nonempty sets L and R?
- **Shows:** MC(F) = 2m. Compute B = u·b once; the output costs |L| + |R| + m. The lower bound comes from extraction: MC(H + A·y) = m + W, then W ≥ m for the factored target. A rectangle of size l × r with independent controls costs m+lr, so the cost difference is lr−l−r. [ST-B011-007, ST-B011-008, ST-B011-010]
- **Status:** written proof. Lean covers only the one-coordinate extraction step. [ST-B011-011]
- **Takes as supplied:** Independent bits; XOR and constants free; binary ANDs charged; arbitrary mixing and fan-out allowed. [ST-B011-009]
- **Does not show:** The checks do not enumerate circuits. The m-coordinate extension is a written proof. It does not say factoring always saves work. [ST-B011-012, ST-B011-010]
- **Builds on:** pnp-controlled-turns (the previous circuit model, named in the text).
- **Links:** 10
- **Open step:** no
- **Weight:** central. An exact cost with a reduction (strip m gates, then bound the rest) that all later studies in this family reuse.

### computation/pnp-foundations-map   (not stated; no date in text or list)
- **Asks:** How do the Obelisk pieces connect to P versus NP, and which implications are earned and which are open?
- **Shows:** Two endpoints. The uniform one is an equivalence: P ≠ NP iff there is an NP language and a moving opposite pair that every fixed P question eventually fails to see. The circuit one is sufficient: an NP language with scalar cost above every polynomial would be outside P/poly. Neither gives the hard language or the algorithm. [ST-B011-013, ST-B011-014]
- **Status:** survey, no result of its own. Source audit; checks were not all recompiled. [ST-B011-017]
- **Takes as supplied:** For the uniform route, a supplied NP-complete language L. [ST-B011-015]
- **Does not show:** An explicit growing NP decision family with a bound against every shared construction. The fixed HC₄ calculation is neither necessary nor sufficient. [ST-B011-016]
- **Builds on:** the cycle reports 2 to 18, minimum-recovery, multi-cut-complexity, hc4-* studies, cycle-reuse-01a29159, inevitability.
- **Links:** 10, 7, 8, 9
- **Open step:** no
- **Weight:** supporting. It ties the studies into two exact conditions and states what remains open; it proves nothing new.

### computation/pnp-graph-turns   (not stated; no date in text or list)
- **Asks:** What is the AND cost of F = x·y + H for H summed over graph edges, and what does a failed elimination step cost?
- **Shows:** For every graph, MC(F) ≥ m + n − floor(n/8). For bipartite graphs MC(F) ≤ m+n, with equality when the matching number is at most five or one side has nested neighborhoods. When all six restrictions of a gate fail, six independent directions survive and the rank r drops by at least eight. [ST-B011-018]
- **Status:** written proof. Only separately identified lemmas are formalized. [ST-B011-021]
- **Takes as supplied:** Two-input ANDs; free affine operations; unrestricted sharing. [ST-B011-019]
- **Does not show:** Six disjoint edges give a counterexample to a period-preserving one-dimensional restriction for that gate. It does not give a cheaper circuit or show the case arises on an optimal path. [ST-B011-020]
- **Builds on:** pnp-factored-exact (compensating-reading identity).
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. The six-failed-restrictions lemma is reused later; the floor(n/8) bound is weaker than later ones.

### computation/pnp-history   (not stated; no date in text or list)
- **Asks:** How low can the degree of a separating polynomial identity be, when identities must hold on every truth table made by s-gate circuits?
- **Shows:** With B(n,d) the worst case of J_d, B(n,d) = Θ(n + √(d log₂(2N/d))) for 1 ≤ d ≤ N. For d ≤ 4 the threshold is n−1, even for an explicit NP target. Joint obstruction: x₁x₂x₃+x₄x₅ has J₁=2 but J₂=MC=3. [ST-B011-022, ST-B011-025, ST-B011-024]
- **Status:** written proof. Lean checks triangular elimination and a fibre-collision step. [ST-B011-026]
- **Takes as supplied:** Binary ANDs on the affine span of 1, inputs and previous products; XOR, constants and reuse free. [ST-B011-023]
- **Does not show:** Low-degree identities cannot certify hardness: for a fixed polynomial degree, J_d(F) stays polynomially bounded even if F is extremely hard. [ST-B011-025]
- **Builds on:** pnp-ceiling (the earlier multiplication tensor).
- **Links:** 10, 7
- **Open step:** no
- **Weight:** supporting. A sharp counting barrier that closes one route (low-degree identities) with a matching upper and lower bound.

### computation/pnp-law   (not stated; no date in text or list)
- **Asks:** What do all circuit histories of at most s products reveal about one decision, under the multiplication law built from the target?
- **Shows:** For centered odd targets f and g, the full histories of s products agree exactly when deg(f+g) ≤ n−s−2. The first differing gate count is n−deg h−1. On a padded NP family, every history agrees through r−2 products. [ST-B011-027, ST-B011-029]
- **Status:** written proof. Lean checks a determining-set and a fibre-decoder implication. [ST-B011-031]
- **Takes as supplied:** Binary ANDs; constants, affine operations, fan-out and ordered reuse free; one scalar output. [ST-B011-028]
- **Does not show:** Any sound bound using only the shared history is at most n−1 on the padded family. It gives no short programs for the target. [ST-B011-029, ST-B011-030]
- **Builds on:** pnp-ceiling (previous multiplication law); pnp-history.
- **Links:** 10, 7
- **Open step:** no
- **Weight:** supporting. An exact criterion for when histories coincide, and a clear negative: histories alone cannot price the decision.

### computation/pnp-orbit   (not stated; no date in text or list)
- **Asks:** If a decision on 3-SAT formulas is observed only through sign-flip-invariant low-degree probes, how large an orbit of formulas can those probes see?
- **Shows:** On invariant decisions, the whole observation record agrees iff the decisions agree on formulas with orbit size 2^r, r ≤ K = min(m, floor(log₂ d)+b−1). A rival B_K agrees with F on every such observation. B_K has a single circuit of size O(m² M + m² 2^K M). [ST-B011-032, ST-B011-033]
- **Status:** written proof. Lean proves the exponent implications and the decoder collision. [ST-B011-036]
- **Takes as supplied:** Observations are polynomials of degree ≤d, values mod 2^b, invariant under the sign group; the decoder is arbitrary. [ST-B011-034]
- **Does not show:** No efficient uniform choice of the rival; B_K is not a decision procedure for general SAT. It does not apply to nonsymmetric probes. [ST-B011-035]
- **Builds on:** pnp-history (total-degree barrier); pnp-ceiling (multiplication tensor).
- **Links:** 10, 7
- **Open step:** no
- **Weight:** supporting. An exact observation theorem plus a matching rival; it shows symmetric probes cannot prove a superpolynomial bound.

### computation/pnp-port-reduction   (not stated; no date in text or list)
- **Asks:** For a finite deterministic system, how much must be stored and computed so every future turn and reading stays affine?
- **Shows:** Minimum stored bits equal dim V − 1. For matched comparisons with added permutations: n bits distinguish futures, a fixed word costs m ANDs, the bank stores n + D + [k > 0] bits, and initialization costs exactly D + k ANDs. A single breaking permutation makes the joint-to-scalar ratio n−1. [ST-B011-037, ST-B011-038, ST-B011-040]
- **Status:** written proof. Lean checks seven finite cover judgments; the general proof is on paper. [ST-B011-039]
- **Takes as supplied:** The shift model with the reference function supplied; arbitrary affine updates and readout. [ST-B011-041]
- **Does not show:** No HC₄ gate minimum and no asymptotic separation. No constant-factor transfer from this bank bound to a fixed decision. [ST-B011-041, ST-B011-040]
- **Builds on:** hc4-obl-compose (HC₄ shift experiment, 18-slot result); conceptual-proof-dual-polar-space-structure.
- **Links:** 9, 10
- **Open step:** no
- **Weight:** supporting. Exact closed-form minima for what must be kept, with a negative result on transfer to one decision.

### computation/pnp-shared-selectors   (not stated; no date in text or list)
- **Asks:** For a bipartite graph with maximum matching M, how much can two exceptional configurations in one circuit save below m+n?
- **Shows:** With b = floor(M/6), m+n−b+ceil(b log₄(16/7)) ≤ MC(F) ≤ m+n. So MC(F) = m+n when M ≤ 17, including all n ≤ 35. The key inequality is 16^h ≤ 4^q₀ 7^h. [ST-B011-042, ST-B011-043]
- **Status:** written proof. Lean checks the abstract tree estimate and the h=2 contradiction. [ST-B011-046]
- **Takes as supplied:** Simple bipartite graph; binary ANDs; XOR, constants, wiring and reuse free. [ST-B011-044]
- **Does not show:** For h=3, q₀=2 needs 256 collisions against a mean of at most 343, so the inequalities alone do not settle three events. Sixteen explicit partitions meet the pairwise bounds. [ST-B011-045]
- **Builds on:** pnp-factored-exact; pnp-six-closure.
- **Links:** 10
- **Open step:** no
- **Weight:** superseded. The common branch tree and collision count are reused, but pnp-transversal gets m+n exactly.

### computation/pnp-six-closure   (not stated; no date in text or list)
- **Asks:** Do six disjoint edges (m=12) need 24 binary ANDs, and what follows for larger bipartite graphs?
- **Shows:** Six disjoint edges require 24 ANDs: 12 to remove the pairing, then 12 more, since the exceptional gate pays one AND, at least four to descend from twelve dimensions to eight, and seven for the six leaves. For bipartite G with matching number M: m+n−floor(M/6) ≤ MC(F) ≤ m+n. [ST-B011-047, ST-B011-050]
- **Status:** written proof. Lean proves the final weighted-square contradiction and arithmetic; descent and graph classification are written. [ST-B011-051]
- **Takes as supplied:** Binary ANDs, free XOR, constants, copying and cancellation. The last step grants all functions of the selector pair p for free. [ST-B011-048, ST-B011-049]
- **Does not show:** Not a kernel verification of the full minimum. The bound is on one one-bit family, linear in input size. [ST-B011-051, ST-B011-050]
- **Builds on:** pnp-factored-exact (extraction); pnp-graph-turns (six failed slices lemma).
- **Links:** 10
- **Open step:** no
- **Weight:** supporting. A closed case (n ≤ 12) and the last-leaf lemma that sets the matching-number bound.

### computation/pnp-transversal   (not stated; no date in text or list)
- **Asks:** What is the exact AND cost of graph-controlled turns F = x·y + H for any graph, and for bipartite graphs?
- **Shows:** MC(F) ≥ m+n for any simple graph, and MC(F) = m+n for bipartite G. The lower-bound count: on each path at most 3q columns are detected, the mean detected is 3h, so q ≥ h and the residual cost n−h+q is at least n. [ST-B011-052, ST-B011-053]
- **Status:** written proof. Lean covers the rank and counting step under stated hypotheses; the sweep is written. [ST-B011-055]
- **Takes as supplied:** Binary products; all affine operations, constants, fan-out, ordered reuse and cancellation free. [ST-B011-052]
- **Does not show:** No upper bound m+n is claimed for nonbipartite graphs. The sweep and its graph invariants are not kernel-checked. [ST-B011-054, ST-B011-055]
- **Builds on:** pnp-factored-exact; pnp-six-closure; pnp-shared-selectors; pnp-directed-72.
- **Links:** 10
- **Open step:** no
- **Weight:** central. It closes the family: exact m+n, with no matching-number or nesting condition, from a common path tree.

#### Reader of list B011: the line of argument

These studies build one result in steps. The first, pnp-factored-exact, strips the pairing (a cost of exactly 2m) and leaves a smaller problem: realize H with weights affine in x. pnp-graph-turns sweeps the controls and shows that a gate whose six restrictions all fail forces eight dimensions to go. pnp-six-closure turns this into 24 for six disjoint edges and a bound by matching number. pnp-shared-selectors adds a count over two exceptional events, pnp-directed-72 settles the 18-edge matching, and pnp-transversal gets m+n exactly for every bipartite graph.

Three side studies ask what a record can reveal. pnp-history and pnp-law show that low-degree identities and shared histories cannot certify hardness. pnp-orbit shows the same for symmetric probes of 3-SAT. pnp-port-reduction prices keeping future readings affine. pnp-foundations-map ties these to the two endpoints for P versus NP and says nothing here supplies the hard language. All proofs are written; Lean covers pieces.

#### Reader of list B011: not read

No file was left unread. All eleven README.md files were read in full. The Lean files and the data, logs and program files were not opened, as the brief directs.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-B002-002` | 2026-12-18 |  | `3-studies/computation/force-complexity-01a288cc/README.md` : 41 | S ⊢ b ⇔ b ∈ S⊥⊥ ⇔ ∀ x y, answers(S,x) = answers(S,y) → b(x) = b(y). |
| `ST-B002-003` | 2026-12-18 |  | `3-studies/computation/force-complexity-01a288cc/README.md` : 62 | An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer. Neither branch has been established by this equivalence. |
| `ST-B002-001` | 2026-12-18 |  | `3-studies/computation/force-complexity-01a288cc/README.md` : 3 | The December work already gave Obelisk a language of questions, a criterion for logical consequence, two concrete procedures for testing forced equality and a way to charge for forming an answer. |
| `ST-B002-004` | 2026-12-18 |  | `3-studies/computation/force-complexity-01a288cc/README.md` : 86 | The conditional theorem is logically valid and vacuous for that class. |
| `ST-B002-005` | 2026-12-18 |  | `3-studies/computation/force-complexity-01a288cc/README.md` : 105 | No new proof build, benchmark or fixture replay was run. The missing general uniform bound and the universal reduction of all research claims to one encoding remain open. |
| `ST-B002-006` | 2026-12-19 |  | `3-studies/computation/bsd-reading-01a2913b/Report.md` : 5 | For a three-direction frame, six ordered, distinct-port readings and four exchange readings recover any homogeneous quadratic response on the two-by-two operator. |
| `ST-B002-007` | 2026-12-19 |  | `3-studies/computation/bsd-reading-01a2913b/Report.md` : 46 | Four additional scalar tests are necessary over a field for linear evaluations, including adaptive choices along the all-zero branch. |
| `ST-B002-008` | 2026-12-19 |  | `3-studies/computation/bsd-reading-01a2913b/Report.md` : 7 | The deductions below are independent of its claimed rank theorem, its arithmetic constructions and its companion preprints. |
| `ST-B002-010` | 2026-12-19 |  | `3-studies/computation/bsd-reading-01a2913b/Reading.md` : 5 | There was no independent verification of every lemma, external preprint, or diagram. |
| `ST-B002-009` | 2026-12-19 |  | `3-studies/computation/bsd-reading-01a2913b/Report.md` : 135 | On eight endpoints H=Q₁Q₃ is independent of every bilinear. In (I+H)/8 and (I−H)/8 every possible one-reply parity sign is fair. |
| `ST-B002-011` | 2026-12-19 |  | `3-studies/computation/riemann-flow-01a2913b/Riemann.md` : 25 | More strongly, the same answer is obtained after dropping any samples for which the remaining reciprocal sum still diverges. In particular it is obtained on every tail. |
| `ST-B002-013` | 2026-12-19 |  | `3-studies/computation/riemann-flow-01a2913b/Flow.md` : 32 | On a smooth solution, E(t)≤B+A(t)≤2B throughout each stage. A finite maximal time of smooth existence is equivalent to infinitely many stage completions accumulating in finite time. |
| `ST-B002-015` | 2026-12-19 |  | `3-studies/computation/riemann-flow-01a2913b/Report.md` : 38 | Neither Millennium problem is resolved, and no priority or independent peer-review claim is made. |
| `ST-B002-012` | 2026-12-19 |  | `3-studies/computation/riemann-flow-01a2913b/Riemann.md` : 49 | The test is exact in infinite extent. Its proof gives no cutoff at which all possible failures become visible. |
| `ST-B002-014` | 2026-12-19 |  | `3-studies/computation/riemann-flow-01a2913b/Riemann.md` : 59 | This is a countermodel to a deduction from those data alone. It changes the arithmetic function and need not preserve the Euler product. |
| `ST-B002-016` | 2026-12-19 |  | `3-studies/computation/selection-01a2913b/Report.md` : 5 | The minimum size of the degrees of freedom outside the record depends sharply on that composition law. |
| `ST-B002-017` | 2026-12-19 |  | `3-studies/computation/selection-01a2913b/Report.md` : 59 | Every perfect realization leaves an accessible distinction between even and odd advances. |
| `ST-B002-018` | 2026-12-19 |  | `3-studies/computation/selection-01a2913b/Phase.md` : 13 | Thus α is a primitive eighth root of unity. No real orthogonal four-dimensional circuit works, however many times the same challenge is supplied in a fixed sequence. |
| `ST-B002-020` | 2026-12-19 |  | `3-studies/computation/selection-01a2913b/Evidence.md` : 29 | The operator arguments, general readability classification, Gram bound and phase normal form are written proofs. |
| `ST-B002-019` | 2026-12-19 |  | `3-studies/computation/selection-01a2913b/Report.md` : 20 | These are deductions in a specified Obelisk reading. The report does not assert priority, an external physical law, a supply of arbitrary quantum operations from Γ, or a proof that contact occurs with |
| `ST-B002-021` | 2026-12-19 |  | `3-studies/computation/hc4-one-01a29159/README.md` : 3 | Thus any implementation retaining the common ordered prefix costs at least 14. Retaining all nine of either candidate costs at least 15. This is a restriction on implementations. |
| `ST-B002-022` | 2026-12-19 |  | `3-studies/computation/hc4-one-01a29159/README.md` : 31 | Since 100 is divisible by four but not eight, at least five products are needed on z. |
| `ST-B002-023` | 2026-12-19 |  | `3-studies/computation/hc4-one-01a29159/README.md` : 39 | Thus an s-product continuation gives an (s−1)-or-cheaper implementation of g. Consequently s≥6. |
| `ST-B002-024` | 2026-12-19 |  | `3-studies/computation/hc4-one-01a29159/README.md` : 65 | The specific HC₄ values, alignment, local truth table, character sums and ranks were checked computationally. The Lean theorem accepts these as hypotheses. The family extension and dimension argument  |
| `ST-B003-002` | 2026-12-18 |  | `3-studies/computation/pnp-resume-01a29159/orthogonality/README.md` : 55 | It proves P = NP iff their annihilators coincide. For a supplied NP-complete language and exhausting P panels it also proves equality iff some stage has E = 0. |
| `ST-B003-003` | 2026-12-17 |  | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` : 2424 | However, consistency alone does not force superpolynomial work for answering an individually supplied continuation. The explicit linear-cost counterexample establishes that limitation. |
| `ST-B003-004` | not stated |  | `3-studies/computation/pnp-resume-01a29159/README.md` : 5 | The list computation is correct. It cannot certify that a circuit computing the target must satisfy those filters. |
| `ST-B003-005` | 2026-12-18 |  | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a288cc.md` : 117 | This is an additional exhaustive finite result in the supplied encoding. I have not formalized it in Lean. The zero-AND cost applies to decoding the available observations, excluding the dynamics, con |
| `ST-B003-001` | 2026-12-18 |  | `3-studies/computation/pnp-resume-01a29159/context/README.md` : 3 | No checked result here supplies the sequence or the growing family needed to separate the classes. |
| `ST-B003-006` | 2026-12-17 |  | `3-studies/computation/commutation-elimination/README.md` : 5 | Two parity bits per fundamental dependency decide whether this can be done. If it can, independent wedge constraints remove every remaining rival. |
| `ST-B003-008` | 2026-12-17 |  | `3-studies/computation/commutation-elimination/RESULTS.md` : 66 | The identity proved here concerns the record of each starting selection. It does not imply that the actual intermediate prices after every possible future agree with the native model. |
| `ST-B003-007` | 2026-12-17 |  | `3-studies/computation/commutation-elimination/RESULTS.md` : 34 | If a completed word table gives an order upper bound of 2^(w+k), then β=N under every future addition. |
| `ST-B003-009` | 2026-12-17 |  | `3-studies/computation/commutation-elimination/README.md` : 51 | Worst-case polynomial time in the explicit label count and an unrestricted all-price elimination are still unproved. |
| `ST-B003-010` | not stated |  | `3-studies/computation/completeness-pnp-cycle2/p1-multicut-reuse/REPORT.md` : 104 | enables $(r-1)$ AND gates in $F_{\mathrm{conj}}(A) = \prod_{i=1}^r (1 \oplus \ell_i(A))$ to act across $\kappa = L$ cuts simultaneously (`global_xor_conj_mul_transpose_eq_one`), achieving full rank $2 |
| `ST-B003-011` | not stated |  | `3-studies/computation/completeness-pnp-cycle2/p3b-hc4-tri4/REPORT.md` : 35 | for any `D : Dag 12 9` computing `hc4`: any injective `κ : X 3 →+ L 9` into `ker D.M` forces `4 ∣ D.series 0`, contradicting `hc4NineTwoModFour`. |
| `ST-B003-012` | not stated |  | `3-studies/computation/completeness-pnp-cycle2/p3b-hc4-tri4/REPORT.md` : 56 | Lean proves `MC(tri2) ≤ 8` (`tri2_in_8_ands`) and structural lower-bound ingredients (`tri2_needs_all_three_shared_dirs`, `tri2_diff_ideal`, `tri2_coupled_shear`), but an unconditional 7-AND impossibi |
| `ST-B003-014` | not stated |  | `3-studies/computation/completeness-pnp-cycle2/p5-standard-complexity-bridge/REPORT.md` : 28 | for any $L \in \mathrm{ClassNP}$, if either $\forall k, C_0,\ \exists N,\ \mathrm{PanelCost.J}\ 1\ (L\|_N) > C_0 (N + 1)^k$ or $\mathrm{toCoded}\ L \notin \mathrm{PolySignClass}$, then |
| `ST-B003-013` | not stated |  | `3-studies/computation/completeness-pnp-cycle2/p3a-orbit9222/REPORT.md` : 69 | Both `Orbit9222Walsh.lean` and `close_orbit9222.py` operate in the formal-chart zero-correction-kernel model where exterior brackets `(M_s, T_s)` are generated by `pairMatrix` and `cubicSlope` (quadra |
| `ST-B003-015` | not stated |  | `3-studies/computation/hc4-clever-fix/README.md` : 17 | No 13-point cover exists. Fourteen is exact for this catalog, even allowing nonlinear two-input decoders. |
| `ST-B003-016` | not stated |  | `3-studies/computation/hc4-clever-fix/README.md` : 21 | For 57 parities six readings separate all 64 states. This meets the information bound. For the six unit parities use seven. |
| `ST-B003-018` | not stated |  | `3-studies/computation/hc4-clever-fix/README.md` : 23 | The six exceptional parities cannot be returned in the first two observations of a six-reading exact joint decision tree. |
| `ST-B003-019` | not stated |  | `3-studies/computation/hc4-clever-fix/README.md` : 25 | Python constructed the sets and checked the global bounds. The pinned Obelisk finite operation verified all 63 joint minima within the proposed sets and all 63 fixed pairs in separate receipt-replayed |
| `ST-B003-017` | not stated |  | `3-studies/computation/hc4-clever-fix/README.md` : 5 | We count observations of the unknown shift, with the reference H given. These are query counts, independent of any circuit cost for generating spectra. |
| `ST-B004-001` | 2026-12-22 |  | `3-studies/computation/hc4-cubic-mixing/README.md` : 24 | This proves equality of all third differences along the z directions at every base point, under every reparameterization within those slices. |
| `ST-B004-003` | 2026-12-22 |  | `3-studies/computation/hc4-cubic-mixing/README.md` : 33 | It defeats the cubic and coordinate rank tests together. The older spectral test distinguishes it. |
| `ST-B004-005` | 2026-12-22 |  | `3-studies/computation/hc4-cubic-mixing/README.md` : 52 | Python checks the coefficient tables, ranks, parity witnesses and cover. No Lean proof is claimed. |
| `ST-B004-002` | 2026-12-22 |  | `3-studies/computation/hc4-cubic-mixing/README.md` : 7 | All products are Boolean ANDs with free XOR, constants and reuse. |
| `ST-B004-004` | 2026-12-22 |  | `3-studies/computation/hc4-cubic-mixing/README.md` : 48 | These tests constrain the same scalar output without charging products separately. They give no exclusion of every nine-product DAG. |
| `ST-B004-006` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 5 | In the scalar XOR–AND model for directed Hamiltonian parity on four vertices, give the circuit every Boolean function of the six pair differences r for free. It still needs at least six ANDs. |
| `ST-B004-009` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 57 | Elimination and the lemma require a space with ρ≤1. None exists. The same proof applies to any family of cubics in six variables with this minimum variation property. |
| `ST-B004-008` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 20 | Yet 1,936 outputs differ, 1,636 Walsh coefficients disagree modulo 128 and the function has degree six. On zero of the 588 cube-direction choices can even a fresh affine combination of all the wires r |
| `ST-B004-011` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 75 | The new proof is written mathematics with finite Python checks. It has not been formalized in Lean. |
| `ST-B004-007` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 26 | Write the circuit with free XOR, constants, reuse and arbitrary functions of r. |
| `ST-B004-010` | 2026-12-22 |  | `3-studies/computation/hc4-frontier-cut/README.md` : 7 | This is a finite obstruction to a lower-bound method and a conditional strengthening for a class of circuits. P versus NP remains open. |
| `ST-B004-014` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 15 | The 4096 frequencies induce 952 distinct columns, all of Boolean degree two on u. A one-bit decoder can only be constant, identity or complement, so no single reading suffices. |
| `ST-B004-015` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 16 | The 64 possible labels require six bits. The native finite operation selects frequencies 19,26,37,44,81,103 from a 12-probe pool, the unique minimum inside that pool. These six distinguish all possibi |
| `ST-B004-016` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 19 | Hence six independent readings cannot be in one group. The largest possible sum of within-group pair counts is achieved at 5+1, yielding ten. |
| `ST-B004-012` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 5 | These 64 functions have the same whole Walsh spectrum modulo 64. This experiment assumes the residual belongs to this family. |
| `ST-B004-013` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 11 | We count distinct, nonadaptive, selected readings with arbitrary decoding free. This is an observation cost, separate from AND count. |
| `ST-B004-017` | 2026-12-22 |  | `3-studies/computation/hc4-native-repair/README.md` : 26 | Ten is optimal for two-reading coverage. No claim of optimal mean or worst-case cost is made. This separation does not imply a gate lower bound for HC₄ or resolve P versus NP. |
| `ST-B004-018` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 20 | [Exhaustion](closed.py) tests all 256 unions for pairwise XOR coverage. The smallest has 18 slots. |
| `ST-B004-022` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 15 | States 0 and 1 agree on Q, yet turn by B distinguishes their successors. The compiled quotient for Q has 64 classes and passes reuse and reversible. |
| `ST-B004-023` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 26 | Its gate counts are 3 AND, 350 XOR and 9 INV. The two-reading cost refers to the slot interface, not total circuit size. |
| `ST-B004-019` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 22 | This minimum applies to the 64 readings Q+a·u with permutation-only updates for these six generators and pair XOR readout. It is not a minimum over arbitrary encodings. |
| `ST-B004-020` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 9 | The basis comparison table, permitted turns and their order are supplied. No metric, phase-sensitive equality or physical timing law is presumed. |
| `ST-B004-021` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 7 | This model does not compute H from scratch or obtain u for free from an unknown circuit. |
| `ST-B004-024` | 2026-12-22 |  | `3-studies/computation/hc4-obl-compose/README.md` : 13 | The emitted covers proofs concern evaluated tables. They do not by themselves prove the compiler correct. |
| `ST-B004-025` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 9 | For any Boolean f on twelve bits, f=H exactly when both tests pass. |
| `ST-B004-027` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 28 | There are 66 quadratic and 12 linear unknowns. The certificate supplies 78 triples. Each row has exactly one new unknown after previously listed terms are removed. |
| `ST-B004-028` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 32 | At modulus 64 even all 4096 frequencies fail to detect adding the linear parity of mask 9. This changes 2048 decisions and leaves every cubic test unchanged. |
| `ST-B004-030` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 40 | The algebra and enumeration are separate from the kernel. This proof has not been checked in Lean. |
| `ST-B004-026` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 14 | This applies to arbitrary mixing and shared gates, regardless of circuit size. It characterizes the output. It supplies no lower bound on the number of gates that can meet those conditions. |
| `ST-B004-029` | 2026-12-22 |  | `3-studies/computation/hc4-residual-audit/README.md` : 36 | Full column rank on nonconstant residual terms and a non-self-negative DC residue suffice for exact identification. This is a sufficient criterion. Rank is instance dependent. |
| `ST-B004-031` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 13 | Thus **I = A + Δ as a comparison profile**. Against A through G the sides agree by silence of Δ. Against H they agree because Δ pairs to one with H. Against I both sides vanish. |
| `ST-B004-033` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 11 | The census re-enumerates 16,512 two-participant extensions using the linked study's rule. Exactly twelve preserve each unique choice G,E,F twice, return after six and distinguish the first lap. |
| `ST-B004-034` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 21 | Menus differ in 48 of 72 comparisons. In the mask-126 example at step five, without I the menu is E→D or H→D. With I only E→D survives. |
| `ST-B004-035` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 15 | The [eight-port program](Derived.obl) produces the ninth as an expression and puts it in a nine-entry roster. The program supplies the roster. |
| `ST-B004-032` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 5 | The 18-slot HC₄ implementation accepts externally chosen basis turns. Its closure theorem does not select them. |
| `ST-B004-036` | 2026-12-22 |  | `3-studies/computation/hc4-thread-crosswalk/README.md` : 23 | The experiment does not derive H, spontaneous enlistment, a timing rule or a physical storage bound. |
| `ST-B005-001` | not stated |  | `3-studies/computation/multi-cut-complexity/REPORT.md` : 3 | In the unrestricted single-output XOR–AND model, a conjunction on fresh variables costs exactly its own number of ANDs even when XORed with an arbitrary function. |
| `ST-B005-004` | not stated |  | `3-studies/computation/multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md` : 9 | Lean checks both exclusions. All 4,096 rows check the upper bound. |
| `ST-B005-005` | not stated |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/deficient/RESULT.md` : 3 | For the original 32-input SAT template, no degree-tight circuit can begin with a raw rank-four triple supported on six or fewer coordinates. |
| `ST-B005-002` | not stated |  | `3-studies/computation/multi-cut-complexity/REPORT.md` : 9 | These are mathematical arguments with finite Python checks. No Lean proofs were built or kernel-checked here. |
| `ST-B005-003` | not stated |  | `3-studies/computation/multi-cut-complexity/REPORT.md` : 67 | Neither construction yields ω(n). There is no proof here for general Boolean HC, unrestricted A₅ satisfiability, or an NP circuit separation. |
| `ST-B006-001` | 2026-12-18 |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/REPORT54.md` : 3 | 151 of 199 normalized first-three-gate patterns are excluded. 38 rank-five and 10 rank-six patterns remain open. |
| `ST-B006-002` | 2026-12-18 |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint83/REPORT83.md` : 21 | Odd accepting parity forces s≥31. At equality the product of the 62 affine operands supplies the entire top coefficient, the determinant of their linear parts. Thus they form a basis. |
| `ST-B006-004` | 2026-12-18 |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/REPORT.md` : 3 | I constructed 4,993 explicit 31-AND DAGs. Each agrees with the target on the three highest ANF layers, every pair incidence, every vertex parity, W/2 modulo 8 at every frequency, and W/2 modulo 16 at  |
| `ST-B006-003` | 2026-12-18 |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/REPORT54.md` : 178 | The kernel checks the listed identities on the supplied data. The circuit-to-chart reduction, orbit coverage, table construction, dual extraction, flat enumeration, mapping of packed bits to indices a |
| `ST-B006-005` | 2026-12-18 |  | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md` : 3 | The earlier general fold, period requirement, one-word rank-24 condition, and the proposed universal fifth-direction search are withdrawn. |
| `ST-B007-001` | not stated |  | `3-studies/computation/multi-cut-complexity/obelisk-sink-reduction/REPORT.md` : 15 | For $1\le j\le2m-2$ the minimum width to save $j$ gates is $1+\lceil3j/2\rceil$. The last two savings thresholds are $3m-1$ and $3m$. |
| `ST-B007-002` | not stated |  | `3-studies/computation/multi-cut-complexity/obelisk-sink-reduction/REPORT.md` : 24 | Their normalized Walsh residues agree at every named frequency. Minimum circuits have identical raw operand and bypass masks. One extra bit separates them. |
| `ST-B007-003` | not stated |  | `3-studies/computation/multi-cut-complexity/sink-rank-two/REPORT.md` : 6 | **Directed HC₄ needs at least nine AND gates.** Consequently even a free two-bit decoder requires at least eight paid gates. The obstruction is a rank gap of **30 versus at most 28** for the degree-fo |
| `ST-B007-004` | not stated |  | `3-studies/computation/multi-cut-complexity/obelisk-sink-reduction/REPORT.md` : 200 | A free decoder, affine preprocessing, the choice of record and the signed HC₄ substitutions are supplied features of the experiments. |
| `ST-B007-005` | not stated |  | `3-studies/computation/multi-cut-complexity/obelisk-sink-reduction/REPORT.md` : 178 | This does not determine optimal unrestricted encoder cost. Neither the HC₄ nor the two-quartic row is labeled a proved saving. |
| `ST-B007-006` | not stated |  | `3-studies/computation/multi-cut-complexity/sources/eth/README.md` : 3 | A deterministic algorithm solves 3-SAT on *n* variables in time 2<sup>o(*n*)</sup>, which refutes the Exponential Time Hypothesis (ETH). |
| `ST-B007-007` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/computation/README.md` : 3 | **With three active charges, networks of Obelisk’s otherness relation can represent every finite Boolean truth table. With just two active charges, they cannot represent NAND.** |
| `ST-B007-008` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/computation/README.md` : 48 | Combine three valid assignments by taking their parity at every port. Every constraint and every fixed value survives, including on hidden ports. The NAND rows $001$, $011$ and $101$ would therefore f |
| `ST-B007-011` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!prior-art-2026-12-12/Computation.md` : 5 | In the model below, a direct NAND needs four private vertices. At that size, every realization has the same wiring up to exchanging inputs and renaming private vertices. Each legal input then has exac |
| `ST-B007-015` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/copy/README.md` : 70 | **Keep only batches.** For any family of positive batch sizes, fuse within each batch. The combined comparison reflects every original equality if and only if the sizes have no common divisor greater  |
| `ST-B007-018` | 2026-12-11 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!inevitability/boundary.md` : 54 | **Replacement theorem.** Two interiors give the same three-message answer under every continuation exactly when $R_G=R_{G'}$. |
| `ST-B007-019` | 2026-12-11 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!inevitability/boundary.md` : 100 | An exact self-contained summary requires at least $B_n$ bits in the worst case, even allowing variable-length binary strings, since there are only $2^{B_n}-1$ strings shorter than $B_n$. |
| `ST-B007-013` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!prior-art-2026-12-12/Computation.md` : 96 | The short lemma above is a mathematical proof in prose. The four-helper classification relies on the Python enumeration. |
| `ST-B007-009` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/computation/README.md` : 15 | This model allows the design of finite networks, connecting ports and leaving internal assignments hidden. Those are the assumptions that turn a table into a language for computation. |
| `ST-B007-016` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/copy/README.md` : 9 | To test necessity I used the [existing charge table](../ChargeRefinements.lean) and granted the [signed record construction](../bridges/README.md) and its full exchange |
| `ST-B007-010` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/computation/README.md` : 52 | The result is finite Boolean expressiveness under the stated wiring rules. Execution dynamics, unbounded writable memory, resource bounds for efficient simulation, and quantum universality require sep |
| `ST-B007-017` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!forcing/copy/README.md` : 95 | It cannot replace the extra identification used to reach the rational quotient. A physical interpretation still has to justify which distinctions an observation should preserve. |
| `ST-B007-020` | 2026-12-11 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!inevitability/boundary.md` : 100 | The worst case permits very large interiors. It is not a lower bound on every individual instance or on the runtime of answering one question. |
| `ST-B007-012` | 2026-12-12 |  | `3-studies/computation/Obelisk-Computation-Prior-Art.zip!prior-art-2026-12-12/Computation.md` : 5 | **Finite Boolean universality is known. The specific 17-edge NAND is recoverable from an earlier OR diagram.** |
| `ST-B008-001` | 2026-12-12 |  | `3-studies/computation/Obelisk-Execution.zip!forcing/axiom/README.md` : 3 | **Two responses agree exactly when the other anchors coincide or the probe is the shared anchor.** |
| `ST-B008-002` | 2026-12-12 |  | `3-studies/computation/Obelisk-Execution.zip!forcing/universal/README.md` : 16 | The starting ports generate infinitely many distinct ports. The entire generated exchange structure is the harmonic projective line over the rationals, up to the unique relabelling that respects the s |
| `ST-B008-005` | 2026-12-12 |  | `3-studies/computation/Obelisk-Execution.zip!forcing/execution/README.md` : 5 | **The port axiom leaves the physical choice open. It does rule out a single total internal evaluator of all expressions when a program and its input are each one port.** |
| `ST-B008-003` | 2026-12-12 |  | `3-studies/computation/Obelisk-Execution.zip!forcing/axiom/README.md` : 30 | This is a proposed law. The earlier record of charge and otherness does not itself select the law. There is no shortest-description claim. |
| `ST-B008-004` | 2026-12-12 |  | `3-studies/computation/Obelisk-Execution.zip!forcing/axiom/README.md` : 77 | It gives no global permanent charge labelling, no choice of the real completion, no metric and no derivation of every theorem of Obelisk. |
| `ST-B009-001` | 2026-12-18 |  | `3-studies/computation/odd-routing/session-synthesis/README.md` : 356 | **Persistence can force distinctions without forcing one code for them. Participation can make a report more powerful without making other answers less accessible.** |
| `ST-B009-002` | 2026-12-18 |  | `3-studies/computation/odd-routing/Arbitrary.md` : 65 | This identification and the passage from finite reachable records to the group are written deductions. The intermediate algebra, transport obstruction, rival and positive circuits, and recovery tests  |
| `ST-B009-003` | 2026-12-18 |  | `3-studies/computation/odd-routing/Review18.md` : 17 | For each fixed first label and preparation of a reusable v7 machine, the two persistent endpoints suffice to answer this question on all matched pairs of histories through five results if and only if  |
| `ST-B009-004` | 2026-12-18 |  | `3-studies/computation/odd-routing/Review18.md` : 44 | The earlier implication that recovering the full menu through four results forces regularity is valid. Its premise is impossible in this class. |
| `ST-B009-005` | 2026-12-18 |  | `3-studies/computation/odd-routing/Overlap.md` : 36 | The fixed gate order and the initial active pair are supplied. The cycle demonstrates existence, not arbitrary externally chosen continuations or emergence of the wiring from the mixed table. |
| `ST-B009-006` | not stated |  | `3-studies/computation/pnp-ceiling/README.md` : 39 | Thus a sound lower bound from the linear record alone is at most n−1 on every odd target, and this is tight. |
| `ST-B009-007` | not stated |  | `3-studies/computation/pnp-ceiling/README.md` : 53 | Thus the table decodes the entire centered truth table. Conversely translating f leaves T unchanged, and the center translates by the same vector because the weight is odd. Equality of tables is equiv |
| `ST-B009-009` | not stated |  | `3-studies/computation/pnp-ceiling/README.md` : 71 | Thus even NP-complete decisions can be padded to saturate every linear comparison rank at every padded length. No assumption on P versus NP enters the argument. The explicit lower-bound problem remain |
| `ST-B009-010` | not stated |  | `3-studies/computation/pnp-ceiling/README.md` : 75 | Lean verifies an abstract point-evaluation lemma for product-preserving bijections and the fibre decoder implication. The direct coordinate decoder, circuit counting and reductions above are written p |
| `ST-B009-008` | not stated |  | `3-studies/computation/pnp-ceiling/README.md` : 7 | Constants, XOR and fan-out are free. Count binary AND gates in an arbitrary ordered straight-line program. |
| `ST-B009-011` | not stated |  | `3-studies/computation/pnp-controlled-turns/README.md` : 17 | Jointly preparing all fixed settings as outputs from x,y costs exactly m+r. Computing F from x,y,a also costs exactly m+r. |
| `ST-B009-012` | not stated |  | `3-studies/computation/pnp-controlled-turns/README.md` : 29 | For each nonzero such difference and each proposed constant c there must be a row x where the change of the target differs from c at every z. Then a scalar Build using k crossings satisfies \|S\| ≤ 2^k. |
| `ST-B009-013` | not stated |  | `3-studies/computation/pnp-controlled-turns/README.md` : 39 | The cost gap is unbounded even with identical span and identical single-edge access. For m=16 the comparison is 80 versus at most 33. |
| `ST-B009-014` | not stated |  | `3-studies/computation/pnp-controlled-turns/README.md` : 43 | The theorem RecCost.bound is kernel checked. The specific polynomial application and the joint lower bound are written deductions. |
| `ST-B009-015` | not stated |  | `3-studies/computation/pnp-controlled-turns/README.md` : 43 | No claim of a general circuit separation follows. In particular the scalar lower bound is linear in total input length 2m+r. The independent switches are part of this target. No assertion is made that |
| `ST-B009-016` | not stated |  | `3-studies/computation/pnp-cycle10/REPORT.md` : 14 | For any `DagBound n s f` (`s` AND gates, unlimited free XORs, arbitrary nonlinear reuse) and every frequency `t`, `(2 : ℤ) ^ (n - s) ∣ walshSum f t`. |
| `ST-B009-017` | not stated |  | `3-studies/computation/pnp-cycle10/REPORT.md` : 16 | For any `m`-output `s`-AND circuit (`1 ≤ m`, `v < n`) where every nonzero output mask `λ ≠ 0` has some frequency `t_λ` with `¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot λ G) t_λ)`, we have **`(n - v) + ( |
| `ST-B009-018` | not stated |  | `3-studies/computation/pnp-cycle10/REPORT.md` : 31 | Independently reproduces Cycle 8's **`2n - 3`** (`wiedemannInvVec`: `5` on `𝔽_16`, `13` on `𝔽_256`) and **`3n/2 - 2`** (`wiedemannCubeVec`: `4` on `𝔽_16`, `10` on `𝔽_256`) with **zero hyperplane restr |
| `ST-B009-019` | not stated |  | `3-studies/computation/pnp-cycle10/REPORT.md` : 9 | all `4/4` theorems depend strictly on `[propext, Classical.choice, Quot.sound]`. |
| `ST-B009-020` | not stated |  | `3-studies/computation/pnp-cycle10/REPORT.md` : 36 | Global `2`-adic Walsh divisibility `2^{n - s} ∣ W_f(t)` is **completely non-decaying** in the restriction sense, yet for any single-output function it caps unconditionally at **`s ≤ n`** (since `2^{n  |
| `ST-B009-021` | not stated |  | `3-studies/computation/pnp-cycle11/REPORT.md` : 15 | `M₀.rank ≤ 2 * (g - w) + Δ.rank` (and `≤ 2 * (g - w) + c_max`) whenever `(M₀ + Δ).rank ≤ 2 * (g - w)` and `Δ.rank ≤ c_max`. |
| `ST-B009-022` | not stated |  | `3-studies/computation/pnp-cycle11/REPORT.md` : 30 | In the `dimA = 0, \|I\| = 1` branch, matching `2 s₁ + 4 s₂ + 8 s₃ ≡ 2(sg_t + 4 h_t) (mod 16)` locks the phase mismatch directly to the pair-layer parity: **`(s₁ = sg_t) ↔ (s₂ % 2 = 0)`** |
| `ST-B009-023` | not stated |  | `3-studies/computation/pnp-cycle11/REPORT.md` : 20 | `margin = 0`: **`36/64`** killed by `448`-budget alone (`28/64` killed by mod-16 Walsh divisibility, `0` survivors). |
| `ST-B009-024` | not stated |  | `3-studies/computation/pnp-cycle11/REPORT.md` : 9 | all `7/7` theorems strictly within `[propext, Classical.choice, Quot.sound]` |
| `ST-B009-025` | not stated |  | `3-studies/computation/pnp-cycle11/REPORT.md` : 34 | Eliminating the `14` classified `d = 0` `(dimA, odd_active)` profiles (plus the remaining non-uniform `d = 1` and general `d = 2` regimes). |
| `ST-B009-026` | not stated |  | `3-studies/computation/pnp-cycle12/REPORT.md` : 15 | **`195,708 / 195,708`** completions fail mod-16 Walsh divisibility (`0` survivors). |
| `ST-B009-027` | not stated |  | `3-studies/computation/pnp-cycle12/REPORT.md` : 28 | **`a₁ = 9`**: **`0` active pairs** (`84` active triples), forcing `L₀ = L₂ = 0` and exact mod-8 reduction |
| `ST-B009-028` | not stated |  | `3-studies/computation/pnp-cycle12/REPORT.md` : 31 | **Orbit `9222`**: `0` survivors across all `195,708` completions tested up to `slack = 4` (`budget ≤ 452`); `8` charts remain above `452` |
| `ST-B009-029` | not stated |  | `3-studies/computation/pnp-cycle12/REPORT.md` : 32 | full elimination of all `14` `d = 0` profiles (plus non-uniform `d = 1`, general `d = 2`) remains open. |
| `ST-B010-001` | not stated |  | `3-studies/computation/pnp-cycle13/REPORT.md` : 22 | Combined with Cycle 12 (`slack = 0, 2, 4` across `195,708` completions), **zero** completions survive anywhere across `slack ∈ {0, 2, 4, 6, 8, 10, 12}` (`budget ≤ 460`). |
| `ST-B010-002` | not stated |  | `3-studies/computation/pnp-cycle13/REPORT.md` : 11 | ran exact meet-in-the-middle ($k = (k - 3) + 3$) across **all** `(chart, t)` pairs with `base_sum ∈ {454, 456, 458, 460}`. |
| `ST-B010-003` | not stated |  | `3-studies/computation/pnp-cycle13/REPORT.md` : 47 | Because `d_s = rank(M_s)/2` is derived from the formal-chart bilinear matrix `M_s`, a nonzero correction kernel that lowers `rank(M_s)` itself by at least `2 * max(d_s - w_new) ≥ 2` (and up to `12` on |
| `ST-B010-004` | not stated |  | `3-studies/computation/pnp-cycle14/REPORT.md` : 15 | Combined with `gamma2Rank_ne_30` (`HC4DividedSquareKill.lean`), **16 / 16 `[c₀, c₁, c₂]` profiles** in the indicator-weighted `a₁ = 9` model are **100% unconditionally eliminated**. |
| `ST-B010-006` | not stated |  | `3-studies/computation/pnp-cycle14/REPORT.md` : 21 | If `D.b 8 = 0`, gate `8` is completely unused by both internal gates and the output, collapsing `D` to a `Dag 12 8` computing `hc4` — already proved `False` by `Nine.Target.noEight`! Thus **`D.b 8 = 1 |
| `ST-B010-007` | not stated |  | `3-studies/computation/pnp-cycle14/REPORT.md` : 24 | **7 / 14** Cycle-11 `d = 0` profiles eliminated; only `dimA = 0: [7],[5],[3],[1]` and `dimA = 1: [3,3],[3,1],[1,1]` remain in `d = 0` |
| `ST-B010-008` | not stated |  | `3-studies/computation/pnp-cycle14/REPORT.md` : 26 | ## 3. Complete Cycle 14 Lean 4.36.0 Verification (**31 / 31 Theorems Across 4 `Init`-Only Modules**, `LEAN_RC=0`) |
| `ST-B010-005` | not stated |  | `3-studies/computation/pnp-cycle14/REPORT.md` : 10 | In the `[c₀, c₁, c₂]` indicator-weighted model (`codim(H_i) ≤ 2` for all `i ∈ {0..8}` — covering **all 16 even-`c₂` profiles AND all odd-`c₂` pencils**!), each `z_i(t) = 1_{H_i}(t)` has `deg_ℤ(z_i) ≤  |
| `ST-B010-012` | not stated |  | `3-studies/computation/pnp-cycle15/REPORT.md` : 29 | *(Note: Corrects Cycle 11's enumeration script bug that emitted even second entries `[7,2], [5,4], [5,2]` instead of valid odd `[7,1], [5,3], [5,1]`.)* |
| `ST-B010-009` | not stated |  | `3-studies/computation/pnp-cycle15/REPORT.md` : 20 | this unconditionally eliminates **9 / 14** valid `d = 0` odd-coset profiles — with **`[7]`, `[7, 1]`, `[5, 3]`, `[5, 1]`, `[3, 3]` impossible for *every* Boolean function $f : \mathbb{F}_2^{12} \to \m |
| `ST-B010-010` | not stated |  | `3-studies/computation/pnp-cycle15/REPORT.md` : 15 | Every odd-active coset $S_v$ of size $a_v$ loses **at least $a_v + 1$ linear dimensions** out of $2 a_v$ coordinates in $L\,9$ |
| `ST-B010-011` | not stated |  | `3-studies/computation/pnp-cycle15/REPORT.md` : 18 | Because $D.M(A_{\text{lin}} x) = (x, 0)$ with $\ker D.M = \{0\}$ forces $A_{\text{lin}} : T_0 \to L\,9$ to be injective ($\dim T_0 = 12 - \dim A$) |
| `ST-B010-013` | not stated |  | `3-studies/computation/pnp-cycle15/REPORT.md` : 36 | Open (`margin 2`) \| Low-activity $\sum a_v \le 5$ frontier (`pol(Q)` on `6` gates) |
| `ST-B010-014` | not stated |  | `3-studies/computation/pnp-cycle16/REPORT.md` : 13 | **Unconditionally eliminates Profile `[5]`** (`dimA = 0, a_1 = 5`: `12 ≤ 11 → False`), sealing **`10 / 14`** valid `d = 0` profiles (`0 / 9` empirical survivors across `150,000` all-live trials) and p |
| `ST-B010-016` | not stated |  | `3-studies/computation/pnp-cycle16/REPORT.md` : 18 | In particular, **no depth-1 gate (and never Gate `0`) can ever belong to any singleton active coset `a_v = 1`** (`[1]`, `[3, 1]`, `[1, 1]`), and at most `1` gate of any `a_v = 3` coset (`[3]`, `[3, 1] |
| `ST-B010-015` | not stated |  | `3-studies/computation/pnp-cycle16/REPORT.md` : 8 | By `HC4Nine.Target.noEight`, every gate $i \in \{0..8\}$ of any `Dag 12 9` computing `HC_4` is live ($D.b_i = 1$ or $\exists j > i,\; r_{j, i} \ne (0,0)$). |
| `ST-B010-017` | not stated |  | `3-studies/computation/pnp-cycle16/REPORT.md` : 39 | Open (`+1` bit) \| `\|S_{v_0} ∩ Depth1\| ≤ 1`; `0 / 80,000` random `2`-mod-`4` hits |
| `ST-B010-018` | not stated |  | `3-studies/computation/pnp-cycle17/REPORT.md` : 5 | unconditionally eliminating **both** remaining `dim(A_lin) = 1` odd-coset profiles **`(1, [3, 1])`** and **`(1, [1, 1])`** and advancing global `d = 0` profile closure from **`10 / 14` (`71.4%`) to `1 |
| `ST-B010-019` | not stated |  | `3-studies/computation/pnp-cycle17/REPORT.md` : 24 | **No `3D` Affine Odd Cover (`256 > 224` Barrier)**: Any `3`-dimensional (`8`-point) affine subspace $q_0 + U_3 \subseteq (\mathbb{F}_2^2)^3$ on which $\operatorname{ind}_3 \equiv 1$ is $\operatorname{ |
| `ST-B010-020` | not stated |  | `3-studies/computation/pnp-cycle17/REPORT.md` : 31 | Hence $\alpha_b = 1$ for **all** $b \in J$, giving $\operatorname{pol}(\delta)\|_{L_J \times L_J} = \bigoplus_{b \in J} \omega_b$ of rank **`8 > 6 = rank(pol(Target.phase))`** |
| `ST-B010-021` | not stated |  | `3-studies/computation/pnp-cycle17/REPORT.md` : 40 | Symmetry-reduced `100%` exhaustive verification across **all `210`** $\mathrm{GL}(2,\mathbb{F}_2)^6 \times S_6$ codimension-$\le 2$ orbits $\times$ **`364,560`** rank-`4` subspace pairs |
| `ST-B010-022` | not stated |  | `3-studies/computation/pnp-cycle17/REPORT.md` : 88 | the entire `HC_4` (`Dag 12 9`, `d = 0`, `ker D.M = {0}`) lower-bound frontier reduces to two single-coset (`T_0 = \mathbb{F}_2^{12}`) profiles: |
| `ST-B010-023` | not stated |  | `3-studies/computation/pnp-cycle3/REPORT.md` : 32 | For every `C deg δ : ℕ`, for all sufficiently large $m$, no `Decider` of query-mixing depth $\le \delta$ computing `eval_S (m + 1)` has $p \le C (8\binom{m}{3} + 1)^{\mathrm{deg}}$. |
| `ST-B010-026` | not stated |  | `3-studies/computation/pnp-cycle3/REPORT.md` : 49 | `tightness_identity_decider_depth_log` proves that rank across the single $(A \mid u)$ cut cannot push past $\delta = \lceil \log_2 m \rceil$ |
| `ST-B010-027` | not stated |  | `3-studies/computation/pnp-cycle3/REPORT.md` : 50 | `linear_subspace_indicator_decider` and `F_cocycle` prove that no superlinear bound can be extracted solely from evaluations of $S_m$ on the `SQS(m)` parity-cocycle subspace $\{105, 150\}^t$ |
| `ST-B010-024` | not stated |  | `3-studies/computation/pnp-cycle3/REPORT.md` : 13 | All 19 audited headline theorems depend strictly on `[propext, Classical.choice, Quot.sound]` |
| `ST-B010-025` | not stated |  | `3-studies/computation/pnp-cycle3/REPORT.md` : 13 | Built directly on `ObeliskV6.Analysis.Information.SignCircuitCut` (`Prog`, `Decider`, `otherOp`, `changeOp`). |
| `ST-B010-028` | not stated |  | `3-studies/computation/pnp-cycle4/REPORT.md` : 52 | Across **every** balanced majority cut $C$, any unrestricted-depth `Decider` computing `eval_S` or `eval_K k` satisfies $s^3 \le 2 \cdot c_{\mathrm{cross}}(C) + 1$ ($c_{\mathrm{cross}}(C) \ge \lfloor  |
| `ST-B010-029` | not stated |  | `3-studies/computation/pnp-cycle4/REPORT.md` : 45 | Every unique-solution `FactoredDAG` computing `eval_S` or `eval_K k` on `Instance (7s - 9)` satisfies $2s^3 - 2 \le p_{\mathrm{fb}} = \Omega(M)$. |
| `ST-B010-032` | not stated |  | `3-studies/computation/pnp-cycle4/REPORT.md` : 49 | Neither `[H w = c]` nor `![H w = c]` (for any codimension $d$) can compute `eval_S` or `eval_K k` on `Instance (7s - 9)`, since $3^{s^3}$ and $4^{s^3} - 3^{s^3}$ are odd $> 1$. |
| `ST-B010-030` | not stated |  | `3-studies/computation/pnp-cycle4/REPORT.md` : 89 | Proving `PanelCost.J 1 > C_0 (M + 1)^k` (the exact hypothesis of `UnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`) reduces cleanly in Cycle 5 to bounding effective per- |
| `ST-B010-031` | not stated |  | `3-studies/computation/pnp-cycle4/REPORT.md` : 87 | Cycle 4 logs **Dead-Route C2 (`tightness_subset_decider_depth_log`)**: across any single fixed $(A \mid u)$ cut of dimension $D \le M$, query-mixing rank saturates at $\delta = \lceil \log_2 D \rceil |
| `ST-B010-033` | not stated |  | `3-studies/computation/pnp-cycle5/REPORT.md` : 19 | subsetIncidence_optimal_dag_walsh_rigidity` (every optimal `(2D - 1)`-gate DAG has injective `M`, singleton top fibres at all `4^D` frequencies, and `spaceSize W (2D - 2)`). |
| `ST-B010-034` | not stated |  | `3-studies/computation/pnp-cycle5/REPORT.md` : 14 | `subsetIncidence_panelCost_J_exact_all_widths` (`J_w = 2D - min(w, 2D)`), and `unrestricted_depth_cubic_panelCost_all_widths` (`PanelCost.J (s^3) ≥ s^3 = Ω(M)` on `eval_S` and `eval_K`). |
| `ST-B010-036` | not stated |  | `3-studies/computation/pnp-cycle5/REPORT.md` : 23 | an explicit `1`-`.change`-gate broadcast decider `D_bcast` triggers `mixedRect = true` and `c_cross ≥ 1` across `C(2k, k) - 2` balanced cuts (`922/924` at `k = 6`), certifying why naive gate-by-gate c |
| `ST-B010-035` | not stated |  | `3-studies/computation/pnp-cycle5/REPORT.md` : 7 | `24/24` headline theorems depend strictly on subsets of `[propext, Classical.choice, Quot.sound]`, and all **5/5 Section-1 `ForceDictionary` theorems** are **choice-free** |
| `ST-B010-037` | not stated |  | `3-studies/computation/pnp-cycle5/REPORT.md` : 28 | `ClassP ≠ ClassNP` remains **strictly conditional** on proving a superpolynomial `PanelCost.J 1` lower bound (`Ω(M) → ω(poly(M))`). |
| `ST-B010-038` | not stated |  | `3-studies/computation/pnp-cycle6/REPORT.md` : 13 | Every `D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ` over `V8.Bit` vanishes identically on `ker(Xᵀ) × ker(Xᵀ)`. |
| `ST-B010-039` | not stated |  | `3-studies/computation/pnp-cycle6/REPORT.md` : 34 | On `Delta_S5_xor_FP_M80` (`S_5 ⊕ F_P`), the pair-XOR rank `76` strictly exceeds the maximum individual slice rank `74`, sharpening the `V8` shared-lift lower bound via `v8_multi_test_xor_rank_le_two_r |
| `ST-B010-040` | not stated |  | `3-studies/computation/pnp-cycle6/REPORT.md` : 19 | Dead-Route C3's `[0, J_k; J_k, 0]` (`bcastPolarMat k`) lies in `sharedLiftSubmodule X` with `X.rank ≤ 1` (`N = 0`). |
| `ST-B010-041` | not stated |  | `3-studies/computation/pnp-cycle6/REPORT.md` : 37 | A single shared-lift layer `X : Matrix m n V8.Bit` satisfies `rank(X) ≤ m` and `dim sharedLiftSubmodule X ≤ r(m - r) + C(r, 2) ≤ C(m, 2)`. Therefore, `V8` shared-lift polarization bounds alone sharpen |
| `ST-B010-042` | not stated |  | `3-studies/computation/pnp-cycle7/REPORT.md` : 12 | lifting $8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{HC}_4^{\oplus r})$ ($\frac{2}{3}n + 1$ on $n = 12r$ wires, shattering the $n/2 = 6r$ symplectic rank ceiling and Cycle 6's $3r$ quadratic floor |
| `ST-B010-043` | not stated |  | `3-studies/computation/pnp-cycle7/REPORT.md` : 14 | proves unconditional super-`n` bounds $n + 1 \le J_1(F_n)$ ($n \ge 9$), $n + 7 \le J_1(F_n)$ ($n \ge 11$), and $n + 27 \le J_1(F_n)$ ($n \ge 13$). |
| `ST-B010-045` | not stated |  | `3-studies/computation/pnp-cycle7/REPORT.md` : 141 | However, all proved unrestricted circuit lower bounds remain linear ($\Omega(n)$), whereas `cycle7_pure_obelisk_breakthrough_master` requires superpolynomial growth $\forall k, C_0,\, \exists N,\, C_0 |
| `ST-B010-046` | not stated |  | `3-studies/computation/pnp-cycle7/REPORT.md` : 162 | Explicit construction of low-$d$ ($d = O(\log q)$) directional affine dispersers in $\mathrm{NP}$ \| **Deferred (Open)** |
| `ST-B010-047` | not stated |  | `3-studies/computation/pnp-cycle8/REPORT.md` : 40 | At $k = 2$ ($n = 4$, $\mathbb{F}_{16}$) this gives **$s \ge 5$** (matching the exact minimum 5-AND shared inverter over $\mathbb{F}_{16}$!), at $k = 3$ ($n = 8$, the AES S-box field $\mathbb{F}_{256}$ |
| `ST-B010-048` | not stated |  | `3-studies/computation/pnp-cycle8/REPORT.md` : 16 | Because `WiedemannTower k` is a field, $H \ne 0$, $W \ne 0$, and $H \ne W$ ($H + W \ne 0$) imply $H W (H + W) \ne 0$ for **every** $A \in \mathbb{F}_{2^{2^k}}$, making $x \mapsto x^3$ (`wiedemannCubeV |
| `ST-B010-049` | not stated |  | `3-studies/computation/pnp-cycle8/REPORT.md` : 91 | Cycle 8 proves unconditional, zero-search explicit multi-output $\{\oplus, \wedge, 1\}$ lower bounds up to **$2n - 3$** (`wiedemannInvVec k`), **$3n/2 - 2$** (`wiedemannCubeVec k`), and **$5n/2 - d -  |
| `ST-B010-050` | not stated |  | `3-studies/computation/pnp-cycle8/REPORT.md` : 92 | Each linearized prefix gate imposes $1$ affine equation (`prefix_idempotent_flat_linearization_c8`), exhausting $\mathbb{F}_2^q$ at $p \le q - d$; simultaneously preserving $r \ge 2$ independent direc |
| `ST-B010-051` | not stated |  | `3-studies/computation/pnp-cycle9/REPORT.md` : 15 | For any two surjective linear forms `ℓ, r : (Fin n → ZMod 2) →ₗ[ZMod 2] ZMod 2`: `4 * \|{ℓr = 1}\| = 2^n` and `4 * \|{ℓr = 0}\| = 3 * 2^n`. |
| `ST-B010-052` | not stated |  | `3-studies/computation/pnp-cycle9/REPORT.md` : 20 | For any circuit with `p` prefix gates and `r` suffix gates (`s = p + r`), every execution fibre `F_β` obeys `nlRankOn F_β G ≤ r` and **`p + nlRankOn F_β G ≤ p + r`**. |
| `ST-B010-053` | not stated |  | `3-studies/computation/pnp-cycle9/REPORT.md` : 25 | At **`p = 8`**: Cycle 8's linear hyperplane restriction has `2^8 / 2^8 = 1` point remaining (`0` nonlinear outputs). Cycle 9's nonlinear zero locus `V(I_8)` keeps **`26.3` avg points** (`min 17`, **`2 |
| `ST-B010-054` | not stated |  | `3-studies/computation/pnp-cycle9/REPORT.md` : 31 | **Dead-Route C8 logged**: cardinality-only zero-locus quotienting cannot push `Ω(n) → ω(n)`. Breaking superlinear `PanelCost.J 1` requires a global invariant that does *not* decay by a constant factor |
| `ST-B011-001` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 63 | This proves the lower bound of 72 in the stated model. It excludes the old partition example as a realization of this circuit, without asserting that arbitrary partitions violate the older pair bounds |
| `ST-B011-003` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 11 | Each edge contributes xᵢyᵢ + xⱼ(yⱼ + wⱼ(xᵢwᵢ)), costing four ANDs. |
| `ST-B011-004` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 61 | Thus every path has at least (C+F)/2 ≥ 384 directed agreements. Their mean is at most 343. Contradiction. |
| `ST-B011-006` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 69 | The Lean file checks cancellation, the cross determinant implication and numerical contradiction. The full sweep and counting proof above are written arguments. |
| `ST-B011-002` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 7 | Work in the Boolean ring over F₂, so addition is XOR and bits satisfy u²=u. All 108 input bits are independent. Constants, XOR, fan-out and arbitrary reuse are free. Charge binary ANDs. |
| `ST-B011-005` | not stated |  | `3-studies/computation/pnp-directed-72/README.md` : 67 | With four marked gates or even three, earlier nonlinear wires may require several separate cancellations. The general m+n claim remains open. |
| `ST-B011-007` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 57 | This proves the lower bound for every split, even after granting the extra free functions. Together with extraction and the construction it proves MC(F)=2m. |
| `ST-B011-008` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 15 | This costs \|L\| + \|R\| + m = 2m. The last multiplication in the previous 2m+1 implementation has been distributed into existing pairings. |
| `ST-B011-010` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 61 | For a complete rectangle of size l × r, the independent controls cost m+lr by the previous proof. The factored inputs cost 2m. |
| `ST-B011-011` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 31 | The simultaneous m-coordinate extension above and the proof below are written proofs. |
| `ST-B011-009` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 5 | All variables are independent bits, XOR and constants are free, gates are binary ANDs, and arbitrary intermediate mixing and fan-out are permitted. |
| `ST-B011-012` | not stated |  | `3-studies/computation/pnp-factored-exact/README.md` : 63 | The subspace checker independently enumerates all mixed subspaces of dimension ≥2 in ambient dimensions 2,…,6 across ordered split sizes, tests the plane witness and the exceptional-hyperplane asserti |
| `ST-B011-013` | not stated |  | `3-studies/computation/pnp-foundations-map/README.md` : 4 | The program has two endpoints. The uniform endpoint is an equivalence. The circuit endpoint gives a sufficient condition for separation. Neither supplies the hard language or the uniform algorithm. |
| `ST-B011-014` | not stated |  | `3-studies/computation/pnp-foundations-map/README.md` : 62 | Consequently a single NP language whose scalar cost exceeds every polynomial bound at some lengths would be outside P/poly and separate P from NP. |
| `ST-B011-017` | not stated |  | `3-studies/computation/pnp-foundations-map/README.md` : 104 | This is a source audit and synthesis of local proofs, reports and prior experiments. The cycle reports and saved checks were not all independently recompiled for this map. |
| `ST-B011-015` | not stated |  | `3-studies/computation/pnp-foundations-map/README.md` : 30 | For a supplied NP-complete L, equality P=NP is equivalent to zero residual opposite-pair entropy at some stage. |
| `ST-B011-016` | not stated |  | `3-studies/computation/pnp-foundations-map/README.md` : 100 | The circuit route needs an explicit growing NP decision family and a bound against every shared construction beyond every polynomial. The fixed HC₄ calculation is neither necessary nor sufficient. |
| `ST-B011-018` | not stated |  | `3-studies/computation/pnp-graph-turns/README.md` : 11 | For every graph, MC(F) ≥ m + n − floor(n/8). For bipartite graphs, MC(F) ≤ m+n. Equality with m+n holds for every bipartite graph with matching number at most five and every bipartite graph with neste |
| `ST-B011-021` | not stated |  | `3-studies/computation/pnp-graph-turns/README.md` : 11 | The proofs below are written arguments. Only the separately identified lemmas are formalized. |
| `ST-B011-019` | not stated |  | `3-studies/computation/pnp-graph-turns/README.md` : 7 | The cost counts two-input ANDs with free affine operations and unrestricted sharing. |
| `ST-B011-020` | not stated |  | `3-studies/computation/pnp-graph-turns/README.md` : 67 | This is a counterexample to the universal availability of a period-preserving one-dimensional restriction for that gate. It does not exhibit a cheaper full circuit or show that this restricted domain  |
| `ST-B011-022` | not stated |  | `3-studies/computation/pnp-history/README.md` : 21 | Equivalently this is the minimum budget at which no nonzero degree ≤d Boolean polynomial identity remains. The statement concerns the full degree class with no limit on the number of terms or the comp |
| `ST-B011-025` | not stated |  | `3-studies/computation/pnp-history/README.md` : 55 | For every d≤4, J_d(F)=n−1 exactly, by parity and the threshold. For every fixed polynomial d(n), J_d(F) is polynomially bounded even if F is extremely hard. |
| `ST-B011-024` | not stated |  | `3-studies/computation/pnp-history/README.md` : 71 | The target x₁x₂x₃+x₄x₅ has Q=1. It needs exactly three products. Its truth table is the XOR of two individually attainable tables, so no linear identity can separate it. Hence J₁=2 by the cubic input  |
| `ST-B011-026` | not stated |  | `3-studies/computation/pnp-history/README.md` : 75 | Lean verifies triangular coefficient elimination given its hypotheses and a fibre-collision implication. The general theorems are written proofs. |
| `ST-B011-023` | not stated |  | `3-studies/computation/pnp-history/README.md` : 7 | Charge arbitrary binary ANDs on the affine span of 1, inputs and all previous products. XOR, constants and reuse are free. |
| `ST-B011-027` | not stated |  | `3-studies/computation/pnp-law/README.md` : 23 | For nonidentical centered targets deg h ≤ n−2 by parity and centering. Therefore the first differing gate count is exactly n−deg h−1. |
| `ST-B011-029` | not stated |  | `3-studies/computation/pnp-law/README.md` : 38 | Any universally sound bound using only R_{r−2} and n is at most n−1 here. |
| `ST-B011-031` | not stated |  | `3-studies/computation/pnp-law/README.md` : 66 | The general degree, convolution and padding theorems are written proofs. |
| `ST-B011-028` | not stated |  | `3-studies/computation/pnp-law/README.md` : 7 | Charge binary AND gates with constants, arbitrary affine operations, fan-out and ordered reuse free. One scalar output. |
| `ST-B011-030` | not stated |  | `3-studies/computation/pnp-law/README.md` : 23 | These are statements about the collection of all programs, potentially of enormous size. They do not give short programs for the target. |
| `ST-B011-032` | not stated |  | `3-studies/computation/pnp-orbit/README.md` : 11 | **Theorem.** On invariant decisions, equality of the entire observation record is equivalent to agreement on the formulas whose sign orbits have size 2^r with |
| `ST-B011-033` | not stated |  | `3-studies/computation/pnp-orbit/README.md` : 25 | Define B_K(A)=F(A) on orbits of size ≤2^K, and zero elsewhere. This decision is invariant. For K<m it differs from F on satisfiable formulas with trivial stabilizer. It agrees with F on every observat |
| `ST-B011-036` | not stated |  | `3-studies/computation/pnp-orbit/README.md` : 55 | The Lean file proves the exponent implications and the decoder collision, with the group and circuit derivations supplied as written proofs. |
| `ST-B011-034` | not stated |  | `3-studies/computation/pnp-orbit/README.md` : 9 | Each is a polynomial of degree ≤d in the 0/1 entries of y with values modulo 2^b, d,b≥1. The polynomial as a function on the entire Boolean table cube is invariant under G. |
| `ST-B011-035` | not stated |  | `3-studies/computation/pnp-orbit/README.md` : 31 | No efficient uniform choice is claimed. B_K deliberately rejects all larger orbits and is not a decision procedure for general SAT. |
| `ST-B011-037` | not stated |  | `3-studies/computation/pnp-port-reduction/README.md` : 44 | Rank-nullity gives D+k even with unrestricted mixing, cancellation and fan-out. Computing the D products and k isolated products once attains it. |
| `ST-B011-038` | not stated |  | `3-studies/computation/pnp-port-reduction/README.md` : 17 | Allow the original turns xᵢ ← xᵢ + x_partner(i) for every i. Add any collection of coordinate permutations. Let P be the group they generate. |
| `ST-B011-040` | not stated |  | `3-studies/computation/pnp-port-reduction/README.md` : 50 | The ratio of joint to scalar cost is then n−1. Consequently there is no constant-factor transfer from this bank lower bound to a fixed decision across this family. |
| `ST-B011-039` | not stated |  | `3-studies/computation/pnp-port-reduction/README.md` : 57 | checks seven finite covers judgments in Lean. The general proof above is on paper. |
| `ST-B011-041` | not stated |  | `3-studies/computation/pnp-port-reduction/README.md` : 56 | The current theorem prices the shift model, with reference function supplied. It does not establish an HC₄ gate minimum or an asymptotic separation. |
| `ST-B011-042` | not stated |  | `3-studies/computation/pnp-shared-selectors/README.md` : 15 | In particular MC(F)=m+n when M≤17, including all n≤35. Two exceptional configurations cannot together consume fewer than their full budget. Their gates may be shared. This claim concerns total cost, n |
| `ST-B011-043` | not stated |  | `3-studies/computation/pnp-shared-selectors/README.md` : 74 | Consequently 16^h ≤ 4^q₀ 7^h. The total residual price is at least n−7h+6h+q₀. |
| `ST-B011-046` | not stated |  | `3-studies/computation/pnp-shared-selectors/README.md` : 84 | The Core and .obl checks exercise the canonical two-block selector and endpoint tables, not all DAGs. No solution to P versus NP is claimed. |
| `ST-B011-044` | not stated |  | `3-studies/computation/pnp-shared-selectors/README.md` : 7 | Take a simple bipartite graph G on m vertices with n active vertices and maximum matching size M. Charge binary ANDs, with XOR, constants, arbitrary wiring and reuse free. |
| `ST-B011-045` | not stated |  | `3-studies/computation/pnp-shared-selectors/README.md` : 76 | For h=2, q₀=1 would require 64 collisions on average against a maximum 49. For h=3, q₀=2 requires 256 against 343, so these inequalities alone do not settle three events. |
| `ST-B011-047` | not stated |  | `3-studies/computation/pnp-six-closure/README.md` : 57 | For six leaves the remaining cost is at least seven. At the exception the circuit pays one AND plus these seven. It has already paid at least four to descend from twelve dimensions to eight. If there  |
| `ST-B011-050` | not stated |  | `3-studies/computation/pnp-six-closure/README.md` : 67 | In particular the lower bound is at least m+n−floor(n/12). For n ≤ 12 the last-leaf argument gives the upper endpoint exactly. This is a bound on the stated one-bit family, linear in the input size. |
| `ST-B011-051` | not stated |  | `3-studies/computation/pnp-six-closure/README.md` : 71 | The descent, graph classification and applications are written proofs, not a kernel verification of the full minimum. |
| `ST-B011-048` | not stated |  | `3-studies/computation/pnp-six-closure/README.md` : 7 | XOR, constants, copying and cancellation are free. Charge binary ANDs with arbitrary operands from the existing affine bank. |
| `ST-B011-049` | not stated |  | `3-studies/computation/pnp-six-closure/README.md` : 43 | Grant ALL functions of p for free from this point. Granting arbitrary functions of (X,p) jointly would lose the following argument. |
| `ST-B011-052` | not stated |  | `3-studies/computation/pnp-transversal/README.md` : 11 | Charge binary products and allow all affine operations, constants, fan-out, arbitrary ordered reuse and cancellations. Then MC(F) ≥ m+n. For bipartite G, MC(F) = m+n. |
| `ST-B011-053` | not stated |  | `3-studies/computation/pnp-transversal/README.md` : 99 | There are at most 3q detections per path. Averaging gives 3h ≤ 3q, hence q ≥ h. The residual cost n−h+q is at least n. Restoring the m extracted gates proves the lower bound. |
| `ST-B011-055` | not stated |  | `3-studies/computation/pnp-transversal/README.md` : 105 | The circuit sweep and its graph invariants are written mathematics, not a fully kernel-checked theorem. |
| `ST-B011-054` | not stated |  | `3-studies/computation/pnp-transversal/README.md` : 13 | We do not claim this upper bound for arbitrary nonbipartite graphs. |
