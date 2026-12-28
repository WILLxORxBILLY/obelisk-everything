# LINE research-frontier

Scope. Ten cards, R024 to R033: three audits of other studies, with papers in work. No card file R034 exists (B03a report, inputs, paper packages). I read `b03a-frontier-20261220/Report.md` myself and cite it by line. Files are under `4-outside-problems/20261222-repo-obelisk-research-20261220/`; "first audit" is `frontier-audit-20261220/Audit.md`, "second pass" is `frontier-second-pass-20261220/Audit.md`. Each status is the audit's own. Nothing was rebuilt.

## The results in order

1. **What cut records lose (CUT).** On a graph with odd girth g (length of its shortest odd cycle), two different row sets with the same histogram on every cut differ by at least 2^(g−1) rows each way. Equality holds only for a parity switch on a shortest odd cycle. On K_11 all 165 triangle parities stay free at multiplicity 1320. Status: written proofs. [ST-R031-004, ST-R033-004]
2. **State is future equivalence; when it runs reversibly (D09).** F: same answers under all suffixes. E: the least equivalence preserved and reflected by each action. A permutation or unitary implementation exists exactly when E⊆F; minimum size |X/F|. Status: written proof. The audit credits the quotient to Myhill–Nerode and the bounded-error case to Brodsky–Pippenger (second pass, line 2437). [ST-R025-003, ST-R032-003]
3. **Two priced cases of step 2.** D08: under pure turns and transitivity every nonconstant bit needs exactly 2^d−1 states (first audit, line 1572). D10: the least closed reversible carrier through depth T is 1+T+⌈T/2⌉, 85 at T=56; written, checked for horizons 1 to 60 (`notes/Emergence.md` lines 25–31).
4. **The guarded crossing (D11).** An adjacent pair (x,y) becomes (x+y,x) only when B(x,y)=1. Only the reply bit is seen. First form: the class of a table s is s+W(s)^⊥; 2^((n−2)(n−3)/2) tables share one opening trace and all differ later; the full record is n(n−1)/2 bits; rank r gives Ω(nr). Lean covers local identities only. [ST-R025-001, ST-R025-002, ST-R032-001] All-length form: merge adjacent intervals whose cross pairing is nonzero; the state is the final cuts and the form inside each interval. Seven slots: 1,771,437 states among 2,097,152 tables. Status: written; the endpoint induction "is the independent referee check to commission" (`notes/Guard.md` line 7). [ST-R031-003, ST-R033-006]
5. **A derivable question can still pay (D63–64).** Each answer passes a channel with error p. Two bits: adding x⊕y never helps. Three bits: a tie through five questions; at six the risk falls by exactly p(1−2p)(1−p)^4. [ST-R024-006, ST-R032-005]
6. **The price of AND.** By the classical half-rank theorem, K closed four-letter blocks cost exactly 3K with cover size 2^(3K); J_total(L)=L−1[L≡1 mod 3]. Derived in the audit. [ST-R024-003] General bound: J1(f) ≥ n − min v2(W_f(t)), where v2 counts factors of 2 in a Walsh coefficient. Four-vertex cycle parity: 9 ≤ J1 ≤ 15. Five vertices: J1 ≥ 16, by exhaustive computation done twice. Width curve J_w(F_m)=2m−⌊2(w−1)/3⌋. [ST-R027-006, ST-R027-007, ST-R027-008]
7. **Where AND starts (holonomy-cut).** A single-wire Q8 program has degree at most 2, so it computes no AND of three bits. A5 computes every formula. One defect is unsatisfiable on every sphere of the family, satisfiable with one face removed, and invisible to linear, integer and modular relaxations. Status: Lean for named declarations by its account; "computations, not kernel theorems" for the staircase. [ST-R028-001, ST-R028-002, ST-R028-003]
8. **Binary x sign as a carrier (M01).** For parity equations solved by operators, the least dimension with central commutators equals the least signed-Pauli dimension, 2^(r/2). General operators can be smaller: F (27 variables, 19 equations) has 4 against 8; H (24, 18) has 4 against none finite; a family has 64^k against 128^k. With at most seven equations there is no gap and the bound is 256, attained at 22 variables. Status: written plus certificates, each re-run by a second program. [ST-R025-008, ST-R026-002, ST-R026-003, ST-R027-001, ST-R027-002, ST-R027-003]
9. **The twist on Q8 x C2 (C76).** A 4-cocycle pairs to −3/2 with a closed 44-term chain, so it is nontrivial. It is a coboundary on all 18 proper subgroups. [ST-R027-004]
10. **Restricted against unrestricted.** Stabilizer ceiling 13148/78125 against 16/25. W_2 ≥ 1/√29 while G_2 ≤ (3/r)^(1/4). Every optimal two-copy reference is entangled for 0<α<1/2. [ST-R028-007, ST-R024-005, ST-R028-008, ST-R030-006]
11. **S1.** For the channel that keeps d and discards k: r(n,e)=⌈(1−e)d^n/k^n⌉. At d=k=2, R=0 and Q=1. Side law R(N⊗F)=[R(N)−log2 m]+. Critical-scale rate [log2 d−H_k(q_e)]+. Written. [ST-R033-005, ST-R030-001, ST-R030-002]
12. **B03a.** Codes where qubit permutations do every logical CNOT. Distance exponent 2/3−ε at weight nine [ST-R031-002], then 1−η at weight eight [ST-R029-001], then 1−c²/2 when k/√log2 n→c, against min(1/2, 1−c²/2) for ordinary hypergraph products (`Report.md` lines 19–29). The Lean theorem takes two published theorems as hypotheses (`Report.md` line 43). B03b: exact minimum length [ST-R031-005].
13. **Exact optima that stand alone.** Noisy-parity alphabet 1, 1+2^(n−1), 2^(n−1) [ST-R029-004]; six-mode purity 23/128 [ST-R030-005]; Δ/D_α→∞ [ST-R024-002]; quadric line count kT_1−k(k−1) [ST-R028-004]; Clifford constants 3^(−1/4), 2^(−1/4) [ST-R027-005].

