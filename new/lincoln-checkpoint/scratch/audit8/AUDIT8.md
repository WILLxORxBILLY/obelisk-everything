# Audit 8: F22.md (R1 to R4, "What this settles")

Independent audit, Dec 26, 2026. Nothing in the repository or in `f22/` was changed. Copies are in `audit8/copy/`. Checksums of the originals are in `audit8/orig.md5`; I compared them again at the end and all matched. `git status` in the repository is clean.

Marks: **checked** = I ran it. **hand** = I worked it out without a machine. **judged** = my reading of the register.
`SPEC/` = `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. `BP` = `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md` (the copy in `3-studies/obl-language/` is identical).

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| R1 | holds | Lean is right and says what the English says. It is not vacuous. |
| R2 | holds | Reran it, and checked it a second way. The `.obl` file really tests the law. |
| R3 | holds, and more holds | The record of 2^n entries is the shortest for **every** n ≥ 2, not just 2 and 3. I proved in Lean that it needs at least 2^n − 1 entries. |
| R4 | holds, with a change to the argument | In Lean I proved that every word with blanks asks the same question as some record, on any table. So the questions are exactly ONE.md's. "The words with y after every item are the even words" is loose. |
| Settles 1: "the weak reading of F22's note … by a law made only of F18's turns" | **fails as worded; holds with a change** | It drops R1's premise. The smallest table where all three items are other to each other is a counterexample under F22's own "probes = items of U". The law is more than turns. The record is a stored program, not a trace of enacted acts. |
| Settles 2: "answers the first two parts of the blueprint's surviving question" | holds with a change | It answers a different encoding (record plus ask), not the blueprint's table protocol. The overhead is now settled: Θ(2^n). It does not keep E: F9's price and mechanical equality are lost. |
| "No stored answer table" (in the one-line summary) | holds with a change | No *answer* table is stored. But something must be stored and replayed, and for "all of n" it is exactly 2^n entries, as long as the table. |

**Most serious problem.** The record h is not a trace of enacted interactions (F20). It is a program, and the law is its interpreter.
- Recording an item enacts nothing.
- All the acts happen when y arrives: 2L turns, half of them by y. They are not in h.
- The asking y must not be added to h, or later answers go wrong.
- R4's own equivalence (proved here) shows that a record is ONE.md's "word with blanks" written another way. ONE.md:28 said that such a word "does not answer F22's note as written … That is a program with blanks, not one trace h." The blanks have only moved into the law.
- Together with the dropped premise (settles line 1), this makes "settles the weak reading … by a law made only of F18's turns" overstated.

## Strongest version that holds

**Law L\*** (supplied, deterministic, no choice; D7 is met):
- "record c": c is appended to the record.
- "ask y": a copy of y goes through the record in order. Each recorded item turns the copy (F18), then y turns it. The reply is "is y other to the copy?". The record is left unchanged.

**Theorem.**
- *Start items silent to each other.* Every constant-free query built with `other` and `change`, nested to any depth, has a list h of start items with Q_h(ask y) = q(y) for every y. This holds on any table of any size. h is built from the term alone; no case is evaluated. [Lean, `every_query_is_a_record`; non-vacuity in `audit8/my/R8.lean`]
- *Other starts.* The same holds exactly when no joined part of the start is a single pair whose three things (a, b, a + b) are all asked about. [ONE.md's rule, carried over by `word_is_record`; the rule itself is a written proof plus checks]
- *Cost.* "All of n" needs at least 2^n − 1 entries [Lean, `all_of_n_is_long`]. For n ≥ 2 it needs exactly 2^n [hand, plus complete search for n = 2, 3, 4]. Every constant-free query on n silent items has a record of fewer than 5·2^n entries [hand; checked on random queries up to n = 6].

**What it shows.** This is a weak-reading realization in F22's sense: "for each q there exists a law and an h with Q_h ≅ q under an encoding of probes as continuations" (`SPEC/F22/text.md:16`). The encoding is y ↦ ask(y).
- It is better than the blueprint's in two ways. One law serves every q and every table. y arrives as itself, with no finite ordered X and no index.

**What it does not show.**
- That h is a trace of turns.
- That the law is made only of turns.
- That F9's prices are kept.
- That the trace may grow by the asks.

## 1. Rerun (checked)

- `Record.lean`: compiles in 1 s, Lean 4.15.0 core. No `sorry`, `axiom`, `native_decide`, `extern`, `implemented_by`, `unsafe`, `partial`. `#print axioms`: `follow` [propext]; `every_query_is_a_record` [propext, Quot.sound]; `update` none.
- `rec.py` (paths pointed at my copies): same six lines as claimed, e.g. "three silent items: 128 questions … longest record needed 9".
  - The chain a-b-c search stops at 10^6 states, but its count (80) equals the rule's.
