# Audit of Caught.lean and caught/CLAIMS.md (Jan 1, 2027 UTC)

`Caught.lean` rebuilds to the same bytes, and `replay.py` runs as said. All 13 theorems are right. Own check: `AuditCaught.lean` (8 listed results, no `sorry`, standard axioms), `caught48.py`, `caught48.txt`. `Any.obl` was read and not rerun.

**In one line: claims 1 and 2 hold, also for readers that compare notes. But by the file's own definition two of the four sorts are filled wrongly, one number is wrong, and claim 8 leaves out "one bit".**

## Is the definition right?
- It takes one thing. Readers that compare notes can do more (`Notes`: some things that are there, together). Claims 1 and 2 survive that (`notes_forbid_too`, `just_the_law`). Claims 3 and 5 do not (below).
- It asks for "found wrong for sure". Likelihood is left out. That is fair if it is said: any likelihood needs a weight on things.
- Step 290 (a hit told by a third) is about a bank that writes over its target, and the earlier answer must be kept somewhere. Where makers stay, a thing holds no more than its past. What would be more is a list of ALL that is there at a moment, for that shows what is missing. No thing holds such a list.

## Claim by claim
**1. Right.** It is `Happen.a_test_only_forbids` (round 46) with things in place of records.

**2. Right as the theorem has it; the short form is too wide.**
- "Given any rule that leaves room for all of it" is a condition on the rule. Who does not grant it may hold "it stops after five acts", "each act uses the newest thing" or "each two once". Things find all of these wrong.
- What is left to test is less than "the law of what may act". It is only WHO may act with WHOM (`just_the_law`: all follows from `Only`). Of the rest of `Lawful`, "makers are there first" never shows, not by notes either (`makers_first_never_shows`), and neither does "each act once" [by hand].

**3. Right for one thing, and it covers every start.** Every net in which comparing adds up gives the same things as some `Table`, also with start items that depend on each other, mean the same, or are silent to all (`every_adding_net`). Add "each start item listed once": with a list that names one twice, `Some` says that [x, y] is never there (`listed_twice`).
But "the law can be tested by one who does not know the start" fails by your own definition (`start_needs_notes`): x with y, x with z and x with [y, z] stand there, each fine by itself. No thing shows it. Notes do.

**4. The bound is right. One number is wrong, and one is not from inside.**
- "On average 48" comes from a pool of 40 things a level. With each thing ten deep having the same chance it is 300 acts, of which 294 had to agree (30 by lot; 9.3 and 4.7 at depth 4, 32 and 26 at 6, 99 and 93 at 8).
- 15.65 in 100 is asked of the whole record of a run. Asked of each thing by itself, 44.6 in 100 are left after 12 acts.
- "Blind" is the weakest opponent. In 100, after 12 acts, whole record and each thing by itself: any two that mean something and not the same, 29 and 73; comparing that adds up with two bits, 49 and 81; Obelisk where u acts on v only if its meaning stands first, 100 and 100.

**5. Two lines are in the wrong sort.**
- "Each two only once" is not `FromInside` (`once_needs_notes`): a world with [x, y] and [y, x] and no more breaks it, and no thing shows it. Some things find it wrong (`Inside.once_found_wrong`), or two that compare notes.
- "Both orders happen" is not `Seen` (`both_orders_needs_notes`), for the same reason.
- "Who goes first", given as a choice, belongs to the first sort: [y, x] finds "x before y" wrong.
- Not placed: one bit for an answer; decision 2 itself; makers first, each act once (neither); that the start has an end (neither); a start with room (run 85); next to is other, identities of lengths, how rings of four and six weigh, enough pieces (all in the fourth sort). Steps 338, 342 and 346 landed while you wrote this. They change the list for the rings.

**6. Fair in content, wrong step.** "An act between silent things" is step 256, not 252. Step 252 says that a past is not the carrier. 256 names two things: silent ones, and a thing with itself. "If it ever left a thing" is a real "if": the supplied control enacts a word and need not leave one. And by one who does not know the start a silence is known only where other acts settle it.

**7. Right.** `comparing_tests_nothing` is for one who does not know the start, and for rules that let nothing happen. Say both.

**8. Too narrow and too wide.**
- *One bit is tested as well* (`two_bits`): let comparing add up with two bits for an answer. Then one thing has x with y, x with z and x with [y, z] behind it. So that find would refute "one bit" or "adds up", not "adds up" alone. Step 184 says that two and not four answers is put in.
- *Only half of it is tested.* A thing can show an act where there must be silence. That others ARE other, and so act, is the other half, and a missing act never shows. So "both ways the same" is not tested: the last opponent above is never caught. It follows only if comparing adds up on both sides and nothing is other to itself.
- *Step 184 needs more than is said:* the same both ways, nothing other to itself, one table everywhere, and that the first made thing is new.

## What is old
Claim 1 (round 46). `never_twins`: Ellis, run 83, `twins_never_meet`. `never_itself`: F2. The sum: F8, step 184. Rules that can be refuted or only confirmed: known (Alpern and Schneider 1985; the rest from memory, not looked up). New, as far as I see: `all_leaves_the_law`, `from_any_start`, the counting of acts that had to agree.

## Wording
- **2:** "If a rule leaves room for all of it, then all that those inside can ever find wrong of it, one or many, is who may act with whom."
- **3:** "One thing can find out that it fits no start. That all things together fit one start takes readers that compare notes."
- **4:** "A thing ten deep has on average about 300 acts behind it, and about 294 had to agree."
- **5:** "Found wrong by some thing, or by two that compare notes: each two only once."
- **8:** "What those inside can catch is an act where there must be silence, if an answer is one bit and comparing adds up. That others do act, and both ways, they can not test."
