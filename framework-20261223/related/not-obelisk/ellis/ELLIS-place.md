**Grounded (Dec 27):** `related/ELLIS-grounded.md` restates this report in the register's own words and removes the premises it had brought in; where they differ, that page is right.

**Note (Dec 26, framework session):** this report uses the Pusey session's earlier words (witness, held fact) and refers to the earlier wording of step 68; those steps were reworded on Dec 26 (`related/PUSEY-grounding.md`).

**Saved by the framework session, Dec 26. Notes before reading:**
- The report matches the sha256 the session gave (`dbdbbcdf…`).
- Its Lean files are saved as `checks/EllisJoin.lean` and `checks/EllisCube.lean` (core) and `checks/EllisNet.lean`, `checks/EllisPlaceWays.lean`, `checks/EllisPlaceTime.lean` (Mathlib v4.15.0). All five match the session's sha256 and compile one by one (exit 0, no `sorry`, standard axioms only). PlaceWays and PlaceTime share a namespace and are not imported together.
- Its three `.obl` files are in `checks/ellis/obl/fifth/`. All match their sha256. `obelisk-lang run` decides all 41 judgments with exit 0, and a planted false judgment in H2 is rejected (exit 2). They use `compare`, so they ran on the stand-in core.
- The session's own limits stand: section 5 is the standard toric-code and lattice-gauge picture; "lines are treated alike" is the premise that picks the joint fact; which facts are held, which net, the scales, the law and the several-witness start stay supplied. Whether any of it enters the chain is Billy's decision.

# Three axes, one place

Agent-written, Dec 26, 2026. Fifth run on Ellis, by the Obelisk algorithm. No Python. Nothing in the repository was changed.

The last report (`FRAME.md`) ended with a question: **when three pairs make one place, do they have to share a time?**

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading.

---

## The answer

**Yes. Sharing the time is what joins them.**

1. Ties cannot join three different axes.
2. One further fact can. It asks "time or axis?" of all three pairs at once. It is the only fact that treats the three alike.
3. With that fact held, the three pairs are **one place again**: two witnesses, four directions, one time. Its two witnesses are the two ways round the three axes.
4. **With one such fact, three is the only number of axes that gives back a place.**
5. Put many places together, and every joint fact can be held at once. Loops of steps come out as curvature.
6. **"Curvature follows matter" is not forced by what can be held.** It has to come from what fires.

---

## 1. A pair with an axis is a line

Take a pair of witnesses that holds one fact, both using the meaning a. That fact names a plane: time and the axis a (`FRAME.md`, section 5). Four words are left, up to the fact:

| Word | What it does |
|---|---|
| nothing | |
| J | one **step** along the axis. It acts. |
| X | the question **"time or axis?"** It reads. |
| Y | J with X. It reads. |

[Lean: `pair_with_one_fact_is_a_line`] Step 68 says the same: a couple with one fact is a disclosure.

## 2. The collision

Three pairs, three axes: a, b and c. Try to join them with ties.

**A tie between two pairs leaves both axes alone in one way only: it uses the two axes themselves. Then they are one axis.** [.obl: H1, all nine ties] This is step 68's law: a witness uses one meaning for all its ties.

So ties give one axis, and three axes have no tie. Something else must join them.

## 3. The least repair

List everything three lines could hold. There are 35 facts. [Lean: `thirty_five`]

Now ask that no line be singled out:
- That leaves eight: X or Y on each line. [Lean: `alike_means_all_readings`, `eight_alike`]
- Move the lines round, 1 to 2 to 3 to 1. Two are left: X on all, or Y on all. [Lean: `moved_round`]
- Trade two axes with a quarter turn. The Y fact changes sign. The X fact does not. [Lean: `only_X_is_left_alone`]

**One fact is left: X on all three.** Call it the joint fact. It says how many of the three pairs are off their time, even or odd.

## 4. What it makes

**A place.** Up to the joint fact, 6 words act and 9 can be read. [Lean: `again_a_place`] That is one pair of witnesses.

**Its two witnesses are the two ways round.** Take a step on one line, done with a Y on the next line. Going 1, 2, 3, 1 gives three acts. Going back gives the other three. Inside a set all are other, and across the sets all are silent. [Lean: `two_ways_round`; .obl: H1] They are not just like the old witnesses. They are the same matrices. [Lean: `round_is_L`, `back_is_R`]

So everything in the last two reports holds for the joined place as it stands: the frame, the light cone, and "Einstein is silence".

**Its four directions** are the four that the joint fact picks out of eight: [Lean: `joint_fact_is_the_place`]
- nobody moves: this is its time;
- two of the three move, and one stays. The one that stays names the axis.

**One time.** The place is at its time exactly when every line is at its time. Any two lines settle it, and the third is forced. [Lean: `one_time`, `two_times_force_the_third`; .obl: H1]

**Its cost.** One step along one axis undoes the joint fact. Steps along two axes keep it. [Lean: `one_step_undoes_it`]

**Why three.** Let d lines hold the one joint fact. The acts left over number 1 for two lines, 6 for three, and 28 for four. [Lean: `only_three_gives_a_place`] A place has 6. For more lines the number only grows, because 4^(d−1) words are left, and a place has 16. [Mine] So with this one repair, three is the only number that can be repeated: places joined into a place.

