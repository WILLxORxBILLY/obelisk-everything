import json, subprocess, sys, os
ROOT="/home/user/obelisk-everything"
PDF="/tmp/claude-0/s/756915953289/scratchpad/gap/pdftxt"
OUT="/tmp/claude-0/s/756915953289/scratchpad/gap/index5.jsonl"
S3="3-studies/"
R=[]
def r(folder,date,kind,claim,quote,f,part,flags,pdftxt=None):
    R.append(dict(folder=folder,date=date,kind=kind,claim=claim,quote=quote,file=f,part=part,flags=flags,pdftxt=pdftxt))
F="1-obl-language/20261222-repo-obelisk-obl-foundations/"
r(F+"obl-reconciliation-20261220","20 December 2026","result",
 "Extends the test to one message serving several readers: a legal shared message exists iff no conflict pair lies inside one forced-equal class, and the smallest alphabet is a graph-coloring number (a minimum repair size).",
 "A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels.",
 F+"obl-reconciliation-20261220/Release.md","repair-minimum",
 "Limits named: 'Twenty-four models need more information than their pooled views.' (Release.md:37); field-count minimum is only for a fixed vector within the supplied menu (Release.md:35). Same text also in 3-studies/obl-language/obl-reconciliation-20261220 (smaller copy).")
r(S3+"obl-language/obl-reconciliation-20261220","20 December 2026","result",
 "Second, smaller copy (226 vs 327 files) of the same reconciliation: the multi-reader release theorem, which generalizes the fibre test and prices repair as a coloring of conflict classes.",
 "A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels.",
 S3+"obl-language/obl-reconciliation-20261220/Release.md","repair-minimum",
 "Duplicate of 1-obl-language/20261222-repo-obelisk-obl-foundations/obl-reconciliation-20261220; Release.md identical at least in its opening; check which copy is newer.")
r(S3+"exchange-and-witnesses/witness-29078","date unknown","result",
 "A graph rule with a unique permitted move lets a witness become the next sender with no clock or priority, and the deleted positions can be recovered from parity returns on the survivors.",
 "Use simple undirected graphs. The run advances when the unique permitted move executes. This supplies a law and execution, with no priorities or clock in selection.",
 S3+"exchange-and-witnesses/witness-29078/Read.md","backreaction",
 "Cites local Mac paths (/Users/will/Downloads/...). Own limit: 'Qualification need not imply global uniqueness' (Read.md:45).")
r(S3+"memory-and-records/memory-invariant","12 December 2026","result",
 "Prices the memory needed so every allowed combination of a question gives the same answers: the minimum quantum dimension is either 2^n or at least 2^(n+1), with exact costs for several menu graphs (path 64 vs star 1,024).",
 "If both stations fit in dimensions strictly below 2q, each has a q-dimensional block that works at every offset. These blocks alone realize the experiment.",
 S3+"memory-and-records/memory-invariant/README.md","quantum-dimension",
 "'These are mathematical results for a specified test. The names identify statements. Historical priority remains open.' (README.md:17). The menu graph is an input, not derived.")
r(F+"shared-probe","date unknown","result",
 "Disagreement data on a fixed population of probe pairs can force some pairs to match, and the missing comparison bit is recoverable iff a chain links the positions and the relation is a binary coloring (an exact recovery test on indirect data).",
 "Under a fixed population of probe pairs, disagreement data can force some pairs to match even though the two questions are always different. The minimum can be computed exactly.",
 F+"shared-probe/README.md","menu",
 "Correction of earlier work: the earlier recursive construction and completed algebra 'are valid conditional mathematics' but cannot be used as independent evidence (README.md:21), because they assume the evaluation law.")
r(S3+"not-placed/tmp","date unknown","app-or-viewer",
 "Scratch folder of PDF page renders and Python layout scripts for several Obelisk papers (comparison sufficiency, gravity, sequences, priors); no claim of its own.",
 "c.setSubject('Four-rule experiments, three balanced references and two clocks for motion')",
 S3+"not-placed/tmp/pdfs/suffice.py","other",
 "No text claim; only build scripts and PNG renders. Quote is short (no longer prose exists). Scripts reference macOS font paths.")
r(S3+"whole-picture-and-reviews/weave-third-01a28a52","18 December 2026","survey",
 "Synthesis of 23 sessions: from a symmetric comparison alone, four trial encounters decide whether every encounter transmits both distinctions or a preferred form can erase one; also a 75-question panel that detects damaged parity replies.",
 "That conclusion depends on being able to use an encounter's result in the next encounter, on comparing both legal ways to group three inputs, and on keeping the law fixed across the trials.",
 S3+"whole-picture-and-reviews/weave-third-01a28a52/Synthesis.md","transport-composition",
 "States its premises: reuse of an encounter result, comparing both groupings of three inputs, and a fixed law; 'Remove any of those premises and the inference needs a new argument.' (Synthesis.md:9). Calls the tests 'my formalization'.")
