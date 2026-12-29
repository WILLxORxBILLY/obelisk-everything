**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`2744ceb3…`), after `checks/ellis/computed/fix_ruler.pl` and `fix_ruler_2.pl` (read first) were run here on `d824acb9…`; the result matches. It was written at Billy's "Force the ruler".
- Lean: `checks/EllisRuler.lean` (the report's `Ruler.lean`; Mathlib v4.15.0). It matches the session's sha256 and compiles here (exit 0, no `sorry`, standard axioms only). `not_farther_any` closes the by-hand step of runs 17 and 34 for rows of every length; with `EllisNets.shortest_is_a_row` this answers the framework session's point on run 34.
- `.obl`: `checks/ellis/obl/thirtyfifth/` holds `R1_two_rulers.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 9 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/read.lean` (read first) was run here with `lean --run` and printed the table of section 1 exactly.
- The framework session's review (the ruler's reading is a supplied definition; "same ruler = kept" marked as the session's reading, with the other reading named; Einstein's point needs rulers of different ages side by side; every kept ruler wears out, and with an endless start there is always a longer one) is worked into this version. `never_grows` is the clean, strong part: in links, no distance ever grows. Whether any of it enters the chain is Billy's decision.

# What a ruler measures

Agent-written, Dec 29, 2026. Thirty-fifth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: points 3 and 4, and sections 1, 3 and 4.

The question left by `SHAPE.md`: run 17 found that all distances are halved in each round. But a ruler is made of things as well. What does it measure, and does it see the shrinking?

A **ruler** here is a row of things, each linked with the next. One lays it end to end along the shortest way between two things and counts how often it fits. So a ruler only ever gives a **ratio**: the links of the distance, divided by the links of the ruler. This is a definition, and it is supplied: nothing in the register carries a ruler along a way and counts.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **There are two kinds of ruler, and they disagree.** A **kept** ruler has two ends that stay. It shrinks with everything else, so its reading does not change. A **fresh** ruler is made anew in each round from the same number of links. It sees every distance halve. [Lean: `kept`, `fresh`]
2. **The two are alike inside.** Every comparison between the parts of the one comes out as in the other. [Lean, every length, every depth: `alike`; .obl: R1] So a ruler cannot tell from its own parts how old it is.
3. **"The same ruler" means the kept one.** An item is its derivation, and items are kept (decision 2, reading I). So whoever measures again with the same ruler sees no shrinking. [Mine: a ruler in nature may also be a pattern that lasts while its parts are renewed. Then it is a fresh one.]
4. **No ruler of either kind sees distances grow. Nature's rulers do.** So the bare register does not give the expansion of space, with any ruler that is kept or that is made again in the same way. This is a failure against Ellis, and a plain one. Nor does any kept ruler last (section 1).
5. **The three dimensions stand,** and they need less than I said. Any one ruler will do.

---

## 1. The kept ruler

Let its ends be R steps apart at the start, and let the measured things be D steps apart. After n rounds the ruler has r links and the distance has L. Then L/r is D/R, with an error of at most 2(D + R)/(rR). [Lean: `kept`, on the bounds of run 17]

The error is small while the ruler still has many links. After about log₂ R rounds its ends are one or two links apart, and it is of no more use. **So every kept ruler wears out.** If the start has an end, there comes a round after which no ruler is left, since all that is linked is near in the end (run 16). If it has no end, there is always a longer ruler to be found, but each single one wears out too. [Mine] A row of 257 items, with a ruler of 32 steps [Program]:

| Round | Links between the ends | Links of the kept ruler | Kept ruler reads | Fresh ruler of 32 links reads |
|---|---|---|---|---|
| 0 | 256 | 32 | 8.0 | 8.0 |
| 1 | 129 | 17 | 7.6 | 4.0 |
| 2 | 65 | 9 | 7.2 | 2.0 |
| 3 | 33 | 5 | 6.6 | 1.0 |
| 4 | 17 | 3 | 5.7 | 0.5 |
| 5 | 9 | 2 | 4.5 | 0.3 |
| 6 | 5 | 2 | 2.5 | 0.2 |

