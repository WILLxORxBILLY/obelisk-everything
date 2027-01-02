# Audit 2: M1 to M7, U1 to U6

Independent audit, 2026-12-26. "Checked" means I ran it or proved it here. "Judged" means I reasoned it out.
The files under test and the repository were not changed. My files are listed at the end.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| M1 | holds | True for any start, once signs and both orders are given. |
| M2 | holds | True for any start and any part. "Drives" is shorthand for an identity. |
| M3 | holds | True on one pair, with "each pair performed once ever". |
| M4 | holds with a change | On one pair only. The quarter turn is put in by hand for each single meaning. What is proved is that mixing meanings keeps it. |
| M5 | fails as worded | The formula is right. It is quantum evolution only without a preferred axis. The generator is not saved: it is the start. |
| M6 | holds with a change | The list leaves out "each pair once ever". Without it M2 to M4 fail. |
| M7 | holds with a change | The narrow sentence survives my search. But the core already proves "the sum is constant, so S is one fixed generator". |
| U1 | holds | It also needs far less than it assumes. |
| U2 | holds with a change | The term-by-term theorem is right. The run itself does not evolve like a quantum system, and the quantum part sits in the sign rule. |
| U3 | holds | A direct consequence of M1 and M2. |
| U4 | holds with a change | The argument is sound. Its key condition is close to the exponential law in other words, and the run does not meet it. |
| U5 | holds with a change | Needs one more condition to reach "the first pair alone". Condition 1 carries the result. |
| U6 | fails as worded | The list leaves out at least six premises. |

## 1. Rerun (checked)

- `Motion.lean`, `AnySystem.lean`, `Chance.lean`: exit 0, no `sorry`, no `native_decide`, no axioms of their own. Axioms used: `propext`, `Quot.sound`.
- `sim.py`, `attack.py`, `quantum.py`, `force_table.py`, `timerule.py`, `chance.py`: same results as claimed. All four `.obl` files are rebuilt byte for byte, exit 0, same output.
- The `.obl` checks add no independent evidence. Python measures the columns, and Force only reads them.
- Small error: `motion_force.obl` says "Every start of two or three items". It holds all 36 two-item starts, but only 72 of the 216 three-item starts (the third item is always +is or +both).
- `quarter_turn_forced` proves only that S^2 < 0 when S is not nothing. Its comment claims more: "two rounds always reverse", "a quarter turn each round", "from every start". I proved the rest (`MotionExtra.lean`: `right_angle`, `reverses`, `never_stops`, `moves_needs_total`), so the claim itself is safe.

## 2. Is the Lean run the project's process?

**The schedule: yes.** The project says: "every positive comparison among existing items is performed once" (`deep-pass-20261222/tools/start_memory_check.py:2`) and "Each round performs every selected ordered pair of distinct existing items not yet performed" (`open-questions/FORMULATIONS.md:72`). I built every item as an explicit derivation tree, performed each pair once ever, and got the same items as "start + all traces of the round" (24 random starts, 3 rounds). So a round number is the depth of the derivation. That needs no clock.

**Three things are added.**
1. **Signs.** The project's items are unsigned profiles, and its trace has profile u + v. Its own counts from the two-item start are "1, 1, 0, then 1, 1, 2, then 5, 5, 2, then 21, 21, 50" (`MEASURE-FROM-THE-PROCESS.md:11`). No total is kept there. The claims admit this (M6).
2. **Who keeps the trace.** See M6.
3. **The start.** "The project's own start {is, isn't}" is too strong. `STATE.md:45` lists the start as open: "does the bare frame begin with one item for every nonzero meaning, or with fewer (the minimal two items)?" The signs of the start items are also a choice.

No Lean definition builds in M1 or M2. `br` is tied to the word product by `word_is_bracket`.

## 3. M1 to M7

