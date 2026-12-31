**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`2409193f…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_content_9.pl`) were run here on `0185e7b8…`; the result matches. First version `b83e1db2…`, corrected by `fix_content.pl` to `fix_content_4.pl`. It was written at Billy's "Force the content". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisContent.lean` (the report's `Content.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `cut_parts` and `growth_parts` are short algebra: their content lies in the premises, which the report argues in words.
- `.obl`: `checks/ellis/obl/fortyninth/` holds `C1_count_unread.obl` and its generator `gen_c1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/between.lean` (read first) was run here with 60, 160 and 240 ticks. At 240 ticks it gives the report's table: along an edge line 1.01, 1.10, 1.42, 2.81, 7.42; along a diagonal 1.01, 1.05, 1.20, 1.77, 3.03; on a row 1.017 at rest and 1.046 at 0.8 of light; 13,219,857 acts between for 144 links in 240 ticks. The speeds along an edge are rounded to even link counts (0.795 and 0.895 in place of 0.8 and 0.9), which is why the 160-tick run gives 9.5 at 0.909.
- Notes from the framework session: "light" in sections 3 and 4 means the speed of long waves on the plain net (`NEWS.md`), 1/√3 link per tick; "rests on" is the reach of one link per tick. That they differ off the diagonals is the known anisotropy of a cubic net. Section 4's "the recipe that carries news has a sharp count" is marked [Mine] by the report. The papers were not read here. Section 3's added [Mine] (on no net that repeats itself in two or more directions do the reach and light agree) holds by the framework session's reading: with finitely many links of bounded length, the reach after t ticks is t times a fixed polytope, up to a bounded edge; the long-wave front is an ellipsoid (a ball when the net is cubic), and no ellipsoid is a polytope.
- Added Dec 31 by `fix_content_9.pl`: counting by waves. The Ellis session's program for it is saved as `checks/ellis/computed/between_2.lean` (its `between.lean`, renamed since an earlier `between.lean` of run 49 is kept). Compiled here with `leanc -O3`, it gives the count over the content 0.9963, 0.9968, 0.9982, 0.9863, 0.9197, 0.0424, 0.2122 for stretches 1, 2, 5, 20, 60, 200, 1000 (own time 60 links), as the report says. Note from the framework session: the clock goes along (0.6, 0.8), a direction of the net's own whole numbers (3, 4, 5); a direction that is not would be a fairer test. The jump from 0.04 at 200 to 0.21 at 1000 shows how much the net's grain shows when own time over stretch is below a link.

# Is the content of a cell a count of its acts?

Agent-written, Dec 30, 2026. Forty-ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 3 and 9.

The question left by `EMPTY.md`: an empty cell may hold something by its content, and nothing forces how much. If content were a count of acts, that might give a ground for "keep each content", and a size for the number. Is it one?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No.** In this formulation content is no count. Three things part the two: the law cannot read a count, a cut changes the count and not the content, and growth changes the content and not the count. [Lean: `count_unread`, `cut_parts`, `growth_parts`; .obl: C1]
2. **On a row it would be yes.** There the count of the acts between two acts is the content, for every clock, however fast it moves. [Lean: `row_reach`, `row_count`, `row_time`]
3. **In three directions that ends.** An act rests on more than light can bring to it. [Lean: `beyond_light`; Program]
4. **And the count would give no size.** In the register it is exact. The size in causal set theory comes from strewing the acts by chance, and that would have to be supplied.
5. **So the number of `EMPTY.md` stays free,** and "keep each content" stays without a ground.

---

## 1. Three things that part them

**The law cannot read a count.** A made thing is its derivation, so it has a count of acts (decision 2). But the law reads meanings, and not derivations (decision 4). Take a, and put b on it twice. That is two acts more, and the meaning is the same. Nothing made with the one or turned by it differs from the other. [.obl: C1] So no reading of the meaning gives the count. [Lean: `count_unread`]

**A cut parts them.** A new place in an empty cell leaves the content as it is, and makes the count larger by one. [Lean: `cut_parts`] `EMPTY.md` had this already: a store for each place is struck by the cut.

**Growth parts them.** In `EXPAND.md` the places stay, and the cells between them grow. If the count is to keep up with the content, then lengths that grow by the factor a need a³ times as many places. [Lean: `growth_parts`] In nature that would be 1.3 thousand million new places for each old one, since the light of the early sky set out. [By hand: 1,091³]

In flat space at rest, with all cells alike, nothing parts them: there are so many acts for each unit of content. But that is no law. It is how the net was laid.

## 2. On a row

Each act on a row is made of its two neighbours one tick before, and of the old one two ticks before (`NEWS.md`). Count the steps to the right, i, and to the left, j.

- One act rests on another just when it is not behind it in either count. [Lean: `row_reach`]
- So between the first act and the act (u, v) there are (u + 1)(v + 1) acts. [Lean: `row_count`]
- A clock that goes evenly from the one to the other has the own time² = 4uv. [Lean: `row_time`]

**So the count goes with the content, and it does not matter how fast the clock moves.** Nothing on the row says who is at rest. [Program, 240 ticks: the count is 1.02 times own time² / 4 at rest, and 1.05 times at 0.8 of the speed of light. The rest is the edge, and goes away with more ticks]

M. Saravani and S. Aslanbeigi (2014) found the like for other rows: there regular nets give the content better than any strewing by chance. They argue that this does not go on in more directions.

## 3. In three directions

I take the plain cubic net. There an act rests on all that is at most as many links away as ticks. Waves go 1/√3 link in each tick.

- What light reaches lies inside that. The two are equal only straight along the diagonals. [Lean: `light_inside`, `only_diagonals`]
- Two links along an edge line in two ticks: the later act rests on the earlier one, and light does not get there. [Lean: `beyond_light`] With 144 links in 240 ticks there are 13 million acts between, and light would come too late. [Program]

So the count between two acts does not go with own time. [Program: count / own time⁴, set to 1 at rest]

| Speed, in parts of light | Along an edge line | Along a diagonal |
|---|---|---|
| 0.2 | 1.01 | 1.01 |
| 0.4 | 1.10 | 1.05 |
| 0.6 | 1.42 | 1.20 |
| 0.8 | 2.8 | 1.8 |
| 0.9 | 7.4 | 3.0 |

(240 ticks. The speeds are rounded to whole even links; the last one along an edge line is 0.895.)

**By such a count one could tell who is at rest, and in which direction the edges lie.** Waves that are long beside a link do not show it.

On another net the numbers are others. But the two agree on no net that repeats itself in two or more directions. Each place has only so many links, so what is reached in many ticks is a body with flat faces and corners. What light reaches is round, or a ball stretched evenly along some lines (an ellipsoid), and it lies inside. On a row there are no corners to have. [Mine]

This does not say that waves outrun light. It says that "rests on" reaches farther than waves do.

Added Dec 31, after a question by the Pusey session: **read by waves, the count does go with the content.** Take as "between" all acts inside the round cone of both ends. In two directions of space, with an own time of 60 links, the count is the content to two parts in 100, also for a clock that is stretched 20 times. It fails when own time over the stretch comes near one link. [Program: `between.lean`] The three reasons of answer 1 stay: the law reads no count, a cut parts the two, and growth does as long as places stay (`VOID.md`).

## 4. No chance, no size

A count that is sure only up to its square root would make the number of an empty cell go up and down by one over the square root of the content. That is how causal set theory gets a size. But where would the chance come from?

- **With waiting there is none.** A thing is its derivation. So what stands between two acts is fixed by the two, in whatever order the acts are done. [Lean: `order_free`] The count is exact.
- **By chance alone** (step 146) each act takes the latest values, and so what it is made of differs from run to run. But then the news smears (`NEWS.md`).

**So of these two recipes, the one that carries news has a sharp count.** [Mine] Then the number would never change, as in `EMPTY.md`, and the count says nothing about its size.

## 5. If one wants the count anyway

That would be another formulation. The two do not go together:

| | Lengths, as in runs 44 to 48 | A count |
|---|---|---|
| Supplied | a length for each edge | no lengths. But a law that reads derivations, against decision 4 |
| A cut | changes nothing | adds one |
| "Length × gap" | follows from the cut | loses that ground |
| Growing space | the places stay | new places all the time |
| The number of an empty cell | never changes | goes up and down, if chance is supplied |

## 6. Beside Ellis, and beside nature

- **Ellis** (2014) sees spacetime as something that "grows and incorporates ever more events". That is like items that are kept. He calls models "based in a discrete spacetime picture" a "promising approach", and names a paper by Sorkin on causal sets for it. I found nothing by him about content as a count, in what I read. That a net shows who is at rest would not trouble him: his own view "specifically introduces a preferred frame".
- **The size.** With one act for each unit of Planck size, one over the square root of the content gives about 1 × 10⁻¹²². Nature has about 3 × 10⁻¹²². [By hand, with the Planck numbers of 2018] That is a strong hint for the count. But the Planck size is put in, chance is put in, and it is put in that the middle value is zero.
- **The test.** S. Das, A. Nasiri and Y. Yazdi (2023) let such a number go up and down by chance in 90,000 runs. Only 16 of them fit the far supernovae better than a number that stays. None of them fits the light of the early sky as well as that. They say that "the most basic models" have difficulty with both.
- So nature decides neither. The constant is under some pressure by the DESI survey (`EMPTY.md`), and the count by the early sky.

## 7. What is not shown

- That no other count goes with content. I took the acts, the places, and the acts between two acts, on the plain net.
- A net laid by chance in the start, on which each place still waits. There the count might be unsure and the news sharp. [Mine]
- Whether a law that reads derivations could give a rule like length × gap.

## 8. The next reduction

Runs 41 to 49 are all about one added formulation. It has grown step by step, and some demands have been dropped on the way. Billy has to decide whether to keep it, and for that the price must stand in one place. **So the question to force is: what is the least that must be added, to have the pull, the news, and a space that grows?** (`PRICE.md`: five things. Where each thing is, lengths, one store, news that never carries less than nothing, and things that go by the lengths.)

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Content.lean`: 10 theorems. No gaps in the proofs, only standard axioms. `cut_parts` and `growth_parts` are one line of sums each: what they say lies in what they are given. `count_unread` is about made things of the form "x is other to y"; C1 has the turn as well.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `between.lean`: 60, 160 and 240 ticks.
- Papers, read in part: M. Saravani and S. Aslanbeigi, "On the causal set-continuum correspondence" (2014), arXiv:1403.6429. M. Ahmed, S. Dodelson, P. B. Greene and R. Sorkin, "Everpresent Λ" (2002), arXiv:astro-ph/0209274. S. Das, A. Nasiri and Y. K. Yazdi, "Aspects of Everpresent Λ (II)" (2023), arXiv:2307.13743. G. F. R. Ellis, "The evolving block universe and the meshing together of times" (2014), arXiv:1407.7243.

| File | Holds |
|---|---|
| `Content.lean` | Sections 1 to 4 |
| `C1_count_unread.obl` | The law cannot see how many acts went into a thing |
| `between.lean` | The program for sections 2 and 3 |
| `gen.sh` | Writes C1 |
