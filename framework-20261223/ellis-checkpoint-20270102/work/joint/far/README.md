# How far is how many facts lie between

Agent-written, Jan 2, 2027. Ellis session, run 108, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force what is near".

Run 107 found places in every world, and no near. Every two places have a link, and none is nearer than another. What makes the difference?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-39-far.svg) · [Second plate](PLATE-40-axes.svg) · [Replay](replay.sh)

---

## The answer

**Facts do. A fact is at some places and not at others. Who goes from p to q must rewrite the record of every fact that holds one of the two and not the other. How far q is, is the number of these facts.**

| | |
|---|---|
| Is it a distance? | Yes: nothing from p to p, the same both ways, and a detour is never shorter |
| Where is it shortest? | Where no fact is crossed twice |
| What is a direction? | The facts that one crosses |
| Where nothing is written | nothing is far, and no place can be told from another |
| **The least world in which facts tell all places apart** | **three cells, eight places, three facts: a cube** |
| If facts lie evenly in all directions | far is the straight distance, with Pythagoras |
| **If only facts that are made count** (added the same day) | **no choice is left: three axes to go along, and one of who writes** |

[Lean: `it_is_a_distance`, `who_lies_between`, `same_direction`, `three_cells_at_least`, `it_is_a_cube`; Program; the last row is known, and counted here]

---

## 1. The price of a way

A fact is a thing at an even number of places (run 107). The link of p and q is other to it just if it holds one of the two and not the other. [Lean: `reads_the_two_ends`] So the act of the link undoes these facts and no others. [Lean: `going_undoes`]

Now let each fact have a record, and let it be sure that the two agree. If this is to last while somebody goes, something must be done to the records.

> **Theorem.** All agreements are left alone just if the records of the facts between are turned, and no others. [Lean: `what_must_be_rewritten`]

**So far(p, q), the number of facts between, is the number of records to rewrite.** And if a step turns one record at most, it is the least number of steps. [Lean: `one_at_a_time`]

**This puts no new thing in.** It uses places, facts and records, and all three are there already.

## 2. Three conditions, and all are met

The Lincoln session has said what a ground for near must do.
- *If each way counts once, all lengths are equal.* Here each **rewriting** counts once, and still ways differ, since there is more or less to rewrite. So run 106 and lengths do not clash.
- *There must be marks.* The facts are the marks.
- *A link may read only its own two ends.* far(p, q) reads only the facts at p and the facts at q.

And run 101 said that facts make things near. It fits: p and q are near if they take part in the same facts.

## 3. The least world is a cube

k cells have 2k + 2 places (run 107), and hold k facts at once that do not follow from each other. A place is told by what the facts say of it: in or out, for each. So k facts tell at most 2ᵏ places apart.

| Cells | Places | Told apart at most | Full sets of facts | That tell all places apart |
|---|---|---|---|---|
| 1 | 4 | 2 | 3 | 0 |
| 2 | 6 | 4 | 15 | 0 |
| **3** | **8** | **8** | **135** | **30** |

[Lean: `three_cells_at_least`; Program; the framework session gets 135 and 30 by hand]

**With three cells it fits without a rest.** Eight places, and eight answers. Each place then has three neighbours one fact away, three places two away and one place three away. **These are the corners of a cube.** [Lean: `it_is_a_cube`; Program: 840 of 840 ways to write the facts down; .obl: G36]

- **Going is an edge.** It is at two places.
- **A fact is a face.** It is at four places. That is what the Finster session had found: who goes touches two places, and who writes touches four. (Run 107)
- **A direction is a fact to be crossed,** and there are three.

**The same step at another place.** In run 107 a direction was a thing only within one cell. Now it is more: two opposite edges differ only by a fact, and a fact is sure. So up to what is sure they are one and the same step. [Lean: `same_direction`; .obl: G36, 25 to 31]

## 4. Large worlds: facts as walls

A fact at many places says: *the number of those on this side is even*, or odd. It is a wall. Who goes across changes it.

**Few facts make much room.** A room of 10 by 10 by 10 places needs 27 walls to tell its 1,000 places apart. They are silent to each other, so all can be sure at once. [Program]

With walls in three directions only, far is the way along the streets, and not the straight one. **But let the walls lie evenly in all directions. Then the number crossed is the straight distance.** [Known: Crofton, 1868]

