# LINE obl-language, part 1 of 2

Cards B052 to B056. I opened the main file of each leading study. Paths: `3-studies/obl-language/`.

## The results in order

1. **The start is supplied and may be silent.** A table D with D(u,v)=D(v,u) and D(u,u)=0 allows no positive pair at all. The positive pair and the schedule are inputs. Study: language-reference. Status: survey. [ST-B052-002] [ST-B052-005]
2. **The free part.** Trees of `other` give the row space of D: 2^r profiles at rank r (the number of independent rows), r even. The turn T_a(x)=x+B(a,x)a undoes itself. Study: blueprint (`obl-blueprint-20261220/Blueprint.md` lines 54 to 60). Status: proposal.
3. **One test, with its exact boundary.** A record fixes an answer when equal records give equal answers; failure returns a twin pair. Fixed equals derivable, given total aligned readings, constants and free use of the paid product. Without a constant 1, every term is 0 on the all-zero pattern; that is the only extra condition. Study: blueprint (lines 83, 96, 98). Status: written argument.
4. **The answer alone is not a state.** Store q=x∧y. Cases 00 and 01 both answer 0; a flip of x separates them. Four future classes need two bits. Study: language-reference. Status: survey. [ST-B052-004]
5. **The menu sets the memory, not the law.** One exchange law, one observation "is it o". Action A alone: 2 states. A and B: 3. A, B and C: infinitely many; a horizon of 2N steps needs at least N+1. Study: rust-lean-review, `compare-dec12`. Status: kernel-checked by the study's account; the law is a proposal. [ST-B053-005] [ST-B053-003]
6. **An exact price for signed words.** Fix a menu of two-sided actions W ↦ LWR and read one sign bit h. Then 2^(1+r) futures occur and 1+r bits suffice, r the binary rank of the probe rows. One step exposes any difference. A second menu costs rank(A ∪ B) − rank(A) more bits. With the X↔Z swap added, three actions are needed and the count is N = 2(2^(r+1) − c). Study: rust-lean-review, `native/Results.md`. Status: Lean for the equivalence; the rest written. [ST-B055-001] [ST-B055-002]
7. **Sealed is not substitutable.** Under the one context Z | _ | X the words X and Z are equal. Under Z | _ | I they give signs 1 and 0. A fixed-width signed program cannot run every exchange program: eight repetitions of any macro restore the input. Status: the X and Z case kernel-checked by the study's account (`native/Results.md` line 44); the macro argument written (`compare-dec12/README.md` line 61). [ST-B053-001]
8. **A free choice of the next question costs the whole pair.** In the fork example a memory that answers either next write must keep all nine starting pairs: 9 states, 4 bits. The present reply has 4 values. Permission belongs in the view: approval needs 6 states, 10 under the two-person rule. Study: rust-lean-review, `README.md`. Status: Lean for the collision. [ST-B053-002]
9. **Composition costs one more bit.** Keep the commutator reply K(X,P)=XPX⁻¹P⁻¹, which is the identity exactly when X and P commute. Two blocks can give equal replies and different wholes. Exactly one extra bit repairs it. In general the cost is the ceiling of log₂ of the index [C(p):N]. Study: rust-lean-review, `silence`. Status: Lean, by the study's account. [ST-B055-005]
10. **The count of words depends on the question.** Three signed probes: 216 strings, at most 56 likelihoods (attained), 20 dimensions; k letters give C(k+5,5) and C(k+3,3). A second 56 counts productive rules among 128; one survives an added cyclic law. Study: word-spectrum. Status: finite check by a program. [ST-B055-006] [ST-B055-009] [ST-B055-008]
11. **Who holds an answer is a distinction.** A pooled answer with r known positions has 3^r preimages. A complete answer on four entries hides 81 ownership patterns: exactly 7 more bits. Study: blueprint (line 246), recomputed on 6,561 cases by its account.
12. **"Forever" changes the bill.** For the map (x,y) to (x+1,y−1), or to (0,x+1) when y=0, read whether y is 0. Windows of length h number 1+floor((h+1)²/4), which is 73 at 16. Hits fall at t_i=i(i+3)/2. A promise renewed after every step needs unbounded states. Studies: silent-seed section 4; blueprint lines 252 to 256 (the same count, written 1+H+floor((H−1)²/4)). Status: written proof. [ST-B056-002]
13. **Passage is permitted, not compelled.** Eight F19 crossings (a swap that turns one charge by another) take (x,0,s,q) to (x,0,s+q,q) through a zero junction and restore the sender. A rival word of equal cost exists. Study: silent-seed. Status: reported finite search. [ST-B056-001] [ST-B056-005]
14. **Selection at that seed: one kept bit, one paid step.** Six pair comparisons and one membership bit c select the word. The bank shares one `change`; zero fails. Where two full profiles repeat, two tags are necessary and one bit suffices. Study: silent-seed section 2 (`Study.md` lines 47, 62). [ST-B056-001]
15. **No anonymous rule must pick one of two swapped senders.** Finite check: 6,075 cases, 416 unresolved ties. Study: blueprint. Status: short written argument and one program run. [ST-B056-006] [ST-B056-008]
16. **Realization: the weak form holds, the strong form fails.** A table-loading machine gives Q_h(q)(ask(i)) = q(x_i) with n data bits, sharp. A law that declines every delivery realizes no nonconstant q. Status: proposal, written. [ST-B056-009] [ST-B056-007]

