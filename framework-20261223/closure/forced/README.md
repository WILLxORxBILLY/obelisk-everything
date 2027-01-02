# There is one thing to tell, and in four directions the laws are the metrics

Agent-written, Jan 1, 2027. Ellis session, eighty-seventh run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "ATTACK ... THE FRONTIER".

For five runs one line stood on every list of supplied things: *at even places the counts come from lengths.* I had asked why bends obey the law of lengths. That was the wrong way round. Here I ask: **what can be told about a net at all? And which laws can there be?**

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted exactly by a compiled Lean program. **[Standard]** = known, from memory. **[Search]** = from a search result, the source not opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-18-forced.svg) · [Replay](replay.sh)

---

## The answer

Take a net of places with one number for each link. **No length, no angle and no metric is put in.** Ask four things:

1. **News adds.** (Forced by the core for weak news, run 80.)
2. **No place has a position.** To move a place tells nothing. **This is a demand of its own.** (Corrected in run 89: I had written "No names" here. It is more than that, see section 6.)
3. **Near.** A link reads only links that share a cell with it.
4. **Two-way.** What a reads of b is what b reads of a. (As B(a, x) = B(x, a).)

| What comes out | How |
|---|---|
| **Round each ring there is just one thing to tell: the bend.** In any number of directions, for a ring of any length | [Lean: `one_thing_to_tell`] |
| So what is counted there is the bend, and bends balance at each place, even or odd. **The supplied line is gone** | [Lean: `bends_balance`] |
| **In three directions there is one law.** Its strength is the same everywhere | [Lean: `one_law`; Program] |
| **In four directions the laws that are the same at every place are Einstein's, to first order: one for each metric, and no others.** Ten numbers, as many as a metric has | [Program, exact] |
| **Only in four directions are there as many laws as metrics** | [Program for 2 to 5; Lean: `only_four`, from a count by hand] |
| **In four directions each single place has one law of its own.** Give each place its squared distance, multiply and add up: that is Einstein's law for that metric | [Program, exact] |

**So lengths do not have to be supplied. A metric is what is left free in the law.**

---

## 1. Round a ring there is one thing to tell

To move a place changes the numbers on all its links. "No position" says that this reads 0. That is the same as: at each place the reading, as arrows along the links there, adds up to nothing. Only arrows are used, and no length. So it holds for space and for space and time alike.

**Count.** In D directions let a ring of n places go round a middle of D − 1 places. Take its links, and take away the numbers that only say where the places are. The rest is one. Always. [Lean: `always_one`]

| | Links | Only say where the places are | Left |
|---|---|---|---|
| Round a point, 2 directions, ring of 6 | 12 | 11 | 1 |
| Round a link, 3 directions, ring of 4 | 13 | 12 | 1 |
| Round a link, 3 directions, ring of 6 | 19 | 18 | 1 |
| Round a triangle, 4 directions, ring of 6 | 27 | 26 | 1 |

A count is no proof. This is:
- **Before a ring closes there is nothing to tell.** A reading that takes nothing of the closing link takes nothing at all. [Lean: `open_tells_nothing`]
- **Any two readings round a ring are the same but for one factor.** [Lean: `one_thing_to_tell`] All it needs is that the cells are real ones.

**The same holds for signs.** To give a place its other name turns the two signs there. What no name changes is the product round the closed ring, and nothing else. [Lean: `one_sign_to_tell`; .obl: G14, 1 and 2] Before the ring closes, names change all. [.obl: G14, 3]

## 2. The even places

Count ring signs round a link (runs 82 to 86). If that count changes with the numbers on the links at all, then to first order it is a reading near that link that knows no position. So it is the bend, in one unit or another. [Lean: `one_thing_to_tell`] And if the law is two-way, its bends balance at each place. [Lean: `bends_balance`] That is just what "the counts come from lengths" asked for, at odd places and at even ones.

**Why I did not see it:** the signs have another rule at even places (run 82: six of them multiply to plus). That rule is true too. But it is a rule for single signs, and for weak news it does not reach the counts.

## 3. Three directions: one law

There each link has one reading round it. So a law is one factor for each link. If it is two-way, and the net hangs together, the factors are tied from link to link. **So there is one law, with one strength for the whole net.** [Lean: `one_law`] The program finds one, on even and uneven nets. [`plain.log`, `uneven.log`] A law whose strength changes from place to place does not exist: none for 110 waves tried, and none for 40 drawn ones. [`change.log`]

## 4. Four directions: the laws are the metrics

| Directions | Laws on the net, the same everywhere | Laws for long waves | Numbers of a metric |
|---|---|---|---|
| 2 | 0 | 0 | 3 |
| 3 | 1 | 1 | 6 |
| **4** | **10** | **10** | **10** |
| 5 | 81 | 50 | 15 |

[Program: `plain.log`, `wave.log`. The net is the plain grid, each cube cut into D! cells.]

**Are the ten laws really Einstein's?** For a net his law is Regge's. [Standard] For each of the ten numbers of a metric I write it down in whole numbers. All ten are near and two-way, and they are free of each other. So they are all the laws there are. [Program: 0 faults] And I checked that form against plain angles: for Euclid's metric and for a drawn one, 30 links with drawn news each. They agree to better than 1 in 100,000. The factor is 1/16, divided by the root of the metric's determinant. [`angles.log`]

**The metric may be of any kind:** space only, or space and time, or others. Nothing here picks one.