## The formulations that lead

1. **D09.** "Finite permutation or finite-dimensional unitary implementation is feasible iff $E\subseteq F$" [ST-R032-003]. One inclusion joins state (what later questions need) to execution (what can be run without loss). It replaces separate criteria in D08.
2. **D11, all lengths.** "Two preparations agree on every response word exactly when these records are equal." [ST-R033-006]. It replaces the six-slot census and the block conjecture of the first audit [ST-R025-002]. It is the turn rule of the thread with only permission observed.
3. **CUT.** "Equality holds exactly for a parity switch on the cube of a shortest odd cycle" [ST-R033-004]. An exact least collision for a whole class of records.
4. **M01.** "$d_{\mathrm{cent}}=d_{\mathrm{Pauli}}$" for every binary system [ST-R026-002]. Central sign means Pauli; the gap is exactly the non-central solutions.
5. **Holonomy-cut.** "it computes neither $\AND_3$ nor $\AND_5$" [ST-R028-001]. Three levels, not two: abelian, nilpotent, perfect.
6. **Walsh valuation.** The bound J1(f) ≥ n − min v2(W_f(t)) (card R027, `part-theory.tex`); its use: "No XOR-AND circuit in normal form with $8$ AND gates computes $\HC_4$" [ST-R027-006]. One arithmetic invariant prices paid steps.
7. **S1.** "At $d=k=2$ one qubit is transmitted perfectly and $R=0$." [ST-R024-001]. One rank count refutes a printed conjecture.
8. **D63–64.** "They tie through five. At six the larger menu reduces minimax risk by exactly p(1−2p)(1−p)⁴." [ST-R024-006]. Free to build is not the same as worthless to ask.

## Routes that failed

- M16: "The identically prepared pure-state classification is already" Haug's Theorem 1 [ST-R024-007, ST-R025-006].
- Nine-mode entropy certificate: "invalidates **240 out of 283**"; the inequality stays open [ST-R033-007].
- Wider no-stationary-branch claim: refuted by an explicit curve with [X,K(X)]=0 [ST-R033-008].
- Two Lean helper lemmas are false as stated: masks 368 and 804 stated, 337 and 773 checked [ST-R029-006].
- B03a exponent 2/3−ε: superseded inside the unit [ST-R029-001].
- MS149 existence and two Observatory counts were already public (Kornstein; Gheorghiciuc; Špitalský: `notes/Emergence.md` lines 9–11). M10, M15 lift, D18 existence: known.
- D11 block compression was "a separate conjecture" [ST-R025-002]; the interval theorem overtakes it.
- Literal rank-24 claim for every projection in Cl_18: counterexample p=3/64 (card R032).

## The open step

