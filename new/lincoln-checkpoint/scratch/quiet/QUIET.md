# "The rule does not care which way one asks": is it forced?

Date: Dec 31, 2026 (UTC). After audit 39 (`audit39/AUDIT39.md`). Nothing in the repository was changed.
**Why this was open.** Round 34 and steps 188 and 196 put in "one table for both sides", and round 34 says "supplied, not forced". Beside it stand: no maker is preferred; the two of the start can change places (or: what a is to b, b is to a); what is made is new to its makers.

## Answer
**Yes, with two answers. All four are forced by two clauses. Let u be other to v, and let them make c.**
1. **If v is silent to w, c is to w what u is to w.**
2. **If w is silent to u, w is to c what w is to v.**

In words: a silent maker changes nothing, asked of the one maker from the one side and of the other from the other [`Audit39.Half`]. The other two clauses follow [`half_gives_all`]. Neither clause can be left out [`three_not_enough`].
With "nothing is other to itself", and with one way of being other enough to make something:
- **if u is other to v, then v is other to u** [`half_both_ways`; any number of answers, no axioms];
- **what is made is other to both its makers,** so it is new to them [`new_to_both`, no axioms];
- **what w is to c is what c is to w** [`line_two`, `one_side`, no axioms].
This is three of the four places of a table, the same everywhere. The fourth is not asked, nor newness, nor a start pair that can change places.
**If besides the last place (w other to both makers) has one answer everywhere, also for c itself, it is no: the rule is the sum, and no maker is preferred** [`the_sum`, `no_favourite`, no axioms]. If c itself is left out, as in round 36, "yes" stays possible [`last_place_yes`].

*Why.* Let u be other to v, and v silent to u. u is silent to itself, so u is to c what u is to v: other. And v is silent to c. So in what c is to c, the maker v changes nothing: c is to c what u is to c. Other. Then c would be other to itself.

## By the algorithm
1. *Admissible.* Any answers a to b, in each direction; any c for two that are other, one way or both.
2. *Kept.* Who is other to whom; that a silent maker changes nothing.
3. *Collision.* What c is to itself, asked by way of its makers.
4. *Forced.* A one-way difference makes a thing that is other to itself. "Nothing is other to itself" leaves only two-way ones.
5. *Repeat.* The same for each made thing. The last place, asked of c itself, is no.

## What is put in, before and now
| | Step 196 | Here |
|---|---|---|
| some two are other | yes, and they can change places | for the sum; for F2's lines it is not needed |
| one way of being other is enough to make something | put in | put in |
| nothing is other to itself | from "new" | from "what a thing makes with itself is new to it" [`other`], or put in |
| what is made is new to its makers | put in | follows, but for a thing with itself |
| one table for both sides | put in | three places put in (as two clauses); that the two sides agree follows |
| no maker is preferred | put in | follows; for all w only with the last place |
| the ways have no names | put in | not needed with two answers |
| the last place has one answer everywhere, also for c | in the table | put in, for the sum only |
| a silent maker changes nothing | follows (step 188, `carry`) | put in |
The premises of step 196, with its start pair, give this demand, for any number of answers [`step_196_gives`], and not the other way round [`not_the_other_way`: the nine things of round 36].

## Where the demand comes from
It is put in. It is in the chain already as a result: from "the ways have no names" (step 188), and from "the turn changes no comparison" with "no maker is preferred" (round 36, `Turn.three_places`). Round 33 has it as `quiet`, with a table. D2 agrees: where p(x) is silent, p(x) ⊕ q(x) is q(x). But D2 is the sum, so this is no separate source.
On the word: "silent" can be said to be the answer that changes nothing. Then "nothing is other to itself" says that this is the answer each thing gives itself.

## Each demand is needed
- Without it: stone, paper, scissors [`without_quiet`].
- Asked on one side only: 0 other to 1, one way, and no more [`on_one_side`].
- If a thing may be other to itself: the rule "or" with a one-way start [`without_itself`].
- If only two that are other to each other make something: a one-way difference stands beside two-way ones [`only_two_way_make`].
- By program, all worlds of two to five things: no one-way difference, and each made thing other to both makers (1, 11 and 81 worlds of three, four and five) [`quiet.cpp`].

## Any number of answers
Let each side have its own table, L and R, in which silence changes nothing. If [u, v] against [p, q] comes out the same from either side, for any four answers, that is, in every start, then L = R, and the order of the makers does not matter [`one_rule`, no axioms]. This is the argument of B. Eckmann and P. Hilton (1962) [from memory].

`.obl`: `quiet.obl`, the six cases for x and y. c is silent to itself in one of them only: each other to the other, and the last place no.

## Limits
- With more than two answers `both_ways` says that v is other to u too, not that it is in the same way.
- "One answer everywhere" for the last place stays put in. Round 36's question is not answered here. It is closed by asking it of c itself.
- I did not look for `both_ways` in print.

## What I had wrong in the first version
- "One small demand", "no table was asked": it is four clauses, and three of the four places of a table. Two clauses are enough.
- D2 as the source: D2 has it because D2 is the sum.
- I did not list "one way is enough to make something".
