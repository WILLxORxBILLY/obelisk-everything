# Exactly 27 raw comparisons for a first hit under a local promise

Ask a two-cut question. The environment may present an unchanged anonymous eight-port table or one visible hit. Earlier histories are arbitrary visible paths without immediate anonymous returns. Neither chart is supplied in advance, and their names are unrelated. Read any pair in either stable chart for one bit. On the branch where the two hidden charts are the [representatives](data/cube.json) C and B, how many bits certify that a first hit occurred between these cuts? Other answer branches may remain inconclusive. The adjacency promise is a test assumption and the no-return rule is precisely the extra chronological assumption discussed in [ONSET.md](ONSET.md).

**The exact cost is 27.** The same minimum identifies the ordered shapes C,B without any assumption about their past in the zero-or-one-hit model. This stronger observation alone cannot exclude B,C,B. There are precisely two optimal panels on the stated labels.

| Earlier reads | Later reads | Earlier unread mask | Later unread mask |
|---:|---:|---:|---:|
| 16 | 11 | 2022000 | 266548684 |
| 12 | 15 | 4185720 | 266482112 |

Bits number the 28 pairs lexicographically from zero in each separate chart. Both earlier panels read zeros within two four-sets. Both later panels contain a triangle of ones, for instance 0,1,6. Thus their answers contradict an unchanged table under every permutation. For each panel [pair.py](pair.py) searches for a permutation matching each of the 12,346 shapes to the specified entries on each side. There is no common shape and the only visible edge across the two resulting sets is C→B. This proves attainment, also allowing one shape-preserving hot act as an alternative.

## Lower certificate

A nonleaf source U with a visible edge U→V is a counterexample whenever both charts match. It admits a legal nonfirst path W,U,V with W different from V. All the lower tests use these alternatives alone, even if a real visible act is already promised. A smaller successful adaptive transcript would yield a smaller successful panel on this branch.

Let X and Y be unread masks, with sizes i,j. Restrict attention to panels costing at most 28, so i+j≥28. For any fixed X compute the post reads forced by all nonleaf alternatives matching the before chart and differing from B in at most one entry. A perfect match at B invalidates X. A one-bit mismatch forces that bit to be read. Do the dual calculation with Y fixed using one-bit changes to C and arbitrary compatible post shapes. The nonleaf test always applies to the source. [acquire.py](acquire.py) finds the shapes of the 56 one-bit mutants by explicit permutation search. [price.cpp](price.cpp) enumerates every labelling of the relevant shapes and takes the bitwise union of required readings over all submasks of the unread mask. After processing each bit the array covers all choices to delete the processed bits. The sentinel for a perfect match is bit 28.

Let m(i),n(j) denote the minimum forced counts at those unread sizes, taking 29 for infeasibility. Necessarily m(i)≤28−j and n(j)≤28−i. The [before](data/priceBefore.txt) and [after](data/priceAfter.txt) tables leave only (0,28), which already costs 28, or 12≤j≤17. Here each table lists unread size, minimum, multiplicity, an example unread mask and its forced mask. For 12≤j≤17 the complete [list](data/options.txt) of Y with at most j forced pre reads contains 1,082 entries.

For 1,042 of them the [certificate](data/certificate.json) packs disjoint pairs of further pre reads. Flipping just the two corresponding C entries leaves a nonleaf alternative with a post chart matching Y. At least one of each pair must be read. Witnesses include both hot directions to distinct neighbouring shapes and a labelling of the post chart. Their distinct degree and triangle signatures and every required entry are independently checked. Forced singles plus the disjoint pairs exceed j, ruling out cost at most 28.

For the remaining 40 choices there is room for at most one further pre read. Check all 68 resulting panels directly by partial isomorphism search against the quotient. [embed.cpp](embed.cpp) orders vertices by constraint count and recursively tries every unused label consistent with the assigned labels. Exactly two survive below 28. The full quotient was [independently checked](audit.cpp) by degree-based permutation search, orbit-stabilizer mass, pairwise distinctness within invariant buckets and simultaneous column and row addition for every successor.

This is exponential preprocessing. With m possible pairs, each subset transform uses 4·2^m bytes and m·2^(m−1) union updates. The two 1 GiB arrays are used sequentially. The charts are stable only within a cut. Apparatus, chart access, a guarantee of adjacency, temporal orientation and physical acquisition are additional resources. A passive change of expressions is outside the unchanged-table hypothesis.
