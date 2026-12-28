# LINE obl-language, part 2 of 2

Cards B057 to B061. Main files opened by me: `obl-final-20261220/Report.md` (whole), `EndpointSpan.md`, `arkenos-source-3e80/Read.md`, `native-formation-3e80/Proof.md`, `reground-29199/Read.md`, `obl-a1-a2-derivation/Findings.md`, `obl-reconciliation-20261220/Release.md` (lines 1 to 80), and sections 6, 7, 9, 10 of `obl-complete-edition/Blueprint.md`. Paths below are under `3-studies/obl-language/`. The two editions repeat the text of obl-final. Count each repeated theorem once.

## The results in order

1. **What is supplied.** A domain, probes, a way to tell outcomes apart, two-valued outcomes; a comparison that is mutual, silent on itself, positive once. Not derived from existence. Status: stated premises. [ST-B057-004, ST-B059-003, ST-B060-002]
2. **Calculus and one test.** Queries are inputs, `other` (XOR), `change` (AND). R → Q when equal records never have different answers. XOR alone cannot make AND. With AND and no constant one, every expression is 0 on an all-zero reading; a supplied one lifts that limit (obl-final, Report.md:305). Status: Lean by fundamental-9d56c052's account for the barrier; written argument for the rest. [ST-B057-031, ST-B057-032]
3. **The price of the constant one.** Zero-Row Theorem: cost without a free one equals cost with it after adding one all-zero case. On every nonzero n-bit vector the constant-one answer costs 0 with a free one and exactly n−1 without. arkenos-source-3e80. Status: Lean for one direction, written degree proof. [ST-B057-022, ST-B057-023, ST-B057-024]
4. **Small exact records.** The record (XOR, AND) of two bits has three values, the sums 0, 1, 2; it cannot decode the first input. Three-input carry: 2 products directly, 1 by `a XOR ((a XOR b) AND (a XOR c))`, 0 impossible. Sum and carry need 2 bits; keeping `a` too needs 3. Status: Lean by each study's account. [ST-B057-019, ST-B060-001]
5. **The turn.** Keep the comparison B between every pair of targets, and commute with every comparison-preserving involution that fixes a visible actor a. Then the map is the identity or T_a(x) = x + B(a,x)a. No linearity is assumed. obl-final. Status: Lean equivalence by its account. [ST-B057-002, ST-B059-001]
6. **Guarded crossing and its minimal state.** On a positive pair, (x,y) becomes (x+y,x); three uses restore it. On a chain, the adjacent block record is the exact minimum state for every length n. obl-settlement. Status: written proof, no finite search. [ST-B057-011, ST-B057-012, ST-B057-013]
7. **Nothing occurs by itself.** An idle history and a one-step history satisfy the same static premises. One fixed machine realizes every generated query with n data bits, yet a law that declines every delivery keeps all the algebra (complete edition, Blueprint.md:568 to 576). Status: countermodels. [ST-B057-005, ST-B057-009, ST-B058-005]
8. **Choice from an obligation.** Keep an act only if it is legal across all worlds with the same view and every attainable reply still leads to a finish (Report.md:111 to 117). One viable act: forced. Several: a set. Status: written induction; the obligation is a proposal. [ST-B061-001, ST-B060-005]
9. **Forced form of a public yes-or-no inquiry.** It succeeds exactly by common requests with constant replies, then one request whose reply is the answer or its complement. On a tree with free non-edges: distance 2 needs 2 requests, distance 3 needs 3 or more, distance 4 or more is impossible (Report.md:149 to 160). Status: Lean by its account for the form; the tree law is a written proof with finite checks. [ST-B057-003, ST-B059-002]
10. **Task 85.** Two shortest inquiries both answer. One leaves the left contact ready, one the right. Worst cost: 2 requests to answer, 3 to keep both, 6 to restore the frame (Report.md:191 to 195). Status: upper constructions checked natively and in Lean; "The external searches supply the lower bounds." (Report.md:195)
11. **Conservation.** With reversible requests, transcript plus final state keeps exactly the initial distinctions. So the least private alphabet after loss is the largest number of initial classes under one transcript. Task 85: two private bits (Report.md:217 to 221). Status: Lean by its account, "No axioms reported".
12. **Buying those bits.** Public order 12 needs up to 10 requests in all; order 21 needs 9 (complete edition, Blueprint.md:666 to 667). With 7 private requests only 21 works; with 6 neither. Status: finite Python checks, no Lean. [ST-B061-002, ST-B061-004]
13. **Release.** One message can serve several readers exactly when no same-view, different-answer pair lies in one forced-equal class. 62 banks: 87 bits of trusted store; 100 and 102 if one or two columns are lost (Report.md:267 to 270). Status: Lean by its account for the criterion; finite searches for the numbers. [ST-B057-006, ST-B057-007]
14. **Reversible replay.** On one three-actor table, z is the only generator; 57 + 28 = 85 dimensions are needed and enough through depth 56. This 85 is not task 85. Status: Lean by its account. [ST-B057-026, ST-B057-027, ST-B057-028]