**M1. Holds (checked).** 525 random starts on one to three pairs, with items that mean nothing, copies and opposites, under three sign rules. The reason is simple: every pair is performed in both orders, and the two traces cancel. It even holds after every single step if each pair does both orders together. It fails if one order comes first: after one act, {is, isn't} has total (1, 1, 1).

**M2. Holds (checked).** Same runs, with random parts made of several start items. In `General.lean` I proved M1 and M2 for any operation that distributes over adding and gives nothing on (P, P). No associativity, Jacobi rule, words or qubits are needed. So M1 and M2 are facts about bookkeeping in both orders. They carry no physics.
"Drives" is acceptable if it means "S and the last news fix the next news". Two cautions:
- S includes the part itself. A part moves only because of the rest.
- The motion is a net count that vanishes beside the number of items. For the two-item start, the net news in round 7 is 8 among 7.9 x 10^27 items.

**M3. Holds on one pair (checked).** On two pairs S^2 is not a number and the rule fails, with real signs too (19 of 33 moving parts neither reversed, repeated nor died).

**M4. Holds on one pair, with a change.**
- *Is the premise the conclusion?* Partly. "All three square to -1" says that each meaning alone acts as a quarter turn. The theorem adds that any mixture still does, because other words anticommute. That is a real step, but a short one.
- *It fails on two pairs* if step 28's quaternion rule is used on each pair. Smallest case: is-is, plus a probe isn't-nothing and its opposite. S^2 = +1, and the news repeats every two rounds instead of reversing.
- *The start must have a preferred axis.* A start with as many of each word as of its opposite has S = 0, and nothing ever moves (`balanced_still`, Lean). The older study says the same: "A nontrivial motion needs a choice of control or preparation that distinguishes a direction." (`3-studies/otherness/earlier/forcing/dynamics/README.md:69`). So "no preferred axis" holds for the sign rule only, never for the whole situation.
- *With the signs of step 8* (X^2 = Z^2 = I) the two-item start gives S^2 = +2 and no quarter turn.
- The news also grows by the size of S each round (root 2 for the two-item start), so it is a turn and a stretch.

**M5. Fails as worded.**
- *The formula* is right for both sign choices (checked). It is the standard expansion of exp(tS/2) A exp(-tS/2).
- *"The usual quantum evolution" is false with real signs.* Smallest case: {is, isn't}, real signs. S^2 = +2, exp(tS/2) does not keep size, and the part grows 143-fold by t = 4. The author's script tested only the quaternion case.
- *The weight carries the time law.* t^n / n! is the exponential series. With weight t^n the sum is a different function, and it diverges for this start from t = 0.71.
- *The ledger reading is not fair.* S is the signed content of the start. By choosing the start, S can be any whole-number mixture. So the generator is not derived. It moves from the line "a generator with a time" to the line "the start", which the project lists as open.
- *Strongest true version:* once a signed start is given, no further generator needs to be named. Still supplied: the signed start, the sign rule, who keeps the trace, and the time weights.
- *A more natural route to the same formula* (checked): if every positive pair is performed again and again at a constant rate, the part follows exp exactly, with no n! put in. But that is another process ("again and again", not "once"), and the rate is a supplied clock.

**M6. Holds with a change.**
- *Missing premise: each pair is performed once ever.* "Present state only" does not give it. A rule that sees only the present items cannot see which pairs were already performed. If every positive pair is performed again each round, M1 still holds, but M2 to M4 fail. Smallest case: {is, isn't}, no preferred axis. The news turns by 54.74 degrees each round (arctan of root 2), not 90, and never returns exactly. How "once" sits with decision 4 ("Present state only") is a question for the project (judged).
- *Who keeps it* (checked on 32 moving starts): target gives +, actor gives the opposite turn, and one trace shared by both parents gives no motion at all.
- *Do the sources say the target keeps it? Not directly.*
  - For: F18, "the target is unchanged; if they compare positively, it changes by a", and `PairLaw.lean:214-226`, where a trace is one step deeper than its target j.
  - Against: the project's own check gives a trace two parents, `parent = {i: (…, …)}  # trace i came from base items` (`tools/symmetry_premise_check.py:16`), and `FORMULATIONS.md:53` speaks of "its parents' classes". With two parents nothing moves.
  - The project also warns: "The process adds new trace items instead of rewriting targets." (`SYMMETRY-PREMISE.md:79`).
  So this premise decides whether there is any motion. It should be in the ledger. It looks like the ledger's orientation bit (step 47), used once for everything.

**M7. Holds with a change.** I found no link to the trace process in `framework-20261223`, `deep-pass-20261222` or `beal-pickup-20261223`. But the mechanism is already in the collection, and on branch `modest-ramanujan`:
- `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/Games/Commutator.lean:52-54`: "Every agent moves by the commutator with the sum `S` of all of them. `total_still`: `[A, S] + [B, S] + [C, S] = [S, S] = 0`: the sum is constant, so `S` is one fixed generator and every agent is conjugated by the same `e^{tS}`." This is M1, M2 and M5 for three agents with real signs, with the motion assumed instead of run.
- `3-studies/otherness/earlier/forcing/dynamics/README.md:49-57`: the same formula, T_t x = U(t) x U(-t) with U(t) = e^{tK}, and a unique generator K.
- `STATE.md:45`: "From the minimal start the shares flip between two values each round". This is a two-round rhythm in the unsigned counts.
What looks new is that the run produces the motion that `Commutator.lean` assumes.
Wording: the project says "There is no clock here, and none is missing." (`MEASURE-FROM-THE-PROCESS.md:13`). `Motion.lean` calls M3 "The clock". "Rhythm" would be safer.

## 4. U1 to U6

**U1. Holds (checked).** The hypotheses have real models. `Models.lean` builds one inside Lean (one pair, every word squares to -1) and applies `run_is_evolution` to it. For two and three pairs I checked the rules on exact matrices in Python. A Lean model for two pairs did not finish in a minute.

**U2. Holds with a change.**
- *The theorem is right.* My own code agrees on 30 random systems, on one to three pairs.
- *The run is not the evolution.* It adds up the terms A, dA, ddA, ... with weight 1. Smallest case: H = Z, probe X. After three rounds the probe's total is exactly 0, then X again. A quantum evolution keeps its size. "The first n + 1 terms of the evolution" is true only of the terms before the weights t^n / n! are put on.
- *Do the signs already contain quantum mechanics?* Largely yes. The words iW with this product are the standard basis of the qubit algebra. That "every H generates a motion" is what that algebra says. The process does not care: with real signs the same process gives motions that are not quantum. On one pair, S x D is also the classical turning of an arrow about an axis.
- *Is the rule consistent? Yes, but not as a rule on words alone* (checked).
  - Traces of other words stay in the family on one to three pairs. Products of silent words do not: (iX1)(i1X) squares to +1.
  - On two pairs, 16 square rules fit associative words, and none has every word squaring to -1. The rule works only because i is in it: iXX = -i (iX1)(i1X).
- *Is it step 28 on two pairs? No.* Step 28 is about one pair. On two pairs all 16 rules pass "no preferred axis", so that condition selects nothing. Step 28 taken pair by pair makes only 6 of 15 words square to -1. `PUSEY.md:8` says the same.
- *A better reason for the rule (proved in one line):* if all words have the same square s (+1 or -1), and traces of other words are words, then s = (PQ)(PQ) = -s·s, so s = -1. This replaces "no preferred axis", for any number of pairs.
- *What the process adds:* a way to get nested commutators with a fixed total by counting pairs, and "the start is the system" for whole-number couplings.
- *What is missing for quantum mechanics:* where i comes from, states, chances of answers, what happens after an answer, couplings that are not whole numbers, and time.

**U3. Holds (checked).** Proved in Lean for every size (`two_totals_fix_it`). The negative half has two-item examples: {is*, isn't} against {is, isn't*}; {is*} against {is*, isn't}; {is*, isn't} against {is*, -isn't} (* marks the part). It follows at once from M1 and M2, so it is not a separate result. "Evolves" here means the part's net total only.

**U4. Holds with a change.**
- *The argument is sound* (judged step by step; its pieces checked). Small gaps: it needs the series to add up for every system, it uses couplings scaled by fractions, which the process does not have, and c = 0 must be excluded.
- *Condition 2 is not needed for the shape.* Condition 3 alone gives a(x) a(y) = a(x + y), so a_n = c(t)^n / n!. "No moment is special" only makes c(t) = ct. Checked: the crooked clock c(t) = t^2 passes "products survive".
- *Is it the conclusion in other words? Close.* Written on the gaps, condition 3 is the defining law of the exponential. Conditions 2 and 3 together are the usual definition of closed quantum evolution: a smooth motion that keeps products. It is a true uniqueness theorem with a strong premise.
- *The run does not meet condition 3* (checked). Its own round map A + dA does not keep products. So this comes from outside the process. Comparing it with step 44 is an analogy.
- On one pair, "not forced" is right. The surviving rules turn about the same axis at a rate not proportional to the coupling.

**U5. Holds with a change.**
- *Lean:* right. It proves that a rule adding over every three-way split is proportional.
- *Missing condition:* the same f with and without an idle second pair. Counterexample (checked): use the cubic rule for one pair alone and the share for two or more. Every condition holds at each size, and the first pair alone still has the cubic. So "also for the first pair alone" needs: *an untouched second pair does not change the weight.*
- *Is "depends only on the share" the conclusion in other words? No, but it carries the result.* It allows any f, and f(x) = x is then a real conclusion. But the share is already the squared overlap, so the quantum geometry is in it. Without it (share^2 divided by its sum over the set asked), conditions 2 and 3 hold and the result fails.
- *Framework support for condition 1: none found, and no contradiction.*
  - Step 46 uses the finite group of turns. That group does not relate all record-and-question pairs with the same share (judged). Step 19 only restates condition 1 as a symmetry.
  - Step 41 says weights are "supplied everywhere between". U5 replaces that with condition 1. It does not remove the supply.
  - `PUSEY.md:194`, "The answer must depend on what is measured with it", is about fixed answers, not weights. Quantum weights do satisfy condition 1. But condition 1 should not be presented as natural to the framework.
- *Weaker premise that also works:* if idle pairs multiply weights, f(xy) = f(x) f(y), then f is a power, and f(x) + f(1 - x) = 1 leaves only x.
- *Already in the repository?* Not this theorem. Related: `forcing/reconstruction/README.md:3` (transition probabilities fixed, given pooling); `minimum-recovery/from-otherness/README.md:63` ("an empirical assumption, not a logical consequence of difference"); and one table row in `6-older/.../deep-pass/W4/C11-attack.md:87` citing "Gleason-type theorems from Cauchy's equation", used for another problem.

**U6. Fails as worded.** Left out of the list:
1. **After an answer.** "The record becomes the answer" and "the record stays as it was" give 1/2 and 1/4 for "yes to X, then yes to X". U5's conditions do not choose.
2. **How systems combine.** Joint words i(P x Q) are not traces of single-pair words. They have to be in the start. That independent records multiply is assumed in CHANCE.md.
3. **States.** What a sharp record is, and the overlap that defines "share".
4. **"Products survive"**, U4's key condition.
5. **"Exactly one answer happens"**, and that weights are never negative.
6. **The same rule with an idle second pair** (U5), and each pair once ever (M6).
Also:
- "A second pair forces i" is not independent here. "Every word squares to -1" on two pairs already contains i. The sister report's version needs its own premise, "if every turn acts on the signed words" (`PUSEY.md:8`), and is marked there as not rechecked.
- The process gives whole-number couplings only.

## 5. The single most serious problem

**The step from the process to quantum mechanics is carried by what is put in, not by the process.** The sign rule contains i and the qubit algebra. The start contains the generator. The weights t^n / n! contain the time law. With real signs, the same process gives non-quantum motion. With a trace that has two parents, as the project's own scripts record it, it gives no motion.

## 6. Strongest statement that holds

> Take any finite list of signed words in which other words anticommute and silent words commute. Perform every positive pair once ever, in both orders, and let the target keep the trace. Then the signed total S never changes, and what is new in any part is half the commutator of S with what was new the round before. So a part's net history is fixed by S and the part's own total. On one pair with all meanings squaring to -1, every part that moves turns by a right angle each round and never stops. If the terms are also spread over time so that products survive, on two or more pairs, the spread must be c^n / n!, and with every word squaring to -1 the result is the qubit evolution under S.

Supplied: the signed start (which is S), the sign rule (which contains i from two pairs on), the target keeping the trace, "once ever", "products survive", and the unit.

## 7. Not checked

- The Lean proofs on the two branches, and the sister report's Lean claims about i.
- The TIME.md and CHANCE.md arguments in Lean. I checked them by hand and numerically.
- A Lean model of the rules on two or three pairs.
- Zip files and Billy's Drive. "Not found" means keyword searches of the folders named above.
- Outside literature: one search, titles and abstracts only. arXiv 2408.00081 and 2603.08373 classify which qubit algebras a set of words generates, so that side is known mathematics.

## 8. Files here

- `indep.py`: own run from the definitions, with derivation trees and exact sums (M1 to M3, U1).
- `attack2.py`: once or again, order, who keeps the trace, no signs, size of the motion, balanced start.
- `attack3.py`: sign rules on one to three pairs, real-sign evolution, U3 examples.
- `attack4.py`, `attack5.py`: U2, U4, U5, U6.
- `General.lean`, `MotionExtra.lean`, `Models.lean`: own proofs. All exit 0, no `sorry`.
- `copy/`, `copy2/`, `copy3/`: reruns of the files under test. Only paths were changed.
