# Audit of the audit: "the three problems on two lines"

Agent-written by the auditor, Jan 1, 2027 (UTC). The 7 theorems of `Queue.lean` are right (rebuilt, same file; no `sorry`), and the program's numbers are right (own code: `two48.py`). New proofs: `AuditTwo.lean` (5 results, no `sorry`). Section 13 was changed at 18:28 (`5082f05ef`): it now reports step 314. The claims are about the text before that.

| Claim | Verdict |
|---|---|
| 1. S2 gives up "meanings only" too | Right, with a fairer wording |
| 2. S1 and S2 give all of it, never stuck | Right |
| 3. Stronger than "in step" and "own step" together | Right. "No fifth rule" is the wrong word |
| 4. Items 1 and 2 do not need S2 | Right for "in step". **Not for own step and the past of one on every net** |
| 5. Signed words are supplied, by the chain's own list | **Wrong about the list.** What is supplied is that something *reads* the sign |
| 6. The measure | Numbers right. **The quote is cut, and "stays free" is wrong for late rounds** |
| 7. The two lines do not carry the three problems | Too harsh in tone, and one point wrong |

## Is `Queue.earlier` the rule of step 302?
Yes. Step 302: "first the younger makers, then the older ones, and each of these in the same way, down to 'a start thing'", and "inside a level any order will do". `shape` puts the later maker first and compares from left to right, and that is this. I wrote the order again from the words, and it chose the same acts. It makes no difference if the rule is asked against what can be done now or against all that can ever be made (`against_all`).

`two_lines.py` runs the rule of step 294, with the start things in a line. It does not run S2 as section 13 states it. Here both give the same.

## Claim 1
Section 13 does say that S2 "reads the whole past". It does not say that this costs decision 4, and it counts only H-two as the price. The new text makes this weigh more: if step 314 holds, H-two may be saved, and "meanings only" is then the price that is left ("it reads pasts all the way down").

## Claim 3
- Two as deep are no exception: `queue_is_own_step` has no such case, and I found none.
- After 19 acts of a run by the rule, "in step" and "own step" together still allow ([x, y], [x, [x, y]]). S2 does not.
- It is a rule of its own. Say "stronger than both", not "no fifth rule".

## Claim 4
- **The net.** "In step" gives all of it on every net with a finite start. Own step and the past of one need a net that hangs together. On two pairs silent to each other S1 and S2 give all of it, and S1 and own step do not (`queue_where_own_step_fails`). So section 13 gains that much over own step.
- **"After the second act"** needs "in step" only (`in_step_brings_it_at_once`). Item 5, the rounds, is "in step" too.
- **"Needed for the measure"** is too strong: steps 294 and 310 have two other rules for it, with an order of the start things.
- "Traded for a stronger premise" is right: some world has all of it and breaks S2 (`all_of_it_without_the_rule`). And all of it gives S1 by itself (`Happen.all_is_going_on`).

## Claim 5
- **The chain's list.** Step 100 has the title: "The record holds the sign. What is supplied is only that something reads it." Its result: "nothing has to be added for it. What a formulation supplies is that a view, or a turn, reads it." The list at the end of the chain says the same. In my third audit I cited step 100 for "supplied". That was half of it.
- **Steps 28 and 64** fix the square of a word that acts, once signs are read. They do not say that they are read.
- **Step 282:** "For a made thing the reference is not one more supply. What is left to supply is one act and one bit." With S1 and S2 the act comes. The bit stays.
- So "a native fact" is near to right for the *reference*, and known since step 282. What is too much is that the row "drops out". The row reads: supplied, "the **reading**". That stays, and section 13 keeps it in its own list of what is supplied.
- True is also: S1 and S2 do not say that the minus is something. There are words that obey all the laws and have none (`minus_is_not_in_the_two_lines`). That is the reading again.

## Claim 6
- **The quote.** Section 13 says "even at every moment *from the round step 302 names*", after a sentence about linked frames. Do not leave that out.
- **Too much there:** "checked there at every level boundary up to about 10^26 things" is about rounds 1 to 6. In round 6 the shares are still up to 0.078 off. "Even" from round 9 or 10 on comes from bounds, and not from that check (step 302). And "the measure of experienced events is fixed" leaves out that this is for five starts, and not for one x and one y.
- **One x and one y.** Round 3: 0.167 to 0.643, right. But the share does not stay free. The levels get small beside the whole, and what they leave free goes down: at most 0.476, 0.241, 0.184, 0.066 in rounds 3 to 6. What stays is the swing: 0.121 to 0.544 in round 6. So the rule nearly fixes the share there, on a curve that does not settle.

## Claim 7
- Section 13 itself lists as supplied: S1, the choice of S2, the reading, the lengths. So "the two lines do not carry the three problems" is right about the title, and the page should say that the section's own list grants it.
- "Problem 2: signed words, and a reading" should be "a reading".
- Too mild in one place: S2 is put in, too. Step 294 says of it "one may well count that as put in".
- Missing: what is good in it. No act waits for ever, in every run, with no beat and no chance. And both orders come without being asked for.

## Replacement wording
- **1:** "Section 13 says that S2 reads the whole past, but counts only 'only those two' as the price. 'Meanings only' (decision 4) is given up too."
- **3:** "S2 is stronger than 'in step' and 'own step' together."
- **4:** "Items 1 and 2 need only S1 and 'in step', on any net. Where the net hangs together own step or the past of one will do. S2 is used for the measure only, and steps 294 and 310 have other rules for that."
- **5:** "The reference is native for made things, as step 282 says. The row does not drop out: its supplied part is the reading, and that stays."
- **6:** "Shown for five linked starts, from round 9 or 10 on, by bounds. For one x and one y the share keeps swinging, between about 0.12 and 0.54 in round 6. So 'the measure of experienced events is fixed' holds for those five only."
- **7:** "The title says more than the section. By its own list four things stay supplied: that it goes on, the rule, the reading, the lengths. What the two lines do give: no act waits for ever, both orders of each two come, and on five linked starts the share goes to even."

## Files
`AuditTwo.lean` (imports `Queue`; compiled files in `lib/`), `axioms-two.txt`, `two48.py`, `two48.txt`.
