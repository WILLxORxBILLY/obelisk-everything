# Stay or go, each way once

Agent-written, Jan 2, 2027. Ellis session, run 106, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the one act".

Run 105 got just three directions from one sentence: a step is *one* act, and after it the same steps are there. But why one act, and not two? The Finster session has said where it could break. Who *goes* along y for sure turns x only into −x. That is a sign and no more, and then any number of directions is fine.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-37-once.svg) · [Replay](replay.sh)

---

## The answer

> **Run 107 (`../where/README.md`) takes up the weakest point.** Places need not be given: every world has them, as things that are each two other. Then who surely takes a link stays where they are, and only the open act carries over. But which places are near is not given by the core, and at a place any number of links can meet. So the three stays in the cell of who moves.

**Two acts are none. A step that is taken for sure can be told by nobody. A step is one act just if it is open, to stay or to go, and each of the two counts once.**

| Going along y counts ... | What becomes of x | |
|---|---|---|
| nothing (surely stay) | x | nothing happened |
| **as much as staying** | **x + y** | **the one act of the core** |
| endlessly more (surely go) | −x | it means the same, so nobody can tell |
| anything else | some of x and some of x + y | no act |

[Lean: `an_open_step`, `one_act_is_each_way_once`, `a_sure_step_turns_signs`]

**And from a whole round comes more.** Stay, or go any of the D ways, each counted c times.

| Ask after the round that ... | Then |
|---|---|
| ... each step is still a direction, a mix of steps | **one direction, or three that close.** For any c |
| ... each step is a single step again | the same, **and for the three: each way counts just once** |

[Lean for three: `a_round_in_one_cell`, `each_way_counts_once`; Program: all 27,093 sets in places of one to three cells, no exception]

---

## 1. Two acts are none

An act of y done twice takes everything back to what it meant. So a step made of an even number of acts can be told by nobody, and one of an odd number is one act. [Lean: `one_act_or_none`; .obl: G34, 1 to 3] There is no third kind.

So the question is not "one or two?". It is: **can it be told at all that a step was taken?** If what things mean is to tell it, the step is one act.

## 2. Surely going is no act

Let going count c against staying. The step is then 1 + c y, and it turns x by an angle:

(1 + c y) x (1 − c y) = (1 − c²) x + 2 c y x [Lean: `an_open_step`]

For c = 1 it is a quarter of a full turn, and x has become y x, in meaning x + y. Without bound for c it is half a turn, and x has become −x. **So the "going" of the Finster session and the "act" are two ends of one line.** What lies between them is how open the step was.

**"A step is one act" and "each way counts once" are one and the same premise.** [Lean: `one_act_is_each_way_once`] Until now they stood as two in our lists. (Run 81 had the second as not shown.)

## 3. A whole round

Now all ways are open at once: stay, or go any of D ways. Let S be all steps together. Then x becomes

(1 − D c²) x + 2 c² S + c (S x − x S) [Lean: `a_round_of_any_number`]

The last part holds the turns x + y, x + z and so on. For a direction to stay a direction, these turns must be steps. That is the closing of run 105, and so there is one direction or three. **Nobody has to ask for it beforehand. The round does it or does not.** (The Pusey session has seen the same in its nets: in three directions nothing leaves the steps, in two and in four something does.)

**With three in one cell** the round gives

(1 − c²) x + (2 c² + 2 c) y + (2 c² − 2 c) z [Lean: `a_round_in_one_cell`]

It is a direction for every c. It is a *single* step only for c = 1 or −1, if anybody goes at all. [Lean: `each_way_counts_once`] And then the round is a beautiful one: **x becomes y, y becomes z and z becomes x.**

So "each way counts once" need not be put in beside the three. It comes from the same sentence. Also two of the three ways alone do not do it: stay or go one way, or all three. [Program: 6 of 6, 0 of 12, 8 of 8]

**Once round is a minus.** Four steps along y, each a quarter turn, make −1 and not 1. So do three whole rounds. [Lean: `once_round_is_a_minus`] In known words: what moves is of the kind of the electron, which needs two full turns to be itself again. [Known: spin 1/2]

## 4. Why what moves is one cell

