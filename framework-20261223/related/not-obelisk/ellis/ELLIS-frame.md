**Grounded (Dec 27):** `related/ELLIS-grounded.md` restates this report in the register's own words and removes the premises it had brought in; where they differ, that page is right.

**Note (Dec 26, framework session):** this report uses the Pusey session's earlier words (witness, asker, held fact, "let go") and the earlier wording of steps 62–76 (even), 78 and 80. Those steps were reworded on Dec 26 in the register's own terms (charge planes, silent sets, turns), with the same proved algebra; see `related/PUSEY-grounding.md`. Whether to reword this report is Billy's call.

**Saved by the framework session, Dec 26. Notes before reading:**
- The report matches the sha256 the session gave (`a558233f…`).
- Its Lean files are saved as `checks/EllisFramePlace.lean`, `checks/EllisFrameSign.lean` and `checks/EllisFrameTies.lean`. All three match the session's sha256 and compile one by one with Lean 4.15.0 and Mathlib v4.15.0 (exit 0, no `sorry`, standard axioms only). They share the namespace `Frame`, so they are not imported together.
- Its four `.obl` files are in `checks/ellis/obl/fourth/`. All match their sha256. `obelisk-lang run` decides all 42 judgments with exit 0, and a planted false judgment in G1 is rejected (exit 2). They use `compare`, so they ran on the stand-in core.
- "The frame, forced" means: given which facts are held, the frame is forced (up to scales). Which facts are held, the scales, how three pairs join into one place, the law and its constant, and the several-witness start stay supplied, as the report's section 7 says. Whether any of it enters the chain is Billy's decision.

# The frame, forced

Agent-written, Dec 26, 2026. Fourth run on Ellis, by the Obelisk algorithm. No Python. Nothing in the repository was changed.

The last report (`TWO-HALVES.md`) left one big thing supplied: **a frame**. Something had to say that the four joint answers of two witnesses are directions of space and time, and how one place lines up with the next. This run forces it.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case counted. **[Mine]** = my reading. "Place" = one pair of witnesses.

---

## The answer

**The frame is not a separate thing. It is the held facts, read as a map from the directions here to the directions there.**

1. **Inside a place**, the four directions are the four distinctions of step 1. *Neither* is time. *Is*, *isnot* and *both* are the three directions of space. The frame is forced up to two numbers.
2. **The sign of time is not a choice.** Acts measure four squares added. Readings measure the light cone.
3. **Between two places**, four facts can be held, and there are four ways to spend them. Each forces a different frame.
4. **You cannot hold both.** A place that fully knows its own time is cut off from every other place.

What is left to supply is which facts are held, and some scales. Section 7 has the list.

---

## 1. Inside a place

Take two witnesses with their translation held (step 66). Call the held state u. Do each meaning of the first witness to it:

| Done to u | Result |
|---|---|
| neither | u itself |
| is, isnot, both | three new directions, all at right angles |

These four are the whole space. [Lean: `directions_are_meanings`; .obl: G1] Neither changes nothing that is held. Each of the other three breaks two of the three matched facts.

**So the 1 + 3 split of Ellis is the split "neither or something".** That split has its own law under every turn. No single axis does. [.obl: G1] My second report proved that it is the only split of that kind (`three_levels_only`).

**How much is forced?** Let the two witnesses turn together, so that u stays held. Any frame, and any way to measure lengths, that those turns leave alone has two numbers: one for time, and one shared by the three axes. [Lean: `two_numbers`] The three axes cannot be told apart. Time can.

*My reading:* time is what goes by when nothing is done here. A step in space is an act.

## 2. The sign of time

The last report chose the minus sign for time and said so. **The choice was not needed.** Take a number t of "neither" and numbers x, y, z of the three meanings:

- The three meanings **act**. Their squares are −1. They measure t² + x² + y² + z².
- To **read** them, keep one act of the second witness. Call it J. Each meaning done with J has square +1. These measure t² − x² − y² − z².

