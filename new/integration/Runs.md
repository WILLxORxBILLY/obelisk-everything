# What a counterexample must change

## 1. What is forced

Two more of the six-history choices fail. The two left are a star with six leaves plus an isolated site, and two disjoint three-leaf stars. On **either** of those banks a counterexample must change more than the contents of duplicate-edge runs. Here is the precise unbounded exclusion.

In a word, keep all letters other than E and F. In every gap including both ends, retain only the **length parity** of its string of Es and Fs, counting an empty gap as even. Call this the reduced word. Equivalently identify F with E and contract successive EE pairs. For either surviving bank,

> If two words have the same reduced word and the same six separate lists, their full responses agree.

No bound on word length or one-probe promise enters the statement. The hypothesis on reduced words is additional. It is not legitimate to infer it from equal lists.

### Proof

Use the [signed-permutation description](Six.md). The two permutations agree at each corresponding gap boundary. Let p be their common placement and d the set of tokens on which the signs differ. For a set D write cut(D) for all target edges with exactly one endpoint in D. Then cut(d) is exactly the set of lists with a discrepancy in the running parity of F entries.

* In a gap the two tokens on sites 13 stay on those sites as an unordered set J. The change of d is either empty or J. Independently the common placement may exchange those two sites or stay put.
* At a common nonduplicate letter touching token pair K, the lists reporting that letter are cut(K). **None can belong to cut(d).** Indeed after deleting E and F, the identical ordered subsequences on each list have the same ordinal for this particular occurrence, since placements agree at corresponding boundaries. In the original equal lists the two prefixes immediately before that ordinal therefore have equal F parity. The placement now changes by the common transposition.
* Equality of the completed lists requires cut(d) empty at the end. A failure of response equality additionally requires d nonempty.

These necessary conditions form a finite reachability test. Begin immediately after a first nonzero change, at every placement with d equal to the pair on 13. Ignore returns to zero because the next departure is another allowed start. Explore toggling that pair, swapping it, and swapping other pairs subject to the cut test. This includes all gap operations by composition. Exhaustion in [pulsecheck.py](pulsecheck.py) gives [the following counts](logs/pulsecheck.txt).

| Bank | Visited nonzero states | Attained sizes of d | Nonzero state with empty cut |
|---|---:|---|---|
| 270 | 244,800 | 2, 4, 6 | None |
| 11 | 119,232 | 2, 4 | None |

Thus no forbidden endpoint is reachable. This is a written proof with a finite Python exhaustion. The state count is not a horizon on the histories.

## 2. What is supplied

The common reduced word is a condition on the **competing histories**, not an observed clock. The argument also works if separate silent commutations first bring the words to the same reduction, provided those commutations preserve each fired list. For example, if the two commands commute and no target fires on both at the point of exchange, they can be swapped without changing any list or the full response. A bare commutation can change a list that recorded both.

There are equal-list pairs with different reductions. Place the center of the six-leaf star at 1, a leaf at 3 and the isolated site at 4. Compare EBE with BEB. A channel seeing just E initially reports EB, one seeing just B reports BE, and the other channels report nothing. None sees both initially. The responses agree by the braid relation. Consequently the common reduction premise cannot simply be erased.

## 3. The minimum repair

The first search demanded literal EF blocks entering and leaving individual lists intact. Dropping that restriction while keeping gap length parity yielded the two new collisions below. Each line of each pair is a chronological word.

| Bank | Watched site pairs | First word | Second word |
|---|---|---|---|
| 271 | 13 37 27 47 57 67 | FEGCHFDHEFEAAFEGBGFE | GCHFEFDHEAFEAGFEBG |
| 2 | 13 37 26 46 56 68 | FEGCHBGFEBCHFEFGADEFAHDGHEF | GCHFEBGBCFEHFGEFADAHEFDGH |

The reachability test only proposes sign discrepancies. To recover names, match individual duplicate-edge occurrences by their ordinals on each list and assign one common name to each connected component of matches. This step is needed because a reachable abstract state alone need not lift to identical lists. [Candidate routes](logs/lift.txt) · [literal lifts](logs/slot.txt). Both pairs have opposite answers at the A-only column and E-only listener. An additional bit resolves each two-case collision. The [Lean checks](Six.lean) verify equality of the actual six lists and differing responses. [Native judgments](Six.obl) use the two additional ports only to read the answer.

## 4. The next irreducible reduction

There is also an exact criterion for any pair of arbitrary **unsigned** words (replace F by E without deleting anything). Require equal separate unsigned lists. Make a bipartite multigraph on the two sets of E occurrences, joining occurrences matched by their ordinals on any one of the six lists. At each vertex write the two initial tokens then on 13. A choice of E or F preserves list equality exactly when it is constant on each connected component. Placement never depends on that choice. The sign difference is the XOR of the vertex pairs in the components chosen for F. The permutations coincide by distinct signatures. Thus a counterexample exists exactly when some such pair of unsigned words has **one component with nonempty XOR**. It suffices to give just that component the F label. The XOR must be all eight sites for 270, or a nonempty union of the two stars for 11.

The open part is whether such a component can occur across genuinely different reductions. The single-word reachability calculation does not compare those orderings.
