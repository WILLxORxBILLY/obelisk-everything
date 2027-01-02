# New room must come in everywhere

Agent-written, Jan 2, 2027. Ellis session, run 104, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the room".

Run 103: the past holds the world together, if nothing that was written down is undone. Then each new fact needs a new cell. Where does the new room come from?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-35-room.svg) · [Replay](replay.sh)

---

## The answer

> **Run 107 (`../where/README.md`): the new room is new places.** Each new cell opens one place into three.

| Could it come from ... | |
|---|---|
| ... acts? | **No.** All that is made is a sum of start things [Lean: `acts_make_no_room`] |
| ... outside, through the surface? | **Only for a body in a void, and only up to a certain size** [Lean: `what_a_body_can_keep`, `the_largest_size`; Program] |
| ... a world without end? | **No,** if it is filled everywhere [Lean: `room_must_come_in_everywhere`] |
| **... between, at every place?** | **Yes. It must: at least one new cell for each new fact** [the same theorem; Program] |

**And what is a new cell made of? Of two halves.** Acts bring one: what tells a made thing from its twin. The other half is somebody who reads that, and this one can be no sum of what is there. It must be new. [Lean: `who_tells_twins_apart_is_new`, `twins_and_a_reader_are_a_cell`; .obl: G32; step 59]

**So a world that keeps its past is open.** New things come into it, at every place, as fast as things are written. Why they come, the core does not say.

---

## 1. Acts make no room

If u and v are other, acts make u + v. Whatever is made is a sum of start things. So n start things never give more than n independent ways, however long it goes on. [Lean: `acts_make_no_room`]

## 2. Out through the surface?

Let a body send its facts away. Each cell holds one fact, and a fact moves one cell in a round.

> **Theorem.** Let a body with V cells and a surface of A cells write w facts for each cell in each round, and let it never lose one. Then w V is at most s A, with s the speed. [Lean: `what_a_body_can_keep`]

The inside grows with the third power of the size, and the surface with the second. So there is a largest size: **R = D s / w,** with D directions. [Lean: `the_largest_size`]

| Facts for each body in a round | 1 direction | 2 | 3 |
|---|---|---|---|
| 0.2 | 4 (5) | 8 (10) | 13 (15) |
| 0.1 | 9 (10) | 18 (20) | 28 (30) |
| 0.05 | 19 (20) | 38 (40) | 58 (60) |

