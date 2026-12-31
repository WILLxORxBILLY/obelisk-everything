**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`604b6108…`). It was written at Billy's "Force the short waves". The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_settle_2.pl` (SETTLE, to `a5dc8a87…`), `fix_moment_3.pl` (MOMENT, to `ba6ea9c5…`), `fix_price_27.pl` (PRICE, to `797f4d49…`), `fix_short_60.pl` (SHORT, to `6b4dfaad…`), `fix_time_73.pl` (TIME, to `5363ee6c…`); each result matches.
- Lean: `checks/EllisShorts.lean` (the report's `Shorts.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`4424ab77…`) and compiles (exit 0, no `sorry`, 5 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/seventythird/` holds `C1_cut_twice.obl` and its generator `gen_shorts.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error).
- Program: `checks/ellis/computed/steps.lean` is built from `steps.build` (`e940ada4…`) and run 72's `settle.lean` (`91495e69…`) by the one-line rule the session gave; the result matches (`97e54d7d…`). Later changed by `checks/ellis/computed/fix_steps_1.pl` (read first; adds a worth for each class, all old uses as before); the saved file is the result (`38e484f4…`), which matches, and five waves of the least-gap table come out as before, line for line. It was read first and compiled with `leanc -O3`. `kin.awk`, `err.sh` and `run_kin.sh` match too. Rerun here:
  - No cut (`acts 1 …`): every wave goes on as 1, at 3.1 and 10.3 links.
  - Family tables of 120 waves each (three parts of 40, as in `run_kin.sh`): taking back 5.57 ± 0.22, fewest acts 2.98 ± 0.16, least gap 0.50 ± 0.02. Twelve classes, seeds 31 to 34, 480 waves: 0.51. All as printed.
  - Not rerun here: the other rows of the growth table, the populations, the slid and odd cells, and the acts-of-a-size counts of section 6.
- The page's own open points stand: the least gap is added because it works, not derived; the gaps were not summed, the third power of the beat stands in for them; all cubes are cut at one tick.
- Later changed by `checks/ellis/computed/fix_shorts_1.pl` (read first), run here on `604b6108…`; the page below is the result (`0d8844ae…`), which matches. It answers the framework session's attack (b): acts were added as if waves lose step between cuts. The session bounds it. Waves with other steps never meet again, and other beats lose step over the time between cuts; but the two shapes of one wave keep one beat. So each wave takes the one mix of its shapes that does most harm in all later cuts. `worst.sh` (with `value.awk`, `worth.awk`) was rerun here with the changed program, and prints, as the session gave: growth 0.669, 0.740, 0.728, and in the last round all six classes 0.72 to 0.73. So the least gap gives 0.73 at worst and 0.50 in the mean; short waves die out in both. (The session also names a cruder bound, about 1.15, in which each new wave picks its own worst mix; one wave has one mix, so that cannot happen.)

# What do the shortest waves do at cut after cut?

Agent-written, Dec 31, 2026. Seventy-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

Space grows by cuts: each link takes in a pair and is cut in three (`THIRDS.md`, 69). Each cut makes short waves, and these meet the next cut (`MOMENT.md`, 71). If they become more each time, this way to grow is dead. So far my tool could not tell, for it spoiled short waves even with no cut. This run has a tool that does not.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = I read it in the paper. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **It hangs on what settles the open numbers.** With some rules the short waves become more at each cut, and with others they die out. [Program]
2. **One simple rule makes them die out: the least gap.** New places bring as little bend as the law allows. Then of the new short waves only half as many come at each further cut. [Program] So they stay few. [Lean: `stays`]
3. **The rule of `SETTLE.md` is struck.** With "a cut can be taken back at once", the short waves become more than five times as many at each cut. [Program]
4. **Each wave is hit hard only once.** One cut can make up to 100 times as many acts of a short wave. But after it the wave is three times as many links long, and later cuts leave it alone. [Program; Lean: `short_once`]
5. **Long news is safe with the least gap.** It loses 0.55 to 0.75 times (link / wave)² at a cut. [Program]
6. **With acts of a size, growth by such cuts is dead.** In all cuts that I tried, each one would make 1.6 waves or more for each old one, out of nothing. [Program, with one standard step]

---

## 1. A tool that does nothing by itself

The tick of the cut is filled with cells whose corners are old places before it and new places after it, and **no others**. There is no point in the middle of anything.

Which cells? Give each place a height: its distance from a fixed place, squared, and a little more for the odd ones. The cells are those that lie lowest. (That is a known way to cut a body into cells. [Standard]) The same rule makes the five cells of each cube, and the plain tick.

| Test | Result |
|---|---|
| **No cut, same rule** | Every wave goes on as one, also the shortest, to a part in ten million. With the old tool it was up to 5,000 |
| Do the cells fill the tick? | Exactly. 400 cells for the piece that repeats |
| The conditions of the law | 112, as in `MOMENT.md`. The weakest is 10,000 times the cutoff |

So what happens now comes from the cut.

## 2. One cut

A wave that comes keeps some acts and gets more. Acts never get fewer. [Lean: `never_fewer`] The fewest that the law allows:

| Wave | Acts after the cut, for one before |
|---|---|
| 50 links | 1.00002 |
| 10 links | 1.005 to 1.012 |
| 5.3 links | 1.06 to 1.21 |
| 3.1 links | 1.5 to 3.8 |
| 120 waves by chance, most of them very short | up to 105 |

So one cut hits the shortest waves hard, whatever rule one takes. **But then such a wave is three times as many links long.** At the next cut it gets a twentieth part more or so, and at the third next to nothing. [Program]

## 3. Cut after cut: like a disease

What counts is not how hard one wave is hit. It is **how many new short waves one short wave makes in its life.** If that is less than one, they die out. If it is more, they take over.

I took waves by chance, all sorts, sorted them in six classes by how short they are, and wrote down what each class gives birth to. The growth of that table is the number for each cut. [Program: `steps.lean`, `kin.awk`]

| What settles the open numbers | Growth at each cut | |
|---|---|---|
| Taking back (`SETTLE.md`) | **5.6** | takes over |
| Fewest acts | 3.0 | takes over |
| Least energy | 1.2 ± 0.1 | at the edge |
| One step smoother | 0.71 ± 0.07 | dies out |
| **Least gap** | **0.50 ± 0.02** | **dies out** |
| Two steps smoother still | 0.37 | dies out |
| Looking ahead: fewest children | 0.30 | dies out |

(120 waves for each. For the energy and the steps beside the least gap, 80. In each rule a wave counts by its acts times a power of its beat: 0 for the fewest acts, 1 for the least energy, then 2, 3 and 4. The error is from leaving out a part of the waves in turn. The taking back has 5.6 ± 0.2.)

**Least gap.** The gap is how much is missing round a link. It goes with the square of the beat times the height of the wave. So the sum of the squares of all gaps goes with the third power of the beat times the acts. [Mine] That rule says: **the new places bring as little bend as the law allows.** `MOMENT.md` had tried to bring none at all, and the law forbids that. This is the nearest to it.

**It does not hang on the cells.** With the two nets slid against each other when the cells are picked, it is 0.59 ± 0.02. With the odd set first it is 0.50, and with a cutting tick twice as long, 0.50. With twelve classes in place of six, and 480 waves, it is 0.51 ± 0.01.

**A test without classes.** The table takes all waves of a class as alike. So I also let populations breed: 40 short waves, all give birth, and from what is born 40 are picked again. After they had settled, the least gap gave 0.60 ± 0.14 for each cut (32 values), and the fewest acts 2.6 ± 0.4 (12 values). Both agree with the table. Single values jump a lot, since now and then one wave has 40 children.

**What if waves keep in step?** I added acts as if the waves lost step between two cuts. A review asked for a test. How far can that be off?

- **Waves with other steps for a link never meet again.** At the next cut each goes into new waves of its own. The net repeats, and that keeps them apart. The one exception is a wave and its second set. [By hand]
- **Waves with other beats lose step** over the many ticks between two cuts, if one takes the mean over that time. [By hand]
- **The two shapes of a wave have the same beat for ever.** So they can keep in step. I took the mean over both. Now take for each wave the one mix that does most harm in all later cuts together. Then the least gap gives **0.73** in place of 0.50, and all six classes agree on it. [Program: `worst.sh`]

So the short waves die out also in the worst case.

**Fewest acts can be helped by a longer cutting tick, but not saved:** with ticks of 1, 1.5, 2, 2.5, 3 and 5 it is 3.0, 1.7, 1.17, 1.14, 1.39, 1.5.

## 4. How many stay

With growth r less than one, and s new ones from longer waves at each cut, there are never more than s / (1 - r). [Lean: `stays`] With r a half that is twice what one cut makes. If r is above one, they grow without end. [Lean: `grows`] With 3 at each cut, 57 cuts would give 10²⁷ times as many. (That is about how often space has grown three times since it was at 10¹⁵ GeV. [By hand])

**Still space stays still.** From nothing comes nothing. [Lean: `still`]

## 5. The taking back

`SETTLE.md` had found that one rule of the register settles all open numbers: a cut can be taken back at once. That stands as a fact about numbers. **But if the lengths follow it, short waves take over.** So it is struck as a rule for the lengths, if there is any short news at all.

In the register nothing of that kind happens. Let a link be cut twice, and let a thing at its end be turned. Before the cuts, after the first and after the second there is each time just one place on that link that reads the act. [.obl: C1] So the register can have its taking back. The lengths cannot.

The least gap settles all numbers too, in one way only (`least_is_one` in `MOMENT.md`). So the past still settles all, and the match with Ellis's open future stays gone.

## 6. With acts of a size

Then no wave is ever quite still. Each has at least half an act. [Standard] A cut would stir these up, and what it adds is real. For the fewest acts that the law allows, that makes at each cut, for each old wave: 12 new ones with a cutting tick of the usual length, 5 with two ticks, 3 with three. With the nets slid it was 1.6, the least that I found. [Program] For one and the same cut no rule can do with less.

So after each cut there would be some waves as short as the links for each old place. That is energy of the greatest kind there is, and it would come again each time space has grown three times.

- `VOID.md` had shown: with acts of a size, places that stay are struck by nature.
- Now: with acts of a size, new places by such cuts are struck as well.

**So both ways known to me are shut for a size of acts in the lengths.** [Mine] The five lines without it have neither trouble.

## 7. Beside others

- **B. Foster and T. Jacobson (2004, hep-th/0407019)** studied waves on a net that takes in points, with acts of a size, in one direction of space. They found that such births inject "too much energy into the vacuum to be a viable model of cosmological mode birth", about one unit for each new place. They thought it "highly unlikely" to be milder in four dimensions. [Read] Point 6 agrees with them. They asked if many births at one time could soften it. Here all come at one time, and it is not soft enough.
- They too say that the values at new points are open. [Read]
- I have not found the growth from cut to cut, or the least gap as the rule. I read this one paper for this run and made no wide search.

## 8. What is not shown

- **Why the least gap.** It is a rule that I add since it works and since it is the nearest to "bring nothing". Nothing in the register asks for it.
- **The gaps themselves were not summed.** The third power of the beat stands for them, wave by wave. Since the powers beside it, 2 and 4, let the short waves die out too, a small difference should not matter. But it was not run.
- That cubes are cut one after another. Here all are cut at one tick, everywhere.
- What waves do that keep in step for a short time after a cut, if the next cut comes very soon. (For all later cuts see section 3.)
- Bent space, and waves so high that they disturb each other.
- The tables of six classes have few waves in the class of the very shortest, about 3 of 120.
- All was done with one length of the tick beside the link.

## 9. What it costs now

- **One rule, and no number:** new places bring the least gap that the law allows. It takes the place of the taking back.
- **The size of one act** is now struck in both ways that I know. It was never among the five lines.

## 10. The next reduction

**Can acts have a size at all?** Nature shows such a size everywhere: in light, in atoms, and in the pull between two walls (`VOID.md`). But for the lengths both ways are shut. Either acts have a size only for things and not for lengths, or space takes in places in some gentler way. That is the question to force now.

## 11. How it was checked

- `Shorts.lean`: 5 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 6 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `steps.lean`: the tests of section 1. The least energy and the fewest acts give the same results as before the program was made faster.
- Struck on the way: I first said that no rule at all could save the short waves, since even the fewest acts grow so much at one cut. That holds for one cut and not for many.

| File | Holds |
|---|---|
| `Shorts.lean` | Never fewer, grows, stays, still, short only once |
| `C1_cut_twice.obl` | One reader on the link, before and after two cuts |
| `steps.lean` | The cut with no point of a tool, all rules, families and populations |
| `kin.awk`, `err.sh` | The growth of a family table, and its error |
| `worst.sh`, `value.awk`, `worth.awk` | The worst case for the two shapes |
| `gen.sh` | Writes C1 |
