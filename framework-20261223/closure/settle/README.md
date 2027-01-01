# Is the act that cuts a link the act that settles its lengths?

Agent-written, Jan 1, 2027. Ellis session, seventy-ninth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

Run 78 (`../links/README.md`) left this question. A cut in three is one turn at each end of a link. If that same act also settles the new lengths, then the reach of a near rule is fixed, with no free number.

All about lengths is in the added formulation, to first order about flat space. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate: the ends see nothing](PLATE-9-ends.svg) · [Plate: who must know](PLATE-10-who.svg) · [Replay](replay.sh)

---

## The answer

1. **No. It can settle the link that it cuts, and nothing else.** The three thirds of a cut link may go by the length of that link alone. But the cut also makes new links in the faces and in the cells, and their lengths can not be settled by it. [Program]
2. **Why: the two ends do not know of the bend.** There is an old net that meets the law at every place, in which nothing at either end of a link is changed, and yet the link is bent. Four changed links are enough for it. [Lean: `ends_blind_edge`, `ends_blind_face`] The law asks for a patch that fits the bend. So whoever lays it must know the bend. [Lean: `seen_alike_missed_alike`]
3. **Who must know is exact.** A new link in a face and a new link in a cell must *both* look all the way round the old links. Spare one of them, and no rule meets the law. All 36 cases were tried. [Program]
4. **Going round takes acts of its own.** k acts read at most k + 1 things. [Lean: `k_acts_read`] The bend of a link along an edge is in no two old places, and that of a link across a face was found in no four. So that is at least 2 and 4 acts. [Program, with the limits in section 3]
5. **So the reach does not come from the cut.** What is told is heard over one old link at least, and not over one new link. This corrects how run 77 counted: it counted from the bend, and a bend is itself read from all round.
6. **Good news for the price.** Run 77 gave 110 to 133 times the least squared gaps for a patch of one new link. That was each link for itself. The cheapest rule of nearly the same reach costs 2.4 to 2.7 times. **And if each new length may look at all old cells that touch its own old thing, it costs only 1.06 to 1.12 times.** So a rule that is near strictly comes within about 12 percent of the least gap.

---

## 1. The ends see nothing

Take the old link from (0,0,0) to (1,0,0). Change the squares of four old links near it, and no others:

| Old link | Change |
|---|---|
| (1,−1,0) to (1,0,−1) | −2 |
| (1,0,−1) to (2,0,0) | +2 |
| (1,−1,0) to (2,−1,−1) | +2 |
| (2,−1,−1) to (2,0,0) | −2 |

The old law holds at every place. No link at (0,0,0) or at (1,0,0) is changed. And length × gap of the link between them is 1. [Lean: `ends_blind_edge`; a second net, with thirteen links, for a link across a face: `ends_blind_face`]

So let the cutting act read both ends, with all that stands there. It reads the same in this net and in flat space. In flat space the new places need no patch. Here they need one. One act can not do both. In bits: [.obl: G4]

## 2. Who must know what

Each new link lies in one old thing: in an old link, in an old face, or in an old cell. Say what its length may go by. Then ask for a rule that

- meets the new law at every place, whenever the old law held,
- keeps the old lengths,
- and bends nothing where nothing was bent.

All conditions are in fractions, so it is a yes or a no. [Program: `who.lean`]

With the thirds of old links going by their own length only:

| New links in a face go by ↓ / in a cell go by → | the cell itself | all that stands at its four places | all cells round its old links |
|---|---|---|---|
| the face itself | no | no | no |
| the cells it lies in | no | no | no |
| all that stands at its three places | no | no | no |
| **all cells round its old links** | no | no | **yes** |

It stays so if the thirds know more: all at their two ends, or all cells round. [Program: 36 different cases; `runs/map` has 48 lines, since for a link inside a cell "the cell itself" and "the cells it lies in" are the same]

**The third condition matters.** Without it there is a rule in which each new length goes only by its own old thing. [Program] But it bends flat space: it makes gaps where there were none, and its squared gaps were 311 times the least in the one wave tried. "As little as the law allows", measured in squared gaps, rules it out, since in flat space the least is none. [Lean: `flat_stays_flat`, `../core/Core.lean`]

