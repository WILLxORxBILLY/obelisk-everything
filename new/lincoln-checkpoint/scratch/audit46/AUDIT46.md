# Audit 46: "What makes something actually happen?"

Date: Dec 31, 2026 (UTC). Checked: `happen/HAPPEN.md`, `Happen.lean`, `Two.lean`, `happen.obl`, `happen.py`. Nothing outside this folder was changed.

## Verdict
**The main point stands, and I could not break it: rules that are found wrong if they are wrong never make a next act happen.** It holds for any records, also for rules on two worlds, half-done pairs, deadlines and beats.

**Four things around it fail:** "needs no rule" (2), "one can have one of them" (3), "all of it comes apart" (4), and the table, which does not say who tests.
**And Two.lean's reading is too strong.** Without a shared beat the four can go together, if the two may look at their own past acts.

Rebuilt: all, no `sorry`; `happen.obl` satisfied; `happen.py` the same numbers. Mine: `Audit46.lean`, core, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## (a) Is `Testable` the right reading?
It is one of two: *found wrong if it is wrong.* The other is *found right if it is right.*
- "There is one more act" is of the second sort: found right when the act comes [`one_more_is_found_right`]. It does force a next act. So line 14 is too strong. Line 48 has it right.
- Both at once is not to be had: such a rule says nothing at all [`both_ways_says_nothing`].
- Rules that compare two worlds: the same result, both may stop [`two_worlds`].
- Rules on what *may* happen say nothing of what does (codex branch, `occurrence/README.md`, line 9).
- **What is missing in HAPPEN.md:** testable rules can say *which* act is next, if there is one. Billy asked what "forces the next interaction". That half has a yes.

## (b) Does "it stops here" beg the question?
No. If only complete runs count, "it goes on" sits in the word "complete". And that such worlds are the only ones is itself not testable [`a_rule_that_makes_is_untestable`]. The codex README, line 11, says so for maximal paths.

## (c) In flight, deadlines, beats
- *In flight.* "A half-done pair is finished next" is testable. It says that after [x, y] only [y, x] may come. It does not say that it comes: a world that stops half done keeps the rule [`half_done`]. If both orders are one act, no half is ever on record, and nothing is "next".
- *Deadline.* In acts, it forbids the others to go on. By a clock, the clock's going on does the work.
- *A thing that needs a later act.* If it is there, the act is done already.

## (d) Point 4, and Two.lean
**"In step" is more than is needed, and it looks at others.** `in_step_looks_further` is right; the chain has it already (`a_barrier_looks_further`). It also reads depth.
- **"All of it" does not come apart into "in step" and "it goes on".** Those two give all of it, but all of it can be made out of step. What is exact: all of it = it goes on, *and there is some list of latest times* [`all_comes_apart`]. Each such list is testable. That there is one, is not.
- **No testable partner is the weakest.** Each shuts out some world in which all of it is made [`no_weakest`]. So "in step" is a choice.

**Two.lean.**
- `any_one_can_wait` and `only_those_two` are right. `may : Act → Prop` is "only those two" for a law with no memory. With the premise `can` it allows every act, so the theorem says: what may act, plus "it goes on", is not all of it.
- **If the two may look at their own past acts, it is false.** Rule: *each thing meets the less deep before the deeper.* It looks at the two, their depth, and whom each has met; at no other act [`own`]. It is testable by the record, never gets stuck [`own_step_world`], and in the bare frame with "it goes on" it gives all of it [`own_step_is_enough`, `in_the_bare_frame`]. No beat is shared.
  *Why.* Leave [p, q] out for ever. What would be made of it is missing for everyone, so each thing soon waits. All runs dry.
- *Its price.* It reads how deep things are and what they did. Decision 4, as 14o has it, says meanings, "not derivations", and "A policy that reads history belongs to a formulation". It also has to know which things there can be. So P2 may be kept, P1 is not.
- *By program* [`ownstep.py`]: it runs dry in every linked net I tried (bare frame, rows of three and four, four each other to the rest). With two pairs that are not linked it goes on for ever with [y, x] left out.
- *How often passed over.* That counts acts of others, and when one pair is overdue it stops others. So it looks at others.
- *The beat rule* is testable by one who has the record with the beats marked. "It goes on" is still in it: `f : Nat → …` has a list for every beat, for ever. That is the line, said of beats. "The beat is where the look at the others sits" is fair for acts put in a row: the next beat waits for all. What a beat gives is a moment at which a pair is late.

