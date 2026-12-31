**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`0e6a9734…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_expand_9.pl`) were run here on `2ca9e459…`; the result matches. It was written at Billy's "Force the expansion". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisExpand.lean` (the report's `Expand.lean`; Mathlib v4.15.0, stands alone). It is the second version (`c081b89e…`), made here from `fe800dbd…` by `checks/ellis/computed/fix_expand_lean.pl` (read first); it adds `no_rest_at_all` (no closed net with matter rests, whatever its shape). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `friedmann` takes the gap of a fine curved space as given, as the report says. Updated Dec 31: the file is now `4d7a71e9…`, made here from `c081b89e…` by `checks/ellis/computed/fix_expand_lean_2.pl` (read first); it matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only); the session's `fix_expand_lean.pl` of Dec 31, saved under this name since an earlier `fix_expand_lean.pl` is kept; `slows` and `stretched` now need the law near one time only (the earlier form asked it at all times, which a closed space that falls back does not meet).
- `.obl`: `checks/ellis/obl/fortyseventh/` holds `G1_ring_of_four.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 8 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/blocks.lean` (read first) was run here with 100 ticks per length: the angle from the corners equals the formula; 600 cells with matter in the middle give 0.228, 0.333, 0.647 at sizes 0.95, 0.9, 0.7 (Friedmann 0.229, 0.333, 0.655); smallest sizes 0.68, 0.53, 0.18 (middle) and 1.0, 0.989, 0.274 (places) for 5, 16, 600 cells. These agree with the report's table to within the tick resolution; the 400-tick run was not repeated here.
- Notes from the framework session: the closed spaces of 5, 16 and 600 cells and the Collins–Williams angle are known (the report says so); `no_rest` changes all edges together. Whether any of it enters the chain is Billy's decision.

# Does a closed space of cells grow?

Agent-written, Dec 30, 2026. Forty-seventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 2, 3, 4, 8 and 10.

The question left by `TICK.md`: there is now one rule for edges and ticks, area × gap. In run 13 (`MEET.md`) sixteen cells closed up like a sphere. Does such a space grow by this rule? And does that stretch the light from far away, as line 5 of the short list asks?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say. In the bare register nothing grows: `RULER.md` and `GROWTH.md` stand.

Here pulls need not be weak, and ticks count with the opposite sign, as `TICK.md` found.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A closed space with matter cannot stand still.** It grows, or it shrinks. That holds for every closed net, and not only for equal cells. [Lean: `no_rest_at_all`]
2. **In fine cells the rule is Friedmann's law,** the law of growing space on which Ellis's own models rest. Growth opens the gaps, just as the curving of space does. [Lean: `growth_is_gap`, `friedmann`; one step is Standard]
3. **Run tick by tick from area × gap alone, 600 cells keep to that law** within 1 percent near the largest size, and 3 percent at half of it. [Program]
4. **Light arrives stretched by just the factor by which space has grown.** [Lean: `stretched`] So line 5 follows from line 6, given a start.
5. **The sixteen cells of run 13 are too few.** They hardly can change their size. [Lean: `smallest`; Program]
6. **Such growth always slows down.** [Lean: `slows`] **Nature's speeds up.** So something is missing. (`EMPTY.md`: what empty cells hold. Nothing forces that it is nothing.)

---

## 1. One cell that grows

Take a cell with equal edges. While the edge gets longer, the walls go outward. In four directions each wall then leans over, and the angle between two walls gets smaller. If the edge grows by x in each tick, the cosine of the angle is (8 + x²)/(24 − x²). [Lean: `wall_angle`, `cell_numbers`; Program: the same from the corners of the block] This is the angle that Collins and Williams used in 1973 (as given by Liu and Williams 2016).

So all angles round an edge get smaller, and **the gap opens.** It cannot open without end: no angle goes below a sixth of a turn, as long as the lines of the places are ticks. [Lean: `angle_range`]

## 2. The whole space

