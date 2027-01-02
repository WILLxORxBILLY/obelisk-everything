# Audit 17: MARK.md

Dec 29, 2026. Independent audit of `MARK.md`, `One.lean`, `Past.lean`, `one.py`. Everything marked [mine] is in `Audit17.lean` (Lean 4.15.0 core, no `sorry`, standard axioms; build order Finite, Past, One, Audit17). Nothing in the repository was touched.

## Short verdict
All Lean in the folder builds and says what its comments say. No statement is trivially true. The main result is real. Four things in the note are wrong or missing:
1. **The "yes" row is about events, not things.** If the list holds each thing once (step 85: a repeat is no new item), the same machine fails with any mind, even if acts may be repeated. [mine: `things_view_misses`, `list_once_misses`]
2. **x and y are at hand at every moment, for free.** The note does not say so. Without that, two hands and a forward mark fail; it takes three. [mine: `two_hands_no_free_start`; that three do is by argument, not Lean: two of them keep x and y]
3. **"The least" is too strong.** The note's own last row has two marks and no hand. And if all allowed pairs act at once, no mark, hand or mind is needed. [mine: `all_at_once`]
4. **`Past.no_bound` does not say what the note cites it for.** It lets the hand be the thing that reaches back. The claim is true, by another proof. [mine: `mark_falls_behind`]

## 1. `one_mark` and its definitions
- *Told only the meaning?* Yes: `next : Q -> Ch -> ...`. It is not told whether an act was stopped, whether the list has ended, or anything about the hand.
- *But the mind tells x from y by name.* The machine uses x and y as two different digits. Decision 3 is "no names", and steps 46 to 48 say no rule that respects the comparison can choose. So names are a third supplied thing. The two marks of `Past.lean` need no names, only an order.
- *Never back?* Yes: place + 1 or unchanged. "Waits at the end" really means "stops for ever", since nothing else can add to the list. It does not matter: makes_all gives endlessly many different things, so this machine never gets there.
- *`Fine` finite?* Yes: a finite list holds every state.
- *Several acts in a tick?* At most 9, seen in every run. They all use the old hand and the same mark, never each other's results, so nothing is smuggled in. But it is needed: the mark moves at every tick, and a mind that lets at most one pair act per tick always fails. [mine: `one_act_a_tick`] The note should say it.
- *One thing in the hand?* Yes at every moment. During a tick the acts can use four things: x, y, the hand, the mark.

## 2. The "no" rows
- *`roles_miss`*: holds; one thing serves for all runs. As written it makes one thing per moment. Many per moment, and marks that stay within D of the end, are covered by `reach_needed`. [mine]
- *`no_hand_misses`*: holds, wherever the mark goes. "No hand" must include: the thing just made cannot be used at once. Otherwise, at [x,y], make [x,[x,y]] and then `both`.
- *`once_each_misses`*: holds, not empty: x, [x,y], [[x,y],y], ... meets every hypothesis. [mine: `once_each_is_met`] The mark may skip or stay. Start things may come again, which is right. One gap: read literally, a hand cannot pick up a thing at a place the mark passes while nothing is made. Putting start things in as filler repairs it. `list_once_misses` has no such gap.
- Both premises of `once_each_misses` are needed: without "nothing twice", `one_mark` is a counterexample; without "forward", `hand_and_back` is.
- *Stronger* [mine: `list_once_misses`]: any fixed number of forward marks, any fixed number of hands, any number of acts per moment, acts may be repeated and the hand may take the result. If the list holds each thing once, something allowed is missed.

## 3. New parts of Past.lean, and `kept_once`
`no_hand`, `no_hand_at_once`, `must_reach_back`, `no_bound`, `no_bound_real`, `marks_are_kept`, `two_marks`: read line by line, all hold and are not empty (`log_enough` and `a_run_makes_all` meet the hypotheses). `Near` goes by thing, not by place, so a thing made again counts as near; that makes the statement stronger. `kept_once` speaks only of the ends of rounds; `marks_once` [mine] gives every moment.

## 4. Other small machines
| Machine | Everything? | Why |
|---|---|---|
| mark anywhere, no hand | no | `One.no_hand_misses` |
| no mark, mind told everything | no | `Past.roles_miss`, `reach_needed` |
| **one hand, one mark that may go back to the front, one question "the same thing?", nothing twice** | **yes** | [mine] `hand_and_back` |
| two marks, no hand | yes | `Past.two_marks` |
| all allowed pairs at once; no mark, hand or mind | yes | [mine] `all_at_once` |
| forward marks only, each thing once | no | [mine] `list_once_misses` |

Your guess was right. `hand_and_back` needs two states of mind and reads no meaning. "The same thing?" is itself supplied: comparisons cannot tell two things of one meaning apart. Not settled: whether meanings alone would do there, and whether two forward marks without a hand are enough when repeats are allowed.

## 5. My own simulation
`my/sim.c`, written from the Lean text, not from `one.py`.
- Same list as Lean, thing by thing, after 900 and after 4,000 ticks. `one.py` also agrees at 4,000.
- **From the true start, no short cut: all 92 allowed things of depth 0 to 3 are made** (2 start things, 2, 8, 80). The last comes at tick 12,261,003. `[[x,y],[x,[x,y]]]` comes at tick 12,046,881.
- After 12,261,004 ticks the list has 12,261,056 entries but only 92 different things. After 900 ticks: 913 entries, 6 different things.
- The law never stopped an act. The mark was never more than 97 places from the end.
- With a short cut (list started by hand at the thing's own plan): 140 of 140 random allowed things of depth 3 to 9 are made.

## 6. Meaning
- *"A repeat is a new event"* is a fair use of step 85. But then the list is F20's trace, not the list of things, and must be named so. The set of things made is the same either way; the machine's memory lies only in the order and number of repeats, which step 90 says the start does not fix.
- *Decision 4* (selection reads the present state only): the note says rightly that a mark is not in it.
- *P2, step 93*: carried. The mind only chooses among allowed pairs.
- *Credit*: right, not enough. Post 1943; Minsky 1961 proved tag systems universal (Cocke and Minsky 1964). Reading a tree level by level off a queue is also known: Feller and Ercegovac 1981; Preiss and Hamacher 1985, "Data flow on a queue machine". Titles and years checked in an index; I did not read the papers. Three meanings are a three-letter alphabet, so the "new" part of the yes row is an adaptation. I know of no source for the "no" rows with "each thing once", but did not search deeply.