- `pattern.py`: all of n for n = 1 to 10 is True; the shortest are abab and abacabac; n = 4 is "none with 10 entries or fewer".
- `rec_obl.py` rebuilds `record.obl` byte for byte. Running it gives:
  - `record.obl`: exit 0, 8 judgments; the output is identical to `record.json`.
  - `bad1.obl` (y never acts): exit 2.
  - `bad2.obl` (one record cut short): exit 2.
- `obelisk-lang` turn: `turn(a, x)` takes the first argument as actor (`rust/src/engine.rs:1749`, `obelisk-core/src/lib.rs:58`). For one turn the order does not change the value anyway: T_a(x) = x + a = T_x(a) when B(a,x) = 1.
- My own controls on `record.obl` (`audit8/my/`):
  - `ctl1.obl` changes the first entry of one record for y1 (b to a): exit 2.
  - `ctl3.obl` flips one wanted coefficient: exit 2.
  - Two other changes I tried made no difference, and that is correct:
    - swapping b for a inside "ab" for y1, because from place 1 both lead to place 2;
    - letting y act before the item in every step, because the first act of y on y and the last act of y on the copy never change "is y other to the copy".
  - So within a step, the order "item then y" does not matter for the answer.
- The stand-in core: `obelisk-lang` runs on it, not on the real `obelisk-core`.

## 2. Do the Lean and the `.obl` say what the English says? Is R1 vacuous? (checked)

- **`every_query_is_a_record`** says: given the three laws and mutually silent start items, for every `Query` (input / other / change) there is h with all entries start items, and `∀ y, Q h y = q.val y`.
  - h comes before y.
  - y ranges over all of V, start items included.
  - `carry` is "item turns the copy, then y turns it". `Q h y = B y (carry y h y)`: y is both the actor and the thing compared, and the copy starts as y.
  - That matches the English. It does not say anything about lengths, and F22.md does not claim any for R1.
- **Not vacuous** (`R8.lean`, checked):
  - `wLaws`: a 64-element model with the three laws, no axioms.
  - `start_quiet`: three items a, b, c silent to each other.
  - `every_reading`: for each of the 8 reading patterns there is a y with it.
  - `not_vacuous`: the theorem instantiated there.
- **`update`** only unfolds `carry`. It says nothing about the F22 state (see 3.5).
- **`record.obl`:**
  - The comments say what the file does. The language runs the turns, and Python supplies only the records and the wanted answers (as coefficients).
  - It checks 8 things y, one for each reading pattern. Lean covers all y.

## 3. Against F20, F21, F22 and D7 (judged, with checked facts)

**3.1 Is a list of start items a trace in F20's sense?** Only in a weak sense.
- F20: "A trace is an ordered collection of enacted interactions" (`SPEC/F20/text.md:2`). Its free monoid is "over admitted actions" (line 4).
- If "record c" is an admitted action, a list of them is a trace. But recording enacts nothing on anything: before y arrives there is nothing for c to turn.
- What is enacted happens at the ask: 2L turns, with L of them by y, in the order h gives. Those acts depend on y and are not in h.
- F18 itself says the turn is "not yet a law: nothing so far says which turns may occur, when, or what record they leave" (`SPEC/F18/text.md:22`). L\* fills that gap with "store now, run later".
- **R4 makes this exact** (`word_is_record`, `record_is_word`, Lean, checked).
  - A record is the word with y after every item.
  - Every word with blanks asks the same question as some record, on any table and any start.
  - So "a plain record under this law" and "ONE.md's word with blanks" are the same thing in two notations. ONE.md:28 itself said the word with blanks "does not answer F22's note as written".

**3.2 Is "y arrives and is carried through the whole record" one interaction?**
- D7 allows it as a law: "The law must be a function of (record/trace, interaction) with no unspecified choice" (`SPEC/D7/text.md:38`). L\* is such a function.
- But it is a macro: one ask runs a program of 2L turns read from storage. That is an interpreter.
- AUDIT7 (section 5, "Counting shows the gap") already said that one carried copy cannot hold enough, so "the word must be stored and replayed, and that is another law". L\* is exactly that law.

**3.3 Is the law doing the work that the stored table did?** Partly. The storage moved, it did not go away.
- Blueprint: the encoder evaluates q at every case and delivers the bits; `ask(i)` looks one up (`BP:292`).
- L\*: the compiler turns the term into a list, without evaluating any case; the ask runs the whole list on y.
- Real gains:
  - no finite ordered X;
  - no index for y;
  - one law for every table.
