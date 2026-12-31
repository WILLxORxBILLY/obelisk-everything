# Anonymous graph tests and geometric questions

[New Lean bridge](Receiver.lean) · [Exact checks](audit.py) · [Replay](verify.sh) · [Source pins](pins.tsv)

## Exactly which claims a graph can test

Claude's [graph proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/167e698686843d54088f79a724547478292d4019/algorithm-20261223/checks/lean/Chain.lean#L13342-L13400) characterizes the possible inputs of a proper three-colouring, with freely chosen auxiliary colours. Apply it **after** specifying the possible histories and delivered symbols. Let $w(h)$ be the whole delivered word of $n\ge1$ ternary inputs at the cut. Include correlated trials and bypasses. Let $G$ require acceptance and $B$ forbid it.

**Theorem.** One graph accepts every $G$ and rejects every $B$ iff
\[
 \forall g\in G,\ b\in B,\ \sigma\in S_3,\qquad \sigma w(g)\ne w(b).
\]
Necessity follows by applying the permutation to every vertex of a successful colouring. For sufficiency take the union of the colour orbits of good words. This table is invariant and misses every bad word. Apply `Realize.realize`. [`Receiver.graph_iff`](Receiver.lean) proves both directions. The existential table on arbitrary trials uses classical logic. A finite known list gives direct enumeration. Solving a colouring instance, installing the graph, receiving the intended colours and preserving results through inverse are further obligations.

This is synchronized-history separation with a precise change of receiver. Use one relabelling for the **entire** input. With persistent colours in a finite stream, carry a partial bijection between the colours seen in the two runs. Silent steps leave it alone. A simultaneous delivery must extend it consistently, including aliases and earlier references. Any partial bijection extends to a permutation on three colours. The surviving pairs are exactly those indistinguishable to every graph test at the cut. If the verifier has only a projection, feed only that projection. The fixed arity gives no proof that a missing input has timed out.

The six-bin schedule of sensor roles is $123,12,123,12$. Its unanchored equality pattern allows all six permutations. One calibrated colour leaves two, and two distinct calibrated colours leave only one by `Receiver.two_anchors`. The schedule is invariant under no nonidentity permutation when the values themselves are fixed. A reference must therefore be independently tied to the intended role to warrant that stronger conclusion. Even full colour calibration leaves two equal reports indistinguishable.

For matching an independently delivered actual role to a requested one, the relation is equality and no fixed colour name is required. A graph with two auxiliary vertices, connected to each other and both terminals, tests this exactly. Distinct terminal colours leave only one available colour for the adjacent auxiliaries. Equal terminal colours allow the two unused colours. This is smallest in simple graphs. With one auxiliary, unequal terminals can always use the remaining colour unless the terminals are directly connected, which forbids equality. Fewer than five edges cannot suffice even with additional vertices. If a graph enforced equality, adding an edge between its terminals would give a graph with at most five edges that cannot be coloured with three colours. Every minimal four-chromatic subgraph has at least four vertices of degree at least three, hence at least six edges. The argument uses the added edge to require inequality. Two copies of the requested symbol pass this graph on an entirely inactive run if no physical restriction binds one input to the act.

## Sharp price in extra ternary inputs

Fix an orbit of base words with $m$ distinct colours. Align them to one word. Under its pointwise stabilizer, $k>0$ extra slots have exactly
\[
 C_m(k)=
 \begin{cases}
 (3^k+3)/6&m=0,\\
 (3^k+1)/2&m=1,\\
 3^k&m\ge2
 \end{cases}
\]
distinct patterns, with $C_m(0)=1$. Count fixed suffixes. The identity fixes all, each allowed transposition fixes just the constant word in its remaining colour, and a three-cycle fixes none. Average over the stabilizer. The $m=0$ case is an empty prefix.

For a reader allowed a family of graph tests, the number of distinct required answer classes within this orbit must fit $C_m(k)$. This is sufficient when one controlled writer knows the class and the prefix and can supply an arbitrary compatible suffix. Assign one extension orbit to each class, align the suffix back to the observed prefix, and use a graph per answer. More generally use the chromatic number of the conflict graph if each conflicting pair requires separation and each resulting independent set is jointly answerable. With a restricted writer an extra requirement is one allowed choice of suffix per writer view satisfying every conflict. An unavailable distinction cannot be coded. Exhaustive [pattern checks](audit.py) give the following costs for full identification within one base orbit.

| Classes | No prior colour | One colour | Two distinct colours |
|---|---:|---:|---:|
| Three sensor identities | 3 | 2 | 1 |
| Ten positions | 4 | 3 | 3 |
| 63 site identities plus idle | 6 | 5 | 4 |

These are anonymous ternary channel prices. The ten binary receipt rails have their own linearity and capture constraints.

## A faithful geometric representation and an obstruction

Claude's [ManyQuestions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1928fbca3de9bd28beac99761c1b6143974ff350/obl-20261223/checks/ManyQuestions.lean) concerns symmetric involutions with pairwise anticommutation over an ordered ring. Their leans $\ell_i$ obey $\sum_i\ell_i^2\le t^2$ for whole $t$. A definite sign has $\ell_i^2=t^2$. Hence two definite coordinates force zero whole, proved here in `Receiver.definite_pair`. Two simultaneous determinate classical receipt bits already defeat this interpretation. The ten numeric PairFold readings need not be anticommuting observables either.

There is a positive application. Split the ten lexicographic off-diagonal launch coefficients of $H$ into two five-vectors. Choose a **common** positive rational $T$ bounding both norms on the entire admitted population. A finite rational fixture always allows this. For a block $v$, express $T^2-\|v\|^2=a/b\ge0$ as a sum of squares. For instance use $ab$ copies of $(1/b)^2$. [`five_axes_full`](peer/ManyQuestions.lean#L538-L542) constructs a mix on eight cases from the columns of $TI+\sum v_iQ_i$ and scaled unit vectors. With $s$ squares this construction uses $8(1+s)$ vectors. Whole is $16T^2$, leans are $16T v_i$. Reading the ten normalized leans in the two mixes gives $h/T$, so for every pair of launches
\[
 \|\Delta H\|_F^2=2T^2\|\Delta(\text{normalized leans})\|_2^2 .
\]
This is exact geometric fidelity up to known scale on the launch space. Ten Euclidean coordinates are minimal whenever the population contains eleven affinely independent points. Squared distances then recover a rank-ten Gram matrix by polarization about one of those points. Later diagonals need not stay zero. To reuse this particular encoding, decode the launch and evaluate the required continuation with the appropriate cut information.

[Independent rational calculations](audit.py) build both mixes and check 153 distances on 18 coefficient arrays. This algebraic embedding preserves a reconstructed array even when two different physical histories produced identical apparent data. It provides no extra evidence of which array the intended reader actually sampled.

## Replay scope

Run `bash verify.sh` with Python 3 and Lean 4.36. In the source checkout `CHECK_REFS=1` checks all original commits. The [exact file](peer/Chain.lean) targets Lean 4.15. The replay extracts its SwitchSAT and Realize namespaces, makes implicit list arguments explicit and expands a bounded list before one decision tactic. No proposition is weakened. Lean 4.36 accepts the unchanged [ManyQuestions](peer/ManyQuestions.lean), the adapted graph proofs and [the bridge](Receiver.lean). The run prints 27 axiom reports. The peer [graph checker](peer/realize_check.py) separately enumerates all 38 invariant tables at arities one through three and checks the non-invariant control. The minimal graph, tag-count and geometric arguments above combine written proofs and exact finite checks.
