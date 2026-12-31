**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`0c73fae7…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_box_2.pl`) were run here on `78bde375…`; the result matches. **Corrected the same day: the rival box has 6 waves, not 4, and a small lean whose parts add up to nothing makes one shape's lag jump.** It was written at Billy's "idk, figure it out", in answer to the Ellis session's question "Shall I force which box comes out, the all-alike one or the straight one?" (as that session reports). The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_price_21.pl` (PRICE, to `eb4b2de7…`; it changes line 3's note from "against decision 4" to "decision 3 only"), `fix_waves_3.pl` (WAVES, to `3d029ca1…`), `fix_trace_5.pl` (TRACE, to `73c464c1…`), `fix_short_53.pl` (SHORT, to `3f242289…`); each result matches.
- Lean: `checks/EllisBox.lean` (the report's `Box.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`0aca54c7…`) and compiles (exit 0, no `sorry`, 4 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/sixtyseventh/` holds `U1_tick_is_told.obl`, `U2_all_alike.obl`, `U3_ends_told.obl` and their generator `gen_box.sh` (the report's `gen.sh`), which (read first, text only) writes them byte for byte. `obelisk-lang run` decides all 8, 4 and 16 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). They ran on the stand-in core.
- Program: `checks/ellis/computed/box.lean`, sent as two lines, then lines 2 to 37 and 47 to 52 of `leaning.lean`, then the rest; rebuilt here from those parts (hash `bed536f9…` matches after the usual transport change of angle brackets), read first and compiled with `leanc -O3`. Rerun here: right angles, tick² −1/3: 4 waves in 100 of 100 ways; all alike at κ 0.28: 24 in 100 of 100; at κ 0.3333: 24 in only 5; greatest κ about 0.2858 (2/7 = 0.2857); the cut table of section 4 (right angles alike for both cuts; leaning boxes not); the paper's formula met to three or four places at κ 0.26 to 0.34; the sky means 1/46.2 and 1/60.2.
- Program for the correction: `checks/ellis/computed/rival.lean` (`box.lean` up to its `def main`, then the text sent; rebuilt here, `29aed882…` matches). Rerun here: the rival box has 6 waves in 60 of 60 ways for tick² −0.10 to −0.25, 6 in 51 at −0.28, 6 in only 22 at −1/3; all six run up to tick² about −0.2566; with leans (s, −s, 0) the way 1, 2, 3 has lags 0.0636, 0.0642, 0.0643 at s = 0.02, 0.002, 0.0002, against about 0.0104 for leans that do not add up to nothing; turning a direction round changes a lag by about s/8 to s/2, except where the leans then add up to nothing (0.06 to 0.08).
- Note from the framework session: section 3's reading, "a tick joins a place to itself, and nothing tells its two ends apart", is the same notion as the Lincoln session's round 37 (`back_again`): things that are the same to all are taken as one. So "a link counts the other way if nothing tells its ends apart" ties line 3 to that, which may be worth citing. Section 4's "only the straight box is free of a trace of the cut" is for five boxes and five ways, as the report says.

# Which box comes out?

Agent-written, Dec 31, 2026. Sixty-seventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. Corrected the same day: sections 4, 5 and 7. My first count asked only if at least 4 waves run, and missed that the rival has 6. **The loose length and the trace of the cut are settled by the sixty-eighth run (`LOOSE.md`): they came from cutting a cube into six cells and not five.** No Python. Nothing in the repository was changed.

`WAVES.md` (66) left this open. The law takes boxes with right angles and boxes that lean. The numbers for short news hold only for right angles. And there was a tempting other box: with all four edges alike no edge has to be marked as the tick, and that mark went against decision 4.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The box with right angles comes out.** Not the law picks it, but the grounding rule: each other box needs something that has no reason.
2. **The all-alike box is out.** It has 12 waves where the news has 2. And at the tick of run 43 its short waves run away.
3. **Its one advantage is none.** The straight box needs no mark either. Its tick joins a place to itself, and its links join two places. Nothing can tell the two ends of the tick apart, and something tells the two ends of every other link apart. [.obl: U1, U3] **So line 3 of `PRICE.md` no longer goes against decision 4.** It is still supplied.
4. The limits and forecasts of `TRACE.md` stay as they are.

---

## 1. The all-alike box, and why I hoped for it

