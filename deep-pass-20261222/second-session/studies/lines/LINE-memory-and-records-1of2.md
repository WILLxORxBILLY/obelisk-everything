# Line: memory-and-records, part 1 of 2

Cards B039 to B045: 30 studies, 11 to 20 December 2026. File paths below are under `3-studies/memory-and-records/`. I opened the main file of each study named in section 2. Lines on pairing, cut-recovery, joint-record-memory and endogenous rest on their cards. Nobody rebuilt a proof. Each status is the study's own.

## The results in order

1. **The test.** A decoder exists exactly when equal records never give different targets. Deleting a field breaks recovery exactly when two cases agree on the rest and differ on the target. *minimum-recovery.* Kernel-checked by its account. [ST-B045-001]
2. **What one pair gives.** A two-bit plane with pairing xv XOR yu, and a triangle of questions, not a third object. Four clauses are independent: reciprocity, a silent diagonal, one positive pair, the lifting rule. *minimum-recovery.* Kernel-checked by its account. [ST-B045-002, ST-B045-003]
3. **An answer does not record that anything ran.** r XOR (e XOR e) = r under every substitution. The least repair is one added trace bit. With traces given, XOR and OR both pass associativity, exchange symmetry and an empty identity, and differ at 11. *minimum-recovery (occurrence).* Lean, by its account. (`earlier/minimum-recovery/occurrence/README.md`:3, :21; `earlier/minimum-recovery/basis/README.md`:82)
4. **A table forces no memory; a deadline can.** All earlier distinctions must be kept exactly when every two realized prefixes share a possible suffix. The least state count is a chromatic number (the fewest colours that keep joined prefixes apart). Examples: 2t+1 states; 9^t states for 2·9^t prefixes. *memory-arrow.* Criterion Lean-checked; counts written. [ST-B044-021, ST-B044-023]
5. **With no chosen question.** Every nonconstant question separates a pair under some context exactly when the pair's image graph is connected. One substitution forces full retention exactly when it is one cycle of prime length. *memory-without-readout.* Written proof. [ST-B044-026, ST-B044-029]
6. **What persists.** The complete persistent yes-or-no invariant is the parity of each question, modulo the parity differences of histories with equal futures. Repeating a word restores the future exactly when these invariants separate all futures. *invariant-of-replay.* Kernel-checked by its account. [ST-B044-011, ST-B044-013]
7. **The state is the comparison profile.** The number of underlying states is not fixed (3 or 6). *continuation-readout (identity).* Written proof. [ST-B042-005]
8. **The allowed future sets the record.** 26 bits against 315 possible additions, 15 against a smaller set. 4 records if every request acts, 2n if a named request can be refused. *direct-record; context-1220.* Written proofs. [ST-B044-009, ST-B039-023]
9. **Recursive comparison.** The pass AA, BB to nothing, AB to A, BA to B has exactly 3^d response states on words shorter than 2^d, and 6^d joint records of state and events above each final word. *continuation-readout.* Kernel-checked in part, by its account. [ST-B041-002, ST-B043-001]
10. **Keeping is not forced, and has a price.** One update erases a distinction and leaves no trace of which world came before. Showing a settled star reversibly for T steps needs exactly 1+40T states. *continuation-readout (no-trace, four-sessions).* Written proof; storage law not formalized. [ST-B042-004, ST-B042-001]
11. **A loss derived from two device laws.** With crossing and silence, a state has an active past exactly when every squared actor fixes it. On 2^n states at least one has none; on four profiles exactly one. One return bit inverts. *quotient-3e80.* Written proof, Lean for the core identities. [ST-B040-006]
12. **A bound on active return.** For any bijection shared by two calls, on a finite closed set of states, starts that emit 1 are at most the failures seen with one more call. Sharp. *active-01a2915b.* Negative result; written proof. [ST-B039-006, ST-B039-007]
13. **One bit from position.** A strict position carries one bit beyond its unordered pair of setpoints; a boundary point carries none. 15 states. Two readings of one sensor recover the state. *incidence-memory.* Written proof. [ST-B039-011, ST-B039-012]
14. **A carried bit gives the sign.** 64 transformations; a nested commutator adds the product of two linking bits. *retain.* Written proof. [ST-B039-016]
15. **A permission record that turns.** c′ = 1−c, m′ = m XOR c. A frame-free phase exists exactly for odd vertex count and zero cycle increments modulo 4. *context-1220.* Three-site part Lean-checked; graph theorem written. [ST-B039-022, ST-B039-024]
16. **Labels from one bit per pair.** For n≥5 the unlabeled graph gives the n positions and all 2^(n−1)−1 questions. *recur-29199.* Written proof. [ST-B039-051]
17. **The least record that makes a quantum link classical.** Exactly 2^(k−1) positions: x modulo complement, unique for k≥3. At k=5 a solvable recorder leaves ten dimensions. *echo-rigidity.* Written proof. [ST-B040-001, ST-B040-005]
18. **A closed system needs growing memory.** Two bits serve with an outside selector. No finite deterministic autonomous machine gives a forever-legal output. *history-control; also step 9 and endogenous-285a9.* Written proofs. [ST-B039-039, ST-B039-041, ST-B039-031]
19. **Probability.** Full support, window reproduction and finite predictive rank force the fair law. An added one-contact bound forces (3−√5)/2. *continuation-readout.* Written, part Lean. [ST-B041-001, ST-B043-004]
20. **Selection inside a supplied menu.** Six of 342 products pass, all with action 021. 270 or 296 states. Nine pairs, sharp. Classes 3n, 6n, 6n(n−1). *gamma-link, standing, pairing, seam.* Written proofs; pairing is a reported program check. [ST-B039-001, ST-B040-011, ST-B039-047, ST-B039-036]

