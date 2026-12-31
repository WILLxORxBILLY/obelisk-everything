**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`db9434c3…`). It was written at Billy's "Force the open numbers". The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_moment_2.pl` (MOMENT, to `fa38d891…`), `fix_price_26.pl` (PRICE, to `6de84571…`), `fix_short_59.pl` (SHORT, to `b4f1e5a9…`), `fix_time_72.pl` (TIME, to `1a21d419…`); each result matches.
- Lean: `checks/EllisSettle.lean` (the report's `Settle.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`fbf97a06…`) and compiles (exit 0, no `sorry`, 7 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/seventysecond/` holds `S1_cut_back.obl` and its generator `gen_settle.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 4 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/settle.lean` was sent as six blocks put between lines of run 71's `tick.lean`. It was rebuilt here, and `a1622964…` matches after the usual transport change of angle brackets. After the review it was changed by `checks/ellis/computed/fix_settle_lean_1.pl` (read first; one unit for all 224 numbers); the saved file is the result (`91495e69…`), which matches. It was read first and compiled with `leanc -O3`. All runs the session listed were rerun here, and the table of section 4 comes out as printed:
  - Taking back: 0.058 to 0.22 at 10 links, down to 0.0004 to 0.0020 at 100.
  - Taken back, the old news is within 0.00084 at 50 links and 0.00011 at 100.
  - 224 conditions on 224 numbers everywhere but along (1, 1, 1), where the law is not met (0.02), as the page says.
  - The tool moved: up to 145 times (link / wave)². A shorter tick: up to 29.
- Later changed by `checks/ellis/computed/fix_settle_1.pl` (read first), run here on `db9434c3…`; the page below is the result (`09cc64fb…`), which matches. It answers the framework session's review. That review had found the taking-back conditions about 300 times weaker than the rest (10^-1.4 to 10^-1.0 against about 10^1.3). The session found that six of those eight were a mistake of units: the coarse waves after the taking back had not been made to carry one. Rerun here with the changed program:
  - The six smallest are now 10^0.05, 10^0.21, then 10^1.22 and up at 20.3 links. The energies are as before, to five figures at 20 links and within 1% at 100.
  - With the tool's points moved, the weakest is 10^-0.19.
  - That the two weak ones left come from the tool, being weaker still with no cut, is the session's finding, not rerun here.
  - The page now also quotes the neighbour in Dittrich and Steinhaus, pages 17 and 25, as read by the session.
- Then `checks/ellis/computed/fix_settle_2.pl` (read first; run 73) was run here on `09cc64fb…`; the page below is the result (`a5dc8a87…`), which matches.

# What settles the two open numbers of a new place?

Agent-written, Dec 31, 2026. Seventy-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

When all links are cut in three, each new place brings two numbers that the law of lengths leaves open (`MOMENT.md`, 71). There I took the least energy, and that was my choice. This run asks if anything settles them without a choice.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**Struck by the next run (`SHORTS.md`, 73):** with the rule of this page the shortest waves become more than five times as many at each cut. That the rule settles all numbers stands. That the lengths may be asked to follow it does not, if there is any short news at all.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = I read it in the paper. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **One rule settles them all: a cut can be taken back at once.** In the register each turn takes itself back, and so each cut does. [Lean: `turn_twice`, `cut_back`; .obl: S1]
2. **Asked of the lengths too, it gives just as many conditions as numbers are open.** There is one answer, and nothing is left to choose. [Program; Lean: `one_only`]
3. **Long news still goes on.** 4 to 20 times (link / wave)² of its energy goes into short waves. That is about ten times the least, and still next to nothing. [Program]
4. **It needs no number and no weighing.** "The least" does: least energy and fewest acts are two answers, and they differ by two times. [Program]
5. **With this rule the past settles all again,** in the law of lengths too. So Ellis's open future fails here once more. [Mine]
6. **What the shortest waves do is still not known.**

---

## 1. Where the open numbers come from

Take away the tool with its points in the middle of cells, and build the cut in single steps. Space is made of cells with four corners. There are two kinds of step, and each can be undone:

- **Put in a place.** It brings four links. All four are only moves of that place, and nothing new is said by them. [Read: Dittrich and Steinhaus]
- **Put in a link** between two places that are there. It brings one length.

For a cut of the piece that repeats there are 52 places, 312 links and 260 cells more. So, in whatever order the steps go, 104 more links of the second kind are put in than are taken out. [Lean: `steps`] That is the number of the open ones. **So each open number is a new link between two places that are there already.**

In short: each new place has six lengths in space. Four are moves of it, and two are left. [Lean: `two_left`]

I only counted the steps. I did not build the cut that way.

## 2. Four things that could settle them

| What settles | Does it? | What it needs |
|---|---|---|
| **The law of lengths** | No. It gives 112 conditions on 216 numbers | - |
| **The register's readings** | No. They say if two places are linked, and not how long the link is | - |
| **The least** | Yes, but of what? | A choice of what is weighed |
| **Taking back** | **Yes, all of them** | One rule, which the register has already |

**Why "the least" is not enough.** Each wave can be weighed by its energy, or each can count by its acts. Both stay the same while the news runs on, so neither is better. The second leaves about two times as much energy as the first. The grounding rule asks for a reason to take the one and not the other, and I have none.

## 3. A cut takes itself back

In the register a turn done twice is as if nothing was done. [Lean: `turn_twice`] A cut is two turns: the far end b of a link is now read through the pair, as b turned by p2 and then by p1. The same two turns again give b as it was, to all that read it. [Lean: `cut_back`; .obl: S1] **The last turn must be undone first.** In the other order b is not as before. The pair stays, and reads as before. [.obl: S1] So nothing that is kept is lost.

The law of lengths knows nothing of that. After a cut most news has no way back (`MOMENT.md`, `no_way_back`). Then the lengths would forbid what the register can always do. **So I ask of the lengths what the register has: right after the cut, the mirror image of the cut must be allowed,** whatever coarse news then goes on. That this may be asked is my reading. [Mine]

## 4. What comes out

| | Conditions | On how many numbers |
|---|---|---|
| The cut | 112 | 216 after the cut |
| The taking back | 112 | the same, and 8 for the coarse news after it |
| **Both** | **224** | **224** |

All 224 stand by themselves. So there is one answer for each wave that comes. The program found that for waves from 2.4 to 100 links, in eight directions, with the points of the tool moved, and with a shorter tick. 

**Are some of them too weak to trust?** A review saw that a few conditions were about 300 times weaker than the rest. The program was asked where they live. [Program]

- **Six of the eight weak ones were a mistake of units.** The eight numbers for the coarse news after the taking back had not the same unit as the others. Now they have, and the six are gone. The energies did not change by more than one part in a hundred.
- **Two are left,** about 10 to 30 times weaker than the next ones. For more than 97 parts in a hundred they too lie in the coarse news after the taking back. **They are there with no cut at all, and then they are weaker still.** So they come from the tool and not from the rule.
- With the points of the tool moved, the weakest takes in new waves as well, for a fifth. That is why the numbers then grow (below).

So that there is one answer stands. How large it is hangs in part on the tool.

Energy in new short waves, beside that of the wave that came, for the mix of shapes that loses least and most: [Program: `settle.lean`]

| Wave, in coarse links | Least energy | Fewest acts | Taking back |
|---|---|---|---|
| 10 | 0.0035 to 0.020 | 0.0077 to 0.036 | 0.058 to 0.22 |
| 20 | 0.0009 to 0.0048 | 0.0018 to 0.0094 | 0.011 to 0.050 |
| 50 | 0.00014 to 0.00077 | 0.00029 to 0.0015 | 0.0016 to 0.0080 |
| 100 | 0.00004 to 0.00019 | | 0.0004 to 0.0020 |

(Straight up. In other directions it is much the same.)

- **All three fall with the square of link / wave.** So for long news it does not matter what settles the open numbers. That is good, since it means that the choice of `MOMENT.md` did no harm.
- **What runs on less what runs back stays one,** to 3 in a million or better.
- **Taken back, the old news is there again.** At 50 links each shape is within 0.0008 of what two plain ticks would have made of it, and at 100 links within 0.0001. This falls about with the third power.
- **The numbers hang on the tool.** With its points moved, the most is up to 145 times (link / wave)², and not 20. With a shorter tick it is up to 29. The square stays.

**In nature:** waves of 1,000 km lose about one part in 10⁸⁰ at a cut, if links are near Planck's length.

## 5. Beside Ellis

`MOMENT.md` had found a match: in the law of lengths the future is open where new places come. **With this rule that match is gone.** What comes after the cut is told by what was before, to the last number. So one can have one of two:

- **the open numbers,** and with them a future as Ellis wants it, but then something must be said that settles them each time; or
- **the taking back,** as the register has it, and then the start decides all.

The bare register is of the second kind.

The way back is open just at that moment. All numbers are told then. One tick later the fine news has run on, and to go back would need 104 conditions more. So a direction in time stays. [Mine, and not run]

## 6. With acts of a size

The two sets of conditions are like where a thing is and how fast it goes. With acts of a size both cannot be sharp. [Lean: `not_both`] So then a cut cannot be taken back exactly, and the rule can hold in the mean only. Perhaps that helps: the open numbers would be held from both sides, and the energy "without end" of `MOMENT.md` would have an end. That is a guess, and I did not work it out. [Mine]

## 7. Beside others

- **B. Dittrich and P. Höhn (2013, arXiv:1303.4294)** have the same count in a small case: two places become three and then two again. There both sets of conditions together "fix the a priori and a posteriori parameter". [Read] So it is known that a cut with a way back settles the numbers. That one may ask it of each cut, since a turn takes itself back, is from here.
- **B. Dittrich and S. Steinhaus (2013, arXiv:1311.7565)** want the new numbers in a state of least energy, or in one that a first state with no places would give. [Read] The taking back is neither. But it has a neighbour there. For theories in which no waves run they show that to refine and then to coarsen "is just the identity" (page 25). And they say of each state that is to be coarsened that it "has to be equivalent to a refining of a coarser state" (page 17). [Read] So where nothing runs, the taking back is given. Here waves run, and the law does not give it. It has to be asked.
- I made no new search for this run.

## 8. What is not shown

- **What the shortest waves do at cut after cut.** With the taking back they gain more than with the least energy: at 3 links 10 to 29 times their own. But my tool pumps them even with no cut. So this can still kill growth by cuts.
- That the cut may be asked to have a way back. The register gives the reason, and not a proof.
- A cut in single steps, with no tool.
- Cubes that are cut one after another, bent space, and space that grows meanwhile.
- **Just along (1, 1, 1) the program fails.** There two waves of the list have the same beat, and it counts one twice. Close beside that line all is as elsewhere.

## 9. What it costs now

**One rule, and no number:** a cut must be one that can be taken back at once. The register has it, and the lengths must be told. With it the gap that `MOMENT.md` had found is closed.

## 10. The next reduction

**What do the shortest waves do at cut after cut?** Each cut makes waves of about 3.5 links or less, and they meet the next cut as such. If they grow each time, this way to grow is dead. To see it, the cut must be built in single steps, with no point in the middle of a cell. ~~That is the question to force now.~~ It is done (`SHORTS.md`, 73). No single steps were needed.

## 11. How it was checked

- `Settle.lean`: 7 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 4 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `settle.lean` gives for "least energy" the same numbers as `tick.lean` of run 71. After the review it has one unit for all numbers.

| File | Holds |
|---|---|
| `Settle.lean` | A turn and a cut take themselves back, the count of the steps, the one answer, both not sharp |
| `S1_cut_back.obl` | The cut and its taking back, read by all |
| `settle.lean` | The three ways: least energy, fewest acts, taking back |
| `gen.sh` | Writes S1 |
