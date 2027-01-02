# Which turns move the loops and keep the area rule

Agent-written, Dec 26, 2026, for Billy. Follow-up to `JOINT.md`. No repository file was changed.

## Answer

1. **Turns can move the loops exactly.** I built the circuits in 36 cells. They work on every loop state and on superpositions.
2. **The area rule survives any move that keeps the family.** The rule belongs to the family of 8 loop states, not to one state.
3. **Turns alone only hop.** They take one loop state to another. They can never make a superposition of loop states. For that, a turn must fire only when a question says so.
4. **No one-sided move changes an area.** Every loop move changes the area on some cut.
5. **The smallest loop is the problem.** In the even family, a half-move by one triangle breaks the exact rule.

**Labels:** **[Lean]** kernel-checked. **[computed]** my Python. **[source]** a paper. **[mine]** my reading or a short argument.

## Setup

This is the one-hub model of `JOINT.md`, with 9 cells at each boundary vertex: 3 copies of questions and 6 line cells. The even family has 8 loop states and 7 moves (add a loop). I replaced the four-line joint with one that turns can build. It is still perfect on every split, and the area rule holds for all 8 states on all 7 cuts. [Lean: `area_rule`]

## 1. The circuits

16 turn words do everything: 2 for each ring edge and 8 for the hub. All 16 are silent with each other, so order does not matter. [Lean: `turns_silent`] Each word contains a copy of a question. That copy sets the turn's direction, so the same word adds a line or removes it. One flip then updates the copies.

- For all 8 states and all 8 loops (with "no loop"), the circuit lands on the right signed state. [Lean: `moves_exact`]
- That leaves one phase per state open. I ran the full 36-cell amplitudes on random superpositions: phases are right too, to 13 decimals. [computed]

| Move (ring edges in the loop) | Turns used | Fewest possible |
|---|---|---|
| Two neighbouring edges (4 moves) | 8 | 8 |
| Two opposite edges (2 moves) | 12 | 12 |
| All four edges | 8 | 8 |

**Why no list of turns can be shorter.** T turns leave all but T dimensions of a state's label group in place. [Lean, every size: `turns_needed`] The number of labels that must change is exactly 8, 12 or 8. [Lean: `counts_are_least`, from the empty state; computed from all 8] This counts every turn. If turns inside one vertex are free, my lower bound is only 4 or 8.

**Speed limit.** One turn changes the entropy of a region by at most 1 bit. [Lean: `one_turn_one_pair` in `Wedge.lean`]

## 2. What keeps the rule

Any operation that maps the family to itself keeps the rule, because exact recovery and the area are facts about the family. This makes the answer clean. It also makes it less deep than it may sound.

I tested half-moves, (1 + i·move)/√2, for all 240 moving words on the 16 loop states:

| Loop added to the even family | Words | Cuts still exact |
|---|---|---|
| Even number of ring edges | 112 | 7 of 7 |
| Odd number of ring edges | 128 | 5 of 7 |

[computed, with the joint of `JOINT.md` and ring lines of area 0, so this tests recovery and not the ring areas] The odd case mixes the two families, and the private AND of `JOINT.md` comes back. A *full* odd move is fine: it takes the even family to the odd family, which is also exact.

**This hits the smallest loop.** A triangle (one ring edge and two spokes) is odd. So the most natural local move is not allowed as a half-move in the even family.

There is a partial way out. In the family where opposite ring edges 0 and 2 always differ, two of the four triangles are allowed. The least surface still switches sides there. The family where edges 1 and 3 differ works the same way. In all 8 exact families, a half-move stays exact when it keeps the family, and fails on 2 cuts when it does not. [computed, two sample words for each loop]

## 3. Turns cannot superpose loops

- A state made from sharp cells by turns has a flat spectrum on every cut, and equal weights on the loop states in it. [source: Fattal et al. 2004, and standard]
- Take any set of two or more loop states with equal weights. On some cut its spectrum is not flat. [Lean: `never_flat`, all sets]
- So the only states in this family that turns can reach are the 8 loop states themselves. Sharp helper cells do not change this. [mine, from the two lines above]

**One added power is enough:** a turn that fires only when a question says yes. With one helper cell: run the move if the helper says yes, turn the helper, run the move again. The result is exactly a half-move. [Lean: `helper_half_move`] I ran 7 in a row in 37 cells, one for each loop. The state was right to 13 decimals, and the area rule held at every step on all 7 cuts. [computed] The cost is 16 or 24 controlled turns for each half-move.

So the split is sharp: **turns give hopping geometry; question-controlled turns give superposed geometry.** [mine]

## 4. Who can change an area

- A turn leaves an area unchanged exactly when its word is silent with that area. [Lean, general: `turn_keeps_iff`]
- The 8 loop states have 8 different lists of areas. So the areas fix the loops, and no move keeps them all. [Lean: `areas_fix_loops`]
- I sorted all 64 words that act on the family (moves and readings) on each cut. A word keeps the area **exactly when** one side can do it alone: 16 of 64 on one-vertex cuts, 8 of 64 on two-vertex cuts. [computed]

One direction is general: both sides can read the area, so anything one side does is silent with it. The other direction is a fact about this model.

In Obelisk's terms: **an area changes only through something neither side can do alone.** That is the crossing of step 3 again, now as a rule about change. [mine]

## Where it does not match gravity

- **All areas are silent with each other here.** They all depend on the same sharp loops. In gravity, areas of crossing surfaces in general do not commute. Held, Kaplan, Marolf and Wu (2401.02487) found that link areas in AdS₃ networks tend to be non-commuting. Akers, Soni and Wei (2404.03651) built a network with non-commuting areas, and say that other tensor networks lack them. This model is one of those that lack them. [source, abstracts only]
- **No time or energy here.** I chose which turns to make. Obelisk does not ask for an energy, so this is a difference, not a gap. "Moving" a loop only means a turn that takes one loop state to another.
- **No Einstein equation.** Area changes are not tied to matter. This is also a difference, not a gap.

## What this does not show

1. It is one graph with 8 loop states. I did not test moves with two or more hubs.
2. The controlled turn is an added power, not something I derived from turns.
3. While a circuit runs, the state leaves the family. The rule holds before and after a move, not during it.
4. I did not search the literature for this exact construction. The tools are standard.

## Next (done)

The largest mismatch was that all areas are silent with each other. A four-cell model now has crossing areas that are not, with exact recovery. See `CROSSING.md`.

## Files

- `Moves.lean` (Lean 4.15.0 core, about 50 seconds): the 36-cell circuit. `propext` only.
- `MovesGen.lean` (Mathlib, about 25 seconds): the three general facts. Standard axioms.
- Neither uses `sorry`.
