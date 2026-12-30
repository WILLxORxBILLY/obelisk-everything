**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`c44a0112…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_third_2.pl`) were run here on `154de7e3…`; the result matches. It was written at Billy's "Force the third thing". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisThird.lean` (the report's `Third.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortyfirst/` holds `T1_not_touched.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 8 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/near.lean` (read first) is saved; it was not rerun here.
- Notes from the framework session: the ladder of section 1 is a ranking, as the session says; "near within one link" is the least rung of "near". `open_lines_differ` assumes one rate for all acts of a thing. Whether any of it enters the chain is Billy's decision.

# What must a law read of a third thing?

Agent-written, Dec 30, 2026. Forty-first run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by `FALL.md`: sections 4, 5 and 7.

The question left by `CROWD.md`: in nature every clock slows near a mass, and all alike. In the bare register no clock does, since the law reads the two that are compared and no third. **So this run leaves the bare register.** It asks what somebody must add at least, to get what nature shows. It is about a formulation. Whether to add it is Billy's to say.

A **clock** here is one that keeps to itself: a pair h, y whose last thing fires with y again and again (`CLOCK.md`, `CROWD.md`). The **crowd** is a number of other things round it.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The law must read how many things are near.** Near means: a few links away, by a way from thing to thing. At least two links: what is one link away is just what is other to the clock, and to read that is to compare. That is the least I find that slows all clocks alike. [Mine, from 2 to 4]
2. **It cannot do it by comparing the crowd with the clock.** Whatever a third thing is, there is a clock right beside it that is silent to it. [Lean: `nothing_touches_all`; .obl: T1]
3. **Near works, up to the edge.** What is near one clock is near its neighbours too. [Lean: `near_alike`; Program]
4. **Then only one number is left, and a reach.** If two crowds slow a clock by the product of their factors, then n near things slow it by the n-th power of one number. [Lean: `one_number`]
5. **Open lines can never be slowed alike with the rest.** [Lean: `open_lines_differ`] So "all clocks" must mean: all that keep to themselves. For nature that is a fair reading.

Two premises are in this: that two crowds do not disturb each other (4), and that "all clocks" means all that keep to themselves (5).

**What gravity costs, for clocks: a law that sees a neighbourhood, one number, and how far "near" reaches.** All of it goes against "only those two" (decision 3).

---

## 1. The ladder

Go from the least to more, and stop where it works.

| The law reads of third things | Do clocks slow near a crowd? | All alike? |
|---|---|---|
| Nothing (the bare register) | No | – |
| How many things there are in all | All slow everywhere by one factor. Nobody can see that | – |
| How many are other to the clock's things | Yes | **No** |
| How many acts each thing has ("each thing as likely as any other", `CROWD.md`, section 5) | Yes, those that keep to themselves | **No**, since it reads by comparing too |
| **How many are near** | **Yes** | **Yes, up to the edge** |

That this is the least is a ranking of the readings that I could think of, and not a proof that there is no other. [Mine]

## 2. Why comparing fails

A crowd that works by comparing is at least steady: what touches a clock before a tick touches it after. [Lean: `keeps_its_crowd`] But it does not reach all clocks.

Take a third thing c, and two pairs that are silent to each other, x with y and p with q. Let c be other to x and to p. Then c touches the clock x, y. Now make v = [[c, x], p]. It is other to y, so v with y is a clock as well. And c is silent to v, to y, and to all that they make. **Two clocks with the same partner y, and c touches the one and not the other. The second was even made from c.** [.obl: T1]

This holds for every c, as long as there are two pairs. [Lean: `nothing_touches_all`] So nothing in the register is felt by everything. In nature gravity is.

## 3. Why near works

Near does not ask how c compares with the clock. It asks whether there is a way of a few links from c to it, over other things. So it reads comparisons among third things.

If two clocks are d links apart, then whatever is within L links of the one is within L + d of the other. [Lean: `near_alike`] So they see the same crowd, but for the edge.