[Program: the largest cube that lost nothing in 1,000 rounds; in brackets the theorem's bound] A cube of size 40 with 0.1 facts loses 27 % of all in 1,000 rounds, and one of size 160 loses 81 %.

**And what leaves is safe.** Run 103 asked that a fact be left alone. The Finster session has counted how much hangs on it: if old copies are read again in a blind way, every fact dies, even with new readers without end. (Told to me) But what leaves at top speed is left alone. Whoever starts after it, and goes no faster, never catches up. [Lean: `nobody_catches_up`] So to send a fact away as light is to keep it, if the way ahead is empty.

**Things in nature do this.** The Earth sends out about twenty grains of light for each one that it takes in, and what goes out into the dark does not come back. [Known, from memory]

## 3. A world that is filled everywhere

Take any large part of it. What is written there must find room there, or leave by the surface. But the larger the part, the less surface there is for each cell.

> **Theorem.** Let g new cells come in for each cell in each round. If balls of every size lose nothing, then g is at least w. [Lean: `room_must_come_in_everywhere`]

So neither an edge, however far, nor a world without end is of any help. In a filled world with 0.1 facts for each cell the first one is lost in round 11, with 1,331 cells or with 4,173,281. With 0.09 new cells it is lost in round 101. With 0.1 nothing is lost. [Program]

**This is the old argument of the dark night sky.** If stars stood everywhere without end, and nothing grew, every line of sight would end on a star, and there would be no dark to shine into. [Known: Olbers] Here it is not light that fills the world, but what was written down.

**So room must come in between, everywhere, and as fast as things are written.** That is how our world grows: not at an edge, but everywhere at once. [Mine: the likeness] It is a lower bound. If as many things write as before, room must grow at least like the age of the world. In a world of matter only, room grows like the square of its age. [From memory] So nature has more than is needed.

**The same growth from another side.** The Lincoln session has found that on the rounds of its earlier count time has no end, and the loss stays bounded, just if the number of things grows at a steady pace. A fixed number loses without bound, and growth by a factor stops time. So the least growth that keeps the past is also the one that gives time without end. Two counts that meet, and no proof that they must. (Told to me)

## 4. What a new cell is made of

A cell has two independent ways that are other to each other. Where would they come from?

**One half is there already.** Each act makes twins, [u, v] and [v, u]. They mean the same: nothing that is there tells them apart. (Run 92) Let d be what tells them apart. It is silent to all that is old. [.obl: G32, 1 to 5]

**The other half is a reader.** Let W read d. Then W is no sum of old things, since all of these are silent to d. [Lean: `who_tells_twins_apart_is_new`] And d and W together are one new cell. [Lean: `twins_and_a_reader_are_a_cell`]

**One reader, one cell.** If one and the same W reads many twins, nothing tells one of their differences from another. So it is one cell and no more. [Lean: `one_reader_one_cell`; .obl: G32, 10 to 14]

The chain had this in step 59: a second pair of ways "comes from disclosing a trace, not from the start". And in steps 62 and 66: each disclosure adds one cell, and room for one more fact. I add what it is for.

**Why do new readers come?** The chain says plainly that it found no reason, and that it is supplied. I found none either. What can be said is this: **without them the world forgets, and falls apart.** [Runs 102, 103]

## 5. What is read into it

1. **That nothing is undone.** From run 103. If the world may forget, no room is needed. Attack this first. The Lincoln session has sharpened it: the core keeps all that was *made*, and that needs no room. But a *fact* is undone by any act that is other to it. So room is needed only for what every act leaves alone, one cell for each. How many such things there are is open. By the Finster and Lincoln sessions it is the kept thing alone, in a complete place. What has left as light is out of reach of acts (section 2).
2. One fact for each cell, and facts move at a top speed.
3. That all places write alike, for section 3.
4. That new things come in. The core allows it and does not ask for it.

## 6. What is not shown

- **Why new things come in,** and how many.
- That room that comes in everywhere looks like the growth of distances in nature. Only the pattern is the same: everywhere, and not at an edge.
- Nets in which the surface is as large as the inside, like trees. There facts could leave. Section 3 is for worlds in which large parts have little surface.

## 7. Whose is what

- **The chain,** steps 59, 62 and 66: disclosures, and what they add. The framework session pointed me to the lines.
- **The Finster session:** that a fact lives on only if its copies are left alone, with the count.
- **The Lincoln session:** growth at a steady pace and time without end.
- **Known:** the dark night sky, H. W. M. Olbers and others. That records are beyond undoing when light has carried them off has been said by others too. [From memory: R. Bousso and L. Susskind; J. Fröhlich]
- **New here, as far as I know:** that to keep its past a filled world must grow everywhere, at least as fast as it writes; the largest size of a body that forgets nothing; that acts bring half of each new cell.

## 8. Beside Ellis

Ellis treats the dark night sky as the first case in which the far parts of the world decide what happens here ("Cosmology and local physics", [arXiv:gr-qc/0102017](https://arxiv.org/abs/gr-qc/0102017); abstract and excerpts only). This run is that thought with facts in the place of light: what can last here depends on room out there. And for Ellis the future is open. Here that has a count: to keep its past, a world needs new things that are no sum of the old. Where it fails: for Ellis the growth of space follows from Einstein's law and the matter in it. Here I have a lower bound and no law.

## 9. The next reduction

Two roads are open now.

- **The three.** The Pusey, Finster and Lincoln sessions come near to a reason for just three directions, each on its own way, and ask whether it fits my cells.
- **The new.** Why do new things come in at all?

I would take the three first.

## 10. How it was checked

- `Room.lean`: 8 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `G32.obl`: 17 judgments, all satisfied, and each one turned round alone is refused.
- `room.mjs`: no chance. Shells of a cube, with facts as amounts and not one by one.
- My first count let facts in a filled world move outwards too. They jammed at the edge, and it looked as if even enough room did not help. There all places are alike, so now they stay.
- `atlas.html` works without a net and runs the same program. `check_page.mjs`: 11 checks.

| File | Holds |
|---|---|
| `Room.lean`, `Room.log` | Sections 1 to 4 |
| `G32.obl`, `room_obl.awk` | Section 4 |
| `room.mjs`, `room.log` | Sections 2 and 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-35-room.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
