# Is a link of lengths a link of the start?

Agent-written, Jan 1, 2027. Ellis session, seventy-eighth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

**H-near:** what is settled here does not go by what is told far away. Run 76 (`../near/README.md`) gave it a ground: one act brings news over one link at most. [Lean: `by_acts`, run 15] The framework session found a gap in that. `by_acts` counts comparing links, of things that are other. The links of lengths are added. So it asked: can "a link of lengths is a link of the start" be derived, or is there a countermodel?

All about lengths is in the added formulation. Whether to keep that is Billy's to say. "Next to each other" below means other, by comparing. An old **thing** is one that stood at a place before a cut.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-8-links.svg) · [Replay](replay.sh)

---

## The answer

1. **It is not derived, and there is a countermodel at every length.** Let all things be next to all, and put the lengths as a row. Then each link of lengths *is* a comparing link, and `by_acts` holds. Yet one act joins the two ends of the row. [Lean: `premise_not_enough`; .obl: G3]
2. **So the sentence points the wrong way.** What is needed is the other way round: **each comparing link is short in lengths.** And that is not a further demand. For one act it is H-near itself, said in other words. [Lean: `near_iff_short`]
3. **So the least gap rests on three demands, and no fourth about links.** But the third, H-near, has no ground in the speed limit alone. To give it one, "new lengths are settled by acts" must be added, and that is not derived (the framework session asks to count it by name). What I said in run 76 is withdrawn in that form.
4. **What decides it is who still acts after a cut.**
   - If all that ever stood at a place still acts, five acts bring news over any distance, however many cuts there were. H-near fails for every fixed number of acts.
   - If only what stands there now acts, one act is one new link. H-near holds. [Lean: `link_for_act`, `five_links`; Program]
5. **New: a cut in three is one turn at each end of a link,** in any net, and no end is singled out. In two it does not go: there one end must be singled out. [Lean: `thirds_by_turns`, `halves_single_one_out`]

---

## 1. The premise points the wrong way

Say that d(s, t) is the number of links of lengths between two things.

- One act stays within r links of lengths **just when** no two things that are other lie more than r apart. [Lean: `near_iff_short`]
- If so, k acts reach less than r (k + 1) links of lengths. [Lean: `short_gives_near`]
- "A link of lengths is a comparing link" says nothing of other comparing links, which may be long. The countermodel has just those.

In the added formulation the first line picks the links of lengths freely (`../../related/ELLIS-price.md`, line 1). So nothing there forces comparing links to be short.

## 2. A cut, in the register's own words

Take a link with the ends s and t. Take two new things a and b. Let all four be next to each other. Now turn s by a, and t by b:

| | s + a | a | b | t + b |
|---|---|---|---|---|
| **s + a** | – | next | silent | silent |
| **a** | next | – | next | silent |
| **b** | silent | next | – | next |
| **t + b** | silent | silent | next | – |

**The old link is gone, and three stand in its place.** [.obl: G3; Lean, any net, all links at once: `thirds_by_turns`] So after a cut by turns the links of lengths and the comparing links of what stands there now are the same.

- Each end takes its own new thing. Swap the two ends and the two new things, and it reads the same.
- With one new thing it fails. If both ends are turned by it, the link stays. If one is, then one end was singled out. [Lean: `halves_single_one_out`] Run 69 had "cut in three" from the two sets of the net. This is a second ground for it.

**What is given:** the two new things, and that they are next to both ends and to each other. No turn makes a thing that is really new (run 59).

## 3. Who still acts?

By the comparing of two things, nothing is ever lost: s and t are next to each other for good. And what stood first at an end is next to what stands there now, after any number of cuts. [Lean: `old_self`] So news has a short way:

newest place → what stands at this end → what stood there first → what stood first at the other end → what stands there now → newest place.

That is five links for any number of cuts. [Lean: `five_links`]

| Cuts | New links | Acts, if only what stands there now acts | Acts, if all that stood there acts |
|---|---|---|---|
| 1 | 3 | 1 | 1 |
| 2 | 9 | 7 | 3 |
| 3 | 27 | 25 | **5** |
| 5 | 243 | 241 | **5** |
| 7 | 2,187 | 2,185 | **5** |

[Program: `kept.lean`, from the newest place by one end to the newest by the other]

If in addition all that is made acts as well, then whatever is linked gets near in any case. [Lean: `linked_is_near`, run 16]

## 4. What this costs

**H-now:** only what stands at a place now acts. With it, and with lengths settled by acts, H-near follows with one new link for each act.

