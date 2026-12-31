**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`29406882…`). It was written at Billy's "Yes aggressively", said to the Ellis session's question whether it should force what the news does at the moment links are cut. The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_bounce_2.pl` (BOUNCE, to `7f16aae8…`), `fix_price_25.pl` (PRICE, to `a9d02510…`), `fix_short_58.pl` (SHORT, to `5dfd0195…`), `fix_time_71.pl` (TIME, to `c2bdb9f6…`); each result matches.
- Lean: `checks/EllisMoment.lean` (the report's `Moment.lean`; Mathlib v4.15.0, stands alone). The first version (`b782493f…`) compiled with 8 theorems. It was then changed by `checks/ellis/computed/fix_moment_lean_1.pl` (read first; adds `no_free_move`), run here; the result matches the session's `30feb885…` and compiles (exit 0, no `sorry`, 9 theorems, standard axioms only).
- `.obl`: `checks/ellis/obl/seventyfirst/` holds `M1_waiting_pair.obl` and its generator `gen_moment.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 4 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/tick.lean` (sent as two parts with lines of run 70's `bounce.lean`; rebuilt here, `84771779…` matches after the usual transport change of angle brackets) and `join.lean` (made here by `patch -o join.lean tick.lean join.patch`, with `join.patch` saved beside it; `321205df…` matches). Both were read first and compiled with `leanc -O3`. All runs the session listed were rerun here, and the tables come out as printed:
  - tick: 0.0035 to 0.020 at 10 links, down to 0.000036 to 0.00019 at 100; a fall of 3.98 from 50 to 100; 112 conditions in each case.
  - The tool moved: 0.00033 to 0.00046. A shorter tick: 0.00013 to 0.00037. No cut: no new waves.
  - told: not met by 0.21, 0.071, 0.021 and 0.0038 at 5.3 to 50.3 links.
  - sum: 2.9 (shorter tick) to 6.7 times the energy on top.
  - walk: 1.5 to 716 with the cut, 1.2 to 5,188 without.
- Later changed by `checks/ellis/computed/fix_moment_1.pl` (read first), run here on `29406882…`; the result was `ca7f1462…`. Then `checks/ellis/computed/fix_moment_2.pl` (read first; run 72) was run here on that; the page below is the result (`fa38d891…`), which matches. It takes in the framework session's notes: 6.7; at 10 links the tool's part is the greater; the loss of figures beyond 100 links; and its question whether some open numbers are mere moves of places. The session answered that question by printing the beats of all 216 waves in five cases. Rerun here with one line added to a scratch copy of `tick.lean` (printing sign × beat over all 216 waves) in the same five cases: all have one sign, none is 0, the least in size is the long wave itself (0.0239 at 50.3 links), and the greatest is 1.77 to 2.94. So `no_free_move` applies.
- Then `checks/ellis/computed/fix_moment_3.pl` (read first; run 73) was run here on `fa38d891…`; the page below is the result (`ba6ea9c5…`), which matches.

# What does the news do at the moment when links are cut?

Agent-written, Dec 31, 2026. Seventy-first run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

When links get too long, each takes in a pair and is cut in three (`THIRDS.md`, 69). In space, a seam does no harm to the news (`BOUNCE.md`, 70). This run asks the same for time. All links are cut at once, while a wave of the lengths is on its way.

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = I read it in the paper. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A cut needs a tick of its own.** I tried two cuts that take no time. In the one the law cannot be met. In the other even the longest news throws off 3 to 6 times its own energy. [Program]
2. **With one tick, long news goes on as before.** Of its energy, 0.3 to 2 times (link / wave)² goes into short waves, if the open numbers are chosen so that this is least. [Program] All later cuts together add only an eighth of the first. [Lean: `all_cuts`]
3. **The law does not say all.** Each new place comes with two numbers that nothing before the cut settles. [Program; Lean: `open_numbers`]
4. **There is no way back for most news.** Most fine news comes from no coarse news. So a cut has a direction in time. [Lean: `no_way_back`]
5. **With acts of a size it gets worse.** Then the open numbers can have any value, and the energy has no bound. [Lean: `evenly`, `no_bound`; that it applies here is mine]
6. **What the shortest waves do is not known.** My tool spoils them.

---

## 1. Three ways to cut

Before the cut there are coarse cubes, and after it 27 fine ones for each. In all three ways the store is area × gap, cell by cell. Where the law leaves something open, the program takes the least energy.

| Way | Is the law met? | What long news loses |
|---|---|---|
| **No time, and the old places tell all.** Each new place lies where the flat inside of the old cells says | **No.** The miss falls about with the square of link / wave, and is never nothing | - |
| **No time, and old lengths are sums.** Each old link is as long as its three new ones together | Yes | It keeps its own, but 2.9 to 6.7 times its energy comes on top. **That is so for all waves from 5 to 100 links** |
| **One tick.** The cut has a tick of its own, filled with cells | Yes | 0.3 to 2 times (link / wave)² |

**Why the first fails.** Say an old link has a bend. A new place on it then has that bend on both sides. But the law asks that the bends round each place, times their lengths, add up to nothing. Told by the old places alone, that holds only if there is no bend. [Lean: `told_fails`; that the law asks this is by hand]

**Why the second is out.** For long waves the law should be the smooth one. There a cut would do nothing to them. Here the harm does not get less for longer waves. [Mine]

**So of the ways that I tried, one tick is the least that works.** The new lengths need it to find their places.

## 2. With one tick

Energy in new short waves, beside that of the wave that came. For each wave there is a mix of its two shapes that loses least, and one that loses most. [Program: `tick.lean`]

| Wave, in coarse links | Straight up | Aslant (1, 2, 3) |
|---|---|---|
| 10 | 0.0035 to 0.020 | 0.0049 to 0.015 |
| 20 | 0.0009 to 0.0048 | 0.0012 to 0.0037 |
| 50 | 0.00014 to 0.00077 | 0.00020 to 0.00060 |
| 100 | 0.000036 to 0.00019 | |

- **It falls with the square of link / wave.** From 50 to 100 links it falls by 4.0 times.
- **A little turns round** and runs back: about (2.3 / wave)⁴ to (2.9 / wave)⁴. At 20 links that is 0.0002 to 0.0004. A part of this comes from the tool (section 6).
- **Nothing is lost.** What runs on less what runs back stays one, to a part in a million or better.
- **The wave beats a little faster after the cut,** by about 1.5 × (link / wave)² straight up. That is the lag of `WAVES.md`, which is less on a finer net. Its energy grows by the same part.
- **Still space stays still.** If no wave comes, the least choice is that none is made.

**The exact numbers hang on the tool.** With the points of the tool moved, the first column at 50 links is 0.00033 to 0.00046. With a shorter tick it is 0.00013 to 0.00037. The square stays.

**In nature.** Waves that are measured are about 1,000 km long. For links near Planck's length a cut takes less than one part in 10⁸⁰ of them. For the shortest news that a fast ray sheds, about 10⁻²⁶ m (`TRACE.md`), it is about one part in 10¹⁷. Space must grow three times between two cuts. Then each wave is three times as many links long, so all later cuts together cost little. [Lean: `all_cuts`]

## 3. Two open numbers for each new place

Take the piece that repeats: 2 old places, 54 after the cut, so 52 new ones. After the cut the news there has 216 numbers: two shapes for each place, and for each shape where it is and how fast it goes. The law gives 112 conditions. **So 104 stay open, two for each new place.** [Program; Lean: `two_each`] The program found 112 for each wave where it was looked at: in four directions, with two ticks, and with the points of the tool moved.

Nothing before the cut settles them. The law only says how the one half hangs on the other.

**Are they real, or only places moved about?** A review asked this. If an open number cost no energy, it would be a mere move. The program looked at all 216 waves in five cases. All have energy of the same sign, and none has a beat of nothing. The least of the new ones is 0.7 to 1.0 for each tick. [Program] So only stillness has no energy, and each open number is real. [Lean: `no_free_move`]

**What chooses?** The grounding rule says that nothing may be added without a reason. The least energy is a choice that needs no number, and there is only one such choice. [Lean: `least_is_one`] So the program takes that. But it is a rule for the choice, and no law gives it. [Mine]

**In the register they may be settled.** There the pair is wired from the start and waits (`THIRDS.md`). Say a thing is turned by the old place at the end of the link. The waiting place next to it reads that act. The one after it does not. [.obl: M1] So a new place does not come blank. It has taken part all the time. What that means for its lengths is not known.

## 4. No way back

Before the cut there are fewer numbers than after it. So some fine news comes from no coarse news at all. [Lean: `no_way_back`] To join three links into one again, the news would have to fit 104 conditions just then. Cutting asks nothing of the news, and joining asks a lot. **That is a direction in time,** and it comes with growth.

## 5. Beside Ellis

- **A match.** For Ellis the future is open, and spacetime grows. `TIME.md` said that this fails here, since the start decides everything. For the register that still holds. **For the law of lengths it does not.** As space grows, numbers come in that the past did not settle. (Runs 72 and 73: with a rule that settles them, such as the least gap, the past settles all, and this match is gone.)
- **A clash.** For Ellis it comes with quantum acts, all the time and everywhere. [From memory] Here it comes only where new places come. Between two cuts the law settles all.

## 6. What the tool does

The tick of the cut is filled from points in the middle of cells. They are a tool, and no items. How much do they do by themselves? The program can also leave the links whole, with the same tool. [Program]

- **No new waves come then,** at any length. So those in section 2 come from the cut.
- **A part of what turns round comes from the tool:** about a quarter at 20 links, for the worst mix. At 10 links it is the greater part, up to 0.0053 of 0.0080.
- **For the shortest waves the tool is useless.** Six waves were picked by chance. With no cut at all they came out with 1.2 to 5,000 times their energy. With the cut it was 1.5 to 700 times. So nothing can be said of them.

The two ways that take no time need no tool. There, with no cut, all waves go on just as before, also one of 2.3 links.

## 7. With acts of a size

Then one must sum over all values of what is open, each with a turn. Each turn has the size one. So no value is more likely than another. [Lean: `evenly`] The mean square of such a number has no bound. [Lean: `no_bound`] The energy goes with that square. So the cut would leave energy without end. `PLACES.md` and `UNFOLD.md` had asked that places open slowly for that reason. **But a cut has no slow form:** a link is whole or cut. [Mine]

So who adds the size of one act must also say what chooses the open numbers. With the five lines alone there is no such trouble for long news.

## 8. Beside others

I looked this time, and much of it is known.

- **B. Dittrich and P. Höhn (2013, arXiv:1303.4294)** show for all such laws that numbers come in which cannot be told from before. They call them "a priori free". They write that "sufficient initial data for the entire evolution is only fully assigned in the course of evolution". [Read] So point 3 of my answer is theirs. The count for this net is new to me.
- **B. Dittrich and S. Steinhaus (2013, arXiv:1311.7565)** ask that a refining step "should not increase the energy", and they name the least energy as one way to choose. They also say that the lost way back "might serve as an arrow of time". [Read] So point 4 and my choice are theirs too. But they read the open numbers in another way: the conditions "signify in particular that no new information is added". They see a state of rest there. My least choice comes to the same. They speak of "(extremely) squeezed states" where a number has no bound, but for moves of a place.
- I have not found the three ways compared, or the loss worked out for waves of the lengths on such a net. I looked at three papers and one list.

## 9. What is not shown

- ~~What the shortest waves do.~~ (Done in `SHORTS.md`, 73, with a tool that has no points in the middle. With it the loss of long news is 0.5 to 0.7 times (link / wave)² for the least energy, and not 0.3 to 2.) The waves that a cut makes are about 3.5 links long at most. At the next cut they come in as such. If they grew each time, they would pile up, and this way to grow would be dead. My tool cannot decide it.
- Other ways to cut. A review names one: put in one new place at a time, with one cell for each step, so that no point of a tool is needed. It is the way of Dittrich and Höhn.
- That the cubes are cut one after another. Here all are cut at the same tick.
- A cut where space is bent, and while it grows. Here space is flat and still.
- That one tick with other cells inside does as well. Two were tried.
- That least energy is what chooses.
- Waves of more than 100 links. There the solve loses figures (the miss is 3 in a million at 100).

## 10. What it costs now

- **No new line.** But the rule of room (`UNFOLD.md`, `THIRDS.md`) now says more: the cut takes a tick.
- **A choice.** The five lines do not say what the open numbers are. That is a gap in the law, and these runs had not seen it before.

## 11. The next reduction

**What settles the two open numbers of a new place?** The law of lengths does not. The least energy is my choice. The register has the pair from the start, and it has read acts all the time. If the register settles them, no choice is needed. ~~That is the question to force now.~~ The next run found a rule of the register that does it (`SETTLE.md`, 72): a cut can be taken back at once. The run after it struck that for the lengths, since short waves then grow, and found the least gap (`SHORTS.md`, 73).

## 12. How it was checked

- `Moment.lean`: 9 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 4 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `tick.lean`: the cells fill the tick exactly. 112 conditions stand apart from the noise by seven powers of ten. A cutoff of 10⁻² and one of 10⁻⁴ give the same.
- My first solve had a cutoff inside the noise. It gave 500 times the wave's energy, and that jumped about. It is struck.
- `join.lean`: with no cut, all comes out as one, to a part in ten million or better.

| File | Holds |
|---|---|
| `Moment.lean` | The open numbers, no way back, the one least choice, the sum of all cuts, acts of a size |
| `M1_waiting_pair.obl` | The waiting pair reads an act at the end of its link |
| `tick.lean` | The cut with a tick of its own |
| `join.lean` | The two cuts that take no time |
| `gen.sh` | Writes M1 |
