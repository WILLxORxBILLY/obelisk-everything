# Why a least price at all?

Agent-written, Jan 1, 2027. Ellis session, eighty-first run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

Run 80 (`../core/README.md`) left one demand under the least gap: **a cut brings the least price.** The price is the sum of squared gaps. Why should anything be least? "All of it" holds nothing back and is never at rest.

All about lengths is in the added formulation, for weak news. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-12-ways.svg) · [Replay](replay.sh)

---

## The answer

1. **Nothing has to be least. The way with the least squares is the mean of all ways.** Say that a gap is a count of alike pieces, and that each piece goes one way or the other. Take all ways that fit what is told and what the law asks. Count each once. Their mean is the way with the least sum of squared gaps, and only that one. [Lean: `mean_is_least`]
2. **Then far does not count, and that is no demand either.** Over all ways two different gaps have nothing to do with each other, however near or far they are. [Lean: `two_readings`] So "only those two", said of prices (run 80), is not needed. Nor is its open number.
3. **The price has a meaning: it is the number of ways.** The fewer ways, the dearer. It adds over the gaps one by one. [Lean: `price_adds`] The more even, the more ways. [Lean: `even_is_commonest`]
4. **So what was three demands and a bridge is now two statements:**
   - **H-pieces:** a gap is a count of alike pieces that go one way or the other, as many for each link.
   - **Each way once:** all ways of settling are there, and each counts once. **Corrected:** I first called this "all of it" (H-all). The framework session is right that it is not. H-all says which pairs of things get compared. This puts one weight on each way, and that is a measure. It is supplied.
5. **It can fail.** A single way is not the mean. It strays from it by about the root of the number of pieces. So each cut brings noise. The old demand had none.

---

## 1. All ways, each once

A **way** says for each piece of each gap which way it goes. N pieces for each of m gaps make 2^(N m) ways. Say that all are there, and that each counts once. (That is supplied. Run 74 forces an even measure only where a law moves things about and can not tell them apart, and no law moves ways about here.)

**Two different gaps have nothing to do with each other.** Sum their product over all ways: it is 0. And each gap has the same mean square, N. [Lean: `two_readings`, every number of gaps and pieces] In the register's own words: to know one piece tells nothing of another. And told that two pieces differ, one still does not know which went which way. [.obl: G7]

Now something is told. The told lengths, the law at the new places, and that gaps come from lengths: all of these are sums of gaps with fixed numbers. (That gaps come from lengths is so to first order: then the identities of the gaps are such sums too. The theorem holds for any such sums, so it does not matter that one counts first and asks for the identities after.) Write A g for what is told of g.

> **Theorem.** Let the mean of all ways that tell t be a sum in t. Then it is the way with the least squares among all that tell t, and the only one. [Lean: `mean_is_least`]

Nothing in it asks for a least. It uses that over all ways different gaps have nothing to do with each other, and that news adds.

**Is the mean a sum in t?** That is "news adds to news". Run 80 found it forced for weak news. For two alike gaps it is so exactly, for any number of pieces. [Lean: `two_alike`] In general it is nearly so:

| Pieces | Told | Mean of all ways is off the least squares by at most |
|---|---|---|
| 4 | 2 | 0.13 % of what is told |
| 10 | 2 | 0.10 % |
| 40 | 4 | 0.03 % |
| 200 | 20 | 0.02 % |
| 1,000 | 100 | 0.02 % |
| 1,000 | 600 (strong) | 0.63 % |

[Program: `allways.lean`, a net of six links, every way counted. The framework session counted another case by itself, g1 + 2 g2 = t: off by 0.48 % with 20 pieces, 0.048 % with 200, 0.005 % with 2,000.]

## 2. The price is a count

The ways in which each gap has a given count are as many as the product of the ways of each gap alone. So less the logarithm of the number of ways is a sum over single gaps. [Lean: `ways_multiply`, `price_adds`] For weak news that sum is the sum of squares over 2 N. [Standard: the bell curve]

So the "price" of run 75 to 80 was the rarity of a way. The commonest way is the cheapest. If two gaps share what is told, each piece handed from the greater to the smaller makes more ways, or as many. [Lean: `even_is_commonest`]

