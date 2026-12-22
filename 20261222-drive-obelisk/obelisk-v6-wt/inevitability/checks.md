# What was checked

## Recovery across the different experiments

The [v6 recovery theorem](/Users/will/Developer/obelisk-v6/core/Obelisk/Recovery.lean#L6) says a target can be recovered from a record exactly when it agrees across all underlying possibilities giving that record. There is a precise computational version.

Given a record $y$, a compatible history $h_0$, a verifier $V$ and a target $f$, search for
$$
h\quad\text{with}\quad V(y,h)=1\quad\text{and}\quad f(h)\ne f(h_0).
$$
For each fixed polynomial-time verifier and target with polynomially bounded histories, the existence question belongs to NP. Assuming $\mathrm P=\mathrm{NP}$, either recover such a history by prefix search or establish agreement by the decision result. Conversely even the fixed relative-phase target of [the one-edge test](boundary.md) suffices for the full implication back to $\mathrm P=\mathrm{NP}$.

The [one-exchange law](../one-law/Other.lean#L14) supplies a two-valued carrier. The [earlier triple construction](/Users/will/.codex/visualizations/2026/12/11/01a266e7-3e80-7882-aeef-aa69f9fac4bc/one-other/Proof.md) puts a not-all-equal test on that carrier. Here the test follows from the extendibility of a fresh three-color triangle with the three Boolean inputs attached. The Boolean inputs themselves are selected by excluding one palette color. The [forest result](../otherness/Admissible.lean) asks for every binary equality pattern to be realizable. The star and split path here both realize them all. Only the split path also admits the pattern of three distinct colors. This identifies a specific continuation that the binary criterion leaves open.

## A direct translation of the twelve counters

Take the [packet example](../gravity-complexity/example.json) from the concurrent [curvature analysis](../gravity-complexity/README.md), saved locally as [counters.json](counters.json). Every counter requires exactly one incident packet to fire. Use an unpinned palette $r,t,b$ and join every packet vertex to $b$. An edge between two candidate packets enforces that exactly one fires. A singleton counter joins its packet to $r$, forcing it true. Each counter in these two examples has one or two candidates, so this translation needs no clause auxiliaries.

Expose $(r,b_0)$, where $b_0$ denotes a particular late packet. The only two histories are all early or all late. In this instance $b_0$ is false exactly in the all-early history. The relation on the two exposed vertices is therefore an exact test for whether a late-only history is possible. With the separate model's six positions and early count $k$, its stipulated scalar is $12(k/6)^2$.

| Record | Early counts | Scalar under that model | Allowed pairs | Minimum edges |
|---|---|---|---:|---:|
| All candidates | 0 or 4 | $0$ or $16/3$ | 9 | 2 |
| Omit $x_0$ | 4 | $16/3$ | 3 | 5 |

The candidate removal reduces the original graph from 23 to 22 edges, yet **increases** the minimum replacement from two to five. The extra requirement is equality on two ports that will remain independently addressable. Merging their names would change the interface. The example is small enough for elementary parity propagation. Its purpose is to exhibit the shared recovery question. The geometry, timing and curvature formula are premises of the packet model. Nothing in the coloring theorem chooses them.

[join.py](join.py) checked all 384 Boolean assignments across both records, projected the allowed pairs, and independently searched all 1,685 connected labelled simple graphs with two distinguished vertices and at most five edges. See [join.log](join.log).

## Verification boundary

| Evidence | Scope |
|---|---|
| [Pairs.lean](Pairs.lean) and [log](Pairs.log) | The three translations on four words, perfect-pairing composition and equivalence between two covering parity vectors and a three-color assignment. |\n| [binary.py](binary.py) and [log](binary.log) | Binary null spaces, coordinate-subset polynomials, exhaustive ordered covers through length three and minimum covering sizes. |\n| [Phase.lean](Phase.lean) and [log](Phase.log) | Starting with the unit-modulus complex equations, every triple forces distinct phases with a common cube. Connectivity propagates this. Equivalence with a three-color assignment and, directly in phase_iff_two_markings, with two covering parity vectors. |
| [Inevitable.lean](Inevitable.lean) and [log](Inevitable.log) | Local graph pieces interpreted by existentially quantified colors, detector, clause and arbitrary list semantics, fallback, single-edge equivalence, inevitability, recovery by a palette probe for any invariant relation. |
| [paired.py](paired.py) and [log](paired.log) | Independent rational elimination with cube-root assignments and combinatorial enumeration. Exact Gram checks for constructed codes and entry counts for both channels. |
| [switch.py](switch.py) and [log](switch.log) | Actual graph compiler, exhaustive signed two-variable formulas through two clauses, 16,644 graph searches, three-port continuation example. |

The kernel reports only dependencies drawn from propext, Classical.choice and Quot.sound. The channel-to-phase derivation, graph assembly for general inputs, complexity theorems, counting argument and stability bound are written proofs. The finite scripts use exhaustive search and make no polynomial-runtime claim.

## Replaying the checks

The Python scripts use the standard library. The Lean version is 4.36.0. Inevitable.lean and Pairs.lean use Std alone. Phase.lean uses Mathlib from the compiled sibling checkout at bcc0082ba77e69a513a7da940a16c0c6ee299566. For a compatible compiled checkout set OBELISK_REPO to its absolute path. The replay uses temporary logs and compares them with the delivered results.

~~~sh
bash check.sh
~~~

The [interactive reader](index.html) opens offline. Regenerate it with node render.cjs in this directory with marked 4.3.0 and KaTeX 0.16.22 available. These packages are unnecessary for reading the result. Links to prior Obelisk work refer to the original workspace.
