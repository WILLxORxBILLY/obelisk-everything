**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`3dad4475…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_way_69.pl`) were run here on `147a2103…`; the result matches. It was written at Billy's "Force the way in", in answer to the Ellis session's question "Shall I force that?" (as that session reports). Sections 1, 2, 4 and 5 are about the register's own acts on a chosen net; section 3 belongs to the added formulation, as it says at its head. Fixes that came with it were run here: `fix_short_46.pl` (SHORT, to `d7c68d80…`), `fix_price_15.pl` (PRICE, to `0a0c78dc…`); each result matches.
- Lean: `checks/EllisWay.lean` (the report's `Way.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`03d88a34…`) and compiles (exit 0, no `sorry`, 10 theorems, standard axioms only). `one_alone` takes the premise `only` (in L, the near part with s, only 0 and s are silent to all far places) as given; `near.lean` checks it for one net, as below.
- `.obl`: `checks/ellis/obl/sixtysecond/` holds `R1_pair_goes_in.obl`, `R2_one_alone.obl`, `R3_halved.obl` and their generator `gen_way.sh` (the report's `gen.sh`), which (read first, text only) writes them byte for byte. `obelisk-lang run` decides all 10, 3 and 4 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). They ran on the stand-in core.
- Programs: the report's `near.lean`, `grow.lean` and `blocks.lean` are saved as `checks/ellis/computed/near_2.lean`, `grow_2.lean` and `blocks_2.lean`, because those names were taken by earlier runs. Read first, compiled here with `leanc -O3`, they give the report's numbers: 0 of 255, 0 of 63, 0 of 255 sums of near places hidden from far places (rings of 6, 4, 6); the table of section 3 (7,501 / 7,500 / 7,500 / 7,500 places; worst shape 0.0008, 0.074, 0.010, 0.25; mean 0.094, 0.32, 0.13, 0.25; 10 of 10, 5 of 10, 2,016 of 2,016, 1,835 of 2,016); the table of section 4 (80, 512, 1,728, 245 places, each 4,032 of 4,032, marks odd 64 of 64, each block made one place after the other).
- Note from the framework session (its first point, and three more on sections 3 to 5, taken in by `fix_way.pl`): `near.lean` checks the sums of near places only. That is enough for `only` when s itself is silent to all far places, since a sum with s is then silent just when its near part is. In section 4, "each time space has doubled in size" means doubled in each length, so eight times the room.

# How does a new place go in where there are three directions?

Agent-written, Dec 31, 2026. Sixty-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Made clearer the same day, after a review: the answer and sections 1, 3, 4 and 5. Corrected after the sixty-third run (`SEAM.md`): sections 3, 4, 5 and 7. **Sections 1 to 4 are for nets in which the diagonals are links too.** In the cube net, where only the edges are links, there is no ring: any link can take in a pair, cubes are cut in thirds, and the cells do not get thinner (`THIRDS.md`, 69).

The question left by `CHOICE.md`: in a row a new place goes in by one act. In space a link is shared by a ring of cells, and all of them must make way. How does that go?

Sections 1, 2, 4 and 5 are about the register's own acts, on a net that was chosen. Lengths, and with them section 3, belong to the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **One alone cannot go in.** The end that it pushes away lets go of the whole ring. [Lean: `one_alone`; .obl: R2]
2. **A linked pair can, by two acts,** whatever the ring is. So it works in any number of directions. [Lean: `pair_goes_in`, `no_change`; .obl: R1] But if a pair cuts its link into three equal parts, and only pairs go in, the cells get thinner and thinner. [Program]
3. **A whole sheet can too, by one act for each place.** And so can all of space at once: each place becomes a block of eight, by seven acts, and every link is halved. Then the cells keep their shape. [Program; .obl: R3; the counts are Lean]
4. **An old place is a region of new ones,** and regions read just as places do. [Lean: `regions`] So growing space gets no new kind of thing. The same things are seen finer.

---

## 1. One alone

Let b and c be linked, and let r be any place of the ring round that link: next to both. Let the spare item s be next to b, c and the ring. Turn c by s. Then c lets go of b, as it should. But it lets go of r as well. [Lean: `ring_lost`; .obl: R2]

Could it be done in another way? Say that only the two ends, the ring and s take part, and that all far places read what they read before. **Then no way is left.** If the link b - c is to go, and those to the ring are to stay, the new place is not next to the ring. [Lean: `one_alone`]

That proof asks that far places see every sum of near places. The program looked at the plain net of cubes cut into cells, at all three kinds of links. None of the 255, 63 and 255 sums is hidden from far places. [Program: `near.lean`] The spare item s is itself silent to all far places. So a sum with s in it is hidden only if its near part is, and that leaves s alone. That is what the proof asks.

It also asks that the ring, and not only c, reads far places as before. That is a strong demand, and section 4 breaks it.

## 2. A linked pair

Let x and z be a spare linked pair, both next to the whole ring. Let z also be next to b and c, and x not. Two acts:

- x turned by z. That makes y, which is next to b and c only.
- c turned by y. That is the new c'.

Now the link b - c is gone, and there is the row b - z - x - c'. [Lean: `pair_goes_in`] The ring sees both x and z, and far places see neither. So all of them read c' just as they read c. [Lean: `no_change`] The language checks all ten places against each other. [.obl: R1]

It does not matter how many are in the ring, or how they are linked. In a row the ring is empty, and there one alone is enough. In a plane it has two places, and in space four, five, six or more. **From two directions on, one alone fails and a pair works.**

## 3. Pairs alone make thin cells

The program let space grow by pairs: always the longest link is cut in three. It began with the least closed space, five places all next to all. For comparison it did the same with one place in the middle of each link, which the register cannot do. "Shape" is 1 for the regular cell and 0 for a flat one. [Program: `grow.lean`]

| Start | New places | Places in the end | Worst shape | Mean shape | Old places that still read right, in pairs |
|---|---|---|---|---|---|
| Five places | by pairs | 7,501 | 0.0008 | 0.09 | **10 of 10** |
| Five places | one alone | 7,500 | 0.07 | 0.32 | 5 of 10 |
| Box of 64 | by pairs | 7,500 | 0.010 | 0.13 | **2,016 of 2,016** |
| Box of 64 | one alone | 7,500 | 0.25 | 0.25 | 1,835 of 2,016 |

- **Two claims, to be kept apart.** That the register asks for pairs comes from sections 1 and 2, and has no lengths in it. That pairs make thin cells comes from the thirds, and those are my choice. The register gives only the row b - z - x - c', and not how long its links are.
- The last column shows section 1 at work: with one alone the old net is no longer there among the new things in the same way.
- Here the new cells were taken as flat pieces of the old. By the law of the store the lengths would then move. `SEAM.md` (63) lets the places move, by a rule of its own. Then the worst cell is ten times better, but it still gets slowly thinner with each halving.

## 4. Many together

What one alone cannot do, many can do together. That is no clash with section 1. Here too each place goes in by itself. But all old places act, the far ones too, so the premise of section 1 does not hold.

Let each old place become a block of new ones, and let the new net be the same plain net, only finer. For which blocks do the blocks read as the old places did?

Count the links from block to block, axis by axis. Side by side, with m places along the axis, there are 2m - 1 ways. One after the other there is just one way. [Lean: `axis_same`, `axis_next`] All these are odd, and so is their product. [Lean: `blocks_odd`] **So blocks of every size read right.** The program checked all pairs: [Program: `blocks.lean`]

| What happens | 64 places become | Old pairs that read right |
|---|---|---|
| One new sheet | 80 | 4,032 of 4,032 |
| Every link halved | 512 | 4,032 of 4,032 |
| Every link cut in three | 1,728 | 4,032 of 4,032 |
| Several sheets, uneven | 245 | 4,032 of 4,032 |

- **A sheet** is a layer all through space. Each old place in it becomes two. That is one act for each.
- **Every link halved:** each old place becomes a block of eight. That is seven acts for each: one new place after the other, and each is other to what was made before it. [Program; .obl: R3] The cells are the same as before, only half as long.

**So the way that keeps the cells just as they are is: all links are halved together.** (Pairs need less, and they work where space is not alike, `SEAM.md`.) If space is alike everywhere, all links get too long at about the same time, by the rule of room (`UNFOLD.md`). Each time space has doubled in size, each place becomes eight. That is just the count that `UNFOLD.md` found. [Mine]

## 5. Nothing new, only finer

An old place is the sum of the new places in its region. In section 2: c = c' + x + z. [Lean: `pair_goes_in`] In section 4 it is the block. In every case each new place belongs to just one old place, and two old places are next to each other just when an odd number of links goes from the one region to the other. [Lean: `regions`]

**So the coarse net is still there in the fine one.** That puts three runs together:

- **59:** there are never more places than the start has items. So the finest net must be in the start already.
- **61:** which things are places is a choice, and the lengths make it.
- **62:** when space grows, the lengths go over from a coarse choice to a finer one. The register makes both, and all between.

What it costs is as before: a spare item in the start for each place that space will ever have, with the right links. **That is a large number.** Each halving takes seven spare items for each place. After k halvings the start needs 8 to the power k items for each first place. If the links now are as short as the least length that is spoken of (Planck's), the space that we see has about 10 to the power 185 places, and the start needs as many items, whatever happened between. From one place that would be about 205 halvings. [By hand]

## 6. Beside Ellis and others

- **Ellis and T. Buchert, "The universe seen at different scales" (2005),** ask how "models on two or more different scales relate to each other". They warn that to smooth first and then use Einstein's law is not the same as to use the law first and then smooth. Here there are two answers. What is *compared* goes over from scale to scale without loss: regions read as places do. For the *lengths* their warning stands. That the law of the store comes out the same on the coarse net is not shown here.
- **Those who cut space into cells for computing** know the question of thin cells well. M.-C. Rivara (1984) cuts the longest link in two, D. Arnold and others (2000) do that in space so that the shapes stay good. A. Plaza and others (2010) cut it in three, for triangles. New here is only that the register does not allow the one place in the middle. [By their records and from memory]

## 7. What is not shown

- That one alone cannot go in if things farther away take part. In a sheet they do, and then it can.
- How a part whose links are halved joins a part whose links are not. That is `SEAM.md` (63): by pairs, or by sheets that close.
- How much energy a pair, a sheet, or a halving leaves behind. `UNFOLD.md` has it for one place in a row.
- If the lengths, left to the law, would mend the thin cells of section 3.

## 8. The next reduction

Space is not alike everywhere: near a heavy body links grow otherwise than far away. So some parts must halve their links sooner than others. **So the question to force is: how do a fine part and a coarse part of space join?**

## 9. How it was checked

- `Way.lean`: 10 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- Three `.obl` files, 17 judgments (10, 3 and 4), all satisfied. Planted false copies were rejected. They ran on the stand-in core.
- `near.lean`, `grow.lean` and `blocks.lean` run in seconds. `grow.lean` stops at 7,500 places.
- Papers: G. F. R. Ellis and T. Buchert, Phys. Lett. A 347, 38 (2005), arXiv:gr-qc/0506106, read in part. M.-C. Rivara, Int. J. Numer. Methods Eng. 20, 745 (1984); D. N. Arnold, A. Mukherjee and L. Pouly, SIAM J. Sci. Comput. 22, 431 (2000); A. Plaza, S. Falcón and J. P. Suárez, Appl. Math. Comput. 216, 862 (2010): by their records and from memory.

| File | Holds |
|---|---|
| `Way.lean` | One alone, the pair, regions, the odd counts |
| `R1_pair_goes_in.obl` | A pair goes in, with a ring of four and two far places |
| `R2_one_alone.obl` | One alone lets go of the ring |
| `R3_halved.obl` | Three old places as blocks of eight |
| `near.lean` | Far places see every sum of near ones |
| `grow.lean` | The table of section 3 |
| `blocks.lean` | The table of section 4 |
| `gen.sh` | Writes R1, R2 and R3 |