## The formulations that lead

1. **One test for record, release and choice.** "A record is sufficient when no required future can distinguish the cases it merges. A release is permitted when it cannot distinguish cases the audience must still regard as equal." [ST-B057-001] Joins the thread's 3.7 and 3.9 and adds the audience.
2. **The turn from symmetry.** "Require preservation of B between **every pair** of targets. Require F to commute with each comparison-preserving involution that fixes a." [ST-B057-002] Replaces the assumed leave-or-add rule [ST-B057-036].
3. **Conservation.** "**The pair (T,P′) has exactly the distinctions of P.**" (Report.md:217) Joins the turn, inquiry, state and custody in one line.
4. **Inquiry has one form.** "A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q or its complement." [ST-B057-003] Replaces split-the-most-first.
5. **Release.** "A legal message exists with an unrestricted alphabet if and only if no conflict has its two ends in one forced class." [ST-B057-006] Finite alphabets become graph colouring.
6. **The unit has a price.** "C₀(P,T) = C₁(P⁺,T⁺)." (arkenos-source-3e80/Read.md:11) [ST-B057-022] Replaces the thread's line that constants are free with an exact reduction.
7. **When a like pair can be told apart.** "An anonymous deterministic selection on a symmetry orbit exists exactly when the symmetries fixing a preparation also fix at least one allowed action." (obl-reconciliation-20261220/Blueprint.md:139) Joins the thread's fork result.
8. **The open step, exactly.** "A1 gives a conditional transition. Progress needs a further commitment." [ST-B057-005]

## Routes that failed

- Keeping only the actor-target comparison forces nothing: B(a,x+a) = B(a,x). [ST-B057-037]
- Split the largest uncertainty first. Four worlds, parity asked, one reply: only the parity instrument answers (Report.md:121). Task 30 needs three zero-gain replies (Report.md:133). In 18,360 rows, 256 buy the dearer answer (complete edition, Blueprint.md:440).
- A choice from the pair alone. A third party's readiness changes which sender is chosen, with the pair's inputs fixed (Blueprint.md:434).
- Counting classes: "**Task 63 needs five.**" [ST-B061-005]
- One public label for two owners' questions: none of any size; three rows show it. [ST-B057-007]
- Pooling an answer hides 81 ownership patterns; 7 more bits are needed (Blueprint.md:554).
- Two counts of 56 as one: reversal fixes 56 on one side and 12 on the other. [ST-B057-010]
- Comparison to enactment: fails. [ST-B057-009, ST-B058-005]
- Four readings as a quarter turn: the turn undoes itself (reground-29199/Read.md:22).

## The open step