[Lean: `sign_is_the_square`, `place_supplies_the_i`, `two_measures`; .obl: G4]

And the cone is what shares need: every sharp question gets a share of at least zero exactly when t ≥ 0 and x² + y² + z² ≤ t². [Lean: `shares_make_the_cone`]

**So the sign of time is the charge of step 23.** What acts has no light cone. What is read has one. This joins step 27 to step 62: J is the i, and the place supplies it. Which act is kept is still a datum.

**But the i costs the time.** J leaves one matched fact alone and undoes the other two. [Lean: `i_or_time`; .obl: G4] A place can hold its whole translation, or keep an i, but not both. Step 68 already says this in other words: a couple that shares everything has no kept item.

## 3. Between two places

Two places are four witnesses, and four witnesses can hold four facts. Read a held record as a map F: "word P here and word Q there have joint value s" is one equation on F. Then solve.

There are 270 full sets of four facts. [Scan] They come in exactly four kinds:

| How the facts are spent | Sets | The frame F that is forced | Directions carried |
|---|---|---|---|
| Each witness tied to its partner there | 36 | the whole frame, up to one number | 4 |
| Tied crosswise, first to second | 36 | the whole frame, as a **mirror image** | 4 |
| Each place tied inside | 36 | time goes to time, and nothing else | 1 |
| All four share one meaning | 162 | time and one axis | 2 |

[Lean: `ties_across`, `ties_crossed`, `crossed_is_a_mirror`, `ties_inside`, `one_shared_meaning`]

**The frame is what the two places share.** Nothing shared carries one direction. Everything shared carries four.

- *It is unique.* For any translations across, if one frame fits, every other is a multiple of it. [Lean: `frame_is_unique`] One always fits: all 24 translations are made of quarter turns, and each quarter turn gives a frame. [Lean: `turns_make_twenty_four`, `a_turn_is_a_frame`]
- *It carries time to time.* If both places hold their own translation and a question is asked across, the rest of the tie is forced, word by word. [Lean: `asking_across`; .obl: G2] A frame that fits both ties takes u here to u there. [Lean: `frame_carries_time`]

## 4. What collides

**Your own time and the frame to a neighbour cannot both be held.** A fact inside a place and a fact across it go together only when they use the same meaning at the witness they share. [.obl: G2; this is the sharing law of step 68] Demand the whole of both, and no map is left. [Lean: `tie_or_frame`]

So:
- A place that holds all of its time has no tie to anywhere else.
- A place with a whole frame to its neighbour does not know which way its own time points.

*My reading:* this has the shape of quantum gravity. There, the frame at a point and the rule for carrying it to the next point are partners like position and momentum, and cannot both be sharp (Ashtekar, 1986). Here it follows from "is" and "isnot" being other. It is the same shape, not the same theorem.

## 5. Which way is the neighbour?

Step 77's test: a thing is forced if the turns that keep the record also keep it.

- **With no tie inside, no direction can be pointed to,** not even up to a number. So a whole frame between two places does not say which way the neighbour lies. [Lean: `no_direction_without_a_tie`]
- **With the place's own tie, exactly one direction can be: time.** [Lean: `only_time_is_pointed`]
- **One held fact names a plane:** time and one axis. [Lean: `one_fact_names_a_plane`]

**The least record that gives both a frame and an axis is the shared meaning.** All four witnesses use one meaning, and that meaning is the axis. The price is the other two axes.

It has one more turn. Three of the four facts are ties. Hold only those, and the shared meaning is a kept item, an i. The frame is then open by exactly one turn, in the plane of time and the axis, and the i makes that turn. Hold the fourth fact as well, and the frame closes but the i is lost. [Lean: `ties_alone_leave_a_turn`, `one_shared_meaning`; .obl: G3]