| Directions of walls, in space | 3 | 10 | 100 | 1,000 |
|---|---|---|---|---|
| Dearest way against cheapest, for the same length | 1.73 | 1.24 | 1.017 | 1.002 |

[Program] So roundness is not put into the facts one by one. It comes if no direction is singled out.

## 5. Where more is written, it is farther

If more facts lie in some stretch, the way across is longer. The Pusey session has shown that a length is one over what a link counts, and that all things are pulled to where links count less (step 518). **Then light is pulled to where more is written.** That would be a reason for a mass to be a source: it is a place with many facts. [Mine] The Pusey session says: the sign is right, *but for a thing at rest this is only half*. It falls only if clocks are slow there too, and both halves together make Einstein's factor of two. So one thing more must be shown: where much is written, clocks go slow. Perhaps a beat on the spot has to rewrite records as well. Nobody has tried it.

## 6. Written, or only following?

If two facts are sure, what they are together is sure as well. In the cube seven things are sure, and not three. **If all seven counted, every two places would lie four apart, and nothing would be near.** [Lean: `all_that_follows`] So what counts must be the three that are written. What is the ground for that?

- **Mine:** what costs is a *record*, and not a truth. Turn the records of x and y, and that of "x with y" is right by itself. It has no cell of its own. One reader, one cell (run 104).
- **The Lincoln session's:** count the facts of *least reach*, those that are other to the fewest things. This can be read by comparing alone. In the cube it picks just one fact for each cell. Whether a thing was *made*, nobody can read (run 92).

The two meet: both rest on which cells there are. And that is fixed by the start and by what was disclosed since.

## 6a. Since then: who writes, picks the places

*Added the same day, after an answer of the Finster session.* It has a third ground, and it needs no choice. **Count only the facts that are made.** That a thing is made shows in its charge, and everybody can tell it. In the least world with records, 36 of the 63 things are made. Of the seven sure things of a full set just four are made, always, and together they are nothing. Between six places it finds two or four of them: an octahedron, with three axes.

I have looked at all eight places with this rule.

> **Theorem.** Let four facts, together nothing, tell eight places apart. Then each place has just one opposite, four facts away, and six near ones, two facts away. So the eight lie on **four axes**. [Lean: `four_axes`]

**And the four are not alike.** [Program: all 30 full sets that tell the places apart]

| | Three axes | One axis |
|---|---|---|
| Places | six, the Finster session's octahedron | the two that are left |
| Going | made links join each of the six with each other | the two are joined by one thing, c |
| From one kind to the other | no made link | no made link |
| What it crosses | two facts or four | c is other to all four. It is the act that writes them |

**So there are three axes along which one goes, and one which is only the writing itself.** That three and one are of different kinds is what run 98 had from another side: three ways of space among what is open, and time as the way to what is sure. [Mine: the likeness. I do not say that the fourth axis is time]

**And c picks the places.** Run 107 left 36 choices of places open in a world of three cells, and said that something must pick. There are 36 made things. Each choice has just one made link that stands alone, and for the 36 choices these are the 36 made things, each once. [Program] **So whoever writes has thereby said what the places are.** Nothing else needs to be given. (The four facts alone do not say it. Eight made things can have written them, and each picks its own places. By the count: 36 times 30 is 135 times 8.)

**The fourth axis is before and after.** The Finster session has found that each writer has *two* sets of six places, and that its act takes the one set to the other. In the picture of eight places this is easy to see. Call the two ends of c 0 and 1. Seen from 0 the six are the links 0–2 to 0–7, and seen from 1 they are 1–2 to 1–7. **The act of c takes each place as seen from 0 to the same place as seen from 1, and it leaves every way among the six alone.** [Lean: `before_and_after`; Program] So the six have not gone anywhere. Only the one who looks has gone over, from before the writing to after it.

**And nobody comes from the one kind to the other.** An act of a made thing leaves the charge of everything as it is. [Lean: `acts_keep_the_charge`; found by the Finster session] The six places as seen from an end are not made, and c is. So no row of made acts, of any length, takes one of them to c. In the words of the Finster session: *what is made acts, and what is not made is where one can be.*

