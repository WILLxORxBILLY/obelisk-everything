# The one who read you stays with you

Agent-written, Jan 2, 2027. Ellis session, run 102, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force what stays near".

Run 101: facts make a near. But there meetings were blind, and so the near ones of one moment were not those of the next. Why does the chair stay beside the table?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-33-stay.svg) · [Replay](replay.sh)

---

## The answer

> **Run 103 (`../hold/README.md`) answers the last question.** What holds the world together is that what was written down is not undone. Section 5 here had left out that agreement carries over (run 94). With it a world that forgets still falls into twos, or is stirred. A world that forgets nothing holds, and keeps its near.

**It takes two things: facts, and that only what is joined can meet.** Neither is enough alone.

How many different others hold the space of one cell, in the course of 150 rounds? (36 cells, so 35 at most)

| Who can meet | Only acts | Acts and facts |
|---|---|---|
| Anyone | 35 | 30 |
| Neighbours in a ring | 35 | **7** |
| Neighbours in a flat net | 35 | **15** |
| No net. Who has a tie left by a fact | | **2** |

[Program: `stay.log`, `ties.log`; 0.8 readings for each meeting]

**And no net is needed for it. A reading cuts two of three ties and leaves one: "they agree".** [Lean: `one_tie_survives`; .obl: G30, 1 to 6] If who has a tie can meet again, near ones stay near.

**But then the world falls apart into twos.** Facts keep what is near. They do not hold a world together. That is the new question.

---

## 1. Who can meet?

An act between silent things does nothing. So two cells can only meet through something that has a part in both. Where does that come from?

> **Theorem.** Let all start things lie in two parts that are silent to each other. Then everything that is ever made lies in the one part or in the other. Nothing ever gets a part in both. [Lean: `no_neighbour_from_nowhere`; .obl: G30, 13 to 17]

So nobody becomes a neighbour from nowhere. The blind meetings of run 101 are more than the core allows. They were the hardest case for a near, and not a picture of our world. (That no touch is silence was in run 89.)

## 2. Acts alone lose every near

If two things act on each other, what they make reaches as far as both together. So reach can double in each round. [Lean: `reach_adds`] In a world of 36 cells it was all over after ten rounds: every other cell had held the space of each. It made no difference whether there was a net. [Program]

## 3. Facts keep the far far

Facts keep things small. (Run 101) And small things keep what is far away from you:

> **Theorem.** A chain of n things, each with a cell in common with the next, and none reaching farther than s, goes at most n s far. So to join two cells at distance D it takes at least D/s things. [Lean: `small_things_keep_the_far_far`]

**In a net with facts the near stays near.** In the ring 95 % of all holders are at most three steps away, and in the flat net 98 %. I also let those meet who just hang together, whoever they are. That changes nothing: 5 different ones in the ring, 12 in the flat net. [Program: `stay.log`, "joined"]

## 4. Without a net

Must the net be put in? The Finster session had a lead: let those meet who share, and no net at all. I tried it. One that hangs together with others meets one of these. One that stands alone meets anyone. **It does not keep the near:** 21 of 35. [Program] A reading cuts a cell off from all. Then its next partner is blind again, in 83 % of all meetings.

**So which tie survives a reading?** Let two cells share all three ways, and let x be read, in the one or in the other. The tie x + x' is silent to x and to x'. It stays sure. The two other ties are other to what was read, and they go. [Lean: `one_tie_survives`; .obl: G30, 1 to 6] What stays is "they agree". It has a part in both cells, so along it both can be acted on again. [.obl: G30, 7 and 8] By run 98 this is the very thing that is the time of the record.

**So let a reading be done by somebody, and let its tie stay.** An older tie of a cell survives a new reading with one chance in three: if it is about the same way. Meetings go along ties. Now a cell finds its partner blindly in only 2 to 5 % of all meetings, and in 150 rounds only 2 to 4 different others hold it. [Program: `ties.log`, for 0.3 to 1.5 readings for each meeting]

**The one who read you stays with you.**

## 5. The price: twos

With ties alone each cell soon has one tie, and the world is a heap of pairs. I gave larger bodies a try, with 2, 4, 8 and 16 cells each and as many ties. The larger ones change more slowly. But they too end with one neighbour each, in islands of two or three. [Program: `bodies.log`, 1,000 rounds] Who has more ties to somebody gets still more with the same one.

So ties of facts keep what is near, and do not make a space. In a net the start links do that. They are not cut by any reading, since they are no facts but what acts at all.

## 6. Parted only by who tells them apart

Two cells that share are parted only by an act that takes them differently. [Lean: `parted_by_who_tells_them_apart`; .obl: G30, 9 to 12] And if nothing at the start tells two things apart, nothing that is ever made does. [Lean: `handed_down`] So for two things the chance to be parted, in each act, is the share of acting things that tell them apart.

**That share is the length of run 87.** There it was "the share of the readers that tell two ends apart". So a length is not only a number on a link. It says how soon two that share are parted. [Mine]

## 7. What is read into it

1. **That a tie between two sure things can carry a meeting.** For one who has read both, x and x' are each sure, and the tie says nothing new. For all who miss a copy it is the one thing that has a part in both. I let it act. Attack this first.
2. That a reading is done by somebody who is joined, and that both are read in it.
3. The rate of readings, as in run 101.
4. For section 3: the start net.

## 8. What is not shown

- **What holds the world together.** With facts alone it falls apart.
- That the near goes three ways. The ring and the flat net were put in.
- Worlds of more than 36 cells, and longer times.

## 9. Whose is what

- **The Finster session:** the lead to let those meet who share; and, for run 101, the price of the near.
- **The Lincoln session:** in its round 59 a net bounds how fast a past spreads (`reach_next`, `count_le_box`). That is the same thought as sections 2 and 3, and it was there first.
- **Known:** that in a net readings keep the sharing near by (see the sources of run 101). That facts that are copied again and again are what lasts is an old thought of W. H. Zurek. [From memory]
- **New here, as far as I know:** that it takes both, counted side by side; that the tie which survives a reading is "they agree", and that it alone keeps near ones near with no net; that the world then falls into twos; length as the chance to be parted.

## 10. Beside Ellis

Ellis says that the past is fixed and that things last because of it. [From memory] Here that gets an exact sense. What was written down keeps a tie with the one who wrote it, and nothing else outlasts a reading. Where it fails: for Ellis things last in a space that is there. Here facts alone give no space.

## 11. The next reduction

Facts keep two together. Our world is not a heap of pairs. Each thing has many neighbours, and these have others, and so on without a gap. **What holds the world together?** That is the question to force now.

## 12. How it was checked

- `Stay.lean`: 6 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `G30.obl`: 19 judgments, all satisfied, and each one turned round alone is refused.
- `stay.mjs`, `ties.mjs`, `bodies.mjs`: fixed seeds, after 30 rounds to settle. Four cells of 36 are watched; for ties three worlds each.
- I had hoped that larger bodies would keep many neighbours. They do not.
- `atlas.html` works without a net and runs the same programs. `check_page.mjs`: 13 checks.

| File | Holds |
|---|---|
| `Stay.lean`, `Stay.log` | Sections 1 to 4 and 6 |
| `G30.obl`, `stay_obl.awk` | Sections 1, 4 and 6 |
| `world.mjs` | The world of run 101, used by the programs |
| `stay.mjs`, `stay.log` | Sections 2 to 4 |
| `ties.mjs`, `ties.log` | Section 4 |
| `bodies.mjs`, `bodies.log` | Section 5 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-33-stay.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