r(S3+"exchange-and-witnesses/change-question","date unknown","result",
 "If only 'did the answer change' bits are kept, a single state keeps no varying invariant, while a pair keeps its full difference exactly when the questions agree; a nine-question sequence reconstructs starting answers.",
 "In the smallest deterministic model of the four records below, a single state has no varying invariant. For a pair, the full difference survives a step exactly when the questions agree.",
 S3+"exchange-and-witnesses/change-question/README.md","time-order",
 "Anonymous.md:11: 'These data alone do not establish persistent individuals, physical transitions, or a common generating distribution.' Set construction is outside Lean (Anonymous.md:21).")
r(S3+"exchange-and-witnesses/gamma-growth-01a2913b","date unknown","result",
 "Keeping one reciprocal pair available can force an extra participant in a dormant carrier, while other pairs' future admissibility stays open: a requirement on later admissibility changes what must be written now.",
 "A requirement to keep one reciprocal pair available can force an extra participating occurrence in a particular dormant carrier. It leaves several incompatible futures possible.",
 S3+"exchange-and-witnesses/gamma-growth-01a2913b/Report.md","backreaction",
 "Revises the previous experiment: 'The previous experiment imposed a sole opening action and a newly opened pair' (choices 'smuggled into the question', Report.md:15-17).")
r(S3+"memory-and-records/endogenous-285a9","date unknown","result",
 "Names backreaction directly: a contact can change which later writes are legal, and those differences fix the minimum operating record a bounded seed must keep.",
 "A contact can alter which later writes are legal, and the resulting differences can determine the minimum operating record.",
 S3+"memory-and-records/endogenous-285a9/Physics.md","backreaction",
 "Links only to local Mac/codex session files; the five-velocity compass result is said to need 'a common Lorentzian interpretation' (Physics.md:3).")
r("2-core-and-proofs/20261222-repo-obelisk-v7-ship/bundles","date unknown","app-or-viewer",
 "Submission bundles (arXiv tarballs, Hexagon zips, ISIT 2027 TeX) for nine papers, including the parity-Wyner entropy paper; packaging, not new claims.",
 "Target: EDAS, ISIT 2027, before 10 January 2027, 23:59 anywhere on Earth.",
 "2-core-and-proofs/20261222-repo-obelisk-v7-ship/bundles/isit2027/SUBMISSION_CHECKLIST.md","entropy",
 "Checklist says the deadline was not confirmed: 'The official guidelines page was not opened here' (SUBMISSION_CHECKLIST.md:7-8). Quote is short; it is the folder's main stated purpose.")
r(S3+"outside-problems/obelisk-paper-discovery-20261220","20 December 2026","survey",
 "A catalogue of 159 manuscripts and other results with evidence labels and abstracts; an index, not a new theorem.",
 "Each entry identifies a source or result. Editions, companion arguments and earlier claims can overlap. Labels describe the cited evidence. The branch section transcribes the article abstracts.",
 S3+"outside-problems/obelisk-paper-discovery-20261220/Catalogue.md","outside-problem",
 "Entries carry their own caveats, e.g. 'Check the individual small systems and the seven-equation lower-bound argument separately.' (Catalogue.md:15). Archives hold recovered RESULTS files of unknown status.")
r(S3+"computation/pnp-graph-turns","date unknown","result",
 "Exact AND-gate cost m+n for a graph-controlled bit on bipartite graphs with small matching number or nested neighborhoods; a cost lower bound for a failed elimination.",
 "Equality with m+n holds for every bipartite graph with matching number at most five and every bipartite graph with nested neighborhoods on one side, regardless of size.",
 S3+"computation/pnp-graph-turns/README.md","other",
 "'The proofs below are written arguments.' (README.md:11); only some lemmas are in Lean.")
r(S3+"exchange-and-witnesses/composition-cost","date unknown","result",
 "Composition has no cost under comparison alone, but once the apparatus fixes which charges can be driven directly, enacting a constructed charge has a sharp price (Flat Price Theorem).",
 "A comparison rule alone assigns no extra cost to a constructed name. There is a sharp price once the apparatus specifies which charges can directly drive it.",
 S3+"exchange-and-witnesses/composition-cost/README.md","transport-composition",
 "'We do not derive this interpretation, finite dimension or a control menu from' the comparison (README.md:15): the quantum reading is assumed.")
r(S3+"memory-and-records/ent-orth-history-plan","18 December 2026","survey",
 "History and plan tracing the ENT ORTH fork: it and a four-state experiment lose the same bit, and one reference reply repairs it.",
 "The fork proves that one reference reply repairs the loss. The earlier experiment shows how one observed transition can carry that reference",
 S3+"memory-and-records/ent-orth-history-plan/README.md","repair-minimum",
 "A history/plan built from chat excerpts (Dec 4-18); coverage.md lists qualifications.")
r(S3+"memory-and-records/measurement-memory","12 December 2026","result",
 "When measuring changes the future and the clock, start and labels can be lost, the complete invariant left is the pattern of which readings agree, up to those changes.",
 "In this study time zero may be lost, the clock may change to a different constant stride visiting every slot, and every report may be consistently renamed.",
 S3+"memory-and-records/measurement-memory/README.md","time-order",
 "'This is a finite result.' Three counts identify all 72 preparations checked; this 'need not admit this tiny description on another family' (README.md:9).")