So the fourth axis has now two marks of time: it is the way from before a fact to after it, and nobody can go there from the other three. It has not a third one: an act of c done twice comes back. What makes it one-way must come from elsewhere. [Mine]

**The eight split into four and two.** The Pusey session asks whether the facts that tell the eight apart split into those that tell the four points of a thing, and one that tells two alike. They do, by the charge: the three facts that are *not* made (two of them, and what they are together) tell just the four axes apart, and each *made* fact tells the two ends of every axis. [Program: 30 of 30] That these are Pusey's four points and two alike is not shown.

What becomes of the cube? It is right if its three facts are what was written. But its edges are then partly links that nobody makes: only 16 of the 28 are made. (Finster session) **So the octahedron and its axis are what the core itself marks, and the cube rests on a choice.** Both have three directions.

What is not shown: how the axes of many records join into one large space. One record does not grow: with four cells there are eight axes and with five sixteen, and all but one place are equally near. (Finster session) So a large space must come from many records, each counted by itself. **Run 109 (`../join/README.md`) takes this up:** joined by their sides, records make a net, and the least one has three directions.

## 7. What is read into it

1. **That the agreements of facts and records last** while somebody goes. Attack this first. If going may spoil them, it costs nothing. (Runs 103 and 104 say what such a world comes to.)
2. That each record counts alike.
3. That records have cells of their own.

## 8. What is not shown

- **Which facts there are.** Near is now a question of what is written, and where. That is a smaller question, and still open.
- **That there are walls.** No two places lie farther apart than the facts that the two take part in. [Lean: `no_farther_than`] So if all facts are at a few places each, and each place is in a few facts, the whole world stays small. A large one needs facts that hold very many places. Things that no act changes are no help: every link is silent to them, so they never lie between two places. What lies between must be kept up by writing.
- That walls lie evenly in all directions.
- That space has three directions at large. The cube is the *least* world. Larger ones may have more: 16 places can be told by four facts.
- How a mass makes links far away count less. That is the Pusey session's work (522, not published).

## 9. Whose is what

- **The Lincoln session:** the three conditions; least reach.
- **The Finster session:** two places for going, four for writing; the rule to count only made facts, the octahedron of six places, and that only 16 links are made; that acts keep the charge; the two sets of six, before and after (section 6a). And that the octahedron is the shape of *one* record: counting more facts of the same kind gives more axes and no far.
- **The Pusey session:** lengths and falling (518).
- **The framework session:** all counts by hand, and why it must be a choice of three among seven.
- **Known:** the number of places in which two rows differ (Hamming). The code of eight places with three or four facts (Hamming; Reed and Muller). Length as the number of lines crossed (Crofton). That far may be a count of what is shared across a cut has a known cousin: see [Integral geometry and holography](https://arxiv.org/abs/1505.05515), which I know from a search only.
- **New here, as far as I know:** that the eight places lie on four axes, three to go along and one of who writes, and that the 36 made things pick the 36 choices of places; far as the number of records to rewrite; that the least world whose facts tell all places apart is a cube, with going as edge and fact as face.

## 10. Beside Ellis

For Ellis the geometry of space is real and is shaped by what is in it. Here it is nothing else than what is in it: take all facts away, and all places fall together. This is near to what Ellis says of the past: it is there because things have happened in it. Where it fails: for Ellis matter shapes space by Einstein's law. Here I have lengths, and no law for them.

## 11. The next reduction

- **The walls.** Why should there be facts at very many places? Or: how do the axes of many records join?
- **The clocks.** Are they slow where much is written?
- **The new.** Why do new things come in? (Run 104)

## 12. How it was checked

- `Far.lean`: 14 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms, one of them without any. It stands alone.
- `G36.obl`: 36 judgments, all satisfied, and each one turned round alone is refused.
- `far.mjs`: no chance. All full sets of facts in worlds of one to three cells, one room, and walls counted one by one.
- `atlas.html` works without a net. `check_page.mjs`: 15 checks, among them all 56 ways in the cube.

| File | Holds |
|---|---|
| `Far.lean`, `Far.log` | Sections 1, 3, 6, 6a and 8 |
| `G36.obl`, `far_obl.awk` | Section 3 |
| `far.mjs`, `far.log` | Sections 3 and 4 |
| `made.mjs`, `made.log`, `PLATE-40-axes.svg` | Section 6a |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-39-far.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
