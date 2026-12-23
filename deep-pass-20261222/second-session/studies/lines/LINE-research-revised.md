# Line: research-revised

Cards R016 to R023: two folders of 20 December (decision report, audit, proof companion, register, library). I read Foundations.md, essay.txt and session.md in full, and the cited parts of the other files. Each status is the text's own. Report means Report.md (revised folder). Results means Results.md (integrated folder).

## The results in order

The order follows the report's own seven steps (Report lines 1586 to 1592).

1. **Comparison gives a form, under one supplied rule.** Under recursive XOR extension, a symmetric yes-or-no table M with zero diagonal, taken modulo ker M, carries a nondegenerate alternating form (a pairing in which nothing pairs with itself). Written. [ST-R017-004]
2. **Two moves keep every comparison.** In the family x↦x+f(x)a, keeping all target comparisons leaves the identity or the transvection (the turn: add a to x exactly when they pair to 1). Written (Report line 1587).
3. **The test, with minimality.** A record suffices exactly when every admitted later question is constant on its fibres (the cases sharing one record value). The worst opposite pair holds one bit on failure, zero on success. The least predictor is the table of all future answers. R13, D73. Lean-checked quotient, by its account. [ST-R020-001] The least fixed tag for undoing is ⌈log₂ largest fibre⌉; over branches, ⌈log₂ chromatic number⌉ of the union collision graph. CONV-11. [ST-R022-007]
4. **Later linear questions: an exact count.** Detector B(j,x) after up to h turns: M_h = 2^(dim L_h) records, L_h the span of the vertices within h steps of j. 2 → 4 → 16. F02. Lean replay reported. [ST-R016-003] A cover of least width d has exactly 2^d − 1 nonzero reports. F01, R03. [ST-R020-002]
5. **Guarded turns: the exact record at every length.** Merge neighbouring intervals while a cross pairing is nonzero. Keep the cuts and the inside forms. Invisible dimension Σ_{i+1<j} aᵢaⱼ. Seven slots: 1,771,437 states among 2,097,152 tables. D11, N21. Written; the endpoint induction awaits independent check. [ST-R017-001, ST-R016-006, ST-R021-011]
6. **Order ideals: differences, width and entropy are three numbers.** Differences of two ideals are the order-convex sets; all occur exactly when there is no three-chain. [ST-R021-005] H(J)=Σ 2^(−a_x), below two bits exactly for a chain; 2 − 2^(1−2^(d−1)) ≤ H ≤ d. [ST-R020-004, ST-R016-004] Seven states: 16 differences, affine width 4, fixed width 3, entropy 2.5 bits. [ST-R018-003] H(Y)=Σh₂(pᵢ)Iᵢ − DTC(X|Y), with equality exactly for subcube fibres; 10 of 65,536 tables. F04. Written; finite checks.
7. **The price in ANDs.** Saving s bits on two subspaces that meet at zero needs k ≥ ⌈(s+1)/2⌉ ANDs, and s ≤ k in one parallel layer. Equal levels b: least width b+1 costs exactly b−1. At b=5: four ANDs at six bits, two at seven, zero at ten. F08, R73. Written; witness and parity identity in Lean. [ST-R016-001, ST-R018-002, ST-R020-003]
8. **The price in reversible states.** Release on a graph, T≥1: D = min(χ,r)+2^(T+1)τᵣ. Triangle, T=20: 2,097,154 states with two symbols, 3 with three. N12. Written. [ST-R019-001, ST-R021-010, ST-R017-002] Quantum: the sum of block size times largest demanded multiplicity. N16. Written. [ST-R023-001] Bounded at all horizons exactly when every command acts by automorphism (N18, Results line 2338). A hidden reset: 32 classes, cost 30 F(h−1) + 16 F(h−2). [ST-R021-002]
9. **Return and delay.** First return factors against every partner exactly when the window is closed and idempotent; quantum: reducing and scalar. N22, N24. Written. [ST-R021-012, ST-R019-004] Anticommuting first at lag n forces M_(2ⁿ). D50. [ST-R023-005]
10. **Acquisition, and motion under a supplied law.** Learning a subspace: C(d,⌊d/2⌋) fixed chains; adaptive between ⌊d²/4⌋/log₂(d+1) and d+⌊d²/4⌋; at d=4, five against six. U2. Independent redraw: uniform on finite orbits; lim H = H(O)+Σ m_o log₂|o|. U1. Written; Lean on the full-support binary case. [ST-R016-005, ST-R018-001]
11. **The limit on computation.** P≠NP exactly when some NP language has opposite-label pairs on which every fixed fast test eventually agrees. P=NP exactly when a polynomial layer record never merges a live prefix with a dead one. Equivalences; the sequence is open. [ST-R020-007, ST-R018-004, ST-R016-007]
12. **Outside problems, same method.** B03a: exponent 1−c²/2 against min(½,1−c²/2); the Lean theorem takes PK and HLL as arguments. [ST-R023-006, ST-R019-006] N08: rank ⌈(1−e)dⁿ/kⁿ⌉. [ST-R023-007] BR01: d_cent = d_Pauli; a gap needs at least 8 equations and 10 variables. [ST-R022-001, ST-R022-002] MS153: 23/128. [ST-R022-003] CUT: 2^(g−1). [ST-R017-006]

