# Audit 20 of TWO.md

Dec 30, 2026 (UTC). Agent-written. Independent check. Nothing in the repository was changed. Files are named with their branch where they are not on the walkthrough branch.

## Verdict
- **The Lean and the numbers mostly hold. The headline does not.** "Every two others that are there act, and nothing is left out" is not forced by the recorded answers and the register. It is forced by them *plus one reading*: that "get compared" means *done*.
- With that reading, "nothing is left out" follows. **"All together" needs a second reading:** that the answer is about each moment ("now"), and not about whether it ever happens. That brings in a shared beat, which the record speaks against.
- **"Three things do not go together" is false as written.** I have a counterexample in Lean (`timetable`). It becomes true when "reads what they mean, names nothing" is added.
- **The chance claim is true.** I checked the argument, and proved a finite form in Lean core. One number is wrong: 0.986 should be 0.984.

## 1. Forced, or a reading?

**For "done"**
- The words: "Should whether two things *get compared* depend only on those two things?" In plain English that is about it happening. The nearest sense is "ever", not "now".
- NEW-RESULTS.md (charming-lamport) 1518-1519: "the law of what is performed reads the meanings (profiles) of the present state, not derivations." And 1531: "every positive comparison is performed".
- CHAIN.md 120 (step 52): "every positive comparison fires".

**For "allowed only"**
- The session that asked the question wrote down the answer as *may*. Grounding.md 487: "every two others may be compared, whatever else is there." And 490: "*Still open:* which comparison comes next. A run can put an allowed comparison off for ever."
- CHAIN.md 411: "Allowed is not done. ... Which act goes next is still open (F20's A2, step 90)."
- CHAIN.md 115, of the Dec 30 answer: "It does not settle that chance picks at all, or that acts go one at a time." Grounding.md 573 says the same: "That stays supplied."
- On Dec 30 Billy was asked "If chance picks *what's compared next* ...". He answered it. If all act together in the bare frame, that question had no use there.

**Recorded statements that contradict the note** (it should name them)

| Where | Words |
|---|---|
| CHAIN.md 342 (step 90) | "A round is not in the register: F20's trace has one act after another." |
| CHAIN.md 831 (step 148) | "Rounds are a schedule too, and supplied as well" |
| CHAIN.md 902 (step 154) | "Still supplied. Whether the start has an end, and which schedule there is. Neither is forced here." |
| PREMISE-LEDGER.md 63 (modest-ramanujan) | So "perform every positive comparison" is not something the register or the readings supply (Dec 28, before the Dec 29 answer) |
| WHY-A-STEP.md 30 (modest-ramanujan) | "Performing every one of them is a further premise." |
| Settlement.md 113 (obl-settlement-20261220) | "Execution requires a law of enactment and a relevant progress obligation. ... Do not posit a clock or universal scheduler to close it." |
| Authority.md 3 (same folder) | "The language has no global clock" |
| Authority.md 31 | "An unnamed deterministic “pick one”, and “fire both” as the general symmetry remedy, both fail in this case." (Said of two acts that do not commute. Acts that add things do commute, so this one does not bite here.) |

**Decision 4 is quoted on the wrong side.** Billy was asked whether *selection* reads only the present state or also history, and said "Present state only" (NEW-RESULTS.md 1517-1518). The present state is everything present. D7 line 39 lets a selection read "the agent's record". So the direct records about a *selection* let it look wider than the two. What saves the note is only that, on its reading, the bare frame has no selection. The headline should say that, and not "only at the two".

**F20.** "A trace is a finite sequence with a fixed order" does not say what one act is (PREMISE-LEDGER.md 90: "F20 does not say what one action is"). If one letter is one comparison, F20 is against acts that go together. If one letter is a whole round, it is not. So F20 decides nothing here, but the chain reads it the first way.

**STATE.md 7** (modest-ramanujan) records Billy, Dec 28: "there are no adopted laws". So the older "decisions 3 and 4" are kept there as history. The note rests on them, as the chain does.

## 2. Claims