## (e) One line for the whole?
For two worlds that never join: one line only if they are in step with each other. No thing inside is other to both (round 42), so no one inside can test that. Each in its own step, it is one line for each world.

## (f) Point 5
In the bare frame with "only those two" and no memory it is false: the others can go on for ever and [y, x] never comes [`any_one_can_wait`]. It holds in step. It also holds in its own step, and then in a better form: *an act of x is forced by x's own going on to deeper things.*

## (g) "Required? By nothing inside"
Not fair as the algorithm uses the word. Billy requires it; that is the question. Say: nothing that could be found wrong supplies it. And "no one is there to find it out": things are there, but no act.

## (h) Tested by whom?
**The deepest hole, but it does not touch point 1.** Point 1 gives the reader the whole record, so it holds for all who see less. The table is about the reader who has the record.
- **One who only compares can test none of it,** if he does not know the start. All that he sees, each thing and what it means, could have been given, with nothing done. So no rule on acts that lets nothing happen can be found wrong by him [`comparing_tests_nothing`]. Nor can he find that a step has happened (step 60).
- With a known start he can find some: a thing silent to all in the bare frame. Not all: [x, y] made twice looks like [x, y] and [y, x] [`a_repeat_unseen`].
- **Point 2 does need a rule.** That [x, y] was made by x and y is what "thing" means (decision 2). That the makers *under* it were made needs "makers must be there" [`it_needs_the_law`; `what_a_thing_tells` assumes `Lawful`]. That rule is testable.

## (i) Known already?
- *Codex branch:* "No general implication to a next event", "Evidence of a birth can settle a past event without settling a next event" (`occurrence/README.md`, 9 and 11); a set of histories closed under parts has the empty one (`ActionLaw.can_stop`); what turns existence into a next event is "a requirement about future participation or another execution condition that excludes the stopped history" (`origin/Next.md`, 47). So the answer was there for menus and single conditions. New is: for every testable rule at once.
- *In computing* [from memory]: `all_adds_no_test` is known as machine closure (Abadi and Lamport) or feasible fairness (Apt, Francez, Katz). Rules on two worlds: hyperproperties (Clarkson and Schneider). Lamport 1977 and Alpern and Schneider 1985: right.

## (j) "The least, so forced"?
Line 16, "that one thing is enough": only with "in step", which is put in too.

## Replacement wording
- **Line 12, start:** "What has happened is shown by the made thing, for one who sees how it was made. For the acts under it one testable rule is needed: makers must be there."
- **Line 14:** "So rules that are found wrong if they are wrong can not force a next act. They can say which act is next, if there is one. A promise ('one more comes') does force one; it is found right when kept, and if it is not kept no one finds out. That it goes on for ever can be found neither wrong nor right."
- **Line 16:** "'It goes on' is not yet all of it: any one act can wait for ever. It takes a testable rule beside it. 'In step' is one, but it looks at others. 'Each thing meets the less deep before the deeper' is another: it looks at the two and their own past acts, and in the bare frame it is enough. It reads depth and history, which decision 4 leaves out. None of these is the weakest."
- **Line 18:** "For a part, given such a rule: x's going on to something deep proves that x has met all that is less deep."
- **Line 24:** "*Required?* Billy asks for it. Nothing that could be found wrong supplies it."
- **Line 25:** "*Added:* 'it goes on', one line for each world, and one rule beside it. Without such a rule, one line for each two."
- **Table:** head it "by one who has the record", and add: "By comparing alone, without knowing the start: none of these." Last row: "'One more act' is found right when it comes; 'for ever' never."
- **Two.lean, reading:** "For a law without memory: 'only those two', testable, one line and all of it do not go together without a shared beat. If the two may look at their own past acts and depth, they do, in the bare frame."
