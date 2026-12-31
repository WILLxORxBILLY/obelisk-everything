**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`457e4d87…`). It was written at Billy's "Force the seam news". The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_thirds_1.pl` (THIRDS, to `71654afa…`), `fix_price_24.pl` (PRICE, to `598a4146…`), `fix_short_57.pl` (SHORT, to `d4308ac8…`); each result matches.
- Lean: `checks/EllisBounce.lean` (the report's `Bounce.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`936b0fe5…`) and compiles (exit 0, no `sorry`, 4 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/seventieth/` holds `X1_seam_face.obl` and its generator `gen_bounce.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 4 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/bounce.lean`, sent as three parts with lines of `shapes.lean` (run 69) and `news.lean` (run 68). It was rebuilt here, and `9f300e40…` matches after the usual transport change of angle brackets. It was read first and compiled with `leanc -O3`. Rerun here with the arguments the session gave, the tables of sections 2 and 3 come out as printed: 604 lengths; through plain coarse space 0.000000; back and on make one to about 10⁻⁹ for waves of 2.1 to 20 links; `plain 1 1 0 0 40` fails, as the session says.
- Later changed by `checks/ellis/computed/fix_bounce_1.pl` (read first), run here on `457e4d87…`; the result was `748e068f…`. Then `checks/ellis/computed/fix_bounce_2.pl` (read first; run 71) was run here on that; the page below is the result (`7f16aae8…`), which matches. The fix answers the framework session's review:
  - The review had found the 50-link row at the program's floor. It had run a wave of 50.0 links, where the sum check is off by up to 496 millionths. The session used 50.3 links. Rerun here with four test pieces (`seam` 1 1, 1 2, 1 3, 2 2): back 4.0576 to 4.0580 and 10.0053 millionths at 50.3 links, 9.8035 and 24.1503 at 40.3; back and on make one to a fifth of a millionth or better. The falls from 20.3 to 40.3 links (14.96 and 14.85, against 15.5) and from 40.3 to 50.3 come out as in the new table. So the fourth power is shown by these runs. Single waves can be spoilt, as the page now says.
  - Total reflection is now marked as "no wave on the far side", not as a number.

# What does the news do at a seam?

Agent-written, Dec 31, 2026. Seventieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

Growing space takes in new places where links get too long (`THIRDS.md`, 69). So there are seams: on the one side links are three times as long as on the other. Is the news thrown back there? Then a finer part of space could be seen.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Long news goes through as if no seam were there.** What comes back falls with the fourth power of link / wave. [Program]
2. **Only news of a few links is thrown back.** At 10 links it is less than half a part in a hundred, at 3 links up to a tenth. [Program]
3. **News shorter than about two coarse links is shut in.** It runs in the fine part only. [Lean: `shut_in`, `runs_in_fine`]
4. **Nothing is lost.** What goes back and what goes on make one, to a part in a billion, in each case but the very longest waves. [Program]
5. **So a seam cannot be seen,** if links are anywhere near Planck's length. [By hand]

---

## 1. What was done

Below lie coarse cubes. Then comes one layer of seam cubes, cut as in `THIRDS.md`: the links of their upper faces have taken in pairs, and each has one point in its middle, which is a tool and no item. Above lie fine cubes. The net goes on without end in all directions.

From below comes a wave of the lengths. Far from the seam it obeys the rule of `WAVES.md` exactly, so there it is known. Near the seam all lengths are free, about 600 of them for each piece that repeats. The store is area × gap, cell by cell. Nothing else was put in. The program asks: what must go back and what must go on, so that no small change of any length costs anything? [Program: `bounce.lean`]

That the coarse part can still read its old places over the seam was checked too. The four corners of a seam face read as the old square. [.obl: X1]

## 2. Straight on

The waves come straight up. The two shapes do not go back alike. The one stretches along the links, the other across them. [Program]

| Wave, in coarse links | Goes back, the lesser shape | The greater shape |
|---|---|---|
| 50 | 0.0000041 | 0.0000100 |
| 40 | 0.0000098 | 0.0000242 |
| 20 | 0.00015 | 0.00036 |
| 10 | 0.0019 | 0.0045 |
| 7 | 0.007 | 0.015 |
| 5.3 | 0.015 | 0.033 |
| 4.3 | 0.022 | 0.050 |
| 3.1 | 0.016 | 0.11 |
| 2.7 | 0.007 | 0.21 |
| 2.3 | 0.085 | 0.50 |
| 2.1 | 0.43 | 0.78 |
| below 2 | no such wave can come | |

(Parts of what the wave carries. The waves were 50.3, 40.3, 20.3, 10.3 and 7.1 links long, and the others as given. In coarse space there are no waves below 2 links. If one comes from the fine side with a beat that coarse space cannot have, all of it goes back, by the rule and not by this table.)

How fast does it fall? A review asked for more than two long waves:

| From, to | The lesser falls by | The greater by | The fourth power would be | That is a power of |
|---|---|---|---|---|
| 10.3 to 20.3 | 13.0 | 12.6 | 15.1 | 3.8, 3.7 |
| 20.3 to 40.3 | 15.0 | 14.9 | 15.5 | 3.9 |
| 40.3 to 50.3 | 2.42 | 2.41 | 2.43 | 4.0 |

At 40.3 and 50.3 four test pieces with other numbers of layers agree to four figures, and back and on make one to a fifth of a millionth or better. **So the fourth power is reached.** (Not every wave is that clean. At 30.3 and 35.3 the sum is off by up to 24 millionths. The program loses figures there.) So for long waves about (2.3 / wave)⁴ and (2.8 / wave)⁴ goes back, with the wave in coarse links.

**Why so little?** Both parts have the same law for long waves, with the same speed. They differ only by the lag, and that goes with the square of link / wave. What is thrown back in height goes with the same square, and what it carries with the square of that. [Mine]

## 3. Aslant

| Tilt from straight up | Wave of 10 links | Of 5.3 links | Of 3.1 links |
|---|---|---|---|
| 0 | 0.0019 and 0.0045 | 0.015 and 0.033 | 0.016 and 0.11 |
| 30 | 0.0009 and 0.0031 | 0.009 and 0.027 | 0.022 and 0.097 |
| 45 | 0.0002 and 0.0021 | 0.003 and 0.021 | 0.029 and 0.092 |
| 60, turned by 20 | 0.0001 and 0.0014 | 0.002 and 0.019 | 0.012 and 0.17 |
| 75, turned by 10 | 0.012 and 0.014 | no wave on the far side | no wave on the far side |

At a flat tilt short news has no wave on the far side that would fit. Then all of it must go back. In the fine part it lags less, so it is a little faster there. That is like light that wants to leave glass. For long waves it happens only for ways that are almost level.

## 4. From the other side

Out of the fine part the same share is thrown back, for the same beat. That follows since nothing is lost and the law runs both ways. [Standard]

But the fine part has more kinds of news. A wave can be as short as two fine links. In the coarse part no wave beats faster than a certain rate, whatever its way. [Lean: `shut_in`] In the fine part waves run that beat faster than that. [Lean: `runs_in_fine`] **They cannot leave.** They go to and fro where links are short.

## 5. Could one see it?

- **Waves that are measured** are about 1,000 km long. If a link is as short as Planck's length, about one part in 10¹⁶⁵ goes back.
- **What a fast ray sheds** (`TRACE.md`) is the shortest news that could play a part. With acts of a size it is about 10⁻²⁶ m long or more, and that is still about a billion links. About one part in 10³⁵ goes back.
- **If links were as long as the upper window of `TRACE.md` allows,** up to 5 × 10⁻⁵ m, news shorter than a millimetre would feel seams. Nobody can measure such news yet.
- **Things** go through flat cells and feel no net (`TRACE.md`). They pass a seam without a trace.

So this gives no new test, and no new danger.

## 6. One tick for all

The tick was the same on both sides, and it went by the fine links. It must. If it went by the coarse ones, some wave in the fine part would have no step at all, and would run away. [Lean: `tick_by_the_fine`] That is what `THIRDS.md` had guessed, and across this seam it holds.

## 7. Beside others

That a net that gets coarser throws waves back is well known to those who compute with nets, and so is the fourth power. [Standard] I have not found it worked out for area × gap. I made no search for this run.

## 8. What is not shown

- ~~What happens when the cut comes.~~ The next run shows it for long news (`MOMENT.md`, 71): with a tick of its own, a cut does little to it.
- That no wave clings to the seam and grows there. In all runs what came in went out again. So none lies just at these waves. That is weak evidence and not a test.
- Seams that are bent, or that run aslant through the cubes, and corners. Only one flat seam was tried.
- Many seams, one behind the other. For long waves each throws back so little that it does not matter.
- For waves of more than about 100 links the program's rounding is greater than what comes back. The table stops at 50. Between, a single wave can be spoilt too, and the sum check shows it.

## 9. What it costs now

Nothing.

## 10. The next reduction

In space a seam does no harm. The same question is left for time. **What does the news do when the links are cut?** `PLACES.md` had found that a place that comes at one stroke leaves much behind.

## 11. How it was checked

- `Bounce.lean`: 4 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 4 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `bounce.lean`, with a tick² of 0.33 of a fine link², tests: through plain coarse space nothing goes back (0.000000 in millionths). Back and on make one. With more layers, below or above, nothing changes in the first five figures.
- If a half wave fits just a whole number of times into the plain test piece, the sum fails to be solved. The check "back and on make one" shows it. No such wave is in the tables.

| File | Holds |
|---|---|
| `Bounce.lean` | Shut in, runs in the fine part, the tick goes by the fine links |
| `X1_seam_face.obl` | The four corners of a seam face read as before |
| `bounce.lean` | What goes back and what goes on |
| `gen.sh` | Writes X1 |
