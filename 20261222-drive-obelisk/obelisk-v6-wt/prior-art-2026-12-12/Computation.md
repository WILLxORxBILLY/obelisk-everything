# Prior art for computation with Obelisk otherness

12 December 2026 · Mathematical literature and reproducible gate comparison

**Finite Boolean universality is known. The specific 17-edge NAND is recoverable from an earlier OR diagram.** The most specific result I could separate from the sources is a sharp minimum and a classification. In the model below, a direct NAND needs four private vertices. At that size, every realization has the same wiring up to exchanging inputs and renaming private vertices. Each legal input then has exactly one hidden assignment. The lower bound has a short proof below. The classification uses a finite search. Priority for these narrower claims remains unresolved.

## What is being counted

The [v6 table lemma](../forcing/ChargeRefinements.lean#L14) says that two charges are other precisely when they are unequal and both active. Thus every vertex on an edge is active, and each edge requires different colors from a palette of three. Neutral can occur only at isolated vertices, which do no work.

The [local model](../forcing/computation/README.md) permits shared variables, conjunction and existentially hidden vertices. A row is accepted if some coloring extends it. Three shared references F, T, B are pairwise adjacent. Each of the three distinct terminals x, y, z is adjacent to B, so F and T are its only possible colors. Write 0 for F and 1 for T. All reference color permutations work. A private vertex is any vertex other than those six. A complemented wire used internally costs a vertex. The gate must permit exactly the legal triples, even when embedded in a larger circuit.

This is a result about finite constraints. Neither a time evolution nor a source of unbounded memory is specified. The classification concerns the cost of this gate under these rules. The bound depends on this choice of allowable constraints.

## The closest gate match

[Jack Doerner's 2026 exposition](https://jackdoerner.net/exposition/2026/05/CSAT2G3C/) gives an OR graph and explains the derivation of NAND from AND. Its [unwrapped OR drawing](https://jackdoerner.net/exposition/2026/05/CSAT2G3C/img/gadget_unwrapped_blank.svg) is enough to recover the local gate. Complete the shared triangle, using N for the spare reference. Apart from the triangle and three guards the edges are

    0a  1b  ab  ax  bx  bz  bc  cz  cy

Use the following substitution on that OR drawing. It exchanges the Boolean roles everywhere, which sends OR to AND by Boolean duality.

| Drawing | 0 | 1 | N | x | y | a | b | c | z |
|---|---|---|---|---|---|---|---|---|---|
| Obelisk | T | F | B | x | y | c | b | d | a |

The nine edges become

    Tc  Fb  cb  cx  bx  ba  bd  da  dy

The old output guard becomes Ba. Give the new output z the edges Bz and az. The result agrees with [the local NAND](../forcing/computation/ChargeGate.lean#L25) on **every edge**, including the frame. The article's [separate AND drawing](https://jackdoerner.net/exposition/2026/05/CSAT2G3C/img/gadget_unwrapped_AND.svg) explicitly includes complemented wires. The relabeling above is our derivation from its OR drawing. The article reports a minimum for OR. It does not establish that a direct NAND must pay for an intermediate AND output.

| Graph checked | Private vertices | All edges | Hidden assignments for 00, 01, 10, 11 |
|---|---:|---:|---|
| [CMU, Theorem 11.8, p. 68, 2017](https://procaccia.info/courses/15251f17/notes/notes_main_and_proofs.pdf#page=76), NAND | 7 | 23 | 2, 3, 3, 2 |
| [Doerner, OR](https://jackdoerner.net/exposition/2026/05/CSAT2G3C/img/gadget_unwrapped_blank.svg) | 3 | 15 | 1, 1, 1, 1 |
| Dual OR with an output complement, identical to Obelisk NAND | 4 | 17 | 1, 1, 1, 1 |

These counts are from [enumerating the transcribed drawings](compare_gates.txt) with reference colors fixed. The final condition that a whole circuit output true is excluded. The twelve labeled minimum OR graphs reported by Doerner are reproduced exactly by the six helper permutations and two input orders.

**Why the smaller preprint count differs.** Fikret H. Güngör's [2025 preprint, v2, Def. 2.1 and Fig. 7](https://arxiv.org/pdf/2511.06326v2#page=7) reports a seven-vertex NAND with one reference, three terminals and three helpers. Either nonzero color means true. In the drawing the output touches both inputs. When they are T and F, the output must be B. This is true in that encoding and forbidden by Bz here. The checker verifies the drawing on all nine input color pairs.

## A short lower bound independent of the search

**Lemma.** Any network in this model with at most three private vertices that accepts 110, 101 and 011 and rejects 111 must accept at least two of 100, 010 and 001. The digits are the colors of x, y, z in that order.

**Proof.** No terminal can touch F, T or another terminal, since each such pair agrees in at least one of the three accepted rows.

1. Pick a coloring for each accepted row. Change its only 0 to 1, leaving everything else alone. This must create a conflict, since 111 is rejected. Hence that terminal has a private neighbor colored T. This neighbor cannot touch either other terminal or the T reference, all of which are already T in that coloring. Doing this for each terminal forces three different helpers. At budget three, each helper touches exactly its own terminal.
2. At most one helper touches F. Otherwise, when two such helpers have high terminals, both are forced to B, so they cannot be adjacent. For 111, assign B to every helper touching F. If one other helper remains, assign it F. This colors 111, a contradiction. Here no helper can touch both F and B, since its own terminal is high in an accepted row. The same argument interchanging F and B on the helpers when their terminals are high shows at most one helper touches B.
3. Choose any helper that does not touch F. Make just its terminal high and color that helper F. Of the other two helpers, at least one does not touch B. Color that one B and the last one T. All three helpers are different, so every possible edge between them is respected. This works for at least two choices. ∎

NAND accepts 110, 101, 011 and **only one** single-high row, 001. It rejects 111. This proves the four-helper lower bound even if multiple witnesses are allowed. The construction gives equality. The argument never uses the value on 000.

## What the finite checks add

The [independent checker](compare_gates.py) tries every subset of the edges touching up to three labeled helpers. For k helpers there are 6k + k(k−1)/2 optional edges. Other edges among the six visible vertices are either fixed or excluded by the lemma's premise. Each bit represents a graph. For each terminal row, taking the union over all hidden assignments gives precisely the graphs admitting it.

| Helpers | Graphs | Satisfy lemma premise | Violate conclusion | Exact OR | Exact NAND |
|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 64 | 0 | 0 | 0 | 0 |
| 2 | 8,192 | 0 | 0 | 0 | 0 |
| 3 | 2,097,152 | 114 | 0 | 12 | 0 |

**The four-helper classification.** In any working minimum graph, select one hidden assignment per legal NAND row. Each vertex is now a column of four colors. If two columns coincide, their vertices can be merged without losing those witnesses. Any erroneous coloring of the merged graph would lift to the original. The six visible columns are distinct, so a collision would contradict the lower bound.

There are 81 possible columns, six already visible. Adding every edge compatible with the four witnesses preserves all four rows and can only remove colorings. The [original search](../forcing/computation/search.py) checks all 1,215,450 choices of four fresh columns. The [rerun](minimum.txt) gives two successful maximal graphs, exchanged by swapping inputs. The [edge-deletion witnesses](compare_gates.txt) show that removing any one of the eleven remaining edges admits a wrong Boolean row. Every proper subgraph with the frame and guards fixed therefore fails. This proves the classification from the finite enumeration, including networks that were allowed multiple witnesses. The size and uniqueness claims here do not assert global edge minimality among graphs with more vertices.

## What was already known

| Source | Scope of overlap |
|---|---|
| [Greenwell and Lovász, 1974](https://doi.org/10.1007/BF01886093), via [Alon, Dinur, Friedgut and Sudakov, Theorem 1.1](https://www.wisdom.weizmann.ac.il/~dinuri/mypapers/adfs.pdf#page=2) | A proper three-coloring of a power of the complete three-vertex graph selects a coordinate, up to renaming colors. This yields the whole truth-table construction as a formal corollary, explained below. The 1974 attribution was checked through the later statement. |
| [Vladimir Müller, 1979, Theorem 1](https://www.sciencedirect.com/science/article/pii/0012365X79901213), restated in [Hell and Nešetřil, Theorem 3.13](https://kam.mff.cuni.cz/kamserie/clanky/2008/s892.pdf#page=23) | Prescribe one partition of terminals and references per legal row. The graph has exactly those coloring partitions. Fixing the reference colors removes permutation freedom. Adding the frame and guards preserves the assignments, though it can destroy the girth guarantee. |
| [Daneshgar, Hajiabolhassan and Taati, 2010, Theorem 2, pp. 312–313](https://combinatorialpress.com/article/ars/Volume%20097/Vol-97-paper%2028A.pdf#page=12) | An explicit compiler with a reference triangle, unique extension and correct Boolean output. Size is linear in the supplied circuit. |
| [Daneshgar, Rahimi and Taati, 2010, Definition 1](https://arxiv.org/pdf/1008.3015v1#page=5) and [Theorem 1](https://arxiv.org/pdf/1008.3015v1#page=21) | Covers partial functions and multiple outputs with unique extension. Taking an alphabet of size two and three colors recovers the local positive-arity theorem. Empty inputs give constants and empty outputs need no gates. |
| [Bulatov, 2021, Example 15](https://drops.dagstuhl.de/storage/00lipics/lipics-vol198-icalp2021/LIPIcs.ICALP.2021.2/LIPIcs.ICALP.2021.2.pdf#page=7) and [Lagerkvist and Nordh, 2019, Theorems 12–13](https://arxiv.org/pdf/1906.07031#page=8) | Three-color inequality with named constants defines every finite-arity relation on the three colors by conjunction and existential variables. Unique existential witnesses are also available. A shared frame supplies the names. |
| [Trevisan, Sorkin, Sudan and Williamson, Def. 3.6 and Lemma 3.7](https://lucatrevisan.github.io/pubs/gadgetfull.pdf#page=10) | A methodological precedent for merging equal witness columns, in Boolean approximation gadgets. The optimization problem differs. |

**The link to the older product theorem is exact.** For a nonempty table with r legal rows, use all columns of length r over the three colors as vertices. Join two columns when they differ in every row. This is the graph product in the 1974 result. Fix the three constant columns as references. Every coloring now reads off one row, and every row works. Designate the columns of the input and output variables as ports, sharing equal columns. Thus the full set of 81 columns already encodes NAND. The local search asks how few of the 75 additional columns suffice. Its answer is four.

**The binary obstruction is elementary.** In a consistent two-color component, one root fixes every other bit by path parity. Pins can fix the root. A total deterministic output must therefore be constant, one input, or its complement. The [local parity proof](../forcing/computation/Binary.lean) gives an equivalent obstruction to NAND. Likewise the [fan-out construction](../forcing/computation/Fan.lean) uses the fact that every common neighbor of an adjacent pair must take the remaining color.

## Search scope and replay

The search covered public web and arXiv results, journal and conference papers, university lecture notes, public code results and a targeted Google Patents check. Terms included “graph coloring and function simulation”, “unique extension”, “parsimonious 3-coloring”, “primitive positive definitions”, “projection polymorphisms”, “witness matrix”, “smallest 3-COL NAND/NOR gadget”, “OR gate helper vertices”, “single anchor” and spelling variants. Search was mainly in English. The patent check included [CN119888033A](https://patents.google.com/patent/CN119888033A/en), which describes a conversion using AND, OR and NOT. This was a technical literature check, with no patentability assessment.

No checked source established the direct four-helper lower bound or the classification under these exact rules. Unindexed diagrams, unpublished work and differently phrased gadget optimizations remain gaps. The review covers [the computation theorem](../forcing/computation/Fan.lean#L32) and its wiring costs. It leaves the wider Obelisk axioms and quantum reconstruction outside scope.

From the directory containing both folders, use Python 3.8 or later with assertions enabled.

    python3 prior-art-2026-12-12/compare_gates.py
    python3 forcing/computation/search.py

The diagram transcriptions are manual. The programs verify the stated mappings, truth tables and counts from those transcriptions. The existing [Lean verification record](../forcing/computation/check.txt) covers the Obelisk gate, circuit, copying and parity proofs. The short lemma above is a mathematical proof in prose. The four-helper classification relies on the Python enumeration.
