# What was verified

## Formal proofs

[Core.lean](Core.lean) proves the exact congruence criterion, the summary-separation lower bound, and the three-record witness.

[Copies.lean](Copies.lean) proves the three local implications suffice, the hidden collision under a binary reading, and the general lower bound as an injection of the first required indices. It checks that both upper constructions respect extensions and separate the required counts. The [proof log](copies.log) lists the axioms used. The copy count is indexed from zero internally, so index zero represents one copy.

[Boundary.lean](Boundary.lean) uses Lean with Std. The [kernel log](lean.log) lists dependencies. The proof of **Trial.nine** takes an arbitrary type of records, single-mark readout, binary join, agreement of triple readings across cuts, six off-diagonal answers and cyclic equivariance on distinct triples. It constructs an injection of all nine indices into the records. It does not require a finite record type. The same file proves the local obstruction, the smallest witness, and associativity of the first-and-last construction.

The general ordered-pair argument, the graph bounds and the symplectic calculation are mathematical proofs in the reader. They have not been fully translated into Lean. The local copies of [Terms](Terms.lean), [Identity](Identity.lean) and [Origin](Origin.lean) document the underlying comparison algebra. They are separate from the new proof file.

## Exact computation

[counts.py](counts.py) enumerates every one-copy extension map on one through seven states, with the initial state named zero, and checks the minima for all 2,556 distinct positive count pairs through 72. It also tests all eight assignments in the question cube and the three countermodels. [Count log](counts.log)

[verify.py](verify.py) uses the Python standard library. Its [output](verify.log) includes the following.

* A complete census of 16 two-mark and 19,683 three-mark tables, with the associativity test checked independently of the record enumeration. The census finds 8 and 113 associative tables, respectively.
* All 729 assignments of answers to the six distinct triples. Nine obey the cyclic symmetry. All nine require the claimed distinctions. The explicit endpoint join is tested on all triples of its nine records.
* The five-state construction and its analogues, plus all 633 candidate pair mergers with the same midpoint over the primes 3, 5, 7 and 11. The graph argument also runs on the even permutation group of four marks.
* All reachable summaries of the full Obelisk flip in binary dimensions two and four. The six-dimensional count in the text comes from the formula.
* Extremizing tables through five marks for the coloring bound, and agreement of the embedded data in the [record atlas](atlas.html).

[See the contextual square](core.html) · [8K plate](core.png) · [SVG plate](core.svg)

[Trace the replacements](flow.html) · [8K plate](flow.png) · [SVG plate](flow.svg)

## Scope and sources

The general technique of identifying two words precisely when no surrounding distinguishes them belongs to classical syntactic semigroup theory. See [Jean-Éric Pin, Syntactic semigroups](https://www.liafa.jussieu.fr/~jep/PDF/HandBook.pdf). The first-and-last construction is a rectangular band. The extremal coloring bound is [Nathan Linial, Legal coloring of graphs, 1986](https://doi.org/10.1007/BF02579408). The proof here includes the required inequality.

The local research on observable futures in minimality-from-otherness asks when two already supplied histories may be merged. This investigation asks what must be retained by a block **before either neighbor is supplied**, even when its longer answers have yet to be chosen. The sibling order-rank project fixes a larger symplectic register and tests it away from its address labels. That hypothesis is absent here.

These are descriptive theorem names for this investigation. A targeted check of adjacent literature cannot establish publication priority.

## Offline replay

Run **bash replay.sh** with Python 3.9 or newer and the pinned Lean toolchain. Open **Index.html** directly in a modern browser. The reader includes rendered MathML. The four interactive figures have built-in data, rotation and SVG and 8K export. Rebuilding the reader from Markdown uses Node 22, marked 15.0.12 and KaTeX 0.16.22 with **node reader.cjs**. Nothing is fetched by the interactive figures.