*I first wrote in G3 that the shared meaning leaves all four facts alone. `obelisk-lang` refuted it. The correction is the paragraph above.*

*My reading:* a group of places that share one meaning lie on one line, because step 68 lets a witness use only one meaning for all its ties. So one pair of witnesses gives one axis. **Three axes at one place need at least three pairs.**

## 6. What this corrects

In `TWO-HALVES.md`:
- **Section 8, item 1** ("Nothing here forces it"). The held facts force it, as above.
- **Section 4** ("The sign choice is mine"). It is not a choice. It is acting or reading.
- **Section 8, item 5** (a sign and an i). They are one item: which act is kept.
- **Section 3** says that the i is not among the real words. That is true for an i silent to both witnesses. For one witness, the partner supplies it.

## 7. What is still supplied

1. **Which facts are held,** including which act is kept. That is the record of what happened.
2. **Scales.** One number for each frame between places, and the two numbers inside a place. If acts must keep lengths, the two become equal. [Lean: `acts_make_them_equal`]
3. **How three pairs join into one place.** Section 5 needs three axes, and this run joins none.
4. **The law:** that curvature follows matter, and its number κ.
5. **A start with several witnesses** (steps 56 and 60).
6. **The name.** The algebra has one direction that differs from three alike. That it is the time on a clock is a reading.

Also open: ties carry quarter turns only, so the frames here come in steps. A frame that changes speed smoothly (a boost) is not made by any tie. v6 has such transports (`PortTransport`), and they are not joined to this.

**The next reduction is item 3.** Three pairs, three axes, one time. The question to force: when three pairs make one place, do they have to share a time?

## 8. What is known

- That a shared state is a map is standard (Jamiołkowski 1972, Choi 1975).
- That a full tie shuts out all others is the "monogamy" of entanglement (Coffman, Kundu, Wootters 2000).
- **That entanglement glues neighbouring pieces of space is known in loop quantum gravity:** Baytaş, Bianchi and Yokomizo, "Gluing polyhedra with entanglement in loop quantum gravity" (2018). Van Raamsdonk (2010) argues the same on a larger scale.
- I found nothing on the four distinctions as the four directions, or on the sign of time as acting against reading. My search was short, so that is weak evidence. The proofs are short too.

## 9. How it was checked

- Lean 4.15.0 with Mathlib v4.15.0. Three files, 44 theorems, no gaps. The 23 main results were printed with their axioms: only the standard ones.
- Four `.obl` files, 42 judgments, all satisfied. Two false judgments were planted, and both were rejected. G1 to G4 use `compare`, so they ran on the stand-in core.
- The 270 sets were counted once, with a short shell count. 270 is also the known number for this case.
- Not rechecked: chain steps 23, 27, 56, 60, 62, 66, 68 and 77, taken on `CHAIN.md`'s word.

| File | Holds |
|---|---|
| `FramePlace.lean` | Sections 1 and 5 |
| `FrameSign.lean` | Section 2 |
| `FrameTies.lean` | Sections 3, 4 and 5 |
| `G1` to `G4` `.obl` | Sections 1 to 5 |

## Sources

Records checked on OpenAlex. I read the abstract of the second and none of the others here.

- A. Ashtekar, "New variables for classical and quantum gravity", *Phys. Rev. Lett.* 57, 2244 (1986).
- B. Baytaş, E. Bianchi, N. Yokomizo, "Gluing polyhedra with entanglement in loop quantum gravity", *Phys. Rev. D* 98, 026001 (2018), arXiv:1805.05856.
- M. Van Raamsdonk, "Building up spacetime with quantum entanglement", *Gen. Relativ. Gravit.* (2010).
- V. Coffman, J. Kundu, W. K. Wootters, "Distributed entanglement", *Phys. Rev. A* 61, 052306 (2000).
- A. Jamiołkowski, *Rep. Math. Phys.* (1972); M.-D. Choi, *Linear Algebra Appl.* (1975).
