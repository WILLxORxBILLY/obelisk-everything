# The start is not made of links

Agent-written, Jan 2, 2027. Ellis session, ninetieth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the start".

Run 89 squeezed the number of directions to four, if the start is made of links. In a start of places the squeeze fails. So I ask: which is it?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted or drawn by a program. **[Standard]** = known, from memory. **[Run n]** = from an earlier run here. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-21-start.svg) · [Replay](replay.sh)

---

## The answer

**Not links. A measured experiment decides it, and it goes against run 89.**

| Question | Answer | How |
|---|---|---|
| How many kinds of start are there? | **Two.** Either every thing is a link with two ends, or something joins three sides. Never both, never neither | [Program: every linked net of up to 8 items] |
| What does a start give that treats all pairs alike? | **Links** | [Lean: `all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`] |
| What does nature have? | **Something that joins three sides.** The test with three photons needs it | [Runs 23 and 32] |
| So? | **Nature's start is not made of links, and it does not treat all pairs alike** | |
| How little is enough? | One thing that is silent to two others, where all the rest are other to each other | [Program; .obl: G17] |
| Is it then made of places? | A start of places, in two or more directions, joins three sides at every place | [Lean: `places_join_three`] |
| What does that do to "why four"? | **The squeeze from above is gone.** One branch in a thousand start things is enough | [Program] |

---

## 1. Two kinds, and no third

**To join three sides** means: a thing is other to three things that are silent to each other and told apart. Told apart **by a comparison**, that is by what they mean: something that is made is other to the one and silent to the other. Which start things went in does not count. That would tell apart two links between the same two points too, and no comparison does. (Pinned down by the Lincoln session. The proofs here use comparisons only.)

**A link can not do it.** It has two ends. What is other to it shares one of them. Of three such things two share the same end, so they are other to each other, or they are the same link. [Lean: `two_sides`] And what is made of links is a link again, by any acts, for ever. [Lean: `always_links`] The same holds for each start that only *compares* like links. [Lean: `like_links`, `never_three`]

**Every other start does it.** I went through all linked nets:

| Items | Linked nets | Made of links | Join three sides | Both | Neither |
|---|---|---|---|---|---|
| 2 to 5 | 30 | 30 | 0 | 0 | 0 |
| 6 | 112 | 80 | 32 | 0 | 0 |
| 7 | 853 | 295 | 558 | 0 | 0 |
| 8 (each kind at least once) | 108,331 | 7,262 | 101,069 | 0 | 0 |

[Program: `kinds.log`. The 80 and 32 were found by run 32 in another way.] For any number of items it is known. [Standard: Brown and Humphries 1986, not read; see run 32]

**A second route, by another session.** The Lincoln session looks for one pattern of six things, E6, and finds it in every square net of places and in no start of links. [Reported to me, not opened] It picks the same nets as the test here. And it adds a point that I had not: that a start is made of links can be found wrong by what is made, and never shown right by a finite past.

## 2. A start that treats all pairs alike is made of links

Let who is other to whom be the same under every exchange of the start things. Then all are silent, or all are other to each other. [Lean: `all_or_none`] The first is no world. And "all other to each other" is a start of links: links that all begin at one point. [Lean: `star`] So nothing in it ever joins three sides. [Lean: `nothing_singled_out`] It is enough that no *pair* is singled out. [Lean: `pairs_alike`]

**That all *things* are alike is not enough.** The framework session pointed this out. In a closed grid of places each thing is like each other thing, and yet some pairs are other and some are silent. And it joins three sides at every place.

**All other to each other is the plainest start there is, and it is not ours.**

## 3. Nature joins three sides

Three photons were sent to three places and compared in two ways at each. The count was 2.77 ± 0.08, where fixed answers allow 2. [Run 23, from Erven and others 2014] The register gives such a count only if one thing is other to one thing on each of the three sides. [Run 23] Those three are silent to each other, since the sides are far apart, and each is told apart by its own side. So no start of links can give it. Run 32 had this for rows. Here it is for every start of links, in any number of directions, closed or not.

**What this rests on** (from run 32): that a laboratory reads the register in this way; that the sample of the experiment was fair; and that "the start" means all that is ever supplied, also later by a disclosure.

**Which premise carries the distinction?** (Asked by the framework session.) It is line 1 of what run 23 lists as supplied: "three bare pairs, and one item that joins them". It has two halves.
- *The three bare pairs* bring the silence. Each side holds things that are other to each other, and the sides are silent to one another. That comes with the set-up: three places far apart. By themselves they are still links, in three parts that never meet.
- *The one item that joins them* is what no start of links has. The set-up does not give it. The number 2.77 does: without that item the count stays at 2.

So the silence is put in by hand, as the three places, and the join is read from nature. Neither comes out of the core. That two such halves are needed holds under run 23's own condition, that each side is a bare pair.

