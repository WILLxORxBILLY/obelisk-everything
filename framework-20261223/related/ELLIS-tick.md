**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`5f80aefe…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_tick_2.pl`) were run here on `ebbb1b94…`; the result matches. It was written at Billy's "Force the tick". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisTick.lean` (the report's `Tick.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). Also saved: `checks/EllisPlus.lean` (sha256 `f647f2cf…`), the session's attack on step 160 of the Pusey session: a count of lines keeps less of every pattern than of the even one, so no count gives the sign of a time (`less`); it compiles, standard axioms.
- `.obl`: `checks/ellis/obl/fortysixth/` holds `K1_tick.obl` and its generator, as changed by `checks/ellis/computed/fix_gen.pl` (read first; the result matches `7f0a0ada…`); the generator (text only) rewrites the file byte for byte (`fe72d463…`). `obelisk-lang run` decides all 7 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/strips.lean` (read first) was run here with 1000: −47.233643 against −47.232402, −127.090446 against −127.089186, −180.632037 against −180.630795, as reported.
- Notes from the framework session: the minus sign rests on the demand that news never carries less than nothing, supplied in STRETCH.md; the program counts squares of ticks with a plus, as the report says; "nothing seen outruns the news" is the session's step from `each_alone` and `front`. Whether any of it enters the chain is Billy's decision.

# Is a tick just one more edge?

Agent-written, Dec 30, 2026. Forty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 4, 6 and 11.

The question left by `RATIO.md`: lengths belong to edges, and F, the pace of clocks, belongs to places. That all that is held at a place goes at one pace had to be read in. But a pace says how long a tick is, and a tick joins two things, as an edge does. Is it one more edge?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes. In the register a tick already reads as an edge does.** The next thing on a line is other to the one before, just as two neighbours are other. [.obl: K1]
2. **Then "one pace for all" is an area.** Over each edge stand the ticks of its two places. The strip between them is the edge times the mean of the two ticks. So length × gap × pace is just area × gap. [Lean: `strip`, `at_rest`; Program] F is not a thing of its own any more. **All is said by lengths.**
3. **But a tick counts with the opposite sign.** That is forced by the demand of `STRETCH.md`: news carries something, and never less than nothing. [Lean: `sign_forced`, `is_kept`] With the sign of an edge the next tick runs away. [Lean: `plus_runs_away`]
4. **There is just one direction of ticks.** With none there is no news. With two, some news carries less than nothing. [Lean: `second_ticks`, `one_only`]
5. **A tick is 1/√3 of a link long.** That follows from the act of `NEWS.md`, and is no new number. [Lean: `tick_length`]
6. **Nothing that can be seen outruns the news.** `STRETCH.md` had left that open. [Lean: `each_alone`, with `front` of `News.lean`; the step between them is Mine]

---

## 1. What the register says

A clock is a thing h with its partner y (`CLOCK.md`). A tick makes the next thing h′ from the two. A made thing is other to both of its makers. So h′ is other to h. The comparison of h′ with h gives the same as that of two neighbours. [.obl: K1]

**So one comparison cannot tell a tick from an edge.** What tells them apart is the record: of h and h′ the one was made from the other. ~~By comparing, nobody can tell a tick from an edge.~~ That said too much. A run of ticks does not read as a run of edges: two ticks on, a clock that keeps to itself reads as at first, and two edges on, a place reads otherwise. [.obl: K1] But no reading gives the opposite sign of point 3. It comes from what is asked of the news.

## 2. The strip

Take a net that stands still. Each place p has a tick of length 1 − F(p) to its next self. Cells of four places become cells of five, with ticks among their edges. In four directions the gap sits at triangles, and the store is area × gap. (The silent cut of `RATIO.md` gives that in the same way.)

- The strip over an edge has the area: length × (1 − the mean of F at its two ends). [Lean: `strip`]
- The gap round the strip is the gap at the edge. [Mine: each cell stands upright on its ticks, so its angles are those of the cell below]

That is the store of `RATIO.md`, and also the way in which I had taken F at an edge there. The other triangles, between one tick and the next, add up to nothing up to the next order. [Mine]

The test: the net of `RATIO.md` with ticks, 648 cells of five places, and only lengths go in. F is drawn by chance. [Program]

| Edges changed by | Area × gap, with ticks | (1 − F) × length × gap |
|---|---|---|
| nothing | −0.001 | 0 |
| F | −47.234 | −47.232 |
| chance | −127.090 | −127.089 |
| both | −180.632 | −180.631 |

(F at most 1/1000, all in parts of its square. What is left between the two goes down with F, so it is of the next order.) The lengths come to rest at the ratio 1 again: stretched by 0.9 F, F and 1.1 F they are 0.46, 0.005 and 0.47 from rest. And the rule that is left for F is 12, −2 and 0 again: the six neighbours.

**Matter too.** A thing that rests is a line of ticks. A new thing on its line changes nothing real, so its store goes with the length of the line. That is M times (1 − F). [Mine, by `cut_ratio` of `Ratio.lean`]

## 3. The four directions

The rule of `STRETCH.md` can be written for four directions, with a number for each that says how a square counts there: 1 for space, σ for ticks.

- **To move a thing changes nothing real, along its ticks as well.** [Lean, whatever the signs: `unseen`] To move a thing along its line is to choose another own time for it. `NEWS.md` found that no clock for all is needed. This is the same.
- **At rest it is the store of `RATIO.md`, for every σ.** [Lean: `at_rest`] So F has no store of its own, and the ratio is 1. Neither has to be asked for.
- **The two shapes** have the store (w² + σv²) times their squares, with w steps along the way and v along the ticks. [Lean: `news`]