- **Three, four or five equal cells round each edge close up. Six or more do not.** [Lean: `closes`, `opens`] The first three spaces have 5, 16 and 600 cells (known).
- In run 13 there are four round each edge. [.obl: G1] So its space is the one of 16.
- **No rest.** At rest the store is: number of edges × length × gap, less the matter. If all edges get longer by a little, it changes, for there is a gap. So no size is at rest. [Lean: `no_rest`]

That is for spaces in which all edges are alike. A review asked whether a space with unlike edges could rest. **It cannot, whatever its shape and whatever the paces of its clocks.** Make all lengths longer by one factor: the gaps stay, since angles are ratios. At rest that must cost nothing, so all edges together (pace × length × gap) add up to nothing. Now let all clocks go faster by one factor. At rest that too must cost nothing, so the same sum is equal to the matter. Both can hold only if there is no matter. [Lean, every closed net: `no_rest_at_all`]

 Einstein found in 1917 that his own law did not let a world with matter stand still, and he added a term for that. [From general knowledge]

The rule for the ticks says: number of edges × length × gap, times a factor for the speed, equals the matter. That fixes how fast the space changes at each size. The rule for the edges then holds as well. [Program: to about one part in a thousand or better in the runs of 16 cells and 600 cells with matter in the middle]

## 3. Fine cells: Friedmann's law

When the edge changes slowly beside a tick, the gap opens by the square of the speed, divided by 12√2, for each cell round the edge. [Lean: `growth_is_gap`] And a space at rest that is curved like a sphere of radius a has the gap: length²/a², divided by the same 12√2, for each cell. [Standard: it is the step by which Regge's rule goes over into Einstein's, a gap is curving times the content that belongs to the edge. For 600 cells it gives 0.126, and the true gap is 0.128]

**So growing and curving count alike.** Put together: a (1 + a′²) is one number, fixed by the matter. [Lean: `friedmann`] With a′ the speed of the radius. That is the law of A. Friedmann for matter without pressure.

The test. A closed space starts at its largest size, and is followed tick by tick from area × gap alone, with all angles taken from the corners of the blocks. The matter sits in the middle of the cells. How fast does the radius change? [Program]

| Size, in parts of the largest | 600 cells | 16 cells | 5 cells | Friedmann |
|---|---|---|---|---|
| 0.95 | 0.228 | 0.212 | 0.194 | 0.229 |
| 0.9 | 0.331 | 0.307 | 0.273 | 0.333 |
| 0.7 | 0.645 | 0.563 | 0.485 | 0.655 |
| 0.5 | 0.974 | – | – | 1.000 |
| 0.3 | 1.444 | – | – | 1.528 |
| 0.2 | 1.827 | – | – | 2.000 |

(It shrinks from there. The law can be undone, so the same numbers hold for growing.)

## 4. Too few cells

A net of few cells cannot be small. The gap cannot open without end, so there is a smallest size. [Lean, for matter at the places: `smallest`]

| Cells | Smallest size, matter in the middle of the cells | Matter at the places |
|---|---|---|
| 5 | 0.67 of the largest | cannot get smaller at all |
| **16** | **0.53** | **0.986** |
| 600 | 0.10 | 0.28 |

[Program; the 0.10 by the formula] For 600 cells with matter at the places A. De Felice and E. Fabri (2000) found that the run stops at about 1/4.

- **In this formulation matter rests at the places** (`FALL.md`). So the sixteen cells of run 13 could change their size by little more than 1 percent. That is no growing universe.
- Liu and Williams (2016) found why it matters where the matter sits: nets run off if it is farther from the middle of a cell than the middles of the edges are. They take it as a fault of coarse nets, and not of the world. In fine nets it makes no difference.
- Nature needs growth by about 1,091 times since the light of the early sky set out. By my estimate that takes about a million equal cells or more. [Mine] (By the formula for the smallest size, with 5.1 cells round an edge on the mean.) How many places there are is in the start, and the register does not say.

