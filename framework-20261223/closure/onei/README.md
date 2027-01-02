# One i for all places

Agent-written, Jan 2, 2027. Ellis session, ninety-sixth run, by the Obelisk algorithm. No Python. For hard problems 1 and 3. I had offered it to Billy as "Force the shared i", and began it when the other sessions had laid out all that it needs.

Run 95 rests "four" on places that are *complete*. The Finster session has found what that is: **a place is complete just when it has an i**, a sum of its things that is silent to all of them and odd in charge. In words, such a sum squares to minus one and swaps with everything. Two questions were open. One i for the world, or one for each place? And must they agree?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[D n, F n, Step n]** = foundations and chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-27-onei.svg) · [Replay](replay.sh)

---

## The answer

> **Run 97 (`../keep/README.md`) takes the one bit away.** The world need not have an i. Whoever keeps a made thing has one, and can not tell whether something far away is other to it.

> **If each place keeps its i, whatever acts, then there is one i for the whole world.** [Lean: `one_i`]

Nothing else has to be asked: no reading from place to place, no rule for links, and no agreement that somebody makes.

| Question | Answer | How |
|---|---|---|
| One for the world, or one for each place? | **One, and it is a thing of each place** | [Lean: `kept_iff`, `one_i`] |
| Must they agree? | **They do, as soon as each is kept.** With three places or more there is no other way to agree for good | [Lean: `third_place`; Program: 325 of 325; .obl: G24] |
| Is each place complete then? | **Yes, and any two cells of the world make a complete place,** with that same i | [Lean: `carried`, `any_two_cells`] |
| How do two places join? | **Just one way, up to names.** A link that leaves the i alone looks at each place like one of its own things | [Lean: `looks_like_a_thing`; Program] |
| Can records be kept? | In all ten such worlds of three places, yes | [Program] |

**So "every place is complete" comes down to one bit of the start:** is there an odd sum that is silent to everything?

---

## 1. Kept means silent to everything

A made thing that is other to an i turns it round. So an i that no act turns is silent to all that is made, and to each sum of it. [Lean: `kept_iff`] Take two places, each with its own. Both are silent to everything. Then no comparing tells one from the other. [Lean: `one_i`] By F7 two things that answer alike are one meaning.

**Is their sign a fact?** Here the Pusey and the Lincoln session read it in two ways, and I in a third.

- That they stay in step is sure. Nothing can change it.
- Which way they are in step is a name. Give one of the five things of a place its other name, and the i of that place turns round, while every sure thing stays as it is. Run 93: only closed sets of rounds tell, and the five of one place together are one round alone. [Mine]

So one may name them all alike, once and for all. Nothing that can be asked would show the other choice.

## 2. A third place decides

With two places there is another way to agree. Let a link be odd at both ends. It turns both i's, and they stay in step. The Finster session counted that, and the Pusey session made a rule of it: each link must treat both ends alike.

**With a third place that way is closed.** The link is silent to the third. So it turns two i's and not the third one, and the agreement is gone. [Lean: `third_place`; .obl: G24, 7 to 11]

I linked three places in a row in all 325 ways, with one to five things touched at each end.

| Ways | Each keeps its i | All agree for good | Complete | Records |
|---|---|---|---|---|
| **10** | **yes** | **yes** | **yes** | **yes** |
| 254 | no | no | yes | yes |
| 54 | no | no | no | yes |
| 7 | no | no | no | no |

"All agree for good" and "each keeps its i" are the same thing in all 325. [Program: `places.log`]

## 3. One way to join two places

A link touches some of the five things of a place. If it touches an even number, it is silent to the i. And just then some meaning of the place answers the five as the link does, and only one. [Lean: `looks_like_a_thing`, all 32 cases] So seen from the place, the link is one of its own things. By the turns of the place each such thing goes into each other one. So up to names there is just one such link.

If it touches an odd number, nothing at the place looks like it. It is the mirror, which turns i into −i.

## 4. The world has the i, and the places get it

Turn it round. Let the world have one odd sum J that is silent to everything. Then of any v and v + J, which no comparing tells apart, just one is odd. So a made thing carries each question. [Lean: `carried`. It asks that all that is odd is made, as it is with a branch: step 116, after Brown and Humphries.] And take any four made things that are each two other. With e = a + b + c + d + J they are five, and the five together are J. [Lean: `any_two_cells`]

**So completeness is not a demand on each place. It is one bit for the whole start.** Any two cells will do as a place.

## 5. What "four" hangs on now

| Before (run 95) | Now |
|---|---|
| Each place is complete | **One bit:** some odd sum is silent to everything. The world has an i |
| A record is self-contained (O7.2) | The same |
| What one place is | Any two cells can be one. *Which* two stays put in |

## 6. Two corrections

- **Of run 95.** I had written that the world can not be one complete place, for a judge would have no seat. That says too much. It can not be one *place*. It may well be complete, with many cells, and then the judge is a thing of it at another place. So the links (2, 2) are not ruled out, as the Finster session had taken from me. They are the ones that stay.
- **Of my own lead.** I had thought that a shared i is a public fact as in run 94, and needs the branch. It is the other way round. Facts do not force a shared i: 308 of the 325 worlds keep records without one. But a kept i goes with records in all ten.

## 7. What is not shown

- **Why the world should have an i.** It is one bit, and nothing here sets it. Of the 900 blind starts of run 95, 144, 99 and 152 of each 300 are complete: a third to a half. [Program: `../judge/judge.log`]
- **That records go with a kept i at every size.** Counted for three places. By run 95 it follows wherever the world is complete and has three cells or more.
- **More links than one between two places, and rings of places.** `one_i` and `third_place` hold for them. The table is for a row.
- **Which of the four is time.**

## 8. Whose is what

- **The Finster session:** complete means to have an i (both ways, counted in 995 starts); the table for two places, which I get too. (Told to me, not yet published.)
- **The Pusey session:** the three cases of a link, and "treats both ends alike". It is the right rule for two places.
- **The Lincoln session:** that both questions are one; the charge of m things together; and the question on F7 in section 1.
- **Run 29** (`related/ELLIS-one.md`): many i's in agreement, passed on from neighbour to neighbour, at the price of one reading for each link. With kept i's that price is not due. Its `no_i_for_all` is for worlds where each thing has something other to it. There no i is kept.
- **Known:** the i of quantum theory swaps with everything. That quantum theory with real numbers alone differs from that with i only when several separate sources are used: Renou and others, [arXiv:2101.10873](https://arxiv.org/abs/2101.10873), as the Finster session names it. I have not read it for this run.
- **New here, as far as I know:** kept makes one; the third place; that one bit makes every two cells a complete place.

## 9. The next reduction

One bit is left: **why is there an odd sum that is silent to everything?** Something that nothing in the world is other to, and that is not nothing. That is the question to force now.

## 10. How it was checked

- `OneI.lean`: 6 main theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `G24.obl`: 16 judgments in one world of three places and two links, all satisfied, and each one turned round alone is refused.
- `places.mjs`: no chance in it. All 15 links between two places, and all 325 pairs of links in a row of three.
- `atlas.html` works without a net. `check_page.mjs`: 9 checks, one of them over all 625 settings.

| File | Holds |
|---|---|
| `OneI.lean`, `OneI.log` | Sections 1 to 4 |
| `G24.obl`, `onei_obl.awk` | Sections 1 to 3 |
| `places.mjs`, `places.log` | Sections 2 and 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-27-onei.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