Let all four edges of a box be alike, also in how they stand to each other. If any way in it counts the other way, as time does, then it is just one: the longest link. All that is square to it is space. [Lean: `one_odd_way`] So such a net has one direction of time and three of space, and nobody had to mark an edge. At right angles four equal edges have no time. [Lean: `right_angles_no_time`]

One number is left, how long the edges are beside the longest link (κ). And for one value, κ = 1/3, the act of run 43 lies inside this box. Two edges together are one step along an axis and one tick. The six pairs are its six neighbours. All four edges together are two ticks at one place. [Lean: `news_inside`]

Just there the two shapes of the news lag alike for long waves, and none outruns them. [Program] That looked like the answer.

## 2. Why it is out

I counted the waves that run, for 100 ways by chance. [Program: `box.lean`]

| Box | Waves for each way, there and back | |
|---|---|---|
| Right angles, tick 1/√3 of a link | 4 in all 100 | the two shapes |
| All alike, κ up to about 2/7 | 24 in all 100 | twelve waves |
| **All alike, κ = 1/3 (the tick of run 43)** | **24 in only 5** | in the others up to 16 are missing: they run away |

- **Ten more waves.** They never become slow. Even a wave that is the same everywhere beats about 0.7 times while the news goes over one link. [Program, turned round by hand] So nobody would see them. But the start must give 24 numbers for each way, and not 4. By the grounding rule each of them needs a reason, and there is none.
- **It does not fit run 43.** Its tick is too long for this box: area × gap allows κ up to about 2/7 only.

(J. Washburn and E. Allahyarov, arXiv 2612.04408, took this box with κ above 1/2, and have a formula for the lag of long waves. My program gives the numbers of that formula also below 1/2, where they did not go: at 0.26, 0.28, 0.30, 1/3 and 0.34. They too saw waves go missing, at κ = 1 and 2.)

## 3. What tells the tick

`PRICE.md` said: nothing that compares can tell a tick from a link, so line 3 goes against decision 4. It took a place at two ticks for two things. [.obl: P1] **But a place is an item, and items are kept** (decision 2, `HEAVY.md`). At the next tick it is the same item.

So of the four edges of a straight box three join a place to another one, and these are other. The fourth joins it to itself, and nothing is other to itself. At each of the eight places of a cube the comparison reads 1, 1, 1, 0. [.obl: U1] In the all-alike box all four edges read 1, and only all four together lead back to the same place. [.obl: U2]

The two ends of a diagonal are silent to each other too, so there the comparison of the ends also reads 0. But a third place is other to the one end and silent to the other. That holds for all 16 diagonals of the cube. [.obl: U3] For a place and itself nothing does that.