## 5. Light

Let light go over one length in each tick of the same length. If the links get longer, it takes more ticks for each link. Two crests that leave one tick apart then arrive farther apart, by just the factor by which the links have grown. [Lean: `stretched`]

This is what line 5 asks for. Two things are used. Ticks are counted by each clock on its own line, and do not grow with space (`CLOCK.md`). And the links do grow. **So lines 5 and 6 of the short list need only one formulation.** What must be supplied beside it is the start: how much matter, and how fast space grew at some size.

## 6. Beside nature, and beside Ellis

- **Ellis.** This is his subject. That growth slows is what he and van Elst (1998) call "the basic equation of gravitational attraction", here for equal cells. [Lean: `slows`] **This is a close match:** the same law, from cells. But it is given the added rule, and that rule is Einstein's law put into cells.
- **Others were here before.** P. A. Collins and R. M. Williams did it in 1973, with 5, 16 and 600 cells. L. Brewin (1987) and R. G. Liu and R. M. Williams (2016) took it further. The numbers above agree with their formulas. New is only the road to it.
- **Where it fails.** Nature's growth speeds up. The Planck collaboration (2018) finds that matter is 0.315 ± 0.007 of what there is, and that 0.685 ± 0.007 is something that empty space itself holds. By this rule growth can only slow down.
- **Closed or not?** For nature the curving of space is 0.001 ± 0.002, so none is seen. A closed space is not shut out by that, if it is large.

## 7. What it costs now

| | |
|---|---|
| The list of `TICK.md` | as before |
| How much matter, and how fast space grows at some size | the start |
| That space grows or shrinks | **follows** |
| That light arrives stretched | **follows**, if space grows |
| Whether it grows or shrinks | the start |
| How many cells | the start |

## 8. What is not shown

- Cells that are not all alike, and matter that is spread unevenly.
- That a ruler which holds together does not grow with space.
- The rule that changes one edge by itself, for a space that grows. I change all edges together, as Collins and Williams did. For a rule that treats all edges alike this is known to be enough in many cases (R. Palais 1979, not read). For rest it is not needed: `no_rest_at_all`.
- Light with waves of its own on the growing net. `stretched` counts how far it goes.

## 9. The next reduction

In `RATIO.md` I asked that flat space holds nothing. That is why growth can only slow down. But the silent cut does not ask for it: a store that goes with the content of each cell passes the cut as well. In nature empty space does hold something. **So the question to force is: does an empty cell hold something?** (`EMPTY.md`: it may, and only by its content. How much is not forced. Then space can rest, and growth can speed up.)

## 10. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Expand.lean`: 13 theorems. No gaps in the proofs, only standard axioms. (Corrected Dec 31: `slows` first asked the law at all times. A closed space that falls back has a first and a last time, so no such space met it. Now the law near one time is enough.) `friedmann` takes the gap of a fine curved space as given (section 3). `slows` and `stretched` hold for any growth that obeys the law named in them.
- One `.obl` file, 8 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `blocks.lean`: 100 and 400 ticks for each length of the largest edge.
- Papers, read in part: R. G. Liu and R. M. Williams, "Regge calculus models of closed lattice universes" (2016), arXiv:1502.03000, and "Cosmological modelling with Regge calculus" (2015), arXiv:1510.05771. A. De Felice and E. Fabri (2000), arXiv:gr-qc/0009093. Planck Collaboration, "Planck 2018 results. VI", arXiv:1807.06209. G. F. R. Ellis and H. van Elst (1998), arXiv:gr-qc/9812046, section 2.2.1. Collins and Williams (1973) and Brewin (1987) as these papers give them.

| File | Holds |
|---|---|
| `Expand.lean` | Sections 1 to 5 |
| `G1_ring_of_four.obl` | Four cells round each edge in the space of run 13 |
| `blocks.lean` | The program for sections 3 and 4 |
| `gen.sh` | Writes G1 |