## The formulations that lead

1. **The least record is the table of futures.** "With declared futures, the minimal deterministic predictor is the image of the table of all future responses. Every exact record maps uniquely onto those rows on its attained states." (Report line 1589). Joins thread 3.7 and 3.9 and adds uniqueness.
2. **The exponential is reuse.** "Each fixed word asks a linear question. The exponential is a cost of reuse." (Foundations.md line 27) [ST-R016-003] Gives the doubling of thread 3.9 its exact count.
3. **Keeping, and keeping reversibly, are two prices.** "A predictive quotient can merge states permanently. A reversible implementation with no disposal has to retain orthogonal predecessors under each common command." (Report line 1590). The thread names this and states no law.
4. **A smaller reply, a larger machine.** "At horizon T≥1 the minimum reversible dimension is min(χ,r)+2^(T+1)τᵣ." [ST-R023-002] "Supply the edge directly to the device at readout and the separation disappears." (essay.txt line 9). The price turns on who holds the side information.
5. **The turn's exact memory.** "The final cuts and the restrictions inside final blocks exactly determine every future response." [ST-R021-011] Joins thread 3.11 to 3.9.
6. **What one AND buys.** "minimum width b+1 costs exactly b−1 ANDs" [ST-R020-003]; "Two sequential ANDs can save three bits." (Foundations.md line 114). Exact form of the width trade in thread 3.10.
7. **One example, four counts.** "Every nonzero difference occurs. Any affine compression would lose one. Yet one OR is enough for an optimal three-bit code" [ST-R018-003]. Separates free width, any width and entropy.
8. **Rigidity without obligation.** "Identity and the transvection are the only possibilities. Both remain possible." (Report line 1587). "No mandatory action follows from a comparison." [ST-R017-005]
9. **The ledger of inputs.** "Binary extension, admissible changes and the law choosing an actual change are additional inputs." [ST-R023-003]
10. **No free exchange of costs.** "There is no theorem freely converting entropy to reversible storage, samples, gates or physical work." (Report line 625).

## Routes that failed

