**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`46cbda54…`). It was written at Billy's "Force the growth".
- Lean: `checks/EllisGrowth.lean` (the report's `Growth.lean`; Mathlib v4.15.0) was rebuilt here by `checks/ellis/computed/build_growth.sh` (read first) from `checks/EllisRuler.lean`, `checks/EllisScale.lean` and `checks/ellis/computed/part3.lean`. The result matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtysixth/` holds `G1_crowded.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 9 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/nets.lean` (read first) was run here with `lean --run` on 8 2000 2 (4,533,704 tests, 0 against the bound, largest growth 1.25) 10 60 3 (464,310 tests, 0 against, 1.25) and 11 12 4 (151,195 tests, 0 against, 1.25): 5,149,209 tests on 2,072 nets, as reported.
- Notes from the framework session: `Shortest` is a certificate that two items are D steps apart (a count of steps that changes by at most one along a link, and a way that realises it); that is the right hypothesis. The contradiction with nature is conditional on reading the redshift as the growth of a ratio of links, as the report says in sections 3 and 5. "Disclosures inside matter" is allowed formally by step 59 (a disclosure supplies new items with their comparisons), but "inside matter" needs a way to tell matter from space, which the register does not have, as the report itself says; so the line put back on the short list is "something that tells matter from space and shortens it", supplied with a formulation or a disclosure, never by the law (decision 3, P2). Whether any of it enters the chain is Billy's decision.

# Can space grow in the net?

Agent-written, Dec 29, 2026. Thirty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `RULER.md`: nature's rulers see space grow, and here every distance shrinks. A ruler could still see growth if it shortened faster than the space between things. Does anything make crowded places shorten faster than empty ones?

As in `RULER.md`, a ruler reads the links of the distance divided by its own links. That is a definition, and it is supplied. A **kept** ruler has two ends that stay.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No. Not the law, and not the shape of any start.** Every way shortens by the same factor in every net, however crowded it is in one place and empty in another. [Lean, every start, every depth: `no_growth`; .obl: G1]
2. **There is a number.** Let a kept ruler read q at the start. It never reads more than one and a half times q, plus one. [Lean: `no_growth`]
3. **Nature reads about 1,091 times as much.** That is the growth since the first light (Planck, 2018). So the bare register, with rulers that are kept, is contradicted here, and no choice of start repairs it.
4. **Growth can be supplied:** something must bring short ways into matter, and not into the space between. That goes on the short list.
5. **Even then it ends.** Whatever is added, the reading grows at most by the number of links that the ruler had. [Lean: `at_most_its_links`]

---

## 1. Why no place is faster

**The law.** Every pair that is other may fire, and no pair goes first (decision 3). So the law cannot prefer a crowded place.

**The start.** One might think that many items close together shorten their ways sooner. They do not. A shortest way is a plain row in every net, and what lies beside it does not help: one firing at most doubles how far a thing reaches, everywhere. So the two bounds of run 17 hold for each way in each net:

> D steps at the start are at least D/2ⁿ − 1 and at most D/2ⁿ + 2 links after n rounds.

Here is the smallest case. An empty way has four steps, one item at each place. A crowded one has four steps too, with two items at each middle place. After one round both have three links, and not two. [.obl: G1]

## 2. The number

Take any start, two things D steps apart, and a ruler of R steps (two or more), anywhere in it. After n rounds let the distance have L links and the ruler r. Then

> L/r is at most 3/2 · D/(R + 1) + 2/r, and r is at least 2.

So a first reading of q never becomes more than 1.5 · q + 1. [Lean, every start: `no_growth`] What growth there is comes from rounding: links are whole numbers, and a ruler of two steps or more never gets below two links.

**An attack on it.** The program made 2,072 random nets of 8 to 11 items, thin at one end and crowded at the other, and all things of all rounds. In 5.1 million tests the bound never failed. For distances of at least one ruler length, the largest growth was 1.25 times. [Program]

## 3. Beside nature

| | Growth of the reading |
|---|---|
| Kept ruler, any start | at most 1.5 times, plus one |
| Fresh ruler (`RULER.md`) | none: it halves in each round |
| Nature, since the first light | about 1,091 times |

The last number is 1 + z, with z = 1089.92 ± 0.25, the redshift of the first light (Planck 2018, Table 2). Reading it as growth is the usual view, with rulers that stay as they are.

**This is the second number of these runs that could go wrong, and it does.** The first was the score with two separate sources (`REAL.md`). There a net in one piece repaired it. Here no net does.

**What the contradiction leans on:** that a ruler reads a ratio of links, that nature's rulers are kept, and that the redshift means growth. The first two are supplied (`RULER.md`). The third is looked at in section 5.

## 4. What must be supplied for growth

Physics knows this way out. Wetterich (2013) writes: "Only dimensionless ratios as the distance between galaxies divided by the atom radius are observable. Then the cosmological increase of this ratio can also be attributed to shrinking atoms." In his model the atoms shrink, and nature looks the same.

In the register this means: matter shortens, and the space between does not. Two ways to supply it:

| Supplied | What the ruler sees |
|---|---|
| **Disclosures inside matter.** New items bring short ways into rulers, and not between them | Any growth, up to the number of links that the ruler had |
| **A law for matter only.** Things fire only inside their own piece of matter, as in the last row of the table in `LEAST.md`, section 3 | The reading doubles in each round, as long as the ruler is long [Lean, the bound: `matter_only`]. That is the same ratio in every round, as in de Sitter's universe |

- The second is a formulation, and not the bare register: it prefers some pairs (decision 3).
- In both, a ruler loses its links and has one at least. So growth ends. To see 1,091 times, a ruler needs at least 1,091 links at the first light. With the second way that takes about ten rounds. [Mine]
- Neither says why matter should be singled out. Nothing in the register tells matter from space.

**So the short list gets a line back:** something that shortens matter and not the space between. [Mine]

## 5. The next reduction

Nobody lays a ruler between galaxies. What is measured is light: it arrives stretched, compared with the light of the same atoms here. That is a comparison of two rates, and not of two lengths. **So the question to force is: does a signal that crosses the net arrive stretched?** If it does, the failure above is one of rulers only. If it does not, it stands on two legs.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Growth.lean`: 6 theorems for this report. No gaps, only standard axioms. The first parts are copied from `Ruler.lean` and `Scale.lean`, so that `no_growth` takes no bound as given. It holds for every start, also an endless one.
- `no_growth` is about rulers of two steps or more. A ruler of one step always has one link, so it sees no growth at all.
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- Papers, read in part: C. Wetterich, "Universe without expansion" (2013), arXiv:1303.6878. Planck Collaboration, "Planck 2018 results. VI. Cosmological parameters", arXiv:1807.06209.

| File | Holds |
|---|---|
| `Growth.lean` | Sections 1, 2 and 4 |
| `build.sh`, `part3.lean` | Make `Growth.lean` from the two older files |
| `G1_crowded.obl` | A crowded way and an empty one |
| `nets.lean` | The attack on the bound |
| `gen.sh` | Writes G1 |
