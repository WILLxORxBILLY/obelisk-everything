R = []
def r(folder, date, kind, claim, quote, file, part, flags):
    R.append(dict(folder=folder, date=date, kind=kind, claim=claim, quote=quote, file=file, part=part, flags=flags))
S="3-studies/"
r(S+"whole-picture-and-reviews/consciousness","date unknown (cites 2026-12-18)","result",
 "The same three incoming answers can be explainable from inside or not, depending on how the system's own probes compare; this is a collision for the test, used to define a point of view.",
 "Thus even a complete list of the three incoming answers, plus the identity of the input, can fail to tell us what those answers establish",
 "README.md","test","Names its limits: \"The proposed interpretation of experience is a hypothesis. No human or animal data enter the tests.\"")
r(S+"computation/odd-routing","date unknown (cites 18 December 2026)","result",
 "Adding odd comparisons to an even routed-history task breaks the old record (it is not constant on fibres); the minimum extra reading must separate 32 witnesses per extra question, 64 for the full menu.",
 "With control A, histories AA and BB agree on the total and every even comparison. Their odd answers differ because A stays A while B becomes C. By Obelisk.recovery_iff_constant_on_fibres the old record cannot decode the enlarged task.",
 "README.md","menu","Scope limit: \"The proof concerns the exchange on the original wire with the program read-only.\"")
r(S+"obl-language/exchange-concordance-285a9","date unknown","survey",
 "Reference dictionary of the 32 words of the tested .obl runtime, each with its runtime rule, signature and an executed example.",
 "Declare a model and its named ports, cases and comparison laws. Moving between models requires a specified interpretation.",
 "Dictionary.md","language","Says runtime rules keep the implementers' broader claims as metadata: \"These are metadata, and each requires its own hypotheses.\"")
r(S+"exchange-and-witnesses/five-01a290db","date unknown","result",
 "Any fixed composition that copies a value on the eight-state family must reveal that value through which output positions are equal; a cost of reuse (copying leaks).",
 "Consequently the position of the single unmatched record determines y for every successful word.",
 "Report.md","memory-reuse","Scope: \"The theorem applies to this ordered three-site menu, with no guard, no spare and no externally chosen branch.\"")
r("2-core-and-proofs/20261222-repo-obelisk-v7-ship/palomar","date unknown","result",
 "Four separate Lean projects on outside problems (noisy-parity common information, HC4 circuit cost 9 to 15 products, Clifford transition bounds, six-cycle visibility); not about the test directly.",
 "The two-output version with an arbitrary decoder needs at least 8 products.",
 "README.md","outside-problem","Names open parts: \"Attainability at nine remains open.\" and \"Optimality for general d is outside the claim.\" Quote is 12 words (lines are wrapped).")
r(S+"whole-picture-and-reviews/weave-second-01a28a52","date unknown (cites 18 December 2026)","result",
 "Cross-boundary answers on fresh samples cannot tell 32-element from 64-element laws apart (the test fails); holding one law fixed across questions (reuse) resolves it.",
 "Two populations still give identical data. In one population **every** law needs 32 elements. In the other **every** law needs 64.",
 "Synthesis.md","memory-reuse","none")
r(S+"whole-picture-and-reviews/weave-01a28a52","18 December 2026 (latest source message)","survey",
 "Ledger of 23 chat sessions read by machine readers, with counts of compression collisions per session; a reading record, not a result.",
 "It measures loss under the specific compression below. It is not a measure of contradictions or scientific novelty.",
 "Coverage.md","other","\"Complete independent word-for-word human-style review is unverified.\" Also: \"Historical proof suites were not rebuilt\".")
r(S+"apps-and-tools/obelisk-local","date unknown (cites 13 December 2026)","app-or-viewer",
 "Local MCP tool package (84 tools) for Claude Code that replays Obelisk programs and proofs with receipts.",
 "Every successful CLI and MCP call compares two executions. Use the replay receipt to compare later runs.",
 "README.md","other","none")
r(S+"otherness/return-from-otherness","date unknown","result",
 "A bare symmetric distinction does not force a return; two laws on disagreement bits do force observable return, and only one needs checking under the reference-start premise.",
 "A bare symmetric distinction does not force return. Two laws stated entirely in disagreement bits do force observable return.",
 "README.md","time-order","Contains a counterexample: \"This is a counterexample to unconditional return with no hidden memory\".")
