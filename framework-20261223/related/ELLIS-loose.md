**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`dc613ec3…`). It was later changed by `checks/ellis/computed/fix_loose_1.pl` (read first), run here; the page below is the result (`b32aac0d…`), which matches. It was written at Billy's "idk, figure it out", in answer to the Ellis session's question "Shall I force what holds the loose length, starting from that lead?" (the lead being the framework session's: silent pairs are no links). The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_waves_5.pl` (WAVES, to `10f50383…`), `fix_box_2.pl` (BOX, to `0c73fae7…`), `fix_trace_7.pl` (TRACE, to `e8eb71f1…`), `fix_price_22.pl` (PRICE, to `1b0eb7ab…`; 13 lengths a place), `fix_short_55.pl` (SHORT, to `59daf786…`); each result matches. **It corrects runs 66 and 67: their loose length and small-lean results came from cutting a cube into six cells, not from the law.**
- Lean: `checks/EllisLoose.lean` (the report's `Loose.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`54506d5e…`) and compiles (exit 0, no `sorry`, 5 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/sixtyeighth/` holds `V1_five_cells.obl` and its generator `gen_loose.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 8 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/free_2.lean` (the report's `free.lean`, renamed because `computed/free.lean` holds run 66's) and `news.lean` (sent as parts of `free.lean` with new lines; rebuilt here, `1eba9e25…` matches after the usual transport change of angle brackets), read first and compiled with `leanc -O3`. Rerun here: plain net 15 lengths, 5 free off the rule (4 moves), 11 against 10 for a change the same everywhere; five cells 13 lengths a place, 8 free (8 moves), 14 at right angles and leaning alike; sixteen cells 11 a place, 10 free (one loose a box); news with five cells: 8 waves in 25 of 25 up to tick² −0.3332; lags as for six cells at right angles; 12 small leans change a lag by at most 0.000041 against 0.062 for six cells; the lean table of section 4; leans (s, −s, 0) give 0.0105 at s = 0.02 and 0.0104 at 0.0002 (no jump); a leaning tick leaves the order a trace of about 10⁻⁴ in the pace.
- Note from the framework session: (a) "what lies in one box only is loose" has a short reason in the count. A link inside one box has its whole stiffness from that box's cells, and at right angles each such cell meets it only through the lengths of that box, so its row can vanish while the shared links stay held. A proof would show the row is exactly zero by the box's reflection. (b) The even and odd sets are fixed by the comparison itself, as V1 shows (silent within, other across), so they are not a new choice; that they are the sets of run 43's turns is a fitting reading.

# What holds the loose length?

Agent-written, Dec 31, 2026. Sixty-eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

`WAVES.md` (66) and `BOX.md` (67) left a fault. In each straight box one length is held by nothing: the longest link, from corner to corner through all four directions. And if a box leans a little, that length can change the lag of the news by a jump.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Nothing holds it, and nothing has to. It was never needed.** It came from my way of cutting a cube into six cells. A cube can be cut into five, and then there is no such link.
2. **With five cells nothing is loose.** What costs nothing is just to move the places. [Program, without rounding]
3. **The news is the same, exactly.** Same rule, two shapes, and all waves run at the tick of run 43. [Program] So the limits and forecasts stay.
4. **The jump is gone.** [Program]
5. **The question "which cut?" is gone too,** but for one small rest (section 5).
6. So two things that I had laid at the door of the law came from my cut: the loose length, and most of what `WAVES.md` said of boxes that lean a little.

---

## 1. Why there was a jump

A loose length is held only by the lean of the box. It is tied to the other lengths by the lean, too. When it has settled, the others feel the square of the tie over the hold. If the leans do not add up to nothing, that goes to nothing with the lean. [Lean: `no_jump`] If they do, the hold is weaker by one order. Then what is felt is the same however small the lean is. [Lean: `jump`] (The framework session gave this reason. The program had shown the pattern.)

So no lean cures it. Either something new holds the length, or it must go. In lines 0 to 4 of `PRICE.md` nothing holds it.

## 2. A link without a reason

The grounding rule asks each link for its reason. The link along an edge has one: its two places are other. A link across a face is needed, or a square could lean and nobody would know. **The link through a whole cube lies in one box only.** It serves the cut and nothing else.

- **A cube that is cut without a link inside has five cells. Each link inside costs one cell more.** [Lean: `five_cells`, from Euler's count] So the usual six cells are five and one that is not needed.
- **The five can be read from the comparison.** The eight places of a cube fall into two sets of four. In each set all are silent to each other. Take the one set: that is the middle cell. Each place of the other set is other to three of these four, and with them it makes a corner cell. It is silent to the fourth, the one across the whole cube. [.obl: V1]
- **It fits from cube to cube.** Over each face just one of the two diagonals joins places of the first set. So two cubes that share a face cut it alike. [Lean: `one_diagonal`]

This way to cut cubes is well known. [Standard] That it takes the loose length out of area × gap I have not found in a paper. I made one search.

## 3. The test

Each space cell and one tick make a block, and each block is cut into four cells. That gives 20 cells for each box and not 24. For comparison I also tried the cut with the fewest cells, 16 for a box, with ticks treated like links. [Program: `free.lean`, whole numbers up to multiples of a large prime]

| Cut | Lengths for each place | Loose, for each box | On the rule of `WAVES.md` |
|---|---|---|---|
| Six cells to a cube, times ticks | 15 | **1** | two waves more |
| **Five cells to a cube, times ticks** | **13** | **0** | **two waves more** |
| Sixteen cells to a box | 11 | **1** | two waves more |

- The third has a link inside a box again, and again it is loose. In all three it fits: what lies in one box only is loose, and nothing else is.
- Of the 13, ten are the lengths of smooth space, and three are held. [Mine: by the count]
- For a change that is the same everywhere the first and the third have one free length too many for each box, and only at right angles. The second has none at any lean. **So there no small lean can make a jump** for long enough waves.

## 4. The news

[Program: `news.lean`]

- **Right angles:** the same lag as before, in all six ways tried. All waves run, up to a tick² of −1/3.
- **Small leans:** for 12 leans of up to 0.001, half of them adding up to nothing, the lag changed by at most 0.00004 k². With six cells it was 0.062 k².
- **The two shapes stay together.** They part only with the square of the lean:

| Way, tick² = −1/4 | Lean 0 | Lean 0.05 | Lean 0.2 | Six cells, lean 0.05 |
|---|---|---|---|---|
| square to one leaning link | 0.0313 | 0.0310, both | 0.0263 and 0.0249 | 0.0378 and 0.0309 |
| by the long diagonal | 0.0104 | 0.0082, both | −0.0004 and −0.0036 | 0.0115 and 0.0046 |

- **A strong lean still makes some news outrun the long waves,** from somewhere between 0.1 and 0.2 on. That is not the cut.

## 5. Which cut?

`BOX.md` had this as a gap. With six cells one must say along which of the four long diagonals each cube is cut. With five:

- **To turn a direction round changes nothing.** Even places stay even. [Lean: `turned_round`] So this cut has all the evenness of the cube.
- Which of the two sets makes the middle cells is only a shift of the net by one place. And the two sets are there already: they are the ones that take turns in run 43. [Mine]
- **One rest.** To cut a block of a cell and a tick, its four places need an order. Which set goes first leaves no trace in what I tried. The order inside the first set leaves none while the ticks stand upright, also if the links lean. If the ticks lean too, it does: about one part in ten thousand of the pace, for steps of about 0.17 and leans of 0.01 to 0.05. That is a much smaller gap than the old one, but it is one.

## 6. What this changes

| | Before | Now |
|---|---|---|
| The loose length (66, 67) | a fault | gone |
| Lengths for each place (line 1 of `PRICE.md`) | 15 | 13 |
| Boxes that lean a little (66) | the two shapes part, one may run ahead | they stay together, but for the square of the lean |
| Why boxes have right angles (67) | a lean has no reason, and the cut would leave a trace | a lean has no reason, and now the whole net, with its cut, is even |
| The all-alike box and the rival (67) | out | out as before. They need the long link: in the one it is the tick, in the other it is an edge |
| Limits and forecasts (65) | — | the same |

J. Washburn and E. Allahyarov (`WAVES.md`, 4b) found two speeds for the two shapes on leaning boxes. That is for the cut into six, and right for it.

## 7. What is not shown

- **Earlier runs with six cells.** `RATIO.md`, `TICK.md`, `SCALE.md` and a part of `WAY.md` used that cut. For long waves and for the pull I expect no change, since both cuts have the same law there. I have not run them again.
- ~~How new places go into this net.~~ The next run shows it (`THIRDS.md`, 69): by pairs, in thirds, and the cells stay healthy.
- That each link inside one box is loose, and no other: seen in three cuts, and not proved.
- Changes that are not small.
- That the cut treats even and odd places alike: it does not. An even one has 18 neighbours by links and diagonals, an odd one 6. That is a property of the cut and not of the places, and I found no trace of it in the news.

## 8. Beside Ellis

Ellis and Williams used area × gap with cells chosen for the body at hand. There the cells are a tool. This run found the same thing the hard way: a number that comes from the tool is no part of the world. [Mine]

## 9. What it costs now

Less than before: two lengths fewer for each place, and one fault fewer.

## 10. The next reduction

The plain net is now without a loose part. Space grows, so it needs new places. **So the question to force is: how do new places go into the net of five cells?** After that: what does short news do where they have gone in unevenly?

## 11. How it was checked

- `Loose.lean`: 5 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 8 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `free.lean` gives again the 5 and 7 of run 66 for the plain net. `news.lean` gives again its lags. Each cut fills the box: the sizes of its cells add up to 24 for each box.
- With five cells each way counts twice, since the net repeats only at every second place. So 8 waves there are the 4 of before.

| File | Holds |
|---|---|
| `Loose.lean` | The jump, the count of five, the evenness of the cut |
| `V1_five_cells.obl` | The five cells read from the comparison |
| `free.lean` | What is loose, for three cuts, without rounding |
| `news.lean` | Waves and lags with five cells, for straight and leaning boxes |
| `gen.sh` | Writes V1 |
