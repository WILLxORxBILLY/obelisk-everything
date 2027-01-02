# Why do two make, and not one alone, or three or four at once?

Date: Dec 31, 2026 (UTC). After audit 41 (`audit41/AUDIT41.md`). Nothing in the repository was changed.
**Why this was open.** All steps take it that things are made by two. D2 has it in its form: `other(p, q)`. Nobody has asked what would change if it were not so.

## Answer
**"Two" is in the word "compare". But it is also forced, once silence makes nothing.**
**What any number make at once is some things made by twos, all silent to each other, side by side** [`Audit41.side_by_side`]. If it is one such thing, it was made by twos anyway. If it is two or more, it is just what silent ones would make. So more than two at once would give what silent ones would make, and nothing else. And back: what two silent ones would make, three at once do make [`three_make_the_silent`, no axioms].
So "more than two at once" and "do silent ones make too?" (round 32) are one question. Silence makes nothing; so things are made by two.

| At once | What comes of it, as its own makers see it |
|---|---|
| one | nothing, or itself again [`one_alone`] |
| two others | something new to both |
| three | never anything new: nothing, or one of the three again, or what two of them make [`three_nothing_new`] |
| four | sometimes something new to the four; it is always silent things laid together, as [x, y] and [z, t] [`four_new`, `four_all`] |

**From one x and one y, any number at once gives nothing, or x, y or [x, y] again** [`one_pair`, no axioms]. So there nothing hangs on it.
Two others keep the charge (step 61). Two silent ones do not, and so four at once do not. It is "others" that keeps it, not "two".

## What is asked
Nothing is other to itself; other goes both ways; two others make by the sum. Of what more make at once only: *a silent maker changes nothing,* it is as if it were not there (round 39). For any number this is enough, if some two of the makers are other: odd and even follow [`three_rule`, `Audit41.any_number_rule`, no axioms]. If all are silent to each other they do not [`some_two_needed`].

## By the algorithm
1. *Admissible.* Making by one, two, three, four or more at once.
2. *Kept.* What is made, as its own makers see it ("new to its makers", rounds 32 to 39).
3. *Collision.* One: nothing new. Two: new. Three: nothing new. Four: x - y and z - t, silent to each other. By twos they make [x, y] and [z, t], and stop. All four at once would make a thing that is other to each of them.
4. *Required?* By "new": two at least. Four is not shut out by "new". It is shut out by "silence makes nothing", said of any number of silent things. This holds for every new case [`at_once_or_silent`].
5. So "two" follows from "only others make", if that is said of what is there. If silent ones may make, more at once adds nothing further.

*Why.* Take the makers one by one, and lay each beside what is there. If it is other to some of the parts, join it with them, one after the other; each join is of two others. What is left is silent to the rest.

By program, all nets of k makers [`many.cpp`]: new to their makers in 0 of the 8 nets of three, 16 of the 64 of four, 300 of the 1,024 of five, 11,703 of the 32,768 of six. `.obl`: `many.obl`, with the language's own `produce`, on two pairs.

## Limits
- Round 32's ground does not do it by itself. To [x, y] and [z, t] the thing is nothing. To x, y, z and t it is new. So "new to its own makers" gives two answers for one meaning, by who is called the maker. What shuts it out is "only others make" as a word on what is there.
- Someone outside may notice what three make at once [`three_for_others`]. In the world of the makers alone nobody does [`in_their_world`].
- P2 ("only those two") does not settle it: it takes "two" as given, like D1, D2 and F2.

## What I had wrong in the first version
- "Nothing else in the rules asks for two": "silence makes nothing" does.
- "By twos keeps every made thing charged": others keep it. It is step 61.
- Odd and even need not be put in for four or more.
