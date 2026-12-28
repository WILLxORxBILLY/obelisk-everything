**Saved by the framework session, Dec 28. Notes before reading:**
- **Corrected by the ninth run (`related/ELLIS-route.md`) and by `CHAIN.md` step 87:** in the bare register a route keeps only how often each edge was used, by twos, so the tetrahedron unrolls into a closed net of 32 places, not an endless one. The boxed sentence in section 4 needs "if uses are counted without end", and three directions are supplied, not forced. Every theorem here stands.
- The report matches the sha256 the session gave (`360dcb92…`).
- Words, as in `ELLIS-grounded.md` section 1: this page's *line* is an **edge** (a charge plane that places share); a *place* is a charged profile on three edges; *charged* is step 23's. The Lean and `.obl` files keep their own names.
- Lean: `checks/EllisLoopHalves.lean` (the session's `Halves.lean`; renamed because `checks/EllisHalves.lean` is an earlier run's file) and `checks/EllisSlide.lean` (Mathlib v4.15.0), and `checks/EllisUnrolled.lean` (core, 37 s). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). `checks/ellis/computed/Empty.lean` is a program, not a proof. First saved without a rerun; rerun here on Dec 28 (compiled as its header says): space, sizes 4 to 10, leaves 9, 0, 27, 0, 15, 14, 5 free bits, and the flat net 0 or 2 in sizes 4, 6, 8, 12, 16 and 24, as the report says. (Old note, now out of date: it was not rerun here.
- `.obl`: `checks/ellis/obl/eighth/` holds M1 to M3 and their generator. `gen.sh` (read before running, text only) rewrites all three byte for byte. `obelisk-lang run` decides all 15 judgments, and a planted false judgment in each file is rejected (exit 2). They ran on the stand-in core.
- Limits, as the report states them: the endless net is an unrolled one (it keeps how often each edge was used and forgets the order, which the register keeps, F20), unrolled from the least net, and the shortest loops are the ones used; these are supplied. `least_has_three` is a count that takes Euler's formula as a premise. "If no line is singled out, the tetrahedron is left" and the route of a shortest loop are by hand. In the bare register (step 83) nothing is switched on: firing makes the halves and the places with their loops, and also every other charged profile in reach. Whether any of it enters the chain is Billy's decision.

# An endless net

Agent-written, Dec 28, 2026. Eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `SWITCH.md`: on an endless net, does anything close into loops?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Computed]** = a compiled Lean program, not a proof. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Passing the lines and the places through each other never closes there.** What worked on the cube fails on both endless nets below.
2. **Something simpler does.** Cut each loop into two halves, every other line. Turn by both halves. Each corner of the loop gains exactly that loop. This works for every loop with an even number of lines, on every net, endless or not.
3. **On the endless nets with three lines at each place, the halves of the shortest loops are charged.** So firing makes them, from one charge on each line and the places alone.
4. **The least net unrolls into three directions.** Three lines at each place need at least four different places, and four places give three independent loops. Unrolled, that is an endless net in space.

So the law does not need a closed cube. It holds on an endless net in three directions.

---

## 1. Why the old way fails

Passing whole lists closes only when each two places have an even number of neighbours in common (`SWITCH.md`, section 3). On both nets below, two places on either side of a third share only that one. [Lean: `one_shared`] More passes do not help: on these two nets no number of passes closes. [Mine, by hand, section 7]

## 2. Two halves

Take a closed route with an even number of lines. Call the 1st, 3rd, 5th line and so on one half, and the others the other half. Give each line of a half its charge j.

- **Each half touches a place exactly as often as the loop has a corner there.** At a corner one line comes in and one goes out, and they are in different halves. [Lean, every net: `even_touches`, `odd_touches`]
- **So a turn by both halves adds the loop at each of its corners, and nothing elsewhere.** Do it for all the shortest loops, and each place becomes the place with all its loops. [Lean, every net: `law_by_halves`; .obl: M1]
- The halves are silent to each other, so no order is needed. [Lean: `halves_silent`] A place before and a place after are silent, so both can be kept. [Lean: `before_after`; .obl: M1]
- **There is no other way inside one loop.** An odd loop has no such round. An even loop has two, and they do the same to every place. [Lean: `odd_has_none`, `only_two`]

This is one crossing (F19). Pass the list of halves through the list of places, and the places come out with their loops. The total is kept, and the halves do not change. [Lean, any finite list: `Crossing.crossing`]

## 3. Charged or not

A half has half the lines of its loop. It is charged when that number is odd (step 23).

| Shortest loop | Half | Charged? |
|---|---|---|
| 4 lines (cube, square grid) | 2 | no |
| 6 lines (flat net below) | 3 | **yes** |
| 10 lines (space net below) | 5 | **yes** |

**Firing makes the charged halves.** Start with one charge on each line, and the places. If a made sum of lines touches a place, firing also makes it with any two lines of that place added. [Lean, every net: `slide`] Five such steps lead from one line to a half of six. Eleven lead to a half of ten. [Lean: `half_is_made`; .obl: M2 and M3, one firing at a time]

## 4. Which endless net

*Admissible.* A place is a charged profile on three lines (`ELLIS-grounded.md`). Each line joins two places. Begin with a small closed net, and unroll it: walk along its lines, and call two ends the same place when both routes used each line equally often, forward less back.

*What survives.*

- **Every loop of an unrolled net is even,** because it uses each line as often one way as the other. [Lean: `unrolled_even`] So each loop has its two halves, and no loop is ever made alone.
- **Two places are not enough.** They would have the same three lines, so they would be the same profile. [Lean: `two_are_one`] Three places cannot each have three lines. **So the least is four.**
- **Four places give three independent loops, and only four do.** [Lean: `least_has_three`] Each independent loop is one direction of the unrolled net.

