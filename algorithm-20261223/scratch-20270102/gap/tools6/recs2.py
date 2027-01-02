from recs1 import R, r
r("3-studies/whole-picture-and-reviews/live-map-29199","date unknown","survey",
 "Living concordance of the session record; restates a correction that one should not start from a passive observer, because that already assumes a distinction is positioned and readable.",
 "Your later correction in 01a290db matters here. Starting with a passive observer grants that a distinction is already positioned and readable.",
 "Map.md","language",
 "Records a correction by Billy: starting with a passive observer is wrong order of inference.")
r("3-studies/outside-problems/em-audit-2026-12-18","18 December 2026","correction",
 "Hostile audits of outside-problem and P vs NP folders: several marked NEEDS FIX (Lean fails, OOM, timeouts); none proves a superlinear circuit bound or P != NP.",
 "**Overall Verdict:** **`NEEDS FIX`** (Cycle 3 & Cycle 4 are kernel-verified in Lean 4.36.0; **Cycle 5 fails to compile** and was left on disk with a 0-byte `ObeliskNativeAlgorithms.lean.out` and no `REPORT.md`.",
 "wave2/audit_pnp_cycle3_5.md","outside-problem",
 "CONTRADICTS 3-studies/computation/pnp-cycle5/REPORT.md, which reports ObeliskNativeAlgorithms.lean as PASS. Also audit_em_p1.md: em-p1 24-cell Lean file fails to compile (OOM, then heartbeat timeout), verdict NEEDS FIX.")
r("3-studies/exchange-and-witnesses/confluence-01a2915b","date unknown","counterexample",
 "Opposite comparison readings do not force annihilation; two reversible devices that agree on every isolated input can disagree on cancellation. A case where agreeing records do not fix the target.",
 "With the same primitive language, even reversible devices agreeing on every isolated input can disagree on cancellation. The deciding issue is what identifies the two input orders and what remains recoverable on the other output.",
 "Proof.md","transport-composition",
 "'Opposite comparison readings do not force annihilation. F7 gives a sharp disproof.' (disproves an expected consequence of spec F7)")
r("2-core-and-proofs/20261222-repo-obelisk-palomar/hc4-nine","date unknown","result",
 "Lean lower bound: the parity of directed Hamiltonian cycles on 4 vertices needs at least 9 AND products (8 with two outputs); 15 suffice. A circuit-cost minimum, outside the core test.",
 "The parity of the directed Hamiltonian cycle count on four vertices requires at least nine products with a scalar affine output, or at least eight products with two affine outputs and an arbitrary Boolean decoder.",
 "formalization.yaml","outside-problem",
 "'Exact minimum cost inside [9, 15] remains open.'")
r("3-studies/gravity-and-charge/Obelisk-Charge-Observer","date unknown","result",
 "Internal Observer Theorem: a common turn applied to every charge, including the observer's own references, changes no answer. An internal observer cannot detect a global frame change (a symmetry the record cannot see).",
 "Then every answer stays fixed. This holds for any word of common turns, and for randomized protocols with the random tape fixed.",
 "README.md","charge-gravity",
 "'The argument assumes no external label oracle, stationary pointer or signal identifying that a turn was performed.'")
r("3-studies/otherness/Obelisk-Logical-Calculus","date unknown","result",
 "For a finite family S of questions, b is definable from S, b lies in the double orthogonal complement of S, and no two realizations agree on S but differ on b are all equivalent. This is the test as a logic completeness theorem.",
 "There is no pair of realizations agreeing on S and differing on b.",
 "minimum-recovery/calculus/README.md","test",
 "'This is definability of a question. It does not assert that b is always true.'")
r("3-studies/exchange-and-witnesses/compose-audit-3e80","date unknown","result",
 "For a fixed probe bank, a record recovers every XOR/AND expression exactly when it recovers every probe. Recovery is closed under composition, but future actions need a separate check.",
 "For a fixed bank of available probes, a record recovers every expression iff it recovers every probe. Necessity follows by choosing input expressions.",
 "Read.md","transport-composition",
 "'This applies to values. To preserve future actions check permissions and successor records separately, as in Joint.obl. A decoder or a source name does not grant new operational access.'")
r("2-core-and-proofs/20261222-repo-obelisk-palomar/rectangular-harper","date unknown","result",
 "Lean bound: summed squared transition amplitudes between two orthonormal frames over Clifford generators are at most min(2rs, rs+r+s), giving a log rank bound up to total rank 8. A quantum dimension cost.",
 "For orthonormal frames of sizes r and s in a finite-dimensional complex inner product space, the sum of squared transition amplitudes over self-adjoint Clifford generators is at most the smaller of 2rs and rs + r + s.",
 "formalization.yaml","quantum-dimension",
 "'Identifying the abstract frame energy with the irreducible Clifford number-operator trace is a written representation step in the manuscript.' rankEight only for r + s <= 8.")
r("3-studies/obl-language/arkenos-source-3e80","date unknown","result",
 "Zero-Row Theorem: the minimum AND cost without a free constant 1 equals the cost with a free 1 after adding one all-zero test row. The added row exposes a fibre conflict if an all-zero input needs output 1.",
 "The extra row is a constraint on synthesis. It grants no runtime probe, new participant or distinguishable marker. If an existing all-zero input has a required one, the duplicate inputs now expose the conflict.",
 "Read.md","repair-minimum",
 "'This note concerns exact shared cost. It does not amend F22.'")
