# What must follow?

[Native rival laws](Law.obl) · [Four profiles](Twin.obl) · [Lean](Probe.lean) · [Axioms](Lean.log) · [Core](Core.out.json) · [Census](census.log) · [32 definitions](../substrate-29078/Words.md) · [Complexity](../substrate-29078/Complexity.md)

## The earlier interface

In [Return](../generated-29078/Return.obl), the two rows are (p,E,Y) = (C,C,C) and (B,C,0). C=turn(B,A). The next contact is between w and E. Keep the very same last two turns n=turn(w,E), p′=turn(B,n). Use w=turn(Y,L). The retained B and returned C also generate A=turn(C,B), so neither choice of L needs a new port.

| L | w at p=C,B | n at p=C,B | p′ at p=C,B |
|---|---|---|---|
| A | B,A | A,B | C,B |
| B | A,B | B,A | B,C |

The input to w varies with Y in both implementations. Both contacts compare positively with E and both returned maps are permutations, hence preserve every initial distinction at every known finite delay. With a fixed law the inverse decodes it. With arbitrary unrecorded changes of law the same next profile can have two predecessors. Retaining the XOR of the swap decisions suffices across any length. It is necessary whenever both parities occur for one endpoint with different starting inputs. In particular the two permutations commute. A test comparing the orders of these two permutations sees zero disagreement despite different single-step effects.

The evaluator derives both histories and tries both possible positive w values independently per row. In row order AA, AB, BA, BB for the two L choices, separated returns have mask 1001. Requiring positive comparison of p with p′ gives 0001. This second comparison is extra. [Core jobs](Core.in.json) ask for w and p′ from Y, Y from p′, w from a constant, then Y from p′ separately within each law. Targets are equality classes encoded by first occurrence. The extra law probe is an audit variable identifying the two implementations. It is absent from each implementation.

## Positive contact on the retained profile

Write b for alternating binary comparison. A positive turn on x returning y has actor x⊕y, since y=x⊕a. Thus any distinct positive pair x,y closed under a direct positive turn forces the other member and its actor. On {B,C} that actor is A. On {A,B,C} the two cyclic permutations are both positive, bijective and preserve all pairwise comparisons. Neither direction is forced. If only a fixed oriented input is allowed, one can implement either direction by composing the two transvections in opposite orders.

For an explicitly listed finite set S of distinguishable profiles with no extra storage, every positive reversible continuation is exactly a permutation f with b(x,f(x))=1 for every x. Use actor x⊕f(x). In the bipartite source/output graph these permutations are perfect matchings. Given one, a selected edge is free precisely if it lies on an alternating cycle. Flipping the cycle realizes the rival. Conversely the symmetric difference with any rival decomposes into alternating cycles. No matching means infeasible. This proves a polynomial decision procedure on the explicit graph. Augment a matching along paths until no increase is possible (a larger matching would give an augmenting path by the same decomposition), then test reachability with matched and unmatched edges directed oppositely. O(n³) suffices using at most n augmentations and n graph searches after building the table.

## One actor across profiles

Assume a nonempty S and one viable actor a, meaning b(x,a)=1 and x⊕a belongs to S for every x in S. Translation by a squares to identity. For every z in S,

    b(z,x⊕a) = b(z,x) XOR 1.

All viable actors therefore agree on the next internal comparison vector. Let H be the intersection of the translation periods of S with the orthogonal complement of its span. Then the complete set of viable actors is a⊕H. Subtract the two positivity equations and compose the two translations to obtain membership in H. Conversely any such difference preserves positivity and closure. [Lean](Probe.lean) proves both directions and uniqueness for arbitrary binary spaces satisfying the imported pairing assumptions.

For more than two profiles any viable common actor also yields a different reversible continuation if actors may vary. Pick two translation pairs x,x⊕a and y,y⊕a. Exactly one of y,y⊕a compares positively with x. Call it t. Then x⊕a compares positively with t⊕a by bilinearity and the two positive contacts with a. Replace both original pairs by x,t and x⊕a,t⊕a. Every profile remains distinguishable. This proves why uniqueness under a common actor can disappear once that restriction is removed.

![Two possible pairings](Figure.svg)

In [Twin](Twin.obl) the live set is A,B,A⊕R,B⊕R with b(A,B)=b(R,S)=1 and other distinct basis comparisons zero. C and C⊕R both work. Internal comparisons cannot distinguish them across any number of these turns. Probe S separates them immediately. The stronger statement holds for all internally generated comparisons using other, turn and produce within the span. Addition descends modulo the radical, comparison is invariant there and the other two operations are defined from them. External probes, literal profile equality or named private states change the question.

## Remove the common actor but retain its observable consequence

Group profiles by their internal comparison rows r. A reversible continuation complementing every row exists iff each r and its complement have equal multiplicity m. Each direction chooses a bijection independently. The count is the product of (m!)² over unordered complementary pairs. Such a continuation is positive by taking z=x. It is unique exactly when every occupied row occurs once and has its complement. This is weaker than a common actor as a prescription. It is stronger than preservation alone. [Census](census.py) tests all 32,767 nonempty subsets of the 15 nonzero four-dimensional profiles for the common-actor theorem, and separately enumerates permutations on four examples. On A,B,A⊕R,B⊕R,A⊕S,B⊕S there are 20 positive permutations, one complementing every row.

Given explicit d-bit profiles and a comparison matrix, candidates for a common actor have form x₀⊕y for fixed x₀ in S and y in S. Testing n candidates costs O(n²d²) bit operations with precomputed sorted membership adding O(n² d log n), or deterministic trie lookup O(d) each. A list of n profiles can itself be exponential in d. No claim about succinct input or P versus NP follows. For a fixed law a permutation preserves Shannon entropy for every supplied distribution. The hidden actor choice needs log₂|H| bits at fixed width since H is a binary subspace. This is a count, independent of a probability assumption.

## Dependencies and limits

[Selected actual session excerpts](sources.json) are a term search across the 20 mapped segments, including 01a29078 lines 11697, 12259, 12683, 13129, 13349, 01a29199 line 8571, 01a283f2 segment 2 line 7638, 01a2826c line 49946. Search coverage is not a complete reread. [Source selector](sources.py). The [return study](../force-return-29199/Read.md) fixes a positive return requirement. [Handoff](../fourth-moment-all-n/recurrent-handoff/Theorem.md) constructs a unique legal move on a specific scaffold. [Recursive curvature](../../../ArkenOS/obelisk-v7-ship/palomar/.work/recursive-curvature/Recursive.lean#L82) tests whether doing a named move must leave a receipt. [Backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md) separates exchange histories from calibration. No gravitational equation is inferred here.

The 32-word register distinguishes model, port, line, case, word, bit and read from compare, other, change, branch, turn, braid and produce. Here the two histories use turn, produce and other. No branch or braid is required to choose a law. Witness, compose, compile and enact concern construction or execution. Covers, force, switch, perp, cancel, derive, reuse and reversible distinguish the judgment being asked. Build, encode, decide and perp_inf have separate cost or domain assumptions. Prove and refute check stated judgments. See the linked exact register for definitions. Only the tokens in the two program files were executed for these tests. The Lean proofs are separate from the evaluator runs.

Reproduce from this directory with python3 -B testlaw.py and python3 -B census.py. For Lean source ../witness-29078/env.sh then run lean -j1 -DwarningAsError=true Probe.lean. Core replay checks its receipt. No build required.
