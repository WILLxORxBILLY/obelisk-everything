**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`067ace4c…`), after `checks/ellis/computed/fix_scale.pl` (read first) was run here on `69d920c2…`; the result matches. It was written at Billy's "Force the scales", in answer to the Ellis session's question "Shall I force whether the law of the lengths comes out the same on a coarse net as on a fine one?" (as that session reports). Section 1 is about the bare register; the rest is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_short_48.pl` (SHORT, to `4e376e4b…`), `fix_price_17.pl` (PRICE, to `993633dc…`), `fix_choice_2.pl` (CHOICE, to `9852f35f…`); each result matches.
- Lean: `checks/EllisScaleLaw.lean` (the report's `Scale.lean`, saved under this name because `checks/EllisScale.lean` holds an earlier run; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`90b3c871…`) and compiles (exit 0, no `sorry`, 6 theorems, standard axioms only). `never` and `quarter` are about the formula for b from run 54 (by hand there); `settled` takes the settled lengths and their smooth change as given.
- `.obl`: `checks/ellis/obl/sixtyfourth/` holds `P1_act_on_two_scales.obl` and its generator `gen_scale.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/scales.lean` (read first), compiled here with `leanc -O3`, gives the report's numbers in a second: the table of section 2 (7.521, 7.545, 7.551, 7.5525, 7.55298 against 7.55300; ticks 1.685 to 1.9209 against 1.9213; without a body 6.657 and 1, off by 0); b below ½ by 0.674, 0.155, 0.038, 0.0095, 0.0024; the settled shell 2.488 against 2.480 for one block, and 2.554 wherever it stands in flat space.
- Notes from the framework session (both taken in by `fix_scale.pl`). (1) Settling fine lengths gives a coarse store that in general links lengths that are not near each other; that is what Bahr and Dittrich find for the "perfect action". So way c keeps the finest law near to near, but the coarse laws it gives need not be. (2) Section 4's "the law would drift" takes the distance to the body as fixed, as the report says. That fits bound bodies (an orbit does not grow with space). Under even growth of all space, links and distances grow together and the error does not drift.

# Is the law of the lengths the same on a coarse net as on a fine one?

Agent-written, Dec 31, 2026. Sixty-fourth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Made clearer the same day, after a review: the answer and sections 3, 4 and 7.

The question left by `SEAM.md`: what is compared goes over from a fine net to a coarse one without loss. The lengths have a law of their own, the store: area × gap. Does that go over too?

Section 1 is about the bare register. The rest is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known; read where the name says so. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The register's own act is the same on every scale.** Regions act on regions just as places act on places. [Lean: `act_closes`; .obl: P1]
2. **Area × gap is not.** Where nothing is bent it is the same on every net. Near a heavy body it says something else on a coarse net than on a fine one. The difference falls to about a quarter each time the net is halved. [Lean: `never`, `quarter`; Program]
3. **So the plain rule can hold on one net only.** The least is: on the finest net that has lengths. [Mine]
4. **Coarser nets then have a law too, and it never disagrees with the fine one.** One lets the fine lengths settle and keeps the rest. [Lean: `settled`, `same_answers`] It is only no longer area × gap. And it may let lengths act on each other that are not near.
5. **No new line is needed, but line 2 must say on which net it holds.**

---

## 1. The act of the register

Let x, y and c be any things, places or whole regions. How c reads "x turned by y" follows from how the three read each other. The rule is the same for all things, so it is the same for all sizes. [Lean: `act_closes`]

The language checked it on a row of nine places. Three regions of three read each other as three single places do. The act of one region on the next does the same as the act of one place on the next. And that one coarse act is three fine acts, one after the other. [.obl: P1]

**So nothing in the register tells on which scale one is.**

## 2. Area × gap on two nets

**Where nothing is bent** one may cut links as one likes. The gap is the same on each part, new links have no gap, and the store stays as it was. [Lean: `cut_flat`]

**Near a body** the program went from a shell of size 1 to one of size 8, always round the same body, with few shells or with many. A shell has twelve places. [Program: `scales.lean`]

| Shells for each doubling of the size | Way from shell 1 to shell 8 | Off by | Tick at shell 8 beside shell 1 | Off by |
|---|---|---|---|---|
| 1 | 7.521 | 0.032 | 1.685 | 0.236 |
| 2 | 7.545 | 0.0078 | 1.847 | 0.074 |
| 4 | 7.551 | 0.0019 | 1.901 | 0.020 |
| 8 | 7.5525 | 0.0005 | 1.916 | 0.005 |
| 32 | 7.55298 | 0.00003 | 1.9209 | 0.0003 |
| 512 | 7.55300 | | 1.9213 | |
| **Without a body: any number** | **6.657** | **0** | **1** | **0** |

With more places on each shell it is the same story. `SHELLS.md` (54) has a number b, which nature wants to be ½. For 12, 42, 162, 642 and 2,562 places on a shell it is too small by 0.67, 0.16, 0.038, 0.0095 and 0.0024. It is never right on a net that has an end to its fineness [Lean: `never`], and each halving leaves less than a quarter of the error. [Lean: `quarter`]

**So if area × gap is right on a net, it is wrong on the next coarser one,** wherever space is bent.

## 3. Three ways out

| | Way | What stands against it |
|---|---|---|
| a | Area × gap on every net | Cannot be (section 2) |
| b | Another store, that is the same on every net | There is one. In three directions without time it is area × gap itself, or the same with bent cells if empty space holds something [Standard: B. Bahr and B. Dittrich 2009, read in part]. But for space with time B. Dittrich and others (2014) say in their title that it "implies non-locality": then things act on each other that are not near [Standard, by the title] |
| c | Area × gap on one net, the finest | Nothing, if the start is finite. Then there is a finest net: the start has only so many items (`PLACES.md`, 59). With a start without end this way falls |

By the rule of the least it is **c**. Way b would let far things act on each other without a link. In the register only the linked act.

**What of the coarser nets?** Let S be the store of the finest net. Take some of its lengths as the coarse ones, and let all others settle: no small change of them costs anything. What is left is a store for the coarse lengths alone. It is content with them just when the fine law is content with all. [Lean: `settled`, `same_answers`] That takes for granted that there is a settled length for the others, and that it changes smoothly with the coarse ones. That can be done again and again, from scale to scale.

**Way c does not do away with what stands against way b.** It moves it. When the fine lengths have settled, coarse lengths that are not near each other can hang on each other. That is the same "non-locality", come upon from below. On the coarse nets it does no harm, since there it is only the sum of what the finest net does from near to near. The law that is put in stays a law of links.

The program did it once. It put one shell between two others, and let it settle. There was just one place where it settles. Then the store is 2.488, and not 2.480 as for the one block without it. (Settled means that small changes cost nothing. That can be at a top or at a bottom of the store. Here it was a top.) In flat space both are 2.554, wherever the shell in between stands. [Program]

## 4. What follows

- **A sharper word on `CHOICE.md` (61).** There the bare register could not tell one net from another. With lengths it can: the finest net is the one on which the plain rule holds.
- **A new reason for new places, beside all that keeps its size.** If space grew and no new place came in, the finest links would get longer. An orbit, an atom and the colour of its light do not grow with space. Beside them the links would get coarser, and the error grows as the square of the link: four times for each doubling. But where a link is too long, a pair goes in (`SEAM.md`, 63). So the finest links keep their length, and beside such things the law stays the same law. [Mine] What grows along with space has no such drift: there link and distance grow together, and the error stays as it is.
- **What nature could see of it.** The error is about the square of link / distance. For Mercury that asked for links shorter than 1/72 of its distance to the sun. If the links are as short as Planck's length, it is about 5 parts in 10 to the power 88 at the edge of the sun. Nobody will see that there. [By hand]
- **One thing that Einstein's law does not have.** In flat space the shell in between may stand anywhere. Near a body it has just one place where it settles. In Einstein's law nobody could tell where a shell was drawn. So a finest net is something real in this formulation. If it leaves a trace that nature could show is not settled here.

## 5. Beside Ellis and others

- **Ellis and T. Buchert (2005)** wrote: "if you smooth first and then calculate the field equations, you get a different answer than if you calculate the field equations first and then smooth". Section 2 is that sentence on a net. Section 3 says what to do: do not smooth, settle. (They speak of lumps of matter that are averaged. Here only the net gets coarser. So the likeness goes no further than that.)
- **B. Bahr and B. Dittrich (2009)** have the whole question before this page. They write for three directions without a number for empty space: "the Regge action is already perfect". That is `cut_flat`. For more directions they find that the answers hang on the net. Settling the fine lengths is their "improved action". New here is only what the register adds: its own act needs no mending, and it has a finest net.

## 6. What is not shown

- That the settled store can be written down in a simple way. It cannot be area × gap.
- How the law changes at the place and at the beat where a pair goes in. There the finest net itself changes.
- The case with bodies that move, and with waves.
- What the 2014 paper proves in full. I know its title and its record.

## 7. What it costs now

The price stays at five lines. Line 2 now reads: one store, **area × gap on the finest net that has lengths.** On coarser nets the law follows. That line 2 can say this needs a finite start.

## 8. The next reduction

The finest net is real in this formulation, and Einstein's law has none. **So the question to force is: does the finest net leave a trace that nature could show?** The shortest waves would feel it first.

## 9. How it was checked

- `Scale.lean`: 6 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms. `never` and `quarter` are about the formula for b of `SHELLS.md`, which was got by hand there and checked by its program.
- One `.obl` file, 6 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `scales.lean` takes all angles from the corners of the blocks, as `shells.lean` did. It runs in seconds.
- Papers: G. F. R. Ellis and T. Buchert, Phys. Lett. A 347, 38 (2005), arXiv:gr-qc/0506106, read in part. B. Bahr and B. Dittrich, "Improved and perfect actions in discrete gravity", Phys. Rev. D 80, 124030 (2009), arXiv:0907.4323, read in part. B. Dittrich, W. Kamiński and S. Steinhaus, "Discretization independence implies non-locality in 4D discrete quantum gravity", Class. Quantum Grav. 31, 245009 (2014), by its record.

| File | Holds |
|---|---|
| `Scale.lean` | The act on every scale, cutting flat space, settling, two nets round one body |
| `P1_act_on_two_scales.obl` | Regions of three act as single places do |
| `scales.lean` | The table of section 2, the numbers for b, the settled shell |
| `gen.sh` | Writes P1 |
