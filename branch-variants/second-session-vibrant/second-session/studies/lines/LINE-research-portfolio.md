# LINE: research-portfolio (research repository of 20 December)

Cards R001 to R005, R007, R008. No card file R006 exists; its six sheets (U2 to U6, WRITE) were read directly and are cited by file and line. Paths are relative to `4-outside-problems/20261222-repo-obelisk-research-20261220/`. "Final" means `obelisk-final-20261220/`.

## The results in order

1. **The test.** A record keeps a question exactly when equal records never go with different answers. Pass62; audit522 (Lean, both directions, Boolean target, by its account). [ST-R008-002, ST-R008-021]
2. **The price at one question.** Take a fibre: the cases with one record value. The least number of extra labels is the largest number of different answers in one fibre, k. Bits: ⌈log₂ k⌉. Pass62, Final Foundations. Written, both directions. [ST-R008-003]
3. **All later questions.** The least exact predictor is the set of rows of the table of future answers. Owing a and a∧b: 3 records. If b is asked later: 4. Final report; 39 Lean theorems by its account. [ST-R007-003]
4. **When the question is chosen changes the price.**
   - F02: if the vertices reachable in h steps span rank r, exactly 2^r records, for any deterministic encoder. Choosing the word in advance removes the exponential. Written proof, "Ready". [ST-R003-035, ST-R003-037]
   - Pass62, 62 studies: 4 bits (study known, max k = 16), 8 bits (sum 139), 66 bits (any study later, product 3·2^64). [ST-R008-004]
   - BlindSpots62, all 175 failed demands: 66, 67 (worst demand fixed before encoding), 84 (demand after encoding, 3^18·2^55), 25 (pooled readings). A late label is a proper colouring of the collision graph. Delay costs 17 bits. Finite check, reported. [ST-R008-010, ST-R008-011, ST-R008-017, ST-R001-005]