r(S3+"otherness/Reduction-01a28995","18 December 2026","counterexample",
 "Separates three failures when parents are lost: ambiguous, determined-but-stalled, and a new third kind where signs are determined and parents regenerable yet two real states stay indistinguishable.",
 "A previous result counted 63 ambiguous and 168 uniquely determined but stalled twelve-parent losses. There is a third failure, disjoint from both.",
 S3+"otherness/Reduction-01a28995/Failure.md","repair-minimum",
 "Adds a failure class missed by the previous count (Failure.md:3). Derivations.md: every single next encounter can fail while two encounters succeed.")
r(S3+"exchange-and-witnesses/gamma-witness-01a2913b","date unknown","result",
 "A record that takes part in deciding what is available can meet all original requirements and then fail its own test: adding evidence changes the questions that must be answered (backreaction on the test itself).",
 "Adding evidence changes the set of questions that can be answered. A record can satisfy all the original requirements and immediately fail its own test.",
 S3+"exchange-and-witnesses/gamma-witness-01a2913b/Report.md","backreaction",
 "'No rule selecting a designated start, no physical storage mechanism and no global clock is inferred.' (Report.md:9)")
r(S3+"whole-picture-and-reviews/concord-29078","19 December 2026","method",
 "Concordance that states the test and force exactly: a decoder exists iff no equal-record pair differs on the target, and each fibre is infeasible, forced, free or unknown; covers holds iff no attained fibre is free.",
 "The empty set is infeasible. A singleton forces its value. Both values mean free. An unfinished search gives unknown. covers holds iff no attained fibre is free.",
 S3+"whole-picture-and-reviews/concord-29078/Read.md","force",
 "Notes the four F5 profiles 'cannot be substituted one-for-one' with force statuses (Read.md:13). Links to ArkenOS spec files not in this folder.")
P="2-core-and-proofs/20261222-repo-obelisk-palomar/"
r(P+"parity-wyner","date unknown","result",
 "Lean formalization of the Wyner common information of noisy parity: an entropy cost given by a lower convex envelope with a unique transition.",
 "For a parity-biased distribution on n signs, minimize mutual information over finite mixtures of product laws. The answer is the lower convex envelope of a one-variable entropy cost minus the parity entropy deficit.",
 P+"parity-wyner/formalization.yaml","entropy","none")
r(S3+"memory-and-records/Obelisk-Visibility","date unknown","result",
 "Comparison can tell answer patterns apart but cannot tell whether a pattern is represented by an actual object; presence becomes visible only when a question ranges over the domain.",
 "Otherness can distinguish one answer pattern from another. It cannot distinguish a pattern from itself when only its status as a represented object changes.",
 S3+"memory-and-records/Obelisk-Visibility/visibility/README.md","test","none")
r(S3+"outside-problems/lane1-area-law-and-hexagon-cohomology","date unknown","result",
 "Lean files applying an assumption-stripping and collision-repair procedure to signed stabilisers: isotropy is necessary and sufficient, and observing both marginals leaves an exact collision fiber of orthogonal global states.",
 "Applies the four-step Obelisk Assumption-Stripping & Collision-Repair Algorithm across all three",
 S3+"outside-problems/lane1-area-law-and-hexagon-cohomology/lean/Lane1_ObeliskForcingAndRepairs.lean","repair-minimum",
 "Lean only, no README; check status not stated here. Quote is a 13-word header line.")
r(S3+"memory-and-records/minimum-recovery 5","date unknown","counterexample",
 "The completed comparison algebra cannot recover which objects were original; only indispensability relative to a set survives, giving a lower bound on originals needed.",
 "The completed algebra determines what can be reconstructed from named objects. A given profile can be supplied as an original and also reconstructed from the others.",
 S3+"memory-and-records/minimum-recovery 5/origin/README.md","test",
 "Answers 'No.' to recovering originals (README.md:3). Folder name has a space and a copy-number suffix; see also 'minimum-recovery 6'.")
r("2-core-and-proofs/20261222-repo-obelisk-v7-ship/pdfs","date unknown","survey",
 "Ten finished paper PDFs (dimension gap, Borromean gauging, monitored quantum memory, parity Wyner, holonomy cut, etc.); e.g. a schedule is divisible iff each separated probability column recovers the next.",
 "every later transition matrix factors through an earlier one, if and only if each separated probability column recovers the next.",
 "2-core-and-proofs/20261222-repo-obelisk-v7-ship/pdfs/monitored-quantum-memory.pdf","quantum-dimension",
 "PDF only; quote verified on pdftotext output of page 1, not by grep on the PDF.",pdftxt=PDF+"/mqm.txt")
r(S3+"gravity-and-charge/Obelisk-Charge-Removal","date unknown","result",
 "Removing a group of charges need not disturb the survivors under a deterministic operation confined to that group, but can under an unrestricted intervention; forgetting is restriction (partial trace).",
 "No, for an unrestricted physical intervention. Yes, for a deterministic operation confined to the group being removed.",
 S3+"gravity-and-charge/Obelisk-Charge-Removal/README.md","charge-gravity","none")
