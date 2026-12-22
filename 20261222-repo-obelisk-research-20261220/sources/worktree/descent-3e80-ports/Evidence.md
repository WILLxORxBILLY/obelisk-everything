# Evidence and scope

[Mathematical proofs](Proof.md) · [Interactive laboratory](explorer.html) · [Comparison plate](Comparison.svg)

This is a local research study. Theorems are named for this account. The sources were checked for mathematical overlap, without establishing publication priority. The [v7 guide search](canon.log), [prior atlas](../atlas-3e80-cross/Atlas.md), [graph phase calculation](../context-1220/Cycle.md) and [seam calculation](../concordance-01a290db/Join.md) supplied the starting point. The inherited ingredient is the minority transport rule and its individual toggle loops. The added question is how a bank of physically placed edge equalities acts on all the remaining relative information.

## Which proofs were checked

- [Coordinates.lean](Coordinates.lean) proves recoverability iff coordinate containment for arbitrary independent binary masks, joint equivalence, exact pasting, and maximality of the common record. It invokes the repository recovery theorem directly. The application of that coordinate model to an arbitrary graph, the graph proofs and the representation-theoretic proofs are written arguments in Proof.md.
- [Five.lean](Five.lean) formalizes the two positive-rank five-site examples with a sensor on the end edge. It proves equivalence of complete response functions on *all finite request words* to the tag (minority position, XOR of the first two ordered majority bits) and proves surjectivity onto Fin 5 × Bool. It proves the decoder with Obelisk.recovery_iff_constant_on_fibres. Internal vertices are numbered 0 to 4. Move 4 closes 2–4 and is rejected on the path. In slide coordinates the majority labels are listed by site, omitting the vacancy. Moving right along an adjacent edge flips the incoming majority bit. Moving left leaves the incoming majority bit unchanged. The long edge also swaps the last two majority slots. This coordinate derivation from the raw crossing is by hand. The code keeps both complementary bit frames. Their tags and observations agree. A refused move gives none. A request history ending in a legal state returns its final sensor answer. All prefixes are included by quantifying over words.
- [Lean report](lean.log) used 4.36.0, one worker, warnings as errors, standard axioms only. No lake builds, no native_decide. Existing compiled Obelisk.Recovery was loaded from the earlier read-only Lean environment. No prior heavy device proof was needed.

## Finite checks

[Native run](native.log) uses [native.py](native.py) and [geometry.py](geometry.py). It constructs transitions by applying (2a−b,a) modulo four to the actual pivot-first labels and normalizing to the frame representative. It adds one absorbing refusal state with its own answer. Core computes all future classes for twelve experiments. Each batch is replayed against the returned expected digest. For the fifteen repair cases, Local and v8 independently compute the number of supplemental labels, and Core checks binary repair widths against explicit within-fibre index probes. This prices arbitrary binary helper labels. The v8 d and turns inputs are a fixed auxiliary example. The observation and target cases enter through r and q. Each v8 payload digest was recomputed. [Inputs](replay/machines.in.json) · [Core state partitions](replay/machines.out.json) · [Repair outputs](replay/repairs.out.json) · [Configurations and names](replay/cases.json).

[Complete small-graph sweep](exhaustive.py) refines partitions to stability on transitions computed directly from the four labels. Independently, it computes blocks by recursively splitting at cut vertices, constructs the tree-coordinate mask at every position, compares the two partitions on every representative, checks the rank, and checks the least sensor count against a matching search. The fixed pivot for enumeration is the lower-numbered endpoint. Arbitrary permanent pivot assignments are covered by the written proof, not by this enumeration. Graphs are labelled. Each subset of edges is counted, including none. The sweep is Python. The twelve selected native runs are separate.

| Sites | Connected graphs | Sensor placements summed over graphs | Cases by rank, starting at zero |
|---:|---:|---:|---|
| 3 | 4 | 20 | 4, 16 |
| 4 | 38 | 624 | 38, 36, 550 |
| 5 | 728 | 55,248 | 728, 360, 2,195, 51,965 |

[Output](exhaustive.log). The earlier geometry.log is an initial subset check, with counts of 20, 624 and 9,435 direct transition cases. It is superseded by this sweep.

## Direct operator check

[operators.py](operators.py) uses the same raw transition tables and reconstructs the commutant without using the cut formula, Fourier action or quantum block prediction. The basis is the 40 relative configurations. For an unknown matrix entry (u,v), different answers or different legality force zero by commutation with the diagonal projections. Each commonly legal edge carries an entry to the entry at the two successors. Each partial permutation has its domain equal to its range. Thus these are precisely the commutation constraints. Remaining pair orbits give a basis of disjoint 0/1 matrices. The code verifies that each such matrix is symmetric, so this star-closed commutant is abelian. The finite-dimensional double commutant then has one full matrix block per minimal commutant projection.

For the end-sensed path the four orbit matrices represent the Klein group acting freely, giving four sign projectors of trace ten. For the triangle and tail their three matrices are I,P,Q with P²=I, PQ=Q and Q²=2(I+P). The projections (I−P)/2, (I+P+Q)/4 and (I+P−Q)/4 have traces 20,10,10. [Operator results](operators.log) include six controls. This finite calculation uses exact integers and is independent of the general proof beyond the choice of raw generators. A strict separation in the largest coherent block is a statement about the algebra generated by the physical partial permutations and sensors. The largest block is not a lower bound on simulating only the observed binary answers.

## Visualization and reproduction

The graph view moves a vacancy through all reachable permutations of four named tokens, without invoking the block formula to compute the rank. It takes connected components of observed token pairs and enumerates the loop action on even component subsets. A separate deletion test finds cut vertices. The cube is the three-dimensional Boolean assignment space at one fixed vacancy. Its lines flip one comparison. The length plot explicitly uses a base-two log scale. [Node checks](test.cjs) run under a mock DOM, not a browser rendering. They test 1,184 settings over six example graphs, the two-bank controls, sector sums, sample block orders and 61 size settings. [Results](view.log).

Run `bash replay.sh` here with the installed sibling tools. The [complete replay](passed.log) passed. Run `shasum -a 256 -c SHA256SUMS` to verify the listed files. All generated study files stay in this new directory. All other sources were used read-only.
