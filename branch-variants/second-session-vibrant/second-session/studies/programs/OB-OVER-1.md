## 3-studies/exchange-and-witnesses/frontier-01a290db
- **What the programs are:** one Lean file, proof/Probe.lean. No `.obl`.
- **Declared / built:** port brackets, two-cell matrices, five-bit crossing moves, two-bit sector labels.
- **Judged:** nothing in `.obl`.
- **In Lean:** 19 theorems; 0 sorry, axiom, native_decide; imports Obelisk. Two cross-port identities over any commutative ring. A tensor factorization of the hidden crossing, and it is not a combination of identity and cup-cap over Int. A flipped delivery is recoverable iff the target ignores the flip. Block exchange, commutation, braid. Exterior-count arithmetic (mirror assumes k+t <= n). Raw collision, two decoders, cycle mod 4, double step, injective increment. [001-003]
- **Report:** Report.md: "Both rules that let the record affect the choice generate an order-four cycle, up to reversal." Lean has less: only the rule g = first bit. The 16-rule classification (four reversible), the two-letter necessity and the general exterior-count argument are prose. Evidence.md says the same of the last.
- **Not read:** other reports beyond Report, Cycle, Evidence; the cited native/ files are not in this folder.

## 3-studies/exchange-and-witnesses/overlap-order-01a2915b
- **What the programs are:** 16 `.obl`, 8 Lean. Executable `model` form. Study.obl repeats eight (Encoding, Braid, Cost, Atlas, Shared, Sweep, Roots, Masks); Study.lean certifies it.
- **Declared:** 9, 27, 24 (tables), 96 (table, root), 8 and 16 cases; Pair and Monitor use a 4-port table.
- **Built:** Pair (198 turns, no change), Autonomous, Encoding, Braid, Cost, Sweep compute laws with `other`, `change`, `turn`. Cost uses 3 paid steps.
- **Judged (prove+refute):** Atlas 15, Autonomous 9, Braid 2, Cost 18, Encoding 10, Incidence 4, LocalCut 4, Masks 6, Monitor 9, Pair 9, Roots 6, Shared 9, Sweep 8, Study 74, Core 31, Cubic 6. One mixed write order works or both, by law; table 13 neither; a middle comparison separates tables 13 and 21. [010, 012, 014, 016-025, 027-031, 033-036]
- **In Lean:** no sorry, axiom, native_decide. Probe (10): shared incidence for all 27 depth choices; table-13 root W with shared reversal yet neither write order; a general braid obstruction lemma; recovery and root lemmas. Readout (6): both cuts lossless iff a=0s and b starts with 0; two role-swapped end tests certify two laws. Machine (3): 0*1* decided in 2(n+1) steps, in P. Pair (305) recomputes profiles. Study (75), Autonomous (9), LocalCut (4), Incidence (5) certify verdicts. Imports: Obelisk or ForceDictionary/StandardComplexity. [004-009, 011, 013, 015, 032]
- **Report:** Proof.md: "Table 13 requires an extra bit for either fixed order. Table 21 permits both." Programs agree.
- **Programs say less than the report:**
  - Shared.obl's three reversal-error columns are typed zeros [029], so "checks the two directions" is not computed there.
  - Atlas and Roots columns are typed in; `reciprocal` is all ones.
  - Study, Autonomous and LocalCut certificates prove verdicts on literal columns, not the expressions [032]. So do two raw-order facts in Pair.lean [026].
  - No program enumerates the braid failure over 24 charts. Atlas only refutes `covers(lbraid,rbraid)`; its columns do differ everywhere.
  - Three-gate minimality, the 762 masks and the chain formula are prose.
- **Not read:** Endpoint, History, Loops, Partners, Refusals, Restoration `.obl` (not listed; openings seen for three).