| # | Claim | Result |
|---|---|---|
| 1 | Only at the two; nothing is selected; every two others act | **Reading**, not forced (section 1) |
| 2 | `all_act`, `never_one_alone` | **Hold.** This is step 93's `every_other` read as doing. With this rule every old comparison is also done again at every beat: from one x and one y two beats give 5, 5, 4 events and 5, 5, 2 things (step 90 has both). The version without repeats was missing; I proved it (`all_ready_act`) |
| 3 | `passed_over`, `one_at_a_time_leaves_out` | **Hold.** But the premise `OneIn` also counts things that are not there. So it allows one comparison in all of time (`one_in_is_one_ever`). The fair premise, "at most one *ready* act is done", also works (`fair_leaves_out`) |
| 4 | "Any rule that looks at the two only" leaves something out | **Holds for "now".** Hidden: the rule may not see the number of the beat. If it may, it **fails** (`timetable`) |
| 5 | `ever_all`: "Say only that whether two things are ever compared depends on those two. Then nothing is left out" | The theorem holds. The **sentence fails**: without "names nothing", x with y is compared and y with x never (`ever_needs_names`) |
| 6 | `when_is_depth`, `beats_make_all`, `company_unseen` | **Hold,** given that all start items are there at one shared first beat |
| 7 | `one_history` | Holds, but says nothing for "all act". **Every** rule of doing has one history from one start (`any_rule_one_history`), also "one at a time, oldest first" |
| 8 | `two.obl`: 5 judgments | **Fails: there are 4.** All pass, the flip is refused. The fourth is empty: its reads tell all 90 cases apart, so they cover any answer at all |
| 9 | [y, x] is never made, 0.235 | **Holds** (0.2348; own program, and thing by thing in exact fractions for up to 4 acts) |
| 10 | 50 and 50: 0.986 | **Fails.** 0.986 is the chance of "not in the first 700 acts". After 1,500 acts it is 0.9852 and still falling. Never: about 0.984. (Large starts: e^(-π/4a), which gives 0.9844) |
| 11 | Endlessly many allowed things are surely never made | **Holds** (section 3) |
| 12 | Three things do not go together | **Fails as written** (section 4) |
| 13 | Least added distinction: none | **Fails for "now":** a shared beat is added (step 162: "*Supplied:* the beat"). True if one speaks of depth only |
| 14 | What it changes | **Mostly wording** (section 5) |

## 3. The chance argument
No gap. For each finite frame (M meanings) and start (s items), step 150's `ready_many` gives a floor N√N / (2M√(2M)) for the number ready, once N ≥ 2Ms and N ≥ 8M³. It does not depend on what was picked. So it holds for all runs at once, with copies, with items silent to all, and with parts silent to each other. So a comparison that is ready with N things there is ever done with chance at most about 4M√(2M)/√N. The rest is as the note says.

More is true. Of all that is ready then, the mean share that is ever made is at most that same number. So nearly all of it is left out. And even odds are not needed: any fixed positive odds that read only what the two mean do the same.

**In Lean core** (`late_ones_stay_out`): in every finite frame, at any record a run can reach, with n made things among N, let M³(K + N + L)² ≤ n³. Then any m given things are made within the next L acts with chance at most mL/K. Taking L = N again and again gives the endless form in one line, on paper.

## 4. The three things
- *First and third* (beats), *second and third* (`Blind.blind`): real.
- *First and second*, "the same act for ever": real, but there is a better one. "x with whatever is there" looks at the two only, has exactly one ready act at every step, and makes something new for ever (`comb_runs`).
- *All three:* give each comparison a number of its own, larger than the numbers of its makers. At beat n do the one whose number is n. Then whether *and when* u is compared with v depends on u and v only, company makes no difference, at most one act is done at a beat, and nothing is left out (`timetable`, `timetable_company`). It names, so decisions 3 and 4 exclude it. But the note says "No premise on names or meanings".
- *By chance:* let the odds fall fast with size (from one x and one y, 16^(-size)). They look at the two only and name nothing. All odds together are finite, so everything is made, with chance 1. Only decision 4 (meanings) excludes this. [paper; in the runs drawn, all 8 things of three start items were there after 40 acts, and all 16 of four after 150]
- *With decisions 3 and 4 it is true* for each way I found to read "only the two": now (`fair_leaves_out`), an order between two comparisons (a turn swaps [x, y] and [y, x], so none goes before the other), and odds (section 3).
- *Under "ever"* the three do go together: any fair run, one at a time.

## 5. What it changes
- Steps 26d and 58 are already about the bare frame. Step 90 gives them by depth, with no schedule. By `when_is_depth` the numbers of steps 148 and 162 are also the numbers of things at most n deep. So they too can be said without a beat. That is a gain, and it needs no reading of Billy's words.
- Steps 132, 138, 140 and 144 already say that chance and "one at a time" are supplied. No change.
- If "done" is accepted, one thing does come off the supplied list: that none is left out for ever (step 93, `can_be_put_off`).
- Step 140's "nothing made is ever crowded out for good" (CHAIN.md 767) is true of kinds and should say so.

