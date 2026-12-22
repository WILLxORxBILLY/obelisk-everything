# What otherness determines

Open [Otherness.html](Otherness.html). It contains the revised foundational essay, the nine-comparison exhibit and the corrections. It reads offline. The sources are [OTHERNESS.md](OTHERNESS.md) and [CORRECTIONS.md](CORRECTIONS.md).

The other volumes have been revised in place. [The light inquiry](../light-inquiry/Light.html) supplies the historical survey and conditional physics. [The turn the cell did not take](../cell-and-milieu/The-turn.html) covers the cell studies. [Turn](../fusion-turn/README.md) and [symmetry](../fusion-turn/SYMMETRY.md) explain the two earlier calculations. The historical research briefs record the original questions.

## Proof index

| File | Checked scope | Axiom report |
| --- | --- | --- |
| [Otherness](Otherness.lean) | Co-transitivity and equality classes, matching, unique other, third value, unary and pair invariance, no preferred strict orientation, selector rigidity, exact classes | [13 reports](core-check.txt) |
| [Rules](Rules.lean) | Exact condition on D, all neutral Boolean questions, correspondence to Obelisk's names, their dualities | [6 reports](rules-check.txt) |
| [Exchanges](Exchanges.lean) | The named actions, coordinate flips, intersection and all permutations preserving the unlabelled partition | [12 reports](exchanges-check.txt) |
| [Contrast](Contrast.lean) | Coordinates of complement-odd real scores, exchange actions, anticommutation and all invariant quadratic forms | [5 reports](contrast-check.txt) |
| [Forest](Forest.lean) | A finite family of comparisons is free on the full domain exactly when it is acyclic | [4 reports](forest-check.txt) |
| [Admissible](Admissible.lean) | For finite places, any family of assignments supports all forests exactly when it realizes every binary equality pattern | [3 reports](admissible-check.txt) |
| [Fibers](Fibers.lean) | Linear translation equivalence, dimension and finite field cardinality for every attained record | [5 reports](fibers-check.txt) |
| [Square](Square.lean) | Exact recovery of binary mismatch tables and bijection of full tables per record with four bits | [7 reports](square-check.txt) |
| [Ten](Ten.lean) | From arbitrary endpoint labels to compatible zero sets, then an injection into ten codes for any fixed record | [6 reports](ten-check.txt) |
| [TenExamples](TenExamples.lean) | Ten distinct witnesses on three labels for the all-odd record | [3 reports](examples-check.txt) |
| [Result](Result.lean) | Both bounds on the same three-label problem | [2 reports](result-check.txt) |

There are 66 printed axiom reports. Some are supporting lemmas and definitions. The checks concern the stated mathematical models. They do not formalize the philosophical interpretation, literature, thermodynamics or the full projective discussion. The elementary graph rank count, application of the linear theorem to incidence matrices, enumeration of totals and the use of three-label witnesses with richer alphabets are explained in the text. The accompanying [exact enumeration](exact.py) is independent of Lean. No publication priority is claimed.

## Replay

The 11 Lean files were checked with Lean 4.36.0 and compiled dependencies of the existing chatgpt-intake checkout at bcc0082ba77e69a513a7da940a16c0c6ee299566. The project checkout and its library dependencies are external. The script accepts OBELISK_REPO pointing to a corresponding compiled Obelisk v6 checkout. Files built by the script go to a temporary directory. No repository edits are needed.

From this directory run the following commands. Python 3 alone suffices for exact.py. Rebuilding the HTML uses Python Markdown 3.9 and latex2mathml 3.78.1. The bundled reader already contains its JavaScript and formulas.

~~~sh
bash check.sh
python3 exact.py
python3 build.py
node test-grid.js
~~~

The [results](results.json) cover all 32,768 supports on partitions of four places, all 512 subgraphs of the three-by-three incidence graph, and all endpoint equality patterns on its six vertices. The [control test](test-grid.js) checks 128 model/record combinations with mock elements, comparing direct label assignment against the independent Python partition calculation. HTML parsing and link checks supplement those tests. There was no browser rendering check in this revision.

## Provenance and scope

The live thread was reread from the initial research request through the correction about otherness and time. No conversation transcript or credential is included. The separate shared conversation is represented by the earlier inquiry's [record](../light-inquiry/EVIDENCE.md) and [theorem audit](../light-inquiry/AUDIT.md). The formative steering question about memory after a visible return is preserved as an application. References to Obelisk worktrees, that session, and the one-law and axiom-backend studies require the original workspace. Scholarly links require network access.

Three returning researchers reviewed the algebra, conditional physical claims and relational independence. The lead wrote the core, rule classification and the three-by-three reconstruction and upper bound, integrated the sharp result, reran the checks and revised the volumes. The supporting forest, admissibility, linear, exchange and example modules were checked again in that replay. The existing Obelisk source, theorem registry and other research projects remain unchanged.
