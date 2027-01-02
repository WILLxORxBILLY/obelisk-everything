# Audit 36 of TURN.md, Turn.lean, turn.obl, mixed.py, turnobl.py

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `turn.obl` passes; `mixed.py` gives the counts in the text. `Audit36.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **The theorems hold, and the trade is honest.** "The turn changes no comparison" with "no maker is preferred" is strictly weaker than the sum.
- **But it is a trade.** Nothing in the chain earns the turn on its own. Every place that has it takes it from the sum, or from things that add.
- **The line on Fischer spaces is wrong.** Seven things on the lines of the Fano plane meet everything asked, and are not one.
- **Stone, paper, scissors does not come out of the turn,** and "the same both ways" can not be dropped.

## The points

**(1) Which way it goes.** Given F2 and that others make something:
- the sum gives both demands (`sum_keeps`, no axioms). Step 184's demands give the sum, so they give both too;
- both demands do not give the sum (`Turn.nine`);
- both demands and the answer "no" *are* the sum (`sum_iff`).
So weaker, and just by the last question. On one pair there is no difference: with "twice is no turn" they give the sum, and the sum gives all three. There the turn is the sum seen from the other side.

**(2) Is it earned? No.**
- F18, step 106 ("A turn by a charged item keeps every comparison (F18)") and `NoNames` in `OnlyThoseTwo` use a turn that is made with the sum. To get the sum from decision 3 in that form would go in a circle.
- Step 4 does ask it as a demand ("positive comparisons survive") and gets the turn's form. But there things already add.
- *A better ground is one line further on in the register.* Say that u is other to w just when the turn by u changes w, and that turns carry each other along (F19, the crossing). Step 44 calls that "name-independence": a turn is only a change of names. If also twice is no turn, u leaves itself, and things with the same turn are the same, then line 1 and line 2 of F2 and "the turn changes no comparison" all follow (`from_the_crossing`, no axioms). That is a reading of decision 3, not a result. It asks for more about turns and for nothing about otherness.

**(3) `fair` is needed.**
- Without it the turn may do nothing: [u, v] is v again, on any comparison (`nothing_happens`).
- "New" does not take its place. Take all changes of one or of two pairs of six letters: 60 things, no two the same to all, the turn changes no comparison, [u, v] is never v. There a w that is other to u and silent to v can be silent to [u, v] (`numbers/six.py`). None was found with up to six things.
- One half needs no fairness: if u is silent to w, [u, v] is to w what v is. That is the turn by u itself.
- If only one of [u, v] and [v, u] is there, there is no turn by the other, and the third place is open.

**(4) `Uniform`.** Right. A w that is the same to all as [u, v] is silent to it by "nothing is other to itself". The answer there is always no. The exception is needed only for the answer yes, and it hides nothing. It is still a demand, the last piece of "the same way everywhere", and the note says so.

**(5) `if_yes`.** Right, and it goes further than a common third. Any two things that hang together, by however long a way, are other or the same to all (`if_yes_linked`). Things in parts that do not hang together are silent and not the same. So say "in each part that hangs together".

**(6) Without "the same both ways".**
- In the ring a turn that changes no comparison changes nothing (`ring_stands_still`). So the one-way world is not a world of turns.
- And one-way and two-way stand together: four things, 0, 2, 3 each other to the two others, 1 other to all three and none to it. The turn by 1 takes 0 to 2 to 3 to 0 (`one_way_beside`). So round 34 does not carry over. Line 2 has to be asked, or got from the crossing.

**(7) Five things modulo 5.** Right (`five`). [0, 1] = 3, [0, 3] = 4, [1, 3] = 2, so all five come from 0 and 1. All is met but "twice is no turn". It can be moved from "on paper" to Lean.

**(8) Fischer spaces.** Not right as it stands.
- 1 to 4 with "twice is no turn" are also met by seven things, each other to the six others, with [u, v] the third on their line in the Fano plane (`seven_lines`). The same goes for every system of triples in which each two things lie in just one (Steiner's). Those of nine are only one of them.
- What is missing is that the turn carries the makings along: T_u [v, w] = [T_u v, T_u w]. That is F19 again. In the seven it fails. With it, and with no two things the same to all, they are Fischer spaces. "Symplectic type" for the answer no is right. [from memory, not looked up]
- So what the last question leaves out is more than Fischer's groups.
- The worlds of the sum have a name of their own, I think: graphs with the cotriangle property (E. Shult, J. J. Seidel). [from memory]

**(9) In the chain already?** The parts: step 4, step 44, step 106, F18, F19. Not the direction from the turn to the sum, nor the last question.

**(10) "The least, so forced".** Not seen. The note says that a fact settles it, and that which demand is simpler is open.

## Exact new wording
- **Line 7:** "**From the turn, if one asks that instead. Given F2, ask only that turning everything by one thing changes no comparison, and that no maker is preferred. Together that is weaker than the sum [`sum_keeps`, `nine`]. Three of the four places of the table follow, and what is made is other to both its makers.**"
- **Line 9:** "... No: the rule is the sum, and that is the only difference [`sum_iff`]. Yes: in each part that hangs together, "other" says no more than "not the same" [`if_yes_linked`]."
- **Line 39:** "Worlds that meet 1 to 4, with "twice is no turn" and with turns that carry the makings along (F19), and with no two things the same to all, are Fischer spaces ... Without F19 there are more: every Steiner triple system, such as the seven lines of the Fano plane [`seven_lines`]."
- **Line 43:** "The register derives it from the sum (F18), and so does every step of this chain. Here it is taken as the demand. That is a trade: a weaker demand for a stronger one, and on one pair they say the same. A ground for it would be F19 read as step 44 has it: a turn is only a change of names. With "u is other to w when the turn by u changes w", F2's lines 1 and 2 then follow as well [`from_the_crossing`]. That reading is not adopted here."
- **Add to Limits:** ""The same both ways" is needed: without it one-way and two-way stand together [`one_way_beside`]. "No maker is preferred" is needed: without it the turn may do nothing [`nothing_happens`]. Stone, paper, scissors is no world of turns [`ring_stands_still`]."
- **Line 44:** "... five things [`five`]."

## New, and not
- *New in the note:* the way from the turn to three places; the last question; `if_yes`; `one_pair`; worlds with both answers.
- *Not new:* that the turn keeps comparisons (F18), the crossing (F19), the turn's form from "comparisons survive" (step 4).
- *New here:* `sum_iff`, `if_yes_linked`, `one_way_beside`, `ring_stands_still`, `seven_lines`, `from_the_crossing`, and the sixty things.