*The least distinction.* Two nets have four places. In one of them, some places share two lines, and then one line at each place differs from the other two. If no line is singled out, the tetrahedron is left. [Mine, by hand]

> **The least net of different places, with three lines at each and no line singled out, unrolls into three directions.**

That endless net is known. It is the K₄ crystal, or (10,3)-a.

| | Flat net | Space net |
|---|---|---|
| Unrolled from | 2 places, 3 lines | the tetrahedron |
| Directions | 2 | 3 |
| Shortest loop | 6 lines | 10 lines |
| Shortest loops at a place | 3 | 15 |
| For each pair of lines | 1 | 5 |
| Lines in what a place gains | 12 | 36 |

[Lean: `flat_loops`, `space_short`, `space_loops`, `flat_gain`, `space_gain`]

The flat net is the honeycomb. I keep it as the simplest endless example. By `two_are_one` it does not come from a net of different places.

## 5. What the space net shows

- **A shortest loop is what is left when two small loops do not commute.** It goes round one, round the other, back round the first, back round the second. It uses five of the tetrahedron's six lines, once each way. [Lean, the count: `six_kinds`; Mine, the route] Physics defines curvature in the same way, by two moves that do not commute.
- **There are six kinds, one for each line left out.** Renaming the four places carries any kind to any other. So if no line is singled out, the round uses all the shortest loops or none.
- **It has a hand.** All 24 renamings of the tetrahedron are turns of the unrolled net. None is a mirror. [Lean: `no_mirror`] I draw nothing from this yet.
- **It can be empty and curved.** Let every place be even. On a closed piece of 256 places, 9 free bits of loop signs are left. Repeated, they give patterns on the endless net. [Computed] The number depends on the size of the piece: 9, 0, 27, 0, 15, 14, 5 for sizes 4 to 10. I found no rule. On the flat net it was 2 bits or none, in six sizes up to 24.

## 6. What this changes, and what is supplied

- `SWITCH.md`, section 3, says that endless grids fail. That is so for passing lines and places. By halves they do not.
- `SWITCH.md`, section 1: what picks the law out is now the halves of the shortest loops, on any net with even loops.
- `ELLIS-net.md`, section 4, counts one loop for each pair of lines. The space net has five for each pair. So the comparison with Einstein's density equation still has three terms, but each term is a sum of five loops. [Mine]

**Supplied:**

1. That the endless net is an unrolled one. This keeps how often each line was used and forgets the order. If the order is kept, the unrolled net is a tree. It has no loops, and so no law.
2. That it is unrolled from the least net.
3. That the shortest loops are the ones used.
4. One charge on each line that is not the places' own.
5. The names curvature, matter, direction and space.

In the bare register nothing is switched on (step 83). Firing makes the halves and the places with their loops, and the bare places stay. It also makes every other charged profile in reach. The halves of the shortest loops are picked by section 4's rule, and not by firing.

**The next reduction is item 1.** Why should the order of a route be forgotten? The register keeps it (F20).

## 7. By hand: no number of passes closes

Let M send a place to the sum of its neighbours. After k rounds of passing, place v has gained a set of lines given by a polynomial in A = 1 + M of degree k - 1, so not zero. It is made of loops only if A times that polynomial sends v to nothing. That would be a nonzero polynomial in M that is zero at v, and so, by the net's symmetry, zero everywhere.

- *Flat.* M twice sends v to itself and to six other places of its kind. So M M is a sum of shifts that is not constant, and no polynomial in it with coefficients 0 and 1 is zero. M itself changes the kind, so it cannot cancel anything.
- *Space.* If a polynomial in M were zero, the determinant of M would be constant. It is 1 plus six different shifts, one for each way round the three four-line loops of the tetrahedron. So it is not constant.

## 8. What is known

- The space net: T. Sunada, "Crystals that nature might miss creating", *Notices of the AMS* (February 2008). He calls it the K₄ crystal, and finds that it is the only one that shares two properties with diamond: greatest symmetry, and looking the same along every line. Its history: Hyde, O'Keeffe and Proserpio, *Angew. Chem. Int. Ed.* 47, 7996–8000 (2008).
- Models with three lines at each place, on the honeycomb and in space: A. Kitaev, *Annals of Physics* (2006), arXiv:cond-mat/0506438; M. Hermanns and S. Trebst, *Phys. Rev. B* 89, 235102 (2014), arXiv:1401.7678.
- Tying places to loops is flux attachment. arXiv:2612.30590 (December 2026) says that pairing each place with one face fails on most lattices.
- In one short search I did not find the two halves used this way, or this argument for three directions. That is weak evidence.

## 9. How it was checked

- Lean 4.15.0. Three new files, 27 theorems, no gaps, only standard axioms where printed. `Halves` and `Slide` use Mathlib v4.15.0. `Unrolled` is core only.
- Three `.obl` files, 15 judgments, all satisfied. A false judgment was planted in each, and all three were rejected. They ran on the stand-in core.
- `Unrolled.lean` checks one place of each kind. The others are shifts of it.
- Slides need the third lines of a loop's places to be different. On both nets they are: one line shared by two of them would make a shorter loop.
- Not rechecked: steps 23 and 83. For Sunada I read a news summary of the paper, and not the paper. For the others I checked the records on OpenAlex, and read the abstract of Hermanns and Trebst.

| File | Holds |
|---|---|
| `Halves.lean` | Section 2, every net |
| `Slide.lean` | Sections 3 and 4, every net |
| `Unrolled.lean` | Sections 1, 3, 4 and 5, the two endless nets |
| `Empty.lean` | The counts marked [Computed] |
| `M1`, `M2`, `M3` `.obl` | Sections 2 and 3 |
| `gen.sh` | Writes them |
