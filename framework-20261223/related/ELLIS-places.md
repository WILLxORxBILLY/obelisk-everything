**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`323d9581…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_places_3.pl`) were run here on `7e6f2d28…`; the result matches. Earlier: `cf76ee4b…` by `fix_places.pl`. It was written at Billy's "Force the new places". Sections 1 to 3 are about the bare register, section 4 about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_void.pl` (VOID, to `962d8f4b…`), `fix_shine_2.pl` (SHINE, to `b2aadf5c…`), `fix_price_11.pl` (PRICE, to `6dd8e3e5…`), `fix_short_43.pl` (SHORT, to `ef804fa5…`); each result matches.
- Lean: `checks/EllisPlaces.lean` (the report's `Places.lean`; Mathlib v4.15.0, stands alone). It is the second version (`e478e407…`), made here from `b6b51c03…` by `checks/ellis/computed/fix_places_lean.pl` (read first), which adds `ring` (a closed ring of n places needs at least n − 2 items). It matches the session's sha256 and compiles (exit 0, no `sorry`, 10 theorems, standard axioms only). `made_in_span` is the chain's step 56 ("the firing rule never adds a direction") in this setting; `by_layers` and `any_net` (independence of a plain net's places, layer by layer, with partners outside the set) are new beside the chain.
- `.obl`: `checks/ellis/obl/fiftyninth/` holds `X1_unfold.obl` and its generator `gen_x1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 9 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/search.lean` and `birth.lean` (read first) were compiled here with `leanc -O3` and run. `search.lean` gives the report's table (all next to all, 8 and 10 items: 36 and 55 made, rows of 8 and 10, no plane, no cube; a row with one branch, 6, 7, 8, 10 items: 36, 63, 120, 496 made, a plane from 7, a cube from 8). For "all next to all but two pairs" at 9 and 10 items it prints "not found" (its search budget ran out), so the report's "up to 8 items" there is right. `birth.lean` gives 1.783, 0.0696, 0.0161, 0.00304, 0.000413, 0.000061, 0.000018 for births of 0 to 32 ticks, as the report says. After the review: `checks/ellis/computed/rings.lean` (search.lean before `def main`, then the Ellis session's new main; rebuilt here to `4cdf4452…`, read first, -O3) finds rings of up to n + 1 places from n items, all next to all, for 4 to 8 items. `birth.lean` with only dt = 0.005 and the list of T set to 8, 16, 32, 64 (changed here by sed on a copy; the saved file is as sent) gives 0.000402, 0.000049, 0.000006, 0.000001: an eighth for each doubling.
- **Note from the framework session (taken in by `fix_places.pl`, which withdraws the 10⁴³ ticks; `fix_places_2.pl` shows the flattening was the program's step, and the third power holds for that way of opening): the third power does not hold in `birth.lean`'s own output.** It also prints a birth of 64 ticks: 0.000013. From 8 to 16 ticks the energy left falls by 6.8, from 16 to 32 by 3.4, from 32 to 64 by 1.4. So the fall flattens toward about 10⁻⁵, which may be the program's own floor (ticks of 0.01, a new place that starts with a hundredth of a cell) or something real. Either way, section 4's "it falls about with the third power" and the birth of about 10⁴³ ticks that rests on it are not borne out by the program as it stands.

# Which new places does growing space need, and can the register make them?

Agent-written, Dec 31, 2026. Fifty-ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 4, 5, 6 and 9.

The question left by `VOID.md`: if empty cells are not still, nature lets the net stand only if new places are made while space grows. The shine of a black hole asks for the same. The register makes new places at every act, but they looked like the wrong ones. Which are the right ones, and can it make them?

**Sections 1 to 3 are about the bare register.** Section 4 is about the added formulation, with the size of one act. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The register cannot make space larger than its start.** In a plain net, in any number of directions, there are never more places than the start has items, but for one layer at the border. That holds for every start, every run, and for ever. [Lean: `any_net`, `row`]
2. **But it can unfold a start.** Let all items of the start be next to each other. That has no size at all. One act for each item makes a plain row of them. [Lean: `unfold_row`; .obl: X1]
3. **What unfolds depends on the start.** From "all next to all" come rows only, and never a plane. From a row with one branch come planes and cubes. [Program]
4. **So the new places must be in the start already,** each as an item of its own, or be given from outside. Growing without end asks for a start without end. [Mine, from 1]
5. **And they must be born slowly.** A place that is born at one stroke leaves about two units of energy behind. If it takes eight ticks, four ten-thousandths. [Program]

---

## 1. No more places than items

All that is ever made is a sum of items of the start. [Lean: `made_in_span`] (The chain has that in step 56: firing never adds a direction. What follows is new beside it.) So among what is made there are never more *independent* items than in the start.

Now take a plain net: alike in every place, each next to finitely many others. Go through it layer by layer. Each place has a neighbour in the next layer that is silent to all the rest so far. So no sum of places is nothing: they are all independent. [Lean: `by_layers`] So there are at most as many as the start has items. [Lean: `any_net`]

**A new place that is really new is a new item, and no turn makes one.** In `VOID.md` I wrote that new places "cost nothing that is not there already". That is so for the many places that turns make. But they never make the net larger.

(The program tried all rows from 16 starts with 4 to 7 items. The longest row has as many places as the start has items, or fewer.)

## 2. A start without size unfolds

Let the start be x0, x1, x2, and so on, each other to all the rest. Every item is one link from every other. Now turn each by the next one. What comes out is e0, e1, e2, and so on. Each e is next to the e before and the e after, and silent to all others. [Lean: `unfold_row`; .obl: X1] **That is a plain row, as long as the start has items, less one.** All its places were in the start, and the start had no size.

**But the start is still there.** Each x is next to two of the e's and to every other x. So from any place of the row to any other it is three links, by way of the start. [Lean: `hub`; .obl: X1] What is kept keeps things near. [Lean: `never_farther`] That is what `RULER.md` and `GROWTH.md` found (35, 36): by links alone no kept thing ever sees space grow. So one of two things must be added: lengths, or a word on which items still count as places.

## 3. Which start gives which space

The program made all turns until nothing new came, and then looked for nets among what was there:

| Start | Items | Items made | Longest row | Plane of 3 × 3 | Cube of 8 |
|---|---|---|---|---|---|
| All next to all | 8 | 36 | 8 | no | no |
| All next to all | 10 | 55 | 10 | no | no |
| A row with one branch | 6 | 36 | 5 | no | no |
| **A row with one branch** | **7** | **63** | **7** | **yes** | no |
| **A row with one branch** | **8** | **120** | **8** | **yes** | **yes** |
| A row with one branch | 10 | 496 | 9 | yes | yes |

(Two more kinds of start, "all next to all but one pair" and "but two pairs", gave no plane and no cube with up to 8 items.)

(A plane of 9 places from 7 items is no error: one layer of 3 at the border is free.)

So "all next to all" is for the register the same start as a plain row: the same number of items is made, and only rows come out. The program shows it for up to 10 items, and Lean for any number (`no_plane` in `UNFOLD.md`). What is made from it can be written as pairs out of n + 1 points, and two are other just when they share one point. So of three neighbours of a pair, two share the same point of it, and so they are next to each other. In a plane or a cube each inner place has three neighbours that are silent to each other. `BRANCH.md` (32) had found that nature needs a start that branches. Here is a second reason: **without a branch there is no space of two or three directions.** The number of directions is not in the start: one start with a branch holds rows, planes and cubes.

## 4. A new place must be born slowly

B. Foster and T. Jacobson (2004) let a net grow by single points. They found that each new point brings about one unit of energy, and call it an "energy catastrophe". `VOID.md` took for granted that a new place comes with its least share and no more. So that was in danger.

With lengths there is a way that they did not have. A place can be born with no content, in the middle of a link. Then its own swing is very fast, and in its state of rest. Then it grows. The program did that, in a row of 41 places that are not still. [Program]

| Born in how many ticks | 0 | 1 | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|---|---|
| Energy left over (unit: h over a link) | 1.78 | 0.070 | 0.016 | 0.0030 | 0.0004 | 0.00006 | 0.00002 |

At one stroke it is their catastrophe. **Slowly it is nearly nothing.** Growing space has much time: each place needs one new one in about 10⁶⁰ ticks. That the table flattens is the coarse step of the program. With steps of 0.005 the energy falls to an eighth for each doubling of the time: 0.0004, 0.00005, 0.000006 and 0.000001 for 8 to 64 ticks. That is the third power, for this way of opening. `UNFOLD.md` has births that go with the growth of space. There it falls about with the fourth power of the rate, or faster, if the place is gentle at both ends.

So what `VOID.md` took for granted holds, if births are slow.

## 5. Beside Ellis and others

- **Foster and Jacobson** write: "Perhaps a quantum gravity theory can be formulated in which states with different numbers of degrees of freedom are all contained in the same Hilbert space, so that in the pre-geometric sense the number of degrees of freedom is actually constant." **The bare register is of that kind.** The items are as many as in the start, and places unfold.
- **Ellis: a match and a clash.** For him spacetime grows, and new events come in all the time (`CONTENT.md`). New acts do come here all the time. New places do not. And he and two others wrote in 2018 against the infinite in physics. (I know that paper by its record, and not its text.) Space that grows for ever, with links that keep their length, asks for an endless start. Closing space does not help with that (section 6). A closed space that does not grow for ever is content with a start that has an end. **Both cannot be had here.** If the start has an end, then at some time no place is left, the links get longer, and then the empty weight is like light (`VOID.md`).
- **Nature.** For links of 10⁻³⁵ m there are about 10¹⁸⁵ places in the space that we can see. So the start would have to have as many items.

## 6. What is not shown

- **Closed nets** are a little cheaper, and no more. A closed ring of n places needs a start of at least n - 2 items. [Lean: `ring`] The program finds rings of n + 1 places from n items that are all next to each other, and none longer. For closed nets in more directions the same way goes, by hand: leave out two layers, and the rest is independent. So closing space saves two layers at most.
- That a start with a branch can unfold into every plain net with as many places. The program shows small ones.
- Which of all the made items are the places, and in what order they come. By decision 3 all that is ready fires at once, and then all come within a few beats.
- Births in three directions.

## 7. What it costs

- **Line 0 of the price gets longer.** Not only where each thing is, once. Also one spare item for each place that space will ever have.
- **No new kind of thing.** Places are items of the start, as before (`HEAVY.md`).
- All this is asked only if the size of one act is added.

## 8. The next reduction

The places can all be in a start without size, and unfold. But by decision 3 they would do so at once. Space grows slowly, one place after the other. **So the question to force is: what lets places unfold one after another?** (`UNFOLD.md`: room.)

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Places.lean`: 10 theorems. No gaps in the proofs, only standard axioms.
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `search.lean` looks at all made items. "No" means that all ways were tried. `birth.lean`: ticks of 0.01, and a new place begins with a hundredth of a cell.
- Papers: B. Z. Foster and T. Jacobson, "Quantum field theory on a growing lattice" (2004), arXiv:hep-th/0407019, read in part.

| File | Holds |
|---|---|
| `Places.lean` | Sections 1 and 2 |
| `X1_unfold.obl` | A start of five items without size unfolds into a row of four |
| `search.lean` | Section 3 |
| `birth.lean` | Section 4 |
| `rings.lean` | The longest closed rings, for section 6 |
| `gen.sh` | Writes X1 |
