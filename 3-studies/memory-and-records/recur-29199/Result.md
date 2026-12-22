# Recovering recurring questions from the effects of composition

[Interactive graph](index.html) · [Anonymous input](graph.json) · [Decoder](decode.py) · [Lean](Probe.lean) · [Reproduction](run.sh)

## Input and distinction from previous results

The [previous decoder](../identity-29199/Result.md) received an encounter-by-question matrix with stable column tokens. The [earlier composition](../joint-29199/Result.md) supplied a commutative operation on histories. Its doubles are retained structures (P,∅). On these idempotents composition gives the partition join, with larger elements coarser. The [shared identity criterion](../Obelisk-Identity-Arrow/Identity.lean) and [hidden protocol theorem](../participation-trace/invariant/kernel/SLOT.md) require testing actual collisions of the record. The [recurrence countermodel](../recurrence-audit-3e80/Proof.md) warns that observing profiles need not identify actual coupling.

Use a finite ground set of unknown size n≥5. Admit all retained structures one rank below the maximal proper elements. These are precisely partitions into three nonempty blocks since each cover merges two blocks. The input consists of one vertex for each such encounter and, for each distinct pair, one bit saying whether their composition is strictly below the single-block top. The top itself is characterized by absorption within the retained algebra. No block memberships, cut tokens, participant names, side names, triple queries, ordering, counts of blocks per shore or metrics are decoder inputs. Complete availability and comparability of this layer are assumptions. The code accepts just an adjacency list. It is a reconstruction under the stated promise, not a general validator for corrupted inputs.

There is also a variant with independently permuted row and column batches of the same complete types. Supply the old log multiplicity d(P,Q)=n−|P|−|Q|+|P∨Q|. At this layer the possible scores are n−3 for identical, n−4 for distinct adjacent and n−5 for distinct nonadjacent. Each row's unique maximum aligns the roles without a diagonal label. The next smaller score provides the graph. In the one-bit graph variant vertex incidence is supplied directly. Duplicate instances of the same type are observationally interchangeable.

## The theorem

For n≥5 the unlabeled graph determines the n structural positions, all 2^(n−1)−1 binary questions modulo complement and exactly which three questions each encounter carries, up to a simultaneous permutation of positions.

**1. What an edge means.** A three-block partition refines precisely three nontrivial two-block cuts, one for each isolated block. Two distinct encounters cannot share two cuts. Two distinct binary cuts already have at least three common-refinement cells, so an encounter refining both must equal that refinement. Consequently two distinct encounters compose below top exactly when they share one cut. Their product then is that cut. This interpretation is proved using the hidden model. The graph supplies only the yes/no verdict.

**2. Detect the pairs of individual positions.** A cut with shore sizes k and n−k occurs in

    s(k) = 2^(k−1) + 2^(n−k−1) − 2

encounters, by splitting either shore. An encounter with block sizes a,b,c has degree

    s(a)+s(b)+s(c)−3.

The three neighbor families are disjoint. The function s has strictly increasing first differences. Transfer one element from a smaller nonsingleton block to a largest block. The sum strictly increases. Iterating proves that the maximum-degree vertices have exactly sizes (1,1,n−2).

For n≥5 those vertices are the two-element subsets of the hidden set. Two are adjacent just when they share an element. Disjoint pairs cannot give complementary two-element shores in this range. Any three pairwise touching distinct pairs either share one point or make a triangle. No fourth pair touches all three edges of a triangle. Thus the maximal cliques of size at least four in this induced graph are exactly the n families through single positions, each of size n−1. The decoder enumerates touching triples and their common closed neighborhoods. These families are the recovered individual positions.

**3. Extend a position to its full incidence.** For a recovered position x take all encounters touching or equal to every pair vertex through x. Every encounter carrying the singleton cut x qualifies. If an encounter lacks it, each of its three cuts can match at most one pair vertex through x, because those pair vertices share only x. There are at least four. Thus the test is exact. Lean checks the disjunction step of this argument in anchor.

**4. Reconstruct all questions by forced completion.** Let A,B be the recovered occurrence sets of two cuts that meet at an encounter e. Their intersection is just e. The third cut at e has occurrence set

    {e} ∪ (N(e) minus (A ∪ B)).