- Real costs:
  - an ask takes 2L turns, up to 2·2^n for "all of n", where the blueprint takes one lookup;
  - the record must be read in full, in order, at every ask.
- The blueprint's own warning applies equally: "This construction deliberately spends complete access to the table … It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly" (`BP:296`).

**3.4 Further continuations after y.** F20: "Extending a trace by an action gives h' = ha".
- If the ask is an action that extends h, later answers break.
  - Lean `first_asks` and `second_spoiled`: items a, y, z, each other to the other two. The record [a] asks "a" correctly for all three. After the asker z joins the record, the next asker y gets 0, though a reads y as 1.
  - `again.py`: after the asking y joins, answers to the next z are wrong in 4/16 (a), 72/256 (a xor b), 104/256 (a and b) and 72/256 (a or b) cases.
- So L\* needs two kinds of action, "record" and "ask", and the ask must leave the record alone. This is the blueprint's own load/ask split ("preserving the filled table", `BP:292`). F22.md does not list it.

**3.5 F22's state update.**
- With a = record c, Q_{hc}(ask y) = Q_h(c, ask y) holds by definition. With a = ask y, it holds only under the rule in 3.4.
- Two records for the same query are not the same state (checked). "a" and "aa" both ask "a". After one more "a", they ask "a" and 0.
  - So the F22 state of h is finer than q. It is "where the copy is", for each reading pattern.
  - This is allowed by F21. But it means Q_h ≅ q holds only on the one-step ask continuations, which is what the weak reading asks.

## 4. Is it new? (judged, with quotes)

**The blueprint's surviving question in full** (`BP:298`): "A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?"
- **"the encoding"** is the blueprint's table-and-ask protocol. `BP:296` says the construction does not "establish that the positive-crossing law can implement this protocol". F22.md does not implement that encoding. It replaces it with another one. That is a fair reading of the intent, but F22.md should say so.
- **Which interactions:** F18 turns, plus five things that are not turns:
  1. a copy of y;
  2. y kept;
  3. y acting;
  4. storage of the record;
  5. replay at every ask, with asks not recorded.

  F22.md lists only items 1–3.
- **Overhead:** now settled.
  - Θ(2^n) for the worst query. "All of n" needs at least 2^n − 1 entries for every n (Lean), and exactly 2^n for n ≥ 2 (hand plus search). Every query needs fewer than 5·2^n.
  - F22.md gives only the upper bound for one family.
- **Selection rule:** none inside the law, since the record fixes the order. The record itself is chosen offline by a compiler that knows q, which is the same role as the blueprint's encoder.
- **Required E** (`BP:66,75`: syntactic, extensional, mechanical, trace, resource, contextual): not addressed.
  - Extensional equality holds for every y.
  - Repeated asks hold if asks are not recorded.
  - Resource is not kept. F9 prices AND of n readings at n − 1 changes ("Cost 1 per `*`", `SPEC/F9/text.md:25`); here it needs 2^n entries, and that is proved to be necessary.
  - Mechanical equality (F14: "Same behavior under every authorized continuation", `SPEC/F14/text.md:7`) is not kept between two records for the same q (3.5).
  - The equality level is exactly what `obl-blueprint-20261220/outside/FINDINGS.md:48` asks for: "Weak realizability is conditional on an admitted model, probe-to-continuation encoding, and equality level."

**Against enactment-3e80** (`3-studies/exchange-and-witnesses/enactment-3e80/Proof.md`).
- Line 5 fixes "**one** encoding of probes independent of the target". Line 37: "Q_h(gᵢ) = B(gᵢ x,s) = B(x,i)". Line 41: "simultaneous weak F22 realization for recursive otherness on original probes".
- There, h really is an enacted trace of turns reaching a state x, and probes are words of turns. That is closer to F20/F21 than L\*.
- But it covers `other` only. `change` needs extra comparison vertices (line 47: "d = rank([D; T]) − rank(D)").
- What F22.md adds:
  - `change` with no extra vertices;
  - y unencoded;
  - one law for every table.
- What it gives up: h is no longer a trace of turns.

**Not found in the collection** (searched: the register, blueprints, `3-studies`, `2-core-and-proofs`, `framework-20261223`, `deep-pass-20261222`, by keywords):
- R1 in this form;
- the 2^n − 1 and 2^n bounds;
- the 5·2^n bound.

## 5. R1 to R4 attacked

**R1** (checked). Lean, non-vacuity, and the reading in section 2.
- The records the proof builds can be long. A single reading gets [c, c, c, c], where "c" alone works. Nothing claims otherwise.