r(S3+"otherness/substrate-29078","date unknown","survey",
 "Maps which definition governs which inference (D1-D7, F1-F22, 32 words) and warns that four different uses of 'state' are not equivalent.",
 "There are at least four different uses of state here. A line has distinct active ends. A trace class is defined by its future replies.",
 S3+"otherness/substrate-29078/Read.md","language",
 "'No equivalence of these four follows from the shared noun.' (Read.md:13). Records corrections at Antigravity steps 378, 513, 627.")
r(S3+"exchange-and-witnesses/gamma-joint-01a2913b","date unknown","counterexample",
 "Requiring both factors to cross again kills every viable first move for receiver D; in general a receiver has at most one partner for an indefinitely repeatable crossing.",
 "Repeating the actual ordered F19 crossing admits zero of the 119 viable first moves through the next crossing.",
 S3+"exchange-and-witnesses/gamma-joint-01a2913b/Report.md","backreaction","none")
r(P+"two-port-visibility","date unknown","result",
 "Lean proof of a uniform observation horizon: on a six-cycle, what escapes every three-site arc is decided by time 2d+1 and stays fixed after.",
 "A unitary on six mutually orthogonal sites of equal dimension d splits into two operators routed along alternating matchings.",
 P+"two-port-visibility/formalization.yaml","time-order","none")
r(S3+"otherness/Obelisk-Independent-Realization","date unknown","result",
 "Every derived question has a definite answer pattern, but whether some object realizes it is a separate yes/no choice (960 such choices in the 64-object example).",
 "Every consequence has a definite response to every comparison in the calculus. Whether some object gives those responses is independent of that calculation.",
 S3+"otherness/Obelisk-Independent-Realization/presence/README.md","test","none")
r(S3+"gravity-and-charge/charge-identity","date unknown","result",
 "Turns preserve the comparison form for any adaptively chosen list (Moving Reference Theorem); probability, second-reference access and joint-law invariance are kept as separate assumptions.",
 "Probability, access to a second reference, and invariance of a joint law are separate operational assumptions.",
 S3+"gravity-and-charge/charge-identity/README.md","transport-composition","none")
r(S3+"computation/pnp-history","date unknown","result",
 "Circuit histories with free XOR and reuse: bounds the degree of an identity separating tables produced by one whole circuit history.",
 "Charge arbitrary binary ANDs on the affine span of 1, inputs and all previous products. XOR, constants and reuse are free.",
 S3+"computation/pnp-history/README.md","memory-reuse","none")
r(S3+"memory-and-records/retain-01a2915b","date unknown","result",
 "One carried seam bit plus the official crossings generates exactly the earlier 64-element extension; the nested commutator adds the product of two linking bits.",
 "On three named records, the official double crossing, rail fusion and a single square with a carried bit generate exactly the previous 64-element extension.",
 S3+"memory-and-records/retain-01a2915b/Report.md","memory-reuse",
 "Falsification noted: the locked primitives alone leave incidence and readout unspecified and 'leaves a counterexample' (Report.md:7).")
r(S3+"exchange-and-witnesses/witness-law-01a267b6","date unknown","result",
 "The smallest non-closed comparison table under stated conditions has size 256 and is unique up to relabelling.",
 "The first possible size of a nonclosed table under the conditions below is 256. At that size the full ternary comparison table is unique up to relabelling.",
 S3+"exchange-and-witnesses/witness-law-01a267b6/RESULT.md","other",
 "'Reversal alone does not entail those hypotheses.' (RESULT.md:7)")
r(S3+"exchange-and-witnesses/consequence-growth","date unknown","result",
 "Even in a reversible binary comparison model, growth from encounters can fail, reverse, or be fully controlled; charge and otherness alone give no clock or budget.",
 "Charge and otherness alone specify no clock, propagation law, or budget. We test necessity inside a reversible binary comparison model.",
 S3+"exchange-and-witnesses/consequence-growth/README.md","time-order","none")
r(S3+"otherness/symmetry-from-otherness","date unknown","result",
 "Neither-or-Both Theorem: with two unlike objects, any swap-invariant yes/no predicate on the two directions gives the same answer to both, so only Neither or Both are possible.",
 "Take just two unlike objects. Interchanging them preserves the entire inequality table. An invariant yes/no predicate on the two directed possibilities must have the same value on each (Fork.two_ends). The empty set and the full set both work.",
 S3+"otherness/symmetry-from-otherness/README.md","force","none")
r(S3+"memory-and-records/incidence-memory-01a2915b","date unknown","counterexample",
 "Recovery from a single arm does not follow from two fields, shared incidence and reciprocal fusion; a position can carry one binary distinction relative to an unordered pair of setpoints.",
 "Immediate recovery from either single arm is false as a consequence of two fields, shared incidence and reciprocal fusion.",
 S3+"memory-and-records/incidence-memory-01a2915b/Proof.md","memory-reuse","none")
r(S3+"exchange-and-witnesses/parity-transition","11 December 2026","result",
 "For large square tables keeping only row and column parities, the best-fitting record changes with every added label from three on, until one final switch.",
 "For sufficiently large squares, every increase from three labels onward changes the answer until one final switch. The answer then stays fixed.",
 S3+"exchange-and-witnesses/parity-transition/README.md","entropy","none")
