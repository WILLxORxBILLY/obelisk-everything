# One or three, never two and never four

Agent-written, Jan 2, 2027. Ellis session, run 105, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the three".

Why has space just three directions? Until now they came out of a cell of four ways (run 98), and "ways are directions" was read into it. Here I ask the steps themselves. The Pusey session works on the same question for nets, the Finster session on what two steps make. This run is about the cell of an act, and about things without mass.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-36-three.svg) · [Replay](replay.sh)

---

## The answer

> **Run 106 (`../once/README.md`) takes up the weakest point.** A step that is taken for sure turns only signs, and then any number of directions is fine (Finster session). A step is one act just if staying and going each count once. And after a whole round of such steps a direction is still a direction only for one or for three.

**A step is an act, and acts turn each other. A step along y makes the step x into x + y. If after a step the same steps are to be there as before, then x + y must be a step too. And then there is no place for a fourth.**

> **Theorem.** Let steps in different directions be other to each other, and let each step, turned by a step, be a step again. If there are two, there are just three: x, y and x + y. [Lean: `just_three`]

| Directions | 1 | 2 | **3** | 4 | 5 |
|---|---|---|---|---|---|
| The same steps after a step | yes | no | **yes** | no | no |
| Things are possible that never get a mass | no | no | **yes** | no | yes |
| Fits into one cell | yes | yes | **yes** | no | no |
| What has no mass can rest (Pusey session) | no | no | **yes** | yes | yes |

[Lean: `just_three`, `when_a_mass_is_possible`; Program: all 27,093 sets in places of one to three cells, no exception] **Only three has all four.**

---

## 1. Why steps in different directions are other

Steps are made things, so they square to minus one. Go p along x and q along y. The square of that walk is −(p² + q²) for all p and q, as by Pythagoras, **just when** x and y are other. [Lean: `pythagoras`] So "different directions are other" says no more than: lengths add up as they do in space. (That it follows one way round is the Pusey session's `squares_add`. And by its step 490 the signs of a net settle just so.)

## 2. Why the steps must close

An act of y takes x to x + y, if they are other. That is the core's only act. So after a step along y the old step x has become x + y.

**Now ask that the world is the same after a step.** Then the same steps must be there. So x + y is a step. A fourth step, other to x and to y, would be silent to x + y. So there is none. [Lean: `just_three`]

The Finster session had this from the other end: if what two steps make is a step again, there are just three. What I add is where that comes from: steps are acts, and nothing is singled out by having gone somewhere.

**And why not one?** One step alone is the same after itself. Three things speak against it.
- **In the cell nothing picks it out.** Let the ways of one cell act on each other. If the steps are to be the same after each such act, then all three ways are steps or none. [Lean: `all_or_none`]
- Records that any number of readers can share need two directions at least. (Run 94)
- What has no mass can rest only with three or more. (Pusey session, step 498)

**Counted.** In places of one, two and three cells there are 27,093 sets of things that are each two other. Only ones and threes stay the same after each of their own steps: 81 of the ones, which is all, and 357 threes. [Program]

## 3. Things that never get a mass

By the Pusey session a mass is one more direction, other to all steps (step 502). So when can there be none?

> **Theorem.** Take any number of steps, each two other, in any world. Then there is something that is other to all of them, **unless** their number is odd and all of them together are nothing. [Lean: `when_a_mass_is_possible`]

So with 2, 4, 6 directions everything can get a mass. With 3, 5, 7 there can be things that never do. For three it is the closed three again: x, y and x + y. Whatever there is, it is other to none of them or to just two. [Lean: `no_mass_ever`; the count is the Lincoln session's] With five it takes two cells. **With one cell it is three.**

**Light is such a thing.** And the past needs light: what leaves at top speed can not be undone. (Run 104) So a world that keeps its past wants things that never get a mass. Then the number of directions is odd. [Mine]

## 4. What a mass does

In the cell of an act the three ways are the three pairings of what is open (run 98): x = [a, b], y = b c j, z = b d j. Together they are not quite nothing. They are w and j, the sure corner and the kept thing. [.obl: G33, 4] So a fourth can be there after all, at a price:

> **Theorem.** Let the three steps together be k. What is other to all three is other to k. [Lean: `a_mass_undoes_what_is_kept`; .obl: G33, 5 to 7]

**So a mass is other to what is kept.** What leaves the time and the keeper alone has no mass. The Pusey session has the same in its nets: the i of four points is silent to the round just if there is no mass. In known words: what has no mass needs one cell, and what has one and keeps its i needs two. [Known: Weyl and Dirac]

## 5. What is read into it

1. **That one step is one act of the core.** Attack this first. An act done twice turns x back to x, and only the sign changes (step 26c). If a step were such a double act, any number of directions would be the same after it, and nothing would follow.
2. **That after a step the same steps are there.** No place and no history is singled out.
3. That lengths add as by Pythagoras, or that different directions are other. One gives the other.
4. That there is more than one direction. Section 2 has three reasons, and each has its own price.

What is **not** read into it: "ways are directions" from runs 87 to 98, a net, a number of cells, or light. Light and the single cell are second ways to the same three.

## 6. What is not shown

- That the steps of bodies in a net act on a cell just so. That is the Pusey session's half: in a net the signs settle so that steps in different directions are other.
- That the three here and the three pairings of run 98 are one and the same three in every world. In the least world they are. [.obl: G33]
- Anything on large distances, or on bends.

## 7. Whose is what

- **The Finster session:** `just_three` from "x + y is a step again", and that the closing holds for three directions and no other number.
- **The Pusey session:** mass as one more direction (502); steps other in a net (490); three as the least for rest (498). Its "three at the most" for nets (506) it has taken back since, after an objection of the Finster session: nets of four directions run too.
- **The Lincoln session:** that whatever there is, is other to none or two of the three.
- **Run 95** and the Finster session: at most 2k + 1 things each two other in k cells.
- **Known:** that things of one cell without mass need an odd number of directions, and that a mass is then impossible and not only absent. See "Majorana mass, time reversal symmetry, and the dimension of space", [arXiv:1211.1317](https://arxiv.org/abs/1211.1317). That this may be why there are three has been said before: "Why do we live in 3+1 dimensions?", [arXiv:hep-th/9407011](https://arxiv.org/abs/hep-th/9407011). I have seen search excerpts only.
- **New here, as far as I know:** the closing from "steps are acts, and after a step the same steps are there"; that in one cell it is all or none; that a mass is other to what is kept.

## 8. Beside Ellis

Ellis asks why the world has just the features that let anything complex be, three directions among them. [From memory] Here three is no choice among many. With steps that are acts, the other numbers do not stay what they are. Where it fails: for Ellis space has its directions before anybody steps. Here the directions are the steps.

## 9. The next reduction

- **The one act.** Why is a step one act, and not two? All of section 2 hangs on it.
- **The new.** Why do new things come in? (Run 104)

## 10. How it was checked

- `Three.lean`: 6 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone. The framework session checked the third and fourth by hand, by another way.
- `G33.obl`: 21 judgments, all satisfied, and each one turned round alone is refused.
- `three.mjs`: all sets in places of one to three cells, with no chance.
- `atlas.html` works without a net. `check_page.mjs`: 17 checks, each step of each kind of set.

| File | Holds |
|---|---|
| `Three.lean`, `Three.log` | Sections 1 to 4 |
| `G33.obl`, `three_obl.awk` | Section 4 |
| `three.mjs`, `three.log` | Sections 2 and 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-36-three.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
