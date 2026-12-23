# Line: research-v7-and-chats

Cards R035 to R043: one part of the research repository of 20 December (portfolio chats, the later-versions synthesis, obelisk-target, v7 `OPEN.md` and `THEORY.md`, the catalogue of 84 studies, the week audits, Downloads). I opened the main file behind each leading statement. Each status is the study's own. Nothing was rebuilt. Short names: `R/` = `4-outside-problems/20261222-repo-obelisk-research-20261220/`; `F2`, `L2` = `R/sources/later-versions/GrandRead/Foundations2.md`, `Language2.md`; `TH` = `R/sources/local/Developer/obelisk-v7/THEORY.md`; `RED` = `R/conversation/Reductions.md`.

## The results in order

1. **The test, with its size.** A decoder exists exactly when each record fibre (the cases with one record value) has one answer. The least extra alphabet is max_v |q(r⁻¹(v))|. Later-versions. Written proof; `Foundations.lean`, 39 theorems, by the report's account. [ST-R036-009, ST-R036-004]
2. **Otherness gives the pairing, not the sign.** Shared probes force the report p_x+p_y; a mutual, self-silent comparison gives a pairing B (F2:17-19). A sign lift has squares Q with Q(x+y)=Q(x)+Q(y)+B(x,y). B leaves every linear shift of Q open; the quaternion and dihedral lifts share B. Written proof. [ST-R036-010] Reconstruction from otherness alone fails, with Lean countermodels. [ST-R041-007]
3. **Three roads to the sign, each with one supplied premise.**
   - Two dualities on a line, each swapping its own pair and fixing the other's: lifts Z and X, (XZ)² = −1. Kernel-checked by the study's account. [ST-R038-001]
   - One bit: UV+VU=2κI gives P(b|a)=(1+abκ)/2; one full bit is κ=0 (TH:71-77). n(n−1)/2+1 one-bit equalities make all ports anticommute. Kernel-checked by account; the step from entropy on faithful states is "argued, not one Lean theorem" (TH:1088-1089). [ST-R038-003, ST-R040-004]
   - Observation only: Exact ⟺ Doubles ∧ Return ∧ Live, for any deterministic reading of words in two letters; the 8-element quotient is uniquely Q8, the quaternion group (Python check). Static charge and otherness give neither Doubles nor Return (4-device family on {0,1}^4). Audit of saved Lean receipts. [ST-R043-001, ST-R043-002]
4. **The Ising line is selected.** On two-channel fusion lines κ=2/d²−1, round exactly at d²=2 (TH:88-91). For d=2cos(π/n) the two pairing mirrors generate a finite group only at n=3,4. Kernel-checked by account, with cited facts. [ST-R038-002]
5. **One form.** Pair, positivity, comparison with ω: D=ρ−hω, 4 det D=(1−h)²−x²−z²; the six locked predicates are its signature strata. C86 forces the chart; boosts and (d²,r²)/(r+d) show both its conditions are needed. Kernel-checked by account; tagged JOIN (known pieces joined), geometry classical. [ST-R040-001, ST-R040-005, ST-R040-003]
6. **The same pair, read as a sandwich; and transport.** A class on (Z/2)^n that every proper subgroup misses has degree at least 2^n−2 (under cited Quillen). Anomalies exist that no abelian subgroup sees. Around any triangle of cells transport is a quarter turn, H²=−1, whatever the ports. Kernel-checked by account. [ST-R039-001, ST-R040-007, ST-R040-008] For n=3 the forced Hadamard memory of step 8 is the toric code's braiding table (TH:1497-1498).
7. **Memory over later questions.** The exact count is 2^{dim L}, L the span of later probes (F2:33). Tests separate all futures iff replay holds after every history. [ST-R041-005] For the nine records no greatest common identification of histories exists. Catalogue entry, Lean names. [ST-R042-004]
8. **The sign changes the count.** Sharp X and Z retention keeps Y; carrier 2^(r+c). [ST-R036-014] Pauli memory D_T=2^(b−r); written, unreviewed (RED:832). Two damped anticommuting reflections share a three-state classical memory iff a⁻²+b⁻²≥4, else four; each word alone needs three iff ab≤1/√3; quantum dimension 2. [ST-R038-004, ST-R043-009] n+1 classical states hold n full-contrast dualities iff a Hadamard matrix (±1 entries, orthogonal rows) of order n+1 exists. [ST-R040-006] A classical record carries contrast of nuclear norm (sum of singular values) at most 1; written, not Lean. [ST-R043-010]
9. **Execution costs more than prediction.** With two predictive classes, injective execution needs (h+1,1) or (2^h,2^h) states. [ST-R036-013] Graph release: D_T(G,r)=min{χ(G),r}+2^{T+1}τ_r(G), with χ the chromatic number and τ_r the fewest vertices whose deletion leaves an r-colourable graph; triangle at T=20: 2,097,154 against 3. Optimization in Lean; dimension formula written. [ST-R035-001] Noisy parity, n≥3: least common information to generate C_W=Θ(t); best reversible execution rate R_*=Θ(t^{2/n}); rate of the information-optimal generator R_W=Θ(1); 1.859151 against 0.021676 bits at t=0.001. Written, unreviewed. [ST-R036-001, ST-R036-006]
10. **Width, entropy and paid steps are three quantities.** 2−2^{1−2^{d−1}} ≤ H ≤ d, both attained. Written. [ST-R035-005]
11. **Motion narrows to one bit that comparison cannot supply.** See "The open step".