r(S3+"exchange-and-witnesses/admission-01a2915b","date unknown","counterexample",
 "The static primitives and reciprocal wiring do not force ShareLevel or preservation of the ordered total at every cut; two reciprocal turns already break it.",
 "The static primitives and reciprocal wiring do not force ShareLevel or preservation of the fixed-lead F19 ordered total at every cut.",
 S3+"exchange-and-witnesses/admission-01a2915b/Proof.md","language","none")
r(S3+"apps-and-tools/obelisk-core 6","date unknown","app-or-viewer",
 "A native macOS package (Swift) that compiles binary x sign to signed words, operators and finite decisions, with an MCP server for Claude Code.",
 "The executable runs on Apple silicon with macOS 15 or later. Runtime use requires the executable and the supplied sandbox launcher.",
 S3+"apps-and-tools/obelisk-core 6/README.md","language","Tool, not a claim. Folder name has a copy-number suffix.")
r(S3+"whole-picture-and-reviews/Grand-Recovery-01a28995","date unknown","survey",
 "Review of 21 HISTORY turns: a record can answer a question yet fail to predict what answering leaves available; completing the record can restrict permitted interaction.",
 "A present record can be sufficient for answering a question and insufficient for predicting what the act of answering leaves available.",
 S3+"whole-picture-and-reviews/Grand-Recovery-01a28995/H.md","backreaction","none")
r(S3+"otherness/necessity-29078","date unknown","result",
 "All viable next actors agree on the next internal comparison vector, and the set of viable actors is a coset; internal comparisons alone can fail to separate twins that one outside probe separates at once.",
 "All viable actors therefore agree on the next internal comparison vector. Let H be the intersection of the translation periods of S with the orthogonal complement of its span.",
 S3+"otherness/necessity-29078/Read.md","time-order",
 "Twin example: 'Internal comparisons cannot distinguish them across any number of these turns. Probe S separates them immediately.' (Read.md:36)")
r(S3+"memory-and-records/minimum-recovery 6","date unknown","result",
 "A full comparison profile fixes every testable difference but not separate identity of identical objects nor which questions are originals.",
 "Within the comparison calculus, the profile determines every testable difference. It does not settle whether two otherwise identical objects have separate identities",
 S3+"memory-and-records/minimum-recovery 6/identity/README.md","test","Folder name has a space and copy suffix; overlaps 'minimum-recovery 5'.")
r(S3+"exchange-and-witnesses/loops-01a2915b","date unknown","result",
 "Two independent recovery failures when ports close (double winding vs commutator, empty braid vs nested commutator), each repaired by exactly one extra binary coordinate.",
 "There are two independent failures of recovery. The first identifies a pair wound twice with a commutator of overlapping pairs. The second identifies the empty braid with a nested commutator. Each failure costs exactly one extra binary coordinate in the problem below.",
 S3+"exchange-and-witnesses/loops-01a2915b/Report.md","repair-minimum","none")
r(S3+"exchange-and-witnesses/Obelisk-emergent-observer","date unknown","method",
 "Defines an internal record with no supplied observer: an encounter leaves a difference in later actions available to others; sibling studies price irreversible encounters and shared probes.",
 "A minimal internal record here means that an encounter leaves a difference in the subsequent actions available inside a group that excludes the actor.",
 S3+"exchange-and-witnesses/Obelisk-emergent-observer/emergent-observer/README.md","memory-reuse",
 "'This is a proposed operational criterion. It concerns causal consequences, not awareness.' (emergent-observer/README.md:5)")
r(S3+"computation/hc4-one-01a29159","date unknown","result",
 "Even given the eight shared products free, computing directed Hamiltonian parity needs at least six more products: a minimum extra-cost bound.",
 "The two historical nine-product near misses share their first eight products. Even given all eight for free, the remaining computation of directed Hamiltonian",
 S3+"computation/hc4-one-01a29159/README.md","repair-minimum","none")
r(S3+"whole-picture-and-reviews/synthesis-01a288e6","18 December 2026","survey",
 "18-page synthesis that states the test plainly: a record suffices exactly when each permitted future answer is constant on each set of preparations sharing that record.",
 "A record is sufficient exactly when each permitted future answer is constant on each set of preparations sharing that record.",
 S3+"whole-picture-and-reviews/synthesis-01a288e6/README.md","test","none")
r(S3+"outside-problems/Obelisk-Seven-Mode-Entropy","date unknown","counterexample",
 "Clifford entropy: a fourteen-atom law shows the seven-mode scalar comparison cannot simply extend to eight modes; the general inequality stays open.",
 "A law on 27 pairs of positive spectral values and signed quadratic values satisfies the scalar stationarity tests below",
 S3+"outside-problems/Obelisk-Seven-Mode-Entropy/arbitrary-n/eight-mode/eight-mode.tex","entropy",
 "arbitrary-n.pdf abstract: 'The general inequality and the eight-mode case remain unresolved here.'")
r(S3+"otherness/factor-01a2913b","date unknown","result",
 "Three complementary pairs are forced within the braided Ising reading, not from two-setpoint admissibility or fusion multiplicities alone.",
 "They are the smallest orbit of a local channel test under complementary outcome and the two adjacent crossings on the first repeated Ising fusion channel.",
 S3+"otherness/factor-01a2913b/Report.md","quantum-dimension",
 "Conditional: 'Yes within the braided Ising reading. No from two-setpoint admissibility or fusion multiplicities alone.' (Report.md:5)")