**R2** (checked).
- `rec.py` reran.
- Independently, `n4.py` uses only the three-place rule below, not `rec.py` or `rule.py`. It gives 128 questions, longest 9.
- Distribution of shortest lengths 0..9: 1, 3, 3, 12, 16, 19, 32, 19, 4, 19. Average 5.72 entries, about 9.1 bits at log2 3 per entry, against a 7-bit answer table.
- The four named records are reproduced by `rec_obl.py`.

**R3** (checked and hand).
- **Three places.** With silent start items, the copy of y is in one of three places. Place 0 means the copy is still y; the answer is "not at 0".
  - An item that reads y as 1 moves it one on. An item that reads 0 swaps places 1 and 2.
  - This is `Record.lean`'s two bits renamed: (1,0), (0,1), (1,1) = 0, 1, 2.
  - `dial.py` checks it against bare F18 turns: 20,000 random cases, 0 mismatches.
- **Why the pattern works.** The ruler record is the tour of the n-cube's corners in Gray-code order.
  - Each recorded item steps to a neighbouring corner. The answer, written mod 3, is a signed count of the corners the walk visits, with each end counting ½ (= 2 mod 3). The visit formula: 3,000 random records, 0 mismatches.
  - "All of n" needs every corner counted equally. Any closed tour that visits each corner once does this. Random tours for n = 2, 3, 4 all work. The ruler records also work in a bare simulation for n = 1 to 7 (`ruler_bare.py`).
- **Lower bound, Lean** (`audit8/my/Bound.lean`, `all_of_n_is_long`, axioms propext, Classical.choice, Quot.sound).
  - Take n items silent to each other, and a y for every pattern of readings. A record that asks "all of n" for every y has length ≥ 2^n − 1.
  - Proof: the place after L entries is a sum of L + 1 sign patterns mod 3. "All of n" needs all 2^n patterns, by halving on the last item.
- **Exactly 2^n for n ≥ 2** (hand). With 2^n − 1 entries, each corner would be visited once, so the walk is a path through all corners. Its two ends count 2 and its inner corners count 1. Since 1 ≠ 2 mod 3, the counts are unequal, which "all of n" forbids.
  - For n = 1 the record "a" (length 1) works, and pattern.py agrees.
  - Complete search confirms 4, 8, 16 for n = 2, 3, 4. For n = 4, a search from both ends finds no record of 15 or fewer (`n4.py`).
- **Every query** on n silent items: walk the Gray tour and add side steps (v to w and back) until each corner's count is right. Each corner needs at most two side steps, so fewer than 5·2^n entries. Random queries for n = 2 to 6 all worked; the longest was 228 for n = 6.
- **Known mathematics.** The record is a program over S3: a width-3 permutation branching program with fixed instructions "turn" if yes, "swap" if no.
  - Barrington, Straubing and Thérien, *Non-uniform automata over groups* (1990), is the usual source for "AND is exponentially long over such solvable groups". I took this from memory and a search snippet, not the text.
  - The 2^n − 1 bound above stands on its own.
- **So R3 is true, and its "Upper bound only for larger n" is too modest.**
- R3 also means **F9's price is not kept**: the cheapest nonlinear query (one `change` per extra reading) costs as many entries as the whole answer table has bits.

**R4** (checked).
- **Reduction, Lean** (`R8.lean`, any table, any start, any V):
  - `record_is_word`: a record is the word with y after every item.
  - `word_is_record`: every word with blanks (`some c` = c acts, `none` = y acts) asks, for every y, the same question as the record `rec' w`.
  - The key step is `five`: c recorded five times, with y after each, acts on readings like "y, then c". This is because T_y T_c has order dividing 6.
  - So records ask exactly the questions of ONE.md's journeys, and ONE.md's rule carries over. "If start items are other to each other" is not needed: it holds for every start.
- **The paper argument.** "The words with y after every item are the even words" is false as words: "a b" is even. It is true as maps on readings, by the order-6 fact. Odd words reduce too, because a last act by y does not change the answer.
- **My own search** (`gen.py`, orbit-compressed, records only):
  - all tables with 1 to 3 start items and all sets Y: 1,031 cases, 0 disagreements with 5^t · 2^(|Y| − 3t);
  - 20,959 random cases on 4 to 5 items, 4,972 of them with the obstacle: 0 disagreements.
- **Status.** The rule itself is still a written proof (AUDIT7) plus checks, not Lean.