r(S+"gravity-and-charge/Obelisk-Focusing","date unknown","result",
 "In a 4D Lie group with a Lorentz metric, the second derivative of a binary comparison entropy fixes Ricci focusing; seven directions recover the curvature. Mostly Lean files.",
 "In a four-dimensional Lie group with a bi-invariant Lorentz metric, the second derivative of a specified binary comparison entropy determines the Ricci focusing of the same null generator.",
 "minimum-recovery/focusing/README.md","charge-gravity","Limit stated: \"Neither calculation uses a gravitational field equation\". Folder is mostly .lean with one README.")
r(S+"memory-and-records/persistence-from-otherness","date unknown","result",
 "The smallest machine fitting nine records must keep every observable distinction; erasing one costs at least one extra reachable state (a minimum cost of forgetting).",
 "In the three-question Obelisk experiment, however, the smallest possible deterministic realization has to preserve every observable distinction. Erasing one costs at least one extra reachable state.",
 "README.md","memory-reuse","\"These claims concern a model of trials. No physical measurements were made.\"")
r(S+"otherness/prediction-otherness","date unknown","result",
 "When a forecast is allowed to enter the comparison it predicts, no announcement can be correct about its own effect; a write (announcement) changes the later answer.",
 "The resulting bit equals one for A and zero for B. Neither possible announcement correctly describes its own consequence.",
 "README.md","backreaction","\"Code assignment, physical delivery, the fixed target and a demand for a definite truthful answer are protocol assumptions.\"")
r(S+"memory-and-records/memory-from-composition","date unknown","result",
 "A failed congruence square (same current reading, different future under a common context) forces every reusable implementation to keep the distinction; minimum is three records.",
 "Two reusable records share a current observation, one common context sends them to different observations, and every reusable implementation must retain the distinction. The closed-carrier minimum is three records.",
 "README.md","memory-reuse","none")
r(S+"computation/hc4-obl-compose","date unknown","result",
 "For HC4 Walsh readings, the smallest slot set closed under basis turns and covering all pair XORs has 18 slots; a minimum reusable memory under composition.",
 "A slot set stable by permutation is exactly a union of those orbits. [Exhaustion](closed.py) tests all 256 unions for pairwise XOR coverage. The smallest has 18 slots.",
 "README.md","memory-reuse","\"It is not a minimum over arbitrary encodings. Six latent bits suffice if recomputation is allowed.\" Also: \"They do not by themselves prove the compiler correct.\"")
r(S+"exchange-and-witnesses/order-rank","date unknown","result",
 "Price of erasing order: with four cells, each visible address action has two hidden register maps; six cells are needed to erase the hidden bit everywhere.",
 "On sixteen addresses, the best four-cell implementation gives 512 distinct register maps for 256 address actions. There are two maps for every visible action.",
 "README.md","memory-reuse","none")
r(S+"exchange-and-witnesses/reference-01a2915b","date unknown","result",
 "From one positive comparison two turns give a quarter rotation that returns the triple; the complex orientation is not forced.",
 "Starting from one positive comparison, a fixed expression of two turns gives a quarter rotation on two internal replies and returns the entire triple.",
 "Proof.md","quantum-dimension","Mixed answer: \"The original reference question therefore has a positive answer for internal rotation and restoration, a unique conditional real preparation for the fixed-channel experiment\" (and negative for unconditional preparation).")
r(S+"memory-and-records/seam-29078","date unknown","result",
 "Adding an optional new participant H to two rings: a minimal reversing extension must keep one common distinction (6n states); records blind to either move lose the bit.",
 "Any deterministic system projecting onto the two rings and reversing a binary grade at every U,V step must contain both grades above each phase by U",
 "Read.md","memory-reuse","\"This is conditional on requiring a reversing grade\".")
r(S+"exchange-and-witnesses/Obelisk-Witness-Relations","date unknown (cites 17 December 2026)","result",
 "Two inequality tables alone cannot define a nontrivial cross relation; the 'seventh link' comes only from an added rigidity requirement.",
 "Even granting two four-name inequality tables, a uniquely definable cross relation is empty or full.",
 "README.md","other","\"Neither reading forces seven.\"")
