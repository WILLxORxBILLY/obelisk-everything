# Where does the rule for made things come from?

Date: Dec 31, 2026 (UTC). After audit 36 (`audit36/AUDIT36.md`). Nothing in the repository was changed.
**Why this was open.** Step 184 gets the sum from a table: what [u, v] is to w is fixed by what u is to w and what v is to w, the same way everywhere. It calls that "the demand with the most in it". Rounds 33 and 34 and step 188 ask for the table too. Nobody has asked where it comes from.

## Answer
**From the turn, if one asks that instead. Given F2, ask only that turning everything by one thing changes no comparison, and that no maker is preferred. Together that is weaker than the sum [`Audit36.sum_keeps`, `nine`]. Three of the four places of the table follow, and what is made is other to both its makers.** [`three_places`, no axioms]
**One question is left: if w is other to both makers, is it other to what they make? From one x and one y it never comes up, if a turn done twice is no turn, and the rule is the sum.** [`one_pair`, no axioms]
**In larger starts, if it has one answer everywhere, there are two kinds of world. No: the rule is the sum, and that is the only difference [`Audit36.sum_iff`]. Yes: in each part that hangs together, "other" says no more than "not the same" [`if_yes`, `Audit36.if_yes_linked`].**
**One fact settles it: some two things, both other to a third, are silent to each other and not the same.** [`one_fact`]

## What is asked
1. Nothing is other to itself; otherness is the same both ways (F2).
2. Two others u and v make a thing [u, v]. The turn by u sends w to [u, w] if the two are other, and leaves w if they are silent (F18).
3. *The turn changes no comparison:* turn all by one thing, and who is other to whom stays (F18: "B(T_a x, T_a y) = B(x, y)").
4. No maker is preferred: [u, v] and [v, u] are other to the same things.
Not asked: a table; that a made thing is new.

## By the algorithm
1. *Admissible.* Any making that meets 1 to 4.
2. *Kept.* Who is other to whom.
3. *Why three places follow.* Let w be silent to v. The turn by v leaves w and sends u to [v, u]. So [v, u] is to w what u is. The same with u and v changed about.
4. *Collision.* If w is other to both, the turn moves w too, and says nothing. Two worlds: changes of two letters out of five (ten things), answer no; and nine things, each other to the eight others, answer yes [`nine`].
5. *One bit.* Taken as the same everywhere, the bit is no or yes. *Yes* with u and k silent and both other to v leads to: u and k are the same to all.
6. *Not the same everywhere:* there are worlds with both answers. One has eighteen things [`mixed`].

`.obl`: `turn.obl` has the cases met in three such worlds. Two answers tell the third, but for the last question; one bit more tells that too.

## What is traded
| Step 184 | Here |
|---|---|
| a table, for all four places | the turn changes no comparison |
| a made thing is told from nothing, from x, from y | it follows in a weaker form: it is other to both makers |
| "the same way everywhere" | only for the last question, and in larger starts only |
| – | no maker is preferred |
| – | a fact: some linked two are silent and not the same |

## Limits
- **A trade, not a gain for nothing.** The register derives "the turn changes no comparison" from the sum (F18), and so does every step of the chain. Here it is the demand: a weaker one for a stronger one. On one pair they say the same.
- A ground for it would be F19 (the crossing) read as step 44 has it: a turn is only a change of names. With "u is other to w just when the turn by u changes w", both lines of F2 used here follow as well [`Audit36.from_the_crossing`, no axioms]. That reading is not adopted here.
- "No maker is preferred" is needed: without it the turn may do nothing [`Audit36.nothing_happens`]. "New" does not take its place: sixty things break it [`audit36/numbers/six.py`, rerun].
- "The same both ways" is needed: without it one-way and two-way stand together [`Audit36.one_way_beside`]. Stone, paper, scissors is no world of turns: there a turn that changes no comparison changes nothing [`Audit36.ring_stands_still`].
- **"One answer everywhere" is a demand too** (the framework session's point). It is what is left of "the same way everywhere", for one place of four. It can not be had from F19, nor from "no place is preferred": in a world of 45 things F19 holds, all things are alike, all pairs of others are alike, all silent pairs are alike, and both answers are there [`alike.py`; with eighteen things, F19 and both answers: `Places.not_from_the_crossing`]. "Any two threes that compare alike are alike" is more than enough [`Places.threes_alike`]: it asks more than the table (changes of two of five letters beside those of two of six keep the sum, and have threes that are not alike). [audit 37]
- `one_pair` also asks that a turn done twice is no turn (F18: T_a T_a = I). Without it five things, all other to each other, can come from x and y [`Audit36.five`].

## Known before
- *Fischer spaces* (B. Fischer; F. Buekenhout) are worlds that meet 1 to 4, with "twice is no turn", with no two things the same to all, **and with turns that carry the makings along** (F19: T_u [v, w] = [T_u v, T_u w]). There "the answer is no" is called *symplectic type*: no plane of nine points occurs. [looked up Dec 31: A. Matsuo, arXiv math/0311400; J. I. Hall, 3-transposition groups of orthogonal type; read in excerpts]
- Without F19 there are more: seven things on the lines of the Fano plane [`Audit36.seven_lines`], and so every Steiner triple system [my auditor's reading; the seven are proved].
- With the answer no, all finite worlds that hang together are listed: Shult's cotriangle theorem. **That is in the chain already.** `kinds.cpp` counts them by brute force up to six dimensions: 3, 10, 15, 21, 28, 36 and 63 things, no others. It agrees.
New here, as far as I know: the way from the turn to three places, the last question, `if_yes`, `one_pair`.

## What I had wrong in the first version
- I said that worlds that meet 1 to 4 with "twice is no turn" are Fischer spaces. They need F19 as well.
- "Other says no more than not the same": true in each part that hangs together, not for the whole.
