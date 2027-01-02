# Grounding: what the comparison can say, what it can make, and where the area results stand

Agent-written, Dec 26 to 28, 2026, for Billy, by the Maldacena session. He asked to "rigorously ground everything in .obl and obelisk algorithm and theory". Eleven runs of the algorithm come first. Then each earlier result from this thread is traced to the register, or marked as outside it.

**[.obl]** = decided by `obelisk-lang`, with the stand-in core. **[Lean]** = every size, unless I say otherwise. **[scan]** = all cases of the size named. **[mine]** = my reading.

## In short

1. **Forced.** The comparison table is everything the comparison can say, and sums are everything it can make (steps 75 and 77). A bare start is F2's table D and nothing more.
2. **Corrected.** I had read decision 2 as forced by decision 3. It is not forced by that. From one x and one y, a step could rewrite instead of add, and no comparison would show it. Step 83 (Dec 28) has since given what does settle it for the bare register: adding is a construction the register already has, and taking a thing away is an extra assumption.
3. **Found by stripping a premise.** If only charged items act, the table is not enough. The least repair is the charge.
4. **Dissolved for questions, not for counts.** Which comparisons get made (steps 79 and 81) is open in the register. But in the bare frame the answer changes nothing that any question can read. Every rule leaves the same things present, comparing the same way. It does change how many copies there are, so it matters where copies are counted (Run D). With more pairs, a question sees one thing only: whether a sum is left out (Run E).
5. **A repeat is an event, not a thing.** Making the same comparison again adds to the history and to nothing else. This follows from the primitives alone (Runs F and G).
6. **What counts as a step depends on what may be read of a thing.** By comparisons alone, one x and one y have exactly one step. "Every new comparison is a step" is the same statement as decision 2 (Run H).
7. **From one x and one y, a rule that counts cannot stop and cannot withhold.** If who went first does not decide what there is, it makes everything that can be built, as "make every comparison" does (Run I). The start matters. It is the same from a start with as many of each meaning. From every other start with two meanings or more, some rule that counts withholds a comparison for ever (Run J). With more than one pair it is the same question: is the start already closed and equal? If it is, nothing can be withheld. If it is not, something can, except from one x and one y. That is now proved for every number of pairs (Run K). To ask that something happens in every world where two are other does not change this (Run L). Billy settled it on Dec 29: whether two things are compared depends on those two only. Then nothing can be withheld, from any start (Run M). So the start fixes all that can be made, and counting it gives a shape: for one pair three angles, which add up to a half turn exactly where the count runs away, as in a flat triangle (Run N).
8. **The area results are partly grounded.** Recovery, even crossings and "the least area is an AND" are `.obl`. The amounts (entropy, log₂ 3, the triangle law) are not. They need pooled counts, which `.obl` has no judgment for.

The new `.obl` files hold 1,054 judgments in 30 files. All hold. A second evaluator (`algorithm-20261223/checks/obl_eval2.py`, on branch `claude/obelisk-algorithm-walkthrough`) agrees on all 1,054. Turned round, none of the 1,054 is accepted. Seven files use words outside the eight (`build`; `word`, `enact`; `perp`). The rest use the eight words, plus `model`, which the reader still needs.

---

## Run A. What can the comparison say, and what can it make?

**Formulation (F12).**

| Field | Content |
|---|---|
| X | lists of n items in the frame V of F7 |
| S | the comparisons B(xᵢ, xⱼ) of F8, and which sums are neither (F6) |
| T | any question that shared turns (F18) leave alone |
| 𝒜 | every item may act |
| C | number of turns |
| Constant 1 | declared as a reading in the files; not used by the theorems |

**Test and force.** Determined. Same table, same answer. [Lean: `question_reads_table`; `.obl`: 75a, 75b]

**Certificate.** If two lists have the same table, at most 2n turns carry one to the other. [Lean: `carry`] The bound is reached for 1, 2 and 3 items on three pairs. [scan]

**Premises stripped.**

| Premise | Does it survive without it? |
|---|---|
| Vanishing sums as a separate reading | **Yes.** If the list makes up the frame, the comparisons give them. [Lean: `comparisons_alone`] |
| Nothing nonzero is silent to everything | Not needed. F8 proves it for V: "every nonzero profile pairs to 1 with some profile". |
| Every item may act | **No.** With charged actors only, two items with the same table can differ in charge. [`.obl`: 75c; scan] |
| More than one pair | Not needed. On one pair the result holds with no change. |

`obelisk-lang` found the first row. I had claimed that the sums were needed on one pair, and it refused the claim.

**Minimum repair** for the third row: the charge of each item, one bit each. It is enough when the actors form one connected piece, for two pairs and up to three items. With two separate pieces one also needs which piece an item is in. [scan: `ActorScan.py`] In general this should be the known theorem for groups that keep a quadratic form; I did not check a source.

**After composition.** Make new items without choosing, and test again. The new list has the same table whenever the old lists did. [Lean: `made_has_same_table`] So nothing made at any depth can show more than the start's table. [Lean: `start_is_its_comparisons`]

**Report.**
1. *Forced:* steps 75 and 77.
2. *Supplied:* the start's table D, and who may act.
3. *Minimum repair:* one bit for each item, only if actors are restricted.
4. *Next:* a proof of the charged case for every size.

**Outcome.** Prove; and unify, since steps 22, 46–48, 51, 53 and 56 are cases.

---

## Run B. Is decision 2 forced by the others?

Decision 2 says that a performed trace is a new item. I had written that decision 3 (no priority) and "no two things merge" (the premise of step 53) leave no other option.

**Formulation.** X: what a step may do, given one x and one y that are other. S: the start's table, decisions 1, 3 and 4, and no merging. T: does a step leave an item?

**Test.** Three candidates:

| A step… | Merges? | Is the order read? | Allowed by S? |
|---|---|---|---|
| rewrites both at the same moment | yes, x and y become one | – | no |
| rewrites one, then the other | no | no: both orders leave the same table | **yes** |
| adds an item | no | no | **yes** |

[Lean: `always_merges`; `.obl`: 77d, 77e; scan: `RewriteScan.py`]

**Collision.** The last two rows have the same record and give different answers. So T is **free**, and my reading is refuted.

**Minimum repair.** One bit, and it is the question itself: does a step leave an item? That is decision 2.

**Report.**
1. *Forced:* if a step leaves an item without choosing, that item is x + y (step 77).
2. *Supplied:* that it leaves one. This is also the choice that step 69 leaves open.
3. *Where the bit could come from:* the count does not say. If steps only rewrote, this start would stay one pair of two items for ever. "A step has happened" would then be a record, as step 60 says, and no comparison would show it.
4. *Next:* from three mutually other items the order of rewriting does change the table. So for larger starts rewriting would also need an order. [scan]

**Outcome.** Refute, with a witness.

**Later (Dec 28), step 83.** The framework session ran the next two steps of the algorithm. This run stopped at the collision.
- *Least added distinction:* a new item is a construction (`[a,b]`, D7). Removing an item is not, so it would be an added assumption (F13, F18). So the bare register adds.
- *Collision from a larger start:* once three mutually other items are present, rewriting needs an order or merges. Adding needs neither.

So point 2 above is out of date for the bare register: decision 2 is what the algorithm gives there. A formulation may still supply taking away. What this run refuted still stands: decision 3 and "no two things merge" do not force it by themselves.

---

## Run C. Which comparisons get made? (steps 79 and 81)

The chain says that a pair "fires". That is not an `.obl` word. It means that the comparison between two things that are other is actually made.

Step 79 found a law, `noCopy`, that singles nobody out and still stops. It refuses a pair when an item meaning u + v is already present. The question was left open.

**Formulation.** X: every world of items, every pair in it. S: what has been read so far. T: does the law compare this pair next? 𝒜: comparisons only (D1, F3); no names (decision 3, weaker reading); nothing kept from before (decision 4).

**Test.** Before the first comparison, S is the same in every world: nothing. So F15 applies to the law itself. Equal records, equal answers. The law says one thing about every pair in every world. [Lean: `blind_start`]

**Force.** Decision 1 says that something was compared. So the one answer is yes, everywhere. Every pair is compared, and every positive comparison is performed. [Lean: `every_positive_is_performed`]

**What becomes of `noCopy`.** It is a lawful law here. But it can refuse (u, v) only after performing (u, v). [Lean: `refusing_comes_after`; `.obl`: 23] So it fires what it refuses.

**Premises stripped.**

| Remove | What then stops the run |
|---|---|
| no names | a law that compares one named pair [`name_picks_one`] |
| no look except comparing | `noCopy` as step 79 states it [`view_refuses_unread`], or a law that counts the items [`count_starts_and_stops`] |
| nothing kept from before | a law that compares only once [`memory_stops`] |
| a step has happened | the law that never compares |

**Report.**
1. *Forced, if reading a comparison is making it:* every positive comparison is made. The premise "no anchor beyond the pair" (P2) is then not needed.
2. *Supplied:* decisions 1, 3 and 4, that comparing is the only way to look, and that reading a comparison is making it.
3. *Where a different law could come from:* a `view`. F21 says that it "belongs to the formulation (F12)". O7.2 calls such a record "a second supplied input".
4. *Next:* O6.1, which the register leaves open: "Is an interaction = applying a query to an argument and recording the outcome?" If yes, the firing law is settled for the bare register. The answer to F22 found the same day (`checks/TraceReading.lean`, `BothLaws.lean`) is a different point. It writes every query as a trace through a supplied view, and it holds for both laws.

