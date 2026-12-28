**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`854a565d…`). It was written at Billy's "Force what keeps apart", and corrected twice the same day after the framework session's attack, by `checks/ellis/computed/fix_apart.pl` and `fix_apart_2.pl` (read first; text substitutions only) run here from the first version (`450847c7…`); the result matches.
- Lean: `checks/EllisApart.lean` (Mathlib v4.15.0, every start) and `checks/EllisPoints.lean` (core, 11 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/sixteenth/` holds K1 and its generator. `gen.sh` (read before running, text only) rewrites K1 byte for byte. `obelisk-lang run` decides all 9 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits found by the framework session: the size limit L is a supplied number, so it passes "no unspecified choice" only as an input; the corrected report measures size by the number of firings inside the item (`Speed.by_acts`), which reads no third item, so P2's words ("no anchor beyond the pair") do not exclude it; step 51's form (a law reads its pair only by comparing it) does, and which of the two decision 3 means is Billy's; the row "the actor turns everything" is not a firing law (a turn makes no item); "the cell as the limit" would pick one of the 15 cells each charged item belongs to on three planes, a singling out, and there nothing is far anyway (`Near.nothing_is_far`); the corrected report now asks whether a number or a list of cells adds less. Whether any of it enters the chain is Billy's decision.

# What keeps things apart?

Agent-written, Dec 28, 2026. Sixteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. **Corrected the same day** after the framework session's review: the table and the place of the limit in section 3, and section 6.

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

**Near.** Let a chain lead from u by w and x to v. If u is other to x, or w is other to v, then one item already joins u and v. If not, fire w and x. What comes out is other to u and other to v. So a way of three links becomes a way of two, and every longer way shrinks in the same manner. [Lean, every start: `linked_is_near`; .obl: K1]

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
| **No item above size L acts, with L supplied** | **Yes, at every depth** | [Lean, every start: `limit_keeps_far`; .obl: K1] |

Two more cases are not laws of firing, because they change items and add none (step 83). They need a formulation that replaces. If the actor turns everything that it is other to, far lasts, but no comparison ever changes, so nothing happens that can be read. [Lean: `Step.no_comparison_changes`] If it replaces one target at a time, links come and go, and the row is shuffled. [Lean, one case: `shuffled`]

*Size* is the number of links between the two start items of an item that are farthest apart. With a limit L, two start items d links apart stay at least (d − L)/(L + 1) links apart, for ever.

*How to count it.* The number of links between start items is a fact about the whole start, so a law that reads it looks at items beyond the pair. That is not needed. Count the different firings inside the item. If there are at most L of them, its size is at most L. [Lean, every start: `Speed.by_acts`] That count reads the item itself and nothing else.

**Where does such a limit stand in the chain?**

- It holds back some pairs, in every run alike, once L is given. The number L itself is a choice that somebody must supply (D7). Its answer for a pair never changes, so what is made does not depend on the order. That is just the kind of law that step 93 cannot rule out. [Mine]
- It is not allowed if a law reads its pair only by comparing them. The chain gets this from decision 3, read as "no anchor beyond the pair" (P2): then a law is "never" or "when they are other" (steps 51 and 79). A count of firings is not a comparison, although it looks at no third item.
- It can be allowed if decision 3 is read as "nobody is singled out". Step 79 leaves this choice open.

**So whether the register can hold a lasting space hangs on how decision 3 is read.** With P2 it cannot, unless a formulation supplies the limit.

## 4. The price

With a limit on size, and a finite number of start items in each stretch, each stretch of the row holds only a finite number of meanings. So after some depth nothing new comes there. [Mine] Space lasts, but in the end nothing new happens in it.

## 5. Beside physics

- **Physics puts it in by hand too.** That only near things act on each other is an assumption of the usual theories. It is not derived from something simpler. Here it is the same: the limit is supplied. [Mine, general knowledge]
- **The bare register is more like a black hole than like open space.** Sekino and Susskind (2008) proposed that black holes mix things as fast as anything can. The time grows only as the logarithm of the size, "a behavior which has been conjectured for black hole horizons" (Barbón and Magán, 2011). The models for this have "highly nonlocal interactions" (Hayden, 2013). Here the depth at which two ends are joined also grows as the logarithm of the distance.
- *Where it fails.* A depth is not a time. And mixing in physics means more than one link between two ends.

## 6. What is supplied

For a lasting space: the limit, and its size L. The names are mine: near, never, far, size.

**Is the cell a free limit?** I hoped so, because on three planes a cell is complete. But the framework session is right that it is not free:

- On three planes everything is near already (`Near.nothing_is_far`), so there is nothing for a limit to do.
- On more planes, an item lies in many different sets of three planes. "Only inside its own cell" must say which ones count as cells. That is a list, and somebody must supply it. [Mine]

**The next reduction: what is the least that one must supply for a lasting space?** Two candidates are left: one number, L, or a list of cells. The question to force is: which of them adds less, and does either give a space of three dimensions?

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