**Settles line 1, the dropped premise** (checked). F22's note says "probes = items of U" (`SPEC/F22/text.md:15`).
- Take U = three items each other to the other two. This is allowed by F2 (`SPEC/F2/text.md:9`, positivity is witnessed). Its rank is 2, and the third item reads like a + b.
- The query `change(a, b)` is 1 at c only. No record of any items asks it: Lean `no_record`, over all records of items and zero.
- `u.py` over all tables of 2 to 4 items, every item usable and asked about: every query has a record in 6 of 7 tables on 3 items and in 53 of 63 on 4. Every failure is the single-pair obstacle.
- On F2's smallest table, U = {a, b}, everything works, as AUDIT7 found.

## 6. Premises

| Premise | Listed in F22.md? | Needed? |
|---|---|---|
| Comparison laws: self-silence, symmetry, additivity | in Lean | yes |
| Start items silent to each other | in R1 only; **dropped in "settles"** | sufficient; the exact condition is ONE.md's rule (R4) |
| y acts (F9's R1 as a permission, `SPEC/F9/text.md:24`) | yes | yes: with start items acting alone, the degree is at most 2 (AUDIT6, O3) |
| y present twice (one kept, one carried) | yes | yes |
| The view "is y other to its copy?" | yes | yes (F21 leaves the view open, `SPEC/F21/text.md:18`) |
| The record is stored and replayed in full at every ask | **no** | yes, by counting (AUDIT7 section 5) |
| Asks are not added to the record | **no** | yes (3.4) |
| A compiler from terms to records (offline, knows q) | implicit in the Lean proof | yes |
| Equality level E: extensional only | **no** | must be stated (FINDINGS.md:48) |
| No constant 1 | yes | yes |

## 7. Earlier work (exact quotes)

- `BP:290`: "One fixed machine for a finite ordered case space X can realize every generated Boolean query on X as a residual observation on encoded continuations."
- `BP:296`: "It does not add a primitive to D7 or establish that the positive-crossing law can implement this protocol. It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly. It preserves answers and repeated asks. It need not preserve derivation, trace, cost or the original agent's full future."
- `obl-settlement-20261220/Settlement.md:113`: "With a finite total table, synthesis or lookup can realize a query under the corresponding access contract." A record is a kind of synthesis.
- `obl-complete-edition/Decisions.md:238`: "The finite realization is constructive under an admitted law. Idle and invoked histories agree on the static premises, so a duty to act needs an additional rule."
- `obl-blueprint-20261220/outside/FINDINGS.md:48`: "Weak realizability is conditional on an admitted model, probe-to-continuation encoding, and equality level."
- **Missed by F22.md: the collection's own group-program paper.**
  - `2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/holonomy-cut/holonomy-cut.tex:414`: "Single-wire group word programs; \leanid{GroupWordProg}".
  - Line 410: "the divide between nilpotent class-$2$ ($Q_8$) and non-solvable perfect ($A_5$) becomes an exact degree cutoff".
  - Line 466: "Barrington $\{\oplus,\wedge,\neg\}$ compiler".
  - The record is exactly a single-wire program over S3, which lies between those two. AUDIT7 section 7 already pointed out that S3 is not treated there.
- `3-studies/exchange-and-witnesses/enactment-3e80/Proof.md:5,37,41,47` (section 4).
- AUDIT7 section 5 and ONE.md:28 (scratchpad, quoted in 3.1–3.2).

## 8. My files (`audit8/my/`)

- `R8.lean`: Record.lean plus `wLaws`, `start_quiet`, `every_reading`, `not_vacuous`, `five`, `same_road`, `word_is_record`, `record_is_word`, `no_record`, `first_asks`, `second_spoiled`. Compiles in 5 s. No `sorry`. Axioms at most propext and Quot.sound.
- `Bound.lean`: `full`, `places_bound`, `at_step`, `all_of_n_is_long` (2^n − 1). No `sorry`.
- `dial.py`, `n4.py`, `u.py`, `again.py`, `gen.py`, `ruler_bare.py`: the checks above.
- `ctl1.obl`, `ctl3.obl`: controls on `record.obl`, both exit 2. `orderchk.obl`: a turn-order check, exit 0.

## 9. Not checked

- The step from 2^n − 1 to 2^n is a hand argument; the visit formula behind it was checked numerically, not in Lean. The 5·2^n bound is a hand argument with random checks.
- ONE.md's rule, and so R4's "only obstacle", in general: a written proof plus checks, not Lean.
- Barrington, Straubing and Thérien: from memory and a search snippet.
- The real `obelisk-core`: `obelisk-lang` ran on the stand-in.
- Which reading of "trace" Billy means. Sections 3 and 4 are judgments. F22's note is marked "(proposal)".
- The earlier-work search was by keywords in the named folders. It was not a full read, and I searched no branches.
