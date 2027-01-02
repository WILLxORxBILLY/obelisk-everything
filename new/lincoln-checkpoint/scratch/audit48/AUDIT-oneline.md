# Audit: "one line that can not be tested, everything else forced or tested"

Agent-written by the auditor, Jan 1, 2027 (UTC). The 6 theorems of `OneLine.lean` and the 2 of `Part.lean` are right (rebuilt, same files; no `sorry`). New proofs: `AuditOneLine.lean` (5 results, no `sorry`).

**In short.** The sentence is false in its second half, but not by your example. Its first half says little, as you say. Claim 6 is false for "all of it" as it is defined. Claim 7 has a gap, and it can be closed.

| Claim | Verdict | Old? |
|---|---|---|
| 1. All of it can not be tested | Right | Round 46, said so |
| 2. True of every theory | Right about the form, with one word to add. A little unfair to the framework | Alpern and Schneider 1985 |
| 3. "Everything else forced" is false | **The example does not hit.** A better one does | |
| 4. All of it alone makes no claim that can be found wrong | Right, for records of acts | `all_adds_no_test` with `the_most`, round 46 |
| 5. Said the other way there is something to test | Right, but it is *more*, not the same said otherwise. **Price short by one** | Round 46; `Audit46.in_the_bare_frame` |
| 6. One promise for each act, none follows from the others | **False for "all of it". Right only for "if ever ready, then done"** | Step 274, way 1: "one line for each two" |
| 7. One yes or no just if what is alike fares alike | **Gap: shown for each two once.** Closed here for both orders | |

## Claim 2
- **Is the second part a trick?** No. "H, or something testable in H is broken" is the usual second part. But `any_theory` says only that no record can break it. That can be an empty line: if H can be tested, it is true of every world. So "true of every theory" is too much. If H can not be tested, the line can not either, however one splits (`the_line_is_real`). So: true of every theory *that can not be tested as a whole*.
- **Fair to the framework?** Its line is a natural one. And which part is which does say something: here the part that can be tested is just the law of what may act (`all_adds_no_test`). So the form is no mark of this theory, but the two parts named are. Say that, too.

## Claim 3
- "Which of x and y acts first" can be tested, and it is shown by the first act. So it falls under "or tested". It refutes "everything else forced", and nobody said that: section 14b itself lists the order as not given.
- **What does hit:** questions about the end. "From some depth on, of each two the one that `lead` names goes first." After *every* record it can still be so and can still not be so, with all of it made both times (`neither_forced_nor_tested`). So it is not forced, and no record ever shows it or its contrary. Then "everything else forced or tested" is false.
- This is no odd case. "The share on the way goes to even" is of this kind, and that is hard problem 3. [By hand, from section 12 of the framework's audit]

## Claim 4
Right as it stands, "on acts". It does not reach further, and should say so:
- That [x, y] and [y, x] have opposite words, and that the share by depth goes to even, are theorems about things. No world is asked.
- What the law of what may act says (who is other, that comparing adds up) can be found wrong. So the framework is not without a test.
- Chance is not in it. A test that says "very unlikely" is not meant here.

## Claim 5
- "In step" can be found wrong, by one who sees the record while it grows or keeps the order. The things alone do not hold the order: once [y, x] is there, nobody sees that it came late.
- It does not follow from "all of it". It is one demand more. So not "said the other way", but "if one demand is added".
- **The price is two things.** In step an act looks at acts of others, so "only those two" goes. It also reads how deep a thing is, and that is how it was made. So "what they mean only" goes as well (decision 4). You had this right for first come, first served.
- `no_weakest` does not stand against it. It says that other demands would do too.

## Claim 6
- `each_by_itself` is about "if e is ever ready, then it gets done". The world it builds is fair for that: what e goes into never gets ready, and so it asks nothing.
- But `All` says "each act *is* done". Said so, each follows from all the others, and the other way round from what you say (`others_give_it`): if [[x, y], y] is made, [x, y] was.
- More: all of it is one endless row of things, and any endless part of the row gives the rest (`a_ladder`, in a net like the bare frame). So the promises are not side by side. They are on top of each other, and there is no last one.

## Claim 7
- `Alike` and `all_or_nothing` are about each two *once*. "All of it" has both orders. There is a world where each two meet once and no more, and then [x, y] or [y, x] is never made (`Audit48.once_world`). So as it stands claim 7 is not about "all of it".
- It is true there as well, if the law is about ordered acts: whether [u, v] gets made hangs on what u and v mean, in this order, and is the same for any two others. That holds just when all of it is made or nothing ever is (`all_or_nothing_both_orders`, any net, one way). That [x, y] and [y, x] are two acts has then to be named (step 132).
- "They do not force it. They make it one." Right, and the best sentence of the seven.

## `Part.lean` and "Since then: sections 14a and 14b"
- `part_of_a_round`, `never_closed`: right, and the page says what they say.
- "Beside one act it says just that each two get compared": for that one needs "what they mean only" and the shared turns too. As the sentence stands, "something besides those two made the difference" takes it for granted that the two pairs are alike. Add that.
- "All of it gives ... the minus": with each order as an act of its own. It is said in the table above, not here.
- The count, 30 results in six files, is right.

## Replacement wording
- **2:** "Every theory that can not be tested as a whole is a part that can be, and one line that no record can break. So the form says nothing. What says something is which part is which: here only the law of what may act can be tested."
- **3:** "'Everything else forced or tested' is false. Some questions are about the end, such as who goes first from some depth on, or whether the share on the way goes to even. All of it does not settle them, and no record ever will."
- **5:** "If 'in step' is added, there is something that can be found wrong. The price: 'only those two' and 'what they mean only'."
- **6:** "As 'whatever gets ready gets done', it is one promise for each act, and none follows from the others. As 'each thing gets made', it is an endless row in which the later ones hold the earlier."
- **7:** "It becomes one yes or no if what is alike fares alike: each two once, or nothing [`all_or_nothing`]. With each order as an act of its own: all of it, or nothing [`all_or_nothing_both_orders`]."
- **For the framework:** "One line is put in: all of it. It can not be tested. What it gives is what hangs only on which things get made. Order, moment, reading and lengths are open, and what holds only 'in the end' no record will show."

## Files
`AuditOneLine.lean` (imports `OneLine`; compiled files in `lib/`), `axioms-oneline.txt`.