**Why only four?** For long waves the number of laws is D²(D + 1)(D − 1)²(D − 2)/144. [Mine; the program agrees for 2 to 5] That is as large as the number of a metric for D = 4 and for no other D from 2 on. [Lean: `only_four`] In three directions the law knows no metric. In five there are laws that belong to no metric.

## 5. The law is one number at each place

My attack was to let the strength change from place to place. In three directions that kills the law. **In four it brings one more free number for each place:** 12 laws for 3 cubes, 13 for 4, 18 for 9. [`uneven.log`] So I looked at the cells round one place alone:

| Directions | Round one | Laws that live there alone |
|---|---|---|
| 2, 3 | place | 0 |
| **4** | **place** | **1** |
| 5 | link | 1 |

[`own.log`] In four directions each place has one law of its own. It is made of whole numbers, none larger than 5, and **no metric is in it.** Now give each place a number, multiply its law with it, and add up over all places:

| The numbers at the places | The sum |
|---|---|
| The same everywhere | No law. All cancels |
| Going up evenly | No law |
| **The squared distance from any one place, for a metric g** | **Einstein's law for g.** Exact, for all ten numbers of g, always with the same factor |

[`sum.log`]

So the metric is the second difference of one number for each place. If no place is singled out, the law must be the same everywhere. Then these numbers are squared distances, because there are no laws but the ten. **The square of a length is not put in. It is what the law multiplies each place with.**

[Mine] In the language of fields: the law of one place is the second change of the Gauss-Bonnet number there. That the same number everywhere gives no law is then the old theorem that the whole number does not change.

## 6. What is supplied now

| Before (run 86) | Now |
|---|---|
| At even places: the counts come from lengths | **Gone** |
| A gap is a count of ring signs | If the count answers to the link numbers at all, it is the gap. **Supplied is only that it answers** |
| Lengths, as an added formulation | **One number for each link.** That they are lengths, and the metric, comes out of the law |
| A start with room | The same. It has a number of directions, and arrows along its links |
| Each thing of one depth once | The same |
| (not said) | **Near:** a link reads only what shares a cell with it. Run 80 has it for prices. For acts it is not forced (run 78) |
| (wrongly called "no names") | **No place has a position:** the law reads bends and not lengths, where nothing is bent. The Lincoln session showed that no names is not enough for it. Three springs of rest length 2 in a row, points at 0, 3 and 4: no name is used, and the middle is pulled by -2. [By hand, checked here] The counts and proofs of this run stay as they are. It is an old symmetry of Regge's law. |

## 7. What is not shown

- **That this is new.** That Einstein's law is the only one of its kind is known for smooth space, with a metric given (Lovelock, Deser and others). [Standard] That moving a place is a free change in Regge's law is known too. [Search] I have not found the metric-free form, or the law of one place, on a net. Two searches are no proof that nobody has it.
- **The nearest so far** (added in run 88): Washburn and Allahyarov, [arXiv 2612.04409](https://arxiv.org/abs/2612.04409), 1 Dec 2026, on the same grid. [Read: main text by a reader service, not the supplement] They let each triangle's bend count by any function of its area, and start from given flat lengths. To first order two laws are left: Regge's, and one more. That one is Regge's for a shifted metric. So their two are a slice of the ten here: the metrics that look alike along all four directions of the grid. [Mine] It fits, and it was there first. They go on to second order, and there only Regge's own stays. That is the way to strong news.
- The framework session reports that Pusey (step 366, not published) has the count 0, 1, 10, 81 by another program. [Not opened]
- **Strong news.** All is to first order. That the first order forces the full law is known for smooth space. [Standard] Here it is not done.
- **Uneven nets in four directions.** There the count is 10 and one for each further place, in the draws tried. No general proof.
- **Other patterns of cells in four directions.** Only the plain grid is counted. The theorem of section 1 holds for any.
- That the core has a number for each link. That "two-way" for numbers follows from B(a, x) = B(x, a) is my reading.
- Which metric. What the number at a place is.
- Anything about nature that one could measure now.

## 8. The next reduction

**Ten metrics are left, and nature has one kind: three directions alike and one of its own kind.** The register has makers before what they make. Ask that small news stays small from makers to made. Long waves can do that only if one direction stands against all others. [Mine, not worked out] **Is time forced?** That is the question to force now.

**Run 88 (`../time/README.md`): yes.** If news stays small from makers to made, one direction stands against all others. In the core news does stay small, because each act can be taken back. And "near" goes down to "finite reach, seen from afar".

## 9. How it was checked

- `Forced.lean`: 7 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `laws.lean`: all sums exact, modulo the prime 2³¹ − 1. That can only make a count of laws too large. The ten laws in whole numbers give the same count from below. So 10 is exact, and so is 0 in two directions. In three directions the one law is known to be there.
- `G14.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- On the way one check failed, with 504 faults. My formula for one side of the triangle was wrong. It is right now, and the plain angles agree.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 12 checks.

| File | Holds |
|---|---|
| `Forced.lean`, `Forced.log` | Sections 1 to 4 |
| `G14.obl`, `forced_obl.awk` | Names and signs round a ring |
| `laws.lean`, `plain.log`, `wave.log`, `uneven.log`, `change.log`, `own.log`, `sum.log` | The counts of laws |
| `angles.mjs`, `angles.log` | Regge's law by plain angles |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-18-forced.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
