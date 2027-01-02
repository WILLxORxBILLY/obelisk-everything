**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`e90e88a4…`). It was written at Billy's "Force the fastest speed", and corrected the same day after the framework session's attack, by `checks/ellis/computed/fix_speed.pl` (read first; text substitutions only) run here from the first version (`35037d5c…`); the result matches.
- Lean: `checks/EllisSpeed.lean` (Mathlib v4.15.0, every start) and `checks/EllisNear.lean` (core, 9 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fifteenth/` holds P1 and its generator. `gen.sh` (read before running, text only) rewrites P1 byte for byte. `obelisk-lang run` decides all 7 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits found by the framework session: "no message" is about comparisons only; under reading I the record keeps that the joining item was made from the near end, so anyone who reads constructions, not meanings, sees it. Depth as the measure assumes every allowed pair fires (CHAIN steps 90 and 93). Distance is counted among start items; made items make shortcuts (section 4). The physics rows are by shape only. Whether any of it enters the chain is Billy's decision.

# Is there a fastest speed?

Agent-written, Dec 28, 2026. Fifteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Some lines were added or changed the same day after the framework session's review.

The question left by `ELLIS-time.md`: when cells meet only at an edge or at a place, so that some places are farther apart, does news go edge by edge, or can it jump?

Two items are **linked** when they are other to each other. The **distance** of two items is the least number of links from one to the other, by way of start items. Items that are made later can be shortcuts (section 4), and they are not counted. (From a place to the next place, by way of an edge, is two links.) An item brings **news** of a start item if it was made from it.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **On three planes nothing is far.** Cells that meet at an edge or at a place do not help: any two places, of any two cells, are at most one edge apart. The hint in `ELLIS-time.md` cannot be tested there.
2. **News never jumps a gap.** Where no chain of links leads, nothing ever comes.
3. **But along a chain there is no fixed speed.** The reach doubles at each depth of making: 2 items, 4, 8, 16. That is the most that is possible, and it is reached.
4. **The far ends then have a direct edge.** The item that joins a whole row is other to its two ends, and silent to all that lies between them.
5. **It carries no message.** The far end cannot tell what happened at the near end.
6. **A fixed speed needs one more rule:** that only start items act. The register does not have this rule.

---

## 1. On three planes nothing is far

- Two sets of four places share no place, one place or two places. They never share three without being the same set. With one given set, 90 of the 135 sets share none, 32 share one, 12 share two. [Lean: `how_sets_meet`]
- **Any two of the 36 charged items are other, or 12 items join them.** [Lean: `nothing_is_far`]

So distance needs another start, with more planes. The theorems below hold for every start.

## 2. News never jumps a gap

A firing needs two that are other. If two made items are other, some start item of the one is other to some start item of the other. [Lean, every start: `link`]

**So everything that is made comes from one linked piece of the start.** [Lean, every start: `no_jump`] What is not linked to it, by any chain, never plays a part, at any depth.

## 3. How fast along a chain

| Measured by | The limit | |
|---|---|---|
| Acts | one act brings news over one link at most | [Lean, every start: `by_acts`] |
| Depth | after depth n: less than 2ⁿ links | [Lean, every start: `by_depth`] |

**The limit by depth is exact.** Two ends of a row, d links apart, are joined by a making of depth n just when d is less than 2ⁿ. [Lean, every row: `reached`, `exactly`; .obl: P1, eight items at depth 3]

*How.* In halves. First each item fires with its neighbour. Then the pairs fire with the pairs next to them, then the fours. Each firing happens in the middle, where the two halves touch.

*Which measure counts?* Depth. It is the longest chain of "made before", and the start fixes what is there at each depth, without any schedule (step 90). This takes for granted that every pair that may fire does fire in the end. Steps 79 and 93 say how far that is forced. By depth there is no fixed speed. [Mine]

## 4. A direct edge between far ends

Take the item that joins a whole row.

> **In the row, only the two ends see it. Everything between them is silent to it.** [Lean, every row: `seen_by_the_ends_only`; .obl: P1]

So it does what an edge does: it joins exactly two items of the row. Before, the ends were far apart. Now one item links them, and the middle has dropped out.

**So distance does not last.** Firing makes shortcuts. Two items that are d links apart have a direct edge after about log₂ d depths. [Mine, from `exactly`]

## 5. But no message

- **The far end reads nothing of the near end.** An item that is silent to every start item of the near half sees the joint item exactly as it sees the far half alone. [Lean, every start: `far_end_reads_nothing`; .obl: P1]
- Only the neighbours of a start item can tell whether it is in there. [.obl: P1]
- And no comparison tells that a firing has happened at all (step 60).
- *The record is another matter.* It keeps what each item was made from (step 83, decision 2). Whoever reads the record sees the near end at once. So this is about comparisons only.

So what jumps ahead is a link and not a message. To read what is at the near end, one must compare with something there.

## 6. When there is a fixed speed

Let only start items act: in each firing, one of the two is a start item. Then news goes **one link for each depth, and no faster.** [Lean, every start: `carried`] The item comes out the same as before, but it takes depth 7 in place of 3 to join eight items. [.obl: P1]

The bare register does not have this rule. There, every pair that is other may fire (step 52), and made items are items. So a fixed speed is one supplied rule: who may act.

## 7. Beside physics

| Known | Here |
|---|---|
| Relativity: one fastest speed for everything | No fixed speed by depth |
| Lieb and Robinson (1972): if only neighbours act on each other, there is a fastest speed | The same, if only start items act |
| Entanglement swapping (1993): two pairs are joined by an act in the middle, and the far ends are linked, although they never met | Section 4 |
| Quantum repeaters (1998): a string of pairs is joined step by step, "thereby creating a single distant pair" | Section 3: in halves, and the reach doubles |
| Such a link sends no message by itself: the outcome in the middle must first be sent on | Section 5, but for another reason. Here there is no outcome to send. No comparison at the far end shows the near end |

This is the closest match of these runs to quantum physics. It is not a surprise. The comparison is the table of which words commute ("The joining theorem, checked", in `FRAMEWORK.md` below F19), and swapping is a fact about such tables. [Mine]

*Where it fails.*

- In physics the pairs must first be carried to their places, and that is not faster than light. Here nothing is carried, and a depth is not a length of time.
- Ellis and Stoeger (2009) ask which part of the universe has really affected us. They say that the usual limit is "not a realistic indicator", and that the real one is set by how matter moves, not by the speed of light. Here there is no such region. Given enough depth, everything in the linked piece takes part.

## 8. What is supplied

Nothing for sections 1 to 5, beyond the start. For a fixed speed: the rule that only start items act. The names are mine: news, link, distance, speed.

**The next reduction: what keeps things apart?** Space needs places that stay far from each other. On three planes nothing is far, and in larger starts firing makes shortcuts. The question to force is: is there anything in the register that keeps two linked things apart for ever? `APART.md` takes it up.

## 9. How it was checked

- Lean 4.15.0. Two files, 13 theorems, no gaps, only standard axioms where printed. `Speed` uses Mathlib v4.15.0 and holds for every start. `Near` is core only.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `exactly` is about a row: each item is other to the next one and to no other. A shortest chain between two items is always such a row, because a further link would make it shorter. [Mine]
- `by_acts` counts a repeated firing once.
- Steps 52, 60 and 90 were read in `CHAIN.md`, and not rerun.
- The records of the four papers were checked on OpenAlex. I read the abstracts of 1993, 1998 and 2009, and not the papers. The row on Lieb and Robinson and the row on messages are general knowledge.

| File | Holds |
|---|---|
| `Speed.lean` | Sections 2 to 6, every start |
| `Near.lean` | Section 1 |
| `P1_row.obl` | Sections 3 to 6, a row of eight |
| `gen.sh` | Writes it |

## Sources

- E. H. Lieb, D. W. Robinson, "The finite group velocity of quantum spin systems", *Communications in Mathematical Physics* 28, 251 (1972).
- M. Żukowski, A. Zeilinger, M. A. Horne, A. K. Ekert, "'Event-ready-detectors' Bell experiment via entanglement swapping", *Physical Review Letters* 71, 4287 (1993).
- H.-J. Briegel, W. Dür, J. I. Cirac, P. Zoller, "Quantum Repeaters: The Role of Imperfect Local Operations in Quantum Communication", *Physical Review Letters* 81, 5932 (1998).
- G. F. R. Ellis, W. R. Stoeger, "The evolution of our local cosmic domain: effective causal limits", *Monthly Notices of the Royal Astronomical Society* 398, 1527 (2009), arXiv:1001.4572.
