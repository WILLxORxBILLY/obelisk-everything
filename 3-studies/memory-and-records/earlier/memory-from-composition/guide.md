# Memory from composition

**One observed difference can force arbitrarily many distinguishable records.** We can discard the choice of a binary operation, distinguishable inputs, a slot order and the preassigned register. Start with identical copies and one question. Suppose two copies and four copies give different answers.

If two blocks could be substituted for one another, giving each the same extra copy could never break that equality. This alone forbids identifying **any two** of the blocks with one, two and three copies. With only a binary answer, at least two of them agree in isolation yet are distinguishable by another composition.

[The Two and Four Theorem](copies.md) gives the proof and the exact minimum for any one disagreement. [Change the unspecified answers](copies.html) · [8K plate](copies.png) · [Vector plate](copies.svg)

| One given difference | Minimum distinguishable records |
|---|---:|
| 2 versus 4 copies | 3 |
| 3 versus 9 | 4 |
| 4 versus 16 | 5 |
| 9 versus 2,529 | 10 |

**Where the assumption enters.** The same block must be usable inside the same surrounding expression. If distinct occurrences may secretly carry different labels, those labels have already supplied memory. Conversely, with no witnessed difference, a single constant record works forever. No positive lower bound follows from bare composition alone.

## What if each pair is required to give a mark?

There is a second route to the first extra record. Allow two different marks and specify a binary rule on pairs. For this experiment the exact obstruction is a failed reassociation. Even the answer to the first triple can be left open.

Give \(11\) the answer 0. Give every other pair the answer 1. The pairs \(00\) and \(01\) therefore give the same answer. Now look at **001**.

| Cut | Replace the pair with its answer | Answer if nothing else is retained |
|---|---|---:|
| \(00\mid1\) | \(1\mid1\) | 0 |
| \(0\mid01\) | \(0\mid1\) | 1 |

We never specified the answer to 001. We asked only that the two cuts give the same one. Something has to distinguish a composite giving 1 from the bare mark 1. The [three-state construction](minimum.md) proves that one extra state suffices.

This argument treats a cut as a way to group consecutive positions in an expression. No time variable or direction of physical evolution is used. Positions do matter. If the two parenthesizations are different questions, returning two different answers is consistent and the obstruction disappears.

## Remove the chosen table

There is a stronger version that starts with interchangeable marks. Ask for a mark-valued binary rule that respects every renaming and genuinely uses both inputs. The [Remaining Mark Theorem](symmetry.md) forces three marks. Identical inputs return that mark. Distinct inputs return the one left over.

Start with the three blocks \(A,\ BC,\ CB\). All answer \(A\). Their roles in a larger expression force them apart. The same is true for the other two answers. The [Nine Records Theorem](symmetry.md) proves the minimum using only cyclic renaming on triples of distinct marks once the distinct pair answers are given.

| Requirements for the same pair table | Exact minimum |
|---|---:|
| Reuse only subtrees of a fixed, supplied tree | 3 |
| Allow all cuts and leave longer answers free | 5 |
| Also respect cyclic renaming on distinct triples | 9 |
| Prescribe the left-fold answer on every string | 18 |
| Require an unordered distinct triple to output a mark equivariantly | Impossible |

The last row changes the input convention. The first four rows each add a requirement. For three marks the prescribed left fold respects renamings.

[Open the record atlas](atlas.html) · [8K plate](atlas.png) · [Vector plate](atlas.svg)

## What survives the reduction

* [The Ordered Pair Theorem](symmetry.md) forces \(n^2\) records for a doubly transitive renaming group under the stated assumptions. The [replacement diagram](flow.html) shows how a supposed merger makes a word interchangeable with its own fixed-point-free renaming.
* [The Silent Block Theorem](fold.md) identifies an entire group of different actions inside one zero answer for the Obelisk flip. Only ordinary input marks are needed to tell them apart.
* [The Coloring Ceiling Theorem](ceiling.md) gives the largest record count that any binary table on a fixed number of marks can force when all left-fold answers are prescribed.
* [Checks and sources](checks.md) separate the formal proofs, mathematical proofs, finite replays and prior results.

No claim here equates an algebraic record with a physical carrier, an energy cost, a specific mechanism in a cell or an experience. To apply the test to a physical system one must identify the allowed combinations and the observed answers.

