**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`450847c7…`). It was written at Billy's "Force what keeps apart".
- Lean: `checks/EllisApart.lean` (Mathlib v4.15.0, every start) and `checks/EllisPoints.lean` (core, 11 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/sixteenth/` holds K1 and its generator. `gen.sh` (read before running, text only) rewrites K1 byte for byte. `obelisk-lang run` decides all 9 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits found by the framework session: the size limit L is a supplied number, so it passes "no unspecified choice" only as an input; P2 excludes it, and more strongly than section 3 says, because size is measured through start items outside both derivations; the row "the actor turns everything" is not a firing law (a turn makes no item); "the cell as the limit" would pick one of the 15 cells each charged item belongs to on three planes, a singling out, and there nothing is far anyway (`Near.nothing_is_far`). Whether any of it enters the chain is Billy's decision.

# What keeps things apart?

Agent-written, Dec 28, 2026. Sixteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-speed.md`: space needs places that stay far from each other. Is there anything in the register that keeps two linked things apart for ever?

Two items are **linked** when they are other to each other. Two items are **near** when they are the same, or other, or when one item that was made is other to both.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Nothing keeps linked things far apart.** If any chain of links leads from one item to another, however long, then in the end they are near.
2. **Only a gap keeps things apart, and it does so for ever.** What has no link at the start is never joined.
3. **So the register knows *near* and *never*. It does not know *far*.**
4. **The rule "only start items act" does not help.** I said in `ELLIS-speed.md` that a rule on who may act would make a lasting space. For that rule this is wrong: it gives a fixed speed, and the ends are joined all the same.
5. **A limit on size does help.** If no item above a certain size may act, then far stays far. That limit is supplied. It is the one kind of law that step 93 of the chain leaves open.

---

## 1. Near or never

**Near.** Let a chain lead from u by w and x to v, and let no shorter way exist. Then fire w and x. What comes out is other to u and other to v. So a way of three links becomes a way of two, and every longer way shrinks in the same manner. [Lean, every start: `linked_is_near`; .obl: K1]

**Never.** Let the start be two pieces with no link between them. Then each item that is ever made is made in one of the pieces, and items of different pieces are silent for ever. [Lean, every start: `never`; .obl: K1]

There is nothing between the two.

## 2. Why: firing draws the third side

Think of a row of eight items as a line of nine points. Each item is the stretch between one point and the next.

- **Every item that is made is a stretch between two points.** Two stretches are other just when they have one end in common. [Lean: `other_is_a_common_end`]
- **To fire is to draw the third side.** From a to b, and from b to c, gives from a to c. [Lean: `third_side`]
- **In the end each two points have a direct stretch between them.** From 8 items come 15, then 26, then 36, and that is all of them. The two ends are joined at depth 3. [Lean: `all_pairs`]

So firing is composition. If A is joined to B, and B to C, then A is joined to C. To keep A and C apart, something must stop this step.

## 3. Which laws keep far things far?

| Law | Does far last? | |
|---|---|---|
| Every pair that is other fires (the bare register) | No | [Lean: `linked_is_near`] |
| Only start items act | No. It takes longer: one link for each depth | [Lean, every row: `carried_joins_too`; .obl: K1] |
| The actor turns everything that it is other to | Yes, but no comparison ever changes (F18), so nothing happens that can be read | [Lean: `Step.no_comparison_changes`] |
| The actor replaces one target at a time | Neither. Links come and go, and the row is shuffled | [Lean, one case: `shuffled`] |
| **No item above size L acts** | **Yes, at every depth** | [Lean, every start: `limit_keeps_far`; .obl: K1] |

*Size* is the number of links between the two start items of an item that are farthest apart. With a limit L, two start items d links apart stay at least (d − L)/(L + 1) links apart, for ever.

**Where does such a limit stand in the chain?**

- It holds back some pairs, in every run alike. Its answer for a pair never changes, so what is made does not depend on the order. That is just the kind of law that step 93 cannot rule out. [Mine]
- It is not allowed if decision 3 is read as "no anchor beyond the pair" (P2), as the chain records it. Then a law is "never" or "when they are other" (steps 51 and 79). A limit on size reads more than the comparison: it reads what the pair was made from.
- It can be allowed if decision 3 is read as "nobody is singled out". Step 79 leaves this choice open.

**So whether the register can hold a lasting space hangs on how decision 3 is read.** With P2 it cannot, unless a formulation supplies the limit.

## 4. The price

With a limit on size, and a finite number of start items in each stretch, each stretch of the row holds only a finite number of meanings. So after some depth nothing new comes there. [Mine] Space lasts, but in the end nothing new happens in it.

## 5. Beside physics

- **Physics puts it in by hand too.** That only near things act on each other is an assumption of the usual theories. It is not derived from something simpler. Here it is the same: the limit is supplied. [Mine, general knowledge]
- **The bare register is more like a black hole than like open space.** Sekino and Susskind (2008) proposed that black holes mix things as fast as anything can. The time grows only as the logarithm of the size, "a behavior which has been conjectured for black hole horizons" (Barbón and Magán, 2011). The models for this have "highly nonlocal interactions" (Hayden, 2013). Here the depth at which two ends are joined also grows as the logarithm of the distance.
- *Where it fails.* A depth is not a time. And mixing in physics means more than one link between two ends.

## 6. What is supplied

For a lasting space: the limit, and its size. The names are mine: near, never, far, size.

**The next reduction: is the cell the limit?** A number L would be one more supplied thing. But the earlier runs give a natural one. On three planes a cell is complete: 36 charged items, all near each other, and no room for a fourth plane (`frame_is_the_cell`). If an item may act only inside its own cell, then the limit is not a number but the cell. Then cells would be the small parts of a larger space. The question to force is: can the cell be the limit, and does anything in the register ask for it?

## 7. How it was checked

- Lean 4.15.0. Two files, 11 theorems, no gaps, only standard axioms where printed. `Apart` uses Mathlib v4.15.0 and holds for every start. `Points` is core only and is about a row of eight.
- One `.obl` file, 9 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `linked_is_near` speaks of the end, and `ELLIS-speed.md` gives the depth: d links are joined at depth n just when d is less than 2ⁿ.
- Steps 51, 79 and 93 were read in `CHAIN.md`, and not rerun.
- The records of the papers were checked on OpenAlex. The two quotes are from abstracts. I did not read the papers.

| File | Holds |
|---|---|
| `Apart.lean` | Sections 1 and 3, every start |
| `Points.lean` | Sections 2 and 3, a row of eight |
| `K1_near_or_never.obl` | Sections 1 and 3 |
| `gen.sh` | Writes it |

## Sources

- Y. Sekino, L. Susskind, "Fast scramblers", *Journal of High Energy Physics* 10 (2008) 065.
- J. L. F. Barbón, J. M. Magán, "Chaotic fast scrambling at black holes", *Physical Review D* 84, 106012 (2011).
- P. M. Hayden, "Towards the fast scrambling conjecture", in *XVIIth International Congress on Mathematical Physics* (2013).
