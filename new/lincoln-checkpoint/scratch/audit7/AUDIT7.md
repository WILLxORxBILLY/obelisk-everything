# Audit 7: ONE.md (J1 to J4 and "The line")

Independent audit, Dec 26, 2026. Nothing in the repository or in `onetrace/` was changed (copies in `audit7/copy/`, checksums in `audit7/orig.md5`, compared again at the end).

Marks: **checked** = I ran it. **hand** = I worked it out, no machine. **judged** = a reading of the register.
`SPEC/` = `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| J1 | holds with a change | True when all three things a, b, a+b are asked about. If only the two items a and b are asked about (F22: "probes = items of U"), one journey is enough. |
| J2 | holds | All 32,768, confirmed with explicit words, a different method. |
| J3 | holds | Exact count is 12,800 of 32,768 (the stopped search had 12,741). |
| J4 | holds with a change | The result is right if the start itself holds two pairs. The proof as written has a false step: step 3 needs "non-abelian". |
| The line | **fails, both ways** | Solvable moves can ask everything. Non-solvable moves can fail. ONE.md's own journey for "a and c" is a counterexample. |
| "No journey asks the constant 1" | holds with a change | The Lean theorem needs a y that every start item is silent to. On one pair asked about a and b only, "a, then b" answers 1 on both. |
| F22 answered? | not as written | ONE.md does not say it outright, but its opening question suggests it. See section 5. |

**Most serious problem.** "The line". What decides is not solvability. It is whether some joined part of the start is only one pair.

## Strongest version that holds

Let the start be any finite set of items, joined or not, dependent or not. Let Y be any set of things with different, non-empty readings on the start. Start items and y may act on y's copy.

**One journey asks every query of F4/F9 without the constant, on Y, exactly when no joined part of the start is a single pair whose three things are all in Y.**

- "A single pair" means a joined part whose table has rank 2. Chain a-b-c is one: a and c read the same on the start. Its "three things" are the y that read only in that part, and there read like a, like b, or like a+b.
- With t such parts, one journey can ask exactly 5^t · 2^(|Y| - 3t) questions.
- Start items that are silent to the whole start do no harm.
- So J4 is the case t = 0 with one joined part. J1 is t = 1 with nothing else. J3 is t = 2.

**Proof (hand).**
1. For one y, take only the parts it reads in. With y they are joined, so the moves act irreducibly. The table there has rank 2 (group S3) or rank 4 and more (McLaughlin's list, even part simple and not abelian).
2. Rank 4 and more: J4's steps 2 to 4, repaired as in section 4, make these y independent of each other and of the S3 ones.
3. Rank 2 happens in two ways: y reads only isolated start items, or y is one of the three things of a single-pair part. An odd move reverses the rotations of S3. Which start items are odd for y differs from y to y, except among the three things of one single pair. So all the others can be rotated separately. (This is the splitting of a sign representation into different characters.)
4. For the three things of one pair, One.lean's `Shape` allows 5 of 8 answers, and any two of the three are free.

**Checked.**
- All tables with 1 to 3 start items, all readings: complete search, count matches in every case (`small.py`).
- 12,455 random starts of 1 to 4 items with random Y of 1 to 4 things: complete search, 0 mismatches (`rand.py`).
- All 64 tables of 4 items (11 shapes): for each y outside a single pair, an explicit word that changes only y's answer and leaves every other copy in place (`all4.py`). Random allowed targets, run directly: 40 of 40 on each of two shapes (`exact.py`).
- Larger starts, the same kind of element for every y (`big.py`): chain of 5 (31 things); K5 (31); chain of 4 with an extra equal item (31); chain of 4 plus a silent item (31); chain of 6 (63); K6 (63); the E6 tree (63); chain of 7 (127); chain of 4 plus a separate pair (60, all outside that pair).
- Four pairs (chain of 8): 15 of 255 things built before the time limit, none failed.

## 1. Rerun (checked)

- `One.lean`: compiles in 5 s. No `sorry`, `axiom`, `native_decide`, `extern`, `implemented_by`. Every `#print axioms` shows only `[propext]`.
- `group.py` (all 4 shapes), `corr.py`, `three.py`, `words.py`, `shapes.py`, and the one-pair search give what ONE.md says. `words.json` comes out identical.
- `one.obl`: exit 0, 16 judgments. All 240 journeys in it equal the Lean table. My controls: y never acts, exit 2; one wanted product changed, exit 2; one act changed in journey 4, exit 2 for 10 of 16 things (for the others that change makes no difference).
- ONE.md says "control rejected". No control file, and no script that writes `one.obl`, is in the folder.
- `obelisk-lang` runs on the stand-in core.
- Lean against English: `step`, `each_product_is_one_journey` and `one_pair_never_and` say what the English says. `one_pair_never_and` also lets a+b act and covers any length. `never_constant` has a condition that the English line leaves out.

## 2. J1