**The squared gap is a count of comparings** (asked by the framework session). Compare each piece of a gap with each piece of the same gap. The square of the gap is N × N, less twice the number of comparings that come out "other". [Lean: `square_is_a_count`, exact, for every N] So the sum of squared gaps is a fixed number less a count. **The least gap is the way in which the most pieces are other to each other.** Each of these comparings reads only its two. So "only those two" reaches the price by what the price is, and not as one more reading. What is taken here is that the pieces of one gap are compared, and not pieces of two gaps. Over all ways the second kind adds up to nothing. [Lean: `two_readings`]

## 3. What is supplied now

| Before (run 80) | Now |
|---|---|
| A cut brings the least price | Comes out |
| "Only those two" for prices | Comes out |
| b / a, an open number | It is 0 |
| News adds, for weak news | Forced (run 80), and used here |
| | **H-pieces:** a gap is a count of alike pieces, one way or the other |
| | **Each way once:** all ways are there, and each counts once. A measure, and not H-all |

**Is H-pieces forced?** Not by the core alone, for the core has no lengths. But the core has only bits. The one way to make a number there is to count. So if a gap is to be anything in the register, it is a count. [Mine] By D7 that is the least that one can add: it makes a gap by construction.

**Why the pieces of gaps, and not of lengths?** Ways that read alike are one way (F21). Moving a place changes lengths and no reading.

**As many pieces for each link:** that is "no names", for links that are alike. Links along an edge and across a face are not alike. So the number of pieces of the one beside the other is open.

## 4. A single way strays

| Pieces | Told | The mean, on one link | A single way strays by |
|---|---|---|---|
| 10 | 6 | 3.8 | 1.7 |
| 40 | 24 | 15.1 | 3.2 |
| 200 | 120 | 75.6 | 7.1 |
| 1,000 | 600 | 378 | 15.9 |

[Program] It goes as the root of the number of pieces, about half of it here. Beside what is told it gets smaller with more pieces.

So with this ground a cut is not quiet. On top of the least gap each new link gets a small gap by itself. **That is a test.** The least gap as a bare demand has no such noise.

**How many pieces must there be?** A rough count. [Mine, with known numbers from memory]
- If all N pieces go one way, the gap is about a full turn. Then a single gap strays by about 1 / √N of a turn.
- Gaps that stray are short news, and short news weighs. By Einstein's law the weight of empty space must not be more than what is seen. That asks for √N of at least (size of the seen space) / (size of the newest cells).
- With cells of the Planck length that is about 10⁶¹. So N is about 10¹²² or more.
- **By the law that Ellis argues for, which leaves contents alone, this weight is not seen** (`../../related/ELLIS-void.md`). Then only the shaking itself can be looked for.

## 5. What is not shown

- That a gap is a count of pieces. It is the one new statement.
- What the pieces are.
- That each way counts once. (Run 106, `../once/README.md`: for a step this is the same as "a step is one act". And with three directions in one cell it follows, if each step is a single step again after a round.) If the pieces were things of the register, "each way once" might become "each thing once". That is the way in for the next run.
- That the world follows the mean. If all ways are there, one who sees one way sees the mean and a stray. Which way one sees is not said here. That is the same open question as in the framework session's audit: which class of things an experience reads.
- That the mean is a sum in t, for a general net and strong news. It is off a little (section 1).
- All is for weak news, to first order, in the added formulation. The lengths and their law are not derived.
- The rough count in section 4 is an estimate, and not a result.

## 6. The next reduction

**What are the pieces?** They must be many, alike, and go one of two ways. The core has one thing of that kind: **the sign of a ring.** A set of held things that adds up to nothing has a sign, plus or minus, and there a sign is a fact (steps 286 and 298). And run 79 found that a bend is known only to one who goes all the way round a link. **Is a gap the count of the signs of the rings round its link?** That is the question to force now. It takes in "who goes round?".

## 7. How it was checked

- `Ways.lean`: 11 theorems with the helpers, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms.
- `G7.obl`: 6 judgments, all satisfied, and each one turned round alone is refused.
- `allways.lean`: every way is counted, up to 1,000 pieces for each link.
- `atlas.html` works without a net, and counts all ways by itself. `page.mjs` stops if its count is not that of the program. `check_page.mjs` moves every control: 14 checks.

| File | Holds |
|---|---|
| `Ways.lean`, `Ways.log` | Sections 1 and 2 |
| `G7.obl`, `ways_obl.awk` | To know one piece tells nothing of another |
| `allways.lean`, `allways.log` | The tables |
| `count.js`, `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-12-ways.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