So line 3 can be said so: **a link counts the other way if nothing tells its two ends apart.** That is a link from a place to itself. The law reads it from the present state. (That things which are the same to all count as one is a demand of Lincoln's round 37, `one` in `back_again`, `checks/lincoln/r37/Order.lean`. It is taken there, and not proved.) That there is such a rule is still supplied. [Mine]

## 4. Why no edge leans

With the tick upright, the edges of space may still lean. For small leans there are 4 waves, and they run if the tick is short enough. The law has nothing against it. But:

- **A link has no direction.** The comparison of p with q is that of q with p. So with six links at each place nothing tells y from y turned round. If turning a direction round makes no difference, no edge leans. [Lean: `turned_round`] A lean would be a number without a reason.
- **The cut into cells would leave a trace,** if a cube is cut into six. (With five cells it leaves none, and the cut itself is as even as the cube, `LOOSE.md`. So the reason above is the one that counts.) To measure gaps a box must be cut, along x + y or along x − y. With six links at each place the register does not say which. In a straight box it does not matter: the lag is the same for both cuts, in all ways tried. In each leaning box that I tried it does matter: [Program]

| A wave that goes along x, tick² = −1/4 | Cut along x + y, both shapes | Cut along x − y |
|---|---|---|
| Right angles | 0.0313, 0.0313 | 0.0313, 0.0313 |
| x leans to y by 0.01 | 0.0325, 0.0313 | 0.0313, 0.0300 |
| by 0.05 | 0.0378, 0.0309 | 0.0310, 0.0253 |
| by 0.2 | 0.0610, 0.0238 | 0.0279, 0.0113 |

**So the straight box is the one that needs nothing more:** no mark, no lean, no cut.

## 5. The runner-up, and why it is out too

There is one rival. Give each place eight nearest neighbours in space and not six: four edges alike, x, y, z and one against all three. The tick is upright. And if all its links are links of the register, they also say how to cut it.

**It falls for the same two reasons as the all-alike box.** [Program: `rival.lean`]

| Tick² | Waves that run, 60 ways by chance |
|---|---|
| −0.10, −0.20, −0.25 | 6 in all 60 |
| −0.28 | 6 in 51, 4 in the others |
| **−1/3 (the tick of run 43)** | **6 in only 22,** 4 in the others |

- **One wave too many.** Beside the two shapes there is a third wave, a fast one that never becomes slow. The start would have to give 6 numbers for each way and not 4.
- **It does not fit run 43.** Above about −0.257 for the square of the tick the third wave runs away for some ways.

(My first text said: "There are 4 waves. The longest tick is again 1/√3." I had only asked if at least 4 run. So I had struck this box for a thin reason, one edge too many. Now there are two good ones.) The third wave comes in when the three edges lean away from each other by somewhere between 0.05 and 0.1, at a tick² of −0.2.

## 6. What this changes

| | Before | Now |
|---|---|---|
| Line 3, "news never carries less than nothing" | against decision 4 | supplied, but not against decision 4 |
| How the boxes stand (66) | one more choice in the start | right angles, by the grounding rule |
| Limits and forecasts (65) | for right angles only | the same numbers, now with a reason for the right angles |

## 7. What is not shown

- **Weight leans the boxes a little,** by about 2 × 10⁻⁶ near the sun. Then the cut leaves a trace in the lag, of about an eighth to a half of the lean, times k². That is far below anything seen. Which cut it is, nothing says. So where space is not flat, the law on a net of cubes is not quite fixed. That is a gap. (Closed by `LOOSE.md`, but for the order of the places where ticks lean.)
- **And there is a jump.** (Gone with five cells, `LOOSE.md`.) If the three leans add up to nothing, as 0.001, −0.001 and 0, one of the two shapes gets another lag, up to several times the old one. It does so however small the lean is. For the way 1, 2, 3 it is 0.064 k² and not 0.010 k², at leans of 0.02 and of 0.0002 alike. [Program: `rival.lean`] The reason is the length that nothing holds (`WAVES.md`, section 4). A lean holds it, and the more the leans add up to, the better. Where they add up to nothing, it is as good as loose, and moves with the news. Long waves do not feel it, since it goes with k². And where space bends, this can only happen in thin layers, where the sum goes through nothing. [Mine] But it shows that the free length is a true fault of the straight box. What holds it there is not found.
- That only the straight box is free of a trace of the cut. I tried five boxes and five ways, and proved nothing. Small leans of nine kinds left a trace too.
- For the all-alike box I did not try another cut.
- If the ten more waves could do any good. I only say that nothing asks for them.
- What new places by pairs do to the boxes.

## 8. Beside Ellis

For Ellis the place where time differs from space is that it passes: "a tick is an edge, but it is made" was the reading in `TICK.md`. This run adds one thing: the tick is the edge from a thing to itself. That is what it means that something lasts. [Mine]

## 9. The next reduction

The straight box comes out, and it has a length at each place that nothing holds. A lean, however small, can make it matter. **So the question to force is: what holds the loose length?** After that comes the old one: what does short news do on an uneven net?

## 10. How it was checked

- `Box.lean`: 4 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- Three `.obl` files, 28 judgments, all satisfied. A planted false copy of each was rejected. They ran on the stand-in core.
- `box.lean`: each mode runs in less than a minute. it gives again the lags of `leaning.lean`, and the formula of the paper.

| File | Holds |
|---|---|
| `Box.lean` | One odd way, no time at right angles, run 43 inside the box, no lean |
| `U1_tick_is_told.obl` | The comparison tells the tick, at eight places |
| `U2_all_alike.obl` | In the all-alike box no edge is a tick |
| `U3_ends_told.obl` | A third place tells the two ends of each diagonal apart |
| `box.lean` | The count of waves, the two cuts, the longest tick, the lag over the sky, the formula |
| `rival.lean` | The third wave of the rival, and the jump |
| `gen.sh` | Writes U1, U2 and U3 |