r(S+"memory-and-records/minimum-recovery 7","date unknown","result",
 "Each original is indispensable as the only detector of a distinction built from the others; removing it as generator and probe costs exactly one four-element charge cell (a minimum repair count).",
 "Removing it as both a generator and a probe costs exactly one four-element Obelisk charge cell.",
 "reciprocity/README.md","repair-minimum","\"A reconstruction from the remaining originals is a stronger demand.\"")
r(S+"whole-picture-and-reviews/convergence-29203","through 20 December 2026","survey",
 "Synthesis of sessions; restates the test and extends it: when many answers are acceptable, a decision exists only if the acceptable sets intersect on each fibre.",
 "A deterministic choice from record r exists exactly when the intersection of A(h) over histories reading r is nonempty.",
 "Map.md","test","\"This argument does not compute the cost of finding a representative.\" Also lists \"Historical corrections\" and \"An important correction in ENT ORTH concerns the square law.\"")
r(S+"exchange-and-witnesses/internal-return","date unknown","result",
 "In the GHZ-derived algebra, maximizing successful returns (308) gives zero unanimous outputs; return and trustworthy comparison trade off.",
 "The strongest lesson is that successful return and trustworthy comparison can pull in opposite directions.",
 "synthesis/Synthesis.md","transport-composition","Correction kept: \"The correction at 21 stands.\" and \"It supplies no independent derivation of physical locality.\"")
r(S+"outside-problems/em-p9-p11-bell-udp-selftest","date unknown","result",
 "Lean files claiming to settle outside problems (quadratic Bell constraints, UDP/UDA, four involutions) with F2 symplectic tools; no markdown report.",
 "Completely resolves the open conjecture of arXiv:2609.27565 for all n-qubit pure states (all n >= 1):",
 "p9-quadratic-bell/P9_QuadraticBellRigidity.lean","outside-problem","Self-reported resolution of an open conjecture; not rechecked here. No README.")
r(S+"exchange-and-witnesses/standing-cross-3e80","date unknown","result",
 "The least menu closed under pairwise crossing is the union of orbits under the group of original turns; a minimum menu extension.",
 "For total pairwise crossing closure the least possible extension of M is precisely the union of its orbits under the group G generated by the original turns.",
 "Report.md","menu","\"It is a countermodel to unconditional promotion.\"")
r(S+"otherness/force-return-29199","date unknown","result",
 "Asks which participant must return: requiring every positive return be preserved is equivalent to S_a = U, and force (required/forbidden/infeasible) is read off per action.",
 "Demanding preservation of all such questions is equivalent to",
 "Read.md","force","Inputs are supplied: \"The action menu, simultaneous update, distinct-parent rule and one-generation budget are supplied.\" Quote is short (sentence ends in unicode).")
r(S+"exchange-and-witnesses/splice-29078","date unknown (cites 2026-12-18)","result",
 "A history splits into independent parts exactly when equivalence is checked blockwise (product theorem); gives the test for when a cut is a clean composition.",
 "holds precisely when the reachable quotient is a product of reachable local systems in which each letter acts on its own block alone.",
 "Read.md","transport-composition","Scope: \"The results use total actions. Adding an error outcome changes the question.\"")
r(S+"memory-and-records/universal-record","16 December 2026","result",
 "Canonical minimal record for predicting cost under any future additions: keep the relations that can never again raise the cost.",
 "Keep the set of relationships that can never again raise the cost.** This is a canonical and minimal record for predicting the exact dimension",
 "README.md","memory-reuse","Scope: \"There are no deletions, new cells, changes of calibration or demands to reuse a particular physical realization.\"")
r(S+"exchange-and-witnesses/Obelisk-Composition-Cost","date unknown","result",
 "A constructed name costs nothing under comparison alone; a sharp price appears once the apparatus fixes which charges drive it directly.",
 "A comparison rule alone assigns no extra cost to a constructed name. There is a sharp price once the apparatus specifies which charges can directly drive it.",
 "README.md","quantum-dimension","\"We do not derive this interpretation, finite dimension or a control menu from the primitive.\"")