r(S3+"obl-language/obl-a1-a2-derivation","date unknown","correction",
 "Proposed amendment to .obl decisions 03, 04, 16: separate application, transformation, admission and occurrence, since a value alone is not an event.",
 "On supplied input x, a query q has a determined value q(x). A value alone specifies no physical or historical event.",
 S3+"obl-language/obl-a1-a2-derivation/Findings.md","language",
 "Amends earlier decisions 03, 04 and 16 of obl-reconciliation-20261220 (Findings.md:1). Proposal only.")
r(S3+"exchange-and-witnesses/local-boundary","13 December 2026","result",
 "Last Triple Theorem: one extra relationship can double the qubits needed per station from n to 2n, while every proper subset fits at the minimum.",
 "In each family below, any proper subset fits at the minimum. The full family forces all observables to commute on the zero-offset support.",
 S3+"exchange-and-witnesses/local-boundary/README.md","quantum-dimension","none")
r(S3+"exchange-and-witnesses/encounter-bridge","date unknown","survey",
 "A book-style atlas that restates recovery_iff_constant_on_fibres as the two-world test and says every collision and minimum-repair claim in it uses this theorem.",
 "Imagine two worlds that give exactly the same retained record. Ask one question on which they disagree. That pair refutes every decoder of that record, however sophisticated.",
 S3+"exchange-and-witnesses/encounter-bridge/relational-atlas/Manuscript.txt","test",
 "'It gives logical determination. A physical implementation also needs a permitted way to re...' (Manuscript.txt:6): the test is logical, not physical.")
r(S3+"computation/commutation-elimination","17 December 2026","result",
 "Rival commutation structures are eliminated by two parity bits per dependency plus wedge constraints; the record depends only on the input relations.",
 "Two parity bits per fundamental dependency decide whether this can be done. If it can, independent wedge constraints remove every remaining rival.",
 S3+"computation/commutation-elimination/README.md","geometry","none")
r(S3+"whole-picture-and-reviews/whole-3e80-obl","date unknown","survey",
 "Proof register for a whole session: 267 passing .obl judgments in 56 programs, separating finite checks, quantified proofs and claims needing a law of actual histories.",
 "A finite relation can be checked directly. A proof about every word, every channel or a smooth field needs a quantified argument.",
 S3+"whole-picture-and-reviews/whole-3e80-obl/Proof.md","language",
 "'There is no claim of having proved every statement in the archive inside the finite language.' (Proof.md:7)")
r(S3+"whole-picture-and-reviews/grand-synthesis-1218-c","18 December 2026 (from folder name)","result",
 "Exact probe counts to recover an unknown site and law: 6 with calibration or receiver-first, 7 adaptive, 9 fixed; sharing one action across encounters can erase the adaptive advantage.",
 "With no calibration, seven adaptive contacts are necessary and sufficient when the action is chosen before its current reply, and nine are necessary and sufficient when all actions are fixed.",
 S3+"whole-picture-and-reviews/grand-synthesis-1218-c/Weave-limits.md","repair-minimum",
 "Calibration.md:5: 'It assumes an extra calibrated site reading. The original machine reports only a receiver.'")
r(S3+"whole-picture-and-reviews/Grand-Weave-01a28996","date unknown","result",
 "An exchange on a graph where moves keep an adjacent pair can swap roles and determine a code from the trace (deductions in stated models).",
 "One legal move changes exactly one slot and leaves a pair that is still adjacent. Every such move is allowed.",
 S3+"whole-picture-and-reviews/Grand-Weave-01a28996/Proof.md","transport-composition",
 "'None is a claim of historical priority or a new Lean verification.' (Proof.md:3)")
r(S3+"outside-problems/entangled-d4-2-and-distinct-1d-span-closure","date unknown","result",
 "Lean package claiming to close the split case and one-dimensional cyclic span case of an outside matrix problem.",
 "Self-contained, cold-compiled Lean 4.36.0",
 S3+"outside-problems/entangled-d4-2-and-distinct-1d-span-closure/README.md","outside-problem",
 "Claims '100% of the Split Case' closure together with three sibling packages not in this folder (README.md:7). Quote short; rest of line is code.")
r(S3+"otherness/opposition-from-otherness","date unknown","result",
 "Changing the probe can break the pairing of comparison records into opposites, though two unlike marks stay interchangeable.",
 "Two unlike marks remain interchangeable. The symmetry that fails is a pairing of their *comparison records* into opposites, consistent across changes of role.",
 S3+"otherness/opposition-from-otherness/README.md","force",
 "'It does not assert that an operation runs' (README.md:5).")
r(S3+"otherness/Obelisk-Diversity","date unknown","result",
 "Two notions of answer (does an operation move a mark, vs B(x,Fx)) agree for single flips but can disagree for composites.",
 "Two notions of an answer appear below. The first asks whether an operation moves each mark.",
 S3+"otherness/Obelisk-Diversity/diversity-from-otherness/README.md","transport-composition","none")