- **What can happen:** the identity or the turn. Limit: a separated alternating space and the symmetry premise. A second reference, or dropped preservation, admits other maps (Report.md:93).
- **That it happens:** not forced. Proposed addition: an accepted obligation, created only by an authorized event. "That is a proposed law of the live architecture." [ST-B060-005]
- **Which act:** the viable set. A unique viable act under an accepted obligation is forced (Report.md:119). Limit: finite supplied menus, and "if execution actually services each step" (Report.md:117).
- **Who acts among like candidates:** only an act fixed by the symmetries. At z the fixed legal actor is a, which gives silence (native-formation-3e80/Proof.md:21). [ST-B057-030]
- **How a tie is broken:** by the promised next use, not by a score. Limit: one bank of 96 tasks, an eight-row menu.
- **The form of the inquiry:** forced only for a binary answer with the whole transcript visible.

## What stays open

- "Whether enactment itself ultimately emerges necessarily from a deeper foundation remains open." [ST-B060-005]
- "Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?" [ST-B058-005]
- Whether positivity alone gives reciprocity, self-silence and binary comparison. [ST-B060-002]
- A commitment to seek questions with no supplied goal. [ST-B057-038]
- Compiler correctness, the minimax lower bound, any live device. [ST-B058-004]
- Tree locality with cycles or side information (Report.md:158).

## Changes to the thread

1. **3.11, "What is forced", second bullet.** New wording: "Keep the pairing between every pair of targets and respect every symmetry that fixes the actor. Then the only maps are rest and the turn. Lean, by the study's account. Keep only the actor's own comparison and nothing is forced." [ST-B057-002, ST-B057-037, ST-B059-001]
2. **Section 4, the record's own statement.** Add the statement of 20 December: say which differences must survive, which may be revealed, which future operations must stay possible; compile the least record, inquiry and release; return a witness or an obstruction. It adds release and the future to the six steps. [ST-B058-001]
3. **3.11, "The least additions found"; section 1 table row 4; section 7 gap 6.** Add: an accepted obligation plus the viable-set rule; the forced form of public inquiry; the n-bit machine that realizes every query yet forces no request. Mark the obligation as proposed. [ST-B057-003, ST-B057-005, ST-B058-005, ST-B060-005]
4. **3.11 "My reading" and section 1 row 5.** The reading that every finite answer is one kept bit and one paid step is too narrow. Here a promised next use selects with no mark (task 85: 2, 3, 6), and the symmetry criterion is exact. [ST-B061-001]
5. **3.9.** Add conservation, the private-alphabet rule, the 9 and 10 request bounds, and the all-length minimal state that [EXEC-01] names. [ST-B057-011, ST-B061-002]
6. **New step after 3.9: release.** The thread is silent on the audience. Add the criterion, the three rows, 87 bits. The 17 bits of [T-port-03] are 84 − 67 in Release.md:58 to 59 (my arithmetic; the portfolio's count 3^18·2^55 needs 84 bits). [ST-B057-006, ST-B057-007]
7. **3.10, first bullet.** Constants are free only by convention; state the Zero-Row Theorem and n−1. [ST-B057-022, ST-B057-023]
8. **3.7, "My reading".** The OR, XOR, AND split is in the record (reground-29199/Read.md:21). [ST-B057-019]
9. **3.14, "A plain fact".** The later selector returns the set of shortest first acts and a tie flag (Report.md:197).

## Joins to other families

- Depends on the register D1 to D7, F1 to F22; F23 and F24 stay withdrawn.
- Steps 5, 7 and 8 answer, under stated premises, the thread's question of 20 December on A1, A2 and F22. Controlled placement (R1) is still needed (Report.md:305).
- Step 13 rests on the 62 banks of BlindSpots62, Pass62 and Grand150; the portfolio's 17-bit penalty is the same count.
- Step 8 cites gamma-necessity: 29 classes for one continuing controller, 33 for every named request (Blueprint.md:420).
- The execution law of Blueprint.md:401 generalizes house-29203.
- Step 14 rests on formation-3e80; step 3 on compose-audit-3e80.