r(S+"whole-picture-and-reviews/live-29078","date unknown (cites December 19, 2026)","survey",
 "Restates the test and gives the minimum repair: keeping the present record, the largest fibre size is the minimum extra alphabet; also shows set-valued targets escape ordinary recovery.",
 "With the present record kept, the maximum number of profiles sharing any one reading is the minimum extra alphabet.",
 "Map.md","repair-minimum","\"This is the sharp failure of a universal reduction to ordinary recovery.\"")
r(S+"memory-and-records/minimum-recovery","date unknown (cites 2026-12-17)","correction",
 "Corrects itself: its orbit test applies to signed actions only and fails on the four named distinctions; the inlining experiment gives no minimum.",
 "The inlining experiment measures how proofs are stored and gives no minimum for recovering the mathematics.",
 "README.md","repair-minimum","\"The orbit test below applies to signed actions. It fails on the four named distinctions themselves.\" Points to repo/RESULT.md as the corrected result.")
r(S+"exchange-and-witnesses/projector-01a2915b","date unknown","result",
 "One closed reversible two-mode port with whole-return probability one forces the half-turn character lines, with no sign or phase supplied.",
 "With one closed, reversible two-mode port, a single whole-return probability of one forces the two character lines of the half-turn",
 "Proof.md","quantum-dimension","none")
r(S+"otherness/otherness-01a290db","date unknown","result",
 "Otherness forces a distinction to act across the boundary in the generated algebra, but execution still needs a real interaction and a composition scope.",
 "Yes at the level of the generated comparison algebra. For an execution, a nontrivial interaction and the scope of admissible composition still matter.",
 "Report.md","transport-composition","The headline itself limits the claim to the algebra, not execution.")
r(S+"memory-and-records/compulsory-memory","date unknown","result",
 "An encounter can leave a detectable distinction with no history bit and still be undone; separates output record, persistence and permanent record.",
 "An encounter can leave a detectable distinction with no separately specified history bit. It can also be undone completely.",
 "README.md","memory-reuse","\"These are conditional results in a binary model with a common comparison symmetry\".")
r(S+"exchange-and-witnesses/separate-01a2915b","date unknown","result",
 "If each update keeps one setpoint depth and repeating it gives the crossing, cancellation is necessary and sufficient among the 24 calibrated tables.",
 "If each update of the nine-cell carrier preserves at least one of its two setpoint depths in the same role, and repeating that same update gives the crossing, then **cancellation is necessary and sufficient for such an implementation**",
 "Proof.md","transport-composition","\"This is conditional mathematics about a specified retained carrier.\"")
r(S+"computation/pnp-shared-selectors","date unknown","result",
 "Multiplicative-complexity bounds for a bipartite-graph target; outside complexity problem using the Obelisk AND/XOR cost model.",
 "Take a simple bipartite graph G on m vertices with n active vertices and maximum matching size M. Charge binary ANDs, with XOR, constants, arbitrary wiring and reuse free.",
 "README.md","outside-problem","none")
r(S+"otherness/next-from-otherness","date unknown","result",
 "For a positive pair, exactly one active charge (their XOR) is fixed by every symmetry preserving the pair, so a choice made from that information alone must pick it.",
 "exactly one active charge is fixed by every comparison symmetry preserving that pair. Its row is the exclusive-or of the two input rows.",
 "README.md","time-order","none")
r(S+"gravity-and-charge/gravity-complexity","date unknown","result",
 "Recovering early-arrival counts from counter sums is NP-complete; deciding the gravity-like curvature questions fast is equivalent to P = NP.",
 "The statement is an equivalence about the existence of algorithms. Neither direction supplies an unconditional fast algorithm.",
 "hardness.md","charge-gravity","Self-limit in quote: \"Neither direction supplies an unconditional fast algorithm.\"")
r(S+"exchange-and-witnesses/light-inquiry","date unknown (cites 11 December 2026)","correction",
 "Audit of a claim that free energy drop is kT b1 ln2: the cycle count does not price the lost distinction unless the support is justified.",
 "The graph does not prescribe which labels exist. Under the binary comparison rule $x=\\partial^\\top s$, with all vertex assignments admitted, the largest class has size $2^b$",
 "AUDIT.md","entropy","Verdict is \"conditional on a named input\"; contradicts the shared-discussion claim of k_B T beta_1 ln 2 unless index is complete.")
