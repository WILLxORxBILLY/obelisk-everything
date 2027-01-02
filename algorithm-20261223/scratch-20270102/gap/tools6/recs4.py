from recs3 import R, r
for d in R:
    if d["folder"].endswith("xor-from-otherness"):
        d["quote"]="There is a third distinct active profile exactly when an expression using two variable names implements XOR against every probe."
        d["flags"]="none"
r("3-studies/otherness/Obelisk-Disjoint-Productions","date unknown","result",
 "Two PDFs only. Unavoidable Hub Theorem: no amount of recursion makes two eligible productions disjoint. One Layer Theorem: a question can gain a silent other in one step yet be unable to admit it as a probe, because each admitted probe changes the tests later parents must pass (backreaction on admissibility).",
 "A question can acquire a silent other in a single operation and still be unable to admit it as a probe. The distinction matters because each new probe changes the tests that a parent pair must pass.",
 "forcing/silent-other/Silent.pdf","backreaction",
 "PDF only (quote checked with pdftotext, page 1). Companion Disjoint.pdf: 'No amount of recursion forces two eligible productions to share nothing.'")
r("3-studies/memory-and-records/internal-history","date unknown","result",
 "Internal History Theorem: under name symmetry and reversible reusable operations, AB differs from C exactly when two histories with the same visible endpoint can be told apart. Hidden history beyond the endpoint record.",
 "In particular, if order can ever be detected between A and B, a single mirror symmetry exchanging them while fixing C already suffices for this pair.",
 "README.md","time-order",
 "Conditional: 'assume that complete experiments are interchangeable under permutations of the three active names, and that reusable operations are reversible at the level of observable histories.'")
r("3-studies/gravity-and-charge/gravity-record-dynamics","date unknown","result",
 "Charge and otherness (LaTeX only): for two ports the only continuous automorphisms preserving every Hermitian record transport are the identity and C(U)=(det U)^-1 U, which reverses the pair's phase while fixing every record; in three or more dimensions only the identity survives. A gravitational coupling result is conditional.",
 "In three or more complex dimensions only the identity survives the same",
 "charge.tex","charge-gravity",
 "Quote is one line of a wrapped LaTeX paragraph. 'The group assumption matters.' Gravitational part holds 'Under the local response assumptions on pages 5--6'; has a section 'The open physical question'.")
r("3-studies/exchange-and-witnesses/observer-arrow","date unknown","result",
 "Occupied Register Theorem: an observer can read B(q,x) by swapping its register with the incoming charge, with any initial register value; observing does not need a restricted beginning in a reversible model.",
 "The observer reads B(q,x) after the other participant departs. All initial values m work. The incoming and old register alphabets can have identical full support throughout.",
 "README.md","time-order",
 "'This presumes that a swap and the comparison are allowed.' 'This example tests recognition and makes no claim that the source stays unchanged.' README identical to Obelisk-Observer-Arrow (duplicate).")
r("3-studies/exchange-and-witnesses/composition-plus-one","date unknown","result",
 "A profile (a record of answers) can uniquely specify a direction even when no executable word of available flips performs it; one extra operation closes the gap. Recording versus executing are different closures.",
 "A profile may uniquely specify a direction even when its flip cannot be executed by any word.",
 "README.md","transport-composition","none")
r("3-studies/exchange-and-witnesses/Obelisk-Observer-Arrow","date unknown","result",
 "Same Occupied Register Theorem as observer-arrow: reversible swap-based observing without a restricted beginning.",
 "The observer reads B(q,x) after the other participant departs. All initial values m work. The incoming and old register alphabets can have identical full support throughout.",
 "README.md","time-order",
 "Duplicate of 3-studies/exchange-and-witnesses/observer-arrow (README identical). 'This example tests recognition and makes no claim that the source stays unchanged.'")
r("3-studies/computation/pnp-cycle5","date unknown","data-test",
 "P vs NP cycle 5 report: Lean file of 'native' Obelisk algorithms reported as passing; a dead-route certificate shows naive gate-by-gate cut counting cannot pass O(M).",
 "certifying why naive gate-by-gate cut-incidence summation cannot push past `O(M)`.",
 "REPORT.md","outside-problem",
 "Says P != NP 'remains **strictly conditional** on proving a superpolynomial `PanelCost.J 1` lower bound'. CONTRADICTED by em-audit-2026-12-18/wave2/audit_pnp_cycle3_5.md, which says Cycle 5 fails to compile and had no REPORT.md.")
r("3-studies/computation/pnp-cycle11","date unknown","data-test",
 "P vs NP cycle 11: Lean-checked finite-target lifting steps for orbit 9222 and the HC_4 Dag 12 9 case; lists exact open subcases.",
 "Exact Finite-Target Lifting for Gap-7 Orbit `9222` & `HC_4` `Dag 12 9` (`d = 0`)",
 "REPORT.md","outside-problem",
 "Open: 'Eliminating the `14` classified `d = 0` `(dimA, odd_active)` profiles (plus the remaining non-uniform `d = 1` and general `d = 2` regimes).'")
r("3-studies/computation/pnp-cycle12","date unknown","data-test",
 "P vs NP cycle 12: exhaustive slack audit finds zero survivors for orbit 9222 up to budget 452; HC_4 case reduced mod 16 but not finished.",
 "`0` survivors across all `195,708` completions tested up to `slack = 4`",
 "REPORT.md","outside-problem",
 "'full elimination of all `14` `d = 0` profiles (plus non-uniform `d = 1`, general `d = 2`) remains open.' 8 charts remain above 452.")