The slow fall of the kept ruler is the error, and not the shrinking: it comes from the ruler being short.

## 2. The fresh ruler

Take a row, and K items one after the other in it. In round n one can make K things, one after the other, each of 2ⁿ start items. Among themselves they compare as the K start items do. [Lean: `alike`]

So a fresh ruler of K links reaches 2ⁿ times as far as the old one, and nothing inside it shows that. **What a ruler measures is not in the ruler. It is in how it is linked to the rest.** [Mine]

A ruler made in round m reads a distance of D steps as about D/(K · 2ᵐ), then and later. So two rulers that are alike, made one round apart, differ by a factor of two, for as long as both are long enough. [Mine, from `alike` and `kept`]

## 3. Beside nature

**Alike rulers agree.** Einstein raised this against Weyl in 1918. In Weyl's theory, he argued, sharp spectral lines "would not be possible since atomic clocks would depend on their past history" (as Romero reports it). But the lines are sharp: atoms of one kind are alike, whatever their past.

In the register, rulers that are alike inside can differ by their age. So Einstein's objection holds here too. It has force if rulers of different ages exist side by side, as atoms with different pasts do in nature. To escape it, one must say that all rulers in nature were made in the same round, or that they are remade together. **Neither is forced. It is one more thing that nature asks for.** [Mine]

**Distances grow.** Ellis's space expands: far galaxies move apart, measured with rulers that stay as they are. Here:

- No distance ever grows, whatever is added, also by a disclosure. A way that was there is still there. [Lean: `never_grows`]
- A ruler sees growth only if it shortens faster than the distance does. To see a doubling in one round, it must lose about three quarters of its links. [Lean: `growth_needs`] A kept ruler loses half, and a fresh one loses none.

**So the likeness of run 17 was too kind.** `LEAST.md` set "one factor for all distances" beside the scale factor of the universe. With a kept ruler there is no factor to be seen. With a fresh one there is, and it goes the wrong way. What is left is a likeness on paper, with no measurement behind it. [Mine]

**What could still give growth:** a disclosure that brings short ways into the rulers, and not into the space between them. That is supplied, and not forced. [Mine]

## 4. What stands

- **The three dimensions** (`SHAPE.md`). I said that a ruler must count links. It need not. Take any one ruler, kept or fresh, in one round. The count of things within so many ruler lengths grows with the same power. Only this is claimed now: that a ruler is laid end to end along the shortest way, and that a scale counts things. Both are supplied. The first is the definition at the head of this report, and not something that happens in the register. [Mine]
- **What is made** does not depend on rulers at all.

## 5. The next reduction

Nature's rulers see growth, and the bare law gives none. For growth, matter would have to shorten faster than the space between. In the bare law every pair that is other may fire, so all places shorten alike. **So the question was: does anything in the register make crowded places shorten faster than empty ones?** `GROWTH.md`: nothing does, for any start.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Ruler.lean`: 6 main theorems and their helping ones, some copied from `Scale.lean`. No gaps, only standard axioms.
- `kept` and `fresh` take two bounds on distances as given. The lower one is `Scale.not_nearer` (run 17, every net). The upper one was by hand in part. It is now in Lean for a row of every length: two ends d steps apart are at most d/2ⁿ + 2 links apart. [Lean: `not_farther_any`]
- `alike` is for rulers in a plain row. A shortest way in any net is a plain row (`START.md`).
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program makes all things of a row of 257 for six rounds.
- Paper, read: C. Romero, "Is Weyl unified theory wrong or incomplete?" (2015), arXiv:1508.03766. I did not read Einstein's own note. That space expands is common knowledge, and I looked up no source for it.

| File | Holds |
|---|---|
| `Ruler.lean` | Sections 1 to 3, and the upper bound for all rows |
| `R1_two_rulers.obl` | Two rulers that are alike inside |
| `read.lean` | The program for the table |
| `gen.sh` | Writes R1 |
