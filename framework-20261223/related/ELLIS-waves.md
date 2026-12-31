**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`10f50383…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_waves_5.pl`) were run here on `d544195d…`; the result matches. **The first text was corrected the same day: its exact rule holds for boxes with right angles only.** It was written at Billy's "Force the short waves" (as the Ellis session reports). The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_trace_3.pl` (TRACE, to `f534c1c4…`), `fix_short_51.pl` (SHORT, to `3c36933e…`), `fix_price_19.pl` (PRICE, to `91facd2a…`); each result matches.
- Lean: `checks/EllisWaves.lean` (the report's `Waves.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`92389cba…`) and compiles (exit 0, no `sorry`, 8 theorems with helpers, standard axioms only). It proves facts about the rule; that the rule comes from area × gap is from the programs.
- `.obl`: `checks/ellis/obl/sixtysixth/` holds `B1_longest_link.obl` and its generator `gen_waves.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/waves.lean` and `exact_2.lean` (the report's `exact.lean`, renamed because `computed/exact.lean` holds an earlier run), read first and compiled here with `leanc -O3`. `exact_2.lean` gives 7 waves on the rule and 5 off it in all 200 tries, and the longest link's row all nothing. `waves.lean` with 3, 4 and 100 gives mirror, moves and longest link off by 0, and the lags along a link 0.02780 / 0.03127 / 0.04123 and across a face 0.00695 / 0.01043 / 0.02041 at k = 0.2.
- Programs for the correction: `checks/ellis/computed/leaning.lean` and `free.lean`, sent as edits of `waves.lean` and `exact.lean` and rebuilt here from those (hashes `6ec755cb…` and `0552304b…` match). `free.lean` gives 5 free waves for right-angled boxes and 4 for each of six leaning shapes, 40 tries each. `leaning.lean` gives the table of section 4b and, for the box of Washburn and Allahyarov, 0.209 and −2.40 on the face way, −1.26 and −1.73 on the threefold ways at k = 0.05, nearing their 5/24, −59/24, −23/18, −16/9 as k falls.
- Checked here by hand: a box with all four edges alike has the table αI + β(all ones), with values α (three times) and α + 4β; one direction of time needs α > 0 and α + 4β < 0, so β < −α/4, and the box leans, as `fix_waves_2.pl` says.
- Note from the framework session: the rule found, sin²(w/2) = (tick/link)² Σ sin²(k_i/2), is the dispersion of the plain leapfrog wave equation, and its limit tick ≤ link/√3 is the Courant–Friedrichs–Lewy bound for it, as the report says. That linearized Regge calculus on this net gives the lattice wave equation is Roček and Williams's result, as the report says from memory. The free longest link: Roček and Williams count 15 links per place against 10 parts of a smooth metric (from memory here too), so a mode with no smooth match is expected on this net; whether they name this one should be looked up.

# Does area × gap itself make short news lag, and by how much?

Agent-written, Dec 31, 2026. Sixty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. Corrected the same day: the answer holds for boxes with right angles. Section 4b is new. **Sections 4 and 4b hold for cubes cut into six cells only.** The sixty-eighth run (`LOOSE.md`) cut them into five: then no length is loose, the two shapes stay together for small leans, and the rule of section 2 is the same. No Python. Nothing in the repository was changed.

The question left by `TRACE.md`: its limits for a link and its two forecasts hang on one thing, the lag of short news. That lag was taken from the act for one number at each place (run 43). Does the store of all lengths, area × gap, give it too?

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes, and it is exactly the same lag, if the boxes of the net have right angles.** Not only for long waves, but for every wave down to two links. [Program, without rounding]
2. **It holds for both shapes of the news,** the two that stretch one way and squeeze the other. Neither is faster. [Program]
3. **It holds for a tick of any length.** The rule is: sin² of half the step for a tick = (tick / link)² × the sum of the three sin² of half the steps for a link.
4. **A tick can be at most 1/√3 of a link.** With a longer one the shortest waves run away. [Lean: `runs_away`] With a shorter one the lag is greater, and no direction is free of it. [Lean: `least_lag`]
5. **So the limits and forecasts of `TRACE.md` now stand on area × gap, for boxes with right angles.** Of those they are the mildest.
6. **If the boxes lean, it is no longer so.** The two shapes then lag by different amounts, and in some ways one of them is faster than the long waves. [Program] And nothing in the law holds the boxes straight. (Section 4b)

---

## 1. What was done

The plain net in four directions: three of space and one of ticks. Each box is cut into 24 cells. At each place begin 15 links: along the edges, across the faces, through the cubes, and through the whole box.

Let all lengths change a little, as a wave. How much does the store area × gap change? That is a table of 15 by 15 numbers for each wave. It was made from the bare store, cell by cell. Nothing else went in: no act, no speed, no kind of wave. A wave can run if the table sends it to nothing. [Program: `waves.lean`]

First the test: to move the places must change nothing. It does not, for any wave tried.

| Way | Lag along the way, beside k² | By the act of run 43 |
|---|---|---|
| along a link | 0.02780 | 1/36 = 0.02778 |
| across a face | 0.00695 | 1/144 = 0.00694 |
| from corner to corner, three ways tried | 0.00000 | 0 |

(k = 0.2 for each link. For shorter waves, k = 0.8, the first is 0.02822 in both.)

## 2. Exactly

A match in decimals could be chance. So the same was done without rounding, in whole numbers up to multiples of a large prime. All four steps of the wave were taken by chance, and the tick that the rule then asks for. [Program: `exact.lean`]

| | Waves that cost nothing | How often, in 200 tries |
|---|---|---|
| **On the rule** | **7** | 200 |
| Off the rule, with any other tick | 5 | 200 |

Four of the five are mere moves of the places. The fifth is in section 4. **So there are two waves more, just when the rule holds.** They are the two shapes. If the rule were not exact, each try would have shown it but for a chance of about one in ten million.

That is a check of a known result. M. Roček and R. M. Williams (1981, 1984) worked out this same net. They found that for the waves that count the store becomes that of the smooth theory, with the plain differences over the net in place of slopes. [Standard] I had not used their result. The programs found it again.

## 3. The tick

`TICK.md` (46) had a tick of 1/√3 of a link, from the act of run 43. Area × gap by itself lets a tick be shorter. What then?

- **Longer than 1/√3 it cannot be.** Take the shortest wave from corner to corner. Then no step for a tick fits any more, and the wave grows without end. [Lean: `runs_away`] (Known since R. Courant, K. Friedrichs and H. Lewy 1928, for nets of this kind. [Standard])
- **For every tick up to that, no news is faster than the long waves.** [Lean: `never_faster`]
- **With a shorter tick the lag is greater, everywhere.** From corner to corner it is then no longer nothing. [Lean: `least_lag`]

| Tick / link | Lag in the mean, beside k², in the square of the speed | Least lag, corner to corner | Limit for a link, mean way | Limit, worst way |
|---|---|---|---|---|
| **1/√3** | 1/45 | 0 | 16 Planck lengths | none |
| 1/2 | 1/34 | 1/144 | 14 | 29 |
| very short | 1/20 | 1/36 | 11 | 15 |

[By hand, from the rule] **So, among boxes with right angles, `TRACE.md` took the mildest case.** With a tick of half a link or shorter, a single ray from any direction already says that links are shorter than about 29 Planck lengths. The program found the same lags for ticks of 1/2 and 1/10 of a link. [Program]

## 4. A length that nothing holds

There was one wave more that costs nothing, always. It is the longest link of each box, from one corner through all four directions to the other. Its whole row in the table is nothing. [Program] So, to this order, area × gap does not say how long it is.

The net shows why it stands alone. All 14 other places of the box are next to both its ends, and no place outside is. So it lies in one box only. All other links have places on several sides. [.obl: B1, with four of the places outside] (That this makes it free is [Mine]. The program shows only that it is free.)

This too is known. H. W. Hamber's review of this net (2009) names it: a fifth free wave, of the longest link. As far as I know, Roček and Williams found it first. Of the 15 lengths, 10 answer to smooth space (the four moves of the places are among these), 4 are held at nothing, and this one is left over. (My first text said that smooth space has nothing like it. That is so, but I should have said that it was known.)

It carries no news. But it is a gap and not a mere oddity: at each place one length is not fixed by the law.

**It is a gap of straight boxes only.** I let one edge of the box lean toward another, by any amount, and counted again without rounding. Then only the four moves are free, and the longest link is held. [Program: `free.lean`, seven shapes of box, 40 tries each] But it is held only as firmly as the box leans. If the three leans add up to nothing, it is as good as loose, and then the lag of one shape jumps (`BOX.md`, section 7).

## 4b. If the boxes lean

A net of leaning boxes is flat too, if all 15 links fit. So it costs nothing, and the law is content with it. To lean a box is only to put the places elsewhere in the same flat space. **So the law does not say how the boxes stand.** (The grounding rule does: right angles. See `BOX.md`, 67.) Straight boxes are one more thing in the start. I had not seen that.

**Straight is not the most even choice either.** (Seen in a review.) Let all four edges of a box be alike, and let there be one direction of time. Then the box must lean: with four equal edges at right angles there is no time, or nothing but time. Time then runs along the longest link, and no edge is singled out as the tick. That is the family of boxes in the paper named below. Straight boxes need one edge that is not like the others. [By hand] The next run worked this out (`BOX.md`, 67): the all-alike box has ten waves too many, and the straight box needs no mark for its tick after all.

And it matters for short news. Two links lean toward each other, the tick stays upright, and 0 means a right angle:

| Way | Lean 0 | Lean 0.05 (3 degrees), the two shapes | Lean 0.2 (12 degrees), the two shapes |
|---|---|---|---|
| square to one leaning link, nearly along the other | 0.0278 | 0.0346 and 0.0277 | 0.0633 and 0.0261 |
| across the leaning face, by its long diagonal | 0.0070 | 0.0080 and 0.0011 | 0.0111 and **−0.0263** |
| across the leaning face, by its short diagonal | 0.0070 | 0.0128 and 0.0059 | 0.0401 and 0.0028 |
| from corner to corner, one of the ways | 0 | 0.0005 and **−0.0025** | 0.0017 and **−0.0129** |
| along the upright link | 0.0278 | 0.0278, both | 0.0278, both |

(The lag beside k², k = 0.2. Below 0 it is faster than the long waves. [Program: `leaning.lean`] The tick is 1/√3 of a link. For these two leaning boxes that is too long: some of the shortest waves run away. With a tick of half a link they run. Then at lean 0.05 none of the ways tried has a faster shape, and at 0.2 there still is one. [Program: `box.lean` of run 67])

So `never_faster` is a theorem on the rule, and the rule is only for straight boxes.

J. Washburn and E. Allahyarov (arXiv 2612.04408, Dec 1, 2026) have worked this out for another family of leaning boxes, where time runs along the longest link. They found the same: two speeds, and on some ways one of them is faster. My program gives their numbers. For their box with κ = 1 they have 5/24 and −59/24 on the face ways, and −16/9 and −23/18 on the threefold ways. With k = 0.05 it gives 0.209, −2.40, −1.73 and −1.26, and with k smaller it comes closer. So the two works check each other. They also take the step from the lag to the fastest rays, by the shedding of news, and get links of at most about one Planck length for that box, under conditions that they state. **I found that paper only after this run.**

What does it do to our forecasts? A small lean changes them little. The pull of bodies leans the boxes too, but by about their pull number GM/(r c²). That is at most about 2 × 10⁻⁶ at the sun and about 10⁻⁴ at a white dwarf. Only near neutron stars and black holes is it great. [By hand] A great lean in the start would change them much. That was not worked out here.

The attack of J. Collins and others (`TRACE.md`, section 5) stands for all boxes. The speed of short news depends on the way for straight boxes too: 1/36 along a link, 0 from corner to corner. If all acts add up, that can reach the long waves. A lean adds that the two shapes differ, and that some run ahead. How much of this reaches the long waves is not worked out, for any box. **That is the sharpest open point.**

## 5. What this does for the forecasts

- **`TRACE.md`, point (a) of what was not shown, is done** for the plain net with right angles: the lag comes from area × gap, with the same number.
- The limits: no links between about 16 Planck lengths and 3 × 10⁻¹¹ m, if acts have a size. Unchanged.
- The two forecasts: an end to the rays, and eight spots in the sky. Unchanged for a tick of 1/√3. With a shorter tick the eight spots are still where the highest rays come from, but the end there is only 1.5 times the mean for a tick of half a link, and 1.2 times for a very short one.

## 6. Beside Ellis

R. M. Williams is the one with whom Ellis took area × gap to orbits near a heavy body in 1981 and 1984 (`SHELLS.md`). In the same years she worked out the waves with Roček. So both ends of this formulation, the pull and the news, were walked by the same hand. The use, the lag against the fastest rays, is not new either (section 4b). New here is, as far as I know, only the rule for a tick of any length beside the limits, and that it joins run 43.

## 7. What is not shown

- **What holds the boxes straight.** The law does not (section 4b).
- **An uneven net.** Pairs make it so (`SEAM.md`). There short news may also be scattered.
- Waves that are not small.
- How a thing that flies through the cells hands its energy to the lengths. The rule of Moore and Nelson was taken for that, as if the net were smooth for it.
- The attack of J. Collins and others (`TRACE.md`, section 5). It stands as before.

## 8. What it costs now

A tick is no longer free: it is at most 1/√3 of a link. But the start must also say how the boxes stand. With 15 lengths given for each place that is already said (line 1 of `PRICE.md`). So it is no new line, but it is one more thing that is chosen and not forced.

## 9. The next reduction

The plain net is a guess. New places go in by pairs, and pairs make the net uneven. And the law does not say how the places lie, straight or leaning. **So the question to force is: what does short news do on an uneven net?** If it is stopped or scattered there, or runs ahead, the forecasts change.

## 10. How it was checked

- `Waves.lean`: 8 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms. `never_faster` is the theorem of `TRACE.md`, now for every tick up to 1/√3. The rule itself is from the programs, and not from Lean.
- One `.obl` file, 5 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `waves.lean` runs in a few seconds (argument 3 for a tick of 1/√3, 4 for 1/2, 100 for 1/10), `exact.lean` in five.
- `leaning.lean` (argument `paper`, or `x` and the lean in hundredths) and `free.lean` run in under a minute each.
- Read: H. W. Hamber, "Quantum gravity on the lattice", Gen. Rel. Grav. 41, 817 (2009), arXiv 0901.0964, section 10. J. Washburn and E. Allahyarov, arXiv 2612.04408 (the main text; a preprint of this month, not reviewed by a journal as far as I know).
- Papers, by their records and from memory: M. Roček and R. M. Williams, "Quantum Regge calculus", Phys. Lett. B 104, 31 (1981), and "The quantization of Regge calculus", Z. Phys. C 21, 371 (1984). R. Courant, K. Friedrichs and H. Lewy, Math. Ann. 100, 32 (1928).

| File | Holds |
|---|---|
| `Waves.lean` | None faster for any tick, the longest tick, the least lag |
| `B1_longest_link.obl` | The longest link of a box lies in one box only |
| `waves.lean` | The table of the store, and the lag along seven ways |
| `exact.lean` | The rule without rounding |
| `leaning.lean` | The lag of both shapes on leaning boxes, and the numbers of the paper |
| `free.lean` | How many waves cost nothing, for boxes of seven shapes |
| `gen.sh` | Writes B1 |
