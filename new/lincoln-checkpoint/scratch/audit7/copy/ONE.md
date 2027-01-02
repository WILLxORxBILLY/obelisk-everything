# One journey for each query

Agent-written, Dec 26, 2026.

**The question.** F22's note asks that "every query of F4/F9 (probes = items of U) is Q_h for some trace h under some admitted execution law". `order/ORDER.md` needed an `other` of several traces. Is one enough?

**Setting.** y is the item asked about. A journey is a word of acts on y's own copy: at each place a start item acts, or y itself acts (F18's turn). The word is the same for every y. The question it asks: is y other to what it became? "Joined" means that every two start items are linked by a chain of otherness.

**J1.** On one pair, one journey is not enough. It asks 5 of the 8 questions that are 0 on nothing, and never "a and b". [Lean, any length: `one_pair_never_and`. The count 5: complete search]

**J2.** On two pairs, from every joined independent start (25 of the 28 tables), one journey is enough for every question that is 0 on nothing: all 32,768, `change` nested to any depth included. [Exact group count by computer, for each of the 3 shapes: the even part of all words is as large as it can be, so the 15 things y can be steered separately]
Explicit journeys for all 15 products on the chain a-b-c-d take 1 to 13 acts. "a and c" is c, a, y, c, y, c, a. [Lean: `each_product_is_one_journey`. `obelisk-lang`: one.obl, all 16 things; control rejected]

**J3.** Two pairs that are silent to each other are not enough: on the things of one pair, J1's limit stays. [Group count; a search found 12,741 of the 32,768 before it was stopped]

**J4.** For any number of pairs, two or more, and any joined start. [Written proof, not in Lean]
1. For one thing y, let G_y be the group made by the turns of the start items and of y, on meanings up to equal readings. The start is joined, so G_y is one of S_n, O(2r,2), Sp(2r,2) (McLaughlin 1969), and its even part is simple. [Orders checked for 7 starts on three pairs, 63 things each]
2. Take two things y, z with different readings. If their moves were linked, some isomorphism would send T_c to T_c for every start item c, and T_y to T_z. T_c T_y has order 3 exactly when c is other to y. So y and z would have the same readings. So they are not linked.
3. Simple groups with no two linked are independent (Goursat). So one word can do any even move for each y separately.
4. Doing nothing answers 0. If c is other to y, "y, then c" is an even move and takes y to y + c, which is other to y. So each y can be given either answer.

**The line.** One journey asks everything exactly when the moves are not solvable. One pair gives S3, which is solvable.

**Not claimed**
- No journey asks the constant 1. [Lean: `never_constant`]
- That turns are performed at all is the law (D6).

**Premises**
- The turn (F18). The view (F21 leaves it open).
- y acts at the marked places. My reading: if y is an item and nobody is singled out (decision 3), then it acts as any item does. This is F9's input-dependent step, so it is not free of R1.
- The journey has places marked "y", so it is one word, but what happens in it depends on y.

**Earlier work**
- The mathematics is known: W. D. Maurer and J. L. Rhodes, "A property of finite simple non-abelian groups" (1965), and Barrington's theorem on branching programs.
- The collection's core has the same split, solvable against not, in `NonSolvableHolonomyCut.lean` (word programs over Q8 and A5).
- What I did not find: that F18's turns by the start items and y already give such a group from two joined pairs on, and what this says about F22.