r(S+"exchange-and-witnesses/Obelisk-Consequence-Growth","date unknown","result",
 "One flipped turn changes a history by rank one forever; measures how a single write's effect spreads (or not) under later evolution.",
 "For a nonzero q and any common invertible linear evolution U, the two histories $U^nT_q$ and $U^n$ differ by rank one at every n.",
 "README.md","backreaction","\"Charge and otherness alone specify no clock, propagation law, or budget.\"")
r(S+"whole-picture-and-reviews/session-boundary-01a2820c","date unknown (cites 2026-12-16)","result",
 "Recording a property of the boundary's pairing lowers the chance of return from certain to 41/81 or 23/81; making a record changes what can come back.",
 "With the identity operation at the midpoint, the return is certain. Printing whether anything changed lowers it to **41/81**.",
 "Obelisk.md","backreaction","\"The capacity and inequality results survive the correction\".")
r(S+"outside-problems/beta-spectrum","16 December 2026","result",
 "With cross-cell products fixed, the full memory dimension is 2^(2n - w) where w is the max number of odd phases in a mod-4 code.",
 "When products across disjoint cells are fixed, the full memory cost is a binary code calculation.",
 "README.md","quantum-dimension","none")
r(S+"otherness/Otherness-Capacity","date unknown","counterexample",
 "Countermodel: the algebra does not impose a finite capacity or a compulsory next event; only two weaker capacity facts hold.",
 "There are two positive results. Any finite list of names generates only finitely many binary profiles. Also, an archive whose individual charges must be fixed by every exchange has only one configuration.",
 "README.md","time-order","\"Neither global finite capacity nor a compulsory next event follows.\"")
r(S+"gravity-and-charge/charge-recovery","date unknown","result",
 "A rank test and two inequalities decide when one binary charge with a mixing law and reversible motion gives exactly the qubit.",
 "A rank test and two inequalities suffice under one operational mixing law and reversible motion.",
 "OneCharge.md","quantum-dimension","\"The reduction to a rotation group and the rest of the argument below are written proofs.\" (not machine-checked)")
r(S+"exchange-and-witnesses/descent-3e80-ports","date unknown","result",
 "Least sensor placement to recover a configuration: one equality sensor per cut vertex; each omitted cut vertex leaves a collision. A minimum repair on a graph.",
 "On any connected network in the model below, put an equality sensor at an edge incident to each cut vertex. An edge can serve both its endpoints. If there are no cut vertices, any one edge suffices. Every omitted cut vertex leaves an exact collision.",
 "Proof.md","repair-minimum","none")
r(S+"computation/riemann-flow-01a2913b","date unknown","result",
 "Applies the recovery question to Riemann and Navier-Stokes: finite readings of a positivity matrix can agree while the final index differs (finite ambiguity).",
 "On a matched synthetic family the first four readings coincide exactly while the final index differs.",
 "Report.md","outside-problem","Does not claim to solve either problem; addresses what a record determines.")
r(S+"apps-and-tools/obelisk-core 5","date unknown","app-or-viewer",
 "Native macOS package compiling binary x sign to signed words and composable state models.",
 "Runtime use requires the executable and the supplied sandbox launcher. Building from source requires the Swift 6.3 toolchain used for this release.",
 "README.md","other","none")
r(S+"whole-picture-and-reviews/memory-session-weave","date unknown (cites December 18, 2026)","survey",
 "The minimal predictive object is the family of allowed future responses plus the successor rule; the record needed is the future-equivalence class.",
 "The irreducible predictive object is the family of allowed future responses together with the rule for obtaining its successors.",
 "Synthesis.md","memory-reuse","\"A return bound for one unitary and one detector does not grant that bound to a conditional filter\".")
r(S+"otherness/invariant-reduction","11 December 2026","result",
 "Counts how many messages a new interaction can reveal when old readings agree; if reading must preserve all old statistics on every input it can reveal none.",
 "A readout that preserves all $Z$ statistics on **every** input can reveal none of that bit.",
 "theorem.md","backreaction","none")
