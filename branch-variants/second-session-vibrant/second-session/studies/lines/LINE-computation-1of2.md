# LINE computation-1of2

Cards B002 to B006, 16 studies. Paths are under `3-studies/computation/`. I opened the main file of every study quoted in section 2. Each status is the study's own.

## The results in order

1. **The test as a calculus.** A question is a function on the admissible cases. For a finite set S of questions three things are equal: b has a finite formula from S; b lies in the double complement of S (it agrees on every pair that S cannot tell apart); equal records never give different answers [ST-B002-002]. It gives no efficient search. An infinite S needs finite support; a stream with one possible spike shows it (`force-complexity-01a288cc/README.md`:43). Status: Lean files cited by the study; no proof was rerun [ST-B002-005].
2. **One witness, four definitions.** The pair with R(x)=R(y) and b(x)≠b(y) is the failure of recovery, of an essential reading and of derivability, and it is one open bit of entropy. On a fair opposite pair, H(reading)+H(target | reading)=1 (`pnp-resume-01a29159/orthogonality/README.md`:18-29). Status: a reading across Lean declarations; no rebuild.
3. **The price is the budget at which the bit closes.** J_w(f) is the least count of paid steps in an encoder of at most w bits from which f can be read. At budget s the best worst-pair uncertainty is one bit exactly when s < J_w(f). J₁ is the AND count; J_n is 0 (`force-complexity-01a288cc/README.md`:72). Status: Lean, by the studies' account.
4. **A decision, a record and a list have different prices.** The 18-bit broadcast: 1 AND for the decision, 18 bits of record, 152 ANDs for all outputs (`multi-cut-complexity/full-chain/REPORT.md`:3). Disjoint cubics: J₁=J₂=2m, J₃=2m−1 (`pnp-resume-01a29159/context/README.md`:70). A whole continuation record costs 3ⁿ−n−1 crossings; one supplied continuation can stay linear [ST-B003-003]. Status: written proofs with finite checks; 3ⁿ−n−1 was not reverified.
5. **P against NP, exact.** The annihilator of a class is the set of pair sequences that each of its tests eventually cannot split. P = NP ⇔ equal annihilators ⇔ some stage m has E_m = 0. P ≠ NP ⇔ every E_m = 1 ⇔ one sequence of opposite SAT pairs eventually fools each fixed polynomial test [ST-B003-002, ST-B002-003]. Status: Lean equivalence by the studies' account. Neither side is established [ST-B003-001].
6. **The correction.** The circuit version of 14 December is valid and vacuous. A fresh circuit at each length gives uncountably many zero-gate predicates, so its premise is impossible [ST-B002-004]. The uniform argument and the finite price theorem survive. The circuit route needs one NP language whose slices have J₁ above every polynomial [ST-B003-014].
7. **The uniform search criterion.** SAT has a polynomial-time decider exactly when one polynomial-time record rule keeps polynomially many values per layer and never merges a live prefix with a dead one. Overflow forces H(record) ≥ 1 + ½ log₂ B; a mixed class forces H(viability | record) ≥ 1/B (`force-complexity-01a288cc/README.md`:88-90). Status: written; no rule is built.
8. **The one sound additive charge.** C(g(y) ⊕ x₁⋯xₜ) = C(g) + t − 1, with C the least AND count [ST-B005-001]. Explicit families reach C ≥ n + Ω(√log n), and 5n/4 − O(log n) with an outside disperser bound. No ω(n) [ST-B005-003]. Status: written proof, Python checks, no Lean [ST-B005-002].
9. **HC₄** (parity of directed Hamiltonian cycles on four vertices, 12 inputs). 9 ≤ J₁ ≤ 14 and J₂ ≥ 8, both ends in Lean by the audit's account (`pnp-resume-01a29159/context/README.md`:32-33). At nine gates Lean excludes kernel dimension 3 or more [ST-B003-011].
10. **Conditional HC₄ bounds.** With the eight shared products free: six more, so at least 14 with the common prefix and 15 with all nine [ST-B002-021]. With every function of the six pair differences r free: at least six ANDs; five products spent on r cost at least eleven [ST-B004-006, ST-B004-009]. Status: written proofs with finite checks; Lean covers one step, with the HC₄ values as hypotheses [ST-B002-024].
11. **What fixes H exactly.** W_f is the Walsh spectrum: the signed sums of f against each parity. f = H ⇔ the cubic data match on every translate of 18 six-sets, and W_f agrees with W_H modulo 128 at 157 frequencies [ST-B004-025]. At modulus 64 exactly 64 affine shifts pass [ST-B004-028]. No gate bound follows [ST-B004-026]. Status: written proof, not in Lean [ST-B004-030].
12. **The price of the 64 shifts, in readings.** Two per decision; six jointly; at most ten decisions keep cost two in a joint six [ST-B004-014, ST-B004-015, ST-B004-016]. Target unknown at reading time: 14, and 13 cannot [ST-B003-015]. Kept under turns: 18 slots is the least closed set; two states equal on Q split after a turn, so Q needs 64 classes [ST-B004-018, ST-B004-022]. Status: finite checks.
13. **S₄ template (32 inputs).** Odd parity forces 31 ANDs [ST-B006-002]. 151 of 199 first-three-gate patterns are excluded, 48 open [ST-B006-001]. Status: finite checks on supplied reductions [ST-B006-003].
14. **Records in the signed model.** Carry: the least outside dimension is 2 for XOR, 2ⁿ for cyclic addition used once, 2ᵏ with k single uses, 1 with two uses; only the last parity is readable in every one-use realization [ST-B002-016, ST-B002-017]. Recovery: six ordered readings need exactly four more [ST-B002-006, ST-B002-007]. A fixed panel on N endpoints needs N(N−3)/2 splits: 2, 9, 20, 35, 54. After k replies the complete and necessary linear record is every even string with min(|S|, N−|S|) ≤ 2k (`bsd-reading-01a2913b/Report.md`:82, 118-120). Future prices: the free triples form a canonical record [ST-B003-006]. Status: written proofs, partial Lean, finite checks [ST-B002-020].
15. **Two outside problems.** Each gets an exact equivalent that restates it; neither is resolved [ST-B002-011, ST-B002-013, ST-B002-015].