## 4. The sign, and how many

From the last line: what a shape p keeps, when it changes at the rate v, is w²p² − σv², times the strength. [Lean: `is_kept`] That is never below nothing just when σ is not above 0. [Lean: `sign_forced`] And σ = 0 would mean that ticks do not count, so nothing could travel. **So σ is below 0.**

The demand in full: something is kept, and for all that travels it is above nothing. It is asked only of what travels. The size does not travel, and its store may be below nothing (`STRETCH.md`). In other words: what travels goes to and fro, and does not run away.

This is the third thing that this one demand gives. Before it gave that the size is held, and that matter slows clocks (`STRETCH.md`).

*Counting would not give it.* A count of lines is never below nothing. So in each step each pattern keeps less than the even one, and it fades like heat. That is the sign of an edge. (A step of the Pusey session found that sign for depth.) Keeping gives the other sign.

*A second direction of ticks.* Then there are numbers between "across the wave" and the second ticks. They travel like the shapes, and their store has the sign of those ticks: below nothing. [Lean: `second_ticks`, `one_only`] So there is no room for it.

**So: some directions of space, and just one of ticks.** That there are three of space is still not forced.

## 5. How long a tick is

In `NEWS.md` the act was forced: twice the mean of the neighbours, less the old value. Written in squares it says: the squares of the steps along space, less three times the square of the step along the ticks, add up to nothing. [Lean: `tick_length`] So σ = −3, and a tick is as long as 1/√3 of a link. That is how far a wave goes in one tick. In k directions it is 1/√k.

So links and ticks are measured by one ruler. What that ruler is in metres is not given.

## 6. Nothing outruns the news

In `STRETCH.md` F held the size all at once over the whole net. Does something go faster than the news then? No:

- Since things can be moved without any change, they can be placed so that one simple condition holds. (The moves that do it obey the rule of the news themselves, so they can be found from tick to tick. [Standard]) In physics this is the choice of de Donder, or harmonic coordinates.
- Then each of the ten numbers travels by itself, by the act of `NEWS.md`, with its own part of the matter. [Lean: `each_alone`]
- By that act nobody at distance f can tell anything before tick f + 2. [Lean: `front` of `News.lean`]
- What can be seen are gaps, and a gap is read from numbers close by. [Mine]

**So "all at once" was only a matter of how the places had been chosen.**

## 7. Beside nature, and beside Ellis

- **One time.** M. Tegmark (1997) also finds that only one direction of time will do. His ground is another: with none or with more than one, nobody could foretell anything.
- **The own times.** Ellis (2006) says of the choice of lines and of the pace along them: "the resulting four dimensional spacetime is the same". That is `unseen` along the ticks. And of the table of lengths he says that it "determines the rate of change of time with respect to the coordinates, for this is the fundamental meaning of the metric". That is point 2.
- **His other point stands as well.** For him the four directions are not a finished block. It grows along each line. Here too: a tick is an edge, but it is made. The rule says which lengths fit, and the record grows by one thing after another. **This is a close match, given the added rule.** [Mine]

None of this is new to physics. It is T. Regge's form of Einstein's law, with ticks. New is what forces the sign and the one time, from one demand. I have not looked for others who did it so.

## 8. What it costs now

| | |
|---|---|
| Places that stay | supplied (`FALL.md`) |
| A length for each edge, ticks among them | supplied (`STRETCH.md`) |
| One strength | supplied (`FALL.md`) |
| What each new value is made of | supplied (`NEWS.md`) |
| The demand that news never carries less than nothing | supplied (`STRETCH.md`) |
| ~~F at each place~~ | **off the list:** it is the length of a tick |
| ~~One pace for all~~ | **off the list:** it is an area |
| The opposite sign, and only one time | **follow** from the demand |
| The speed, 1/√3 of a link in a tick | follows (`NEWS.md`) |

## 9. What is not shown

- What makes the waves, in numbers. A thing that moves has a slanted line, and the length of that line reads all ten numbers. So it should be the source. Not worked out.
- Strong pulls. Area × gap is a rule for them too, but nothing here tests it. (`EXPAND.md` tests it for closed spaces of equal cells.)
- The cells with the opposite sign. (`EXPAND.md` has them.) The program counts the squares of ticks with a plus, so that all angles are plain ones. For a net at rest `at_rest` says that the sign does not matter.
- Three directions of space.

## 10. The next reduction

Now there is one rule for lengths and ticks, and it is not only for weak pulls. In run 13 sixteen cells closed up like a sphere. Its edges can now get longer or shorter from tick to tick. And line 5 of the short list still asks what stretches the light from far away. **So the question to force is: does a closed space of cells grow, by this rule?** (`EXPAND.md`: yes, it cannot stand still. In fine cells it obeys Friedmann's law.) This is Ellis's own subject.

## 11. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Tick.lean`: 11 theorems. No gaps, only standard axioms. `at_rest`, `news` and `second_ticks` are for a wave along one direction of the net. No direction of space is favoured, so that is enough. [Mine]
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program: F at most 1/10, 1/100 and 1/1000.
- Papers, read in part: G. F. R. Ellis, "Physics in the Real Universe: Time and Spacetime" (2006), arXiv:gr-qc/0605049, section 3.3. M. Tegmark (1997), arXiv:gr-qc/9704009, section IV B 2.

| File | Holds |
|---|---|
| `Tick.lean` | Sections 2 to 6 |
| `K1_tick.obl` | A tick reads as an edge does |
| `strips.lean` | The program for section 2 |
| `gen.sh` | Writes K1 |
