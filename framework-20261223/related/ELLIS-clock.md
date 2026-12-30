**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`4994c5d2…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_clock_2.pl`) were run here on `d4d5ccce…`; the result matches. It was written at Billy's "Force the clock".
- Lean: `checks/EllisClock.lean` (the report's `Clock.lean`; Mathlib v4.15.0) was rebuilt here by `checks/ellis/computed/build_clock.sh` (read first) from `checks/EllisGrowth.lean` and `checks/ellis/computed/part2_clock.lean`. The result matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtyninth/` holds `C1_two_lines.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 9 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/chance.lean` (read first) was run here on the session's three argument sets: 1,400 runs, 228 stretched (210 with the slower sender), 821 squeezed, 80 equal, 271 cut off, as reported.
- Notes from the framework session: "time is the acts on a line" rests on a choice by least addition, the session's; a thing has many lines (`twins`), so this is a time per line, and depth is the longest. `no_such_clock` rules out clocks that hold what they count as acts in their record (tallies); a clock that writes its number some other way is not covered. Whether any of it enters the chain is Billy's decision.

# Which count is time?

Agent-written, Dec 30, 2026. Thirty-ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by `CROWD.md`: sections 4, 5 and 7.

The question left by `SHIFT.md`: light in nature arrives stretched. Counted in rounds, no signal in the net does. On a clock that counts faster than it doubles, it would. So which count is time?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Time is the number of acts on a line.** A line is a row of things, each made from the one before. A thing that is kept does not change, so by itself it has no time. This is a time along a line, as on the world lines of Ellis, and not the time of a thing: a thing has many lines. [Mine; that the count is fixed up to its unit is Lean: `time_is_a_count`]
2. **Each line has its own time.** Two lines between the same two things can have different numbers of acts. [Lean: `twins`; .obl: C1]
3. **The longest line has as many acts as the thing is deep.** That is what a round counts. So depth is a time of its own accord, and needs no schedule. [Lean: `longest_is_depth`, `line_depth`]
4. **A clock is not supplied any more. Any pair is one,** and it never stops. [Lean: `ticks`; .obl: C1]
5. **The way out of `SHIFT.md` is closed.** A thing of depth n holds at most 2ⁿ − 1 acts. So by depth n no tally clock can have counted more than that. A tally clock is one that holds each thing it has counted as an act in its record. The clock of `SHIFT.md` would need about 4ⁿ/2. [Lean: `record_holds`, `no_such_clock`] A clock that writes its count in another way, as a number, is not covered.
6. **So light need not arrive stretched on any clock of the net,** and the first signals that can arrive do not, as long as the sender's clock acts at every depth. [Lean, without rounds: `not_stretched`] A stretch needs a sender's clock that ran slow. [Lean: `only_if_slow`]

**The clock is found, and the failure stays.** Nature shows the stretching from all far sources. Here nothing makes far clocks slow.

---

## 1. Where time is

There are five counts one could take. A count that is to be a time at some thing must be there in the thing itself, in how it was made. Otherwise it depends on what others did in the meantime, and no start fixes that (step 90).

| Count | Is it in the thing? | |
|---|---|---|
| All acts of the whole trace | No. It depends on the order, and on how far the run has gone | out |
| Rounds, as a schedule | No. "A round is not in the register" (step 90) | out as a schedule, but see 3 |
| The things that go through a place (`SHIFT.md`, section 4) | No. No thing can hold so many acts | **out** |
| All acts in a thing's record | Yes. But an act then counts for more, the more its partner brings along | not even |
| **The acts on a line** | Yes | **left** |

The last step is a choice by least addition: a clock that weighs acts needs weights, and somebody has to supply them. If no act counts for more than another, and if times add up when lines are joined, then time is the number of acts, times a unit. [Lean: `time_is_a_count`; the choice is mine] The unit is free. The register gives no seconds.

F16, the only place in the register's definitions that speaks of a clock, asks for the same in another matter: a bound is to be "measured in deterministic units (evaluation steps, cases examined), never wall-clock time".

## 2. Lines, and two that meet again

Four items in a square: x, a, b, c, each other to its neighbours. One line goes from x by a and b, another by c. They meet in one thing: after three acts on the first, and after two on the second. [.obl: C1]

So two clocks that part and meet again need not agree. Physics knows this as the twin effect.

No line has more acts than the depth allows, and one line has just as many. [Lean: `line_depth`, `longest_is_depth`]

## 3. The smallest clock

Take two things that are other, x and y. Fire x with y, and what comes out with y again, and so on. Each firing is allowed. The meaning goes to and fro: x + y, x, x + y, x. [Lean: `to_and_fro`] It is a pendulum with two positions. It never has to stop, also in a start that is closed and finished.

By comparisons one sees only which way it points. How often it has ticked is in its record. So to read the number one needs the reader from outside who counts (`STAND.md`).

## 4. Light again

Now both ends have a clock, and no rounds are needed. A signal is something that is made from a thing on the sender's line. Let the sender's clock tick at every depth. If one signal can reach b at depth n, then one that is sent an even number of ticks later, 2j, can reach b at depth n + 2j. And b's clock shows no more ticks between two depths than there are depths between them. [Lean: `not_stretched`, `line_depth`]

This is about what can arrive first, and about depth. What about a run in which one act follows another? Steps 132 and 146 give the order that favours no pair: each ready pair is as likely as any other. The program made 1,400 such runs on a row, with two clocks some steps apart [Program]:

| Between the first signal and the last, b's clock shows | Runs |
|---|---|
| fewer ticks than the sender's clock (squeezed) | 821 |
| as many | 80 |
| **more (stretched)** | **228** |
| not known, the run was cut off | 271 |

- **So here some signals do arrive stretched.** In 210 of the 228 runs the sender's clock had run slower than b's. That is what `only_if_slow` says about depth.
- **What makes a clock fast or slow is the crowd.** In 867 runs one of the two places had more than twice as many things that are other to it. In 800 of them the clock at the crowded place was ahead. (Corrected, `CROWD.md`: this holds for a line that goes on with whoever comes, as in this program. A clock that keeps to its own partner does not feel the crowd.)
- **But there is no rule that far sources look slow.** The two places are alike in the start, and it goes either way. Squeezing is much more common.

## 5. Beside Ellis, and beside others

**Ellis puts time in the same place.** In "Physics in the Real Universe: Time and Spacetime" (2006) he writes that the evolution of time "is not related to any preferred surfaces in spacetime; rather it is associated with the evolution of proper time along families of world lines." And time in general relativity is determined "as a path integral along timelike world lines". Here the rounds are such surfaces, and the lines are what is left. His spacetime grows: "spacetime itself evolves, as do the entities within it". The record grows too (`TIME.md`).

**The causal-set approach to quantum gravity has the same count.** "A natural choice for the discrete timelike geodesic distance" between two events "is the length of the longest chain" (Surya 2019). There the order of events is laid down. Here it is the order of making. [Mine]

**Against nature:**
- The light of far sources is stretched, without exception. Here it is not.
- Clocks near a great mass run slow. If a crowded place is like a mass, then no clock slows here: a pair does not feel the crowd, and an open line goes faster (`CROWD.md`). That likeness is only a guess of mine.

## 6. What this does to the short list

Line 5 had two ways to stretch the light. The second, a clock that counts faster than it doubles, is gone. In its place: **something that makes the clocks of far sources slow.** It must be supplied. And one thing goes off the list: the clock. A pair is one, and the unit is free. [Mine]

`SHIFT.md` said that the rounds are supplied. As a schedule they are. But depth, which they count, is the time on the longest line, and it is in the things.

## 7. The next reduction

A line that goes on with whoever comes ticks faster where more is other to it. General relativity is a theory of how matter changes the pace of clocks. **So the question was: what does a crowd do to a clock?** `CROWD.md`: nothing, if the clock keeps to itself.

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Clock.lean`: 10 main theorems and their helping ones. No gaps, only standard axioms. It uses no rounds and no picture of the net.
- `not_stretched` is for signals sent an even number of ticks apart, since after an odd number the clock points the other way. `only_if_slow` is for any two things of one meaning on one line.
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program: rows of 11 and 14 items, two clocks 4 or 7 steps apart, 4 or 7 signals, runs cut off at 20,000 or 30,000 things. My first version left out the runs that were cut off. That hid stretched signals, so I changed it. A line there goes on with the first thing that is made from its last one.
- Papers, read in part: G. F. R. Ellis (2006), arXiv:gr-qc/0605049. S. Surya, "The causal set approach to quantum gravity" (2019), arXiv:1903.11544, section 4.3. The twin effect and slow clocks near a mass are common knowledge, and I looked up no source for them.

| File | Holds |
|---|---|
| `Clock.lean` | Sections 1 to 4 |
| `build.sh`, `part2.lean` | Make `Clock.lean` from `Growth.lean` |
| `C1_two_lines.obl` | Two lines that meet, and a pair that ticks |
| `chance.lean` | One act at a time, no pair favoured |
| `gen.sh` | Writes C1 |
