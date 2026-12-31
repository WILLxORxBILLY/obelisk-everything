**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`6fa84f5a…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_edge_3.pl`) were run here on `1203515e…`; the result matches. Earlier: `25d5a140…` by `fix_edge.pl`. The fix (fifty-sixth run, `ELLIS-loss.md`) takes back the clash of section 5: what is kept does not change and needs no act. It was written at Billy's "Force the edge". It is about the added formulation with lengths, not the bare register, as it says at its head. Fixes to three earlier pages came with it and were run here: `fix_shells_2.pl` (SHELLS, to `9223009a…`), `fix_price_5.pl` (PRICE, to `ba51be50…`), `fix_short_39.pl` (SHORT, to `00342c45…`); each result matches.
- Lean: `checks/EllisEdge.lean` (the report's `Edge.lean`; Mathlib v4.15.0, stands alone). It is the third version (`140746d8…`), made here from `8e89195e…` by `checks/ellis/computed/fix_edge_lean.pl` and `fix_edge_lean_2.pl` (read first); it matches the session's sha256 and compiles (exit 0, no `sorry`, 19 theorems, standard axioms only). `length_gap` and `a_is_speed` take the demands (`leans`, `along`, `lines`) as given, on any stretch, as the report says. `passes` compares the integrand at two ticks; `falls_through` bounds the own ticks from any shell below the start, and the first stretch, from rest, is by the program. `never_nothing` takes length × gap = C as given. (The first version had 13 theorems and `length_gap` asked the demands at all times.) **Note from the framework session, now settled by `fix_edge_lean_2.pl` (`ends` takes blocks 0 to n, premises for i ≤ n or i < n, and 0 < L): the second version of `ends` asked its premises for every shell i in ℕ** (`hd`, `hG`, `l0`, `hL`, `hF`, `demand`), so it says nothing about a net that has a last shell, which is the case at hand (`no_next`). Its proof uses them only for i < n and g n ≤ F, so stating them for i < n would close this; sent to the Ellis session on Dec 31.
- `.obl`: `checks/ellis/obl/fiftyfifth/` holds `V1_no_mark.obl` and its generator `gen_v1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 7 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/inside.lean` (read first) was run here with 200 and 800 steps, and gives the report's numbers: one block's angle 0.988432 and leaning −0.181575 from the corners, as the formulas give; last shells 0.5005, 0.3337, 0.1668, 0.0167, 0.0017 of the edge; own ticks 0.62 to 1.55; the fall from 4 times the edge, own 11.9208, far 17.95, 21.31, 24.64, 27.98.
- Note from the framework session, now settled: in `inside.lean` the largest change of a / speed grew as the steps were made finer (v = 5.99: 0.00086, 0.0031, 0.0173 at 200, 800, 3,200 steps). The Ellis session traced it to rounding, since `inside.lean` takes small changes as differences of two almost equal stores. `checks/ellis/computed/exact.lean` (read first; the same store with exact slopes) was run here at 200, 800 and 3,200 steps: a / speed off by 27.6, 2.04, 0.130 parts in a million (v = 3; v = 5.99: 25.6, 1.83, 0.116), length × gap by 15.1, 0.86, 0.053 at v = 5.99, as the report says. With even steps of 0.1 to 0.0001 of the edge (12 places) it finds no next shell after 8, 28, 83, 833, 8,333 shells, own ticks 1.1572 to 1.1578 (bound 2.6227), and the far count adds 3.337 for each factor of ten in the tick.
- Note from the framework session: the first version read a clash with "items are kept" (decision 2). The framework session pointed out that in the chain decision 3 says a comparison waits for nothing but its two things, and "all of it" says what fires, so the clash is with decision 3 and sharper there. `fix_edge.pl` took back the clash with decision 2; `fix_edge_2.pl` puts in the clash with decision 3, as the price of line 4 of `PRICE.md`.

# What is there, where a tick has no length?

Agent-written, Dec 31, 2026. Fifty-fifth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 2, 3, 5 and 8.

The question left by `SHELLS.md`: near enough to a heavy body there is a shell where a tick has no length. In smooth space that is the edge of a black hole. What is there? And what is past it?

**This is about the added formulation, with lengths (`PRICE.md`), and not about the bare register.** Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **At the edge there is nothing.** Who falls passes it after a finite count of own ticks. [Lean: `falls_through`; Program] No comparing marks it. [.obl: V1] Only a clock at rest there would have ticks of no length, and nothing can be at rest there.
2. **Past the edge the same law goes on, with two parts changed over.** What was the length outward is now made of ticks, and what was the tick is now a length. So the shells follow each other in time, each smaller than the one before. Nothing can stand still, and nothing comes back out.
3. **No shell shrinks to nothing.** [Lean: `never_nothing`] With V places on a shell, the last is 2/V of the size of the edge. [Lean: `how_small`; Program] In smooth space it goes down to nothing.
4. **But there is an end, and the net does not take it away.** After a finite count of ticks, the lines of the places run as fast as light, and the gap is a full turn. [Lean: `ends`, `full_turn`; Program] There the rule stops, on a net of any steps. That is the end that Hawking and Ellis are known for.

`SHELLS.md` said that the rule cannot go on inside. That was wrong. Shells at rest cannot. The rule can.

---

## 1. Who falls passes the edge

Let a thing go at rest, at 4 times the size of the edge, with 12 places on each shell. Count its own ticks, and those of a clock far away, until the tick at its shell has shrunk to n. [Program; unit: a link at the edge]

| n | Own ticks | Ticks far away |
|---|---|---|
| 0.1 | 11.9126 | 17.95 |
| 0.01 | 11.9208 | 21.31 |
| 0.001 | 11.9208 | 24.64 |
| 0.0001 | 11.9208 | 27.98 |

The own count stops growing: it reaches the edge. [Lean, from any shell below the start: `falls_through`. The first stretch, from rest, is by the program.] The far count grows by the same amount for each step, without end. [Lean, for fine shells: `far_clock`] So from far away one never sees the thing pass. (Each factor of ten in n adds 3.337. That is what the law gives for 12 places.)

By comparing, two shells one after the other read each other in the same way. Change them over, and every reading is the same, also for things that turns make. [.obl: V1] So no comparing says "here is the edge". The lengths say it, and they are the added part.

## 2. Past the edge

Inside, the shells are cut out of time and not out of space. A block now stands on a triangle, and goes on in ticks. Each place also has a length a to its next one, along a tube. The tick outside turns into this a.

The program again takes only the store, with ticks counted with the opposite sign, and all angles from the corners of the blocks. It finds each next shell and each next a from two demands, and tests the third. [Program, about 5,600 to 10,700 shells]

- **Length × gap goes on unchanged,** with the same number. That is what the body weighs. [Lean: `length_gap`; Program: to five parts in a million]
- **a is as long as the shells shrink fast.** Outside, a tick was as long as the shells widen. It is the same law. [Lean: `a_is_speed`; Program `exact.lean`: to 27, 2.0 and 0.13 parts in a million, with 200, 800 and 3,200 steps] In `inside.lean` this law fitted worse with finer steps. A review saw that. It was the rounding of numbers: that program takes small changes as differences of two numbers that are almost alike.
- The third demand holds to three parts in a million.

(In Lean, the two demands are given, as in `SHELLS.md`. I got them from the store by hand. `exact.lean` starts from the store.)

The rule by itself would also let the shells grow, which is the same run backwards. What falls in from outside meets the shrinking ones. [Mine]

## 3. The end

The gap at a place's line is a full turn less the angles round it. An angle is more than nothing. So the gap is less than a full turn, and since length × gap stays, **no shell is smaller than that number divided by a full turn.** [Lean: `never_nothing`, `wedge_pos`]

| Places on a shell | Last shell beside the edge, by the law | By the program | Own ticks from edge to end, beside the size of the edge |
|---|---|---|---|
| 4 | 1/2 | 0.5005 | 0.62 |
| 6 | 1/3 | 0.3337 | 0.90 |
| 12 | 1/6 | 0.1668 | 1.20 |
| 120 | 1/60 | 0.0167 | 1.51 |
| 1,200 | 1/600 | 0.0017 | 1.55 |
| **smooth** | **0** | | **1.57** |

(The program begins a little past the edge, and so its counts are too low by up to 0.02. It stops one part in a thousand before the end. The number of places above 12 is a mean, as in `SHELLS.md`. "Smooth" is half of π [Standard].)

What happens at the end:

- **What stays finite:** the size of a shell, the gap, and the count of own ticks.
- **What does not:** the length a along the tube grows without bound, as the lines of the places come near the speed of light. [Program]
- **There is a last shell, on a net of any steps.** At each shell the walls lean more than before, by (ticks × gap) / (v × length). And they cannot lean more than light. So the ticks of all blocks together have a bound, however many blocks there are. [Lean: `ends`, `gap_least`] Where the lean is used up, no next block meets the demand, whatever its size and its ticks. [Lean: `no_next`] The program with even steps of 1/10, 1/100 and 1/10,000 of the edge finds no next shell after 8, 83 and 8,333 shells. The own ticks are 1.158 links each time. (With steps as wide as 1/33 the last shell can lie a little below the bound of the table: 0.160 and not 0.167.)
- **With lines that are not ticks there is no answer either.** The lines of the places would no longer be made of ticks. Then there is no before and after round them, and the store has a part, area × a full turn, that no small change leaves alone. [Mine, by hand]

For a body as heavy as the sun, pressed inside its edge, the end comes after about 15 millionths of a second. For one of 6.5 billion suns, after about 28 hours.

## 4. Beside Ellis

- **Where he is confirmed.** S. Hawking and G. F. R. Ellis (1973) call a space singular if lines in it end after a finite count of ticks, and not if some number has no bound. By that measure this net is singular too. **The end stays.** A net does not cure it.
- **Where the net does better than smooth space.** Ellis, with K. Meissner and H. Nicolai, wrote on infinity in physics in 2018. I know that paper by its record only. If the demand is that nothing real is infinite, the net meets half of it: no size is nothing, and no gap is more than a full turn. The length a still has no bound.
- **A different net gave a different answer.** V. M. Khatsymovsky (2021) has a black hole on cubes with no singular place at the centre. I read that paper in part, and did not compare the two rules.

## 5. What this says for Obelisk

- **Items are kept** (decision 2). But by line 4 of `PRICE.md` a thing acts as often as its line is long. So what falls in has only a finite count of acts left, and then the rule has no next one. **An item is kept, and there is no act that keeps it.** I first wrote that this does not fit. **It does** (`LOSS.md`): what is kept does not change, and needs no act. [Mine]
- **But decision 3 is not kept there.** Two things that are other are ready, and by decision 3 ("only those two", "all of it") what is ready fires. Past the end two kept things can be other, and the rule has no act for them. That is the price of line 4 in `PRICE.md`, and it is on the list already. Elsewhere line 4 slows a pair. Here it stops it. [From a review]
- The bare register has no such end. There an act can always follow. [Mine]
- That Einstein's law is not the whole of it at the end is what most physicists say [Standard]. The decisions do not say it.

## 6. What is not shown

- That it holds for nets where not all places of a shell are alike. Smooth space with less symmetry behaves much more wildly near the end [Standard].
- The body itself falling in. Here all is empty, and the edge has always been there.
- A body that turns round itself.

## 7. The next reduction

What falls past the edge acts a finite number of times, and nothing of it comes back. But items are kept. **So the question to force is: is what fell in lost?** (`LOSS.md`: no. What it was is out here, and what became of it is never known out here.)

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Edge.lean`: 19 theorems. No gaps in the proofs, only standard axioms. `length_gap` first asked the demands at all times. But these lines end, so no run of shells met that. Now it holds on any stretch. `ends` first asked its premises of endlessly many blocks. Now a run that stops is enough.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `inside.lean`: steps of 1/200 and 1/800. The angles from the corners match the formulas. `exact.lean` uses those formulas with exact slopes.
- Papers: S. W. Hawking and G. F. R. Ellis, "The Large Scale Structure of Space-Time" (1973), by J.-P. Luminet's account of it, arXiv:2508.12321, read in part. G. F. R. Ellis, K. A. Meissner and H. Nicolai, "The physics of infinity", Nature Physics 14, 770 (2018), by its record. V. M. Khatsymovsky, arXiv:2112.13823, read in part.

| File | Holds |
|---|---|
| `Edge.lean` | Sections 1 to 3 |
| `V1_no_mark.obl` | No comparing marks the edge |
| `inside.lean` | Sections 1 to 3, with angles from the corners |
| `exact.lean` | Sections 2 and 3, with exact slopes and even steps |
| `gen.sh` | Writes V1 |