r(S+"otherness/Otherness-Departure","date unknown","counterexample",
 "The static comparison table cannot force an event: the swap update respects all symmetries and keeps every answer; only two families of pair rules survive.",
 "Even if an update of an ordered history is required, $(x,y)\\mapsto(y,x)$ is reversible, respects every simultaneous comparison symmetry, preserves positive adjacency and retains every answer about the pair.",
 "README.md","time-order","\"The static comparison table cannot compel an event.\"")
r(S+"exchange-and-witnesses/return-rank-1220","date unknown","result",
 "If a target must be decodable from three two-switch frequency tables (the test), the reading is forced to be the square of net charge.",
 "For all A,B,C the target must be determined by that record. Even a nonlinear decoder is allowed. This assumption can fail. It is the point at which the argument can be falsified.",
 "Result.md","test","Names its own falsifiable assumption (in quote).")
r(S+"exchange-and-witnesses/generate-29199","date unknown","result",
 "Regrowing the three-block encounter family needs one extra permission: keeping reduced sides as records; this is not implied by composition.",
 "This is a return from a comparison to an input. It is not a consequence of the composition law. We use no menu of prescribed target partitions.",
 "Result.md","menu","Extra permission is an added assumption (in quote).")
r(S+"exchange-and-witnesses/Obelisk-relational-identity","date unknown","result",
 "A sequence of anonymous encounter graphs can force who is who later, while endpoints alone leave every matching open.",
 "An ordered sequence of anonymous encounter graphs can force a unique continuation of every role after all original charge values have disappeared.",
 "relational-identity/README.md","memory-reuse","none")
r(S+"apps-and-tools/obelisk-3d-01a288d0","date unknown","app-or-viewer",
 "Offline 3D viewer playing recorded pendulum experiments through the meridian display rule.",
 "Open [Obelisk.html](Obelisk.html) in a browser. The file works offline. Drag to rotate, pinch or scroll to zoom, and press the play button to step through each construction.",
 "README.md","other","none")
r(S+"whole-picture-and-reviews/recovery-20261219-1847","19 December 2026","result",
 "Five ports (five triangle tests) are necessary and sufficient to keep an unknown triangle sign and locate one altered link; a minimum repair count.",
 "Five ports are necessary and sufficient in the complete signed network below to preserve an unknown common triangle sign and locate one altered link.",
 "Theorem.md","repair-minimum","\"A conditional theorem for the four investigations.\" and \"I make no claim of literature priority or verified physical implementation.\"")
r(S+"whole-picture-and-reviews/codex-composition-audit","date unknown (cites December 13, 2026)","survey",
 "States the test as the shared interface across Codex studies and warns that reuse of the criterion does not merge their domains.",
 "Fix a record \\(R\\) and a demanded answer \\(A\\). Recovery exists on the attained records exactly when \\(R(x)=R(y)\\) implies \\(A(x)=A(y)\\).",
 "README.md","test","\"Reusing the criterion across studies does not identify their domains, records or observation laws.\"")
r(S+"outside-problems/one-dimensional-span-and-exterior-dual-closure","date unknown","result",
 "Outside problem on three-mode fermionic quadratic recovery: claims a 1D cyclic-span exclusion with a Lean formalization.",
 "Self-contained mathematical proof suite, cold-compiled zero-`sorry` Lean 4.36.0 formalization, full-block $28 \\times 28$ complex matrix & symbolic verification engine",
 "README.md","outside-problem","Self-described \"Breakthroughs\"; not rechecked here.")
r(S+"otherness/third-01a288e6","date unknown","result",
 "The port sentence plus a marked triple forces a unique abstract third element; two exchanges give an evolution with stated balance properties.",
 "The port sentence plus a marked triple forces a unique abstract third. Every common exchange carries its defining relation.",
 "README.md","transport-composition","none")
r(S+"otherness/diversity-from-otherness","date unknown","result",
 "Two notions of an answer (does it move a mark vs B(x,Fx)) agree for single flips but can disagree for composites.",
 "Two notions of an answer appear below. The first asks whether an operation moves each mark. The second asks the repository's original question B(x,Fx).",
 "README.md","transport-composition","none")
r(S+"obl-language/reground-29199","date unknown","correction",
 "Audit of which claims belong to .obl; corrects its own earlier account: the need for a law of what happens and a selection mechanism was already in the spec (D6).",
 "explicitly requires a law for what can happen, and a selection mechanism for autonomous execution. Static comparison alone supplies neither. This was already written.",
 "Read.md","language","Self-correction: \"My account made it sound as if the later investigations discovered the distinction.\"")