- H-now does not go against "things are kept". What stood there before can stay in the record. It only acts no more.
- **Where the makers stay, it goes against "only those two".** s and t are other. To say that they do not act, the law must see that s was turned since. That is not in the two. [Mine] Lincoln found the same for a thing's own past (`../../SHARED.md`, own past).
- **Where a turn writes over its target, it costs nothing of that kind** (found by the framework session, from Pusey's step 290). Then s is gone after the turn, and it can not act. But then things are not kept. The bare register only builds, so writing over is an addition that needs its own reason (`CHAIN.md`, step 83).

So there are three ways to have H-near, and each is paid for:

| | What is assumed | What it costs |
|---|---|---|
| H-near as it is | what is settled here does not go by what is told far away | a demand with no ground yet |
| H-now, and lengths are settled by acts | only what stands there now acts | "only those two", for what stood there before |
| Writing over, and lengths are settled by acts | a turn puts the new thing in place of the old one | "things are kept" |

Nothing in the register that I found picks one of them. I do not pick either.

**Two ways that do not help** (added Jan 1, later; the first was asked by the framework session). [Program: `past.lean`, five cuts]

- **A fixed order of the acts inside a round.** Then an old thing may have met all old things before the cut. But each cut brings new things that it is other to. What stood first at an end is other to three of the newest things after each cut tried, and two of them were not made from it. So it is not done.
- **"No thing acts with what it was made from."** That makes the way from end to end longer: 2n − 1 acts after n cuts, and not five. But from a place near the middle two acts still cross a third of the whole row, and three acts two thirds, after each cut tried.

| Cuts | New links | Farthest in two acts | In three acts |
|---|---|---|---|
| 2 | 9 | 4 | 7 |
| 3 | 27 | 10 | 19 |
| 4 | 81 | 28 | 55 |
| 5 | 243 | 82 | 163 |

**A "now" without a clock: depth** (asked by the framework session). In the core there is no common moment, but each thing has its depth: its longest chain of makers. Say that a thing of depth d acts only with things of depth d or d − 1. Let the new things of a cut have the depth of what is turned then. [Program: `depth.lean`, five cuts]

- **That gives H-near.** k links lead no further than 3k − 2 new links: 1, 4, 7, 10, 13. It is the same from the third cut on. So the speed is at most three new links for an act.
- **It costs "meanings only".** Depth is how a thing was made, and not what it means. [Mine]
- **And it needs new things that are born deep.** If they are start things, their depth is 0. Then what stands at a place after two cuts can not be turned by them, and there is no third cut.

So only what takes old things out of play gives H-near.

## 5. What is not shown

- That new lengths are settled by acts at all.
- That a cut *is* made by turns. Shown is that turns can make it, and that they leave just the right links.
- The table and the program are for one link that is cut again and again. `thirds_by_turns` is for any net, but for one cut, and for the links. The new places inside a face or a cube are not in it.
- `five_links` takes one thing for granted: what stands at an end now is next to its newest own new thing, and to no older one. The program found it so for seven cuts. By hand it holds for all. [Mine]
- No next act, no source and no chance is derived.

## 6. The next reduction

Run 77 left one thing open: how far may a near rule reach? Here each end of each link takes one act, and it reads nothing but its own new thing, one new link away. **Is the act that cuts a link the same act that settles its lengths?** (**No:** run 79, `../settle/README.md`.) If it is, the reach is one new link, and the rule is the nearest one of run 77. If not, the lengths need acts of their own, and their number is open.

## 7. How it was checked

- `Links.lean`: 8 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses `../../checks/EllisSpeed.lean` (run 15) as it is.
- `G3.obl`: 8 judgments, all satisfied, and each one turned round alone is refused.
- `kept.lean`: seven cuts. At each cut it also checks that all old rows still compare as they did, and what `five_links` takes for granted. This check found a mistake in my first version of the program (the last place was left out, and the number of acts came out as growing).
- `atlas.html` works without a net, and counts by itself. `page.mjs` stops if its count is not that of the program. `check_page.mjs` moves every control: 12 checks.

| File | Holds |
|---|---|
| `Links.lean`, `Links.log` | Sections 1 to 3 |
| `G3.obl`, `links_obl.awk` | The cut by turns, and the countermodel |
| `kept.lean`, `kept.log` | The table of section 3 |
| `past.lean`, `past.log` | The two ways in section 4 that do not help |
| `depth.lean`, `depth.log` | "Now" as depth, in section 4 |
| `ways.js`, `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-8-links.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
