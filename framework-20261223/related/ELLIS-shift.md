**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`316bef3f…`), after `checks/ellis/computed/fix_shift.pl`, `fix_shift_2.pl` and `fix_shift_3.pl` (read first) were run here on the first version (`c7f92f70…`); the result matches. It was written at Billy's "Force the redshift".
- Lean: `checks/EllisSignal.lean` (the report's `Signal.lean`; Mathlib v4.15.0) was rebuilt here by `checks/ellis/computed/build_signal.sh` (read first) from `checks/EllisGrowth.lean` and `checks/ellis/computed/part2.lean`. The result matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtyseventh/` holds `W1_together.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 7 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/arrive.lean` (read first) was run here with `lean --run` on the session's five argument sets (7 100 1, 9 10 2, 7 2000 11, 8 200 12, 10 6 13): 2,316 nets, 65,800 arrivals, 0 against the law; 49,350 pairs one round apart, 0 stretched, 14,744 together, as reported.
- The framework session's review (the front is a link, not a read message; rounds are a supplied schedule, step 90; `never_stretched` leads; things alone cannot say which count is time, and a count of acts needs a supplied order, such as step 132's even chance) is worked into this version. Section 4's clocks are by hand. Whether any of it enters the chain is Billy's decision.

# Does a signal arrive stretched?

Agent-written, Dec 29, 2026. Thirty-seventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's reviews: the note before the answer, points 1, 2 and 5, and sections 1, 4 and 5.

The question left by `GROWTH.md`: nobody lays a ruler between galaxies. What is measured is light, and it arrives stretched. Two flashes that left a far galaxy one day apart arrive here more than one day apart. Does the net do that?

**What is supplied from the outset:** the signal, a clock at each end, and the rounds. In a round, all pairs that are ready fire at once. That is a schedule, and step 90 says: "A round is not in the register: F20's trace has one act after another." Which things can be made does not depend on it, but when they are made does. The register has acts, and no rate. So "stretched" has a meaning only when somebody says what the clocks count. Here both clocks count the same thing.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Counted in rounds, no signal ever arrives stretched.** Two signals that were sent p rounds apart arrive p rounds apart, or less. [Lean, every start: `never_stretched`] This is the firm part: it needs no picture of the net.
2. **There is an exact law of arrival, for every start.** The front of a signal that is sent in round t over d steps arrives in the first round n with **d + 2ᵗ ≤ 2ⁿ**. The front is a link, and not yet a message that somebody has read (section 1). [Lean, every start: `arrival_law`]
3. **Old signals arrive together.** All that was sent in the first rounds, while 2ᵗ ≤ d, arrives within two rounds that follow each other. That is the opposite of what nature shows. [Lean: `bunched`; .obl: W1]
4. **A clock made of a ruler and a signal does not help,** if the source is two ruler lengths away or more. [Lean: `ticks_not_stretched`]
5. **So the failure of `GROWTH.md` stands on two legs, if a round is a unit of time.** But that "if" is all of it. A round is a supplied schedule, and a count. **Once things are made in rounds, only the clock decides whether light is stretched.** With a clock that counts faster than it doubles, far signals do arrive stretched, and the more so the farther they come. (Dec 30, `CLOCK.md`: no thing in the net can be such a clock.)

---

## 1. What a signal is here

In the bare register nothing is news: the start decides all that is made. So a signal must be supplied. The least one is a **disclosure** (step 59): a new item e that is linked with the place a and comes in round t. All other items are there from round 0, and every thing is made as soon as its makers are there.

The signal **has reached** b as soon as something that was made from e is other to b. This is the front: nothing from e can touch b earlier. Whether b can read it is another matter. By comparisons alone it cannot (`SPEED.md`, section 5). So a message comes at that moment at the earliest.

## 2. The law of arrival

From its round t on, the event can fire with stretches that others have made in the meantime. In round n it has reached exactly 2ⁿ − 2ᵗ steps, and not more. [Lean: `front`, `front_is_made`] For a distance of 1,000 steps:

| Sent in round | Arrives in round | On the way |
|---|---|---|
| 0 | 10 | 10 rounds |
| 1, 2, 3, 4 | 10 | 9, 8, 7, 6 |
| 5 to 10 | 11 | 6, 5, 4, 3, 2, 1 |
| 11 | 12 | 1 |
| 12 | 13 | 1 |