- **Stated limit.** "A transition is forced only when the added admission, selection or preservation conditions exclude the alternatives." [ST-R031-006, ST-R032-002]. The audit orders three separate lines: the predictive quotient, the measurement menu, the assumption that forces action.
- **Which interaction is admitted (D11).** The pairing decides: a crossing runs exactly when B(x,y)=1. Limit: positions, the move and the request word are supplied; the result says what must be kept to predict permission, not which request comes [ST-R031-003].
- **Who acts (D15).** In a 235-vertex graph the rule executes only when the eligible menu has one member; two preparations run disjoint cycles of period 48 with singleton menus at all 96 steps (second pass, line 2457). Limit: "inherit the global unique-menu decision and a programmed starting graph. No spontaneous controller formation" [ST-R032-004].
- **How a choice is made.** Nothing here derives it. The first audit proposes, as future work, to define "which continuations are legal, what must be forecast, and whether a failed request is observed" (first audit, line 2090).

## What stays open

- D11: the referee check of the endpoint induction; Lean beyond local identities.
- Whether nine AND gates suffice for HC_4; any bound above the number of inputs.
- The quadric bound for k above q/4 [ST-R028-005].
- The PPT-constrained optimum (25/144 ≤ value < 3/16) [ST-R024-004]; the fibre-minimized coherent-information conjecture.
- Constant-one and nine-mode entropy inequalities [ST-R033-008].
- B03a: linear distance; the optimal unrestricted tradeoff (7/8 ≤ β ≤ 1 at c=1/2, `Report.md` line 31).
- Binary-system bounds 10≤V_min≤24, 8≤E_min≤18 [card R026].
- "No fresh Lean build or replay" for any audit label [ST-R024-008].

## Changes to the thread

1. **Section 3.11, add after "How far the answers go".** "Two exact cases exist. With the turn guarded by the pairing and only permission seen, the state is the merged intervals and the form inside each (1,771,437 of 2,097,152 at seven slots). One actor per step is obtained in a 235-vertex graph, period 48, only under a global one-choice rule and a programmed start." [ST-R033-006, ST-R032-004, ST-R031-006]
2. **Section 3.10, too weak.** It says only that no bound above linear exists. Add: "Exact prices are known in closed families: 3K for K closed blocks against a cover of 2^(3K); J1 ≥ n − min v2 of the Walsh coefficients; 9 and 16 for four and five vertices. The sign in one wire stops at degree two: Q8 gives no AND of three bits; reuse or a perfect group is needed." [ST-R024-003, ST-R027-006, ST-R027-007, ST-R028-001]
3. **Sections 1 and 3.3, "the smallest start that holds the whole structure".** Add the limit: "For parity equations, central sign equals signed Pauli; operators outside it can be smaller (4 against 8; 64^k against 128^k), never with seven or fewer equations." [ST-R026-002, ST-R026-003, ST-R027-001]
4. **Section 3.9.** State the quotient as classical (Myhill–Nerode). Add D09 (E⊆F, |X/F|), D08 (2^d−1), D10 (1+T+⌈T/2⌉). [ST-R032-003]
5. **Section 3.6, "a twist that no commuting probe sees".** Add: pairing −3/2 on a 44-term chain; coboundary on all 18 proper subgroups. [ST-R027-004]
6. **Section 3.7, "least collision".** Add CUT as an exact case (2^(g−1)), and D63–64 as the limit of "free". [ST-R033-004, ST-R024-006]
7. **Sections 3.14 and 8, silent on the audits.** Add the removed claims (M16, nine-mode, two false lemmas, MS149) and the two strongest outside outcomes (S1, B03a). [ST-R024-007, ST-R033-007, ST-R029-006, ST-R033-005, ST-R029-001]

## Joins to other families

- D11 rests on `obl-settlement-20261220` (contacts/Theorem, EndpointSpan, AdjacentQuotient) and `forced-29078`.
- D09 and D08 rest on `Grand-Synthesis-01a28995`; D15 on `fourth-moment-all-n/endogenous-enactment`; D10 on `native-formation-3e80`; D63–64 on `minimum-recovery/adaptive`; CUT on the cut-recovery and Observatory studies.
- The open-step sentence is relayed from the settlement foundations study.
- Settled elsewhere: the Observatory triangular count and the seed study's 3·2^(n−1) horizon are published results; paper-07 (M16) in the local paper packages is superseded.
- B03a continues the phantom-code project and `b03a-frontier-20261220`.
