# Start here

Agent-written, 2026-12-25. For Billy, and for any session that picks this up. Keep this page short and true. Change it when something here changes.

## Check it first

    python3 -I obl-20261223/obl/check.py

It builds the .obl compiler from this repo, runs every program, turns every claim round to see that it is refused, and has Lean check the certificates. About two minutes. It needs `cargo`, and `lean` 4.36.0 (or add `--no-lean`). If it says ALL GOOD, everything below that is marked **.obl** holds.

## What is here

| | What | How strong |
|---|---|---|
| `obl/` | 55 programs in .obl itself, 2,269 claims. `obl/README.md` explains them | Strongest. The language decides |
| `running/` | Things that run: one process each, the state is an .obl program, no operator and no clock. They follow the rules below, and show where those need care | Seen by running, not proved |
| `DERIVATION.md` | A long chain of mathematics, 35 steps. Its step 0 says which steps have a root in .obl | Proved in Lean, but in my own definitions. Steps 19 to 28 are mostly outside .obl |
| `OBL.md`, `WORDS.md` | What the record says, with 317 exact quotes, and where it disagrees with itself | The record. Its own claims are not all checked |
| `find_theorem.py` | Finds any of about 50,000 theorems by name, words or comment. **Use it before you prove anything** | |
| `checks/` | Lean file and plain-code checks for `DERIVATION.md` | |

## What stands, in .obl

