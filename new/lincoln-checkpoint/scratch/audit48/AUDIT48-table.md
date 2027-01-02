# Audit of Table.lean and of the page before publishing

Agent-written by the auditor, Jan 1, 2027 (UTC). All nine theorems of `Table.lean` are right (rebuilt, no `sorry`). New proofs: `AuditTable.lean` (7 results, no `sorry`). Five things on the page have to change.

| Point | Verdict |
|---|---|
| `NoMinus` = "opposite words", any start | **No.** Only where start items are independent. A version for every start is proved |
| Plus for the start items | No loss, for independent start items |
| Answer 5: both orders "by the register's words" | **Not supported.** One more reading is hidden in it, and the words are not the register's |
| "The first thing made with a meaning can set it" | True |
| Central extension | Right with two conditions; "the minus" is not the only thing in the way |
| Replay, parts 13 and 14 | Right, but only independent starts are tried. **Bug:** `data.json` now says `"records":4` |

## 1. Meanings or letters
`Table.NoMinus` gives a sign to each *meaning*. The signed words (`Closure.words`) give one to each *set of start items*. The two come apart when start items are not independent:
- **Two start items of one meaning** (x, x' and y). Do [x, y] and [y, x']. The words are x y and y x'. They are not opposite. But `Table.NoMinus` fails for every b that turns (`one_meaning_two_letters`).
- **A start item that means a sum** (z means x + y). After one act, [x, y] or [y, x], no words are opposite. For every b that turns, one of the two breaks `Table.NoMinus` (`a_start_that_is_a_sum`).
- So "any start" in answer 3, in the header of the page, in "Derived" and in the first bullet of the section is wrong for the words.
- **True for every start on every net:** no two things there have opposite words just when one table agrees with every act, where the table gives a sign to each set of start items, those that went in an odd number of times (`words_table`, for `Closure.words`, so squares +1). For independent start items each such set is one meaning, and then it is the page's sentence.
- The program has only independent starts (each start item is a bit of its own). So its 142 starts could not show this.
- `a_world_for_each_table` also uses that comparing adds up. The page leaves that out.

## 2. Plus for the start items
No loss where they are independent. Give a start item a minus and carry it into all it goes into: no answer of the table changes (`start_signs_are_free`). For one x and one y, every table, with any signs for x and y and any squares, is one of the two ways (`any_signs_two_ways`). This covers the mixed squares too, which `two_ways_only` leaves out. For dependent start items it is a real choice; `words_table` does not need it.

## 3. Answer 5
- **Whether, or in which order?** `then_all_of_it` takes the law to be about ordered acts: is [u, v] done? P2 as Billy was asked it is about two things: "Should whether two things *get compared* depend only on those two things?" Take a law on what *is done*, on the two only, by meanings, the same under every shared turn, but on *whether* the two get compared. Then each two others get compared, all is kept, and no minus is ever there (`done_and_no_minus`).
- So "performed" does not settle it. It is the same gap as in "Yes, all of it". I missed it in my third audit: my `then_all_of_it` has the order in its premise.
- What does settle it is the chain's own choice to count [x, y] and [y, x] as two acts: step 132, "Comparisons are ordered: [u, v] and [v, u] are two acts (decision 2)". Steps 52 and 176 then give both orders.
- Step 93 says that a law that stops an allowed pair for good makes what is there depend on who went first. It calls that "a ranking, not an exclusion".
- **Not the register's words.** "Perform" is in none of the register's texts (`sources/spec`). P1 and P2 are worded by the pick-up session (`NEW-RESULTS.md`, 14m), which also says "P2 was never adopted" (line 3431). Billy's "Yes, only those two" came later, as reported.
- The theorem is for one x and one y. Say so at the sentence.
- The same holds for "*What does:*" under "Both orders, or once?".

## 4. "The first thing made with a meaning can set it"
True (`first_sets_it`): if nothing there means what u and v make, they may meet in either order. If something does, just one order is left. As one of the two orders always agrees, it never gets stuck.

## 5. Central extensions
For independent start items with squares +1 or -1 it is right: the signed words are a central extension of the meanings by +1 and -1, and a table is a section. Two others do not commute, so no section fits all products. But squares -1 stand in the way too, also with no two others. And `Table.lean` is a little wider: b need not come from words.

## 6. Small things on the page
- "AUDITLINE" still stands in the text.
- First audit: "*No rule forbids the minus.* False: 'each two once' does." The second audit showed that it does not. It should read: "False: a rule for who goes first does."
- "So both orders of any two" should be "any two *others*".
- "chain, after step 104": it is in step 104.
- `replay.py`: the loop `for n,cap in ...` in part 13 writes over n, so `data.json` gets `"records":4`. At `c70115bf4` it was 20637. Use another name in the loop.

## Replacement wording
- **Answer 3:** "No minus is there just when one table agrees with every act. If the start items are independent, a table gives each meaning one sign. For any other start it gives one sign to each set of start items, those that went in an odd number of times [`Table.no_minus_is_a_table`, `AuditTable.words_table`]. For each table and each two others just one of the two orders agrees. So both orders of any two others bring a minus."
- **Header:** "Answers 3 to 6 hold for the starts and squares they name."
- **Answer 5, first point:** "*Both orders, if [x, y] and [y, x] are two acts,* as the chain counts them (step 132). Then 'only those two', 'meanings only' and 'no names', said of what is done, give all of it as soon as anything is done [one x and one y: `then_all_of_it`], and so a minus. If they only say whether two get compared, they do not [`AuditTable.done_and_no_minus`]."
- **"What does:"** "'Only those two' with decisions 3 and 4, said of what is done, and of each order as an act of its own (steps 52, 132, 176)."
- **Section, last sentence under "New":** "In algebra, for independent start items with squares +1 or -1: the signed words are a central extension of the meanings, and a table is a section. Since two others do not commute, no section fits all products."
- **Limits:** "The program tries independent starts only."

## Files
`AuditTable.lean` (imports `Table`; compiled files in `lib/`), `axioms-table.txt`.