The test: a closed net of two directions, 17 around, and a crowd of 60 more items, linked at random with one corner of it. For each clock in that corner, how much does it feel? [Program]

| Reading | Felt by a clock in the crowd, on the mean | Spread between clocks there | |
|---|---|---|---|
| By comparing: crowd items that touch it | 9.1 | 2.8 | 31 percent; from 0 to 23 |
| Near, within 2 links: items more than far away | 31 | 5.7 | 18 percent |
| Near, within 3 links: items more than far away | 62 | 6.4 | 10 percent |
| Near, within 5 links | 81 | 6.3 | 8 percent |
| Near, within 7 links | 91 | 8.6 | 9 percent |

Within 1 link the count is the same as in the first row, 9.0 with a spread of 2.8: that is comparing again. What spread is left comes from the edge: the clocks in the corner stand up to some steps apart, and the crowd is not the same in each step. Nature has that as well: clocks at different heights differ.

## 4. One number

How strongly do n near things slow a clock? Let the factor be f(n). Suppose that two crowds do not disturb each other: together they slow a clock by the product of their factors. Then f(n) is the n-th power of f(1). [Lean: `one_number`] So the law has one free number, and it must be below 1, or clocks would go faster.

In nature the pulls of several masses add up, and the factor for clocks in a weak field is one plus that sum. A power is the same thing seen in steps: its logarithm adds up. [Mine; the likeness is one of form]

What is not fixed is the reach. Here "near" stops at L links. In nature it does not stop but falls off with the distance. A law may weigh a near thing by its distance. Then a whole row of numbers is free, one for each distance. (`FALL.md`: none of them is free, if each place reads only its neighbours.)

## 5. What it would do, and what not

- **What can be made stays the same.** Each ready act keeps a chance, only a smaller one. A law that only delays makes the same things in the end (step 93). [Mine]
- **Light from a crowded place would arrive stretched** at an empty one, as near a mass in nature. The sender's clock runs slow (`CLOCK.md`, `only_if_slow`). [Mine]
- **Light from far away would not.** ~~Things are kept, so there are more near things everywhere as time goes on. So all clocks would get slower and slower, and old signals would arrive squeezed.~~ (`FALL.md`: what grows evenly everywhere does not count. So the law does nothing to the light of far sources.) Line 5 of the short list stays open. [Mine]
- **It might cure the clocks that run out** (`CROWD.md`, section 3), since crowded places would no longer take nearly all the turns. I have not worked that out.

## 6. Beside Ellis

For him matter sets the pace of all clocks through the metric, and the metric is there at each place, whether a clock is there or not. "How many things are near" is of that sort: it belongs to the place, and not to the clock. **So the least addition I find has the shape of what he starts from.** It is not derived, and one number and a fall-off are put in by hand, as Newton's constant is. [Mine]

## 7. The next reduction

The reach is the loose end. In the net every distance halves in each round (`LEAST.md`), so a law with a fixed reach would not look the same one round later. Nature's fall-off has no scale in it. **So the question was: how must the pull of a near thing fall off with distance?** `FALL.md`: in three dimensions as in nature, if each place reads only its neighbours.

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Third.lean`: 5 main theorems and their helping ones. No gaps, only standard axioms.
- `nothing_touches_all` is about meanings, in any frame with two pairs that are silent to each other. That such a clock can also be made from the start is shown for one case, by T1.
- One `.obl` file, 8 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program: 500 random crowds for 3 and for 5 links, and 300 for 7. For 1 and 2 links, 40. "Far away" is the opposite corner. There each clock has the same number of near items: 32, 72 and 128. The table shows what a clock in the crowd has more than that.
- That the pulls of masses add up, and that Newton's constant is measured, is common knowledge. I looked up no source for it.

| File | Holds |
|---|---|
| `Third.lean` | Sections 2 to 4 |
| `T1_not_touched.obl` | Two clocks with one partner, and c touches only one |
| `near.lean` | The test of section 3 |
| `gen.sh` | Writes T1 |