r(S3+"memory-and-records/memory-arrow","13 December 2026","result",
 "A table of distinctions forces no memory; exact identification at a deadline forces perfect memory up to it, yet not irreversible dynamics.",
 "A table of distinctions alone forces no observer memory. Exact identification at a chosen deadline can force perfect memory through that deadline.",
 S3+"memory-and-records/memory-arrow/README.md","time-order",
 "Revises 'the earlier refinement argument', which supplied retention (README.md:6).")
r(S3+"gravity-and-charge/gravity-record-pulse","date unknown","method",
 "Proposes an exact test: can a pulse of records crossing shells predict both orbit rate and ray bending with one mass before fitting.",
 "Send a finite inward pulse across concentric shells. Read the local Bloch vector of each",
 S3+"gravity-and-charge/gravity-record-pulse/gravity.tex","charge-gravity","none")
r(S3+"exchange-and-witnesses/participation-trace","date unknown","result",
 "Three Contact Theorem: each simultaneous round of the all-contact XOR law can run in groups of at most three contacts, and three is sometimes needed.",
 "Every simultaneous round of the all-contact XOR law can be executed in groups of at most three contacts. Three is sometimes necessary.",
 S3+"exchange-and-witnesses/participation-trace/uniform/ORDER.md","time-order","none")
r(S3+"exchange-and-witnesses/contact-01a290db","date unknown","result",
 "Requiring a candidate contact to be readable twice selects a unique one in the stated arrangement; neither result makes an interaction occur.",
 "The boundary supplies a candidate contact. The requirement that it be readable twice selects a unique one in the stated path arrangement.",
 S3+"exchange-and-witnesses/contact-01a290db/Answer.md","backreaction","'Neither statement makes an interaction occur.' (Answer.md:5)")
r(S3+"exchange-and-witnesses/Obelisk-Prediction-Composition","date unknown","method",
 "Recommends testing which links between copies of the prediction experiment an internal charge can execute without a coordinator choosing the order.",
 "Determine which connections between separate uses of the public prediction experiment are physically executable by an internal charge.",
 S3+"exchange-and-witnesses/Obelisk-Prediction-Composition/README.md","transport-composition",
 "'A truth table alone does not implement that reuse.' (README.md:7). Recommendation, not result.")
r(S3+"computation/pnp-cycle6","date unknown","result",
 "Cycle report: shared-lift subspace and an isotropic-codimension lower bound on lift width with reuse, 8 Lean theorems.",
 "Multi-Test Shared-Lift Subspace, Isotropic-Codimension Lower Bound, Pair-XOR Rank Strengthening, and Dead-Route C3 Lift-Width Separation",
 S3+"computation/pnp-cycle6/REPORT.md","memory-reuse","Paths point to /Users/will/Developer/obelisk-v6-wt; part of a P vs NP attack series.")
r(S3+"computation/pnp-cycle15","date unknown","result",
 "Cycle report on the d=0 stratum of HC4: gate polarization equals a symplectic pairing, 9 Lean theorems.",
 "Cycle 15 attacks the injective-matrix stratum (`d = 0`, `ker D.M = {0}`)",
 S3+"computation/pnp-cycle15/REPORT.md","geometry","P vs NP attack series report; self-described 'foundational unifications'.")
r(S3+"whole-picture-and-reviews/session-review-2026-12-16","16 December 2026 (from folder name)","result",
 "Counts which classical and quantum records can appear along chains of subspaces adding one direction at a time under a commutation form.",
 "Fix a finite binary space T with alternating commutation form B and an initial subspace S.",
 S3+"whole-picture-and-reviews/session-review-2026-12-16/Flags.md","quantum-dimension",
 "'The new statement has no Lean certification or established priority.' (Flags.md:3)")
r(S3+"whole-picture-and-reviews/board-20261219-1830","19 December 2026 (from folder name)","result",
 "Two incomplete measurements can recover a whole population of hidden signed laws (a black box with eight laws).",
 "The hidden law changes the squares while leaving B fixed. In the specified signed family, 110 is the quaternion choice with the extra binary direction. Nothing here proves that nature must choose it.",
 S3+"whole-picture-and-reviews/board-20261219-1830/Bridge.md","repair-minimum",
 "'Nothing here proves that nature must choose it.' (Bridge.md). Written deduction combining other threads.")
r(S3+"outside-problems/em-p4-pauli-quadrics","date unknown","result",
 "Draft finding for an outside open problem classifying Pauli quadrics with contextuality fraction above one fifth.",
 "Draft Finding for Emergent Mind Open Problem: `identify-quadrics-with-contextuality-fraction-above-one-fifth`",
 S3+"outside-problems/em-p4-pauli-quadrics/finding_draft.md","outside-problem",
 "A draft; claims to resolve Open Problems 1-4 of an outside paper; unverified here.")
r(S3+"otherness/forced-third","date unknown","result",
 "Interaction alone allows a cycle, but a nontrivial comparison-respecting action that leaves nonpartners alone forces a third distinction on the dense growth path.",
 "Interaction alone permits a cycle. A nontrivial action that respects comparisons and leaves nonpartners alone forces the third distinction on the dense growth path.",
 S3+"otherness/forced-third/README.md","transport-composition","'The sparse path needs a separate argument.' (README.md:5)")