r("3-studies/gravity-and-charge/Obelisk-Third-Charge","date unknown","result",
 "Third Charge Theorem: if a third participant's reading differs between idle and encounter histories and no pair operation changes it, the pair can never undo the encounter. An arrow of time relative to the allowed operations.",
 "Then no sequence of those operations sends t to s. The reading is constant at each step. Even different allowed sequences on the two branches cannot make them meet.",
 "README.md","time-order",
 "'The conclusion is an arrow relative to the available operations. Reversible comparisons by themselves do not orient time.' and 'A later erasure by the third participant can remove it.'")
r("3-studies/computation/pnp-ceiling","date unknown","result",
 "Any deterministic process on functions of Lx still factors through Lx; the smallest such rank is n minus dim K. The test (factoring through a record) used as a ceiling on what composed comparisons can decide.",
 "More generally any deterministic sequence of operations on functions of Lx still factors through Lx. Adaptive choice based on those values obeys the same restriction. An operation reading fresh raw state is outside this premise.",
 "README.md","outside-problem",
 "'We do not give a circuit free access to any translate of its target.' Fresh raw-state reads are outside the premise.")
r("3-studies/memory-and-records/direct-record","16 December 2026","result",
 "A relationship is 'free' if adding it never again changes the required dimension; two selections have the same record exactly when all future costs agree. Direct algorithms for several families.",
 "We can therefore add all of C(S) without affecting any future, and two selections have the same record exactly when all their future costs agree.",
 "README.md","memory-reuse",
 "'General polynomial time remains open.'")
r("3-studies/exchange-and-witnesses/universal-participation","date unknown","counterexample",
 "Local Failure Theorem: three pairwise tables glue together, but in the union one position has no partner for a difference; universal participation fails.",
 "Even granting the compatible union on three names, universal participation fails. In the union the difference of A,B is witnessed by A and B.",
 "README.md","transport-composition",
 "'The example does not require a postulate that local tables generally combine.' 'This is a static existence question. Whether any operation runs is separate.'")
r("3-studies/exchange-and-witnesses/anonymous-continuation","date unknown","result",
 "Minimum graph size for a symmetric shared-answer continuation law is 5 (kernel proof); requiring covariance under the whole automorphism group raises it to 17 (by exhaustive census). Symmetry demands raise the minimum.",
 "The exact `ThreeWitnesses.Law` has minimum 5. Requiring covariance under the entire graph automorphism group raises the minimum to 17 in the exhaustive search.",
 "obelisk-paley-reduction/REPORT.md","transport-composition",
 "'The stronger minimum and uniqueness up to isomorphism follow from the census. The five-vertex minimum is a kernel theorem.' (17 is computational, not kernel-proved)")
r("3-studies/otherness/repair-lattice","date unknown","result",
 "Sharp bound: an online record with common decoder and updater saturates exactly at write 63; the online cost is tied to the test via prefixCost and recovery_iff_constant_on_fibres. A sharp memory-reuse threshold.",
 "The theorem compares feasibility at n with feasibility at every finite length, separately for each machine, start and budget. The equivalence to this online interpretation is `prefixCost`, which applies `Obelisk.recovery_iff_constant_on_fibres`.",
 "Sharp63.md","memory-reuse",
 "'The only extra assumption on the three total functions on the 16 states is that some two are injective.'")
r("3-studies/memory-and-records/Obelisk-Self-Reference","date unknown","result",
 "Parent Symmetry Theorem: a result cannot name the input that made it, nor even the unordered pair, from the result alone. The result does not cover its own origin.",
 "Even a live result cannot intrinsically name the first input that made it. In the four-letter space it cannot name the unordered pair either. This concerns decoding from the result alone without a marked external frame.",
 "forcing/self-reference/README.md","test",
 "'Reading back the graph's named input ports would already retain information about the construction.'")
r("3-studies/exchange-and-witnesses/parity-frontier","11 December 2026","result",
 "For row/column parity records of an N by N label table, the most ambiguous record (largest fibre) changes Theta(N/log N) times as labels grow. Fibre-size behaviour of a record.",
 "The last change also occurs at order \\(N/\\log N\\). The admissible tables only ever increase, yet the maximizing record reverses every bit repeatedly.",
 "README.md","entropy","none")
r("3-studies/exchange-and-witnesses/absence-witness","date unknown","result",
 "Cancellation Theorem: the difference between two failures in the same context is just the original pair question; it adds no discrimination beyond the original answers.",
 "When x and y fail in the same context, their difference is an actual pair question. In a symmetric table it can be read as a test on positions. It adds no discrimination beyond those original answers.",
 "README.md","force",
 "'No shared carrier across systems, time or physical act is inferred.'")
r("1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation","date unknown","correction",
 "Proposed amendment A1/A2 to .obl decisions 03, 04, 16: separate application, transformation, admission and occurrence; a value does not imply an event; derives the F18 turn as the only non-identity map under the constraints.",
 "A value alone specifies no physical or historical event. With the same probes, values, comparison, permission relation and deterministic conditional updates, a service that receives no invocation can have the empty trace.",
 "Findings.md","language",
 "Titled 'Proposed amendment to decisions 03, 04 and 16' (changes earlier language decisions). 'A rule requiring one of those behaviors is an extra premise.'")
r("3-studies/outside-problems/lane2-chromatic-cuts-and-universal-selfcal","date unknown","result",
 "Lean only. T60: a graph has an edge that no t binary cuts can separate exactly when it has no proper 2^t colouring, i.e. the minimum number of binary questions to separate adjacent items is log2 of the chromatic number. Built on recovery_iff_constant_on_fibres.",
 "1. A symmetric irreflexive graph `G` forces an unidentifiable monochromatic edge under every",
 "lean/ChromaticCutBlindness.lean","repair-minimum",
 "Quote is one line of a multi-line Lean docstring (lines 19-21); the claim continues 'if and only if `G` has no proper `2^t`-coloring.' No README.")