## 6. Already in the chain
`all_act` (steps 52, 93; NEW-RESULTS 14o); `when_is_depth` and `beats_make_all` (step 90, `fixed_by_the_start`); "all at once leaves nothing out" (step 97, `all_at_once`). Near: `Audit15.one_at_a_time_never_does_all`, for pickers that read which meanings are present.
**New, as far as I found:** `passed_over`, `one_at_a_time_leaves_out`, `ever_all`, `company_unseen` as a statement, 0.235, and "endlessly many are surely never made".

## 7. What is still supplied in the bare frame
If "get compared" means done:
1. **The start:** which items, how many of each, who is other to whom, and whether it ends.
2. **One yes:** that anything is done at all (decision 1; without it `without_acts`).

Nothing else, for any question about which things there are and how deep. This is step 63's list again.
- *The beat is not on the list.* No question about things can see it. Every order that leaves nothing out gives the same things, each at the same depth (step 90). Only "what is there at one moment" or "the mix along the way" needs a schedule, and then it is supplied.
- *The view is not on it either.* It enters when a question reads more than comparisons (F12, F21).
- If "get compared" means only allowed, add a third: **that none is put off for ever.**

One question to Billy would settle it: "When you said only those two decide whether they get compared, did you mean whether they ever do, or only whether they may?"

## 8. Replacement wording

| In the note | Replace with |
|---|---|
| Answer | "In the bare frame there is no selection, so nothing looks around. If "get compared" means *done* (my reading; the session that asked wrote "may be compared"), then nothing is left out. In which order, or whether together, is not said, and no question about things can tell." |
| "To get compared is to be allowed *and* done." | "I read "get compared" as done. The chain reads it as allowed (step 93)." |
| Step 2, decision 4 | Add: "Asked about a selection, Billy said it reads the present state. That is wider than the two. So this holds only where nothing is selected." |
| Step 4 | "No decision asks for one act at a time, and none asks for all together. The chain reads F20 as one act after another (step 90)." |
| Step 5 | "Said by depth: none. Said as "all at each beat": a shared beat, which the chain calls supplied (steps 90, 148, 162)." |
| "5 judgments" | "4 judgments (the last one is empty: its reads tell every case apart)" |
| "One at a time leaves something out. Any rule that looks at the two only ..." | "One at a time leaves something out, if what is done *now* is settled by the two only (and by whether they have been compared), and not even by the number of the beat." |
| "Say only that whether two things are *ever* compared depends on those two." | "Say that whether two things are *ever* compared depends on those two only, by what they mean, with no names, and that some two others are compared." |
| "One start, one history." | Delete, or: "Every rule of doing has one history from one start. This one's is the things by depth." |
| "So three things do not go together: only the two matter; one act at a time; nothing is left out." | "Three things do not go together: what comes next is settled by the two alone, by what they mean and with no names; one act at a time; nothing is left out. (If the rule may name, or its odds may read size, all three go together.)" |
| "about 0.986" | "about 0.984" |
| "That goes against the Dec 29 answer." | "If "get compared" means done, that goes against the Dec 29 answer. If it means allowed, it does not." |
| "On this reading it is not open in the bare frame: all together." | "If the answer is about each moment, all act together. If it is about "ever", the order stays unsaid. This would overrule steps 90, 148 and 154, which call rounds supplied." |
| "Steps 26d, 58, 148 and 162 (rounds) are then about the bare frame." | "Said by depth, steps 26d, 58, 148 and 162 are about the bare frame, with no beat. Steps 132, 138, 140 and 144 stay as they are: they say what they supply." |

## 9. What I proved (`Audit20.lean`, core only, no `sorry`, axioms printed)
`one_in_is_one_ever`, `fair_leaves_out`, `comb_runs`, `all_ready_act`, `ever_needs_names`, `any_rule_one_history`, `timetable`, `timetable_all`, `timetable_company`, `few_are_hit`, `there_is_a_share`, `chances_are_there`, `many_ready` (step 150's count again, in whole numbers and without Mathlib), `late_ones_stay_out`.
Axioms: at most propext, Classical.choice, Quot.sound.

Not checked: the "allowed" files of other sessions were read, not rebuilt; `Blind.lean` was read only.
Programs: `numbers/never.c`, `numbers/things.py`, `numbers/weigh.py`, `numbers/thr.py`. Build: `build/`.
