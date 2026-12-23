# Cards OB-CROSS-1 (package CROSS: programs and Lean of six studies)

Nothing was run or rebuilt. "Proved" and "passes" below mean the file says so. Evidence ids are short for OB-CROSS-1-NNN. Form of the language in every .obl file: the Dec 2026 32-word form (model, port, compare, case, read, other, change, prove, refute, covers, force, derive, build, encode, compile, reuse, reversible, turn). A proved `covers(zero, f)` says only that f is constant on the cases, not that it is zero.

## 3-studies/computation/hc4-obl-compose
- **What the programs are:** 9 .obl and 2 Lean files. Six-port: Continuation, Closed, Readout. Plain 64-case with pasted columns: Shared, Target, Cross, Pair, Pack. smoke: 4 cases. SharedCert.lean (2,051 lines) is the generated certificate of Shared.obl; Probe.lean is hand-written.
- **What is declared:** Ports A..F; the table pairs A-B, C-D, E-F. 64 profiles (all sums of ports). Columns u0..u5 = compare against B,A,D,C,F,E. Target: 112 pasted columns w. Readout: 63 outputs.
- **What is built:** q = u0u1 + u2u3 + u4u5: 3 paid `change` in Shared, Continuation, Closed, Readout. 14 slots (Shared, Continuation) or 18 (Closed, Pack, Readout) are q plus sums of inputs: no further paid step. Closed adds six turned copies of q (3 paid each). Readout: 63 outputs, each one `other` of two slots.
- **What is judged:** Shared 267: 14 slots, 63 pair answers, 126 refutations (neither slot alone covers its answer), 63 closure, 1 build (budget 0). Continuation 271 (those plus 4). Closed 193 = 18 + 108 slot updates + 63 + 4. Target 63. Readout 1. Cross: build at budget 1. Pair, Pack: build at 0. smoke 3. The 4 continuation judgments: quotient of q has 64 classes; reuse of q refuted; reuse and reversible of the quotient proved. [014, 016, 009, 012, 017, 019, 005-007]
- **In Lean:** SharedCert: 273 theorems = 140 covers proved, 126 refuted by a named collision pair, 7 build targets; 273 `#print axioms`; 0 sorry, 0 axiom, 0 native_decide; imports ForceDictionary, StandardComplexity. [021-023] Probe: `continuation`, `localTurn`, `reindex` (a word's effect on a reading equals the reverse-mapped index), `pair`, `recover`; imports Obelisk, Fundamental; 0 sorry. [001-003]
- **What result of the study this carries:** README.md: "273 checked declarations ... for 267 judgments"; "Execution passes 193 judgments". Same counts in the programs.
- **What the programs show that the report does not say:** Target.obl states only 63 column equalities up to a constant, not the joint injectivity the report credits to the Rust engine. The minimum 18 is in no program (Python).
- **Not read:** SharedCert.lean lines 201-1729 and 1779-2011 (repeating triples; counted by grep).

## 3-studies/computation/hc4-thread-crosswalk
- **What the programs are:** Derived.obl and Derived.lean (its certificate). Dec 2026 32-word form.
- **What is declared:** 8 ports A..H with a pasted 8x8 compare table. Roster of 9 = the eight plus `derived`.
- **What is built:** delta = other(G, other(E,F)); derived = other(A, delta). No paid step. [027]
- **What is judged:** 9 proved covers (each roster row equals its pasted row up to a constant) and 1 refuted (the row of delta is not constant). [028]
- **In Lean:** 13 declarations: the table is symmetric with silent diagonal; delta has profile [0,0,0,0,0,0,0,1] on the atoms (only H); derived has [0,0,0,1,0,0,0,1]; 9 covers proved on all-zero queries; 1 refuted by collision (0,7). 0 sorry, 0 axiom, 0 native_decide. Imports ForceDictionary, StandardComplexity. [024-026]
- **What result of the study this carries:** README.md: "I = A + Δ as a comparison profile", "checks 13 declarations". Same count; the program shows the identity only as table rows.
- **What the programs show that the report does not say:** Nothing more. The report's rank six, 16,512 extensions, twelve survivors and "48 of 72" menus are not in these files.
- **Not read:** nothing.

## 3-studies/whole-picture-and-reviews/concord-29078
- **What the programs are:** Checked, Memory, Orbit, Proof, Supports (.obl). Checked is Proof without one row.
- **What is declared:** Joint: 4 cases, x, y. Frame: 2 ports, 4 profiles. Orbit: 24 cases. Supports: 32 cases, 15 nonempty fibres (masks).
- **What is built:** joint = change(x,y), 1 paid step; Supports q3 = change(x,y) shared by q0..q2; Orbit 2 paid. Words: force, derive, build, encode, compile.
- **What is judged:** Supports 105 (50 proved, 55 refuted): 15 fibres x 7 queries. Proof 15, Checked 14 (the missing one: encode width 1, budget 0 refuted). Orbit 7. Memory 2 (3 and 4 classes). [029-035]
- **In Lean:** none in this list.
- **What result of the study this carries:** Read.md: "105 nonempty-fibre judgments", "Proof.obl passes 15", "129 judgments" (9 + 105 + 15). Same.
- **What the programs show that the report does not say:** Nothing more.
- **Not read:** nothing.

## 3-studies/whole-picture-and-reviews/concordance-01a290db
- **What the programs are:** proof/Probe.lean only. Imports Obelisk, Obelisk.Readings.PortRecovery.
- **What is declared:** Boolean variables.
- **What is built:** no .obl words.
- **What is judged:** kernel `decide` and case splits.
- **In Lean:** 8 theorems. `paired`; `half`, `full` (two ticks flip, four restore); `distinguish` (a decoder of the visit exists iff a differs from b); `all_tables` (tables with the cross condition are exactly the free ones); `jointFix`; `futureLink`; `common_increment`. 10 `#print axioms`. 0 sorry, 0 axiom, 0 native_decide. [036-038]
- **What result of the study this carries:** Join.md D: "proves the two-square identity, two- and four-step identities, the two-visit decoder criterion ..., and free-table parameterization". Same, plus the three later ones that Join.md cites elsewhere.
- **What the programs show that the report does not say:** Nothing more.
- **Not read:** nothing.

## 3-studies/whole-picture-and-reviews/concordance-29199
- **What the programs are:** Envelope (1,109 lines), Panel (245), Guard, FirstMark, TurnCross. Dec 2026 form; `force` with 4 arguments and a "free" label.
- **What is declared:** Envelope, Panel: 72 cases (18 families x 4 positions), 4 stages; Panel 6 coordinates per stage, Envelope 24. Guard 28 cases, FirstMark 8, TurnCross 64.
- **What is built:** Envelope: 4 x 207 + 12 `change` (nine 24-literal products per stage). Panel: 4 x 30 + 12. Guard 22, FirstMark 30, TurnCross 41.
- **What is judged:** Envelope and Panel 14 each: 3 refuted covers, 11 proved force (grant equals a pasted reference: 15 ones in Envelope, 17 in Panel; gain inside grant; 6 pairs never both granted; one closing identity; free on grants, 0 off grants). Guard 11 (7 are tautologies), TurnCross 8, FirstMark 4. [039-050]
- **In Lean:** none in this list.
- **What result of the study this carries:** Read.md section 6 table: 15 and 17 delays, 10 true rescues; section 2 identities.
- **What the programs show that the report does not say:** The report's "five unnecessary actions are unavoidable" is not proved in these programs, only one policy is shown.
- **Not read:** nothing.

## 3-studies/whole-picture-and-reviews/concordance-3e80
- **What the programs are:** Split.lean, Typed.lean, Unify.lean (generated certificate; its Unify.obl is not on the list).
- **What is declared:** Split: spaces and maps with a join law. Typed: Bool x Bool plane, a=(1,0), b=(0,1), c=(1,1). Unify: 4 cases.
- **What is built:** Unify: AND by one shared product (build 1).
- **What is judged:** Unify.lean 23 theorems for 19 judgments (force 6, covers 5 refuted and 1 proved, derive 3, build 2 (1 refuted, 1 proved), encode 2; the 4 build and encode judgments emit separate output and decoder theorems).
- **In Lean:** Split 4 theorems (chart, transport, erasure, realize), imports Obelisk.Recovery. Typed 12: exact menu, legalFusion, outside, inside, exactRepair; imports Obelisk.Recovery, Mathlib. No sorry, axiom or native_decide in any. [051-059]
- **What result of the study this carries:** Report.md section 3: "Split.lean establishes all four implications". Section 4 for Typed. Same.
- **What the programs show that the report does not say:** `exactMenu` (closed under crossing iff c is in) is in Typed.lean; Report.md does not state it.
- **Not read:** Unify.obl, Unify.cert.json.