## The formulations that lead

1. **Memory is a function of the menu.** "The same two exchanges can cost three states or lead to unbounded memory" (`compare-dec12/README.md` line 20); "No finite record" [ST-B053-005]. Replaces "a supplied list" with an exact dependence.
2. **1+r bits.** "Two words have identical observations after all allowed futures exactly when their h and every aₜ·b agree." [ST-B055-001]. Sharpens the thread's doubling statement (3.9) to a rank.
3. **Equality is relative to a boundary.** "A sealed value cannot be used as an unrestricted multiplicative operand." (`native/Results.md` line 44). Joins the compiler, the blueprint's field E and step 9.
4. **The anonymity obstruction.** "Then f(v)=f(σv)=σf(v). Neither individual sender is fixed." [ST-B056-006]. The general form of every fork result.
5. **Algebra does not enact.** "A nonconstant q cannot occur as a residual in that machine." [ST-B056-007]. Realization splits: the weak half is built, the strong half refuted.
6. **Permitted is not selected.** "The stronger claim that such passage must occur is refuted by the rival and the blocked rule." [ST-B056-005].
7. **"One bit is exact at this cut."** (`silent-seed-01a2915b/Study.md` line 62). Joins the role bit, the fork mark and step 9.
8. **Selection alone cycles.** "Repeated finite selection alone is periodic. Unbounded growth enters through the range of the attached directions." (`Study.md` line 135).
9. **One question sorts every count.** "None of those transformations alone licenses discarding the ordered derivation when its origins, cost or signed return can be queried." [ST-B055-010].

## Routes that failed

- "A zero junction forbids passage": falsified by the eight-contact word. "Passage must occur": refuted by the rival word. [ST-B056-001] [ST-B056-005]
- One fixed-width signed program as the whole language. [ST-B053-001]
- A checkpoint that stores the reply: two pairs both give "is", then differ (`rust-lean-review-01a288cc/README.md` line 20).
- Matching single replies to transfer joint silence: equal replies, wholes identity and T⁴ (`silence/README.md` lines 9 to 14).
- One step always suffices: false once the swap D is added; three are needed (`native/Results.md` line 98).
- One fixed two-sided word action for a stateful example. [ST-B055-004]
- History as the generated question: under XOR, appending bb changes nothing; the signed return adds 2 modulo 9 (`word-spectrum-01a288cc/README.md` line 51).
- 56 rules to one with no added law. [ST-B055-009]
- A private sort key as tie-break: it adds a forbidden observable (Blueprint line 305).
- Deterministic selection as progress: a known reply "can be committed forever" (Blueprint line 363).

## The open step