- The nine-mode entropy certificate: both corrections fail 240 of 283 lists. Withdrawn. The inequality stays open; eight modes still hold. [ST-R020-008, ST-R017-008, ST-R022-004]
- Conjecture 33 (Q ≤ R): at d=k=2, rate zero and capacity one. [ST-R019-007, ST-R021-013]
- Trivial on a subgroup, so it descends: refuted by the sign (−1)^(g₁h₂k₂) on F₂². N26. [ST-R021-014]
- Ising from the pairing alone: "Inverse braids can induce the same binary action." (N27, Results line 2446).
- Execution from a static table: the optional-trace countermodel. [ST-R019-002]
- Encoder bound to SAT bound: invalid without a cost-preserving reduction. [ST-R018-006] The claim that all HC₄ profiles were eliminated is superseded (studies.txt line 16); 9 to 14 stands. [ST-R018-007]
- Unrestricted dynamics: every positive C¹ path is realized, so nothing is predicted. ARC-006. [ST-R021-006]
- A compression step at distance three: a 1,337-qubit example (essay.txt line 19). P36: a simultaneous guarantee, withdrawn. [ST-R021-008]
- N16 fails for unsharp effects (Results line 2316).
- Priority lost: MS016 (Haug's Theorem 1, Library.md line 191); M16 and S14 (essay.txt line 38).

## The open step

- **Which moves.** Two: identity and the turn, in the family x↦x+f(x)a with all target pairs kept. Limit: "Testing only actor versus target gives no rigidity." (Report line 1587).
- **Who acts, and whether.** A static answer table "cannot determine who must act" (Proofs.txt line 2002). [ST-R019-002, ST-R017-005] D74: "Neither the comparison table nor the test of recovery specifies which allowed change actually occurs." (Results line 1222).
- **How a choice can be made.** A deterministic decision from the view alone exists when each view class has a common successful allowed action. "At multiple steps, each possible reply must admit a continuation." (Report line 1588). Limit: conditions for existence; no selection.
- **An obligation need not name its bearer.** Digest 175: "The survivor can depend on the move." (studies.txt line 6). Limit: one eleven-port example, admission supplied.
- **Given a law.** U1 fixes the long run. Limit: "Independent redrawing is essential." (Report line 293). Without a law, a full static table "can leave arbitrarily many future-distinguishable returns". [ST-R022-006]
- **Given the actions.** N21 fixes all that later guarded moves reveal. Limit: an admitted family, named positions, exact refusal.
- **Do two fields and a boundary force the exchange?** H09, open: "The bare predicates allow identity actions and a constant readout." [ST-R023-004]

## What stays open

- H09, and the enactment claim of F22. [ST-R019-002]
- The separating sequence for P against NP. [ST-R016-007]
- HC₄: 9 to 14 ANDs. [ST-R018-007] Levels 6 and 5 at seven bits: three or four gates (Foundations.md line 183).
- H13: at c=1/2 the optimum is "between 7/8 and 1" (essay.txt line 18). U2 keeps "a logarithmic gap" (session.md line 108).
- The nine-mode inequality. S2: 25/144 ≤ Q3PPT,2 < 3/16 (Proofs.txt line 5826).
- "The general boundary 2-category remains open." (Report line 1601).
- No external referee. The reversible, quantum and return laws "remain written mathematics". [ST-R016-008]

## Changes to the thread

Checked against the revised thread on disk.

1. **3.9, portfolio block: too weak.** It names reversible memory as the centre and states no law. Add: "The least record is the table of all future answers. Kept reversibly, the price is exact: min(χ,r)+2^(T+1)τᵣ on a graph, 2,097,154 states against 3; block size times multiplicity for sharp quantum tests; bounded exactly when every command is an automorphism." [ST-R019-001, ST-R023-001, ST-R017-002] Add the turn's own record, N21. [ST-R021-011]
2. **3.11, rest and the turn: too weak.** Its source is an undated context file. Cite the report of 20 December with its limit: "Testing only actor versus target gives no rigidity." (Report line 1587). Add: "Three inputs are supplied: binary extension, admissible changes, the law of actual change." [ST-R023-003] Add the optional-trace countermodel and H09. [ST-R019-002, ST-R023-004]
3. **Section 1 and 3.3: too strong.** Sums are listed as given by comparison alone. The report: "The mere existence of comparisons does not derive that rule." [ST-R017-004] One rule is possible; that comparison recurses at all is supplied. Add a sixth row to the table, and a gap in section 7.
4. **3.10: too weak.** Give the width trade its numbers: k ANDs save at most 2k−1 bits, and k in one layer; least width b+1 costs exactly b−1; 4, 2, 0 at b=5. Add the bar on any SAT inference, and HC₄ at 9 to 14. [ST-R016-001, ST-R020-003, ST-R018-006, ST-R018-007]
5. **3.8: silent.** Entropy is not width: 2.5 bits against 3 against 4; below two bits exactly for a chain. [ST-R018-003, ST-R020-004]
6. **3.6: silent.** Add N26, N27 and the class that "vanishes on all 18 proper subgroups" (Library.md line 19). [ST-R021-014]
7. **Bridge 5: too weak.** The price also turns on who holds the side information (essay.txt line 9).
8. **3.14: silent.** Add the corrections of 20 December: X01, Conjecture 33, lost priorities. [ST-R020-008, ST-R019-007]

## Joins to other families

- exchange-and-witnesses: its order-ideal result is P07 here. [ST-R021-005] Its OR and XOR pair meets digest 393: under idempotent joining, free single additions fix all future costs. [ST-R021-001] Its result that symmetry keeps a selector silent meets digest 175. Its seven and nine parents are RX14 and RX15 (essay.txt line 33). Its 256 table is digest 411 (studies.txt line 13).
- The v6 test theorem is R13 and D73 here, with "39 Lean theorems" (Report line 1589).
- The register's D6 amendment: D74 rests on it (Results line 1224). The A1–A2 derivation "proves a separate rigidity claim" (Proofs.txt line 1987).
- The thread's critical binary exponential: F01 carries that name here (Foundations.md line 29); F02 is the exponential of reuse.
- The proofs sit outside these folders, in obelisk-final-20261220 (Memory.md, Quantum.md, Return.md, Lifts.md).
- Outside inputs: PK, HLL, Mao–Sun–Zhang Problem 6.2, Atif–Pradhan–Winter Conjecture 33.
