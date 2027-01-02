# Places come out of the core

Agent-written, Jan 2, 2027. Ellis session, run 107, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the places".

Run 106 hung on one point. That a step was taken must show in what things *mean*. If places are given beforehand, the place shows it, and much of the argument is gone. So where does a place come from?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-38-where.svg) · [Replay](replay.sh)

---

## The answer

> **Run 108 (`../far/README.md`) takes up what is missing here.** How far two places are is how many facts lie between them. So near is a question of what is written. And who picks the places: in the least world with records the 36 choices belong to the 36 made things, each to one. Whoever writes, picks (there, section 6a).

**Nobody has to give them. Every world has places, and the whole table of other and silent is a count of shared places.**

| | |
|---|---|
| What is a place? | One of a full set of things, each two of them other |
| Where is a thing? | At the places which it is other to. It is their sum, and their number is even |
| When are two things other? | Just if they share an odd number of places |
| How does one go? | By the link of two places. It moves only who is at its ends |
| Where do new places come from? | A new cell opens a place into three |
| **Which things are places?** | **With one or two cells there is no choice. From three cells on there is, and something must pick** |
| **Which places are near?** | **The core does not say** |

[Lean: `every_world_has_places`, `other_is_shared_places`, `a_link_moves`, `a_place_opens`, `six_places`; Program]

---

## 1. What going asks

Places should be good for one thing at least: one can go from one to a near one, and it moves nobody else. Say it in the core's words. An act of e takes p to q, and leaves every other place r as it is.

> **Theorem.** Let chains of near places join all places. Then every two places are other to each other, also the farthest. [Lean: `all_places_are_other`]

The proof is short. That r is left alone by e = p + q means: r is as other to p as to q. So it goes along the chain.

**In known words: far apart makings change places with a minus.** That holds for electrons, however far apart they are. The books put it in, or get it from the speed of light. Here the reason is: *a step moves only who steps.*

It works the other way round too. If each two are other, the link p + q takes p to q and q to p, and moves nobody else. [Lean: `a_link_moves`; .obl: G35, 12 to 16]

## 2. Every world has them

> **Theorem.** Take any finite world in which only nothing is silent to all. Then there are things, each two other, such that every thing is the sum of those it is other to. [Lean: `every_world_has_places`]

With k cells there are 2k + 1 of them. **And there is one place more: the one from which one looks.** A "place" p as a thing is the link from there to p. So there are two counts, and both are right:
- Seen from one place, the others are 2k + 1 things, each two other.
- Seen from nowhere there are 2k + 2 places. A place is then no thing at all. It is what links share. Every thing is at an even number of them.

(The framework session has made me keep the two apart. The Finster session puts it so: a place is never met, only going from one to another is.)

## 3. How much choice

| Cells | Places, with the one from which one looks | Things | Choices of places |
|---|---|---|---|
| 1 | 4 | 3 | 1 |
| **2** | **6** | **15** | **1** |
| 3 | 8 | 63 | 36 |
| 4 | 10 | 255 | 13,056 |

[Program: counted up to three cells, by the known formula beyond] **Two cells have six places, and nobody can choose.** Each of the fifteen things is the link of two of them. [Lean: `six_places`]

From three cells on, which things are places is a choice. Step 414 of the chain says it too: nothing in the register can keep a thing at a place. **What picks is which things are links.** Four links, each two other, always meet at one place. [Lean: `four_links_meet`] So who knows which links are other, knows the places. [Known: H. Whitney, 1932]

## 4. New room is new places

Let a new cell come in, with its ways u and v. Take any place p. It opens into p + u, p + v and p + u + v. These are each two other, and other to every old place. **The three links between them are the three ways of the new cell.** [Lean: `a_place_opens`; .obl: G35, 26 to 28]

So each new cell makes two more places. The room that must come in everywhere (run 104) is places, and they come in between. At which place it opens is again a name.

## 5. Who surely goes, stays

Stay, and that counts 1, or take the link, and that counts c. Then p is at p with 1 − c² and at q with 2c. [Lean: `carried_over`]
- **Each once:** all of it is at q.
- **Surely take the link: it is still at p,** with a sign.

So run 106 stands where it was weak. If places are made of the core's things, then only the open act carries anybody over.

## 6. Who writes, is nowhere