## The formulations that lead

1. **The gap from otherness to the sign is exactly a linear form.** "The comparison determines this polarization. It leaves all linear shifts of $Q$ indistinguishable." [ST-R036-010] It states the thread's checks M1 and M3 as one identity and sizes gap 1: one bit per generator.
2. **Three observational equations are the least known repair.** "no condition assumes a group, inverse, sign register, or state count." [ST-R043-002] Doubles (A²~B²~(AB)²) picks the one sign table that treats all three alike (my reading). Joins the sign, the quaternion group and exact composition.
3. **One bit, the right angle and the round cone are one condition, with a count.** "That is $n(n-1)/2 + 1$ equalities, with no angle or cone among the premises." [ST-R040-004] The seed's second sector is needed: U=diag(1,−1,−1), V=X⊕(−1) gives UV+VU=diag(0,0,2). "So O3 is the operational form of choosing Ising." (TH:91). Joins bridges 1 and 2 to d²=2.
4. **A change that keeps every comparison is rest or the turn.** "The two possibilities are identity and the transvection $T_a$. Preservation of $B(a,x)$ alone constrains neither choice nor the function $f$." [ST-R036-012] The same from two tests: "F_q(x) = x + e(q)B(x,q)q with one free bit e(q) per controller". [ST-R042-001] It turns the open step from a missing law into one missing bit per actor.
5. **The table cannot say whether anything happens.** "both the empty relation and E = {B=1} are allowed on the same form, so no readout of B alone decides whether any E holds". [ST-R041-004] A nonempty allowed relation equals {B=1}: all or nothing.
6. **One formula for memory, free part and sign together.** "Duplicate any probe without increasing the span and the requirement is unchanged. Add an independent pulled-back probe and it doubles." (F2:33) "Every independent anticommuting pair reduces the required exponent by one" (RED:842). Joins the critical binary exponential to the sign. Second half written, unreviewed.
7. **Prediction does not fix the carrier.** "Both systems always have two predictive classes." [ST-R036-013] "the representation that minimizes the information needed to generate a phenomenon can be arbitrarily worse" [ST-R036-001]. Adds a level the thread lacks.
8. **Memory of each word does not compose.** "wordwise cost \= 3, yet reusable classical memory \= 4 (versus d\_Q \= 2)" [ST-R043-009]. The sign has an exact classical price.
9. **Unsigned data cannot stand in for the sign.** "No framework built from non-negative or order data yields indivisible memory, a time orientation or the `Q₈` class." [ST-R039-007]

## Routes that failed

- Symmetry as a source of motion: a rule commuting with every turn "always outputs a vector in the span of its inputs". [ST-R041-001]
- A fusion rule forcing memory: each use can run on a fresh resource. [ST-R039-006]
- The agreement law from static primitives: countermodel u against (169u+20u³)/189. [ST-R043-003]
- The boundary as a Lagrangian subgroup: false under the chosen labelling. [ST-R038-007]
- The averaged-faces lemma: false at n=3, rings (1,a,b); numerical to 300 digits, no exact certificate. [ST-R038-006, ST-R043-015]
- Candidate invariant kappa: kappa=5 qubits, D=16 (card R041). Rank-2 cross cap 8: cross = 12 (card R043).
- Nine-mode entropy certificate: fails on 240 of 283 lists. [ST-R035-007]
- Distance-three compression: 1,337 qubits, kernel 3 to 24. [ST-R036-008]
- Outside: Atif-Pradhan-Winter Conjecture 33 is false, as audited. [ST-R036-007, ST-R035-002]
- Corrected: J17 count 3^18·2^55, not 2^53; B03a is k=Θ(√log n); two auxiliary Lean mask lemmas false; several priority claims met prior art (card R035).

## The open step