## The formulations that lead

1. **The test.** "a decoder on attainable records exists exactly when \(R(x)=R(y)\) always gives \(T(x)=T(y)\)" [ST-B045-001]. Most steps above apply it by name.
2. **Occurrence.** "An answer determines no fact of execution that varies among ways of obtaining that answer." (`earlier/minimum-recovery/occurrence/README.md`:3). Joins the thread's row "That anything happens" to its OR and XOR.
3. **Common continuation.** "Every successful register preserves all prefix distinctions if and only if every two realized prefixes have a common possible suffix." [ST-B044-023]. Replaces "memory is what can still be told apart" by a condition and a count.
4. **Persistence gives cancellation.** "What remains is exactly what persistent binary comparisons can distinguish." [ST-B044-011]. Derives the XOR reading from survival alone.
5. **State is not event.** "every exact completion profile permits every prescribed finite sequence of first-pair decisions" [ST-B043-001]. Costs: 2^d, 3^d, 6^d. Joins memory (3.9) to what happens (3.11).
6. **The active image.** "Every state outside the image loses its distinction from R x at the first active encounter, whichever active actor is chosen." [ST-B040-006]. A loss with no clock and no demand for inversion.
7. **The active bound.** "the number of starts that emit 1 cannot exceed the number of failures visible with one further comparison" [ST-B039-006]. Replaces a hoped-for active return by a count.
8. **The future alphabet.** "Changing the future alphabet changes what can be forgotten." [ST-B044-009]. Makes gap 7 of the thread exact.
9. **No trace.** "An interaction can erase a real distinction between participants without creating a single new positive relation" [ST-B042-004]. Replaces the idea that a lost distinction must go somewhere.
10. **The permission cycle.** "The last line is precisely exchange S followed by comparison with the input D in the reply algebra." [ST-B039-024]. Joins the two-replies sign to a rule about which edge may act.

## Routes that failed

- Memory only grows: an optimal memory holds a distinction at cut 14 and loses it at cut 15. [ST-B044-024]
- Return from bare otherness: Z and ZZ share a future; one bit persists and nothing returns. [ST-B044-013, ST-B044-014]
- A unique probability law from erasure: rates 1/4 and 1/2 both pass. [ST-B041-005]
- Active return from the named rules: the bound of step 12. [ST-B039-006]
- Recovery from one arm at once: false. Invertible mixed cuts do not give it: of 6,480 permutations that preserve both maps, 3,888 still change both coordinates. [ST-B039-011, ST-B039-014]
- A unique wiring from the primitives: a rival gives 32 transformations and loses the sign. [ST-B039-017]
- A three-label quotient that respects `other`: impossible. [ST-B040-010]
- Recomputing the query each time: enacts 000 for ever. [ST-B039-004]
- Random discard as the best quantum record: false, by at least 7.8066%. [ST-B044-016, ST-B044-018]
- The period of dimension 27: every two cosets collide; 123 cuts certify. [ST-B044-001]
- The radius-thirteen protection rule: fails in phase 3. [ST-B039-025]
- Unconditional reconstruction of physics: fails. [ST-B045-004]