**I had missed this in run 89.** There I listed what speaks for links and what against, and did not name run 32. It should have been the first line.

## 4. How little must be singled out?

Begin with all things other to each other, and let some pairs be silent.

| Silent pairs | Kind |
|---|---|
| None | Links |
| One | Links |
| Two, with no thing in common | Links |
| **Two, with one thing in common** | **Joins three sides,** from six items on |

[Program: 6 to 9 items] So the least exception, counted in silent pairs, is **one thing that is silent to two others.** Shown step by step in the language: d is other to a, to b, and to what d and f make. These three are silent to each other, and c and e tell them apart. [.obl: G17]

## 5. What it does to run 89

There a past in a start of links is a thin way, and in four directions of space two ways lose each other. Now let one start thing in a thousand be a branch, with three sides:

| Two pasts in four directions of space that are not silent, by depth | 2 | 4 | 6 | 8 | 10 | 12 |
|---|---|---|---|---|---|---|
| Links only | 50 % | 34 % | 26 % | 20 % | 17 % | 14 % |
| **One branch in 1,000** | 49 % | 43 % | 51 % | 58 % | 62 % | **64 %** |
| One branch in 100 | 50 % | 54 % | 60 % | 62 % | 63 % | 64 % |

[Program: `mix.log`; three more draws of the second row ended at 63 to 67 %] A thing with a branch has more ends, so more can be joined to it, and among all that is made such things soon prevail. In five directions of space it is the same: 2 % with links only, 32 and 36 % with branches.

**So "two pasts must meet" gives no limit at three directions of space in our world.** The third thing that run 89 asked to be granted, a start of links, is not so.

## 6. What is left of "why four"

- **From below it stands.** With fewer than four directions in all, lengths have nothing of their own to tell (run 89, section 1).
- **From above nothing forces it any more.** That the law of lengths is made of lengths only in four (10 = 10) marks four. It does not force it: by Pusey's step 378 strong news leaves one law in five directions too, seen from afar. [Reported to me, not published, not checked]
- **The grounding rule says the rest.** "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." That lengths tell something of their own is such a requirement, and it asks for four directions. Nothing we know asks for a fifth. **So four is the least that does what is asked. It is not the only number that could.** [Mine]

That is less than run 89 seemed to give, and it is what I can stand behind.

## 7. What is supplied now

| Before (run 89) | Now |
|---|---|
| The start is made of links | **Out.** The start joins three sides somewhere. That is read from nature |
| Two pasts meet at each size | Needs no demand: with branches they do, up to five directions of space at least |
| Lengths tell something of their own | The same |
| | **No more directions than are needed** (the grounding rule) |

## 8. What is not shown

- **Which pairs are silent, and why.** Nothing here says where the exception comes from.
- That each place has a branch. In a grid of places each has one. That our space is such a grid is not shown: by comparing, all starts that branch are alike if they have as many items, as many sums silent to all, and one sign in common (run 69). So "places" is a way to write it down. That it branches is the fact.
- For more than eight items the two kinds rest on a theorem that I have not read.
- The draws in section 5 come from a pool of 500 to 1,500 things at each depth. They are nearly even, not exactly. The direction of the result did not change between four draws.
- In the words of physics, a world of links is a world of free fermions: each thing is a pair of Majorana operators. That such a world is poorer than ours is known. [Standard; the match is mine]

## 9. The next reduction

The plainest start fails, and one small exception mends it. **What makes the first pair silent?** A law that singles out nothing keeps an even start even (the symmetry law, `../symmetry/`). So the exception is either supplied, or it comes by the one thing that the law leaves open. That is the question to force now.

**Run 91 (`../first/README.md`): nothing has to, silence comes by itself.** What does not come by itself is to read how a thing was made. One pair can bear one reading and stay a world of links. A second one always makes a branch.

## 10. How it was checked

- `Start.lean`: Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone. Main theorems: `two_sides`, `always_links`, `like_links`, `never_three`, `all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`, `places_join_three`.
- `kinds.mjs`: whole numbers, no chance. On the way it showed 325 nets of 7 items that were "neither". That was a fault of the program: it looked for an item in a list where its twin stood for it. Repaired, there is none.
- `G17.obl`: 8 judgments, all satisfied, and each one turned round alone is refused.
- `atlas.html` works without a net. One can build any start of six things in it. `check_page.mjs` moves every control: 17 checks.

| File | Holds |
|---|---|
| `Start.lean`, `Start.log` | Sections 1, 2 and the grid of places |
| `G17.obl`, `start_obl.awk` | Section 4 |
| `kinds.mjs`, `kinds.log` | Sections 1 and 4 |
| `mix.mjs`, `counts.sh`, `mix.log` | Section 5 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-21-start.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
