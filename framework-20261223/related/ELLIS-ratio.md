**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`d304197d…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_ratio_2.pl`) were run here on `39e9bf72…`; the result matches. It was written at Billy's "Force the ratio". It is about a formulation, against decision 3, and for weak pulls only, as it says at its head.
- Lean: `checks/EllisRatio.lean` (the report's `Ratio.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortyfifth/` holds `R1_cut.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/cells.lean` (read first) was run here with 1000: flat gaps 0, the gaps answer alike both ways, moved places open no gap, best ratios 1.000378, 0.500072 and 0, and the rule 12, −2 for the six neighbours, 0 for the other eight. As reported.
- Notes from the framework session: "one pace for all" is the session's reading [its Mine]; the sum of (1 − F) × length × gap is the static Regge form with the lapse 1 − F; Washburn and Allahyarov (2026, arXiv:2612.04409) was not looked up here; the Williams and Ellis papers are cited by title and record only, as the report says. Whether any of it enters the chain is Billy's decision.

# Why does a pull change lengths and clocks by the same amount?

Agent-written, Dec 30, 2026. Forty-fifth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review and by `TICK.md`: sections 1, 2, 3, 5, 6 and 8.

The question left by `STRETCH.md`: near matter clocks go slow by F, and lengths stretch by γF. In nature γ = 1, to about two parts in 100,000. In `STRETCH.md` γ was free. What makes it 1?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say. And it is for weak pulls.

The **gap** at an edge: go round the edge through all the cells that meet there, and add up their angles. The gap is what is missing to a full turn. Where space is flat there is none. This is the loop of `STRETCH.md`, seen in the cells.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **One pace for all makes the ratio 1.** Let the store that is in the lengths go at the pace of the clocks there, just as the store of matter does. Then, at rest, each edge stretches by the very fraction by which its clock goes slow. [Lean, for any net of cells: `lengths_follow`; `ratio`; Program: 1.000]
2. **γ is the pace of the store in the lengths, and nothing else.** If that store went slow by gF, the ratio would be g. [Lean: `ratio`; Program] So the measurement of γ says: what is held in lengths goes at the same pace as matter, to about two parts in 100,000.
3. **The store of an edge is its length times its gap.** To put a new place on an edge changes nothing real. That leaves no other rule. [Lean: `cut_ratio`; .obl: R1]
4. **One strength is left for everything:** pull, waves, clocks and lengths. [Lean: `what_is_left`]
5. **The rule of the six neighbours comes out by itself.** What is left for F, in a net where each place is linked to 14 others, is the rule of `FALL.md`: the mean of the six neighbours, and nothing from the other eight. [Program]

---

## 1. The store of an edge

`STRETCH.md` found the store of small changes, with one free strength. Here is the whole store, from the cells:

- **Flat space holds nothing.** So an edge without a gap holds nothing. (`EMPTY.md` takes this demand back. The silent cut alone strikes a store that goes with length. A store that goes with the content of a cell stays free.) To lowest order the store goes with the gap. (Higher powers of the gap would read more than two steps, and `STRETCH.md` shut that out.)
- **A new place on an edge changes nothing real.** It cuts the edge into two, and both have the same gap. (It also makes new edges. They lie inside an old cell or an old face, and there the angles add up to a full turn. So they have no gap.) So the store of the whole is the sum of the two: w(x + y) = w(x) + w(y). Then w goes with the length, for all ratios of whole numbers. [Lean: `cut_ratio`]

In the register a cut is just as silent: all places read the two halves together as they read the whole edge, and the new place does not see them. [.obl: R1]

**So the store is a strength times the sum of length × gap.** This is the rule that T. Regge gave in 1961 for Einstein's law. J. Washburn and E. Allahyarov (2026) find by another road, in four directions, that no other weight will do.

It also keeps the demand of `STRETCH.md` without being asked. In the program all places were moved by up to 0.15, and edges changed by up to 0.34. No gap opened. [Program]

## 2. One pace for all

In run 39 time is the number of acts on a line (`CLOCK.md`). What is held at a place counts once for each act there. A clock that goes slow by F makes 1 − F acts where another makes one. So all that is held there counts 1 − F times: matter, and also what is in the lengths. [Mine] (`TICK.md`: this need not be read in. It is the area of a strip.) Physics has this too. In Einstein's law, for a space at rest, the pace of clocks stands before the whole store of the lengths. And that all that is held goes at one pace, also what gravity itself holds, is a form of what is called the strong equivalence principle. `STRETCH.md` had this for matter only, M(1 − F). It gave the lengths a number c of their own. There is no ground for that: nothing marks the one store off from the other.

So the whole is: the sum over the edges of (1 − F) × length × gap, times one strength.

## 3. The ratio

The gaps answer small changes of the lengths alike both ways: edge e to edge f as f to e. That is a known identity (L. Schläfli 1858; in this form in A. Hedeman and others 2014), and the program finds it too.

Then the whole store, for weak pulls, can be written with one square: it reads only the difference between how much each edge has stretched and F times its length. **At rest that difference is nothing that anybody can see.** [Lean: `lengths_follow`] So each edge has stretched by the fraction F.

The test: a closed net of 162 cells, 27 places and 189 edges (cubes cut in the way of Freudenthal and Kuhn). F is drawn by chance at each place. The lengths are stretched by some part of F. How far is that from rest? [Program]

| Lengths stretched by | Their store at the clocks' pace | at half that | at none |
|---|---|---|---|
| 0 | 5.94 | 2.97 | **0.00** |
| 0.5 F | 2.97 | **0.00** | 2.97 |
| 0.9 F | 0.60 | 2.37 | 5.34 |
| **F** | **0.01** | 2.97 | 5.93 |
| 1.1 F | 0.59 | 3.56 | 6.53 |
| Best ratio | **1.0004** | 0.5001 | 0.0000 |

(In parts of the largest F, which was 1/1000. The 0.01 is the next order: it is 0.1 for F ten times larger, and 0.001 for F ten times smaller. The best ratio then goes from 1.004 to 1.00004.)

**No more is needed.** One could think that only a symmetry which mixes ticks and lengths can fix the ratio. The proof uses none. And if F had a store of its own, the ratio would still be g. Only the strength would change. [Lean: `ratio`]

## 4. The rule that is left for F

Put the lengths at rest, and only F is left. How does a place then read the others? [Program]

| The place itself | Each of its six neighbours along the directions | The other eight that it is linked with | All else |
|---|---|---|---|
| 12 | −2 | 0 | 0 |

That is twice the rule of `FALL.md`: the mean of the six neighbours. There it came from four demands on a number at places. Here it comes from the gaps in the cells. And this store is never below nothing, so F comes to rest where clocks near matter go slow. [Mine, from the table: it is twice the sum of the squared differences over the links]

## 5. Beside nature, and beside Ellis

- **Clocks and lengths.** γ − 1 = (2.1 ± 2.3) × 10⁻⁵ (Cassini, in Will 2014).
- **Light.** Will says that clocks alone "yield only the '1/2' part" of the bending of light at the sun. The lengths give the other half. With γ = 1 the whole is 1.75 seconds of arc, as measured. With γ free, `STRETCH.md` could not say this.
- **Theories with another ratio.** In some theories one more number multiplies the store of the lengths, and not that of matter. Then the two do not go at one pace, and γ is not 1. In the theory of Brans and Dicke γ = (1 + ω)/(2 + ω), and ω must be above 40,000 (Will 2014). That fits point 2. [Mine]
- **Ellis has worked with just such cells.** With R. M. Williams he wrote "Regge calculus and observations", I (1981) and II (1984). There space and time are built of flat cells, and all is said by the lengths of the edges. I know only the titles and the record, and have not read them. **So the formulation that these runs have come to is one that Ellis has used himself.**

None of this is new to physics. New is the road, and that the ratio needs one pace and no more.

## 6. What it costs now

| | |
|---|---|
| Places that stay | supplied (`FALL.md`) |
| A length for each edge | supplied (`STRETCH.md`) |
| F at each place | supplied (`FALL.md`) |
| One strength | supplied (`FALL.md`) |
| What each new value is made of | supplied (`NEWS.md`) |
| One pace for all | from the reading of time as acts (`CLOCK.md`). [Mine] It follows, if a tick is an edge (`TICK.md`) |
| The store: length × gap | **follows** from the silent cut. A store by content is left free (`EMPTY.md`) |
| γ = 1 | **follows. It is off the list** |

## 7. What is not shown

- That length × gap holds for lengths whose ratio is not one of whole numbers. That needs one more word: that the store makes no jumps.
- The rule for F is found for one way to cut space into cells, with F at an edge as the mean of its two ends.
- What `STRETCH.md` left open: what makes the waves, that nothing seen outruns them, and strong pulls.

## 8. The next reduction

Two things still stand apart: lengths, and the pace of clocks. But a pace says how long a tick is. And a tick joins two things, as an edge does. **So the question to force is: is a tick just one more edge?** (`TICK.md`: yes, with the opposite sign.) If it is, F is a length too, and "one pace for all" would not have to be read in. It would be the same rule, length × gap, with one more direction.

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Ratio.lean`: 11 theorems, the helping ones included. No gaps in the proofs, only standard axioms. `lengths_follow` takes as given that the gaps answer alike both ways, and that the store is as in section 3 up to second order. Both rest on the identity of Schläfli.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. It is about charges and places: the language has no lengths.
- The program: lengths only, and angles from them. Flat: no gap to six places. Slopes by small differences.
- Papers, read in part: C. M. Will (2014), arXiv:1403.7377. J. Washburn and E. Allahyarov, "Second-order flatness selects the Regge weight on the Kuhn lattice" (2026), arXiv:2612.04409, not yet reviewed by others as far as I know. A. Hedeman and others, "Symplectic and Semiclassical Aspects of the Schläfli Identity" (2014), arXiv:1409.7117. By title and record only: R. M. Williams and G. F. R. Ellis, Gen. Rel. Grav. 13, 361 (1981), and part II (1984). Regge (1961) as these papers cite him.

| File | Holds |
|---|---|
| `Ratio.lean` | Sections 1 and 3 |
| `R1_cut.obl` | A cut that nobody sees |
| `cells.lean` | The program for sections 1, 3 and 4 |
| `gen.sh` | Writes R1 |
