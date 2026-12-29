# Before choosing a view

Start with the available names and their yes or no comparison table. We can then ask exactly which products are possible, which formulas give the same replies, and which constructions have the same history. These are different questions even with two names.

**There is a canonical map from ways of making a query to what it answers.** Its middle step records which names occur an odd number of times.

$$
\text{ordered tree}\longrightarrow
\text{odd occurrences of names}\longrightarrow
\text{comparison row on the present names}.
$$

The first arrow discards shape and order. The second can discard still more. The two arrows exist without selecting a view. Neither arrow instructs an expression to forget anything.

* [Construction](HISTORY.md). Each compositional reading has a unique evaluation on the legal trees. Any two distinct trees can be separated by a finite such reading. This is a mathematical possibility, with no promise that an expression sees its derivation.
* [Extension](UNIFORM.md). The odd occurrences are exactly what the comparison grammar can transport across **all** extensions of the starting table. Even allowing a different formula on every extension adds nothing if replies agree on restriction.
* [Current meaning](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). The present row determines every comparison within the generated algebra. Equality on this table may be broken by another probe.

The comparison algebra uses [F1–F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/). A witnessed positive pair yields four query profiles on its two probes. The positive-only construction study uses a further restriction. On the bare pair it reaches just the three nonzero profiles. In particular the legal XOR query $x+x$ need never be a positive firing. All these statements concern possible constructions. No clock, distribution, priority or execution order has been used.

[Source comparison and replay](INDEX.md) · [Previous two-actor question](../direct/README.md)

[Four native experiments](native/README.md) show how much this matters. On the path of six names, 28 queries have charge one, yet positive comparisons make just 21. On a star one Boolean answer can be fitted by XOR on every two extra probes and still fail on three.

[Permission alone](DOMAIN.md) distinguishes exactly the present rows. This statement quantifies over placing legal trees in arbitrary larger positive constructions, even many times. Repeating the question over every possible one-probe extension distinguishes exactly the odd occurrences.

[Three probes suffice](THREE.md) for the extension theorem on every finite starting table. On tables with zero or one independent invisible parity, one or two probes suffice respectively.

[Positive geometry](GEOMETRY.md) gives the full finite classification. For a connected start with an edge, each attained row has exactly the same number of attainable parities. This is either all parities giving that row or exactly half. A missing row that even charge would permit forces a representation by pairs of sites. [Lean](ORBIT.md) covers the orbit and uniformity argument. The bound and classification are paper proofs.

[One possible extra bit](ENVELOPE.md) comes from the triangles themselves. Form a binary vector space using just their equations. Its dimension is either the rank of the comparison table or one larger on each connected finite start with an edge. This pinpoints when an extra test can respect every positive construction equality yet split an unrestricted query equality.

[Can new actors disguise an impossible product?](SEPARATE.md) A fixed old query has a positive representative on every enlargement exactly when it has one old positive construction with the same parity. Alongside the original test, one extra probe suffices on connected starts and two in general. Different formulas on different extensions give no escape.

[The eighth probe](native/SEVEN.md) can be recovered from the seven-position path using four old answers and Boolean operations. [No adaptive three-question strategy](QUESTIONS.md) suffices, even with arbitrary linear tests.

[Costs for every connected finite start](QUESTIONS.md#all-connected-finite-starts) distinguish the degree of a Boolean decoder from the number of probes. On pairs of ten sites the extra bit is quadratic yet still needs four adaptive questions.