The first five signals arrive together. From round 10 on, each signal arrives one round after it was sent, and the distances in time are kept.

*Why nothing is stretched.* Things are kept. So whatever the first signal can do, a later one can do as well, and as fast: the world that it finds holds more, and never less. This needs no picture of the net at all. [Lean: `birth_later`]

**An attack on it.** The program made 2,316 random nets and sent signals in rounds 0 to 3. All 65,800 arrivals were as the law says. Of 49,350 pairs of signals sent one round apart, none arrived stretched, and 14,744 arrived together. [Program]

## 3. Beside nature

White and others (2024) measured 1,504 exploding stars. The farther away, the slower they seem to go. If a time Δt at the star arrives as Δt · (1 + z)ᵇ, they find b = 1.003 ± 0.005 (and ± 0.010 for hidden errors). No stretching would be b = 0. They call that ruled out "at very high significance".

**So if a round is a unit of time, the bare register is wrong about light.** This does not lean on what a ruler is. It leans on what a clock is.

## 4. It is a matter of the clock

A round is a count, and nobody has shown that it is a duration. `SHORT.md` lists durations among the things that are not given. So let a clock show some number c(n) in round n, the same at every place. Rounding to whole rounds is left out here. [Mine, from the law of arrival]

| The clock shows in round n | Signals from far away |
|---|---|
| n: it counts rounds | squeezed together, then unchanged |
| 2ⁿ: it doubles | **unchanged, always.** A signal sent at time T over d steps arrives at T + d. So it goes one step in each unit of time: a fixed speed [Lean, up to the rounding: `doubling_clock`] |
| something that grows faster than 2ⁿ | **stretched** |

The last row is not far-fetched. Take a row, and count at each place the things that go through it. After n rounds there are 2ⁿ(2ⁿ + 1)/2. On that clock, a signal from d steps away, sent in round t, arrives stretched by about

> 1 + d/2ᵗ.

So it is stretched, and the stretching grows evenly with the distance, as Hubble found for near galaxies. No distance grows, and no atom shrinks. **I do not claim that this is the clock.** It is one count among many, and I chose it. ~~It shows that the door is open.~~ (Dec 30, `CLOCK.md`: the door is closed. After n rounds a thing holds at most 2ⁿ − 1 acts, and this count is larger.) [Mine]

*What the rounding does.* In whole rounds, signals arrive in bunches. For a smooth stretching one would need a finer order than rounds. That is open. The trace of F20 is such an order: one act after another. Step 132 looks at it with an even chance for each pair that is ready. That chance is supplied too. When a signal arrives there is another question, and I have not looked at it.

## 5. The next reduction

`GROWTH.md` put a line back on the short list, with two supplies: something that tells matter from space, and something that shortens matter. Now there is a second way: a clock that counts faster than it doubles. It could be a count of what is made. A clock is supplied in any case, as said at the head. So this way needs less, if the register says which count is time. F20 has a trace: "Extending a trace by an action gives h′ = ha." There every action counts, and not every round. Things alone cannot answer it: the start fixes things, and not events (step 90). A count of acts needs an order, and somebody has to supply it. **So the question was: which count is time?** `CLOCK.md`: the acts on a line. The longest line has as many as a round counts.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Signal.lean`: 6 main theorems and their helping ones. No gaps, only standard axioms. The first part is copied from `Growth.lean`.
- `never_stretched` is for all starts, and for events with any links. `arrival_law` counts the steps along a shortest way from the event, in any start.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The table in section 2 follows from the law. The program ran on nets of 7 to 10 items, up to 9 steps.
- Section 4 is by hand, except for the doubling clock.
- Paper, read in part: R. M. T. White and others (DES Collaboration), "The Dark Energy Survey Supernova Program: Slow supernovae show cosmological time dilation out to z ∼ 1" (2024), arXiv:2406.05050. What Hubble found is common knowledge, and I looked up no source for it.

| File | Holds |
|---|---|
| `Signal.lean` | Sections 1 to 4 |
| `build.sh`, `part2.lean` | Make `Signal.lean` from `Growth.lean` |
| `W1_together.obl` | Two signals, sent one round apart, arrive together |
| `arrive.lean` | The attack on the law |
| `gen.sh` | Writes W1 |