r(S+"memory-and-records/echo-rigidity-3e80","date unknown","result",
 "Computes the least reversible recording capacity needed for a classical path record under a quantum controller.",
 "Here we compute the least reversible recording capacity needed to make that happen in a precise model of path information.",
 "Proof.md","quantum-dimension","\"This is a physical access assumption.\"")
r(S+"exchange-and-witnesses/reuse-boundary","date unknown","counterexample",
 "Recovering the label c of a composite does not give an executable word for it; identification is not execution (menu limit).",
 "This nonzero c is recovered uniquely by separation. Under the original basis restriction all available words preserve the quadratic form Q taking value one on the basis.",
 "README.md","menu","\"Consequently identifying c does not supply an executable word.\" and \"F itself is a counterexample\" to unconditional reuse.")
r(S+"exchange-and-witnesses/hidden-overlap","date unknown","result",
 "Separates three claims: a positive comparison gives a witness; overlap among available questions is an incidence fact; reuse of an object is stronger.",
 "There are three distinct questions. A positive comparison provides a common mathematical witness at once. Overlap among the comparisons actually available to a record is an incidence property.",
 "README.md","menu","none")
r(S+"exchange-and-witnesses/Signed-Encounter-01a28995","date unknown (cites 2026-12-11)","result",
 "An encounter can pass on its sign via a symmetry in a three-charge system, but charge and otherness alone do not force it.",
 "In a three-charge system that already makes opposite signed results in opposite orders, a symmetry of the encounter can force both original parents to respond to the sign.",
 "Result.md","transport-composition","\"Charge and otherness alone do not force it.\"")
r(S+"exchange-and-witnesses/Obelisk-Future-Encounter","date unknown","result",
 "If the menu allows prefixing any common update, future-equivalence is preserved by updates, so acquired distinctions survive iff the induced map is injective.",
 "Assume the menu permits prefixing any allowed common update F to an experiment. Then equivalence of x and y implies equivalence of Fx and Fy.",
 "README.md","memory-reuse","\"This does not guarantee one common single-shot decoder.\"")
r(S+"computation/pnp-cycle3","date unknown","result",
 "Claims superpolynomial depth lower bounds in a query-mixing circuit model built on the v6 sign-circuit cut.",
 "P vs NP Cycle-3 Report: Query-Mixing Nonlinear Depth Superpolynomial Lower Bounds, Cocycle-Subspace Sharpness, and $\\log_2 m$ Depth Tightness",
 "REPORT.md","outside-problem","Restricted model only; self-reported, not rechecked.")
r("2-core-and-proofs/20261222-repo-obelisk-v6/.github","date unknown","method",
 "CI workflow config for v6: builds core without Mathlib, replays everything through the kernel, builds the blueprint.",
 "the core package alone: lake build in core/ with no Mathlib cache and nothing at the",
 "workflows/ci.yml","other","none")
r(S+"whole-picture-and-reviews/local-01a289f0","date unknown","result",
 "The sign from swapping two operands and the sign from repeating one are separate data; the second (q(A)=|A|/2 mod 2) matters for fermions and forgetting.",
 "The distinction matters for the fermion, for geometry and for deciding what can safely be forgotten.",
 "README.md","quantum-dimension","none")
r(S+"whole-picture-and-reviews/Obelisk-Otherness-Collected-2148.zip.parts","date unknown","empty",
 "Only a SHA256 line for Obelisk-Otherness-Collected-2148.zip; no part files are present.",
 "411694bfa3d99b24527d0a49c50f9e37f181bf5a857587d7d1a41268e9c37ef2  Obelisk-Otherness-Collected-2148.zip",
 "SHA256","other","The zip parts are missing from this folder; content cannot be read.")
r(S+"otherness/origin-survival","date unknown","survey",
 "PDF reading guide to a 50-turn session on charge and otherness, ending in a theorem about recovering a missing relationship.",
 "A return can cancel a difference while the history continues.",
 "synthesis/whole-session/Charge-and-Otherness.pdf","other","PDF only; quote taken with pdftotext from page 1, cannot be grep-verified. Quote is 10 words.")
