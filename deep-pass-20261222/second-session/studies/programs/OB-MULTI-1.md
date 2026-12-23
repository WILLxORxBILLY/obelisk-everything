## 3-studies/computation/multi-cut-complexity/hc4-kernel-and-scaling
- **What the programs are:** One file, `HC4Nine.lean` (1,526 lines, 81 KB). No `.obl` program. It is Lean 4 over Mathlib. It builds on `SinkRankTwo` (the earlier sink-rank-two study), so it is not self-contained.
- **What is declared:** Circuits are `Dag n s` (n inputs, s AND gates), over GF(2). The target `hc4` is the XOR of six cycle monomials on 12 arc bits (masks 785, 2145, 674, 1290, 1108, 2188).
- **What is built:** Difference algebra (`diff`, `four`), a mod-8 "signed digit" calculus (`Res`, `carry`, `logDigits`), 55 `gf` identities, one big modulus-128 certificate (`walshCertificate`). Free XOR, paid AND only. No `.obl` words.
- **What is judged:** 123 theorems, 25 `#print axioms`. Main: `noEight` (no 8-AND circuit for hc4) [OB-MULTI-1-002]; `noSevenTwo` (no 7-AND circuit with two affine outputs and any decoder) [003]; `tooLarge`, the counting core [001].
- **In Lean:** Hypotheses of `noEight`: only that `D.e + D.base 0 (x, D.run x) = hc4 x` for all x. Counts: `sorry` 0, `axiom` 0, `native_decide` 0. Heavy use of `decide +kernel`. Lines 1-200 and 1487-1526 read; the rest is a stated list of 123 theorems (middle read only by statement headings).
- **What result of the study this carries:** `REPORT.md` says "Lean checks both exclusions" and states 9 ≤ J1 ≤ 15, J2 ≥ 8. The program states the same two exclusions. The upper bound 15 and the "open at nine gates" status are not in the Lean.
- **What the programs show that the report does not say:** The exclusions take no Walsh table as a premise (the report says so too). `walshCertificate` is checked as a polynomial identity mod 128 for all inputs t.
- **Not read:** Lines 201-1486, except headings and lines 786-844, 1220-1225, 1400-1416.

## 3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5
- **What the programs are:** 20 Lean files, no `.obl`. `HC5.lean` (260 lines) imports Mathlib only. The 19 under `s4-compose/` import `Obelisk` (or `Library` for `Digits`, `Seven`). Copies: `fifth-joint/Probe` = `deficient/Prior`; `fifth-joint/old` = `deficient/old` = `all-history/Probe`.
- **What is declared:** HC5 side: spectral premises as hypotheses (at most 10 products, cost bins 3-8, populations 35, 1, 27, 600, 7320, 8400). S4 side: 32-coordinate clause template as hex masks.
- **What is built:** Parity and rank tools on Nat bit-masks; 128 seven-gate circuits (`Library`); 32 pair/contraction rows (`Probe`).
- **What is judged:** `HC5.joined`, conditional, 11 theorems [004-006]. `Library`: 128 `ok` checks [009-010]. `Digits`: 2,461 words XOR to zero, so no linear test holds on all [011-013]. `Probe`: 113 theorems [014-016]. `Seven`: minimum 7 points [007-008]. `deficient`, `all-history`, `fifth-joint`: collisions and rank counts [017-039]. `force17`: [040-044]. `joint48`: `Minors` 322 masked pivots, `Duals` 124 packed XORs, `Rank` 13 inequalities, `Probe` [045-053].
- **In Lean:** All 20 files: `sorry` 0, `axiom` 0, `native_decide` 0.
- **What result of the study this carries:** `REPORT.md`: "The requested zero-hypothesis concrete Lean exclusions are incomplete." `HC5.lean` states only the conditional `joined`: the same, not more. `s4-compose/REPORT.md` (4,993 explicit 31-AND DAGs) and `joint48/REPORT48.md`: Lean covers their finite checks, not the general bounds.
- **What the programs show that the report does not say:** The HC5 file does not use the "quartic contraction rank 14". None of the files proves the modulus-16 HC4 obstruction; that is Python only.
- **Not read:** Middle of `Library`, `Digits`, `Duals` (hex data); `Minors` lines 17-699 (repeated pattern: 52 tables, 322 theorems).