- **What can happen.** Rest or T_a. [ST-R036-012] Limit: comparison, binary aggregation and full preservation are supplied; "An idle policy remains possible even in a system where $T_a$ is permitted" (F2:19).
- **Whether it happens.** All or nothing, undecided by the table. [ST-R041-004] Limit: the entry shows no "physical or operational notion of occurrence".
- **What results once it happens.** One witnessed third answer forces G(x,y)=x+y on every positive pair, a 3-cycle. [ST-R041-002] Limit: the witness is supplied.
- **Who acts.** Seven participants are necessary and sufficient for endless fresh handoffs; "an exact global symmetry cannot be broken". [ST-R043-005] Two symmetric offers leave "no equivariant deterministic selector" (L2:23). Limit: graph, predicate and occurrence are supplied; necessity is exhaustive only through n≤7.
- **How a choice is made.** Backward recursion picks an action "conditional on a duty to finish" (L2:23). Limit: [ST-R036-015].
- **Time.** "No law of time is chosen by the invariants". [ST-R039-005] Two-cell flows to J⊗J are allowed, not forced. [ST-R038-008]
- **My reading.** Results 7 to 9 hold for every way the step resolves: they price memory against a controller who may invoke any command (RED:252, 961). That is why they are exact while the step is open.

## What stays open

- "Whether an unresolved instantiated question obligates enactment remains open." [ST-R036-015]
- "a law inside the derivation that makes those two-cell flows happen". [ST-R038-008]
- The owner's choices: contact, weights, orientation, law of time, continuation past A. [ST-R039-004]
- `SheetsDisjoint` for general n (proved n=2..12). [ST-R038-005, ST-R043-016] The rank staircase. [ST-R037-007]
- The von Neumann form of the one-bit theorem (TH:1089). The 2-category (card R040).
- P≠NP: "proving the existence of the required escaping sequence". [ST-R035-008]
- Reductions: no complete Lean formalization, no outside review. [ST-R036-006]

## Changes to the thread

1. **§3.11, §7 gap 7: too weak.** New wording: "Comparison narrows the next step to one bit per actor and cannot supply it. A comparison-keeping change is rest or the turn. Whether any interaction occurs is all or nothing and the table does not decide. One witnessed change fixes the rule. Who acts needs supplied asymmetry; a choice follows only from a supplied duty." [ST-R036-012, ST-R042-001, ST-R041-004, ST-R041-002, ST-R043-005, ST-R036-015]
2. **§3.3, §7 gap 1: silent on the repairs.** Add: "The gap is a linear shift of Q. Known repairs: Doubles, Return and Live; two dualities on a line; one bit. Unsigned data cannot replace the sign." Add the three conditions to the table of rival starts. [ST-R036-010, ST-R043-001, ST-R038-001, ST-R040-004, ST-R039-007]
3. **§3.9, §1 table: "and nothing more" holds for prediction only.** Add a level, Execution: "what prediction needs / what reversible carrying adds". Add: minimal identification need not be unique; sharp tests keep the generated algebra. [ST-R036-013, ST-R035-001, ST-R042-004, ST-R036-014, ST-R038-004]
4. **§1 bridges 1 and 2, §3.4: add the count and the limit.** n(n−1)/2+1 equalities; the diag(1,−1,−1) control; Ising selection; the faithful-state step is argued. [ST-R040-004, ST-R038-002]
5. **§3.10: add** the entropy bound and the same-formula form of the P against NP target. [ST-R035-005, ST-R035-008]
6. **§3.6: add** the Lagrangian negative and the degree bound 2^n−2 (cited Quillen). [ST-R038-007, ST-R039-001]
7. **§3.15: add** the exact gravity form, decoder iff H=kT+c(e)g, and that the invariants choose no law of time. [ST-R042-007, ST-R039-005]
8. **§8: add** the replay count, 2,184 of 2,244 Lean files (97.3%), summaries "a guide to the files, not a check of them"; the audits ran no Lean build. [ST-R041-008, ST-R043-008]

## Joins to other families

- The catalogue (R041, R042) indexes studies whose own cards sit in the otherness, forcing, memory, change-question, gravity and complexity families. It adds only the replay status.
- `Foundations2.md` is the same text the thread cites as [L03-the-start-033] from the background folder.
- v7 `THEORY.md` and `OPEN.md` rest on `core/Obelisk/Primitives.lean` and the v6 modules behind the thread's T-v6 ids.
- Result 2 meets exchange-and-witnesses: its conserved crossing record also carries a quadratic refinement Q of B.
- Results 7 to 9 settle, for the portfolio's 64 programs, what joins them: one predictive quotient, then separate resource laws (RED:946-1035).
- The P against NP target [ST-R035-008] belongs with the force-and-complexity material of thread §3.10; it adds no bound.
- B03a depends on outside inputs PK and HLL. [ST-R035-004]
