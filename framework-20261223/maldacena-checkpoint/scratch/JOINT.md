# One model where areas add and the least area wins

Agent-written, Dec 26, 2026, for Billy. Follow-up to `GLUING.md`. No repository file was changed.

## Answer

**Yes. There is one exact model with both.** It has four boundary vertices, one inner vertex (the hub) and three questions. On all 7 cuts:
- both sides recover exactly what they should;
- the area adds over the lines crossed;
- the least surface wins;
- the area changes with the state, and so does the least surface.

This is the full Ryu–Takayanagi rule, with a state-dependent area, in a small finite model. It is still not gravity: nothing in it moves.

**A second result came with it.** Where the rule cannot be exact, the reason is step 3. There, the least area is the **AND** of one question that only side A can read and one that only side B can read.

**Labels:** **[Lean]** kernel-checked. **[computed]** my Python. **[source]** a paper. **[mine]** my reading or a short argument.

## The model

- **Graph.** Four boundary vertices in a ring. Each also has a spoke to the hub. Only the boundary vertices are held by side A or side B. The hub is merged, so its side is open. That is what lets surfaces compete.
- **Loop rule.** As in steps 35–39: every vertex, the hub included, has an even number of line ends.
- **A line** has two cells at each end and four equal counts, (1, 1, 1, 1). Its area is 2 bits. **An empty edge** is (2, 0, 0, 0). Its area is 0. Both have size 4.
- **The hub** joins the lines it holds with a perfect joint, one that is fully shared across every split. For 2 lines it is a pair. For 4 lines it is |x, y, x + y, x + ωy⟩ over the four-element field.
- **One extra check:** the number of ring edges present is even. This leaves 8 of the 16 loop states.

## Why I changed the line

The (3, 4) lines gave the least-area rule only roughly. I did not prove that exact is impossible with them. Four equal counts work, and two facts point to four [mine]:
- **Equal sizes.** With two equal counts (a, a), a line has size 2a², and an empty edge has size b². Whole numbers never make these equal. With four, 1 + 1 + 1 + 1 = 2². [Lean: `equal_sizes`, checked up to 100]
- **The joint.** Four single cells have no perfect joint (Higuchi and Sudbery, quant-ph/0005013, §2). Four pairs of cells do. [computed]

*Correction to `POOLED-COUNTS.md`:* "25 is the smallest size" holds for a line made of one pair of cells. With two pairs, size 4 works. This model does not use the (2,1) pool. It uses turns that fire only when a question says so.

## Test 1: definite loop states

Rule tested: entropy = 2 bits × the least number of lines that any surface must cross.

| Network | Loop states | State–cut cases | Rule holds |
|---|---|---|---|
| One hub, 4 spokes | 16 | 112 | all |
| One hub, 6 spokes | 64 | 1,984 | all |
| Two hubs joined | 64 | 1,984 | all |
| Tree of five hubs, 12 boundary vertices | 250 of 4,096 | 10,000 | all |
| *Control:* three hubs in a ring | 128 | 3,968 | fails in 126 |

[computed] The one-hub, 4-spoke case is also proved. [Lean: `least_area`]

**It holds for every tree of hubs, given perfect joints of each size.** [mine, on paper] Take a hub with one line going inward. The loop rule makes its number of outward lines odd. So one side always holds a majority, and the hub can be moved to that side with nothing lost. Repeat until no hubs are left. **The loop rule is what prevents an undecided tie.** With a ring of hubs, this argument stops working, and the control shows that the rule then fails.

## Test 2: superposed loop states

**All 16 loop states of the one-hub model:** 5 of the 7 cuts are exact. The two cuts into neighbouring pairs are not.

**The even family, 8 loop states:** all 7 cuts are exact. Harlow's formula holds to about 10⁻¹⁵ on random mixed states. I ran it with ring lines of 1 bit and of 2 bits. [computed]

The least surface really moves. For the cut {0, 2}, one state has 2 hub lines on side A and none on B. Another has none on A and 2 on B. [Lean: `surface_moves`]

## The obstruction is the crossing

Take the cut into neighbours, {0, 1} and {2, 3}, with the crossing ring edges empty. Edge i joins 0 and 1, so only A can read it. Edge j joins 2 and 3, so only B can read it.

| i | j | Hub lines on A | Hub lines on B | Least |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 2 | 0 | 0 |
| 0 | 1 | 0 | 2 | 0 |
| 1 | 1 | 2 | 2 | **2** |

**The least area is 2 lines × (i AND j).** [Lean: `least_is_and`] This is step 3's crossing: AND of one thing from each side.

Harlow's theorem needs the area to be readable by both sides (1607.03901, Theorem 1.1). Neither side can read i AND j from its own questions. So exact recovery is impossible there. [mine]

**Two ways out**
1. **Make it readable.** With the even check, any three ring edges give the fourth. Then nothing is private. [Lean: `even_family_readable`]
2. **Make lines bigger.** The lines themselves leak the answer. A side with 2 lines misreads the AND with chance 1/16 at 2 bits a line, and 1/256 at 4 bits. The average miss in the entropy falls from 0.108 to 0.015 bits. [computed] So the rule becomes nearly exact when areas are large. AdS/CFT is expected to work that way: errors that are tiny for large areas, but not zero. [mine]

In Obelisk's terms: **adding areas is free; choosing the least one costs an AND.** [mine]

## How it compares with gravity

- **Fixed area, flat spectrum.** Each definite loop state has equal weights. The spread comes only from superposing states of different area. Dong, Harlow and Marolf (1811.05382) found the same pattern in gravity.
- **The holographic inequality** (`GLUING.md`) holds for all 8 definite states. When all four spokes carry lines, it holds strictly, by 4 bits. Superpositions can still break it: "no lines" plus "the whole ring" misses by 1 bit. Six random superpositions all obeyed it. [computed]

## What this does not show

1. **Nothing here is about time or energy.** Obelisk does not ask for either, so this is a difference from gravity, not a gap.
2. **It is small.** The exact superposed version is one graph with three questions. I did not test superpositions with two or more hubs.
3. **Supplied by hand:** the graph, the joint, the extra check, and firing that depends on a question.
4. **Not claimed as new.** The parts are known: perfect joints (HaPPY), areas on edges (Donnelly and others), fixed-area states. I did not search the literature for this exact combination.

## What it means for Obelisk [mine]

- Loops (steps 35–39), the crossing (step 3), recovery (steps 10 and 19) and entropy now meet in one finite object that can be checked line by line.
- The clearest new statement is about cost. Where surfaces compete over private questions, the least area is an AND.

**Next:** (a) Prove the tree result in Lean for every size. (b) Done: which turns move the loops and keep the area rule. See `MOVES.md`.

## Files

- `Joint.lean` (Lean 4.15.0 core, about 13 seconds): the one-hub model. Main theorems: `least_area`, `surface_moves`, `least_is_and`, `even_family_readable`. `propext` at most, no `sorry`. The superposed results are computed, not proved.