## The open step

- **Whether anything ran.** Not readable from answers (step 3). Limit: over the stated alternatives; one trace bit repairs it.
- **Which event, above a fixed state.** Free: 2^d event sequences above every profile (step 9). Limit: the pairing boundary and the tie rule are supplied. [ST-B043-002]
- **Whether the first event comes.** "Even the unique transient can take its silent actor forever." [ST-B040-009]. If it comes, the loss is the same under either active choice.
- **Which edge may act.** The record selects the available edges; the next answer follows under either choice. It gives no "reason for the first contact". [ST-B039-024]
- **Who acts.** Position picks the rule (F outside, G inside), but the wiring is supplied. [ST-B039-013]. An arrival bit picks one of two futures, and one product is necessary for it (`standing-3e80/Proof.md`:54). The controller is an added law. No time direction is selected. [ST-B040-014]
- **Who chooses the turn.** An outside selector, or a growing source that the seed specifies. [ST-B039-041]
- **How a choice is made.** A recovery demand fixes one action, 021, with no cost function. Limit: "Requiring future access to it is a contract." [ST-B039-003]. An objective fixes a pairing; another objective can change it. [ST-B039-048]. A new sender H stays optional. [ST-B039-035]

## What stays open

- "whether the actual interactions entail a persistent, nonconstant recursive reply together with executable selection of its controls" [ST-B041-004].
- "A law compelling an actual event must additionally exclude indefinite silence." (`quotient-3e80/Report.md`:61)
- An additive law for indistinguishable alternatives (`active-01a2915b/Proof.md`:120).
- "whether equal endpoint records exhaust all distinguishability in the environment" [ST-B040-003].
- "General polynomial time remains open." [ST-B044-006]
- 1,073,741,824 ≤ U(11) ≤ 1,879,048,192. [ST-B044-005]
- Whether coherent output subspaces raise the optimum above 1.078066172757. [ST-B044-019]

## Changes to the thread

1. **Section 1, table, row 4, and 3.11.** Silent on the occurrence result. New wording: *No answer records that a comparison ran. The least addition is one kept trace bit. Two merge laws for traces, XOR and OR, then both pass.* The card dates the study 11 to 13 December from archive timestamps, so "since 17 December" may be too late. (same two files)
2. **Section 1, table.** Add a sixth row: *That anything is kept.* Counter-models: a register that erases at each report; two worlds with one output. Least additions: a deadline with shared suffixes; or every state of a finite set has a predecessor (`continuation-readout/no-trace/README.md`:90). [ST-B044-021, ST-B044-023, ST-B042-004]
3. **3.9.** Too weak. Add steps 4, 5, 6 and 9 with their counts, and: *an optimal memory can lose a distinction that it held.* [ST-B044-023, ST-B044-024, ST-B044-011, ST-B041-002, ST-B043-001]
4. **3.9 gap and section 7, gap 7.** Make it exact: 26 against 15 bits; 4 against 2n records. Permission to act costs more record than prediction. [ST-B044-009, ST-B039-023]
5. **3.11.** Add steps 11 and 12. Replace "I found no text that joins the three" with: three texts join them in part (steps 14 and 15, and the arrival bit), each inside a supplied wiring or menu. The join is my reading. [ST-B040-006, ST-B039-006, ST-B039-024, ST-B039-016, ST-B039-017; `standing-3e80/Proof.md`:54]
6. **3.11, item 2.** Add step 18. [ST-B039-039]
7. **3.5, "One role bit".** Add step 13. [ST-B039-011]
8. **3.15.** Add step 19 and the failed route on erasure. [ST-B041-001, ST-B041-005]

## Joins to other families

- The test is `Obelisk.recovery_iff_constant_on_fibres` of the core proofs.
- Steps 11 to 13 rest on spec items F14, F18, F19, F21 and F22 of the language repository (`qntm-oblsk`).
- Step 15 joins the two-replies study (S, D). Step 13 joins its role bit.
- Step 3 joins the study of one-bit readings of a history (OR, XOR).
- My reading: the arrival bit (one kept bit, one product) has the form of the fork study's rule.
- Step 8 is the portfolio's shared question in exact cases.
- minimum-recovery restates P against NP by sequences of input pairs and proves no lower bound.
- Part 2 of this family was not read here.
