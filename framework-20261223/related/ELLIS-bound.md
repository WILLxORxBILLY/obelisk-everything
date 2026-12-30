**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`e3e9adbf…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_bound_3.pl`) were run here on `bcd0afdc…`; the result matches. First version `6ea0d95d…`, corrected by `fix_bound.pl` and `fix_bound_2.pl`. It was written at Billy's "Force the binding". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisBound.lean` (the report's `Bound.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fiftysecond/` holds `Q1_taking_turns.obl` and its generator `gen_q1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/pair.lean` (read first) was run here with half side 20 (41 places a side): it gives the report's table (less by 0.082586, 0.039417, 0.016837, 0.009945, 0.006613, equal to F of the one at the other), and each line alone holds 0.875, less than 1 by half its own F.
- Notes from the framework session: `holds` at rest is the Newtonian form, mass less half the sum of m times the pull, and `together` is the mutual pull of two bodies; both are known in that form. The 0.125 a lone line loses is half the net's own value at a point; on the endless cubic net that value is Watson's integral over 6, about 0.2527, so the half is about 0.126. The weak point of section 6 is sharper than the report says: if the pull goes with the count of lines and not with what a body holds, a neutron star, which holds about a tenth less, would fall differently by about that much, against the measured 2 parts in a million (Voisin and others 2020). The corrected report says it fairly: the sum is good to the first power of F, where the fall is alike, and the difference is of the next power, where the sum says nothing; so the test is open, and if the pull stayed with the count while inertia went with what the body holds, the formulation would be struck by more than four powers of ten.

# Does a bound body weigh less than its parts?

Agent-written, Dec 30, 2026. Fifty-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: answer 6, and sections 2 and 6.

The question left by `HEAVY.md`: all things weigh the same, so a body weighs the count of its lines. But in nature a bound body weighs less than its parts. Can that come out? My guess was that bound parts must take turns, and so act less often.

**This is about the added formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Taking turns does not do it.** My guess is struck. No act changes what a thing weighs, and so no order of acts does. [Lean: `any_order`]
2. **But a bound body does weigh less, for what the pull binds.** Near other lines a line is shorter. So its thing acts less often, and counts for less. [Lean: `less`, `together`; Program] This was there since run 46. I had not put it together.
3. **By how much:** by the pull of the one at the place of the other, times both counts. Far apart that falls with one over the distance. That is nature's rule.
4. **`HEAVY.md` was too harsh.** It said that a count of lines cannot give this. It can, in two ways: lines can be shorter, and lines can leave.
5. **What binds the core of an atom is not there.** The pull is more than 10³⁶ times too weak for that. The formulation has no other force.
6. **There is a test that can strike this,** and I have not shown that it is passed: a body that its own pull binds must fall like all others (section 6).

---

## 1. Taking turns

Two things that are other cannot turn others at one beat, unless somebody says which is first. For the order matters. If they are silent to each other, it does not. [.obl: Q1] So in a body whose parts are other to each other, the parts would have to take turns.

But each act leaves what each thing weighs as it was. That was the ground of `HEAVY.md`. So after any acts, in any order, each part weighs what it did. [Lean: `any_order`] And how often a thing acts is not free: by line 4 of the price it acts as often as its line is long, and not as often as it gets a turn.

## 2. Shorter lines

A thing at a place acts as often as the tick there is long. Near other lines the tick is shorter, by the part F (`FALL.md`, `TICK.md`). So a line that counts 1 when it is alone counts 1 − F there.

The lengths hold something as well: half of what the lines have lost. (That is the store of `RATIO.md`, with lengths that follow.) At rest the whole is, by a clock far away:

**the count of lines, less half the sum of F over all lines.** [Lean: `less`; that it is the rest: `is_rest`]

And two bodies together hold less than the two by themselves. The difference is F of the one, summed over the lines of the other. [Lean: `together`, for every net] Here the half is gone: each loses by the other, and the lengths hold half of that back. This is known: it is the store of the pull as Newton has it.

The test: two lines, d links apart, on a net of 41 × 41 × 41 places. [Program]

| Links apart | Both hold less by | F of the one at the other | 1 / (4πd), less what the edge takes |
|---|---|---|---|
| 1 | 0.0826 | 0.0826 | 0.076 |
| 2 | 0.0394 | 0.0394 | 0.037 |
| 4 | 0.0168 | 0.0168 | 0.017 |
| 6 | 0.0099 | 0.0099 | 0.010 |
| 8 | 0.0066 | 0.0066 | 0.007 |