1. `other` is forced: F2 leaves no other rule for comparing two answers.
2. A question is a step exactly when it is not already forced.
3. Two lines can interact exactly when they are other. What happens then is forced: the turn. Its reason is "erase nothing" and "neither stays neither".
4. What is private is what no possible act connects to the outside. Nobody has to declare it. What must be kept depends on which acts are possible.
5. If one side forces a question and the other is free, only the free one changes. The order of telling does not matter.
6. If both are free, keep both. The open bit is settled for whoever meets it, and only for them.
7. A side can tell an answer and keep its inside, exactly when the answer gives the message back. What was told and what is left are together what was there.
8. What is still needed picks the next port. When nothing is needed, no rule can prefer one, and every pair that is other acts.
9. Tell what you can, keep no more than you need, end the same in every order: any two and not all three, **if you keep all that you take**. If you pass things on and do not keep them, all three can be had (13).
10. A question shows that you do not have it. It shows nothing of the rule, whatever you have seen, exactly when `other` alone can make it. If it needs `change`, it can give some of the rule away before any answer is told.
11. You can know that nothing more will come from those who answer, when your question has come back "free" in every version: turned by each thing you keep back. Each thing kept back doubles them. "I do not have it" from everyone, to the plain question, is not enough. That it is over can never be known from inside.
12. Keep what `other` can make from your question and what can still come. The rest can go. Proved in general, and it is the least (`checks/Keep.lean`). So: while your question is open and anything can come, nothing can go. When it is settled, all but the answer can go, unless you want to be able to refuse what is false. What is put at a port is not lost when you let it go.
13. To pass on, nothing has to be kept. Turn the question by what you saw, ask on, and turn the answer back. The question carries.
14. A whole network of states and ports never gains or loses a distinction, in any order of acts. All learning is moving distinctions between states and ports.
15. A state at its limit, of which nothing is given back by a port, can change what it holds only by telling first. With a limit, to learn one must tell.
16. In a row, "I do not have it" says "nothing through here" only if the one who says it has passed the question on first (`Stop.carry`). Run 6 stopped without that, though the whole had every answer. Run 7, with it, settled every question.
17. In a ring no "free" can ever be put, because each one would need an earlier one (`Ring.no_first_free`). Answers still flow. So in a ring "nothing more can come" can never be known from inside.
18. No rule at all can let a ring know that it is done, with no names and no clock (`checks/Done.lean`). The least repair is one bit: one thing unique and known to be unique (a cut, a bound, a name on the question). No rule can make it. So an ending needs the same supplied thing as a choice (A2): one broken symmetry.
19. Amounts are counts. Matches less mismatches is the only count that adds and cancels. `other`, counted over every ordered pair, gives its square. The pooled table is never negative (the cone), and it is exactly what must be kept for "probe, then compare". Supplied: repeats, pairing, pooling.
20. Two sides at once, by counting: probes made on each side alone see 9 of the 10 numbers of the joint table. The missing one is both quarter turns at once. `word`'s one shared i makes it from a probe on each side (Y = iJ). So counting gives real amounts, and one shared i is the thing supplied to make two sides knowable from each side alone (local tomography).
21. The meeting, from counting: a joint batch f(a,b). Each side's gap is the link squared, the same for both. The sphere x x + y y + z z = t t holds, with y = 2 link, and y is both quarter turns at once: the number probes on each side alone can miss. Neither side alone finds its sign. Side by side exactly when there is no link.
22. Three sides, from counting: T, the three-way number, is the same from every side, and it is the discriminant of the link the third side leaves (Cayley's hyperdeterminant). It is never below minus a pair lean squared, so the shares are settled, and the gaps make a triangle. A right angle means the other two are left unlinked whatever the third asks.
23. A port, links and groups, from counting: a port of any size ends when one wire asks Z and lives when it asks X; a free answer can not be copied; links compose with charge u + v + w and no two of the three give it; a free question crosses whole and the sender learns nothing; groups join by multiplying their numbers, in any order, and a member leaves by dividing.
24. The group law holds for any number of sides (`checks/GroupsAll.lean`). One member's quarter turn multiplies its whole group's number by E. So groups of any size join by multiplying, a member leaves by dividing, all meetings commute, and every meeting and every leaving is one whole bit. The whole state is one number for each group and one hand for each side.
25. How many mutually other questions there can be on n wires, for every n: 2, 3, 5, 9, 10, 11, 13, 17, then 8 more every 4 wires. From `change` alone (its own change is a quadratic form) and the Arf invariant, computed. Proved in Lean for every number of wires, both ways (`checks/AxisCount.lean`). Up to 4 wires a largest set is full (the Hopf maps); from 5 on none is.
26. No full frame from five wires on, even with axes mixed from charges with amounts. Fullness forces exactly 2ⁿ⁻¹ + 1 axes; k mutually other axes need 2ᵏ⁻¹ ≤ 4ⁿ. Only n ≤ 4 allows both. No appeal to Hurwitz's theorem. Proved in Lean (34).
27. The shared i. One wire has no local i, so each site's i is on a wire of its own. The kept reply of a meeting of two i-wires gives Y Y = − J J, the relation of `word`; inside a group all the i are one. Real amounts with the i-wires in one group give every count of complex amounts. For sites whose i-wires never met, it is supplied: one group, one wire's worth.
28. One launch keeps one i-group for good once it has one, but does not make one. The plain launch has none: its first Y Y across linked sites is an even bit where `word` says it is forced. So a launch of `word` must start with its i-wires in one group: one wire's worth, supplied at the instantiation.
29. Two launches that meet join their i-groups into one. One meeting of one i-wire from each fixes the hand of every member of both, and a meeting that closes a cycle is forced. Which way the second launch reads the shared i is the reply: a relabel no count of that launch alone can see.
30. Checked against the record's meeting of independently continuing expressions (Dec 20): two meet, two change, two remain two; no private state leaks; the meeting is symmetric. All hold. The hand between launches is wiring or junction state, not private state: N − 1 sign bits once N launches are joined.
31. The record's Markov claim for wiring holds in every part: the star and triangle, the update law (proved for any number of ports), and its table of counts, number for number. G and K fix the wiring up to 6 expressions (29,388 classes). Pairwise bits fail Markov every time they are ambiguous. The star and triangle are Whitney's exception (1932).
32. G and K fix the wiring for any number of expressions, proved whole in Lean (`checks/WiringAll.lean`; the proof in words in `obl/README.md`). Rebuild each port's star: two expressions sharing one port, plus every expression that meets both and is not a triangle with them; the rest are parallel classes. Only pairs and triples of K are needed, and the readings after single turns do the same.
33. The least link side 3 can leave between sides 1 and 2 is min(|p|, √(p² + T)): the square root of the true pair share of step 25. Proved for any amounts (`checks/LeastLink.lean`). With T < 0 only a question on the third axis reaches it. It is half of Wootters' concurrence of the pair (1998).
34. No full frame from five wires on, even with mixed axes, is now proved in Lean, for tables of any size over any ordered ring (`checks/MixedFrames.lean`): fullness gives 2 k = D + 2, and the products of the axes, at right angles, with Bessel's inequality give 2^(k−1) ≤ D D.
35. The axis count for every number of wires, both ways, is proved in Lean (`checks/AxisCount.lean`): no more than 2, 3, 5, 9, then 8 more every 4 wires, and that many is reached. No classical theorem is assumed: the Arf invariant is computed as a count of signs.
36. When the state is a pairing (step 29 put it in), for full states that force the fusion of all ends (all charges even): from any such state, asking the N lines of a pairing gives that pairing (`checks/Pairing.lean`, any N). On 4 + 4 ends, four questions on four ends each, one of them the Y, force such a state with no line at all (`obl/50-Pairing`). Counted: for 1 to 3 ends of each kind every such state is a pairing; for 4, 24 of 30. With all charges: 2, 6, 30, 270 full states of questions, some with 1 or 3 lines.
37. The full state of step 31, with the reply of each forced charge, is F22's state: two states give the same replies to every list of questions exactly when they are the same, and one question tells two different ones apart (`checks/Futures.lean`, on .obl's charges; `obl/51-Futures`). Without the replies it is not. On 1, 2, 3 wires the states reached are 4, 24, 240: the real states, since J is a turn.
38. The number of ports two sides share is proved for any sides (`checks/Ports.lean`): step 32's procedure always ends, takes off as many as the most charges of the two that are other one to one, so the same number in any order and however the sides are written, and leaves exactly what is private: the charges of one side silent to all of the other. `obl/52-Ports` does two runs in words.
39. Step 33's counts are proved for any size (`checks/Counts.lean`): every full state on n wires holds exactly n independent answers and 2ⁿ charges, however reached; a side's inner pairs are a number, independent of how they are found; and a meeting that leaves as many independent charges after as before changes (inner pairs, bare ports) by (+1, −2), (−1, +2), or not at all. `obl/53-Counts` shows both in words.
40. Distance is a theorem of the cone's form (`checks/Distance.lean`): every two states inside the cone (gap above zero) have one, up to scale; turns and evidence that are not forced keep it; and it obeys the triangle inequality. Step 15's three lines on distance and step 18's region of a record, for records of any size, are proved. A state is other to its own copy exactly when it is not forced (Obl.lean's `gap_is_self_otherness`; `obl/54-Copy` shows two cases).
41. Step 9 through a record is proved for any record (`checks/RecordTurn.lean`): the defect of asking twice through it is Lᵀ L, zero exactly when every record value forces the answer; the signed return done twice is −1 on what the record keeps exactly when every record value leaves it balanced.
42. Step 16's count of arrangements is proved for every count (`checks/Arrangements.lean`): one exactly when forced, most when balanced, like the gap. With items 40 and 41, rows 7, 9 and 13 to 18 of the table had nothing left that was checked by number only (as of Dec 28; item 52's examples are checked by number).
43. Step 31's law is derived (`checks/Law.lean`): it is what asking does to a table of amounts, from the sign rules of `word` alone, and .obl's words over n wires obey those rules. Row 31 of the table has nothing left that is not from .obl.
44. The price of order is forced (`checks/Order.lean`): any sign rule that adds up, whose two orders differ by otherness, with the swap and the mark as questions, is `left` = u₂·v₁ (`change` of the mark of u and the swap of v) up to the signs of words, and it fixes which charges are questions. Row 1 to 5 of the table has nothing left that is not from .obl, apart from step 7's choice that the swap and the mark are questions.
45. If the next act is a function of the trace, the state of F22 fixes it and the next state, and the states of F22 are the least machine that does it (`checks/Next.lean`, with Obl.lean's `least_state`). That the act is a function of the trace is still A2. Left to a formulation (F12): the need that picks the act.
46. Every full state on ends either forces the fusion of all ends, and then all its charges are even (the pairing kind of item 36), or has exactly half its charges odd and is one question away from that kind (`checks/Pairing.lean`: `two_kinds`, `ask_allEnds`, `pairing_kind`). A full state of questions of the other kind is fixed by its even half (`other_kind_by_even`). Over each full state of questions of the pairing kind there are exactly 2^(N−1) full states of questions of the other kind, one for each half, for every N ≥ 1, and over one that is not all questions there are none (`over_questions`) (`checks/Halves.lean`, `other_kind_count`; a full state on 2N ends holds N independent charges, `full_count_ends`).
47. Steps 19 to 28 are audited (`checks/ManySides.lean`, `checks/GroupRun.lean`, `checks/Unlink.lean`): every result they name is a Lean theorem. The four checked only by number are now proved (a port of any number of wires; the sphere on four wires; leaving one by one; step 28's short record along any run), and so are step 21's count of unlinking directions (for real directions) and the five axes of three wires. So are the copying of a forced answer to any number of wires (`copy_forced`) and that once every side has asked itself, in turn, every side is a group of one times a number (`all_asked`). Left: readings and names, and step 26's search results.
48. Step 29's leftover is exact (`checks/SpentLines.lean`): asking Y through two spent lines leaves the state of asking Y directly, turned by one charge, so side 1's question is forced where the first line was. Asking one spent line again clears it; no run of own steps on even numbers of a side's ends does, since such steps never lower the charges forced on one side alone (`checks/Links.lean`). Steps on odd numbers of ends act across: three such own turns do clear it (`odd_turns_clear`).
49. Step 22's port comes from step 29's ends (`checks/PortRing.lean`): for any number of wires, it is the pairing of each wire's interior end with the next wire's exterior end, around a ring, after every wire's own quarter turn. That these are the charges the port table forces is checked by number (2 to 5 wires). The reading of ends as words on wires is one to one and keeps otherness.
50. The two fields hold for any number of pairs, for combinations of charges every two other (`checks/Fields.lean`): such a combination squares to a plain number, the squares of the amounts with a minus for each turn, and its sign separates step 30's three cases (for more pairs the kept directions come in larger families, not counted here). For one pair the counts of step 30's table are proved: two, one, none, the exterior when its square has a whole root. On whole-number tables over n wires the ends are every two other, so a combination of the ends squares to the exterior amounts squared less the interior amounts squared.
51. Step 23's message bits are the least, whatever links are spent (for a link to a third side, under its conditions) (`checks/Least.lean`): summed over the messages, side 1's steps change nothing side 2 can read, so k bits tell at most 2^k values; carrying a free question whole takes two bits, and so does a link to a third side that joins a full A–B link, whatever B does (`third_side_bits`), or made from any links, partial or not, when A and C share nothing at the start (`third_side_any`). The links are the least too: if every branch after side 1's own steps is at most half caught by a product direction, so was the state before; so carrying a free question whole needs a shared state that no product direction catches more than half of, at least as linked as one full link (several links that are not full can together meet this) (`link_needed`), and a link to a third side needs both links (`swap_links`). The model is one round, one way, with no errors.
52. The main claims of steps 13 to 18 hold for many questions at once (`checks/ManyQuestions.lean`): for questions every two other, the leans of any state lie in a ball of radius the whole; a state forced on one is balanced on the others; forgetting along one drops the leans on the others, and the gap grows by their squares, up to scale. On three wires, step 25's five axes give a five-way ball. The ball is full: with two or more questions and at least one case, every point with t > 0 whose shortfall is a sum of squares (always, over the real numbers) is a state, up to a factor above zero (`ball_full`). Pushes and turns keep the form of any two states up to scale (step 15), and the gap is zero when the state is forced on a question of the span, and, over a field, only then (step 16). Leans multiply on a state and an independent copy, and the gap is their whole less their leans on the doubled questions, which commute; for one question that is step 16's count of pairs that differ, doubled (algebra, not written in Lean), but not with two or more (step 16's copy). Over a field, for a record read jointly with every question of the set, its lean squared, what it tells and what it hides add up to one, so every record lies between step 18's cone and cylinder; nothing is hidden exactly when every branch's gap is zero. The form gives a distance between states, with the triangle inequality (step 15's distance). Step 16's count of arrangements, wear over many steps, and when a single table lies on the surface are not done for many questions.
53. The Dec 31 coherent-contact proofs, read in the derivation's words (step 35; `checks/Contact.lean`, `obl/55-Contact`, `contact/CONTACT.md`): if the two lines have different grades, two contacts' lifts commute up to a sign exactly when both lines are private; the other 14 tables show the difference in the grades (8), a parent's sign (4) or only on a bare port of the joint side (2). For contacts with independent grades, whether some choice of parents gives −1 depends on the number of ports between them alone: exactly one. Sides holding disjoint ends share one port, so the cover's sign is not from silence, and silent sides never get one by their own turns; a meeting (supplied) makes the port; a supplied root that meets one contact reads the sign on the constant tables, with only the parents in branches.

Many of these were proved in the collection before. `obl/README.md` says which, and where.

## Decided by Billy

| When | What |
|---|---|
| Dec 20 | An expression is a running session. One launch, sovereign, its own private context. It is the one that acts |
| Dec 24 | F2 is read as witnessed: a distinction *has been* witnessed |
| Dec 24 | A performed trace is a new item, with the profile of what it equals in meaning |
| Dec 24 | In the bare frame there is no priority, as long as that is grounded in .obl. It was grounded |

There is no clock. Permission is not a word of the language. Obligation was withdrawn.

## Mistakes already made. Do not make them again

- **Calling a set of marks "an expression".** Made three times here. The programs are about lines, records and acts. Say so.
- **Building before reading.** The record had a study on A1 and A2, and two gaps here had been closed in other branches. Look there first. Then "what can a side tell" was listed as open here for a day, and `Release.lean` had answered it on Dec 20.
- **Known mathematics under new names.** If a step has no .obl word, say it is outside. Then look for a reason in .obl, or leave it out.
- **A claim that tests nothing.** The compiler numbers a joint record by first appearance, not as bits. A `force` claim on a value that never occurs passes as "infeasible". `check.py` counts these.
- **The constant 1 is not free.** `bit(1)` can not be mixed with a reading. Declare a reading of ones.
- **Two folders are named `fundamental-9d56c052`.** The one with `rust/` is the compiler.
- **"What can be told is told" is a condition, not a fact.** `15-Any` needs it. Two flaws in `running/` broke it without a sound: saying "free" once and never again, and not looking at what was already at the port.
- **A test that waits "until nothing happens for a while" stops things too soon.** `live.py` did that until Dec 26, and hid a flaw. It now waits for quiet: each has read all that is at its ports, and has nothing to put.
- **"Port".** In the record it is a point on the boundary. In step 29 of `DERIVATION.md` it is the end of a line. They are not the same.

## Open, in order

1. **Eight runs of real sessions are done** (`running/sessions/`). Run 7: in a row, with a 3-bit limit and "free" only after passing it on, every question was settled; in run 6, without that rule, none was. Run 8, a ring: as predicted before launch (`checks/Ring.lean`), no "free" could ever be put, and yet every question asked was answered. A ring loses the ending, not the answers. A ring can not know that it is done without one supplied thing that is unique (18).
2. Steps 19 to 28: every claim is a theorem in Lean (21 to 26 and 33 to 35). The one i that `word` gives every site is a theorem inside every group; for all sites at once it is one supplied group of i-wires (27), which one launch keeps but does not make (28).
3. The real `obelisk-core`. `obl/obelisk-core-stand-in` takes its place. The original is probably on the Mac mini, which was to be offline for about 10 days from Dec 22. When it is back, put it in and run `check.py`.

## The other branches

Several sessions worked on this at once. None of it is on `main` yet, as of 2026-12-25 05:00 UTC.

| Branch | Folder | What it adds to this |
|---|---|---|
| `claude/obelisk-framework-walkthrough` | `framework-20261223` | 13,086 judgments in .obl. All hold with the compiler here. Many steps proved for every size, with Mathlib |
| `claude/charming-lamport-jwhw0a` | `beal-pickup-20261223` | Why comparisons are kept; the turn from the grammar; the decisions of Dec 24 |
| `claude/modest-ramanujan-xt1cwm` | `deep-pass-20261222` | The write-up of the whole collection; the no-priority law from the grammar |
| `claude/obelisk-algorithm-walkthrough` | `algorithm-20261223` | An evaluator that ran 38,066 judgments from the record's own .obl files (their count; not rerun here) |

- This branch merges with the first, third and fourth of these with no conflict (tested). The second starts from the unsorted `main`. It adds one new folder.
- In `beal-pickup-20261223/rooted`, 14 of 17 programs run in the real compiler, and all their 56 judgments hold. Three do not run: `Crossing.obl` and `StepSeen.obl` use a bare constant where a reading is needed, and `Orders.obl` defines a name twice. They were only run in that session's own reader, because it did not know the compiler can be built.

## To add a program

1. Write `obl/NN-Name.obl`. Say in its first lines which register items it uses.
2. Run `check.py --write`. It saves the receipt and the certificate.
3. Add one row to `obl/README.md`, and change this page if what stands or what is open has changed.
4. `OBL.md` is edited by hand from now on. The full check takes about five minutes (`46-Three`, 256 cases, and the Lean files); give it a time limit of ten; a smaller domain changes its verdicts, so it stays. `checks/verify_quotes.py` checks its quotes.