**Attack, and what is left** (the framework session's two limits, recorded in step 81).

1. *The theorem covers the first round only.* Right, as proved. A law that remembers earlier readings can stop (`memory_stops`). Decision 4 as recorded excludes that: "A policy that reads history belongs to a formulation" (`NEW-RESULTS.md`, 14o). So each round starts with nothing read, and the theorem applies again.
2. *Decision 4 gives the law the meanings of what is present, and that is a look beyond comparing.* This depends on what a meaning is. F3 says that the profile is "the outcomes over all probes". So to have the meanings is to have read every comparison among the things present. If reading is making, they have all been made, and refusing afterwards changes nothing. If reading is free, the limit holds, and step 81's four counts can be read.

So both limits lead to one question, O6.1, and I did not settle it. My first version said "forced in the bare register" without that condition. That was too strong.

**Outcome.** Reduce. The reading of decision 3 (step 79) and "adding an item never changes the answer" (step 81) are not needed if O6.1 is yes.

---

## Run D. Does it matter which comparisons get made?

Run C ended on one question, O6.1: is reading a comparison the same as making it? The register says that this "cannot be derived from the core" (D6). So I asked the next question the method allows: could anything ever show the difference?

**Formulation.** X: two runs from one x and one y, each under any rule at all. The rule may use names, memory, the round number or a count. One premise: only a comparison that comes out "other" leaves a new thing (decisions 1 and 2). S: every judgment of F15 and F16, over every question that D7's grammar can build, with or without the constant. T: which rule was followed?

**Test.**
1. A judgment depends only on which meanings are present, not on how many copies there are. [Lean: `same_recovery`, `same_force`]
2. Once the comparison of x and y has been made, the meanings present are x, y and x + y. That holds after every round and under every rule. [Lean: `same_three`]

So every judgment has the same verdict under any two rules, at any two rounds. [Lean: `no_judgment_tells`] In `.obl`, a run that stopped at four things and a run with twelve give the same 80 verdicts. [24a, 24b]

**Force.** T is free, and no question can narrow it.

**What that means.** By F21 and F22, two histories are the same state when no view of them ever differs. F21 leaves the view to the formulation. So: for every view built from questions (D1, D7), the rules lead to one state. For a view that counts copies, they do not.

**What does differ:** the number of copies. The chain does count copies, as weights (steps 58, 78 and 80), so there the rule matters and must be stated. A count is not a question in D7's grammar, and copies answer every such question alike (`Copies.lean`). So counting is something a formulation adds. The framework session raised this point; my first wording, "one state", left the condition out.

**Checked against a question that does matter.** The first step can be told. Before it, "x and y disagree here" is true of everything present; after it, it is not. [Lean: `first_step_shows`; `.obl`: 24c] So whether a step leaves a new thing (decision 2) is a question that comparisons can see, and step 83 answers it for the bare register. Which later comparisons get made is not such a question.

**Limit.** This is for one pair, which is what the bare frame has (step 60). If more pairs are supplied, a rule that leaves a pair out can leave a meaning out, and then a question can tell (Run E).

**Outcome.** Unify, with a condition: for every view built from questions, the open branches of steps 79 and 81 are one state.

---

## Run E. The same question with any number of pairs

Run D covers one pair. It ended with a limit: with more pairs, a rule might leave a meaning out, and then a question could tell. This run settles when.

**Formulation.** X: two runs from the same start, any start. One makes every comparison. The other follows any rule at all. S: every judgment of F15 and F16. T: which rule was followed?

**Test.** Two steps. The second needs no premise on the comparison itself.
1. Premise: some anchors tell the meanings apart (F7: things that no comparison separates have one meaning). Then judgments see exactly which meanings are present. [Lean: `answers_are_meanings`]
2. The two runs have the same meanings at every round exactly when the rule *leaves nothing out*: the sum of any two present things that are other is there by the next round. [Lean: `same_iff_nothing_left_out`]

**Force.** There are two answers, because there are two times to ask.
- *At every round:* no question ever tells the rule from "make them all" exactly when no sum is ever late. [Lean: `no_question_tells_iff`]
- *In the end:* the same things are present exactly when no sum is left out for good. [Lean: `same_in_the_end_iff`] A late sum shows until it comes.

**The two sides, on four things in a row** (a other to b, b to c, c to d):

| Rule | After two rounds | The 231 questions |
|---|---|---|
| make every comparison, once for each pair | 58 things | – |
| refuse copies (`noCopy`, step 79) | 34 things | all the same [`.obl`: 25b, 25c] |
| compare only while fewer than five things are present | 10 things, three sums left out | 6 come out different [`.obl`: 25a] |

(58 is with each ordered pair compared once, as in step 58. If a repeat counts as a new thing, it is 64: six comparisons are made twice. Run F says which is which. The 231 answers are the same either way.)

The third rule names nothing and favors nothing. So "nobody is singled out" does not exclude it.

**What counting can show.**
- *A count with signs: nothing.* If a comparison is made in both orders or not at all, the two new things cancel. So the signed total is that of the start, under every such rule. [Lean, any size: `signed_count_shows_no_rule`]
- *A plain count: the rule.* One rule keeps making copies and the other stops.
- *Shares, on one pair:* only from an uneven start. From equal counts, every rule that singles out nobody keeps them equal. [Lean: `even_stays_even`]

**Where the rule belongs.** F12 says: 𝒜 is the "home of A1 (execution law) and A2 (selection)", and "the execution law and selection are _components of a formulation_". So the bare register does not owe this answer. [mine; the framework session checked the quotes and accepts the reading as mine]

**Report.**
1. *Forced:* refusing copies makes no difference to any question, from any start.
2. *Supplied, by a formulation with several pairs:* one bit. If it asks at every round: may a sum be missing at some round? If it asks only in the end: may a sum be left out for good?
3. *Supplied, by a formulation that counts copies:* the rule itself.
4. *Next:* what the shares do in the long run. Notes in `checks/pending/README.md` (Lincoln session) say that with more than one pair they even out when every comparison is made. I did not check that.

**Outcome.** Reduce. For questions, the fork of steps 79 and 81 is one bit, and on one pair it is no bit.

---

## Run F. Does making the same comparison twice make a second new thing?

Step 85 left this as one open choice. Billy, Dec 28: "Idk, follow the math and logic and theory".

**Formulation.** X: runs of the law "a comparison that comes out other may be made", with any order and any repeats. S: which comparisons were made. T: how many things are present, and how many events have happened.

**What a thing is.** The wording of decision 2 implies an answer. The option that Billy adopted on Dec 24 reads "an item is a derivation", and its limits say "two items with one profile differ only by derivation." The second time, the profile and the derivation are the same. So by that wording it is the same thing. Repeats were not the question that day, and a session wrote the wording. So this is a reading of it, not a separate choice that Billy made. (My first version said that decision 2 "already says it". The framework session corrected that.)

**What an event is.** The language's blueprint keeps the two apart: "The semantic identity binds the declared profile, typed input and required equality. The event identity binds a distinct occurrence and causal parents." And: "An independent repetition receives a new occurrence even if the source bytes match." So the second time is a new event. (These two are meaning and occurrence. "Same construction" is neither, so the blueprint supports the event and does not settle the thing.)

**Test.** Does S settle T?

| | Settled by which comparisons were made? | Why |
|---|---|---|
| number of things | yes | order and repeats do not change it [Lean: `order_and_repeats_do_not_matter`] |
| number of events | no | the law never forbids a repeat and never says how many [Lean: `law_leaves_how_often_open`] |

[`.obl`: 27, all 16 runs with each of two comparisons made 0 to 3 times]

**Premise stripped: "rounds".** With one x and one y, the ten comparisons two deep give (5, 5, 2) things in any order and with any repeats. [Lean: `two_deep`] So step 58's numbers need no rounds. The (5, 5, 4) needs rounds, and that each round makes every comparison again. Without that, the number of events that mean x + y can be anything. [Lean: `any_number`]

**Report.**
1. *Implied by the wording of decision 2:* a repeat makes no new thing. The place to push against it is invariant 14, "A correction creates a new accountable occurrence." (step 85)
2. *Not lost:* the trace keeps it (F20). Things and events are both read from the one trace. So no collision can decide between them (step 85).
3. *Supplied, by a formulation that uses counts as weights:* which of the two it weighs. If it weighs events, it must also say how often each comparison is made.
4. *Limits.* In step 58's sense the count of things is read by depth. Along a run in some other order, shares still depend on the order (Lincoln session, `checks/pending/README.md`). The match of the quotes to this question is mine. The framework session checked decision 2 at its source, tried to break the argument ("derivation" could mean the whole history up to an act) and accepted it: F13 says that "the same DAG admits several orders", so order is no part of what a thing is. Step 85 now says the same.

**Outcome.** Reduce: the open choice of step 85 is not about what exists. It is about what gets weighed.

---

## Run G. The same question from the primitives alone

Run F leaned on the wording of decision 2. Billy: "figure it out mathematically and forcibly using obelisk algorithm and grounded in .obl and primitives". So this run assumes no decision. The framework session worked on the same question at the same time and reached the same answer by another road (step 89, `checks/CopyUnseen.lean`): the two judgments are defined over sets of cases, so a copy is not seen. This run adds the exact test, the levels, and corrections. The framework session then attacked this run, accepted it, and rewrote step 89 with the exact test.

**Formulation.** X: entries in a list, each made from what came before. S: any readings of an entry that are kept. T: is the entry new, that is, does it change any judgment?

**The test.** An entry changes no judgment exactly when something already there gives the same answer to every kept reading. [Lean: `adds_nothing_iff_twin`] `.obl` has a word for it. `perp` proves that no two entries are "hidden twins".

**Every level the register offers:**

| What is kept about a thing | first [x, y] | [y, x] after it | x changed by y and back | [x, y] again |
|---|---|---|---|---|
| comparisons (F3) | new | twin | twin | **twin** |
| the order sign too (step 26) | new | new | twin (with this file's signs) | **twin** |
| how it was built too (F13) | new | new | new | **twin** |
| when it was made too | new | new | new | new |

[`.obl`: 28a to 28d]

**Force.** Whatever is kept about what a thing *is*, the repeat is not new. [Lean: `again_is_not_new`] If it counts as new, then something reads *when*. [Lean: `new_needs_when`]

**Is "when" kept?** F21 gives the rule: the state is the coarsest record that still answers every future question. No future tells a history with a repeat from the same history without it. [Lean: `repeat_never_changes_the_state`; `.obl`: 29] So the least record drops it. No collision is needed for that.

**The best argument against, answered.** (Run H adds a condition: this needs construction to be read.) Invariant 14: "A correction creates a new accountable occurrence." A correction is not a repeat. It is built in another way, so it is new by the same test, with no reading of when. [Lean: `correction_is_another_construction`; `.obl`: 28d] And the blueprint says where a repeat goes: "The **history** records which events occurred, including re-observation, dissent and corrections." It keeps that record separate from the working state.

**Report.**
1. *Forced:* a repeat makes no new thing, at every level above "when". Decision 2 is not used.
2. *What decision 2 does decide:* whether [y, x], and a thing changed and changed back, count as new.
3. *Minimum repair, if someone wants repeats to count:* one reading of when, or one judgment that counts. The register has neither. D7 asks whoever adds one to say so.
4. *How many things there are* depends on the level. After two rounds from one x and one y: 3 by comparisons, 6 by sign, 12 by construction. No level counts repeats.
5. *Limits.* `perp` does see an entry that is listed twice, and it reports it as a hidden twin. `covers` and `force` do not see it. I listed five cases twice in each of the 22 files that use only those two: all 988 verdicts stayed the same. That was a one-off and is not saved as a check. In 29, "3" stands for "3 or more".
6. *One more limit (Lincoln session, step 89).* "No future tells them apart" compares the same acts after both histories. A law that counts entries, or that chooses an act by symmetry, could act differently when a repeat is listed as a second entry. Such a law is supplied (step 79). What is there must be fixed before it runs, and that is what this run fixes.

**Outcome.** Force. In the bare register the answer is no.

---

## Run H. What counts as a step?

The chain said two opposite things. Step 26e: a turn done twice "is the same as nothing", and that is forced. Step 89, with Run G: x changed and changed back is a new thing. Both use F21, and both cite decision 2.

**Formulation.** X: histories of comparisons, from any start. S: a *view*, that is, any set of yes-or-no readings of a thing. T: is this comparison a step? It is a step when it changes the state: some question comes out different, now or later (F21, F22).

**Test.** A comparison is no step exactly when what it makes has a twin among what is there. This holds for any view, finite or not. [Lean: `no_step_iff_twin`]

**Collision.** So the two steps of the chain answer for two different views.

| What may be read of a thing | Steps, from one x and one y | Is "there and back" the same as nothing? |
|---|---|---|
| comparisons only | exactly one, ever [Lean: `one_step_only`] | yes (26e) [`.obl`: 32] |
| any k readings | at most 2^k [Lean: `few_steps`; `.obl`: 33] | depends on the readings |
| how it was built | every new comparison [Lean: `every_first_time_is_a_step_iff`] | no (89) |
| when it was made too | every comparison, repeats included (Run G) | no |

**What the foundations read.** F13, O13.1: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace." So in the bare setting the first row holds. Run G said that a correction is a new thing without this condition. That was too strong. It is new in the trace, and in the state only if construction can be read.

**The exact line.** Every comparison made for the first time is a step *exactly when* the view tells every two constructions apart. [Lean: `every_first_time_is_a_step_iff`, any frame, any start] So these two sentences say the same:
- "An item is a derivation" (decision 2).
- "Each new comparison is a step."

No finite list of yes-or-no readings gives that. [Lean: `finite_views_miss_steps`] So the endless run of step 54 is real as constructions, and no finite set of questions can see it.

**Report.**
1. *Forced:* the number of steps, once the view is given.
2. *Supplied:* the view. The bare setting has comparisons. Decision 2 adds construction to the record, and O13.1 says what makes it readable: interactions that "consume, disclose or alter permissions (A1)".
3. *The supplied list gets shorter.* Several items on it are one choice: how far down a thing may be read. Tested on all 127 runs of up to three comparisons. [`.obl`: 34]

| Item | comparisons | the sign too | how it was built too | when and how often too |
|---|---|---|---|---|
| the order sign (26) | no | **yes** | yes | yes |
| is it a trace: what a second pair needs (59) | no | no | **yes** | yes |
| which of its makers is named first (26f, 47) | no | no | **yes** | yes |
| how many comparisons are behind it | only odd or even | only odd or even | **yes** | yes |
| when, and how often (89, 90) | no | no | no | **yes** |

"Yes" means that `covers` holds: what is read settles the item. Each "no" is a collision, so it holds for longer runs too. Each "yes" under "how it was built" holds for every run, because the item is a function of the construction.
4. *Not of this kind:* the start, decision 1, the law, and the real completion.
5. *The framework session's review, taken in.* 26e is right as "the same as nothing to every comparison". And the list gains no item: decision 2 already makes the choice for construction. What it adds is that the state of decision 2 is finer than anything the pure fragment can observe.

**Outcome.** Unify: 26e and 89 are one theorem with two views.

---

## Run I. From one x and one y, can a rule that counts hold a comparison back?

Steps 79, 81, 93 and 97 ask which comparisons get made. A rule of the present state reads meanings only (decision 4), and with the least view not even how many there are (step 97). Step 97 adds that a view which shows counts brings the question back. This run settles that case.

**Formulation.** X: rules that count. The answer for u with v reads how many things mean u, how many mean v, and how many mean u + v. The rule may refuse for a while and allow again. It may treat "u with v" and "v with u" differently. S: two premises.
1. The first comparison is allowed (decision 1).
2. Who went first does not decide what there is: nothing that some run makes is ever shut out. This one is adopted. It is step 90's demand that what there is should not depend on a choice nobody supplied.

T: which comparisons get made?

**Force.** From one x and one y:
- No run ever stops. [Lean: `ceiling_never_stops`]
- Things of all three meanings are made without end. [Lean: `no_meaning_left_behind`]
- Nothing is withheld: if u and v are made in some run and are other, so is [u, v]. [Lean: `nothing_is_withheld`]
- So everything that can be built is made. That is what the chain's rule makes, and it was not assumed. [Lean: `everything_is_made`, `chains_law_qualifies`]

**Why.** A rule that counts cannot tell y from x + y. So every run has a mirror in which y and x + y trade places, and the rule answers the same in both. Both runs begin with the same start and the same first comparison, x with y. After it there is one thing of each meaning. But the two records are not the same: x with y was compared, and x with x + y was not. To stop, or to withhold, the rule would have to know which is which.

**Premises stripped.** Each one is needed. [scan: `StoppingLawScan.py`]

| Remove | A rule that then stops |
|---|---|
| who went first does not decide | `noCopy`: after [x, y] it never makes [y, x] |
| only counts are read, so no meaning is named | "only x with y" stops at x, y, [x, y] |
| only counts are read, not how a thing was built | "only start things" stops at x, y, [x, y], [y, x] |
| the first comparison is allowed | "never" |

The scan also ran every rule that counts, up to 7 things (15,438 cases at that size). None stops at one set.

**Report.**
1. *Forced:* a rule that counts, under the two premises, makes the same things as "make every comparison". The premise "no anchor beyond the pair" (P2) is not used.
2. *What a rule can read, and what is settled:* which meanings are present (step 97); how many (this run); how a thing was built (step 95: such a rule reads one thing more, so it is supplied).
3. *Limits.* One pair, from one x and one y. The second premise is adopted, not derived: without it, step 93 ranks rules and does not forbid any. `.obl` has no word that counts, so this run has no `.obl` file.
4. *Next:* other starts on one pair (Run J), then more than one pair.

**Outcome.** Force, for rules that count.

---

## Run J. From which starts can a rule that counts stop, or withhold?

Run I begins with one x and one y. Is its result special to that start?

**Formulation.** X: rules that count, as in Run I. S: one pair, and a start with any number of things of each of its three meanings. "Stops" means: the rule acts, and every run ends with the same things. T: which starts let some rule stop?

**Force.** Some rule stops exactly when two things are true of the start. [Lean: `stops_iff`]
1. All three meanings are there.
2. One of them is strictly the most common.

**Why.**
- *If both are true,* this rule stops: "compare u with v only when what they make is strictly the most common". It only ever makes more of the most common meaning, and it ends when the two rarer kinds are used up. [Lean: `rarer_stops`]
- *If not,* two meanings are tied somewhere, or one is missing. A rule that counts cannot tell tied meanings apart. So a run can be steered so that the one that began behind never gets ahead. [Lean: `keeps_order`] But the last comparison used up its kind of pair, so what it made is about as common as the product of the two others. It had to be ahead from the start.

| Start: x, y, x + y | Can a rule stop? |
|---|---|
| 1, 1, 0 (one x and one y) | no |
| 1, 1, 1 | no |
| 2, 2, 2 | no |
| 0, 2, 3 | no |
| 1, 1, 2 | yes, at 6 things |
| 1, 2, 3 | yes, at 10 things |

**Withholding without stopping.** Take rules that act and meet Run I's second premise (who went first does not decide). Some such rule withholds a comparison for ever exactly when the three counts at the start are not all equal. [Lean: `withholds_iff`] One start is left out of that statement: one thing each of two meanings and none of the third. That is the start of Run I, which settles it: nothing is withheld.
- *A rule that does it, if one meaning is strictly the most common:* never begin a pair with that meaning, and refuse any comparison that would let another meaning catch up. [Lean: `top_withholds`]
- *A rule that does it, if one meaning is strictly the rarest and there are two or more of each other:* the same, with the rarest. [Lean: `rare_withholds`]
- *Why not from a balanced start.* Every renaming of the meanings keeps the start. So if one pair is withheld, so is its twin of each of the six kinds, and then nothing is left to do. But from a balanced start no rule stops. [Lean: `balanced_withholds_nothing`]

| Start: x, y, x + y | Can a rule withhold for ever? |
|---|---|
| 1, 1, 0 (one x and one y) | no |
| 1, 1, 1 or 2, 2, 2 | no |
| 2, 1, 0 | yes |
| 2, 2, 0 | yes |
| 0, 2, 3 | yes |

**Second road.** Every rule that counts was run from twelve starts, up to 6 to 9 things: which starts let a rule stop agrees each time. So do nine starts with the stopping rule, in every order. The two withholding rules were run at random from ten starts, 45 comparisons each time: they go on, and never begin a pair with that meaning. [scan: `WhichStartsScan.py`]

**Report.**
1. *Forced:* a rule that counts can stop only if the start already points out one meaning. It can withhold only if the start holds unequal numbers. The rule adds nothing of its own. The difference was in the start.
2. *This narrows Run I.* Its result does not hold from every start. It holds from one x and one y, and from balanced starts.
3. *Beside step 97.* From x and y only, with more than one of either, a rule that counts can withhold. On one pair, a rule that reads only which meanings are present cannot, under Run I's two premises: once all three are present it allows all or none (step 97), and with none it would stop, which no rule does from such a start (`acts_then_never_stops`). So this is one more thing that a view which shows counts would bring in.
4. *Limits.* One pair. As in Run I, rules that count are outside the bare register, and there is no `.obl` file.
5. *Next:* more than one pair (Run K).

**Outcome.** Force, for rules that count.

---

## Run K. With more than one pair, from which starts can a rule that counts withhold?

**Formulation.** X: rules that name no meaning. Such a rule may read how many things there are of every meaning. It must give the same answer when the whole record and the pair are turned together (step 81). S: any number of pairs. T: from which starts can such a rule stop, or withhold?

Call a start *balanced* when the meanings that can act there are:
- closed: if u and v are there and are other, u + v is there too;
- equal: as many things of each;
- joined: each can be reached from each other one through pairs of others.

Examples: as many of each meaning but the blank one; as many of each of the ten meanings that a path of four makes.

**Force, from a balanced start.**
- No such rule acts and always stops at the same things. [Lean: `no_law_stops`]
- If who went first does not decide what there is (Run I's second premise), a rule that acts never stops. [Lean: `never_stops`]
- Then nothing is withheld, and everything that can be built is made, as under "make every comparison". [Lean: `nothing_is_withheld`, `everything_is_made`, `chains_law_qualifies`]

**Force, from every other start.** Let the part of the start that can act be joined: the things that are other to some start thing. The rest are silent to all. They may be there in any number, and a rule may read how many there are; nothing changes. [Lean: `idle_same`] Then some such rule withholds a comparison for ever exactly when the acting part is not both closed and equal, and is not one x and one y. [Lean: `whole_answer_idle`] From one x and one y nothing is withheld, on any number of pairs. [Lean: `pair_nothing`, built on Run I] "Withheld" is about the runs of the rule itself: no run that the rule allows ever makes it.

*The rules that do it.* In the first three, some meanings are the top ones. The rule never begins a pair with a top meaning and ends it with another one, and it refuses any comparison that would let another meaning catch up. It knows the top ones by their counts alone. What it puts off can always be done later.

| Start | What the rule does |
|---|---|
| some meaning is there twice or more | the most common meanings are the top ones [Lean: `withholds_iff`] |
| one of each, with a triangle: three that are other, one the sum of the two others | first raise every meaning that is on a triangle to two; those are the top ones [Lean: `line_withholds`] |
| one of each, no triangle, but two pairs with one sum | first raise those sums to two; those are the top ones [Lean: `hub_withholds`] |
| one of each, none of these | do both orders of the clear pairs, one pair at a time, and nothing else [Lean: `pair_withholds`] |
| a star: one x other to all the rest, the rest silent to each other, two or more | never begin with an x-like meaning and end with a y-like one [Lean: `star_withholds`] |

*The difficulty* is the first comparison. After a with b, the new thing a + b is there once, like a start thing. From one x and one y no rule can tell which is new. With more things there is a way each time:
- With a triangle, the rule first adds to meanings that are already there. The meanings present do not change, so nothing gets lost.
- When two pairs have one sum, that sum is the one meaning on two lines.
- Else, call a pair clear when its sum cannot be mistaken for a or for b, as far as the numbers of others tell. There is a clear pair unless the start is a star. [Lean: `leaf_end`, `star_of_same`] The proof counts odd and even: if no pair is clear, every pair has an end with one other only.

**Several acting pieces, silent to each other.** Then a rule can leave a whole piece alone.
- *If two pieces differ in size,* some rule never compares two others of the smaller one. It goes on in the larger one. The rule: "compare two others when their piece has N meanings or more". It names nothing, and it reads only which meanings are present. [Lean: `piece_ignored`]
- *If the pieces are all alike,* each closed and equal, and shared turns can swap them, nothing is withheld. [Lean: `alike_nothing`]
- *If every piece is one x and one y,* and shared turns can swap them, nothing is withheld either. [Lean: `Pairs.nothing`] A rule may read one copy while it acts in another; that does not help it.
- *Not settled:* pieces of one size that are not alike, and copies of a piece that allows withholding by itself. I expect that some rule withholds in both.

So there are two ways to leave something out: refuse a kind inside a piece, or ignore a piece. The second needs no counting, and it works in a closed world. Along its runs something can always act [Lean: `piece_goes_on`], so "there is an allowed pair at every reached record" does not exclude it. The premise "something acts in every world where two are other" does: in a world that is the smaller piece alone, this rule does nothing.

**Why a balanced start leaves no room.** Suppose every run ends at the same things. The start is balanced and the rule names nothing, so the end is balanced too. But the last comparison used up its kind of pair. So the meaning it made is as common as the product of two others, and more, because it was there at the start. In a balanced end all three are as common. Both cannot be true. For withholding: turns carry any ordered pair of others to any other such pair. [Lean: `Round.spread`] So if one pair is withheld, so is its twin of every kind, and then nothing is left to do.

**Second road.**
- 18,600 rules were drawn at random and run from balanced starts and from copies of one x and one y, on one, two and three pairs. Every rule that stopped ended differently in another order. The withholding rules were run at random from eleven other starts, and went on each time. [scan: `BalancedScan.py`]
- On two pairs the 15 meanings are the lines between six points, and 137 joined starts with one thing of each are not closed. A search found a rule that stops for 135 of them, and a separate program replayed each in every order. The two others are one x and one y, and a star. That is what the theorem says. [scan: `TwoPairsStarts.py`, `TwoPairsLaws.txt`]
- Clear pairs were counted on every connected graph up to six points and on 6,000 larger ones: none exactly for stars. [scan: `LooseEndScan.py`]

**Report.**
1. *Forced:* a rule that counts can withhold unless the start is already complete and even, or is the smallest one.
2. *So with counts in view, "make every comparison" does not come out by itself,* from almost every start. It does from one x and one y.
3. *It can happen with the least view too.* From one thing each of a path of four, a – b – c – d, take the rule "compare u with v when each is other to all but two of the meanings present". It names nothing, and it reads only which meanings are present. It does b with c and c with b, and stops at the same six things in every order. So it withholds a with b. [Lean, core: `PathLaw.lean`] No selection can always give an allowed pair there. [Lean: `no_total_selection`] So the premise "something acts in every world where two are other" excludes this rule. D7 does not supply that premise by itself (step 97).
4. *Limits.* The rule reads counts of meanings, not how a thing was built. Rules that count are outside the bare register (decision 4, step 97). The second premise is adopted. For several acting pieces only the three cases above are settled. `.obl` has no word that counts, so there is no `.obl` file.

**Outcome.** Force. Complete on any number of pairs when the acting part is joined. In part for several pieces.

### Run L. Does it help to ask that something happens in every world where two are other?

Billy, Dec 29: "Yes, require it". I had told Billy that this stops a rule from ignoring part of the start. I had tested that on two rules only. It is wrong.

**Collision.** Take a rule that ignores the smaller piece. Change it only in worlds where it does nothing: there, let it do everything. Now it meets the demand. But its own runs never reach those worlds, so nothing in them changes. [Lean: `every_world_adds_nothing`, `piece_ignored_every_world`, `BalancedStart.lean`] The same works in one joined piece, a – b – c – d, for a rule that reads only which meanings are present: it always goes on, and never compares a with b. [Lean, core: `ActsInEveryWorld.lean`; scan: `EveryWorldScan.py`]

**Report.**
1. *Forced:* the demand alone does not give "make every comparison". It speaks of worlds that a run may never be in.
2. *It does give it* in a closed world that hangs together, if the rule names nothing and reads only which meanings are present (step 97).
3. *Enough, first way:* whether two things are compared depends on those two only (P2). Then the demand adds nothing. [Lean: `only_the_pair`]
4. *Enough, second way:* the demand, and "more things never take a comparison away". [Lean, 16 meanings: `kept_in_company`]
5. *Supplied:* which of these to adopt. The chain records "no priority" as P2, but P2 says more than "nobody is singled out" (step 79).

**Outcome.** Force. The demand is too weak by itself.

### Run M. Whether two things are compared depends on those two only

Billy, Dec 29: "Yes, only those two". This is the first way of Run L, item 3.

**Report.**
1. *Forced,* with decisions 1 (something happens), 3 (no names) and 4 (the rule reads meanings): every two others may be compared, whatever else is there. Nothing is withheld, and there is always a next comparison. [Lean, every frame and start: `OnlyThoseTwo.lean`; `.obl`: `35_only_those_two.obl`]
2. *No longer supplied:* that who went first shuts nothing out. Runs I to L adopted it. It follows from "only those two" alone. [Lean: `order_shuts_nothing`]
3. *Each premise is needed.* Take one away, and some rule leaves a comparison out. [Lean: `without_names`, `without_meaning`, `without_acts`; Run L for "only those two"]
4. *Still open:* which comparison comes next. A run can put an allowed comparison off for ever. [Lean: `can_be_put_off`]
5. *What Runs I to K are now.* They say what a rule could do if a formulation lets it look around.

**Outcome.** Force. Complete.

### Run N. How many things can be made, and what does the count look like?

Billy, Dec 29: "yes keep going. aggressively and rigorously. do a breakthrough". Step 130.

**Collision.** Two starts can allow the same comparisons and hold different numbers of things. So the count says more than the rule does.

**Least repair.** Count each thing once, by how it was made (decision 2), with a weight for each start item. Nothing else is needed. [Lean: `mem_upTo`, `W_succ`]

**Report.**
1. *Forced:* the count obeys one equation. For one pair, read twice each count as a cosine, and take the three angles as the sides of a triangle on a sphere. Then the equation is the law of cosines, and the start is the corners. What is not in the start has a right corner. [Lean: `triangle_of_total`, `corners`]
2. *Forced, every frame and start:* the count is finite exactly when it has a shape, one unit vector for each meaning, silent ones at right angles. [Lean: `finite_iff_shape`, `walls`]
3. *Forced, every frame and start:* it runs away exactly where the shape goes flat. For one pair: where the three angles add up to a half turn. This is a second triangle, with the three angles as its corners. (Corrected Dec 29: I had taken the two for one.) [Lean: `edge_iff_flat`, `edge_iff_half_turn`]
4. *Numbers:* from one x and one y, 3√3 times as many things for each further start item, and a flat triangle of 54.74°, 54.74°, 70.53°. [Lean: `one_x_one_y`; scan: `ShapeScan.py`]
5. *Supplied:* the weight. It is a tool for adding up; it says how near the edge one is.
6. *Limits:* this is a count, not a space. Points 2 and 3 are the known condition for tree counts, read as a shape. That reading is open because the table is symmetric: 2P(m + n) is the same from m and from n. (The framework session's review.) `.obl` has no word for amounts, so there is no `.obl` file.
7. *Seen, not used:* for one pair, with 4P written as x, y, z, the three equations say where the polynomial x² + y² + z² − xyz has a slope of 8w. That is Fricke's polynomial for the traces of two matrices and their product. I did not follow this up.

**Outcome.** Force. Complete for the statements above.

### Run O. Which comparison goes next, if none is favoured?

Billy, Dec 29: "keep going". Step 132.

**Collision.** Two runs from one start can both be allowed, and one does x with y a thousand times more often than the other. So the rule does not say how common the kinds are.

**Least repair.** Say how the next one is picked. The least that favours none is equal chance for each ready comparison. That it is equal follows from Billy's answer in Run R. That chance picks is *supplied*.

**Report.**
1. *Forced, one pair:* from any start with an x and a y, all three kinds end up equally common. [Lean, the process itself: `balance`]
2. *Forced, every frame, for the growth law of large starts:* differences between two kinds that are other die out, only even proportions last, and all kinds that hang together end up even. [Lean: `differences_die`, `only_balance`, `Together.even`] That large starts follow the law is Kurtz's theorem, cited.
3. *Solved, one pair, large starts:* the squares grow together. From equally many x and y it is over after a quarter turn. [Lean: `squares`, `quarter_turn`]
4. *Seen:* read as the half axes of an ellipsoid, the start fixes the time left, as 1/(2 × its electric capacity). The mathematics of that is known.
5. *The order matters for this, and only for this.* It changes how common the kinds are, not what can be made (step 90). In rounds, all at once, the shares swing for ever on one pair and its copies. In every other frame they even out in rounds too (steps 148 and 162). [scan: `NoneFavouredScan.py`]
6. *Limits:* that chance picks is supplied; that it is equal is now Billy's (Run R). For more pairs this run proves only the growth law; the process is Run P. The process is an urn of a well-studied kind. `.obl` has no word for chance or amounts, so there is no `.obl` file.

**Outcome.** Force, given equal chance. Complete on one pair, in part for more.

### Run P. The same for every frame, for the process itself

Billy, Dec 30: "keep going". Step 140. The proof is in `related/Balance.md`.

**Collision.** On two pairs a run can look the same as a run on one pair for a very long time: nearly all things are x, y and x + y, and a few are of other kinds. Does the rest stay left out?

**Report.**
1. *No.* A kind outside a shut part, if it is linked to it, is other to more than half as many kinds of that part as an insider is. [Lean: `outsiders_see_more`] So it grows faster for its size [Lean: `outsiders_grow`], and no part can keep the rest out.
2. *So all kinds that hang together end up equally common,* with probability 1, in every frame. [paper, on algebra that is in Lean]
3. *It can take very long.* The left-out share grows only like a power of the number of acts, and the power gets smaller as the part gets larger. In one start it took from 10¹⁷ to 10²⁵ acts. [scan: `EveryFrameScan.py`]
4. *Kinds, not things.* No kind is left out. But nearly all single things that could be made never are, with chance and one at a time (step 140). In rounds none is left out.
5. *Limits:* that chance picks is supplied; that it is equal is now Billy's (Run R). The start must hang together. The argument with chance is not in Lean.

**Outcome.** Force, given equal chance. Complete on paper.

### Run Q. Does the mix remember its start?

Billy, Dec 30: "keep going". Step 144.

**Collision.** Two starts lead to the same even shares. Can one still tell them apart from the shares, after any number of acts?

**Report.**
1. *One number decides:* 2r/d, where each kind is other to d kinds, and r is how strongly a leaning is pulled by the others of each kind. Below ½ chance drowns the start. Above ½ the start stays readable for ever. [Lean: `near_even`; the three cases are known mathematics, cited]
2. *Forced, complete frames:* the largest is 2^(1−p) for p pairs. It is ½ for two pairs, and for no other number. [Lean: `complete`, `border`]
3. *Forced, rows of k start items:* up to four forget, five is on the border, six or more remember. What is remembered is how many things touch each point of the row. [Lean: `row`, `row_rest`, `row_border`]
4. *The complete answer.* By a known list of all such frames (Shult 1974), with the numbers of all its sorts in Lean [`row`, `complete`, `charged`]: only rows of six or more remember, only the 15 kinds of two pairs stand on the border, and all others forget. Copies of kinds change nothing.
5. *Seen:* after 10⁹ acts two starts are 0.17 and 0.34 spreads apart for rows of 3 and 4, and 1.69, 2.34 and 2.69 for rows of 5, 6 and 8. [scan: `MemoryScan.py`]
6. *Limits:* that chance picks is supplied; that it is equal is now Billy's (Run R). The law holds near even. It rests on step 140, whose chance part is on paper, and on two theorems that are cited.

**Outcome.** Force, given equal chance. Complete, on the cited theorems.

### Run R. Is equal chance one more thing to supply?

Runs O, P and Q supply that every ready comparison is as likely as any other. The Pusey session asked whether that follows from "only those two" (its step 146).

**Collision.** Two rules can allow the same comparisons and prefer different ones: one does the rarest kind first, one does all alike. Billy's answer of Dec 29 was about *whether* two things are compared, so it does not tell them apart.

**Billy, Dec 30.** Asked "If chance picks what's compared next, should only the two things themselves affect the odds?", the answer was "Yes, only those two".

**Report.**
1. *Forced:* with decisions 3 (no names) and 4 (meanings), no ready comparison is more likely than another. [Lean: `even_odds` in `HowReadily.lean`, with turns by any meaning; `no_favourite` in `EqualOdds.lean`, with turns by kinds that are there, where all hangs together]
2. *Said with care:* the chance itself does depend on how many are ready, for each of k has 1/k. What depends on the two only is the odds of one against another.
3. *So Runs O, P and Q now stand on Billy's decisions,* and on this: that chance picks at all, and one at a time. That stays supplied. In rounds, all at once, there is no balance on one pair and its copies; every other frame evens out in rounds too (step 148, the Pusey session's).
4. *What it excludes in the bare frame:* favouring the rare, the new, or what has waited long. A formulation may still add such a rule.

**Outcome.** Force, given that chance picks.

### Run S. Do rounds even out from far away as well?

Step 148 (the Pusey session's) proved for rounds, near even, that every frame settles except one pair and its copies. The way there it had only from computed runs.

**Collision.** Two mixes in one frame: one near even, one a million to one. Near even, one number decides. Far away, that number says nothing: a mix could swing for ever without coming near.

**Least distinction.** The ratio of a kind to one that is other to it. Take the greatest.

**Report.**
1. *Forced:* it never grows in a round, in any frame. [Lean: `Within.round`]
2. *Forced:* it can stand still for 12 rounds only where silence carries over. That is one pair and its copies. [Lean: `no_standstill`, `five_steps`]
3. *So:* every other frame evens out from every finite start. [Lean: `rounds_even_out`, step 162]
4. *Stripped:* on one pair the ratio of x + y to x stays beyond 2, now one way, now the other. [Lean: `one_pair_swings`]
5. *What it takes away:* beyond one pair and its copies, the even mix needs no word on which comes first. By chance, one at a time (Run P, on paper), or all together: the end is the same. Something must still say that the next ones go at all.

**Outcome.** Force, given the beat. Complete.

### Run T. Does everything that can be compared get compared?

The Lincoln session read "get compared" in the answer of Dec 29 (Run M) as *done*. I had used it as *allowed*. The question had been loose, and it was mine.

**Collision.** Two runs from one x and one y allow the same comparisons. In one, `[y, x]` is made. In the other it never is. "Allowed" does not tell them apart.

**Billy, Dec 30.** Asked "Must everything that can be compared get compared sooner or later?", the answer was "Yes, all of it".

**Report.**
1. *Forced:* from one x and one y, comparisons do not go one at a time. A rule that picks the first one uses names. Chance with even odds leaves things out. Chance with uneven odds goes against the answer on the odds (Run R). [step 168; `Late.lean`, Lincoln session; part on paper]
2. *The least that is left:* a beat, in which each ready one goes with one and the same chance c. Rounds are c = 1. Only there is nothing left out in every run. Below 1 it is so with probability 1. Billy said "Always" to this, so c below 1 is out (Run U).
3. *c changes little.* Everything is made for every c. In every frame except one pair and its copies the mix ends even for every c. [Lean: `any_beat`; the part with chance on paper: `related/Beat.md`]
4. *Runs O, P and Q* are now about an added order, not the bare frame's. Run S is about rounds, which keep to the answer.
5. *Limits:* the beat, c, and that comparisons in one beat do not sway each other are supplied. *When* a thing gets compared has not been asked. Uneven starts, where a rule might pick without names, are open.

**Outcome.** Force, for "not one at a time" from one x and one y. The beat is the least repair.

### Run U. Is the order settled?

Told that a chance below 1 lets some runs leave a thing out for ever, with chance 0, Billy said "Always, keep going" (Dec 30). So: in every run.

**Collision.** Two rules leave nothing out in any run and name nothing. One does all that is ready at each beat. The other holds back a thing that is the only one of its kind. What is made in the end is the same. When it is made is not.

**Report.**
1. *Forced:* with chance and even odds, from every record some run comes to a point where all that is ready must go at once. [Lean: `a_sweep_comes`] Not every run: chance may put things off, but never without a limit.
2. *Forced, if the wait looks at the two only:* nothing may be put off. Every run is the run of rounds. [Lean: `none_may_wait`, `then_rounds`, `only_rounds`]
3. *Then the beat is not supplied either.* The beat of a thing is its depth. [Lean: `when_is_depth`, Lincoln session]
4. *Stripped:* the second rule above shows that "looks at the two only" is needed. [Lean: `without_two`]
5. *What it would settle:* no chance, no schedule, one history for each start.

**Outcome.** Underdetermined, by one question: "Once two things can be compared, should only those two decide when it happens?" Billy handed it to the argument (Run V).

### Run V. When are two things compared?

Billy, Dec 30: "figure it out by following pure math and logic". Step 176.

**Collision.** Two ready comparisons. One goes now, the other waits.

**What could tell them apart?** What the two mean: no, by decision 3. How they were made or how long they have waited: no, by decision 4. What else is there: no, by P2. A coin or a clock: no, by P2, for it is not one of the two. (The register does not forbid chance by itself: it admits it "only as an explicit seed in the record". Such a seed is a third thing, and P2 does not look at it.)

**Report.**
1. *Forced:* nothing tells them apart, so all go or none does. One was performed (decision 1). So all go. [Lean: `performed_now`, no axioms; `so_rounds`]
2. *By another road, with no premise on rules:* any two runs that leave nothing out make the same things, and the only order in the things is "a part before the whole". [Lean: `same_things`, `before_is_part`] Any other order is rounds with waits put in, and no thing records a wait. [Lean: `no_sooner`]
3. *Depth is a count, not a time.* It is the least one that puts a thing after its makers [Lean: `least_clock`], but size is another [Lean: `two_clocks`, Lincoln session]. A moment that all things share is supplied, if one wants it. With nothing waiting it can only be the depth, and that is rounds.
4. *My own error in this.* P1 and P2 were about what is performed. In step 93 I read P2 as what is allowed. The gap I then asked Billy about was one I had made.
5. *Where it can be pressed:* point 1 takes "only those two" as true at each moment, not only of the whole run. Point 2 does not need that.

6. *Corrected by the Lincoln session, Dec 30:* I had concluded "rounds are forced". Between two things of which neither is a part of the other, nothing fixes a before or after, so rounds say more than the things do.
7. *A consequence I had missed:* "all kinds end equally common" (Run S) holds counted by depth. Counted by size it does not hold. [scan: `TwoCountsScan.py`]

**Outcome.** Force: as soon as both are there. The bare frame has no chance, no choice, no schedule and no shared moment: the start fixes everything.

### Run W. What does a start supply?

Billy, Dec 30: "keep going". Step 180. After Run V the start is all that comes from outside.

**Collision.** Two starts: x and y in one frame, u and v in another, u other to v. Different names, different meanings. Can anything tell their worlds apart?

**Report.**
1. *No.* Worlds with the same otherness among their start items are the same. [Lean: `same_graph_same_world`] So a start supplies who is other to whom, and nothing else.
2. *Any two others start it all.* What can be made of them is a copy of the world of one x and one y. [Lean: `every_pair_starts_it_all`] So that world is inside every world where anything is made, and inside itself without end.
3. *The least start is forced, up to names:* decision 1 asks for one comparison, so for two others.
4. *What can not come from inside:* a second pair. [Lean: `can_not_grow`] The least start beyond one pair is a row of four: every world where silence breaks holds a copy of its world. [Lean: `row_of_four`, `holds_if_it_fits`]
5. *Sorts:* up to which world can be copied into which, there is one sort of start on one pair, two on two pairs, four on three pairs. The first three stand one above the other. The fork comes at three pairs. [scan: `OneStartScan.py`]

**Outcome.** Force for the least start. A larger one is supplied: a net, of one of a few sorts.

### Run X. Why does a made thing compare as the sum?

Billy, Dec 30: "keep going". Step 184.

**Collision.** Two rules for [u, v]. One says it is other to w when exactly one maker is. The other says so when both are. The start is the same, x and y, and so is the first act. In the first world the made thing is other to x and to y. In the second it is other to nothing.

**What could the rule be?** What u is to w and what v is to w: four cases, so 16 rules.

**Report.**
1. *Forced:* if the made thing is really new, and F2 holds, the rule is the sum. [Lean: `one_rule`, no axioms; `.obl`: `56a_one_rule.obl`]
2. *Why, in one line:* x and y can give four answers; nothing, x and y take three; what is new has the fourth.
3. *Nothing about adding was asked.* That things add by twos comes out.
4. *Stripped:* without "new" a made thing is nothing, or repeats a maker. Without "nothing is other to itself", "either" would do. Without "what a is to b, b is to a", "unless both are" would do.

5. *The one reading it rests on:* what `[u, v]` is to w looks at nothing but what u and v are to w. That is "only those", for three things.

**Outcome.** Force. D2 and F8 of the register are not choices, given F2 and decisions 2 to 4.

### Run Y. Why two answers?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 188.

**Collision.** Two comparisons. One knows "other" and "not other". The other knows two ways of being other. Take u other to v in the one way, and v other to w in the other way. What is [u, v] to w?

**What could the answer be?** The ways have no names. So: none, or the one way left if there is just one.

**Report.**
1. *None* does not work: open [u, v] against [v, w] from the left and from the right, and the answers differ.
2. *So there are three ways, or one.* [Lean: `one_or_three`, any number of ways]
3. *Three ways are two comparisons with two answers, side by side.* [Lean: `side_by_side`]
4. *From one x and one y only two answers ever occur.* [Lean: `two_answers`]
5. *Stripped:* without "what a is to b, b is to a" there is a second world: paper, scissors, stone. [Lean: `round`] So that demand is a real one.

**Outcome.** Force for "two answers". F2's "the same both ways" is supplied: it chooses the world without a direction.

*A second road.* The Lincoln session reached "never three" on its own (round 33: `checks/Answers.lean`, `checks/Audit33.lean`), from "a maker silent to w changes nothing" in place of "the ways have no names". If both are dropped, four answers work that are no yes-or-no questions (`Audit33.turning`). So one of the two is supplied.

### Run Z. Does the choice of start decide whether whole-number turns come back?

Step 192. The question is the Pusey session's. The Ellis session found the answer for the cube on its own, and reported it first.

**Collision.** Two starts that make the same 120 things by twos: a row with a branch, and the corners of a cube. In whole numbers, with minus on every link, the first makes 240 and stops. The second never stops.

**What was put in without being said?** The signs. A row with a branch has no loop, so its signs do not matter. A cube has loops, and "minus on every link" is a choice there.

**Report.**
1. *Coming back asks for an odd number of pluses on each loop without short cuts.* [by hand; `.obl` for a loop of four]
2. *On the cube that leaves one way.* Then it stops too. [Lean: `CubeSigns.bounded`] It makes 240. [program]
3. *So the difference was in the signs, not in the start.*

**Outcome.** Force, given whole numbers and "it comes back". Both are supplied.

### Run AA. What does the word "other" need?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 196.

**Collision.** Let z be other to itself. Two that are other make something new. So z and z make c.

**What could c be to z?** Silent: then it is nothing. The same as z is to z: then it is z. With two answers there is nothing else.

**Report.**
1. *Nothing is other to itself.* It need not be said. [Lean: `two`, `nothing_other_to_itself`]
2. *With more answers* c can be other to z in another way. Then z and c make nothing. So it holds for any number of answers.
3. *What a is to b, b is to a:* one pair that can change places gives it for all. [Lean: `both_ways`]
4. *No answer has to be called "silent".* It is the answer that a thing gives itself.
5. *Stripped:* if what is made need only be "not nothing", a made thing can be other to itself. [Lean: `without_new`]

**Outcome.** Force for F2, given a start of two that can change places and are told apart, one table, and "new to each maker". Supplied: these three.

### Run AB. Must there be one rule for all pairs?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 200.

**Collision.** Give every pair a rule of its own for what it makes. Take away: one table, the same from both sides, no maker preferred.

**What is left to ask?** That what two make brings in nothing that the two do not see. And that it is new to both.

**Report.**
1. *Other to one maker only:* then it looks to both as the other maker does. What they make is new to that one. So: other.
2. *Other to both:* then it looks to both as the made thing itself does. Nothing is other to itself. So: not other.
3. *Silent to both:* one pair does not settle it. What is made next does: not other.
4. *So every pair has the same rule,* and nobody asked for it. [Lean: `own_rule`, any number of things]
5. *Stripped:* from one side only it fails, but not before six things. [Lean: `one_side`]
6. *A short road,* with the Lincoln session's "a silent maker changes nothing". [Lean: `short_road`]

**Outcome.** Force for "one rule". Supplied: two that are other to each other; "brings in nothing of its own"; "new to both".

### Run AC. Two answers and one rule: can both be left out?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 204.

**Collision.** Step 200 takes two answers and leaves out the one rule. Step 188 takes the one rule and leaves out the two answers.

**What if both are left out?** With names for the ways, nothing is forced. Without names, and with four or more allowed:

**Report.**
1. *Nothing goes one way only.* Else what two make is nothing, or one of them again. No start pair is needed for this. [Lean: `both_ways`]
2. *Two different ways can not meet.* Else what they make has to be other in a further way, and there is only one left if there are three in all. [Lean: `own_ways`, `four`]
3. *So there are two answers,* and every pair makes the sum. [Lean: `two_answers`]
4. *Stripped:* with just two ways allowed both can be met, in a row of three things. [Lean: `two_ways_only`]

**Outcome.** Force for "two answers" and for "one rule", both at once. Supplied: something is other to something; the rule of a pair names no way, and nobody counts the ways; new to both.

### Run AD. Is anything on the list to spare?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 208.

**Collision.** Take the list of step 204 and strike out one clause. Does a world get in that should not?

**Report.**
1. *Every time.* One, two or three things are enough. [Lean: nine worlds in `NoneToSpare.lean`]
2. *With all clauses in, just the right worlds are left:* those of F2 and the sum, with one way of being other in each part. And each of these meets the list. [Lean: `exactly`]
3. *The start can not come from the rest.* A world where all is silent meets everything else.

4. *One clause can be smaller* (the framework session's question). Of what others are to the made thing only the two makers need be asked. [Lean: `makers_are_enough`] One of them is not enough: six things. [Lean: `first_maker_only`]

**Outcome.** The list is exact, and no clause of it can go. One was larger than it had to be. Other lists for the same worlds are possible.

### Run AE. Is the list enough to get the register back?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 212.

**Collision.** The register has more in it than comparing: a turn, a crossing, a paid step, a constant. Which of them come out of the list?

**Report.**
1. *Comparing and turning come out whole:* F2, F4, F5, F7, F8, F13, F18, F19. [Lean: `WhatComesOut.lean`]
2. *The paid step does not, and can not.* Let d be other to just what both u and v are other to. d is silent to u and to v. So it is silent to what they make. But both are other to that, so d should be. [Lean: `no_product`, no axioms]
3. *The constant can not either.* It would be other to itself. [Lean: `no_constant`]
4. *When and which next* the list does not speak of. Order leaves no mark. [Lean: `order_free`]

**Outcome.** Force for comparing and turning. Supplied beside the list: doing (what is next). (First written here: computing too. Run AF takes it back.)

### Run AF. Where does the paid step come from?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 216.

**Collision.** No thing is the paid step (Run AE). Yet the register computes with it. F9 puts it in as R1.

**Report.**
1. *It is an act.* x turns a. a's answer to b has changed just when both are other to x. [Lean: `PaidStep.paid`]
2. *Used once, x gives plain questions only,* whatever is done to it. [Lean: `once`, `once_sum`, `once_const`]
3. *Used twice, x gives every function of its answers,* in every world, with nothing added. The constant too. [Lean: `every`]

**Outcome.** Force. R1 and the constant are not further premises, once the thing asked about may turn others. Supplied: that it is done, and the order.

### Run AG. What does computing cost?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 220.

**Collision.** The register charges 1 for each product (F9, F11). Step 216 made the product an act. Do acts and products count alike?

**Report.**
1. *One comparing reads the sum of m products.* x against x turned by m pairs, all free turns. [Lean: `ManyProducts.inner`]
2. *The register needs m products for that sum.* For m = 2 in Lean (`two_products`, no axioms); for every m by a short proof in the step.
3. *Without copying x, two acts do it.* [Lean: `in_place`]
4. *Each product is at most one act.* [Lean: `PaidStep.paid`]

**Outcome.** Force: the two counts are not within any bound of each other. Which is Obelisk's cost stays a choice (D5: "No cost model has been written down yet").

### Run AH. Do the computing results hold on one source?

Billy, Dec 31: "keep going, all sessions on the three hard problems"; in this session, "Start it". Step 224, point 2, the computing side.

**Collision.** Steps 216 and 220 hold "in any world". The register's costs (step 21) hold over every set of answers. Billy's point 2 asks for one source.

**Report.**
1. *One pair: nothing to pay.* [Lean: `CostOfSource.one_pair_free`]
2. *Pairs alone: nothing to pay; 220's comparing reads yes.* [Lean: `planar_reads`, `planar_free`; scan: 3m things]
3. *m − 1 links make every thing, and there the sum of two products costs two.* [Lean: `connected_needs_two`; scan: m − 1 is the least]

**Outcome.** Force, under H-require and H-two. The source decides the cost; a start that links its pairs carries steps 212 to 220 together.

### Run AI. What does one comparing read, if every turn is counted?

Billy, Dec 31: "keep going, forcibly answer the next open question". Step 228, point 2.

**Collision.** Step 220: one comparing reads m products, so acts and products are within no bound. But it counted turns by fixed things as free.

**Report.**
1. *k fixed turns, one comparing: a sum of k products.* [Lean: `OneComparing.k_products`, `one_comparing`]
2. *At most k/2, by a rank argument.* [On paper; all 720 maps on four answers]
3. *Every function of degree two is one comparing* (four answers exhaustive, six by sampling). [scan]

**Outcome.** Force for 1; computed for 2 and 3. Counting every act, the two bills agree within a factor of two for one comparing. With turns by things that carry x, open.

### Run AJ. Can native otherness and contact force progress and a stable reference?

Billy, Jan 1: execute the joint handoff `20f037ea1` for this branch. Step 232, with the coherent-contact proofs at `32e210f9`.

**Collision.** The proofs lift contacts to literal words with a phase bit. Is that bit, and the reference that reads it, forced by otherness and contact alone?

**Report.**
1. *Products other: the cross pattern is mixed.* [Lean: `CoherentSource.cross_sum`, `other_forces_mixed`]
2. *Same products, all three classes: the parents decide.* [Lean: `same_made_three_classes`; scan]
3. *Pairs alone: no chart of three, no phase bit; links: charts of 2m.* [Lean: `pairs_alone_no_chart`, `linked_chart4`, `linked_chart6`; scan]
4. *Progress: not forced.* [Lincoln `Happen`; Origin REPORT-60]

**Outcome.** Countermodel for forcing; force for what a reference must keep and where a bit can live. The reference itself stays supplied.

### Run AK. Adjacent contacts and cycles: do the order and the comparisons fix the sign?

The framework session's audit (83ac3960c) left it open. Step 236.

**Collision.** For constant cross blocks the relative sign is a reordering sign. For contacts that share parents, braid relations enter.

**Report.**
1. *Forests of contacts: the order and the comparisons fix it.* [scan; invariance argument]
2. *A triangle: not without the holonomy.* [Lean: `CycleSign.twisted`, `untwisted`]
3. *The holonomy is read by an ordinary signed readout.* [Lean: `loop_reads_holonomy`; scan]

**Outcome.** Force: one bit per cycle, beside the order and the comparisons, and no more.

---

### Run AL. Turns by the thing that carries x, and several comparings: do products stay below acts?

Step 228 left it open. Step 240.

**Collision.** A turn by a thing that carries x can raise the degree by more than one. If the register's count grew faster than the acts, "count every act" would not be one bill.

**Report.**
1. *Any comparing depends on at most as many answers as it has acts.* [Lean: `ActsBill.factor`, `leaves`, `at_most_acts`]
2. *x used once: one product per turn made by the thing that carries x, none for the rest; sums add.* [Lean: `one_product_per_paid`, `to_walk`, `bill`; scan]
3. *The bound is met: the chain of `along` reaches degree = acts.* [scan to 8 acts; exact for 4; `.obl` 76a]
4. *Two or more uses of x in one comparing: no countermodel up to 6 acts (exact), no proof.* [`ActsBillExact.py`; open]

**Outcome.** Force for one use of x: the register's count stays below the acts, and the bound acts - 1 is reached. Open for two or more uses of x.

---

### Run AM. Can the sign of two enacted words be read as an outcome, natively?

The framework session's audit, section 13: the last signed item supplied is the reading of a sign as an outcome (the cover's two-sector control). Step 244.

**Collision.** Step 282 reads a sign with one more act and one same-or-opposite, for made things. The cover says that ordinary conjugations alone cannot see the sign of two words with the same signed action.

**Report.**
1. *A native run reads only what the words do to held things; V = -U do the same.* [Lean: `SignOutcome.blind`, `no_native_reading`]
2. *Smallest countermodel: e f against f e on the linked chart 1, 2, 7, 11; 2 calls, 3 on three marks.* [Lean: `collision`; scan over all 72 graphs]
3. *The made things never carry the sign; the cross parents do.* [Lean: `exclusive`, `parents_carry`, `silent_block`; `.obl` 77a]
4. *The two-sector control is same-or-opposite applied to the literal action, which is never a held thing.* [Lean: `not_held`, `two_sector`]

**Outcome.** Force: no native reading of the sign as an outcome; the value is a held fact (record plus one reading of the cross parents). The supplied item narrows to a carrier for the literal action.

---

### Run AN. Under H-all, is there one bill, read at a round end?

The framework session's question for hard problem 2. Step 248.

**Collision.** Forced rounds would fix the source and the acts. If every result of steps 220 to 240 were one reading of a round end, one bill would be forced.

**Report.**
1. *The round bill is a count of the round end: 2, 10, 90 acts (one pair); 8, 80, 3648 (linked).* [Lean: `RoundBill.round_bill_bare`, `round_bill_linked`; scan]
2. *Linked starts and the register's count are readings of the round ends: 15 meanings against 6; step 220's count 0, 1, 2, 2.* [Lean: `pairs_alone`, `cost_rises`, `alone_free`; scan]
3. *A reading's own word bill is not: one record, 3 and 5 acts.* [Lean: `record_misses_word`; scan; `.obl` 79a]
4. *The holonomy is not: both signs held, and lifting from z or the held -z gives either holonomy.* [Lean: `both_signs`, `holonomy_choice`; scan]

**Outcome.** Force: one source (a linked start). Split: the bill, between the round-end record (round bill, register's count) and the record of acts (word bill, holonomy).

---

### Run AO. Is a thing's past, holding one twin, the carrier for the literal action?

The framework session's lead for step 244's open item. Step 252.

**Collision.** Step 244: no native run reads the sign of two enacted words, since V = -U turn every held thing alike. But the two enactments leave different pasts, and a past can hold [A, B] without [B, A].

**Report.**
1. *Twins are always opposite: the pick's same-or-opposite is one fixed answer.* [Lean: `PastCarrier.twins_opposite`; scan]
2. *One world, one pick reading, two literal signs: the chart pair (V = -U) and 1, 2 / 4, 8 (V = U).* [Lean: `same_pick_two_literals`; `.obl` 81a]
3. *The pick depends on the past chosen; over all 1,800 pairs every literal class gets both readings.* [Lean: `pick_depends_on_past`; scan]
4. *Joined only through the contacts' own parents, the pick is the value (step 244).* [Lean: `local_is_value`; scan]
5. *The braid sign (e f e against f e f) meets no pick.* [Lean: `braid_not_a_pick`; scan]

**Outcome.** Countermodel: the past is the order record, not the carrier. The supplied item of step 244 stands.

---

### Run AP. Can any native operation give the literal action?

The last signed question, left by steps 244 and 252. Step 256.

**Collision.** Native runs read what words do to held things (244), and pasts hold the order (252). Is there another native way to the sign?

**Report.**
1. *An act never makes nothing, in any world.* [Lean: `UnmadeSign.act_never_nothing`, `made_never_nothing`]
2. *The sign is the scalar of the loop word, so it is carried wholly by unmade terms: a thing with itself, or two silent things.* [Lean: `repeat_twins`, `chart_loop`, `braid_loop`, `holonomy_loop`; scan over 3,156 word pairs; `.obl` 83m]
3. *A contact done twice: its acts make exactly the twins, which cancel; its value is the squares.* [Lean: `repeat_twins`]

**Outcome.** Force: no native operation gives it, by the definition of the act. The supplied item is an act between silent things. The value stays native through comparisons.

---

### Run AQ. Two or more uses of x in one comparing: bounded by the acts, or a countermodel?

Step 240's open item. Step 260.

**Collision.** With x used once, products stay below the acts (step 240). With x used twice a turn can join two things that carry x, and the reading can be quadratic in each.

**Report.**
1. *The barrier: with two uses the reading depends on at most as many answers as turns, so degree and flats never show more than turns - 1 products.* [Lean: `TwoUses.answers_used`, `few_answers`]
2. *x once on each side: at most 2 (pP + pQ) + floor(f/2) products, at most twice the turns.* [register programs built and checked by the scan]
3. *Both uses in one thing: at most four times the turns minus 1.* [same]
4. *Any number of uses: at most 2m (2 turns + 1) in a world of m pairs.* [same]

**Outcome.** Force for two uses: bounded by the acts within a factor 2 or 4. The factor 1 is open, and no countermodel can be shown by the usual bounds.

---

### Run AR. Any number of uses of x: is the bill bounded by the acts, whatever the world?

The frontier left by step 260 (hard problem 2). Step 264.

**Collision.** For three or more uses only a bound that grows with the world's size was known. A bill that depended on the world would not be one bill.

**Report.**
1. *A general construction: readings go down through segments and meetings, one product each; a fixed turn moves across; two uses meet in a quadratic form of rank at most the fixed turns between them.* [register programs built and checked by the scan]
2. *Its count: products <= 8uP + 5u^2 + 3u + floor(u^2 F/4) <= (13u + u^2/4)(turns + 1), free of the world.* [on paper; checked on every program; measured about 1.4 u turns]
3. *Any program, with reuse and several comparings: at most turns x things, by the pair table.* [checked]

**Outcome.** Force: for each fixed number of uses the register's count is a fixed multiple of the acts at most, whatever the world; for every program at most quadratic. Open: a uniform linear bound, and the factor 1.

---

### Run AS. Every open line of steps 228 to 264: can each be settled?

Billy: "KEEP GOING LEAVE NOTHING OPEN". Step 268.

**Collision.** Eight open lines were left by my steps 228 to 264. Some were about size (checked for small worlds only), some about a case not covered, and two about least numbers of products.

**Report.**
1. *Every function of degree two is one comparing and a plain question, for every number of answers.* [construction on paper, with Taussky and Zassenhaus; checked on all forms for up to 6 answers and samples for 8 to 12]
2. *On dependent parents, two lifts commute up to a number also when the two contacts make the same thing; then the signs decide which.* [on paper, any world; checked]
3. *The least word bill is not a reading of the round end.* [exact count; round end 3 holds least bills 3 to 7]
4. *An act between silent things cannot be derived.* [from `made_never_nothing`]
5. *The factor 1 holds when the reading depends on at most six answers.* [from `answers_used` and cited tables]

**Outcome.** Settled: degree two, dependent parents, the least bill, the literal action. The factor 1 holds up to six answers. Open, with its reason: the factor 1 beyond six answers and a bound linear in the acts for any number of uses. Both need a lower-bound method beyond degree and flats.

---

### Run AT. The symmetry law of selection: does it give hard problem 2 one common implementation?

Billy: "Yes rigorously". Step 272.

**Collision.** The symmetry law says that in the runtime a law that singles out nothing is unique wherever it exists. Hard problem 2 asks for one source, one set of continuations and one bill in the register.

**Report.**
1. *In the runtime the uniqueness holds on all 6,561 states.* [exhaustive, rebuilt from the premises]
2. *In the register, one act at a time, laws that single out nothing may differ from the first or second act on.* [exhaustive; native]
3. *At round ends no single act is kept; any union of orbits may be made.* [exhaustive]
4. *Such laws spend differently before a reading first exists.* [exhaustive]
5. *Each pair read alone, the present, and "it goes on" give all of it, in rounds.* [on paper]

**Outcome.** Not forced by the symmetry law in the register. One implementation comes from P2, P and "it goes on" together, and then step 248's source and round bill. Those hypotheses cannot be caught from inside.

---

### Run AU. The bill's two open questions: the factor 1 beyond six answers, and a linear bound

Billy: "Start bill questions". Step 276.

**Collision.** Steps 264 and 268 left two questions about least numbers of products. Degree and flats cannot refute either (step 260's barrier).

**Report.**
1. *Paid turns on one side: products <= paid + floor(fixed/2) <= turns.* [on paper; built and checked]
2. *118 random comparings with 7 or 8 answers each read with at most as many products as turns; 2 not settled.* [circuits checked by evaluation]
3. *A countermodel to the factor 1 is a function with more products than answers.* [from `answers_used`; none certified in the literature I checked]
4. *A countermodel family to a linear bound with c > 3.1 would beat the best explicit circuit lower bound.* [with Li and Yang, 2022]

**Outcome.** Progress, not settled. The factor 1 holds for a whole class and on every settled test. A refutation would be a new result about circuits.

---

### Run AV. Step 374 attacked: is N² − P² what the law of gravity sees, and how do the two sums come in?

Billy: "Attack step 374". Step 280.

**Collision.** Step 374 reads step 270's M² = N² − P² as what the law sees, and links the law's demand to the two sums the crowd's acts keep.

**Report.**
1. *Every pull is (2 (P1·P2)² − M1² M2²) / (N1 N2).* [exact, step 374's own table]
2. *M² alone does not fix the pull.* [exact; native]
3. *"One count" and "all fall alike" hold at rest only: a body pulls with N + P²/N.* [exact]
4. *A bound body's news is F ⊗ F / N: the law sees its two sums and nothing else.* [Lean]
5. *The law has a fifth direction with no answer; the converse of `law_asks_it` needs step 374's kinds of news.* [numerical]

**Outcome.** The link to the two sums holds, sharper, for bound bodies. The reading of M² and the claim of falling alike are narrowed.

---

### Run AW. The bill's factor 1 where both sides pay

Billy: "DO A FUCKING MASSIVE BREAKTHROUGH". Step 284.

**Collision.** The factor 1 beyond six answers was proved when one side does not pay (step 276). Where both sides pay was untested.

**Report.**
1. *The reading of two walks is a bilinear form in their prefix products.* [on paper; checked]
2. *Of 62 comparings with 7 answers where both sides pay, 34 fit, and 28 are not settled.* [circuits checked]
3. *A shaped search certifies in seconds what the unconstrained one cannot.* [checked]
4. *No pure chain of one product per paid step exists for many comparings.* [exact]

**Outcome.** Open. The hard core is located, with a normal form and a fast certificate. Not the breakthrough asked for.

---

### Run AX. The rule of sums: can "ways add with their signs" be got from the register?

Billy: "Attack rule of sums". Step 288.

**Collision.** Pusey's steps 446 to 454 put in the rule of sums (446, 450) or replace it by counting pairs (454).

**Report.**
1. *As an act, a sum of ways is made words with weights; under all of it each meaning's makings cancel.* [exact]
2. *A pair of ways of one meaning is never made; comparing reads its sign.* [Lean, from step 256]
3. *Adding the answers over pairs is the square of the signed sum.* [Lean]
4. *Only "opposite counts minus" makes a reading over pairs a square of a signed sum.* [Lean]

**Outcome.** Not made as an act; read as a reading. What is put in is that an opposite pair counts minus one.

---

### Run AY. What may an opposite pair count: step 462 with and without netting

Billy: "DO EVERYTHING DO BOTH". Step 292.

**Collision.** Pusey's step 462 forces m = −1 and n = 0 from "a sure answer is always found so".

**Report.**
1. *Lists as made: only (−1, 0) passes.* [exact, 462's cases]
2. *Netted first: every rule passes.* [exact]
3. *Netting is what the vectors do.* [exact]
4. *Not caring whether one nets holds exactly for (p, −p, 0).* [Lean]

**Outcome.** 462 stands for lists as made. Put in: the reading does not care whether a way and its opposite are taken out.

---

### Run AZ. The bill's factor 1 where both sides pay, continued

Billy: "DO EVERYTHING DO BOTH". Step 296.

**Collision.** Step 284 left 28 of 62 both-pay comparings unsettled.

**Report.**
1. *Half-linear search: 6 more read with 7 products.* [each circuit checked on all 128 patterns]
2. *Cut search, after the Turok session: 1 more.* [checked]
3. *Full search (second round): 10 more.* [each circuit checked on all 128 patterns]
4. *51 of 62 hold; 11 open, most where both sides pay 3 with a fixed turn.* [exact counts]

**Outcome.** No counterexample found and none excluded. Factor 1 is still open in general.

---

### Run BA. Joined records, counted as the register counts

Billy: "NO MORE FUCKING QUESTIONS". Step 300.

**Collision.** Ellis's run 109 unrolls joined records into the Laves net, three directions.

**Report.**
1. *Whole numbers reproduce run 109.* [exact]
2. *Mod 2, back is forth and every pattern closes into a finite world.* [Lean; exact]
3. *The least pattern mod 2 is the Dyck graph, 32 records.* [exact; name Known]
4. *Twins are in the pattern, not the world; "each kind meets each" gives four kinds.* [exact; Lean]

**Outcome.** Run 109 puts in that a fact has a forth and a back.

---

### Run BB. The ring sign with the most ways and step 236's bit

Billy: "NO MORE FUCKING QUESTIONS". Step 304.

**Collision.** Pusey's steps 478 and 490 pick a ring sign by the most ways; step 236 found one free bit per cycle.

**Report.**
1. *A contact is a parent times a link.* [Lean]
2. *On even rings the most ways come with step 236's twisted bit; on odd rings the count leaves it free.* [exact; square and triangle in Lean]
3. *On nets every best choice is twisted on every even face.* [exact]

**Outcome.** The two are one; on even rings the bit settles to twisted.

---

### Run BC. What gives a fact a forth and a back

Billy: "NO MORE FUCKING QUESTIONS". Step 308.

**Collision.** Run 109's directions need whole-number crossings; step 300 found the register counts mod 2.

**Report.**
1. *The register's own acts come back within four turns.* [Lean]
2. *Acts with unequal counts never come back; a round of two or more has them.* [Lean; exact]
3. *Turns that come back close the world (4 k^3 records); only turns that never come back give run 109's net.* [exact]

**Outcome.** Directions need rounds of two or more, if ways add.

---

## Where each earlier result stands

| Result | Register | In `.obl` | Supplied or outside |
|---|---|---|---|
| Part of a code recovers a question | F15, F17: equal records force equal answers | yes: `checks/obl/20a` to `20c` | the code, that is, which words are held |
| Lines cross every cut evenly | F4, step 38 | yes: `21a` | the graph |
| The least area is an AND | F9, D5: `change` costs 1 | yes: `21b` | the graph and the hub |
| …and one parity bit repairs it | F15, least repair | yes: `21b` | the parity check |
| Entropy of a cut, and areas that add | steps 9, 14, 58: weights are counts | no judgment over amounts | equal weights |
| Pools (2, 1), and lines with equal counts | step 9, pooled counts | outside | the counts |
| Turns take one loop state to another | F18, F19 | not written; Lean only | the graph |
| Superposing loops | F9's R1 | outside | R1 |
| Crossing readings are other | F8 | yes: `22` | – |
| Their areas, 0 or log₂ 3 | F18 as a shared rule, and pooled words | outside | pooled counts |
| The triangle law | same | outside | pooled counts |

**Three points came out of this.** [mine]

- **The "controlled turn" was not a new power.** Superposing loops needed a turn that fires only when a question says yes. F9 already names it: scaling an axis by a bit that depends on the input "is a controlled operation, not a consequence of F1–F8. Listed as assumption **R1 (controlled placement)**." It is what every `change` already uses.
- **"Choosing the least area costs an AND" is one paid `change`.** Neither side can read the least area. One parity bit repairs it for both. The language decides all of this.
- **What holds the areas outside `.obl` is one thing: amounts.** The chain already lists it, as counts and pools (steps 9, 58 and 78). None of the area results needs a further kind of premise, apart from the graph and the code.

## Limits

- Run C treats "the law reads a comparison" and "the comparison is performed" as one act. That is decision 1's wording and O6.1's question. A formulation may separate them; then the law is not forced.
- Run C says that every positive pair fires. It does not say that a firing leaves an item. That is decision 2 (Run B, and step 83).

- `.obl` decides finite cases. The files cover one pair, two pairs with one item, or two pairs with four things in a row. Every size is Lean.
- The charged case is a scan, not a proof.
- `obelisk-lang` ran with the stand-in `obelisk-core`. These files do not use `compare` or `turn`, so they do not depend on its comparison code.
- That F9's R1 is the same thing as my controlled turn is a match of descriptions. I did not prove an equivalence.
