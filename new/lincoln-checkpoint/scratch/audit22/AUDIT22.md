# Audit 22 of Late.lean, section 4

Dec 30, 2026 (UTC). Agent-written. Rebuilt here (OnlyThoseTwo, Now, Late): no `sorry`, axioms propext, Classical.choice, Quot.sound.

## Verdict
**It holds.** The statements say what is claimed, every run meets the premises, and the last step on paper is complete. One sentence is too strong, and one check does not test the bound. Even odds are not needed: I proved a version for any odds between a and b, and a wider one.

Sections 1 to 3 are unchanged: every definition and theorem taken from Audit20.lean is the same text (compared one by one). `Ready` now sits in Now.lean, with the same words.

## 1. Do the statements say that?

| Question | Answer |
|---|---|
| Is `Share` the chance? | **Yes.** Each act gives every ready thing the same number of tickets, and a ticket that made something in G counts once and for all. h / w does not depend on how the tickets are given out (`one_number`), and it is at most 1 (`at_most_one`). They can always be given out (`chances_are_there`) |
| G holds things not ready yet | Fine. They count when they are made later |
| G holds things already there | They never count again, since only ready things are made. So the sentence "nothing in G is **ever** made" is **wrong for such G**. Say "from then on". In `many_are_left` this does not arise: its things are ready |
| L = 0 | h = 0. Fine |
| `ms` lists a meaning twice | Allowed. M is then larger, and the bound only weaker |
| Are the premises met? | **Yes, by every run** from a finite start of start items, each listed once, with two others. After n acts there are n made things, whatever was picked. So `half` holds from n = \|S\| on, and `size` from n = s² − \|S\| on (`reaches`, `ready_for_it`). Every n is reached (`goes_on`) |
| "a record that a run can reach" | The theorem asks less: `Good`, `half`, `size` |

## 2. The last step on paper: complete
S is the start. Let A(m) say: at least m allowed things are never made.
1. Fix m and c. Put s = 26 M² (m c + 1), and let n be the larger of \|S\| and s² − \|S\|. After n acts every run stands at a record R that meets the premises.
2. Take the m ready comparisons that `many_are_left` names at R. "One of them is made within L acts" grows with L, and its chance is at most 1/c for every L. So the chance that one of them is ever made is at most 1/c.
3. They are ready at R, so they are allowed and not there. So from every such R, A(m) has chance at least 1 − 1/c. There are finitely many R after n acts. So A(m) has chance at least 1 − 1/c.
4. A(m) speaks of no c, no n and no R. Let c grow: A(m) has chance 1.
5. "Endlessly many are never made" is A(1) and A(2) and so on. Countably many things of chance 1 hold together with chance 1.

## 3. Numbers
Own program, exact sums over all runs by counts, checked against drawn runs (`numbers/exact.py`). `shrinking` was tested with the least A that is true on all records that came up.

| Start | Acts | Exact chance | Bound |
|---|---|---|---|
| 1 x, 1 y | 60 | 0.759 | above 1 |
| 10 x, 10 y | 60 | 0.0613 | 0.233 |
| 400 x, 20 y, 20 x + y (from 1 x, 1 y) | 60 | 0.0011 | 0.030 |
| three items, all other (6 kinds) | 14 | 0.445 | above 1 |
| path of four (10 kinds) | 9 | 0.378 | above 1 |
| two pairs silent to each other, 2 of each | 14 | 0.259 | above 1 |

The bound is **true and far from sharp**. On one pair (M = 4) 26 M² / s is below 1 only after 173,056 things. There the true chance for one ready thing is about 0.00001 to 0.00002. It looks like 1.5/N on even records of N things. So the bound proves that the chance goes to 0; it does not measure it.
`late.py` prints exact chances and does **not** test the bound: at those sizes the bound says nothing. Its heading says it does.

## 4. Even odds are not needed
- **Between a and b.** At each act the odds of the ready ones may be anything from a to b, 0 < a ≤ b, and may look at everything: the two, the company, the order, the past. Then the chance is at most \|G\| × 26 M² × b / (a s), for every L (`hardly_ever_odds`). Only b / a at one and the same act matters. The last step on paper goes through as above.
- **So names do no harm here.** In a finite frame, odds above 0 that read only what the two mean (decision 4) lie between two such numbers. So the result needs decision 4 only, not "names nothing", and not step 146.
- **The widest class I found.** Let r(N) be the most that any single ready one can get at a record with N things. If r(1) + r(2) + ... is finite, the claim holds (`any_odds`: at most \|G\| times the rest of the sum). No frame is used, nor what a comparison makes. (Then more and more are ready too, since with k ready the largest chance is at least 1/k.)
- **Where it stops.** If each ready one keeps a chance whose sum over the acts is endless, everything is made with chance 1. Example: odds that fall fast with size (round 20). [paper]

## New wording
- Docstring of `hardly_ever`, last sentence: "So with chance at least 1 − |G| × 26 M² / s nothing in G gets made from then on."
- Note: "One act at a time, by chance, in every finite frame and from every finite start with two others: endlessly many allowed things are never made, with chance 1. The odds need not be even. It is enough that they stay between two fixed numbers above 0. Odds that read only what the two mean do."
- Add: "The bound shows that the chance goes to 0. It is far from the true size: on one pair that is about 1.5/N for one ready thing among N."
- `late.py`: "exact chances on one pair; the bound says nothing at these sizes."

## Proved here (`Audit22.lean`, core only, no `sorry`)
`reaches`, `ready_for_it`, `goes_on`, `even`, `at_most_one`, `one_number`, `odds_are_there`, `any_odds`, `shrinking_odds`, `hardly_ever_odds`.
Build in `build/`: OnlyThoseTwo, Now, Late, Audit22. Programs in `numbers/`.