r("3-studies/whole-picture-and-reviews/session-review-2026-12-13","13 December 2026","survey",
 "Screen of all local Codex session logs as of 13 December: 645 threads in 652 segments, coverage counts per segment.",
 "It includes 645 indexed threads in 652 segments, of which 331 were compressed. Seven continuation segments also have separate history IDs.",
 "Review.md","other",
 "'Twenty Guardian review threads have no user or assistant messages.'")
r("3-studies/whole-picture-and-reviews/atlas-3e80-cross","date unknown","result",
 "Compatible Records Theorem: two records that each drop a different bit together determine the six-class observer, but only as records of the same preparation, not as two questions asked one after another on one device.",
 "Together they determine the entire six-class observer. This is a comparison of records of the same initial preparation, with no assumption that the two interrogations can be performed successively on one undisturbed device.",
 "Join.md","backreaction",
 "Limit stated in the quote: no claim the two interrogations can be done in sequence on one undisturbed device (asking may disturb).")
r("3-studies/outside-problems/em-p2-c4-helix-paulis","date unknown","result",
 "Lean analysis of the [[60,2,12]] Carbon-Helix quantum code: proves distance 12 and finds that a CZ pairing printed in the source paper's Appendix B breaks a stabilizer.",
 "Proves that the literal `(8,7),(7,8)` inter-block `CZ` pairing printed in Appendix B violates the",
 "CarbonHelixProbe.lean","quantum-dimension",
 "Claims an erratum in an outside paper (arXiv:2609.03194 Appendix B). Quote is one line of a multi-line Lean comment.")
r("3-studies/otherness/forced-29078","date unknown","result",
 "What execution forces into memory: starting from an executable crossing rule with no requested output, every free comparison bit along the chain must survive; the carrier always reaches the next test.",
 "Suppose current carrier c can cross y and y compares positively with the next untouched z. After one crossing the right profile is c.",
 "Read.md","memory-reuse",
 "none")
r("3-studies/obl-language/obl-echo-audit-3e80","date unknown","data-test",
 ".obl script: a reversible turn gives a 3-class reusable quotient, while the dissipative produce operation has a backward collision; uses covers, compile and reuse checks.",
 "# Symplectic turn(A) synthesizes a 3-class reversible quotient, while dissipative produce(A) has a backward collision (q0, A -> q0)",
 "view.obl","language",
 "Single .obl file, no prose report.")
r("3-studies/memory-and-records/pair-memory","date unknown","result",
 "Named theorems on selective reuse on two cells: minimum common local dimension per selection of tests; a two-qubit sign assignment works exactly when no full grid or Petersen set is selected.",
 "An ordinary two-qubit sign assignment works exactly when the selection contains neither a full grid nor a full Petersen set.",
 "Theorems.md","quantum-dimension",
 "'A name labels the conclusion under its stated assumptions. It carries no assertion of publication priority.'")
r("3-studies/gravity-and-charge/gravity-five-circles","date unknown","result",
 "Five-Circle Theorem: four midpoint velocities and five rest-plane scans suffice (sharply) to test the local Einstein equation under one recovery postulate.",
 "Four midpoint velocities and five rest-plane scans suffice to test the full local Einstein equation under a single recovery postulate.",
 "README.md","charge-gravity",
 "'It is conditional on smooth spacetime and an independently motivated relation between matter and geometry.'")
r("3-studies/exchange-and-witnesses/wave-function-01a288e6","date unknown","survey",
 "PDF only: textbook quantum mechanics recast as one target computed several ways (Schrodinger, Heisenberg, density matrix); with all rank-one tests, probabilities fix the pure state up to phase.",
 "With every rank-one test available, equality of probabilities fixes the pure state up to global phase.",
 "output/pdf/Wave.pdf","quantum-dimension",
 "PDF only (checked with pdftotext). 'One trial cannot supply an exact probability.'")
r("3-studies/exchange-and-witnesses/recursive-seeds-01a28a79","date unknown","result",
 "Single Lean file: the set generated from seeds by a ternary XOR operation is the least closed set; no seeds generate nothing.",
 "def op (a b c : P) : P := (a.1 ^^ b.1 ^^ c.1, a.2 ^^ b.2 ^^ c.2)",
 "Probe.lean","transport-composition",
 "Lean code only, no prose. Quote is the definition, not a theorem statement.")
r("3-studies/exchange-and-witnesses/gamma-frontier-01a2913b","date unknown","result",
 "Of 64 allocation rules, 17 keep every prepared distinction through future permissions; rule 230 needs only three permission changes (with counts, no orientation) to fix the whole predictive state, with an unbounded obstruction at two.",
 "Three changes in permission, with their interaction counts and without their orientations, determine the entire predictive state. There is an exact unbounded obstruction at two.",
 "Report.md","backreaction",
 "'This is a result about the specified family.'")
r("3-studies/exchange-and-witnesses/boundary-20261219-1910","19 December 2026","result",
 "Attaching odd spin boundary conditions to one shared representative; the present-state record needs 113 classes, none mergeable, and failure is absorbing (a write that changes later admissibility).",
 "Require one representative to satisfy them all. The sole output is whether this is possible. Failure stays observable and is absorbing.",
 "Junction.md","backreaction",
 "'This is a finite derivation and a new calculation for this synthesis. I have not registered or Lean-checked it.'")
r("2-core-and-proofs/20261222-repo-obelisk-v6/.claude","date unknown","empty",
 "Only a Claude Code settings file enabling a Lean 4 skills plugin. No mathematical content.",
 "\"source\": { \"source\": \"github\", \"repo\": \"cameronfreer/lean4-skills\" }",
 "settings.json","other","Config only; no claim.")