- Complete search: 5 of 8, and "a and b" never.
- Unlisted premise: a+b is among the things asked about. For any two of the three things, all 4 of 4 questions are asked (checked, `sep.py`).
- F22 says "probes = items of U" (`SPEC/F22/text.md:15`). With U = {a, b}, one pair is enough. `Line.lean`, `constant_on_pair`: "a, then b" then answers 1 on both items. That matches F4: "reachable for K_n with n even" (`SPEC/F4/text.md:15`).

## 3. J2 and J3

- **Is "as large as it can be" the right test?** Yes. The even part of all words sits inside the product of the 15 even parts. Equal size means it is the whole product. Then each y can be steered alone, and both answers are in reach of each y. That gives all 2^15.
- **Own method, without group.py or sympy** (`flip.py`, `j2.py`): for each of the 3 shapes and each of the 15 y, an explicit word (372 to 8,632 acts, not the shortest) that changes y's answer and leaves the other 14 copies in place. Joined, they gave 120 of 120 random questions. Checked by a bare simulation of F18.
- **Do 3 shapes cover the 25 tables?** Yes: 12 + 1 + 12, plus 3 separate = 28. The other 36 tables of 4 items have dependent readings. ONE.md does not speak about those; the rule above does.
- **J3**: the six one-pair things allow 25 of 64 patterns (complete search). The other nine things are free. So 25 · 2^9 = 12,800.

## 4. J4, step by step

**Setting.** "Any number of pairs, two or more, and any joined start" is not enough if the pairs are those of the world. Start a, b (joined) in a world of two pairs: 5 of 8. Start a-b-c in that world: 80 of 128, and "a and b" never (`oneline.py`). Say: **the start itself holds two pairs** (its own table has rank 4 or more). Dependent items, equal readings and extra items are then fine.

**Step 1** holds with a change.
- The moves act irreducibly because the start with y is joined (hand).
- The list written as "O(2r,2)" includes O+(4,2), whose even part is not simple. It cannot occur: its turns make only a group of 36, which splits the space. The framework already says so (`framework-20261223/FRAMEWORK.md:777`). ONE.md should name the exception.
- 119 random joined starts (4 to 7 items, rank 4 or 6, many dependent), 3 things each: only S5, S6, S7, S8, O-(6,2), Sp(6,2), O+(8,2), O-(8,2) (`j4steps.py`). The even part was perfect in all 306 cases small enough to compute.
- For S3 (rank 2) the even part has 3 elements. That is also a simple group, but abelian.

**Step 2** holds, with a missing line.
- "Linked" gives an isomorphism of the even parts. To carry T_c to T_c it must extend to the whole groups. That works because only "do nothing" commutes with the whole even part. (Hand: such a move would be a central one of order 2, and it would fix every item.)
- Order of T_c T_y: 3 in all 1,072 "other" cases; 2 or 1 in all 1,013 "silent" cases. When y reads as c, the order is 1 and c is silent to y, so the argument still works.

**Step 3 is false as written.** "Simple groups with no two linked are independent" needs **non-abelian**.
- Smallest counterexample, which is the case the claim must exclude: one pair. The three even parts have 3 elements each (simple), every two are independent, and all three together make 9 of 27 (`abel.py`).
- So one pair passes steps 1, 2, 3 and 4 word for word, and the conclusion is false there. "Two or more pairs" must enter exactly here.
- With "non-abelian", the step is the standard result for many factors, and pairs are enough.

**Step 4** holds. If y has no reading on the start, its answer is always 0, which is also the query's answer. That case should be said.

## 5. Does it answer F22's note as written? No (judged, with hand facts)

- **The trace depends on y.** F20: "A trace is an ordered collection of enacted interactions" (`SPEC/F20/text.md:2`). At the places marked "y", a different item acts for each y. So there is one word with blanks, and a different trace for each y. The input-dependent part, R1, sits in the blanks. ONE.md says this openly.
- **The probe is not a continuation.** F21: "Its probes are possible continuations" (`SPEC/F21/text.md:6`). Here y is the starting thing and also an actor inside the word.
- **Counting shows the gap.** In Q_h(t) = view(ht), h comes before the probe. If only one copy is carried by turns, h can leave at most 16 states on two pairs, so at most 16 questions. 32,768 questions need at least 15 bits kept from h. So the word must be stored and replayed, and that is another law. Blueprint section 07 does this with a stored table.
- **The view needs y twice.** One y stays, acts and is compared; its copy is changed. The setting says "y's own copy", but the premises do not list it. F18's wording is that the target "changes by a" (`SPEC/F18/text.md:6`). Decision 2 (a trace is a new item) can supply this. It should be cited.
- **Decision 3 does not carry the reading that y acts.**
  - The same decision speaks against the journey. The branch note states it as "the law uses no anchor beyond the pair it decides, so no priority", and concludes that "the only law performs every positive comparison" (`claude/modest-ramanujan-xt1cwm`, `deep-pass-20261222/open-questions/SYMMETRY-PREMISE.md:62,64`).
  - A journey chooses one actor at a time, in a chosen order, and stops. That note calls "perform x against y only" "an authorized priority" (line 21). A selection like that belongs to a formulation (F12).
  - So "y may act" and "this word is enacted" are both permissions in F12's 𝒜. Decision 3 gives neither for a chosen word.