## The formulations that lead

1. **Derivable = double complement = no collision.** "S ⊢ b  ⇔  b ∈ S⊥⊥  ⇔  ∀ x y, answers(S,x) = answers(S,y) → b(x) = b(y)." [ST-B002-002]. It joins the thread's test and closure (3.7), for finite S.
2. **One witness under four names.** "The same witness survives through four definitions" (`pnp-resume-01a29159/orthogonality/README.md`:20). It joins recovery, derivability and entropy.
3. **Cost is a threshold of the same bit.** "the best worst-pair uncertainty is one bit exactly when s < J_w(f)" (`force-complexity-01a288cc/README.md`:72). It joins entropy (3.8) to price (3.10).
4. **P against NP as one bit at every stage.** "It proves P = NP iff their annihilators coincide. For a supplied NP-complete language and exhausting P panels it also proves equality iff some stage has E = 0." [ST-B003-002]. It replaces a judgment in thread 3.10.
5. **Three prices.** "One Boolean answer, a reusable record and a list of answers have different costs." (`multi-cut-complexity/full-chain/REPORT.md`:3). It ends billing a decision for a record.
6. **The additive charge.** "In the unrestricted single-output XOR–AND model, a conjunction on fresh variables costs exactly its own number of ANDs even when XORed with an arbitrary function." [ST-B005-001]. It replaces the cut-sum charges.
7. **An exact test for one function.** "For any Boolean f on twelve bits, f=H exactly when both tests pass." [ST-B004-025].
8. **The composition law sets the hidden cost.** "The minimum size of the degrees of freedom outside the record depends sharply on that composition law." [ST-B002-016]. Cyclic addition is XOR plus the one term ue (`selection-01a2913b/Report.md`:37). My reading: that term is the thread's AND gap between OR and XOR, priced at 2ⁿ against 2.
9. **A choice that reveals itself.** "The distinction that the controller requires beyond its visible present becomes recoverable through its visible evolution." (`pnp-resume-01a29159/orthogonality/01a288cc.md`:58). It joins the open step to the test.

## Routes that failed

- **Nonuniform exhaustion.** Vacuous (step 6) [ST-B002-004].
- **Sums of cut ranks, purities, face charges, degree plus rank.** One AND scores 7 at n=18; a reused wire gives 3 against 2. Fixed nonnegative cut prices cap at 4n/3 (`multi-cut-complexity/REPORT.md`:75-87). Free XOR hashing gives full rank across all cuts [ST-B003-010].
- **The Cycle 18 closure.** A correct list computation, tied to no circuit [ST-B003-004].
- **The Cycle 14 degree inference.** An indicator witness has fourth difference −2 (`pnp-resume-01a29159/context/README.md`:55-64).
- **Counting dimensions for HC₄.** An eight-product decoy passes every coordinate rank test and differs on 1,936 outputs [ST-B004-008].
- **Cubic rank tests.** A nine-AND circuit matches all 1,280 cubic entries and 651 ranks and differs on 1,948 inputs [ST-B004-003].
- **Walsh data modulo 64.** Adding the parity of mask 9 changes 2,048 decisions unseen [ST-B004-028].
- **Low-order records for S₄.** 4,993 explicit 31-AND circuits match them [ST-B006-004]; one rank-six step was withdrawn [ST-B006-005].
- **A smaller record.** On eight endpoints H=Q₁Q₃ is invisible to every one-reply sign [ST-B002-009].