r(S3+"obl-language/obl-ios-reader","20 December 2026","app-or-viewer",
 "Phone-format PDF edition of the .obl language blueprint (blueprint, four experiments, six decisions).",
 "record, inquiry and release for that formulation",
 S3+"obl-language/obl-ios-reader/output/pdf/Obelisk-Phone.pdf","language",
 "PDF only; quote short, verified on pdftotext output, not on the PDF.",pdftxt=PDF+"/phone2.txt")
r(S3+"memory-and-records/reciprocal-records","16 December 2026","result",
 "With no observer or memory device, asks what an encounter's local states already record; a record is a local-state difference just after the encounter.",
 "A record means a difference in the local state just after the encounter. Its duration is a separate question.",
 S3+"memory-and-records/reciprocal-records/README.md","memory-reuse","none")
r(S3+"gravity-and-charge/gravity-identity","date unknown","result",
 "Applies the fibre test to gravity: equal energy-density differences must give the same answer on volume-deficit differences, and this is equivalent to Einstein's equation under stated assumptions.",
 "This single recovery condition is equivalent to the Einstein equation with some constant coupling and cosmological constant, under the assumptions below.",
 S3+"gravity-and-charge/gravity-identity/README.md","charge-gravity",
 "Titled 'Conditional reconstruction'; nonzero response and attractive sign need outside evidence (README.md:7).")
r(S3+"exchange-and-witnesses/wave-function-01a28906","date unknown","result",
 "Quantum version of the test: a record suffices iff equal records give equal probabilities for every allowed future test.",
 "A record suffices if equal records imply equal probabilities for every allowed future test. Prove the",
 S3+"exchange-and-witnesses/wave-function-01a28906/output/pdf/Wave.pdf","test",
 "PDF only; quote verified on pdftotext output.",pdftxt=PDF+"/wave.txt")
r(S3+"exchange-and-witnesses/regeneration-285a9","date unknown","result",
 "An engineered growing ladder where blocking any one of L contacts for one update eventually empties both rows: private information becomes a survival condition.",
 "Two identical sites grow a ladder. At an unbounded sequence of ordinary moments the system has L vertical contacts.",
 S3+"exchange-and-witnesses/regeneration-285a9/Result.md","backreaction","'The instance is deliberately engineered.' (Result.md:7)")
r(S3+"exchange-and-witnesses/interaction-expansion","17 December 2026","result",
 "Repeated interaction can force unbounded growth under rules for reuse; the smallest compatible output space fills in within two rounds.",
 "The strongest result here is that the smallest compatible output space fills itself in at most two rounds of permitted sums.",
 S3+"exchange-and-witnesses/interaction-expansion/README.md","memory-reuse","none")
r(S3+"exchange-and-witnesses/cell-and-milieu","date unknown","method",
 "Application to a living cell: whether remembering a turn lets light tell it about a movement not yet made.",
 "If a living thing can turn, the same light can tell it more. If it can remember the turn, can it learn something about a movement it has yet to make?",
 S3+"exchange-and-witnesses/cell-and-milieu/CELL.md","outside-problem","'This is an application.' (CELL.md:7)")
r(S3+"computation/pnp-cycle13","date unknown","data-test",
 "Exact audit of Walsh slack 6-12 for orbit 9222 charts (survivor counts per budget).",
 "Exact Orbit `9222` Nonzero-Kernel Walsh Slack Audit",
 S3+"computation/pnp-cycle13/REPORT.md","other","P vs NP attack series; local workspace paths.")
r(S3+"computation/hc4-clever-fix","date unknown","result",
 "Counts readings of an unknown shift needed for a Walsh-bit target with a free decoder (two-reading fix): a minimum probe count.",
 "We count observations of the unknown shift, with the reference H given. These are query counts, independent of any circuit cost for generating spectra.",
 S3+"computation/hc4-clever-fix/README.md","repair-minimum","none")

bad=[]
open(OUT,"w").close()
for x in R:
    q=x["quote"]; f=os.path.join(ROOT,x["file"])
    target=x["pdftxt"] or f
    if not os.path.isdir(os.path.join(ROOT,x["folder"])): bad.append(("NOFOLDER",x["folder"])); continue
    p=subprocess.run(["grep","-nF","--",q[:40],target],capture_output=True,text=True)
    if p.returncode!=0:
        bad.append(("NOMATCH",x["folder"],q[:40])); continue
    ln=p.stdout.split(":",1)[0]
    # check the full quote is on that line
    line=p.stdout.split(":",1)[1]
    full = q in line
    where=f"{x['file']}:{ln}" + (" (line in pdftotext output)" if x["pdftxt"] else "")
    rec=dict(folder=x["folder"],date=x["date"],kind=x["kind"],claim=x["claim"],quote=q,where=where,part=x["part"],flags=x["flags"])
    with open(OUT,"a") as o: o.write(json.dumps(rec,ensure_ascii=False)+"\n")
    if not full: bad.append(("PARTIAL",x["folder"]))
print(len(R),"records;",sum(1 for _ in open(OUT)),"written")
for b in bad: print(b)
