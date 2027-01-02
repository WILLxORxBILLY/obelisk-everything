# Can the turn come first, and "other" come out of it?

Date: Dec 31, 2026 (UTC). After audit 37 (`audit37/AUDIT37.md`). Nothing in the repository was changed.
**Why this was open.** Round 36 got the rule for made things from "the turn changes no comparison". But the register gets the turn from the comparison (F18). Can it be done the other way round?

## Answer
**Yes, for finished worlds and by meanings. Start with things that change each other. Say that u is other to w when u changes w. If what a thing does moves along with it (F19), that is the same as: it matters in which order the two are done** [`changes`]**. Then nothing is other to itself, otherness is the same both ways, no change changes who is other to whom, and what two others make does the same as neither** [`Audit37.changed_not_itself`, `changed_both_ways`; `keeps`; `Audit37.new_without_fair`]**.**
That there are two answers is not a result: we ask whether, and not how much [`Audit37.by_how_much`]. And "the same" is taken for granted.
**And the other way: in every finished world of the sum in which no two things are the same to all, "other" and "the order of their turns matters" are the same** [`back_again`]**. So, once things that are the same to all are taken as one, the two starts have the same finished worlds: for meanings, not for things.**
**What does tell them apart: how things were made** [`Audit37.not_for_things`]**, and a world before all is made** [`Audit37.before_the_first_making`]**. With x and y there and nothing made, the comparison says that they are other. The changes cannot say it yet: what the one makes of the other is still missing. So in the making, the comparison goes first.** The register has the same order (D6: the turn is "Derived"; "probes (supplied comparison)" are the core).

## What turn first asks
1. Each thing u is a change: it makes R u w of w, for every w. A change can be undone.
2. What a thing does moves along with it (F19): if u changes v into R u v, then R u v does to the changed things what v did to them before.
3. No maker is preferred: [u, v] and [v, u] are other to the same things.
4. What is other to both makers is not other to what they make. *On one pair, "a change done twice is no change" does as well.*
5. Some thing changes another.
Given these, the rule is the sum [`the_sum`, `on_one_pair`]. 3 and 4 are both needed: from one x and one y, 3 alone or "twice" alone allows any odd number of things; both together leave three [`five_fair`, `five_twice`; to 15 by `order.py`]. [`eight`: 4 without 3.]

## By the algorithm
1. *Admissible.* (a) The comparison first, and the turn made from it (F2, F4, F18). (b) The turn first, and the comparison read off.
2. *Kept.* Who is other to whom, what a turn does, and by decision 2 how a thing was made.
3. *Collision.* None among finished worlds read by meanings [`back_again`].
4. *Required?* Decision 2 asks for more: how a thing was made. That only (a) keeps, as things stand. And a world part way is there before it is finished.
5. So (a) goes first. (b) is what a finished world looks like by its meanings.

| | Comparison first | Turn first |
|---|---|---|
| two answers | put in (D1) | put in: we ask whether, not how much |
| when two things are the same | read off the comparison | put in |
| nothing is other to itself; the same both ways | put in (F2) | follow from the carrying |
| some two are other | put in (F2) | put in |
| what two make | F18 with step 83 | put in: the one as changed by the other |
| every two others make | put in ("all of it") | put in |
| silence makes nothing | a reading (round 32) | follows from the row two above |
| what is made is new to its makers | a reading (round 35), or the sum as a definition | "does the same as neither" follows; "other to both" with 3 |
| the turn changes no comparison | follows (F18) | follows |
| turns carry each other along; a change can be undone | follow (F18, F19) | put in |
| a thing is what it does | not asked | put in |
| the sum | F4 and D2, or from less (184, 188, round 36) | from 3 and 4; 4 is the last piece of the table |

`.obl`: `order.obl` does the turns with the language's own `turn`, on a row of four. For the two others the order matters. For the silent two it does not, on any of the four.

## Known before
- In the chain: step 26, "Otherness is anticommutation" (other = the order matters, for the words); step 24; F18; F19; step 44.
- What 1 and 2 describe is called a *rack* (R. Fenn and C. Rourke). A *quandle* (D. Joyce, S. Matveev, 1982) and a *kei* (M. Takasaki, 1942: also "twice is no change") ask besides that a thing leaves itself as it is. [looked up Dec 31: arXiv 1209.6518, 1910.07400, math/0211096]
New here, as far as I know: `back_again`; F2's two lines from the carrying; the sum from F19 with 3 and 4.

## Limits
- It does not say that the turn could be first in the chain. It says that meanings in a finished world do not show it.
- 2 is put in. "A thing is what it does" does not give it: seven things show that [`Audit37.doing_is_not_carrying`].
- One could count "still missing" as the answer "other". That is one more reading.

## What I had wrong in the first version
- "No comparison": asking whether two results are the same is a comparison.
- "By what the words mean, with nothing asked": I had put the two lines into the words. They can be had honestly, from the carrying.
- "Two answers follows": put in.
- "Neither can be told to be first": only for finished worlds, by meanings.
