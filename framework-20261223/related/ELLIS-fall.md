**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`04f5d337…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_fall.pl` and `fix_fall_2.pl`) were run here on `138748e6…`; the result matches. It was written at Billy's "Force the fall-off". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisFall.lean` (the report's `Fall.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortysecond/` holds `F1_six_neighbours.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 8 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/solve.lean` (read first) was run here for 1 direction (step 0.500, power 0.00) and 2 directions (step × (d + ½) = 0.1593, power 1.000 from 16 to 32), as reported.
- Notes from the framework session: "only ratios are seen" holds as a demand because the chances of steps 132 and 146 are ratios, so slowing every rate alike changes no chance; a number F at each place is a new kind of thing in the record, as the report says; the shell count d^(k−1) is standard for the plain net (the discrete Green's function falls as 1/(4π r) in three directions), not proved here. Whether any of it enters the chain is Billy's decision.

# How must the pull fall off with distance?

Agent-written, Dec 30, 2026. Forty-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `THIRD.md`: a law that reads how many things are near can slow all clocks alike. It had two loose ends, one number and a reach. How must the pull of a near thing fall off?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say.

F is a number at each place. It says how slow the clocks are there: a clock at p goes at the rate exp(−F(p)). So F adds up when crowds multiply their factors (`THIRD.md`, section 4).

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = solved by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No fall-off need be put in. The net fixes it.** Let each place read only its neighbours, favour none of them, and read nothing that nobody can see. Then F at a place is the mean of F at its neighbours, except where there is matter. [Lean: `rule_forced`, `mean_iff`] With that rule there is only one F for given matter. [Lean: `only_one`]
2. **In three dimensions that is nature's law.** The pull falls with the square of the distance, and F as 1/d. [Program; the reason is Lean: `flow`] The three is the one that `SHAPE.md` reads off with a ball.
3. **What is even all round does nothing.** [Lean: `even_round`] And in a closed net only what is more or less than the mean can pull. [Lean: `closed_net`]
4. **A reach is ruled out.** "Near stops at L links" would read more than the neighbours, and a pull that dies out faster than a power would tell one distance from the others.
5. **So gravity for clocks costs less than I said:** places, a number at each of them, passed from neighbour to neighbour, and one strength. Before, it was a neighbourhood, a strength and a fall-off.

---

## 1. The rule

What is asked of the law [Mine]:

- **Crowds add up.** That was the premise of `one_number`.
- **A place reads only what it is linked with.** In the net all else comes by way of links. In the net of three directions a place has six neighbours, silent to each other, and what lies two steps away is silent to it. [.obl: F1]
- **No neighbour is favoured.**
- **Only ratios are seen.** Two clocks can be compared. If all clocks everywhere go at half the pace, nobody can tell. The chances of steps 132 and 146 are ratios: slow every ready act by one factor, and no chance changes, and nothing that anyone can count. So to add one number to F everywhere must change nothing.

From the first three: where there is no matter, F(p) is some number s times the sum of F over the neighbours. From the last: s is one over the number of neighbours. [Lean: `rule_forced`] So F(p) is their mean. Where there is matter, F(p) stands out from the mean, and by how much is the matter there, times the strength.

Physics knows this rule as Laplace's and Poisson's equation, written for a net. The mathematics is old. What is mine is only that these four demands lead there from the last run.

## 2. Why the square

Add up the matter in any part of the net. It equals what flows out over the links that leave this part, where the flow over a link is the difference of F. [Lean, every net: `flow`] So the flow through every closed shell round a piece of matter is the same, near or far.

In three directions the number of links through a shell at distance d grows as d². So the flow for each link falls as 1/d². In k directions it is 1/d to the power k − 1.

The test: one piece of matter in the middle of a box, and the rule solved. [Program]

| Directions | The step of F falls with the power, for d from 4 to 8 | from 8 to 16 | Step times (d + ½) to the power k − 1, at d = 16 | The exact value for a smooth space |
|---|---|---|---|---|
| 1 | 0.00 | 0.00 | 0.500 | 0.5 |
| 2 | 1.02 | 1.00 | 0.159 | 1/(2π) = 0.159 |
| 3 | 2.08 | 2.01 | 0.080 | 1/(4π) = 0.080 |

**So the inverse square comes from two things: the rule of neighbours, and three dimensions.**

## 3. The same after each round

In each round all distances halve (`LEAST.md`). A fall-off that looks the same after that, up to one factor, is a power along the doublings, and between two powers elsewhere. [Lean: `halving_gives_a_power`, `between`] Which power, this does not say. The rule of neighbours says it. The two agree: 1/d is a power. A reach of L links is not.

## 4. Even things do nothing

Two results that nature shares:

- **Inside an even shell nothing differs.** If F is the same on all of the outside, and there is no matter inside, then F is that same number inside. [Lean: `even_round`] Newton knew this of a hollow ball.
- **A closed net has no F for matter that is all of one sign.** All matter together must add up to nothing. [Lean: `closed_net`] So only what is more than the mean at some places, and less at others, can count as matter. A crowd that is the same everywhere does nothing.

**This corrects `THIRD.md`, section 5.** There I said that all clocks would get slower as more and more things are made everywhere. With this rule they do not: what grows evenly does not count. So this law neither stretches nor squeezes the light of far sources. Line 5 of the short list stays open, for another reason than I gave.

## 5. Beside nature, and beside Ellis

**Nature.** Lee and others (2020) tested the inverse square between 52 µm and 3.0 mm: "Newtonian gravity gave an excellent fit to our data". A pull of the strength of gravity that dies out must have a range below 38.6 µm. In the net such a pull would need a rule in which an even F is not allowed, and `rule_forced` shuts that out.

**Ellis** met the even part long ago. In "Cosmology and Local Physics" (2001) he adds up the pull of all matter in an even universe without end, "and then it diverges!" What one does in practice is this: "one renormalizes by omitting the divergent integral due to a uniform background, and only calculates the remnant effect due to inhomogeneities superimposed on this uniform background". Here, in a closed net, that is not a trick. It is forced. **This is a close match, given the added rule.** [Mine]

## 6. What it costs now

| | `THIRD.md` | Now |
|---|---|---|
| What the law sees | all things within a reach | the neighbours |
| Fall-off | free, a number for each distance | **fixed by the net** |
| Strength | one number | one number |
| New in the record | nothing | **a number F at each place** |

- **First, places.** The register has items and made things. It has no places that stay and carry something.
- Then the number F at each place. That is a new kind of thing as well: the register has meanings and derivations, and no numbers. So this is a real addition, and it goes against decision 3.
- What counts as matter is still a choice. "More things here than on the mean" is the nearest one. [Mine]
- How a made thing gets its F is not settled. The simplest: a clock has the F of the place that it was made from. [Mine]

## 7. The next reduction

The rule says what F is, all at once, over the whole net. But in the net all things come by acts, one step at a time. In nature a change of matter is not felt at once either: the news goes at the speed of light. **So the question to force is: when matter moves, how does the news of it travel?** (`NEWS.md`: as a wave with one speed, if each place waits for its neighbours. But a wave of one number is not the kind that nature has. So the F of this report can only be a part of gravity.)

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Fall.lean`: 7 main theorems and their helping ones. No gaps, only standard axioms. `flow` holds for every net and every finite part of it. `only_one` and `even_round` ask that a way leads from each place of the part to its outside.
- That F falls as 1/(4πd) far out, and equally in all directions, is known for the plain net of three directions: see formula 1.28 of E. Michta and G. Slade, "Asymptotic behaviour of the lattice Green function" (2021), arXiv:2101.04717, read in part. (Theirs is six times mine, since they divide the rule by the six neighbours.) I did not prove it in Lean. `SHAPE.md` has the count of all places within a distance.
- One `.obl` file, 8 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program: boxes with 60, 150 and 48 steps from the middle to the edge, for 1, 2 and 3 directions, solved until nothing moved by more than 10⁻¹⁰. Farther out, at d = 32, the edge of the box is felt: there the power is 1.91 in three directions.
- Papers: J. G. Lee and others, "New Test of the Gravitational 1/r² Law at Separations down to 52 µm" (2020), arXiv:2002.11761, read. G. F. R. Ellis, "Cosmology and Local Physics" (2001), arXiv:gr-qc/0102017, read in part.

| File | Holds |
|---|---|
| `Fall.lean` | Sections 1 to 4 |
| `F1_six_neighbours.obl` | What a place in the net of three directions reads |
| `solve.lean` | The program for the table |
| `gen.sh` | Writes F1 |
