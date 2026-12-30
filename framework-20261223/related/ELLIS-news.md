**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`1ac63d90…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_news_row_2.pl`) were run here on `727c9bd4…`; the result matches. It was written at Billy's "Force the news". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisNews.lean` (the report's `News.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortythird/` holds `N1_undo.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core. It is about the register's turn only.
- Also saved: `checks/EllisRow.lean` (sha256 `fd94dfd8…`; Mathlib, standard axioms, compiles here), the session's own proof of two claims of step 170 of the Pusey session (`turn_is_swap`, `wave`) and of a limit (`one_mark`: swaps only carry marks).
- Programs: `checks/ellis/computed/order.lean` and `travel.lean` (read first) are saved.
- Notes from the framework session: "the same act twice leads back" is a demand taken over from the turn (F18), the session's choice; the waiting order is supplied, as the report says; `one_wave` needs a net of two colours. Whether any of it enters the chain is Billy's decision.

# When matter moves, how does the news of it travel?

Agent-written, Dec 30, 2026. Forty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 2 and 6.

The question left by `FALL.md`: there each place has a number F, which says how slow the clocks are there. F is the mean of its neighbours, but for matter. That rule holds all at once, over the whole net. But things come by acts. So when matter moves, how does the news of it travel?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The act is forced.** New F = twice the mean of the neighbours, less the old F. It is the only act of its kind that keeps anything that sees F. [Lean: `kept_forces` in `Stretch.lean`, and `kept`] It is also its own undoing. [Lean: `act_forced`, `twice`]
2. **How the news travels depends on the order of the acts.**
   - **If each place waits until all its neighbours have acted, the news is a wave with one speed.** [Lean: `one_wave`, `front`, `wave`; Program]
   - **If chance picks the next place, the news smears like heat.** Twice as far takes four times as long. [Lean, for the mean: `by_chance`; Program]
3. **Nature has the first.** The news of gravity and light arrive together, to about one part in 10¹⁵. So the waiting must be supplied, or what it follows from: what each new value is made of (section 2). By chance alone, which is step 146, it does not come out.
4. **But the wave is of the wrong kind.** One number at each place gives a wave that only swells and shrinks. Nature's waves stretch one way and squeeze the other. The data rule out the first kind by a factor of about 10²³. **So one number at each place is not gravity.** It gives the pull at rest and the speed, and fails here.

---

## 1. The act

At a place p, let M be the mean of F over its neighbours (with the matter at p). An act at p gives p a new F. Asked of it [Mine]:

- It reads the neighbours and p itself, as they are now. That is decision 4, "present state only".
- An even F may stand (`FALL.md`).
- **Something is kept.** There is a store that sees F and that no act changes.

Then the new F is 2M − F, and nothing else. [Lean: `kept_forces`; that such a store is there: `kept`] So the same act twice leads back. [Lean: `twice`] The register's own act does that too: turn y by x twice, and y is as before (F18). [.obl: N1] But it has another reason for it: there 1 + 1 = 0. So the turn is a likeness here, and not the ground. F is thrown over to the other side of the mean.

**On a row the likeness is more than that** (found in the Pusey session, its step 170, and proved here again). Let the items be pairs of places. Then the turn by a pair swaps the two places in every meaning, and does nothing else. [Lean: `turn_is_swap` in `Row.lean`] Let neighbours on a row swap, beat by beat, first with the one side and then with the other. Then what stands at the places obeys: new F = the two neighbours less the old F. [Lean: `wave`] That is the act above, with the minus, from the bare register's own turn. What is supplied is which pairs turn at which beat. **It ends there:** the turn only carries things from place to place, and never spreads one mark over two. [Lean: `one_mark`] So in three directions it gives no wave that goes out evenly from one place, and no pull that one source spreads out by swaps. (A standing pattern that falls off is not shut out by this.)

- It stands still just where the rule of `FALL.md` holds. [Lean: `still`] So the fall-off at rest is the same as there.
- Acts at places that are not linked can change their order. [Lean: `swap`]
- One quantity never changes, in whatever order the acts come: what the differences over the links hold, less what the matter takes. [Lean: `kept`] It is like energy. [Mine]

*The other plain act.* To set F to the mean itself is not its own undoing. It loses things: on a ring of four, the pattern 1, 0, −1, 0 goes to nothing, as if it had never been. [Lean: `mean_loses`]

## 2. The order decides

The register has one act after another, and does not say which comes next (step 90). Three orders [Program]:

| Order | At distance 4, part of the final value at tick 8 | at tick 32 | at tick 128 | |
|---|---|---|---|---|
| Each place waits for **all** its neighbours | 0.5 | 1.06 | 1.02 | a wave |
| Each place waits for **one** neighbour | 0.05 | 0.32 | 0.62 | smears |
| Chance only | 0.03 | 0.26 | 0.54 | smears |

(In a tick half of the places act, so each place acts once in two ticks. For the last two rows: the same number of acts, and the mean of 80 runs.)

**Waiting for all.** p may act when all its neighbours are ahead of it in their own time.

- Two places that may both act are never linked. So which of them goes first does not matter. [Lean: `apart`, `swap`]
- There is always one that may act. [Lean: `never_stuck`]
- **After every such run, each place holds just the value of the wave at its own time.** [Lean: `one_wave`] No clock for all is needed, and no beat. In the program, three runs in different orders by chance, 133,750 acts each, gave the wave to the last bit at all 6,859 places. Halfway, the own times ran from 16 to 25.
- *A limit.* At the start the own times of neighbours must be one apart. That can be done only in a net whose places can be sorted into two colours, so that no two of one colour are linked. The plain net of three directions is such a net. A net with loops of three, as in the cell of the short list, is not. There I have not worked it out.

**Can the waiting be had from the register? In part.** Take each F as a made thing. All made things are kept, so the old F at p stays beside the new one. The new one is made of parts: F at p at its time t, and F at the neighbours at time t + 1. A thing can be made only when its parts are there. **So to wait for the neighbours is just to wait for the parts.** [Lean: `waiting_is_parts` in `Stretch.lean`] No order need be supplied then: every order that is possible gives the same values. [Lean: `one_wave`]

What is supplied is what each value is made of. In the order by chance that is "the latest value of each neighbour". But where things are kept, nothing is marked as the latest. [Mine] The price: to read the own time of a value is to read how it was made. Decision 4 says that the law reads meanings, and not derivations. So this goes against decision 4 as well.

**Chance only.** Then on the mean F at each place moves a little toward the mean of its neighbours. [Lean: `by_chance`] That is the rule of heat. The news needs 97 ticks to distance 4, and more than 400 to distance 8.

This is a second place where the order of the acts changes the outcome. Step 148 has the other: the mix on one pair.

## 3. The speed

**The front.** Nobody at distance f from the matter can tell anything before tick f + 2. [Lean, every net: `front`] So it goes one link in each tick.

**The wave.** Long waves go 1/√3 of a link in each tick, in a net of three directions, and equally fast in all directions. [Lean: `wave`; for long waves by hand] That is 1.73 ticks for each step of distance.

The test: matter appears in the middle of a box, and F is even before. When does F pass half of its final value? [Program]

| Along a direction | Tick | Across, corner to corner | Tick |
|---|---|---|---|
| 4 | 8 | 5.2 | 10 |
| 8 | 15 | 10.4 | 19 |
| 12 | 22 | 15.6 | 28 |
| 16 | 29 | | |

That is 1.75 ticks for each step along a direction, and 1.73 across. When the wave has passed, F stays near the value of `FALL.md` (0.94 to 1.05 of it).

**The same speed for all.** The act was forced by demands that do not speak of gravity. So every number at the places that meets them travels by the same act, and at the same speed. If light is carried by such a number, it goes as fast as the news of gravity. [Mine]

**Beside `SPEED.md`.** There the bare register had no fixed speed, for each made thing can act. Here places are not made, and only neighbours read each other. That is the added rule which `SPEED.md` asked for.

## 4. Beside nature

- **The speed fits.** In 2017 two stars merged. Gravity and light from there arrived 1.74 seconds apart, after more than a hundred million years. The two speeds differ by between −3 × 10⁻¹⁵ and +7 × 10⁻¹⁶ of the speed of light (Abbott and others 2017).
- **The kind does not.** From the same event: "overwhelming evidence in favor of pure tensor polarization modes in comparison to pure vector and pure scalar modes" (Abbott and others 2019). A wave of one number is the pure scalar kind. The logarithm of the odds against it is 23.09 ± 0.08.

## 5. Beside Ellis

- **The direction of the news.** The law can be undone, so it allows news that comes in as well as news that goes out. Why do we see only the second? Ellis (2001) says that the difference must lie in the first and last conditions of the universe, which "effectively disallow half of the solutions that are in principle allowed by the time-reversible microphysical equations". Here the start does it: two runs with one start are alike at p until the front arrives. [Lean: `front`] **This is a close match, given that the start holds no news.** [Mine]
- **Against this formulation.** For Ellis the one-number part of gravity does not travel as a wave at all. He says of the scalar and vector parts that "the characteristics for these modes are timelike curves rather than null surfaces". Only the third part, the tensor part, goes at the speed of light. So he and the data say the same.

## 6. What it costs now

| | |
|---|---|
| Places that stay | supplied (`FALL.md`) |
| A number F at each of them | supplied (`FALL.md`) |
| One strength | supplied (`FALL.md`) |
| The act | **forced**, by the demand that something which sees F is kept |
| What each new value is made of | **supplied, new** |
| The order: each place waits for all its neighbours | follows from that |
| The speed in links for each tick | follows |
| What a link and a tick are in metres and seconds | not given |

Step 150 says that a clock which looks at the two things only runs out, and that one which lasts must read more, or have a shared beat. Waiting for the neighbours is of the first sort: it reads more than two. But it needs no shared beat.

## 7. The next reduction

One number is too little. Nature's news stretches one way and squeezes the other. **So the question to force is: what must each place carry, so that the news has that shape?** (`STRETCH.md`: a length for each of the six edges of the cell. Then F does not travel any more. It holds the size.)

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `News.lean`: 12 theorems with their helping ones. No gaps, only standard axioms. `front` holds for every net, `kept` for every finite one, and `one_wave` for every net of two colours.
- `by_chance` is about the mean after one act. That it goes on like that, act after act, follows since the act only adds and multiplies by fixed numbers. [Mine] Single runs scatter round the mean.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. The `.obl` file is about the turn of the register only: the language has no numbers at places.
- The programs. The wave: a box with 44 steps from the middle to the edge, 62 ticks, and for the table of section 2 with 24 and 60 steps, 32 and 128 ticks. Heat, exact mean: 24 steps, 400 ticks. Chance and waiting for one: 14 steps, 2 times 40 runs each, 128 ticks. Waiting for all: 10 steps, 40 ticks.
- In the program matter appears. In nature it moves. The act adds up, so to move is to go at one place and to come at another. [Mine]
- Papers: B. P. Abbott and others, "Gravitational Waves and Gamma-Rays from a Binary Neutron Star Merger" (2017), arXiv:1710.05834, and "Tests of General Relativity with GW170817" (2019), arXiv:1811.00364, both read in part. G. F. R. Ellis, "Cosmology and Local Physics" (2001), arXiv:gr-qc/0102017, read in part.

| File | Holds |
|---|---|
| `News.lean` | Sections 1 to 3 |
| `N1_undo.obl` | The turn of the register is its own undoing |
| `order.lean` | The program for the three orders |
| `travel.lean` | The program for the speed |
| `gen.sh` | Writes N1 |