*A limit on that.* Two lines with nothing joined are also a place. [Lean: `two_lines_are_a_place`] Its axes are a, b and "both", and "both" has no line of its own. Three alike axes, each with its own line, need three pairs.

**A place cannot tell from inside that it is one.** Where a line runs on to another place, a word on this end alone can only be a step or a fact. The question X needs every witness on the line. [.obl: H3]

## 5. Many places

Now join places by lines, in any net.

- **All the joint facts can be held together.** [Lean, every net: `places_together`]
- **A path of steps undoes the joint facts at its two ends, and nowhere else.** [Lean: `path_undoes_its_ends`; .obl: H2]
- **So odd places come in twos.** A step can move one or make a pair, but the total never changes. [Lean, every net: `odd_places_come_in_twos`, `a_path_has_even_ends`]
- **A loop leaves every joint fact alone,** and every other loop. [Lean, every net: `loops_leave_places_alone`]
- **A loop with an even number of lines can be read. A loop with an odd number acts, so it can never be held.** [Lean, every net: `loop_charge`; .obl: H2]

On a cube, seven places and five faces are twelve independent facts, and twelve is all that twelve lines can hold. **Places and loops together are everything.** [Lean: `twelve_together`, `twelve_independent`]

*My reading:* the value of a loop is curvature. It says whether you come back as you left. An odd place is where something is.

This meets v6. Its `PortTransport` says that a triangle of cells is always curved, with a trip round it squaring to −1, while a square can be flat. Here a loop of three acts, which means that it squares to −1, and a loop of four can be read. I took v6's side from the file and did not recheck it.

## 6. Does curvature follow matter?

Two directions, and they come out differently.

- **Curvature tells matter how to move: this half is there.** Carry an odd place round a loop, and the steps multiply to the loop itself. So what comes back is the loop's value. [Mine, from the definitions]
- **Matter tells curvature what to be: this half is not forced.** A joint reading and a set of steps are never the same word. [Lean, every net: `places_and_loops_independent`] On the cube, all twelve facts are independent, so any pattern of odd places goes with any pattern of loops.

**So the law of gravity cannot be found in what is held.** If Obelisk has it, it is in what fires. That is a real limit, and it says where to look next.

## 7. What this corrects

In `FRAME.md`, section 5: "Three axes at one place need at least three pairs." That holds for three axes **each with its own line**. Two pairs already give four directions, with "both" as the third axis.

Section 7, item 3 ("How three pairs join into one place") is now settled: by one fact, the shared question of time.

## 8. What is still supplied

1. Which facts are held, and which net the lines make.
2. That lines are treated alike. This is what picks the joint fact out of the 35.
3. Scales.
4. The law, now narrowed: it must come from firing.
5. A start with several witnesses.
6. The names time, space, matter and curvature.

*A quarter turn of the place trades its two witnesses.* [Lean: `quarter_trades_the_ways`] Trading two axes turns one way round into the other. So of the 24 turns, only the 12 that keep the order of the axes keep the two witnesses apart. I have not followed this further.

**The next reduction:** fire on a net. Let the acts be the ones that a net allows, and ask what a firing near an odd place does to the loops round it.

## 9. What is known

- Section 5 is standard. Joint facts at places and loop facts together are **Kitaev's toric code** (2003), and before that lattice gauge theory (Wegner 1971, Kogut 1979). In that language, X at a place is Gauss's law, an odd place is a charge, and a loop is the flux.
- "Why three dimensions" has been tied to the quantum bit before, by another route: Müller and Masanes, arXiv:1206.0630 (2012).
- I did not find sections 3 and 4 in a short search: three axes joined by one shared question of time, giving back two witnesses as the two ways round. That is weak evidence that they are new. The step from three to one is a small calculation, and an expert may know it.

## 10. How it was checked

- Lean 4.15.0. Five files, 34 theorems, no gaps. `Join` and `Cube` are core only. The other three use Mathlib v4.15.0. The 18 main results were printed with their axioms: only the standard ones, and several use none.
- Three `.obl` files, 41 judgments, all satisfied. Two false judgments were planted, and both were rejected. All three files use `compare`, so they ran on the stand-in core.
- Not rechecked: chain step 68 and the v6 file, taken on their word.

| File | Holds |
|---|---|
| `Join.lean` | Sections 1, 3 and 4 |
| `PlaceWays.lean`, `PlaceTime.lean` | Sections 3, 4 and 8, as matrices |
| `Net.lean` | Sections 5 and 6, every net |
| `Cube.lean` | Section 5, the cube |
| `H1`, `H2`, `H3` `.obl` | Sections 2, 4 and 5 |

## Sources

Records checked on OpenAlex or arXiv. Not read here, beyond the start of the last abstract.

- A. Kitaev, "Fault-tolerant quantum computation by anyons", *Annals of Physics* (2003), arXiv:quant-ph/9707021.
- F. Wegner, "Duality in generalized Ising models and phase transitions without local order parameters", *J. Math. Phys.* (1971).
- J. B. Kogut, "An introduction to lattice gauge theory and spin systems", *Rev. Mod. Phys.* 51, 659 (1979).
- M. P. Müller, L. Masanes, "Three-dimensionality of space and the quantum bit: an information-theoretic approach", arXiv:1206.0630 (2012).