## The open step

No study here derives who acts or that anything occurs.

- **A choice made from a hidden distinction exposes it.** For every stationary controller that completes the stated eight-state tour, the state is recoverable from the visible history exactly when the chosen encounter is not recoverable from the visible present (`pnp-resume-01a29159/orthogonality/01a288cc.md`:45-58). Status: a theorem with a linked Lean file, by the text's account. Limit: a supplied encoding; the zero-AND count covers decoding only [ST-B003-005].
- **A derived participant changes the permitted menu.** I = A + Δ adds no dimension [ST-B004-031]. Menus differ in 48 of 72 comparisons [ST-B004-034]; the least repair is one probe, membership of I (`hc4-thread-crosswalk/README.md`:23). Limit: the roster is supplied; no spontaneous enlistment, no timing rule [ST-B004-035, ST-B004-036].
- **What must be kept once the turn is given.** 18 slots. "The 18-slot HC₄ implementation accepts externally chosen basis turns. Its closure theorem does not select them." [ST-B004-032].
- **What a next contact can read.** A new unknown encounter needs one further distinction: the response of the spare pair (`selection-01a2913b/Report.md`:138). The signed matching is closed under braids and parity tests (`bsd-reading-01a2913b/Report.md`:112). Limit: no contact without an enabling relation [ST-B002-019].

## What stays open

- "No checked result here supplies the sequence or the growing family needed to separate the classes." [ST-B003-001]
- "The missing general uniform bound and the universal reduction of all research claims to one encoding remain open." [ST-B002-005]
- The unrestricted HC₄ cost, 9 to 14 [ST-B004-010]; at nine gates the injective branch d=0 and the branches d=1 and d=2 (`pnp-resume-01a29159/context/README.md`:36).
- Any ω(n) bound [ST-B005-003].
- Worst-case polynomial time and unrestricted all-price elimination [ST-B003-009].

## Changes to the thread

1. **3.10, the paragraph marked as a reading.** Too weak: the record states it. New wording: P = NP exactly when some stage has E_m = 0; P ≠ NP exactly when every stage leaves one bit. [ST-B003-002, ST-B002-003]
2. **3.10, the line that entropies do not give the cost.** Too weak. Add: one does. Over all programs within a budget, the worst-pair bit stays open exactly below the price J_w. (`force-complexity-01a288cc/README.md`:72)
3. **Section 7, gap 8, and 3.10.** The words on bounds above linear are loose. New wording: no bound of order above n; one additive charge is exact, C(g ⊕ x₁⋯xₜ) = C(g)+t−1; explicit families reach n+Ω(√log n); fixed cut prices cap at 4n/3. [ST-B005-001, ST-B005-003]
4. **3.7, the closure.** Silent on its limit. Add: for a finite set of questions. Add three terms: forced (all completions of one record agree), determined (fixed within each record class), derivable (a finite formula) (`force-complexity-01a288cc/README.md`:28, 43). [ST-B002-002]
5. **3.9 and 3.10.** Silent on the three prices. Add steps 4 and 7 above. [ST-B003-003]
6. **3.11.** Silent on two finite cases. Add the transfer result and the derived-participant census. [ST-B003-005, ST-B004-031, ST-B004-034]
7. **3.9, memory.** Add the exact instances: 2ⁿ against 2; the k-reply record; 18 slots. [ST-B002-016, ST-B004-018]
8. **3.10, status by date; section 5, HC₄ row.** Add: the Cycle 18 closure is narrower than its title [ST-B003-004]; H has an exact test [ST-B004-025]; conditional bounds 11, 14, 15 [ST-B002-021, ST-B004-006].

## Joins to other families

- **Language and proofs.** Steps 1 to 5 rest on Perp, Calculus, PanelEntropy, PanelCost, StandardComplexity and the core recovery theorem.
- **Portfolio.** Step 7 is the portfolio's fast record that avoids every live/dead collision (thread 3.10).
- **Participation and frontier studies.** The crosswalk and the transfer result depend on `participation-trace/selector`; selection and bsd-reading on `frontier-01a290db`.
- **Computation part 2.** Multi-cut part 3; cycles 3 to 18.