(The edge of the net, where F is held at nothing, takes 0.0033 off. In a cube of 25 it takes 0.005. A line by itself also counts less than 1, by half of its own F: 0.125 here. On a net with no end it is half of 0.2527, a number known from G. N. Watson. I count that into the unit.)

**So the nearer, the lighter.** To take them apart again, one must put in just what is missing.

## 3. What is missing has left

All together keeps its amount (`PRICE.md`). So if the parts become a body that weighs less, something went away and carries the rest. [Lean: `has_left`] That holds whatever binds the body.

So `HEAVY.md` was wrong to say that helium "does not fit". It weighs 0.75 percent less than its parts. What is missing left as light and motion. A count of lines allows that: lines may leave, and lines may be shorter. **What is not there is the force that does it.**

## 4. Beside nature

- **Bound by the pull:** fits, in form. In nature too a body weighs less by the store of its own pull. For the earth that is about 5 parts in 10 billion, for a neutron star about a tenth. [From general knowledge]
- **Such a body falls like all others.** Laser light to the moon shows that for the earth, to about one part in 10,000 of its own binding. A pulsar with two companions shows it for a neutron star: the fall is alike to about 2 parts in a million (G. Voisin and others, 2020). **Here I have not shown it,** see section 6.
- **What is missing has left:** fits. It was measured for the cores of silicon and sulfur, to about 4 parts in 10 million (S. Rainville and others, 2005).
- **The core of an atom:** the pull between two protons at that distance takes less than one part in 10³⁹ from their weight. Nature's 0.75 percent has another cause.

## 5. Beside Ellis

Ellis and others (2011) had to check just this for their law: that a star weighs from outside what its inside says. They find that there is no "problem of the interior and exterior masses not matching". What a star weighs from outside has its own binding in it. Here the like is only half done: what the body holds is less, but that it pulls by just so much less is not shown.

## 6. What is not shown

- **That a bound body pulls, is pulled, and is hard to move, by what it holds.** In `together` the pull goes with the count of lines, and not with what the body holds. This sum is good to the first power of F, and the difference is of the next one. So it does not say what happens there. **But nature does.** If the pull stayed with the count, and how hard the body is to move went with what it holds, then a neutron star would fall differently by about a tenth. Nature allows 2 parts in a million. **So then the formulation would be struck, by more than four powers of ten.** Only the full rule, area × gap, can save it. For smooth space that rule is Einstein's law, and there it comes out right [Standard]. On the net it is open. (`SHELLS.md`: one step beyond weak pulls it is passed on a fine net.)
- Bodies whose parts move. Two that fall toward each other gain by motion what they lose by nearness.
- What binds the core of an atom, or an atom.

## 7. What it costs now

Nothing new. It follows from the price as it stood (`PRICE.md`): one store, and things that go by the lengths.

## 8. The next reduction

The costliest line on the price list is where each thing is, from tick to tick (`HEAVY.md`). But the store of a thing is the length of its line. If a small change of the way costs nothing, that may fix the way. **So the question to force is: does the one store say where a thing goes next?** (`MOVE.md`: yes. Only the start must say where things are, and how fast.) Then only the start would have to say where things are.

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Bound.lean`: 7 theorems, two of them helping ones. No gaps in the proofs, only standard axioms. `less` and `together` hold for every net in which the places are tied both ways alike. `has_left` is one line: what it says lies in what it is given.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `pair.lean`: cubes of 25 and 41 places a side.
- Papers: G. Voisin and others, "An improved test of the strong equivalence principle with the pulsar in a triple star system" (2020), arXiv:2005.01388, read in part: (+0.5 ± 1.8) × 10⁻⁶; it also gives the number for the moon, (−0.2 ± 1.1) × 10⁻⁴. S. Rainville and others, "A direct test of E=mc²", Nature 438, 1096 (2005), by its record, the number from general knowledge. G. F. R. Ellis and others (2011), arXiv:1008.1196, section 5.

| File | Holds |
|---|---|
| `Bound.lean` | Sections 1 to 3 |
| `Q1_taking_turns.obl` | Two that are other cannot act at one beat without an order |
| `pair.lean` | The program for section 2 |
| `gen.sh` | Writes Q1 |