- **What it does show:** with y allowed to act, one program of turns with blanks computes every constant-free query. That is a result about F9 and R1.

## 6. "The line" (checked)

**Solvable, yet everything is asked.**
- Smallest with a real `change`: two start items a, c that are silent to each other. The moves for each y make S3, which is solvable. All 8 of 8 questions are asked. "a and c" is a, c, y, a, y, a, c. [Lean, any table: `Line.lean`, `silent_and`]
- That is ONE.md's own journey for "a and c" (c, a, y, c, y, c, a) with the names swapped. It never uses b or d.
- Three silent items: 128 of 128. "a and b and c" takes 15 acts: a,b,y,a,y,c,y,a,y,b,y,a,y,a,c. Four silent items: all 32,768 (15 explicit words, the longest 250 acts).
- So F9's plain case, independent input bits that are silent to each other, needs no joined pairs at all.

**Not solvable, yet not everything is asked.**
- Your example, a-b-c-d plus a separate pair e-f: asked about e, f, e+f, one journey gives 5 of 8, and never "e and f" (complete search on those three). The full count is 5 · 2^60 of 2^63.
- Smallest: a-b plus one silent item. A y that reads only b and the silent item gives a group of 120 (S5), but only 80 of 128 questions are asked. J3 is a counterexample too.

**Where it is true:** joined independent starts, with all the things asked about. One pair gives S3 and fails; two or more pairs work.

**Why it looked right:** one pair does not fail because S3 is solvable. It fails because a, b and a+b always turn over together.

## 7. Earlier work

**Citation to correct.** ONE.md: "The collection's core has the same split, solvable against not". The core's split is **nilpotent** against non-solvable:
- The paper's title says "Nilpotent vs. Non-Solvable Holonomy" (`2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/holonomy-cut/holonomy-cut.tex:107`).
- "the divide between nilpotent class-2 (Q8) and non-solvable perfect (A5)" (same file, line 410, LaTeX removed).
- The Lean limits are for Q8 only (`NonSolvableHolonomyCut.lean:865,914`), and A5 computes every "and" (line 1414). S3 lies between, solvable but not nilpotent, and I found nothing on it there. That is exactly where "The line" breaks.

**Missed: the groups are already in the framework.**
- `framework-20261223/FRAMEWORK.md:776`: "In one other pair the turns generate a group of order 6, and in two pairs a group of order 720: Sp(2,2) and Sp(4,2)".
- `FRAMEWORK.md:777`: "The conserving turns generate a group of order 120 with 3 orbits for the 10-charge form", and for the 6-charge form "a group of order 36 with 4 orbits".
- These are J2's group sizes (720 and 120) and the 36 of the separate pairs. F18 also says "Transvections generate the symplectic group" (`SPEC/F18/text.md:20`).

**Missed: F22 already has answers in the proper form.** ORDER.md names both; ONE.md does not.
- `3-studies/exchange-and-witnesses/enactment-3e80/Proof.md:5` fixes "**one** encoding of probes independent of the target". Line 37 has the F21 form: "Q_h(gᵢ) = B(gᵢ x,s) = B(x,i)". Lines 45-47 price `change`: "the minimum number of extra comparison vertices" is "rank([D; T]) − rank(D)".
- `3-studies/obl-language/obl-blueprint-20261220/Blueprint.md:290`: "One fixed machine for a finite ordered case space X can realize every generated Boolean query on X as a residual observation on encoded continuations."

**Not found in the places I searched:** one word of turns by start items and y that asks a whole nested query; the count 5^t · 2^(|Y| - 3t); the silent-items case.

## 8. Premises the results need

1. The turn (F18), and that chosen turns are performed (A1 and A2, F12).
2. y acts (R1 as a permission).
3. y is there twice: one that stays, one that is carried. **Not listed in ONE.md.**
4. The view "is y other to its copy?".
5. For J2 and J4: the start itself holds two pairs. **Unclear in ONE.md.**
6. For J1: a, b and a+b are all asked about. **Not listed.**
7. For J4: McLaughlin's theorem, and simple **non-abelian** even parts. **"Non-abelian" is not stated.**

## 9. Not checked

- The general rule and the repaired J4 are written proofs, not Lean. Tested in full up to three pairs, partly at four.
- McLaughlin (1969), Maurer and Rhodes (1965) and Barrington: used from memory. A web search did not give me their text.
- The real `obelisk-core`.
- Shortest lengths beyond a rerun of `words.py`.
- The search for earlier work used keywords in the folders named in the task and two branches. It was not a full read.