*In words:* each cell has its share in the bend of a link. In flat space the shares add up to nothing, but only all together. So to know that there is a bend, one must go all the way round.

## 3. How many acts

Say that an act reads two things, with all the lengths that stand at each. [Mine: the register's own acts read one bit. That new lengths are settled by acts at all is still not derived.]

| Link | Old places that hold a length its bend goes by | The smallest set of them that knows the bend | Acts, at least |
|---|---|---|---|
| along an edge | 5 | 3 | 2 |
| across a face | 8 | 5 | 4 |

[Program: `bend.lean`, for every old net that meets the old law] No one or two places near the link know it, also none of the others near by. Sets of three and four with other places were not tried.

**When?** Before the cut, the places round a link are one old link away. After it, they are at least three new links away. So going round is cheaper before the cut. [Mine]

## 4. What knowing costs

For each sort of rule: the open numbers are chosen so that the squared gaps of one net are least, and then the same rule cuts other waves. [Program: `cheap.lean`]

| A new length goes by | Squared gaps beside the least |
|---|---|
| all cells round the old links of its own old thing (the thirds: their own link only) | 226 to 308 times |
| all cells round the old links that are one new step away | 2.4 to 2.7 times |
| **all old cells that touch its own old thing** | **1.06 to 1.12 times** |

[Program: one fitted net and five others]

So the least that must be known is dear, and a little more makes it cheap. **The last line is what H-near and "as little as the law allows" can have together:** nothing is heard from further than the old cells that touch, and the squared gaps are almost the least there can be.

## 5. What this does to the demands

| | After this run |
|---|---|
| A cut brings as little as the law allows | The same. It also gives "nothing bent, nothing gets bent" |
| News adds to news | The same |
| H-near | Can be had strictly (run 77). Its reach is at least once round an old link |
| New lengths are settled by acts | **Still not derived.** But now it is known what those acts are not: they are not the cut. They go round, and there are at least 2 or 4 of them |

## 6. What is not shown

- "No rule" means: no rule that adds news to news, and that treats all turns, mirrors and even old steps of the net alike. It was decided modulo one large prime (2⁶¹ − 1), with the old law at all places up to three old links away. That is as good as sure, and it is not a proof.
- That the told lengths miss the law by twice the bend at each new place was checked by run 77's program in fractions, and not in Lean.
- All is to first order, for the cut with no time in it, and for small bends.
- "All waves" is a small round net of 4 × 4 × 4 old places.
- No next act, no source and no chance is derived.

## 7. The next reduction

**Who goes round?** A bend is known only to one who goes all the way round a link. In the register, a set of things that adds up to nothing is such a ring, and it can be read. [Lean, Pusey session: step 298, `../../SHARED.md`] Is a gap just that reading? If it is, then the law of lengths has its first native part. If not, going round stays supplied. That is the question to force now.

## 8. How it was checked

- `Settle.lean`: 4 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. The two nets are counted by the kernel. It uses run 77's `NearNet.lean` and run 15's `EllisSpeed.lean` as they are.
- `G4.obl`: 6 judgments, all satisfied, and each one turned round alone is refused.
- `who.lean`: checked by another way of counting, on a whole round net (`try.lean`): the rules found miss the law by less than 10⁻¹³.
- **Three mistakes were caught on the way.** A code for one case was read as another. A list of old cells was cut off on one side; all cases were run again, and no answer changed. The first costs were nonsense: a check of the law, put in for that, showed it.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 10 checks.

| File | Holds |
|---|---|
| `Settle.lean`, `Settle.log` | Sections 1 and 3 |
| `G4.obl`, `settle_obl.awk` | The cut comes out the same, bent or not |
| `who.lean`, `runs/map` | Section 2, all cases |
| `try.lean`, `runs/rule_*` | Rules written out, and the second check |
| `blind.lean`, `runs/bend_*` | How the two nets were found |
| `bend.lean`, `runs/acts` | Who knows a bend |
| `cheap.lean`, `runs/cost_*` | Section 4 |
| `page.mjs`, `data.json`, `atlas.src.html`, `atlas.html`, `PLATE-9-ends.svg`, `PLATE-10-who.svg`, `check_page.mjs` | Page and plates |
| `replay.sh`, `SHA256SUMS` | The replay |
