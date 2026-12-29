**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`90d0b817…`), after `checks/ellis/computed/fix_start_2.pl` (read first) was run here on `180ed44f…`; the result matches. It was written at Billy's "Force the start net", and corrected the same day after the framework session's attack, by `checks/ellis/computed/fix_start.pl` (read first; text substitutions only) run here from the first version (`173c1641…`); the result matches.
- Lean: `checks/EllisNets.lean` (Mathlib v4.15.0, every net) and `checks/EllisForget.lean` (core, 35 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). The counting program is saved as `checks/ellis/computed/count_nets.lean` (the session's `count.lean`, `486179e8…`); run here with `lean --run`, it prints the counts the report gives. `find.lean` was not sent.
- `.obl`: `checks/ellis/obl/eighteenth/` holds S1 and its generator. `gen.sh` (read before running, text only) rewrites S1 byte for byte. `obelisk-lang run` decides all 8 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits found by the framework session, now in the report: "the least endless net is a line" is by hand, and the least by number of links is a ray, endless one way (every endless net in one piece with finitely many links at each item holds one, by König's lemma); that is still one dimension. "The same 120" is more than step 56 says, because the plain row lies in the same frame (four planes, 120 charged items) and makes only 36: what is forgotten is the net among the nets that reach every charged item. "Nobody can tell the net afterwards" holds for comparisons (step 59); the record keeps the start (decision 2, step 85). The physics rows are by shape only. Whether any of it enters the chain is Billy's decision.

# Does anything pick the start net?

Agent-written, Dec 28, 2026. Eighteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Some lines were changed the same day after the framework session's review.

The question left by `ELLIS-least.md`: a lasting space needs a start without an end. Does anything in the register pick which one, and so the number of dimensions?

The **net** of a start says which of its items are other to each other (linked). `ELLIS-least.md` found that the law keeps the number of dimensions of the net.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program, not by the kernel. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No. Any net can be the start.** The register asks three things of a comparison, and every net with one link in it has them.
2. **That no place is singled out does not help.** For each number of dimensions there is an endless net in which all places are alike.
3. **If one asks for the least endless net, one gets a line.** That is one dimension, and not three. (Dec 29, `BRANCH.md`: a measurement rules the plain line out. The least endless net that passes is a line with one branch.)
4. **A finished world forgets its net,** if the net reaches every charged item. No comparison can tell it any more. A line with one branch, a sheet and a cube, of eight items each, all end as *the same* 120 items.
5. **So three dimensions must be supplied, with the start.** Afterwards only the record holds them. (That still holds after `BRANCH.md`.)

---

## 1. Every net is a start

F2 lists the whole demand on a comparison: each item is silent to itself, otherness goes both ways, and "At least one distinction exists". It adds: "These are the assumptions of the comparison model".

> **Say of any items, as many as you like, which ones are linked. Then there are profiles and a comparison in which just these are other.** [Lean, every net, also an endless one: `every_net_is_a_start`]

So nothing is shut out. The least start of all is one pair (F2). It has no space in it.

## 2. Two ways to choose, and what they give

**All places alike.** One may ask that the start marks no place. For every number of dimensions k, take the net of whole-number points where neighbours differ by one step. A shift takes any place to any other and keeps every link. [Lean, every k: `all_places_alike`, `grid_is_a_net`] So this does not choose between one, two, three or a hundred dimensions.

**The least one.** Ask for an endless net in one piece, with as little in it as possible.

- A shortest way in a net is always a plain row. [Lean, every net: `shortest_is_a_row`] So every endless net, if each place has a finite number of links, has plain rows of every length in it.
- By a standard argument (König's lemma) it even has a row that never ends, from any item on. So the row that goes on in one direction is the least endless net. It has a first item, with one link.
- If all places must be alike as well, the least one is the row that goes on in both directions. That one has no first item.

**So by least added distinction the choice falls on a line,** in either case. [Mine] To get three dimensions, one must add links that nothing asks for.

*And a cell?* If the space must hold a cell of `ELLIS-three.md`, a plain row is too little: no plain row of six charged items fits on three planes. [Program: all tried] Five in a row and a sixth at the middle one are enough, and they make all 36 charged items of the cell. [Lean: `a_cell_from_six`] A line with branches still has one dimension.

## 3. A finished world forgets its net

Take four charge planes. They have 120 charged items. [Lean: `there_are_120`]

| Start, eight items | What firing makes | |
|---|---|---|
| A line with one branch | all 120 | [Lean: `from_a_line`] |
| A sheet, two by four | all 120 | [Lean: `from_a_sheet`] |
| A cube, two by two by two | all 120 | [Lean: `from_a_cube`] |
| A plain row | 36 of the 120 | [Lean: `from_a_plain_row`] |

**The first three are not only alike. They are the same 120 items.** The world that a cube makes also holds a line with a branch, item by item. [.obl: S1]

So in the finished world no comparison tells whether it began as a line, a sheet or a cube.

*The condition.* The plain row shows that the frame alone does not settle this: it has the same four planes and the same charge, and it makes only 36 items. What is forgotten is the net **among the nets that reach every charged item.** For those, a few numbers are left: how many planes there are, how many items are kept (silent to everything), and one bit that says which of the two kinds of charge it is (on four planes, 120 charged items or 136). Mathematicians call that bit the Arf invariant. [Standard; step 98 of the Pusey session, reported by the framework session and not read by me]

To know the net, one must know which eight items came first, and no comparison tells that (step 59). Only the record does.

- The same holds with sixteen items: a line with one branch and a block of two by two by four both make all 32,640 charged items on eight planes. [Program]
- The plain row and the ring are exceptions. In every other net that I tried, everything charged is made. [Program] Janssen (1983) studied this kind of question in general. I did not read the paper.

**The net shows while the world fills up.** Meanings at depth 0, 1, 2 and so on: [Program]

| Start | Meanings |
|---|---|
| Line with one branch | 8, 15, 28, 54, 91, 120 |
| Sheet | 8, 18, 48, 106, 120 |
| Cube | 8, 20, 68, 120 |

The wider the net, the sooner it is full. An endless start is never full, so there the number of dimensions stays a fact at every depth (`ELLIS-least.md`).

## 4. Beside physics

- **Physics does not derive the three dimensions either.** Tegmark (1997) does not argue from a law but from who can be there to look: all other numbers of dimensions "might correspond to 'dead worlds', devoid of observers".
- **The start is outside the laws there too.** Ellis's growing universe assumes "a special early state" (`ELLIS.md`, section 1.3).
- **Forgetting is like heat.** A body in equilibrium does not show how it was heated. A few numbers are left. Here they are the planes, the kept items and one bit for the charge. [Mine]

*Where it fails.* Tegmark's argument uses atoms, orbits and gravity. Nothing of the kind is here.

## 5. What is supplied

The start, with its net and its number of dimensions. This agrees with steps 56, 58 and 63: the start is one of the only two things that the bare register is given.

**The next reduction.** The chain of questions that began with the tetrahedron ends here, at the start. Before going on, the eighteen runs should be put side by side. Each has a list of what it needs. Some of these may be the same thing under two names, and some may follow from others. The question to force is: what is the shortest list of supplied things, and what of Ellis's universe follows from it?

## 6. How it was checked

- Lean 4.15.0. Two files, 11 theorems, no gaps, only standard axioms where printed. `Nets` uses Mathlib v4.15.0 and holds for every net. `Forget` is core only and lists the items.
- One `.obl` file, 8 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- That a row is the least endless net is by hand, with König's lemma.
- F2 and steps 56, 58, 59 and 63 were read, and not rerun.
- The records of the papers were checked on OpenAlex. The quote from Tegmark is from the abstract. I did not read the papers.

| File | Holds |
|---|---|
| `Nets.lean` | Sections 1 and 2, every net |
| `Forget.lean` | Sections 2 and 3 |
| `S1_cube_and_line.obl` | Section 3 |
| `gen.sh` | Writes it |
| `count.lean`, `find.lean` | The programs. `find` also searched for the start sets of `Forget` |

## Sources

- M. Tegmark, "On the dimensionality of spacetime", *Classical and Quantum Gravity* 14, L69 (1997).
- W. A. M. Janssen, "Skew-symmetric vanishing lattices and their monodromy groups", *Mathematische Annalen* (1983).
