**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`f5214b25…`), built here from the first version (`9ad56fe4…`) by `checks/ellis/computed/fix_least.pl`, then `fix_least_2.pl` (Dec 29) `fix_least_3.pl` and `fix_least_4.pl` (Dec 30, after the thirty-eighth run) (read first; text substitutions only) after the framework session's attack. It was written after Billy's "all questions are answered from the math and logic and theoretical primitives and derivations from all of this."
- Lean: `checks/EllisScale.lean` (Mathlib v4.15.0, every start). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/seventeenth/` holds H1 and its generator. `gen.sh` (read before running, text only) rewrites H1 byte for byte. `obelisk-lang run` decides all 14 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Section 1's reading of decision 4 was checked here at its source (`beal-pickup-20261223/NEW-RESULTS.md`, 14m line 1457 and 14o lines 1518–1520, branch `claude/charming-lamport-jwhw0a`); CHAIN step 95 now rests on it.
- Limits found by the framework session, now answered in the report: "the shape stays" is by hand (a quasi-isometry: the start net scaled by 2ⁿ up to a bounded error), with made items at most n links from their start items, and rows of other lengths one link longer at most. An endless start is admissible (F7: finite rank is "not implied by F1–F2") but it is a start, and so supplied like any start. The cosmology rows are by shape only. Whether any of it enters the chain is Billy's decision.

# The least that a lasting space needs

Agent-written, Dec 28, 2026. Seventeenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Some lines were added or changed the same day after the framework session's review.

Two questions were left by `ELLIS-apart.md`. May a law of the bare register put a limit on size? And what is the least that one must supply for a lasting space? Billy, Dec 28: "idk, all questions are answered from the math and logic and theoretical primitives and derivations from all of this."

Two items are **linked** when they are other to each other. The **distance** at some depth is the least number of links from one item to the other, by way of anything made up to that depth.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No limit on size in the bare register.** This was settled already. It is decision 4 and not decision 3, and I should not have asked Billy again.
2. **No limit is needed.** The bare law does not destroy a space that has no end. At each depth it **halves every distance, everywhere, by the same factor.** The shape stays.
3. **So the least that a lasting space needs is a start without an end.** Nothing else. (Dec 30, `LARGE.md`: up to any given depth less is enough, a closed start that is large enough for that depth. If space is to last through all depths, this point stands. That there is no end can never be seen.)
4. **Limits do keep distances fixed, but they stop everything new.** The least of them is one bit: no made item fires.
5. **The number of dimensions comes from the start.** No law here makes it or changes it.

---

## 1. May a law read the size?

- **The record.** Decision 4 (Billy, Dec 26): "Present state only". Its source says what that means: "the law of what is performed reads the meanings (profiles) of the present state, not derivations." And: "A policy that reads history belongs to a formulation, like a priority or a stop." (`beal-pickup-20261223/NEW-RESULTS.md`, 14o, branch `claude/charming-lamport-jwhw0a`)
- **A meaning does not show a size.** Fire x with y, and what comes out with y again. The result means the same as x. One has no firing in it, and the other has two. [Lean, every start: `same_meaning`; .obl: H1]
- So a law that reads meanings only cannot limit size. To count firings is to read a derivation.
- *Both decisions together.* Decision 4 shuts out a law that reads derivations. Decision 3 shuts out a law that looks at a third item, such as `noCopy` of step 79. What is left reads the meanings of the two items and nothing else. That is the form of step 51.
- **Without the decisions, the primitives say the same.** What goes beyond the core must be justified "through construction, a specific operational requirement, or an additional model assumption" (D7). A size is not built from comparisons, and nothing that is required asks for a limit. So a limit is an added assumption. The law as a whole is an admitted assumption too (A1 in D7). So this second route is a ranking and not a proof: with a limit, one assumes one thing more. Decision 4 is what settles it. [Mine; the framework session came to the same ranking in step 95]

**So the bare law is: every pair that is other may fire.** That is the law of steps 51 and 52.

## 2. The bare law halves every distance

Let two start items be d links apart.

- **Not nearer:** at depth n, if they are k links apart, then d + 1 ≤ (k + 1) · 2ⁿ. [Lean, every start, also an endless one: `not_nearer`]
- **Not farther:** a row of K · 2ⁿ items has a way of K + 1 links from one end to the other. [Lean, every row: `not_farther`; .obl: H1]

**So a row that was K · 2ⁿ long is between K − 1 and K + 1 long at depth n.** Eight items: about 4 links at depth 1, about 2 at depth 2, about 1 at depth 3.

A shortest way between any two start items is a row. So this holds for all distances of the whole net at once: each is divided by 2ⁿ, up to an error that does not grow with the distance. [Mine] Two points complete this by hand:

- *Rows of other lengths.* The last stretch is then shorter. It is made at depth n too (`Speed.reached`), so the way is at most one link longer. (Dec 29: this is now in Lean, for every length, `Ruler.not_farther_any`.)
- *Made items.* An item is other to both of its makers. So an item of depth n is at most n links from any start item that it was made from. No made item lies far away from the start net.

What follows, for a start without an end:

- **At every depth there are things as far apart as you like.** `ELLIS-apart.md` says that the register does not know *far*. That is so in the end, for each pair by itself. But with an endless start the end never comes for all of them.
- **The shape stays.** All distances are scaled by one factor, up to a bounded error. Such a change keeps the number of dimensions, counted as the growth of the number of start items within a distance. (Mathematicians call it a quasi-isometry.) [Mine; the last step is standard]
- **There is always something new.** At each depth come stretches that are twice as long as before.

A start that is N links across lasts as a space for about log₂ N depths. The register does not say that the start is finite: "Finite rank" is "not implied by F1–F2" (F7).

## 3. What each supply gives

| Supplied, beside the start | Distances | New meanings |
|---|---|---|
| **Nothing** | halve at every depth, the shape stays | at every depth, if the start has no end |
| One bit: no made item fires | fixed for ever, at least about half of what they were [Lean: `one_bit`, with `not_nearer` for n = 1] | none after depth 1 |
| A number L: nothing above size L fires | fixed for ever [Lean: `Apart.limit_keeps_far`] | none after a while |
| A list of cells: things fire only inside their own cell | they count the walls between cells [Lean, every start: `walls`] | none after a while, inside each cell |

- The last three need a formulation. The second and third read derivations (section 1). The fourth needs names for the cells.
- **By least added distinction, nothing is supplied beside the start.** An endless start is still a start, and so it is supplied. Only the first row keeps both space and something new. [Mine]

## 4. Dimensions

The start says which items are linked. That is all that it says: "The start is its comparisons" (step 75). A start in the form of an endless line gives one dimension, a plane gives two, and a space net gives three. The law keeps whichever it gets.

**So nothing found so far picks three dimensions for a large space.** `ELLIS-three.md` finds three planes inside one cell, on a supplied reading. That is another matter: it is about directions at one spot.

## 5. Beside cosmology

| Known | Here |
|---|---|
| In Friedmann's universes, all distances change by one common factor, the scale factor | The same: one factor for all distances |
| In de Sitter's universe that factor grows or shrinks by the same ratio in equal times | The same ratio at every depth: one half |
| Bény (2013): nets of quantum parts that are thinned out layer by layer have a causal structure, and it "is that of de Sitter space" | The same kind of thinning: at each depth half as many stretches cover the row |

*Where it fails.*

- Our universe expands. Here distances shrink, if one counts links. One can also say that the items grow and the net stays. ~~The register has no ruler that decides between the two.~~ (Dec 29, `RULER.md`: it has two kinds of ruler. A kept one sees no change, and a fresh one sees the distances shrink. None sees them grow.)
- In cosmology, matter sets the rate. Here the rate is always one half.
- A depth is not a length of time.

This is the first of these runs that has something like a scale factor, which is the heart of Ellis's subject. It is a likeness of form. [Mine] (Dec 29, `RULER.md`: and no more than that. No measurement in the net shows a growing factor.)

## 6. What is supplied

The start: which items there are, and which are linked. For a lasting space it must have no end. The names are mine: size, distance, cell, scale factor.

**The next reduction: does anything pick the start net?** Halving gives a test that was not there before. After each step the net is seen at half the scale. Most nets look different then. A few look the same at every depth. To keep only those needs a reason, and I do not have one yet: the start itself marks a depth, the first one (step 90). The question to force is: which nets look the same after every halving, and is the number of dimensions among the things that this fixes? And does anything in the register ask for such a net?

## 7. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Scale.lean`, 10 theorems, no gaps, only standard axioms where printed. It holds for every start and lists no cases.
- One `.obl` file, 14 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `not_farther` is for rows of exactly K · 2ⁿ items. For the rest see section 2.
- Decision 4 was read at its source, lines 1447 to 1520. D7, F7 and steps 51, 52 and 75 were read, and not rerun.
- The record of Bény's paper was checked on OpenAlex. The quote is from the abstract, and I did not read the paper. The two rows on Friedmann and de Sitter are general knowledge.

| File | Holds |
|---|---|
| `Scale.lean` | Sections 1, 2 and 3, every start |
| `H1_halving.obl` | Sections 1 and 2, a row of eight |
| `gen.sh` | Writes it |

## Source

- C. Bény, "Causal structure of the entanglement renormalization ansatz", *New Journal of Physics* 15, 023020 (2013).
