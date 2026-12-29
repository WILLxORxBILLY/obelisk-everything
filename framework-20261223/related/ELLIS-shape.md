**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`44468b56…`). It was written at Billy's third "Force the start net".
- Lean: `checks/EllisShape.lean` (the report's `Shape.lean`; Mathlib v4.15.0). It matches the session's sha256 and compiles here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtyfourth/` holds `S1_plane.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 9 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/grow.lean` (read first) was run here with `lean --run` on rows of 25 (1 and 2 rounds), planes of 9 (1 round) and 7 (2 rounds) and a cube of 5 (1 round): nothing outside the bounds, as reported.
- Limits found by the framework session: `the_count_tells_the_dimension` takes its three bounds as hypotheses (`near` is run 17's `not_nearer`; `far` needs run 17's `not_farther` beyond rows of length a multiple of 2^n and in k directions, by hand; `few` is by hand). For nets that are not plain, the count reads a growth exponent, which need not be a whole number (fractal nets) or need not exist (nets that grow faster than every power); "dimension" then means that exponent. `details_fade` covers differences smaller than 2^n steps only, so section 4's "this is as far as the start net goes" holds for small details, not for differences in the large. Whether any of it enters the chain is Billy's decision.

# The start net: what can be read off, and what cannot

Agent-written, Dec 29, 2026. Thirty-fourth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

Billy asked for the start net again. Two runs have worked on it. `START.md`: the register takes every net. `BRANCH.md`: nature rules out the plain row, and the least that passes has six items. Left open was the **shape in the large**: how many dimensions, and whether anybody could find out.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The number of dimensions is not forced, but it can be read off.** Count the things within L links of one thing. In a net of k dimensions the count grows as the k-th power of L, at every depth. Two nets that give the same counts have the same number of dimensions. [Lean, every k, every depth: `the_count_tells_the_dimension`, on the distances of run 17]
2. **Yes or no is enough for it.** The reader counts things and links. The comparison itself need not count (step 78 is not used).
3. **Nature reads three,** if a ruler counts links and a scale counts things. A ball of twice the size weighs eight times as much. That "if" is a claim about nature, and I have not forced it.
4. **The small details of the start fade.** If two start nets differ in their distances by less than 2ⁿ steps, then after n rounds their numbers of links differ by 4 at most, however far apart two items are. [Lean: `details_fade`]
5. **So the exact start net cannot be forced, and distances will not show it either.** What is left of it is its shape in the large.

---

## 1. Why the count tells the dimension

Take the net whose items are the points of whole numbers in k directions, with neighbours linked. Run 17 (`LEAST.md`) found what n rounds do to it: two items that were D steps apart are now at least D/2ⁿ − 1 and at most D/2ⁿ + 2 links apart. Every distance is divided by the same number.

Now count what lies within L links of one thing.

- *Not too many.* All of it comes from start items within (L + 1) · 2ⁿ steps in each direction. Only a fixed number of things belongs to one start item at a given depth. So the count is at most a fixed number times the k-th power of L.
- *Not too few.* The start items themselves are still there (reading I: items are kept). Those within about (L − 1) · 2ⁿ steps are all counted. So the count is at least a fixed part of the k-th power of L. [Lean, both: `caught`]

Two different powers cannot stay together when L grows. So the count belongs to one k only. The depth does not matter, and the reader need not know it.

**What this takes back.** I said at the end of the last run that a world forgets its dimensions by yes or no, and that perhaps a counting reader would see more. The first half is true only for a *finished* world. An endless start is never finished, so at each depth the dimension can still be read, by yes or no.

## 2. What nature reads

| Measured | Says | What it leans on |
|---|---|---|
| A ball of twice the size, of the same stuff, weighs eight times as much | 3, from grains to mountains | Everyday knowledge. I looked up no source |
| 200,000 galaxies: the number within a distance r "is proportional to r³ within 1 per cent", beyond about 70 to 81 h⁻¹ Mpc | Things fill space evenly, up to about 300 h⁻¹ Mpc | The survey turns redshifts into distances with a model that has three dimensions of space already. The authors say that the result "is not independent of the assumption of the FRW metric" |

So the galaxies do not give the three. They say that nothing new happens in the large. The three comes from the ball. [Mine]

**What must be claimed for this:** a ruler counts links, and a scale counts things. Neither is forced. If a ruler counts something else, the reading falls.

**With `BRANCH.md`:** among the plain nets, the test on three sides already rules out one dimension. The plane passes it: a piece of ten items has an item that joins three sides. [.obl: S1] An endless row with one branch passes too, but it grows as a row does, so the ball rules it out as a shape in the large. [Mine]

## 3. What fades

A start net may have holes, extra links, or a crooked patch. As long as this changes distances by less than 2ⁿ steps, it changes the number of links after n rounds by at most 4. For things a thousand links apart that is less than half a percent. The bound of 4 holds after every later round too.

After ten rounds this covers everything smaller than 1,024 steps.

**What the theorem does not cover.** It is about numbers of links. Things that are few links apart can still show a difference, and so can the pattern of yes and no inside a cell. A reader who sees how each thing was made (`STAND.md`) might see more. I have not looked at that.

## 4. The start net, all runs together

| What is said of the start | Where it comes from | Forced by the register? |
|---|---|---|
| It hangs together | Nature: laboratories agree on i (`REAL.md`, `ONE.md`) | No |
| It branches | Nature: the test on three sides (`BRANCH.md`) | No |
| It has no end, or is very large | Asked for: space and new things must last. N links across last about log₂ N rounds (`LEAST.md`) | No |
| Three dimensions in the large | Nature: the ball, if a ruler counts links | No |
| Everything smaller than 2ⁿ steps | Fades from the distances | It cannot be read from them |

**This is as far as the start net goes.** The register takes every net, so nothing inside it will ever pick one. Nature picks a family: one piece, branching, large, three dimensions. Inside that family distances tell nothing apart, beyond four links. [Mine]

**For Ellis:** his space has three dimensions, and they are put in by hand. Here they are supplied too. What is new is that they are a fact about the start that somebody can still read today.

## 5. The next reduction

Everything in section 2 stands on one claim: a ruler counts links. But a ruler is made of things as well, and all distances shrink by the same factor. **So the question to force is: what does a ruler that is made in the net measure, and does it see the shrinking?**

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Shape.lean`: 4 theorems and one example, no gaps, only standard axioms. The example shows that the conditions can be met: the net itself, before any round.
- **The theorems take the two bounds of run 17 as given.** The lower one is in Lean for every net (`Scale.not_nearer`). The upper one is in Lean for rows whose length is a multiple of 2ⁿ (`Scale.not_farther`), and for other lengths it is by hand (`LEAST.md`, section 2). That a fixed number of things belongs to one start item is by hand too.
- The program tried both bounds on real nets: rows of 25 (1 and 2 rounds), planes of 9 × 9 (1 round) and 7 × 7 (2 rounds), and cubes of side 5 and 7 (1 round). Nothing was outside the bounds.
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- Point 1 is proved for the plain nets of whole-number points. For other nets with the same growth it is by hand.
- Paper, read in part: M. I. Scrimgeour and others, "The WiggleZ Dark Energy Survey: the transition to large-scale cosmic homogeneity" (2012), arXiv:1205.6812.

| File | Holds |
|---|---|
| `Shape.lean` | Sections 1 and 3 |
| `S1_plane.obl` | The plane joins three sides, and 4 steps become 3 links |
| `grow.lean` | The program for the bounds |
| `gen.sh` | Writes S1 |
