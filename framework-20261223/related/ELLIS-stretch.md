**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`be99b012…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_stretch_2.pl`) were run here on `977b9eb1…`; the result matches. It was written at Billy's "Force the shape". It is about a formulation, against decision 3, and for weak pulls only, as it says at its head.
- Lean: `checks/EllisStretch.lean` (the report's `Stretch.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortyfourth/` holds `S1_three_pairs.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 15 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/signs.lean` (read first) was run here: 0, 2, 5 and 9 shapes for 2 to 5 directions, as reported. That is (k + 1)(k − 2)/2, the known count of the polarisations of a graviton with k directions of space.
- Notes from the framework session: "to move the places changes nothing real" is the session's demand [its Mine]; that the size is held by the pace of clocks is the session's reading; γ stays free. Whether any of it enters the chain is Billy's decision.

# What must be carried, so that the news stretches one way and squeezes the other?

Agent-written, Dec 30, 2026. Forty-fourth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review and by `RATIO.md`: sections 2, 3, 5, 6 and 8.

The question left by `NEWS.md`: one number F at each place gives news with the right speed and the wrong kind. It only swells and shrinks. Nature's news stretches one way and squeezes the other. What must be carried to get that?

**This is still about a formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to add it is Billy's to say. And it holds for weak pulls only: small changes, that add up.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A length for each edge of the cell: six numbers.** The cell of four places has six edges. Six numbers on them say all that can be said about lengths there, and none is too many. [Lean: `six_edges`]
2. **Then two shapes are left that can travel, and they are nature's two.** In the cell: one pair of opposite edges gets longer, another pair shorter, and the third stays. Or in one pair, one edge gets longer and the other shorter. [Lean: `first_shape`, `second_shape`, `stretch_squeeze`]
3. **F comes back, but it does not travel.** A number at each place can read only one thing from the lengths: the sum of the three loops there. [Lean: `one_reading`, `three_loops`] It holds the size in place. At rest it obeys the rule of `FALL.md` again. [Lean: `at_rest`]
4. **Matter must slow clocks, and not speed them up.** That was put in before. Now it follows, if news carries something and not less than nothing. [Lean: `one_sign`]
5. **Three directions are the least that have such news.** In two there is none. [Program]

---

## 1. The ladder

| What a place carries | What its news does to a ring | |
|---|---|---|
| One number | swells it. All six edges change alike | [Lean: `one_number_swells`] |
| An arrow | nothing to lengths. A half turn about the way of the wave turns the arrow round, and leaves every line across as it was. So its effect would be its own opposite | [Lean: `arrow_no`] |
| **A length for each edge** | **can stretch one way and squeeze the other** | [Lean: `stretch_squeeze`] |

Nature shuts out the first two as well: by about 10²³ and 10²¹ to 1 (`NEWS.md`, the same paper).

**The six edges.** In the register's own cell (`FOUR.md`) they come in three pairs: two opposite edges meet all four places once, and two edges that touch do not. [.obl: S1]

## 2. What is asked, and what is left

- **To move the places changes nothing real.** If every place is shifted a little, all lengths between them change. But that is only another choice of places. This is like "only ratios are seen" in `FALL.md`. The ground: places are supplied, and are not in the register. So nothing that the register can read may depend on which places were taken. [Mine]
- **No direction is favoured.** For long waves in the plain net that is a fair demand, as `NEWS.md` found. [Mine]
- **Only neighbours are read:** at most two steps in the store.

The most general store of a wave has then six free numbers. **All but one are fixed.** [Lean: `one_rule`] What is left is one strength. A reach is ruled out again. This is known: it is the store that M. Fierz and W. Pauli found in 1939. Here it comes from the cell.

So of the six numbers of a wave:

| Numbers | | |
|---|---|---|
| 3 | are mere shifts of the places, and unseen: all that lies along the way of the wave | [Lean: `across`, and on the net: `unseen_on_the_net`] |
| 2 | are shapes across the wave. Their store is above nothing | [Lean: `parts`] |
| 1 | is the size across the wave. **Its store is below nothing** | [Lean: `parts`] |

The program finds the same by another way, for waves taken by chance [Program]:

| Directions | Numbers | Unseen | Shapes | Size below nothing |
|---|---|---|---|---|
| 2 | 3 | all | **0** | 0 |
| 3 | 6 | 3 | **2** | 1 |
| 4 | 10 | 4 | 5 | 1 |
| 5 | 15 | 5 | 9 | 1 |

For k directions that is (k + 1)(k − 2)/2 shapes, the known number for waves of this kind. This does not force three directions. But with fewer there would be no such news.

## 3. Why the size cannot travel

If the size could move by itself, its store could sink without end, and shapes could be made from nothing. So something must hold it. [Mine]

Physics knows both halves of this. That the size has a store below nothing was described by G. W. Gibbons, S. W. Hawking and M. J. Perry (1978). And in Einstein's law too it is the pace of clocks that holds the size, by an equation without time.

The least that can hold it is one number at each place, tied to what it can read. There is only one such thing: the sum of the three loops at the place, one for each two directions. [Lean: `one_reading`, `three_loops`] **That number is F, the pace of clocks.** [Mine] Where there is no matter, it holds the size at nothing. Then the shapes stretch one way just as much as they squeeze the other. [Lean: `stretch_squeeze`]

So the mistake of `NEWS.md` was to let F travel. It has no store of its own.

**The speed stays.** The store of each shape is the same as that of the single number in `NEWS.md`: what the differences over the links hold. So each shape has the same act, and the same speed. [Mine, from `parts`]

## 4. At rest

Put matter in. Let it hold a store that goes with its clock: M times (1 − F). [Mine] At rest a small change one way must cost the same as the opposite change. Then [Lean: `at_rest`]:

- F obeys the rule of `FALL.md`. So the pull falls with the square of the distance, as before.
- Lengths across are changed all alike, in step with F.
- There is no shape.

**The sign.** F is above nothing near matter, and so clocks go slow there, just when the shapes carry more than nothing. [Lean: `one_sign`] In `FALL.md` the sign was free.

## 5. Beside nature, and beside Ellis

- **The two shapes** are the ones that the data ask for: "overwhelming evidence in favor of pure tensor polarization modes" (Abbott and others 2019).
- **Lengths change where clocks do.** Nature does that. If clocks go slow by F, lengths stretch by γF, and γ − 1 = (2.1 ± 2.3) × 10⁻⁵ (Cassini, in Will 2014). So nature has γ = 1. **Here γ is free.** It is a second number beside the strength. (`RATIO.md`: it is 1, if the store in the lengths goes at the pace of the clocks.) (In the letters of `Stretch.lean` it is −c/(2a).)
- **Ellis** and van Elst (1998) name what carries tides and waves: the "free gravitational field", with two parts E and H. Each is a table that is alike both ways and has no size (E_ab = E_(ab), E^a_a = 0). That is what a shape is here. And the part of E that comes from matter is held by an equation without time, "a vector analogue of the Newtonian Poisson equation". That is what F does here. **This is a close match in form, given the added rule.** [Mine]
- **The three loops.** The short list calls the law with three loops the weakest of the likenesses. In this formulation it is forced: it is the only thing that the pace of clocks can read.

None of this is new to physics. The store is that of Einstein's law for weak pulls. What is new here is only the road: from the cell, and from what cannot be seen.

## 6. What it costs now

| | |
|---|---|
| Places that stay | supplied (`FALL.md`) |
| A length for each of the six edges | **supplied, new** |
| F at each place | supplied. It now holds the size, and does not travel |
| One strength | supplied (`FALL.md`) |
| γ: how much lengths stretch where clocks go slow | ~~supplied, new~~ It follows (`RATIO.md`) |
| What each new value is made of | supplied (`NEWS.md`) |
| The sign of the pull, the store, the two shapes | follow |

## 7. What is not shown

- What makes such waves. Matter that moves must do it, and that is not worked out.
- That all that can be seen travels at one link in a tick at most. The size is held all at once, over the whole net. In Einstein's law that does no harm, and nothing seen goes faster. ~~Here I have not shown it.~~ (`TICK.md`: nor does it here.)
- An act for all seven numbers together on the net.
- Strong pulls.

## 8. The next reduction

Nature has γ = 1: lengths stretch just as much as clocks go slow. Here both numbers are free. **So the question to force is: why does a pull change lengths and clocks by the same amount?** (`RATIO.md`: since all that is held at a place goes at one pace.)

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Stretch.lean`: 19 theorems, the helping ones included. No gaps, only standard axioms. They are for three directions, except `unseen_on_the_net`, which is for any number. `across`, `parts` and `at_rest` are for a wave along the third direction. No direction is favoured, so that is enough. [Mine]
- `at_rest` is for each wave by itself. Every pattern of matter is a sum of waves. [Standard]
- One `.obl` file, 15 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. It is about the cell only: the language has no lengths.
- The program: 2 to 5 directions, three waves by chance for each.
- Papers, read in part: B. P. Abbott and others (2019), arXiv:1811.00364. C. M. Will, "The Confrontation between General Relativity and Experiment" (2014), arXiv:1403.7377. G. F. R. Ellis and H. van Elst, "Cosmological Models" (1998), arXiv:gr-qc/9812046, sections 2.1.5 and 2.2.3.

| File | Holds |
|---|---|
| `Stretch.lean` | Sections 1 to 4, and two points for `NEWS.md` |
| `S1_three_pairs.obl` | The six edges of the cell come in three opposite pairs |
| `signs.lean` | The count of section 2 |
| `gen.sh` | Writes S1 |
