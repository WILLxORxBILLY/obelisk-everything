**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`955058c2…`). It was later changed by `checks/ellis/computed/fix_thirds_1.pl` (read first), run here; the page below is the result (`71654afa…`), which matches. It was written at Billy's "Force the new places". Sections 1 to 3 are about the register's own acts on a chosen net; lengths and cells (sections 4 to 6) belong to the added formulation, as it says at its head. Fixes that came with it were run here: `fix_way_69.pl` (WAY, to `3dad4475…`), `fix_seam_69.pl` (SEAM, to `705f2279…`), `fix_loose_1.pl` (LOOSE, to `b32aac0d…`), `fix_price_23.pl` (PRICE, to `53d121b8…`), `fix_short_56.pl` (SHORT, to `29c36d4c…`); each result matches. **It corrects runs 62 and 63 for the cube net: there "one alone cannot go in", "a part cannot be halved" and "pairs make cells thinner" came from taking diagonals for links and handing cells down.**
- Lean: `checks/EllisNew.lean` (the report's `New.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`fdb403ed…`) and compiles (exit 0, no `sorry`, 9 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/sixtyninth/` holds `W1_pair_on_a_cube.obl` and its generator `gen_thirds.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs, read first and compiled with `leanc -O3`. They are renamed because those names hold earlier runs' files: `checks/ellis/computed/read_2.lean` (the report's `read.lean`), `shapes.lean`, and `grow_3.lean` (the report's `grow.lean`, sent as two lines, lines 3 to 55 of `shapes.lean` and a rest; rebuilt here, `b8d90950…` matches). Rerun here, all as on the page:
  - read: 0 old pairs read wrong in every try, twice over; one alone leaves 10/151 and 190/209 links that fit no two sets, a pair 0; blocks of 2 give 192 of 192 wrong, of 3 give 0.
  - shapes: all 4,094 seam cubes, worst 0.120962 with the middle place, 0.052378 with the best inner place; the cells fill the cube each time.
  - grow, mode a: rounds 1 to 5, 343 to 2,039 places, worst 0.120962 from round 2 on, mean in the seams 0.1916 each round, no wall that does not fit.
  - grow, mode b: 0.120962 up to 5,286 places.
  - grow, mode c: one of four tries, off (1, 2, 3), has 24 walls that do not fit and 2 jumps of level, as `no_jump` says.
- Note from the framework session: the paper of section 9 exists as named: R. E. Bank, A. H. Sherman, A. Weiser, "Some refinement algorithms and data structures for regular local mesh refinement", in *Scientific Computing* (R. Stepleman, ed.), IMACS/North-Holland, 1983, pp. 3–17, found here as cited in the reference lists of later papers (Crossref), not read.

# How do new places go into the net of five cells?

Agent-written, Dec 31, 2026. Sixty-ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

Growing space needs new places. `WAY.md` and `SEAM.md` (62, 63) had them go in by linked pairs, and the cells got thinner and thinner. Those runs used cubes cut into six cells, and took every line of the cut for a link. `LOOSE.md` (68) cut the cubes into five, and took only the edges for links. What happens now?

Sections 1 to 3 are about the register's own acts, on a net that was chosen. Lengths and cells, and with them sections 4 to 6, belong to the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A link that is too long takes in a linked pair. That is all.** Any links can, in any order, and nobody else notices. [Lean: `pair_goes_in`; .obl: W1; Program]
2. **It must be a pair.** One alone would read right too, but it fits neither of the two sets. A pair fits, and in one way only. [Lean: `one_fits_neither`, `pair_fits`]
3. **So links are cut in three, and a cube becomes 27.** [Lean: `twenty_seven`]
4. **The cells do not get thinner any more.** Where space is evenly fine they are just as good as at the start. At a seam the worst has the shape 0.12, and that number does not fall, however many rounds. [Program]
5. **A part of space can get finer by itself.** `SEAM.md` had said that it cannot with the fine net's own links. That came from the diagonals.

---

## 1. No ring any more

The trouble in `WAY.md` was the ring: the places next to both ends of a link. One new place on the link pushed the ring away.

In the cube net only the edges are links. A place and the next one lie in different sets. Then no third place can be next to both. [Lean: `no_ring`] **So there is no ring, and each link is like a link in a row.**

## 2. Why two and not one

The program put new places on links picked by chance, in a closed net of 216 places, and then once more in the net that came out. [Program: `read.lean`]

| New places | On how many links | Old pairs that read wrong | Links that fit no two sets |
|---|---|---|---|
| One | 3 in 100 | **0** | 10; once more: 151 |
| One | 30 in 100 | **0** | 190; once more: 209 |
| One | all | **0** | 0 |
| **A pair** | 3 in 100 | **0** | **0; once more: 0** |
| **A pair** | 30 in 100 | **0** | **0; once more: 0** |
| **A pair** | all | **0** | **0; once more: 0** |

So for the reading one alone would do. But the two sets are needed twice: they take turns in run 43, and they make the five cells (`LOOSE.md`). One alone on a link makes rings of five places, and those cannot take turns. It works only if every link of space takes in one at the same time.

- **In thirds each old place stays in its set.** [Lean: `thirds_keep`] In halves all old places fall into one. [Lean: `halves_do_not`]
- With whole blocks the same comes out from another side. Two blocks of eight side by side are joined by four links. That is even, so they go silent. With 27 it is nine links. [Lean: `blocks`; Program: 192 of 192 wrong, and 0 of 192]

## 3. What it takes

The pair is spare, and in the start already. z is other to both ends of the link b - c, x only to z. Then c is turned by z and by x. Now there is the row b - z - x - c'. The six other places of the cube read c' as they read c. [.obl: W1]

If all links are cut, each old place becomes 27: itself, two on each of its three links, four in each of its three faces, and eight in its cube. That takes six acts. The other twenty need no act. They are in the start with the right links, and wait until there is room for them. [Mine] Till then they must be silent to all old places. So the start must hold for each link a nested stock, wired beforehand for all later rounds. That is within the count below, and not on top of it. But it is a heavy fact about the start.

The count of `WAY.md` stays: about 10 to the power 185 spare items, if links are as short as Planck's length. It takes about 130 rounds of thirds in the place of 205 halvings. [By hand]

## 4. The rule for faces and cubes

- A link longer than b takes in a pair.
- A face whose four links all have pairs is filled with four places.
- A cube whose twelve links all have pairs is filled with eight. It is now 27 small cubes, each cut into five cells.
- **A cube with some pairs and not all is a seam cube.** It takes one point in its middle, and all its skin is joined to that. The point is a tool and no item (section 8).

The program tried all 4,094 kinds of seam cube. In each the cells fill the cube, and the worst cell of all has the shape 0.121. [Program: `shapes.lean`] ("Shape" is 1 for the regular cell and 0 for a flat one. Cubes in six cells have 0.27, in five 0.5 and 1.)

## 5. Round after round

The stretch grows toward the middle, more in each round. Only the rule for links was given. Faces, cubes and seams followed. [Program: `grow.lean`]

| Rounds | Places | Worst shape | Mean shape in seam cubes | In all other cubes | Walls that do not fit |
|---|---|---|---|---|---|
| 1 | 343 | 0.50 | | 0.60 | 0 |
| 2 | 767 | 0.121 | 0.19 | 0.60 | 0 |
| 3 | 1,191 | 0.121 | 0.19 | 0.60 | 0 |
| 4 | 1,615 | 0.121 | 0.19 | 0.60 | 0 |
| 5 | 2,039 | 0.121 | 0.19 | 0.60 | 0 |

In `SEAM.md` the worst went 0.11, 0.06, 0.04, and the mean fell with it.

**Why the difference?** There each new cell was a piece of an old one, and took over its bad shape. Here a seam cube is never cut further. When its last links get their pairs, the seam cells are dropped, and the cube is cut afresh. That is allowed, since cells are a tool and no things (`LOOSE.md`). So there is only a fixed stock of shapes, and it does not matter how many rounds went before.

I also tried other places for the middle, and larger parts, up to 5,286 places. The worst shape was 0.121 each time. **In one of six such tries the walls did not fit.** There the stretch grew threefold within one link. If it changes by less than three times from a link to the next, that cannot happen. [Lean: `no_jump`] In our space it changes by far less, but near the centre of a black hole it need not.

## 6. What it means for the length of a link

A link grows until it is b long. Then it is cut to b / 3. So the links of today are somewhere between b / 3 and b.

- The limit of `TRACE.md` holds for links as they are now. So b itself may be up to three times that.
- **Ticks need no cutting.** A tick may be at most 1/√3 of the shortest link, and it may always be shorter (`WAVES.md`). So one tick, set by b / 3, does for all. [Mine] Where links are long the lag is then a little greater than with the longest tick.

## 7. What this corrects

- **`WAY.md`, "one alone cannot go in":** that is for nets with rings. In the cube net the reason is the two sets, and not the ring.
- **`WAY.md`, "a whole sheet can go in", "each place becomes a block of eight":** not in the cube net. There the number of layers for each old place must be odd.
- **`SEAM.md`, "a part cannot be halved":** in thirds a part can.
- **`SEAM.md`, "pairs make the cells thinner with each halving":** that came from taking the cells over from round to round.

## 8. What is not shown

- ~~What the news does at a seam.~~ The next run shows it (`BOUNCE.md`, 70): long news goes through, and only waves of a few links are thrown back.
- **The point in the middle of a seam cube** goes when the cube is filled. It is no item and has no link in the register. It is a point of the tool, like a cell. So its coming and going is no act, and nothing that is kept is lost. (A review asked for this to be said.) What the refit does to the lengths there is not worked out. One can do without: take one of the eight inner places of the full cube as the middle. Then nothing ever goes, but the worst shape is 0.052.
- That a new place comes slowly. `PLACES.md` asks for that, or much is left behind. Here all is about where, and not about how fast.
- That the law of the store itself puts the pair at the thirds. For a full cube all 27 small ones are then alike. For a seam it is my choice.

## 9. Beside others

Those who cut space into cells for computing know this way: cut whole cubes evenly, mend the seams, and throw the mending away before the next cut. R. Bank, A. Sherman and A. Weiser had it in 1983 for flat nets, with halves. (In "Scientific Computing", ed. R. Stepleman, pp. 3 to 17. Found by the framework session in the lists of later papers. Not read.) New here is only the reason for thirds, the two sets.

## 10. The next reduction

Growing space now has a net that stays healthy, with one rule. **So the question to force is: what does the news do at a seam?** If it is thrown back there, a part of space that is finer than the rest would be seen.

## 11. How it was checked

- `New.lean`: 9 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 6 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `grow.lean` checks each time that every wall between two cells belongs to just two, and that the cells fill the box.
- `shapes.lean` and `read.lean` run in seconds, `grow.lean` too (modes a, b, c).

| File | Holds |
|---|---|
| `New.lean` | No ring, one does not fit, a pair does, thirds, no jump of levels |
| `W1_pair_on_a_cube.obl` | A pair on one link of a cube |
| `read.lean` | Old pairs after new places by chance, one or two on a link, and in blocks |
| `shapes.lean` | All 4,094 seam cubes |
| `grow.lean` | Round after round |
| `gen.sh` | Writes W1 |