r(S+"otherness/Otherness-Foundations-2148","date unknown","survey",
 "PDF 'Obeliskal theory of otherness' foundations; opens with how much of a quantum state a record can save before the question is chosen.",
 "Hand someone a quantum state. Tell them to keep a record. Only after the state is gone will you choose the question. How much could they have saved?",
 "output/pdf/Foundations.pdf","quantum-dimension","PDF only; quote taken with pdftotext from page 1, cannot be grep-verified.")
r(S+"obl-language/native-formation-3e80","date unknown","result",
 "In .obl, a symmetry-respecting deterministic policy must pick the fixed actor, which forces silence; generated histories determine the carrier.",
 "For any deterministic state policy respecting that symmetry the selected actor at z must itself be fixed. The only legal fixed actor is a.",
 "Proof.md","language","\"If the three-state recurrent triangle alone is the domain, this proof does not compel its enlargement.\"")
r(S+"memory-and-records/exchange-memory","12 December 2026","result",
 "Worst-case minimum backup to go back after exchange rounds is max(0, p - q) bits; a minimum repair cost for reversal.",
 "After any fixed positive number of simultaneous rounds the **worst-case minimum backup** over all such starting sets is",
 "README.md","repair-minimum","none")
r(S+"gravity-and-charge/charge-bridge-29078","date unknown","correction",
 "Corrects an earlier reply: the rule picking the next measurement reads p, not the discrepancy h, so the example does not show a relation choosing its own test.",
 "The previous reply attributed the choice of the next measurements to h, the discrepancy those measurements recover. The displayed rule actually reads p.",
 "Case.md","backreaction","\"This invalidates that example as evidence of a relationship choosing its own test. It leaves all conditional decoding formulas intact.\"")
r(S+"exchange-and-witnesses/seed-return-29159","date unknown","result",
 "Single Lean file: a unary oscillator whose diagonal states are all reachable and pairwise distinguishable by when B first appears.",
 "theorem diagonal_distinguishable (n m : Nat)",
 "Oscillator.lean","time-order","Lean only, no prose; quote is a theorem name (short).")
r(S+"exchange-and-witnesses/observer-01a290db","date unknown","result",
 "Under Bq every function of the difference d is fixed, so readings of relative position cannot see the move; a fibre of the test that hides an encounter.",
 "Every function of d stays fixed under either and under any composition. In particular, identifying states that differ by a common shift makes the two-site action the identity.",
 "Notes.md","test","\"This identification is an assumption on accessible readings. Covariance alone does not imply it.\"")
r(S+"exchange-and-witnesses/emergent-observer","date unknown","result",
 "Defines an internal record as an encounter that changes which later actions are available to others; a direct form of a write changing later admissibility.",
 "A minimal internal record here means that an encounter leaves a difference in the subsequent actions available inside a group that excludes the actor.",
 "README.md","backreaction","\"The rule is a specific interaction law. It does not follow from having a graph alone.\"")
r(S+"computation/prior-art-2026-12-12","12 December 2026","survey",
 "Prior-art check: Boolean universality is known; the specific NAND gadget follows from an earlier OR diagram; new part is a sharp minimum of four private vertices.",
 "Finite Boolean universality is known. The specific 17-edge NAND is recoverable from an earlier OR diagram.",
 "Computation.md","outside-problem","Says a result is not new (prior art).")
r(S+"computation/hc4-native-repair","date unknown","result",
 "Exact observation cost for HC4 affine ambiguity: each decision costs two readings, joint recovery costs six, and at most ten decisions keep cost two in any joint set.",
 "The 64 possible labels require six bits. The native finite operation selects frequencies 19,26,37,44,81,103 from a 12-probe pool, the unique minimum inside that pool.",
 "README.md","repair-minimum","\"This experiment assumes the residual belongs to this family.\"")
r("1-obl-language/20261222-repo-obelisk-obl-foundations/GrandRead","date unknown","result",
 "One schedule can meet answer, handoff and restore deadlines in the original task, but changing one promised contact makes the three goals conflict.",
 "It can in the original case. Changing one promised contact destroys that conclusion.",
 "Duties.md","time-order","none")