Every neighbor meets e in exactly one of its three cuts. This proves the formula and [Lean third](Probe.lean) checks it. Start with singleton cuts. Given a nonempty subset already constructed and an outside singleton leaving a nonempty remainder, the three parts form exactly one encounter. Its third cut isolates the enlarged subset. Induction generates every proper nonempty subset, with complements identified. No source names appear in this procedure.

**5. Recurrence.** Each cut has at least two encounters and each pair shares at most one cut. Distinct cuts therefore have distinct occurrence sets. Lean recur uses the frozen Obelisk fibre criterion for this step. An adjacent pair supplies an occurrence of its one shared question. Two such occurrences denote the same question exactly when the algorithm assigns them the same occurrence set. Inside any one encounter this partitions its neighbors into three groups, with no initial ordering. The decoder does not assign names to physically indistinguishable local slots. These conclusions imply the graph automorphism group is exactly the permutations of the n positions. Every permutation acts, and fixing all reconstructed positions fixes every cut and every encounter.

## Composing the two studies

Each cut can be produced by joining any two distinct encounters assigned to its occurrence set. This is a synthesis operation, not an extra labeled cut oracle. To read an unknown reduced pair as in the previous study, join the synthesized cut to both sides and test whether the ambiguity exceeds its baseline. The previous access to reduced representatives or a minimum over visible continuations is still required for that target. At n=5 the [audit](audit.py) produced all 15 cut tests and separated the 142 ordered reduced pairs into precisely the 97 exchange orbits. Pairwise symmetric tests cannot name a preferred side.

A stronger separation is possible when the unknown input itself is a new cut. Against a three-block encounter the result survives precisely for its three carried cuts. On five positions there are 15 possibilities. Seven fixed tests suffice [witness](fresh-cases.json). For m tests at most one word is all zero and at most m are unit words. Counting ones gives 3m≥2(15−1)−m, hence m≥7. In an adaptive test the first four no answers leave at least three candidates, requiring two further bits. The [attaining tree](fresh-tree.json) has depth six. This counts comparisons after the calibration graph exists.

## The exceptional four-position case

Six encounters correspond to the edges of a tetrahedron. Disjoint edges induce the same complementary cut, so all six encounters touch one another. The graph is complete. The four singleton occurrence sets are the four stars of the tetrahedron. Permuting the six encounter addresses gives 6!/4!=30 possible families, since a permutation preserving the family acts exactly as a permutation of four vertices. This is a collision at fixed observed addresses. The abstract unlabeled shape by itself is of course unique.

Allow a test on three distinct encounters asking whether their joint composition stays below top. Exactly the four stars answer yes. Each remaining pair of opposite edges supplies a complementary two-element split. On the 30 candidates and all 20 possible triples, [exhaustive search](four.py) gives ten fixed or seven adaptive tests. For fixed lists it checks every subset from the five-bit information bound to the first separating set. For adaptive lists the value at candidate set C is zero at a singleton and otherwise one plus the minimum over splitting tests of the larger child value. The only pruning uses the binary information bound for the larger child. The [certificate](four.json) stores the separating list, candidates and optimal decision tree. The .obl source implements the selected branches with binary gates. Frozen Core accepts up to twelve candidate probes in a finite repair call, so it verifies the selected ten-column family and the seven adaptive transcript positions. The global comparison against all twenty tests comes from the separate search.

At n=3 the single encounter carries all three singleton distinctions with identical incidence. At n<3 the calibration layer is empty. The n≥5 threshold concerns this particular input family.

## What cannot be removed by this argument

For five positions compare ADE|B|C to ACE|B|D and to ABC|D|E. The first comparison retains B, the second collapses. All three encounters have identical individual score histograms by permutation symmetry. Local reports stripped of interaction incidence cannot determine this distinction. Even the full graph does not tell which physical copy supplied identical effects or how two separately permuted sessions correspond without a common interaction. The result relocates persistence to joint consequences with identifiable endpoints. It does not derive enactment or access from existence alone.

## Checks

[Graph tests](checks.log) use three shuffled presentations at each size 5…8 and compare every incidence against the withheld ground truth. [Two-axis tests](match.log) independently permute rows and columns four times per size 5…7. [Native checks](native.log) and [Lean dependencies](lean.log) have separate scopes. The [viewer](index.html) reads only the five-position graph in its reconstruction. Its four-position control additionally receives the candidate frames. [Mock DOM checks](view.log) compare against Python and exercise the controls. Run bash run.sh here with the existing toolchains. No global novelty claim.
