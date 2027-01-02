# Audit 40 of Lines.lean and Short.lean

Dec 31, 2026 (UTC). Agent-written. Rebuilt, with OwnRule.lean and Audit39.lean: no `sorry`. `Audit40.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **Both pieces hold.** `from_silence` even asks more than it needs.
- **There is a third road, shorter than both,** with one side only and no start pair that is other both ways (`third_road`, no axioms).
- **No list asks for less in the end.** All of them leave just the same worlds, those of F2 with the sum (`same_worlds`). They differ in what one has to say, not in what one gets.

## The points

**(1) `Lines.Made`.** Fair. Its "new" is the weaker one: what is new by step 196's one-sided word is new by it (`newer`). So `from_silence` holds for step 196 as well. And with step 196's word it gets shorter: only the one side is needed, no table R and no "o with o gives o" on that side (`one_side_is_enough`). *Why:* let u be other to v, and v silent to u. Then both are silent to u, so c is silent to u. So c is nothing, or it is to both what u is.

**(2) Round 32.** Right: "only others make" does not give it; the ring shows it. But "by itself" matters. Once line 2 is there, the place "both silent" follows from new and the rest (`Short.silent_to_both`). So it is wanted for line 2, and not after it.

**(3) `Short.own_rule`.** It is step 200 but for *lines 1 and 2*. Line 1 is short (`OwnRule.self`), line 2 is the long part. One side is enough given F2: right. The chain says so already in step 200, "From both sides".
`one_way_alone` is true, but it is not evidence for "one pair can not give it". In the ring no pair is other both ways. The right case: 0 and 1 other to each other, with what they make, all as step 200 asks it for that pair, and a third thing that 0 is other to, one way (`one_pair_is_not_enough`).

**(4) A short proof of `OwnRule.both_ways`.** I found none. What its length buys is one place: that "both silent" gives "silent" also for a pair that is other one way only. Ask for that place, and the proof is four lines (`one_side_is_enough`).

**(5) The honest list.** The third road asks of c, made by u and v, only for what c is to others:
1. What both makers are silent to, c is silent to.
2. Two that u answers alike, and v answers alike, c answers alike.
3. It is new to both; also when u and v are one thing.

With "one way is enough to make something". Then F2's lines 1 and 2 and the sum follow, each pair with a rule of its own. Each clause is needed: without 1 the ring (`Short.one_way_alone`), without 2 four things each other to the rest (`OwnRule.without_alike`), without 3 what is made may be nothing (`OneFact.not_new_from_nothing`).

| | Step 200 | Round 39 | Third |
|---|---|---|---|
| two that are other both ways | asked | – | – |
| places of the rule put in | none | three | one |
| its own rule for each pair | both sides | the last place | one side |
| new to both | asked | only a thing with itself | asked |
| sides | both | one clause each | one |
| proof | long | short | short |

Does one of the two give the other? As lists, no: each has something that the other does not say. By what they leave, yes, each gives the other, and the third too.

## Exact new wording
- **Lines.lean, point 2:** "Yes, if it says that what is silent to both makers is silent to what they make, and what is made is new to them. With step 196's "new" this is needed on one side only [`Audit40.one_side_is_enough`]."
- **Short.lean, last lines:** "What stays long is line 2 (`OwnRule.both_ways`). One pair can not give it: a pair that is other both ways, with what it makes, can stand beside a one-way difference [`Audit40.one_pair_is_not_enough`]. Without such a pair there is the ring [`one_way_alone`]."
- **Chain, for the two lists:** "There is a third: what both makers are silent to, what they make is silent to; it brings in nothing of its own (one side is enough); it is new to both. No start pair that is other both ways is asked [`Audit40.third_road`]. All three lists leave the same worlds, F2 with the sum [`same_worlds`]. So none is the smaller in what it gives. They differ in what has to be said."

## New, and not
- *New in the two pieces:* `f2`, `from_silence`, the short proof for the place "silent to both".
- *Not new:* that the place "both silent" keeps the ring out (round 34, `out_of_silence_nothing`; round 38, G o o = o), there with one table.
- *New here:* `third_road`, `one_side_is_enough`, `one_pair_is_not_enough`, `same_worlds`.
