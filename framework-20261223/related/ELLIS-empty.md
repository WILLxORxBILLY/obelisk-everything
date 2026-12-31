**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`d874f5a6…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_empty_6.pl`) were run here on `c082dd98…`; the result matches. First version `70c9150f…`, corrected by `fix_empty.pl`; the result matches. It was written at Billy's "Force the empty cell". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisEmpty.lean` (the report's `Empty.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `rest_balance`, `speeds_up` and `from_the_start` take the law for fine cells, as the report says. Updated Dec 31: the file is now `b5c6807c…`, made here from `67dfdb67…` by `checks/ellis/computed/fix_empty_lean.pl` (read first); it matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only); `speeds_up` needs the law near one time and `from_the_start` on a stretch of time (the earlier form asked it at all times, which a space with a first time does not meet).
- `.obl`: `checks/ellis/obl/fortyeighth/` holds `E1_cut_cell.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 8 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/hold.lean` (read first) was run here with 200 ticks per unit: growth turns from slowing to speeding at 1.145; with only content-keeping changes the number that comes out stays at 0.5016, 1.0016, 2.0015 (the report's 800-tick values are 0.5001, 1.0001, 2.0001; the difference fits the stated quarter per halving).
- Notes from the framework session: the cosmological term in this form is known (Liu and Williams 2016, as the report says); "only content-keeping changes are compared" is a demand with no ground in the register found, as the report says. Whether any of it enters the chain is Billy's decision.

# Does an empty cell hold something?

Agent-written, Dec 30, 2026. Forty-eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 4 and 9.

The question left by `EXPAND.md`: there, growing space could only slow down, and nature's speeds up. The reason was a demand of my own in `RATIO.md`, that flat space holds nothing. Must that be so?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **It may hold something, and in one way only: by its content.** Not by its places, its edges or its walls. [Lean: `content_adds`, `only_content`]
2. **How much is not forced.** Not even that it is nothing. My demand in `RATIO.md` had no ground, and it is not needed. I take it back.
3. **What it does is forced.** It pushes space apart, with a strength that never changes while space grows. [Lean: `push`] Then growth can speed up. [Lean: `speeds_up`]
4. **The number can be moved out of the law and into the start.** For that, only such changes may be compared that leave each content as it is. [Lean: `zero_unseen`, `from_the_start`; Program] **Ellis argues for just this law** (2011).
5. **It can fail.** If what drives nature's growth turns out to change with time, this formulation is struck. There are hints that it does.

---

## 1. What passes the cut

Put a new place into an empty cell, and link it to the four places. That makes four cells of one. It changes nothing real: each old wall reads as the three new walls that go up from it, and the new place sees none of them. [.obl: E1] So it must cost nothing.

Let an empty cell hold so much for each place, for each length, for each wall by its size, and for its content.

- The four new contents add up to the old one, wherever the new place is. [Lean: `content_adds`]
- The cut makes a new place, new lengths and new walls. These cost something, unless each of the three numbers is nothing. [Lean: `only_content`, for cells of every size]

A review found a family that this leaves out: a store of length × any reading of the gap that is nothing without a gap, such as length × gap × gap. It passes the cut too, since the new edges have no gap. But where there is no gap it holds nothing, so it is no store of an empty flat cell. The first of the family, length × gap, is the rule we have. What strikes the others is not the cut: they read more than two steps (`STRETCH.md`).

**So one number is left: how much is held for each unit of content.** The cut also strikes a store that goes with length alone. That is what I needed the demand for in `RATIO.md`. So "length × gap" stays, and the demand goes.

This is known: it is the term that Einstein added to his law in 1917. Liu and Williams (2016) add it to Regge's rule in this form.

## 2. What it does

- **It pushes.** When space grows, there is more content, and so more is held. A store that goes with content pushes with exactly minus its density. One for each wall would push with 2/3 of that, one for each edge with 1/3, one for each place not at all. [Lean: `push`]
- **Space can rest, at one balance:** the matter must be just twice what the empty cells hold. [Lean: `rest_balance`] So `no_rest_at_all` in `EXPAND.md` holds only if empty cells hold nothing. But that rest does not last: a little larger, and space runs outward; a little smaller, and it falls. [Lean: `rest_falls`]
- **Growth can speed up:** just when there is less matter than twice what the empty cells hold. [Lean: `speeds_up`]

Tick by tick, with 600 cells, growth slows down first and then speeds up. The turn is at the size 1.145, where the smooth law has it as well. The speeds are about 5 percent below the smooth law, since 600 cells are coarse. [Program]

## 3. Into the start

The register sees differences, and not amounts. So ask: if only such changes are compared that leave the content of each block as it is, what is left of the number?

- **Nothing. It drops out of every comparison.** [Lean: `zero_unseen`]
- The rule that is left has no such number in it. But its solutions have one: it is fixed by how fast space grows at the start, and then it never changes. [Lean: `from_the_start`]

The program ran the 600 cells by that rule. Only the first step was given. The number that came out at later sizes: [Program, 800 ticks for each unit of length]

| Given by the start | At size 0.5 | At size 1 | At size 2.5 |
|---|---|---|---|
| 0 | 0.0001 | falls back at 0.98 | – |
| 0.5 | 0.5001 | 0.5001 | 0.5001 |
| 1 | 1.0001 | 1.0001 | 1.0001 |
| 2 | 2.0001 | 2.0001 | 2.0001 |

(With ticks half as long, the small error drops to about a quarter.)

## 4. What is forced, and what is not

| Way | What must be supplied |
|---|---|
| Empty cells hold nothing | the number 0, by hand. Nothing forces it |
| The number is in the law | one number |
| Only changes that keep each content are compared | that demand. The number is then in the start |

By the grounding rule each of the three is an added assumption. None is cheaper than the others: each supplies one thing. **I found no ground in the register for the third demand.** One reading would give it: if the content of a cell is a count of its acts, then two ways to see the same acts have the same content. But in this formulation it is no count: the places stay, and the cells between them grow. [Mine]

Growing space alone cannot tell the last two ways apart. Ellis and his co-writers say the same of the two laws.

## 5. Beside Ellis

G. F. R. Ellis, H. van Elst, J. Murugan and J.-P. Uzan, "On the trace-free Einstein equations as a viable alternative to general relativity" (2011).

- **It is the third way of the table.** They keep the part of Einstein's law in which this number does not occur. It comes back as "an arbitrary integration constant". Their equation (22), for matter without pressure and closed space, is the rule in `from_the_start`.
- Their reason: by quantum theory empty space should hold far too much, by "between 60 to 120 orders of magnitude". In this law that has no effect on how space grows.
- They say what it does not do: it "does not solve the fundamental issue of why the cosmological constant has the value that is observed". And the constant "should be determined from initial conditions for our universe". **That is what came out here: the number is in the start.**
- They add that matter keeps its amount as "a separate assumption". Here too: the matter at a place is kept by hand.

## 6. Beside nature

- **Growth speeds up.** By the Planck numbers (2018) matter is 0.315 and empty space holds 0.685. So matter is less than twice that, and growth speeds up now. It began when distances were about 0.61 of today's. [By hand, from `speeds_up`] **What failed in `EXPAND.md` can now be met, but the number is put in.**
- **The test.** Here the push is exactly minus the density, at all times. The DESI collaboration (2025) finds that a push which changes with time fits better, by 2.8 to 4.2 standard deviations, depending on which supernovae are used. A review (X. Zhang 2026) says that neither a detection nor a failure of the constant "can yet be claimed". If the change holds up, this formulation is struck, and Ellis's law with it, unless something else is added.

## 7. What it costs now

| | |
|---|---|
| The list of `TICK.md`, and the start of `EXPAND.md` | as before |
| That flat space holds nothing | **dropped** |
| How much an empty cell holds | one number: in the law, or in the start |
| That it goes with the content | **follows** from the silent cut |
| That it pushes, with a strength that never changes | **follows** |

## 8. What is not shown

- The size of the number, or its sign.
- News in a space where empty cells hold something. `STRETCH.md` and `TICK.md` have it for flat space at rest. For a small number, and distances small beside the size of space, that should do. [Mine]
- Cells of unlike shape that grow.

## 9. The next reduction

One reading would put the number into the start with a ground, and might even give its size. In causal set theory the content of a region is a count of its elements. A count is only sharp to its square root. M. Ahmed, S. Dodelson, P. B. Greene and R. Sorkin (2002) get from this a number that goes up and down about zero, by one over the square root of the content. That is the right order of size for nature. (They must assume that the middle value is zero.) **But this pulls the other way from section 3.** There the number never changes. By a count it goes up and down with time, since the content is kept only up to its square root. So a count would not simply give a ground for "keep each content". And if the push in nature does change (section 6), that speaks for the count, and against the constant.

In `CLOCK.md` time already is a count of acts. **So the question to force is: is the content of a cell a count of its acts?** (`CONTENT.md`: no. The law cannot read a count, a cut parts the two, and so does growth. The number stays free. `LOSS.md`: it has a floor if space is closed and the formulation is to hold for the whole run. The decisions alone do not ask that. `VOID.md`: if empty cells are not still, this law hides their weight only if new places are made while space grows.)

## 10. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Empty.lean`: 8 theorems. No gaps in the proofs, only standard axioms. (Corrected Dec 31: `speeds_up` and `from_the_start` first asked the law at all times, which a space with a first time does not meet. Now a stretch of time is enough.) `rest_balance`, `speeds_up` and `from_the_start` take the law of `EXPAND.md` for fine cells, with the new term.
- One `.obl` file, 8 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `hold.lean`: 100, 200, 400 and 800 ticks for each unit of length. Matter sits in the middle of the cells.
- Papers, read in part: Ellis, van Elst, Murugan and Uzan (2011), arXiv:1008.1196. DESI Collaboration, "DESI DR2 Results II" (2025), arXiv:2503.14738. X. Zhang (2026), arXiv:2612.04947. Ahmed, Dodelson, Greene and Sorkin, "Everpresent Λ" (2002), arXiv:astro-ph/0209274. Planck Collaboration (2018), arXiv:1807.06209. Liu and Williams (2016), arXiv:1502.03000.

| File | Holds |
|---|---|
| `Empty.lean` | Sections 1 to 3 |
| `E1_cut_cell.obl` | The new place in an empty cell |
| `hold.lean` | The program for sections 2 and 3 |
| `gen.sh` | Writes E1 |