5. **Exact state at every length, under the guarded turn.** D11: ask B(x,y) of an adjacent pair; 0 changes nothing; 1 sends (x,y) to (x+y,x). Merge neighbouring blocks that pair anywhere; keep the cuts and B inside each block. Seven slots: 1,771,437 states among 2,097,152 tables; 21 bits fixed width. Written; the necessity induction awaits a referee. [ST-R003-023, ST-R003-024, ST-R003-026, ST-R003-027, ST-R008-016]
6. **A small answer can need a large future.** Census 3, 475, 11285, 22417, 23698, 23713, 23713: a two-bit answer needs fifteen bits. Equal future costs hold exactly when the same single additions are free (Lean, by the audit's account). [ST-R001-006, ST-R008-019]
7. **Predicting is cheaper than running reversibly.** Program 11: with every selector allowed, T≥1, r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ (χ: chromatic number; τᵣ: fewest vertices deleted to allow r colours). Triangle, T=20: 2,097,154 states with two symbols, 3 with three. Quantum: a multiplicity recurrence; bounded memory exactly when every stabilized command is an automorphism. D10 is the commutative case. Written, no outside referee. [ST-R001-040, ST-R007-001, ST-R007-002, ST-R003-022, ST-R007-008]
8. **What a record cannot see, exactly.**
   - CUT: on a graph of odd girth g, two row sets with equal counts on every cut differ by at least 2^(g−1) rows each way. K₁₁: all 165 triangle parities free; 2^165 owner records remain after a⊕b is published. Written. [ST-R003-014, ST-R003-015, ST-R003-017]
   - F01: least detecting width d forces 2^d−1 reports. Written, "Ready". [ST-R003-032]
   - Ring of 62 collision pairs: links fix every choice up to one global flip. [ST-R008-005]
9. **Bits kept, information and gates are three costs.**
   - F04: H(Y) = Σ input entropy × flip sensitivity − a correction; equality exactly for subcube fibres. 65,536 four-bit tables: ten attain it. [ST-R003-043, ST-R003-044, ST-R008-026]
   - F03: ideal entropy minimum 2−2^(1−2^(d−1)). [ST-R003-040]
   - F08: saving s bits needs ≥⌈(s+1)/2⌉ ANDs, ≥ s in one parallel layer; width b+1 costs exactly b−1. [ST-R004-013, ST-R004-014]
   - 16c: 9 ≤ J₁(HC₄) ≤ 14. [ST-R002-019]
   - F07: no theorem converts one cost into another. [ST-R004-011]
10. **P against NP as a collision statement.** F05; F06: P=NP iff a small polynomial-time prefix record separates live from dead prefixes in every layer. An equivalence. Layer size and preservation Lean-checked; runtime and diagonalization written; the defeating sequence open. [ST-R003-046, ST-R004-007, ST-R004-008, ST-R004-009]
11. **Generating is not running.** 01: exact Wyner common information of noisy parity, all n≥2 (written, "Ready"). Synthesis: at signal 0.0001, generation costs 0.000291 bits; running that optimizer about 1.859151 bits per update; another generator 0.004664, an upper bound (Synthesis.md:11). [ST-R001-009]
12. **Choice while acquiring.** 07: for two bits the pair question x⊕y never helps; for three bits it first helps at six reads, by p(1−2p)(1−p)⁴. U2: fixed chains cost the middle binomial; feedback at most d+r(d−r); d=4: five against six (programs/U2.md:9). [ST-R001-028]
13. **Who acts.** U1: redraw both inputs independently from the current law; the law tends to uniform on finite orbits. A held controller is a different process. Written; one case Lean-replayed. [ST-R005-056, ST-R005-057, ST-R005-058]
14. **Results that stand apart.** B03a (k=Θ_ε(√log n), d≥n^(1−ε), conditional on two published theorems), B03b, S1 (rank ⌈r_N(n,e)/kⁿ⌉), S3, S5, S8, S11, B05. [ST-R007-005, ST-R007-006]

## The formulations that lead

1. **Price = largest answer set in a fibre.** "The minimum number of supplementary labels is exactly $k_i$. Within any one fibre, distinct answers require distinct supplements." [ST-R008-003] Joins force to price: the force result is the answer set, the price is its size.
2. **State = row of futures.** "With declared futures, the minimal deterministic predictor is the image of the table of all future responses." [ST-R007-003] Makes memory the same test, run on a table.
3. **Late choice = colouring.** "A valid common label is exactly a proper coloring." [ST-R008-010] Replaces max, sum and product by one graph rule.
4. **Rank law.** "If reachable vertices within h steps span rank r, exactly 2^r different records are required on the full space, even with arbitrary deterministic encoders." [ST-R003-035] Replaces the doubling line of thread 3.9 by an exact exponent read from the pairing graph.
5. **Block record.** "Two preparations agree on every response word exactly when these records are equal." [ST-R003-023] State derived from the pairing and the turn alone, at every length.
6. **Release law.** "D=min(χ,r)+2^(T+1)τᵣ." [ST-R001-041] "This is a difference of twenty bits of persistent storage for a one-bit increase in the width of the output." (Final Report.md:13)
7. **Least blind difference.** "must differ by at least $2^{g-1}$ removed and inserted rows each." [ST-R003-014] Gives the least collision an exact size.
8. **Overcount identity.** "H(Y) equals the sum of input entropies times flip sensitivities minus conditional dual total correlation." [ST-R003-043] The exact form of the pairing gap in entropy.
9. **Two actions, no choice.** "Identity and the transvection are the only possibilities. Both remain possible." (Final Report.md:1184) Derives the turn as one of two; does not select it.
10. **The limit.** "A static answer table cannot determine who must act, what they are authorized to learn, how to break ties, which future family to adopt, or whether an obligation exists." [ST-R007-004]

## Routes that failed

- Execution from static premises: the optional-trace countermodel. [ST-R007-004]
- First failed demand per study (Pass62): hid the late reader. Four-case MODES example: F, P free, route F⊕P needs all four labels. [ST-R008-009]
- Exponent 53 (82 bits): corrected to 55 (84 bits). [ST-R008-017]
- Two-bit redundancy of x⊕y does not carry to three bits. [ST-R001-028]
- Nine-mode entropy certificate: 240 of 283 lists fail. This does not disprove the inequality. [ST-R002-017]
- JET: an eight-Majorana counterexample refutes the blanket exclusion. [ST-R004-017, ST-R004-020]
- S8: the finite-order conditional Sibson chain rule fails; Δ/D_α→∞. [ST-R005-037]
- S1: at d=k=2 rank rate 0, capacity 1, against a published conjecture. [ST-R004-021]
- S4 (definition ψ⊗ψ* forces c=0), S14, M10: withdrawn as wrong or already known. [ST-R005-015, ST-R004-042, ST-R004-044]
- B03a pivot deletion: a 1,337-site example defeats it. [ST-R002-035]
- 16c: nine-gate spectra that agree modulo 8 do not compute the target. [ST-R002-023]

## The open step

- **The price of who chooses is exact.** 2^r against no exponential (F02); 84 against 67 bits; "Reversing a selector can change the enacted cycle with the same available graph." (BlindSpots62/Findings.md:40) Limit: these price a choice. They do not make one.
- **When a choice exists.** "A deterministic view-only decision exists when each view class has a common successful allowed action." (Final Report.md:1185) "A symmetry that exchanges two candidates at a fixed view defeats a unique equivariant selection from those two." (Final logic/Foundations.md:31) Limit: "No mandatory action follows from a comparison." (Report.md:1185)
- **When success forces the choice.** Three hidden bits, s visible: every successful selector picks the sensor that s names. Limit: idle and invoked traces both satisfy the law; "It supplies no mechanism compelling a request or a response." (Foundations.md:39)
- **Which action.** Preserving all pair comparisons leaves identity or the turn. In D11 the requester names the pair and the pairing value decides if the frame changes. [ST-R003-024]
- **Which pair.** U1 supplies it by independent redraw. Limit: nothing for a held controller. [ST-R005-058]
- **Adaptive choice has a measured value.** Five against six; 57 of 96 against 54; twelve losing menus are pair-separable yet have no common winning tree (BlindSpots62/language.md:8).
- Stated end: "This leaves endogenous enactment open." (BlindSpots62/language.md:7)

## What stays open

- F06: "The existence of that sequence is open." [ST-R004-008]
- B03a: unrestricted optimum; at c=½ only [⅞,1]. [ST-R002-034]
- 16c: no count from 9 to 13 resolved. F08: 3 against 4 ANDs. S3: C_Q above 1.078066. U2: a logarithmic gap.
- Execution cost: the exact optimum through the weak-signal regime (Synthesis.md:11).
- D11: unrestricted moves; the endpoint induction. [ST-R003-027]
- "There has been no external referee report." [ST-R007-008]

## Changes to the thread

1. **3.11, too weak.** After "NOT ESTABLISHED" add: comparison-preserving updates are identity or the turn, both possible; a view-only choice exists exactly when each view class has a common successful action, and a symmetry that swaps two candidates defeats a unique choice; where success is required the choice can be forced, yet occurrence is not (optional-trace countermodel, Lean by the source's account). [ST-R007-004; Report.md:1184-1185]
2. **3.9, silent on timing.** Replace "each new independent later question doubles what must be kept" with: exactly 2^r records for reachable rank r, and none of that if the word is fixed in advance. Add max, sum, product (4, 8, 66 bits) and the colouring rule (67 against 84). [ST-R003-035, ST-R003-037, ST-R008-004, ST-R008-010]
3. **3.9 and 3.10, silent.** Add: the predictive state is not the cost of a reversible machine. D=min(χ,r)+2^(T+1)τᵣ; 2,097,154 against 3. [ST-R007-001]
4. **3.7, too weak.** "a least repair counted in bits" becomes: the repair is the largest answer set in one fibre, ⌈log₂ k⌉ bits. [ST-R008-003]
5. **3.7, check M7.** "Each paid step removes exactly one dimension of the dual" needs its model stated. F08 gives ≥ s ANDs for s saved bits only in one parallel layer, and ≥⌈(s+1)/2⌉ in general. [ST-R004-013]
6. **3.3, missing limit.** Add: "The mere existence of comparisons does not derive that rule." (Report.md:1183)
7. **3.10, silent on the stronger form.** The thread has the pair-sequence form. Add F06: one small prefix record per formula and depth. There Lean covers layer size and preservation only; runtime and diagonalization are written. [ST-R004-007, ST-R004-008]
8. **3.8.** Give the second number its identity and equality case (F04). [ST-R003-043, ST-R003-044]
9. **3.14 and the Cost row.** The portfolio names four effects: who selects, when the question is revealed, which observations remain, whether history may be discarded. Costs do not convert freely. [ST-R001-001, ST-R004-011]

## Joins to other families

- D11 is the guarded crossing theorem of the settlement study; RECOVERY's six-slot recount is 26,280 classes at length 14, 26,282 at 15 and 16. [ST-R008-015]
- Program 11 rests on Growth and the register's F22; Pass62 and BlindSpots62 rest on the 62 session studies (wave study k=3, translation study k=16).
- The identity-or-turn result is the A1–A2 derivation study.
- CUT rests on the cut study's K₁₁ witness; 16c on M04 and X02; 16 on M03 and X01.
- Thread 3.6: U3 reports that every order-eight subgroup of Q₈×C₂ detects the twist after gauging (programs/U3.md:11). The final report says the general boundary 2-category remains open.
- Generation against execution, and the Holevo rate, sit in the reductions folder, outside these cards.