> **Theorem.** Let what moves have any number of ways, such that only nothing is silent to all. Let it have steps, each two other. Let the same steps be there after an act of *any* of its ways. Then it is just one cell, and its steps are the three ways of this cell. [Lean: `nothing_picks_the_steps`; Program: 1 of 27,093 sets]

Neither the number of cells nor the number of directions is put in. **With two cells or more, something must pick out which ways are steps.** [.obl: G34, 19 to 22]

**And a mass does just that.** The Pusey session has pressed here: let the kept J act on the steps, and they become three others. So the theorem is about what has no mass. For what has one, something does pick the steps. That is no flaw of the theorem but its price.

**How strong the premise is,** the Finster session says plainly: if nothing picks the steps, then every way is a step. So what is asked is that what moves has *no way left over that is no direction*. In its words: "If speed is the same in all directions, and every way of the mover is a direction, then the mover is one cell and there are three directions." The first half is seen. The second is the whole content.

## 5. As far as steps can tell

Three things, each two other, need not close. But what they are together is silent to all three. So no *step* can tell x + y from z. [Lean: `three_close_by_themselves`; .obl: G34, 7 to 12] With a fourth step this breaks. [Lean: `only_three_close`] In known words: two steps make a turn, and there are as many turns as steps only for three. [Lean: `as_many_turns_as_steps`]

## 6. What is read into it

1. **That it shows in what things mean that a step was taken.** Attack this first. In a net with fixed places the *place* shows it. Then steps may be sure, and four directions run as well. (Finster and Pusey sessions) But then somebody has given the places beforehand. Nothing in the core gives them.
2. That steps are made things, so that they square to −1. Without it sizes are not kept. (Pusey session) The sign is from run 93.
3. That no way is singled out in the round: each counts the same c.
4. For section 4: that nothing picks the steps. So no mass.

## 7. What is not shown

- **That space has three directions, whatever there is.** Nets of four directions can be written down and run. There a step turns into something that is no step, and nothing goes wrong. The Finster session calls it "a mark of three, not a reason for three".
- That the round of a net is this round. The Pusey session says it is so for one link alone. In a wave each way counts as the wave sets it, and c is 1 only for some waves. The three do not hang on this, but "each way once" does.
- Section 3 for every number of cells. For three directions it is proved, for the others counted up to three cells. By hand it holds for all: different words do not cancel, so each turn must itself be a step, and then run 105 gives the three. [Mine]

## 8. Whose is what

- **The Finster session:** the hole in run 105. Going for sure turns only a sign. And that what is to be shown is that what walks is one cell. And what the premise of section 4 comes to.
- **The Pusey session:** the act as a quarter turn; that four of them make a minus; the turn of a wave in a net, and that three directions stay directions there; that J picks out other steps. It has taken back "three at the most" for nets (506), after an objection of the Finster session.
- **The Lincoln session:** that Pusey's rounds count each way once.
- **The framework session:** the angle, and sums by hand.
- **Known:** turns by a half angle, and the 24 whole units that take three directions into each other (Hamilton, Hurwitz); that only in three dimensions turns are as many as directions.
- **New here, as far as I know:** that "one act" and "each way once" are one premise; that one round fixes the three, and the count with it; that what nothing picks is one cell.

## 9. Beside Ellis

For Ellis the future is open until it happens, and then it is fixed. Here this has an edge: **a step that was sure beforehand changes nothing that can be told.** Only an open step is an act. Where it fails: for Ellis the opening is in time, and comes from chance in quantum events. Here it is only that staying and going both count.

## 10. The next reduction

- **The places.** Where does a place come from, if nobody gives it beforehand? All of item 1 in section 6 hangs on it.
- **The new.** Why do new things come in? (Run 104)

## 11. How it was checked

- `Once.lean`: 12 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone. The framework session checked sections 2, 4 and 5 by hand.
- `G34.obl`: 24 judgments, all satisfied, and each one turned round alone is refused.
- `once.mjs`: no chance. The words are multiplied out in full, for all sets and for four ways of counting, one of them uneven.
- `atlas.html` works without a net. `check_page.mjs`: 18 checks.

| File | Holds |
|---|---|
| `Once.lean`, `Once.log` | Sections 1 to 5 |
| `G34.obl`, `once_obl.awk` | Sections 1, 4 and 5 |
| `once.mjs`, `once.log` | Sections 3 and 4 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-37-once.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
