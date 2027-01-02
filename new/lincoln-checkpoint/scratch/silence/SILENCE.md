# When two silent things are compared, is anything made?

Date: Dec 31, 2026 (UTC). After audit 32 (`audit32/AUDIT32.md`). Nothing in the repository was changed.
**Why this was open.** Every result on the start and on order rests on "only two others make something". Step 51 gets it from "no constant". Under weaker conditions step 81 calls it a separate premise. "Yes, all of it" says that silent ones get compared too. Whether that leaves something, nobody has asked Billy.

## Answer
**No, if a made thing has to be really new to the two that make it. Silent things get compared too, and the answer is "silent". Only a difference makes something.**

## By the algorithm
1. *Admissible.* (A) Only others make. (B) Silent ones make too: [u, v] is there whatever u and v are to each other.
2. *Kept.* What was made, and who is other to whom.
3. *Collision.* Two things u and v that are silent to each other. What they would make is silent to both of them [`its_makers_see`, no axioms]. So they can not tell it from nothing.
4. *Required?*
   - *On the least start, no.* From one x and one y, everything made in way B means what a thing of way A means, or is silent to all there is [`on_one_pair`]. So no comparison, now or later, tells A from B. Counts do.
   - *With two pairs or more they differ.* In a row a, b, c, d the silent a and c would make a thing that d is other to, and that has a meaning nothing in A has [`two_pairs_tell`].
5. *Least added distinction.* Whether a comparison of u and v leaves something may look at u and v only ("Yes, only those two"). What is made is really new: it can be told from nothing (decision 2, as step 184 reads it). u and v can tell what they make from nothing just when they are other [`Audit32.told_from_nothing`, no axioms]. So others make something, and silent ones nothing. (The d that can tell what a and c would make is a third thing.)
6. *And then* **the world is the full record of its own comparisons:** u is other to v just when [u, v] is there [`the_world_tells`, no axioms]. In B the makings alone do not tell; the start's net has to be kept beside them, and that is enough [`silence_hides`; `Audit32.start_tells_all`, `any_net_fits`].

The language's word for an act, `produce`, gives of silent ones neither (DICTIONARY, word 14: "F(x,y) = B(x,y)·(x ⊕ y)"). Its `other` gives their sum, but as a question, not as a thing. [`silence.obl`]

## What hangs on it
- *A start needs a difference.* In B one single thing gives endlessly many, as deep as one likes, and no two of them are other [`grows_from_nothing`].
- *There is such a thing as far apart.* In B any two start items are joined in the first step [`joined_at_once`]. In A only those that are other. On a row of 9, one thing joins places at most 1, 3, 7 apart after 1, 2, 3 steps; in B 8 apart at once. So steps 178 and 182 (distance, and the cone) rest on this, and so do steps 58, 61 and 91.
- *A net leaves its mark.* On a row of 4 A has 10 kinds, and B all 15 and neither; on a row of 6 21, against all 63 and neither.
- *One pair swings.* In A the shares of x, y and both go up and down for ever (step 58). In B the four kinds come ever closer to a quarter each and are never equal: neither and both are always one more than x and y [`Audit32.never_equal`].
[the counts: `silence.py`]

## Limits
- Step 5 rests on one reading: that every made thing must be told from nothing by its own two makers. Step 184 asks it of the first one.
- A third way: silent ones make a thing that means neither. It is silent to all, so no comparison tells it from A. The least is A.

## What I had wrong in the first version
- Step 5 rested on "a comparison has to leave its outcome in what is there". The outcome is kept either way, in u and v themselves. And the words I quoted (O6.1) are a question in the register, not a statement.
- "By the letter two of Billy's answers go against it." They do not. "A performed act leaves a new item" is a session's paraphrase; at its source it is said of others only (NEW-RESULTS, line 975).
- "One state": counts tell. "Equally common from the third step on": only to three digits.
