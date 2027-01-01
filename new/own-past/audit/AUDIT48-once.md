# Audit of Once.lean and "Which of the two is it?"

Agent-written by the auditor, Jan 1, 2027 (UTC). The three theorems are right (rebuilt, no `sorry`). What the page makes of them is too much in four places. Two of these come from my first audit: I said "forbids it" of one pair, and the page reads it as the minus as such. New proofs: `AuditOnce.lean`.

| Point | Verdict |
|---|---|
| 1. The three theorems | Right. The page drops "one way" and "bare frame" |
| 2. "Needs a choice that nobody supplied" | Half right. Every world that goes one act at a time has such a choice; "once" keeps it |
| 3. "By D7 and no priority it is both orders" | **Not what they say.** P2 with decision 4 says it; steps 93, 96 and 102 are nearer |
| 4. One thing, then no choice and no minus | Right, and now proved |
| 5. "Needs no memory" | True of own step too, but nearly empty, and misleading |
| Answer 4: "once: a rule can keep it out" | **False as it stands** |

## First, what you did not ask: "once" lets the minus in
`once_lets_a_minus_in`, bare frame: let c = [x, y] and b = [c, y]. On x act y, then b, then c; or c, then b, then y. Both are there on one record of a world that keeps the rule "once" and goes on for ever. Each two have met once. The ends mean the same, and the words are opposite.
- So "once" keeps out only the pair where u itself is the second actor. Step 282's minus with three other actors stays possible.
- No making here is another one turned round. So "among made things step 282 adds no second kind of minus" is false. `the_old_minus` is about that one pair.
- To keep every minus out takes more: a rule for who goes first. `each_two_meet_and_no_minus` has one, and it names x before y.

## 1. What the sentences drop
- `all_is_even` says it of the bare frame. It needs no "one way". It is short: all that can be made is made, and what can be made is the same after the swap.
- `once_leans` needs a world that goes one way. Without that it fails: put a world of "once" and its mirror side by side. Every record keeps the rule, it goes on, and nothing leans (`side_by_side_does_not_lean`).
- `it_does_not_say`: as said, in the bare frame. But own step, a rule for both orders, does not say who is first either (`own_step_does_not_say_either`). So this does not set "once" apart.

## 2. The choice
- One act at a time, the first act always leans, and of any two moments in a row at least one leans, whatever the rule (`the_first_leans`, `never_even_twice`). "In the end" is no moment: a world for both orders is even only taken as a whole.
- The two limits on the page are right but not enough. Missing: "one way"; the start; and that with both orders it is evened out only over the whole endless run.
- **"Someone has to choose who that is"** is not so for every start. From three start items other to each other there is a world of "once" that treats all three alike (`once_that_names_nobody`). What is chosen is one way round: x before y, y before z, z before x.
- In the bare frame it is one yes or no in all. Once [x, y] is there, x and y are no longer alike, and a rule without names can settle the rest. [By hand]
- So a "once" world that does not lean: not in the bare frame if it goes one way; yes side by side; yes from other starts, if "lean" means that somebody is singled out.

## 3. What D7, F20 and the steps say
- **D7** on laws: "The law must be a function of (record/trace, interaction) with no unspecified choice." The rule "once" is such a function. On selection, next line: "a total function of the agent's record with a fixed, specified tie-break." So D7 asks for a *stated* choice. It does not ask for none. And it is "to be imposed when they are admitted".
- **F20** leaves open "which actions may extend h" and "which one is enacted". It says nothing for or against both orders.
- **26f** says that the order sign is the order of firing. It does not say that both orders happen. Step 63 says that, and cites 26f.
- **79** says the opposite of the page. "No priority" read as "nobody is singled out" does not fix the law. Only P2, "no anchor beyond the pair", does.
- **90** takes "the law reads the pair only" as given. It does not get it from D7. Its ceiling, "what the start fixes cannot depend on a choice that nobody supplied", is the chain's own.
- **Nearer:** step 93 (`order_decides`): a law that stops an allowed pair for good makes what is present depend on who went first. It calls this "a ranking, not an exclusion". Step 102, from the Blueprint: if symmetry defeats the choice, keep the whole set, use an authorized priority, or record an open conflict. Both orders is the first of three.
- **The real ground:** P2 with decision 4 (steps 51, 52). Otherness is mutual, so a law that reads only what the two mean to each other allows (u, v) just when it allows (v, u). With "all of it", both are done. But every rule on this page that can be tested and gives all of it gives P2 up. Only the beat and the promise keep it.

## 4. If [x, y] and [y, x] are one thing
Right. More exactly: under "once" each thing that can be made is made in just one of its forms, on any net with a finite start (`once_is_one_form_of_each`). So then "once" and "all of it" are the same, and the question is gone. Step 96 says the rest: with the sign on, "no sameness that keeps the word of a thing can call them one". And by decision 2 they are two.

## 5. "It needs no memory"
- It holds for own step as well (`own_reads_what_is_there`). But it holds for every rule that does not ask in which order the acts came (`so_does_every_rule`). So it says nothing about these rules. It says that where makers stay, the things are the memory, and nothing is ever lost.
- It is not decision 4. That says "meanings (profiles) only, not derivations" (step 95). Own step tells [x, y] from [y, x]: with one of them there y may meet it next, with the other not, and no comparing tells the two apart (`not_by_comparing`).
- "There now" is honest only with one more line: the rule also has to know what can still be made. That is fixed by the start, which is there. But it must be worked out, not read.

## Replacement wording
- **Answer 2:** "Where makers stay, the things keep the record: 'x has met y' is '[x, y] is there'. So the rule needs no memory beside the things. It does read how they were made, which comparing can not tell and decision 4 does not allow, and it has to know what can still be made."
- **Answer 4:** "Each two only once: a rule that can be tested and names nothing keeps out the two ways of section 3. It does not keep out every minus: three other actors can still leave one. For that one also needs a rule for who goes first."
- **Section 3:** "For this pair it is the old minus." Strike "no second kind of minus".
- **The choice:** "In the bare frame, one act at a time, the first act has to take a side, whatever the rule. With both orders this is evened out over the whole run. With 'once' it stays in what is made. From other starts it need not be a choice of who: a way round is enough."
- **The ground:** "D7 does not decide it: it asks for a stated choice, not for none. 'Only those two' with decision 4 gives both orders. The rules here that can be tested and give all of it give up 'only those two'."

## Files
`AuditOnce.lean` (imports `Once`; compiled files in `lib/`), `axioms-once.txt`. One thing here is by hand, and marked so.