> **Put right the same day: it depends on whose places are meant.** (Finster session) Each writer has places of its own, and there its act is at two places like any other. It takes the one who looks from before the writing to after it, and everybody else stays (`../far/README.md`, section 6a). What follows here holds for the places of *another* writer. In these the same act is at four, and takes who is at one of them to no place.

This is the Finster session's attack, and I take it as a finding and not as a fault.

- **From links alone there is no record.** A record has three sides that are silent to each other (run 94). A link has only two ends. [Lean: `no_record_from_links`]
- So where records are made, some act is at four places or more. **Such an act takes who is at p to three places at once, and that is no place.** [Lean: `who_writes_goes_to_no_place`]

**So in one and the same set of places there are two kinds of acts: going, at two places, and writing, at four.** Who goes has a place. Who takes part in the writing of a fact has none just then, among these places. In known words: particles that only hop never leave a record. They must meet. [Known: free and interacting fermions; the match is mine]

## 7. The same step at another place

In run 105 a direction x was one thing, the same wherever one is. Now ask the places. Is the link p q ever the same thing as another link r s?

> **Theorem.** If two different links are one and the same thing, there are just four places in all, one cell, and three directions. [Lean: `the_same_step_elsewhere`]

So only within one cell a direction is a thing. There opposite links are the same, and four places have three pairs of opposite links. **That is where the three of runs 98, 105 and 106 lives: in the cell of who moves, and not in the net of places.** At a place of a net any number of links can meet. So the three is not forced on the net by this.

## 8. An answer to the Pusey session

It has shown that two things far apart are other just if both are at an odd number of points (step 514), and asks who may ask such a thing alone. In the second count of section 2 nothing is odd. An odd thing is one that is also at the place from which one looks. **So two people who each ask an odd thing both use that one place, and they are not apart.** Apart means: no place shared, this one counted too. [Mine] Whether the world of run 94 uses such a thing, I have not checked.

## 9. What is read into it

1. **That a place is something one can go to by one act, without moving others.** Attack this first. Section 1 hangs on it. Sections 2 to 4 do not.
2. That which links there are picks the places. The links come from the start.

## 10. What is not shown

- **Near.** In the table alone every two places have a link, and none is nearer than another. **So places come out, and a net does not.** (Finster session)
- So also not why our space has three directions at large.
- That these places are the places of our space. They do what places should do. No more is shown.

## 11. Whose is what

- **The Finster session:** section 6, both theorems, in its own proofs too; that there is no near; that a place is what links share.
- **The framework session:** the two counts, and sections 1, 2, 4 and 5 by hand. **The Pusey session:** odd and even (514), and the points of its nets, which are such places. **The Lincoln session:** that closed rings of links last.
- **Known:** each pair of Jordan and Wigner (1928) has such things, and the sign of far electrons was put in by hand there. That links which change places make the turns of such things: see [The structure of the Majorana Clifford group](https://arxiv.org/abs/2407.11319), which I know from a search only. The six places of two cells: an old fact on the number six (Sylvester). Whitney's theorem.
- **New here, as far as I know:** that far places are other *because* going moves nobody else; that a new cell opens a place; the place from which one looks as the reason for odd and even.

## 12. Beside Ellis

For Ellis space is there, and things are in it. Here it is the other way round: things are there, and where they are is how they are other. This is near to Mach's principle, that place has a meaning only by other bodies. Dennis Sciama, with whom Ellis studied, worked on it. [From memory] Where it fails: for Ellis near and far are real and have a law. Here near is still missing.

## 13. The next reduction

- **Near.** What makes some links be there and others not?
- **The new.** Why do new things come in? (Run 104)

## 14. How it was checked

- `Where.lean`: 13 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms, two of them without any. It stands alone.
- `G35.obl`: 30 judgments, all satisfied, and each one turned round alone is refused. My first version had three wrong lines. The checker refused them.
- `where.mjs`: no chance. All full sets in worlds of one to three cells.
- `atlas.html` works without a net. `check_page.mjs`: 19 checks.

| File | Holds |
|---|---|
| `Where.lean`, `Where.log` | Sections 1 to 7 |
| `G35.obl`, `where_obl.awk` | Sections 1, 2 and 4, for two cells |
| `where.mjs`, `where.log` | Sections 1 to 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-38-where.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