- **Which interaction occurs.** The algebra fixes what may replace what. "The same static comparison and transition relation admit a history that stops and a history that continues" (Blueprint line 303).
- **Who acts.** No anonymous deterministic rule is obliged to name one of two swapped senders [ST-B056-006]. Limit: abstaining is allowed.
- **How a choice is made.** Exact at one seed: six comparisons, one bit, one `change` [ST-B056-001]. Limit: 16 reachable states; access to the bit and admission of the contacts are supplied. The blueprint's ranking rule is adopted for testing; the same replies give three future supports under three policies (Blueprint line 349). Limit: 6,075 cases.
- **What starts it.** A third question after the law and the selector: "What causes an invocation?" (Blueprint line 303). No answer.
- **The fork** keeps all nine pairs because nothing is assumed about how an agent chooses [ST-B053-002].
- **Growth.** Unbounded futures need exact directions and a supplied coupling; finite precision removes them [ST-B056-002] [ST-B056-003].

## What stays open

- "Which contacts are physically available, which carrier roles travel with them, and which projective outputs are actually fed back are the outstanding admission questions." (`Study.md` line 139)
- "Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?" (Blueprint line 298)
- Universal execution, unrestricted discovery and machine-independent conformance "remain unestablished" (Blueprint line 18). [ST-B056-010]
- The compiler back end is unverified. [ST-B055-003]
- "The question of why a particular observation should be selected remains." (`silence/README.md` line 14)
- H(d)=2d+1 is not closed in Lean for all d [ST-B054-004]. P against NP stays unresolved [ST-B054-003].

## Changes to the thread

1. **3.9 and gap 7: too weak.** Add: "For one law and one observation the state count is set by the permitted actions: 2, then 3, then infinite, with N+1 states at horizon 2N [ST-B053-005]. For signed words under a fixed menu it is 2^(1+r), and a second menu costs rank(A ∪ B) − rank(A) bits [ST-B055-001]. Widening the list can force back a distinction already merged."
2. **3.11, item 3, and row 5 of section 1: add the general form.** "If σ swaps two senders and fixes their view, f(v)=f(σv)=σf(v); no anonymous deterministic rule must return exactly one. Abstaining stays possible [ST-B056-006]. Checked on 6,075 cases with 416 ties [ST-B056-008]."
3. **3.11, Status: the weak form is built, and the open step is three questions.** "Under an explicit finite law one machine realizes every generated query with n bits [ST-B056-009]; a refusing law on the same bank realizes none [ST-B056-007]. What can happen, which is chosen, and what causes an invocation are separate."
4. **3.11, My reading: add a case and a limit.** "Silent-seed selects an eight-contact word with six comparisons, one kept bit and one paid step; zero paid steps fail [ST-B056-001]. A zero junction relays but need not [ST-B056-005]. Finite selection alone is periodic [ST-B056-002]."
5. **3.12: silent on compiling.** "Equality under a declared boundary is not equality under substitution. A fixed-width signed program cannot run every exchange program [ST-B053-001]. Composing needs exactly one more bit [ST-B055-005]."
6. **3.13: add** "Pooling answers hides who holds them: 81 patterns, 7 bits (Blueprint line 246)."
7. **3.7: "three times" becomes four.** "These four statuses are independent of the four named charge profiles." (Blueprint line 94). Add the no-constant condition of step 3.
8. **3.9: add the renewed promise:** 1+floor((h+1)²/4) windows [ST-B056-002].
9. **Section 1, item 5:** the sum at a crossing is also the one productive rule left of 56, under an added law [ST-B055-009].
10. **Gap 9:** of 209 reference entries, 23 are tagged Derived and 9 Input (my count of the tags in `language-reference-01a288cc/Reference.md`).

## Joins to other families

- **forcing** (axiom, execution, computation, transfer, grouping): steps 5, 7 and 9 rest on the December 12 exchange law, a proposal [ST-B053-003].
- **The D and F register:** F18 to F22, D6, A1, A2 and R1 are taken as supplied; step 16 answers the weak part of F22.
- **endogenous-01a2915b:** its closure obstruction stands on its own restriction (`Study.md` line 13).
- **Observatory-01a289a3:** steps 11 and 12 use its calculations.
- **The fork and next-interaction studies:** steps 14 and 15 have the form of their results.
- **P against NP:** one indexed extract puts the ternary exchange problem in polynomial time exactly if P=NP; no proof in this slice [ST-B054-002].
