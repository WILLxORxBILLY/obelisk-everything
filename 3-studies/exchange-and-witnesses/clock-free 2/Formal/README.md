# Lean verification of order and reversal

Each row is one possible run. Each test partitions the rows by agreement. The test names, the cell names and the positions of the tests can all be hidden. The row alignment across tests is retained. The proof uses every possible finite report word in the open-cell model.

## The Shared Bit Theorem

[The main statement](Circle.lean#L230) checks an exact equivalence for every window of `n+1` tests, for any injective ordering of the positions `0,…,n` within that window. Query each consecutive pair of tests in the proposed ordering. Is some block of the first partition disjoint from some block of the second? The answer is yes at every pair exactly when the ordering is the original order or its reversal. When there is only one test these coincide.

[Cross](Circle.lean#L216) expresses the opposite condition using only equality within each column. For every two runs, some run agrees with the first on test A and with the second on test B. This query survives separate renamings at each test.

* [The real map](Circle.lean#L10) uses units of one cell. Thus a turn is 18 and a step sends x to 9x modulo 18. Cell i is the open interval (i, i+1). Each tested coordinate must avoid the boundaries.
* [Pair realization](Circle.lean#L46) equates reachability at lag k to an integer condition. Some integer u between zero inclusive and 9^k exclusive satisfies (9^k i + u) mod 18 = j. [The arithmetic](Support.lean#L29) shows that all pairs occur from lag two onward. At lag one, j is in the lower half exactly when i is even.
* [Word realization](Circle.lean#L66) proves that every sequence satisfying those nearest-neighbor constraints occurs along a real trajectory. [Extension](Circle.lean#L114) verifies that any allowed pair at its specified positions extends to the whole window. [Coverage](Circle.lean#L190) verifies that every single cell occurs at every position.
* [Adjacency](Circle.lean#L168) and [path uniqueness](Support.lean#L93) give the reconstruction. The endpoints have no intrinsic first or last label.

## The Mirror Theorem

[The cell permutation](Support.lean#L130) exchanges 1 with 10, 3 with 12, 5 with 14 and 7 with 16, fixing the ten remaining cells. It exchanges the lower-half and evenness tests. [Reversing every word](Circle.lean#L96) and applying this same permutation gives another realizable word. Repeating the operation restores the original entries throughout the window. [Equality preservation](Circle.lean#L249) checks that two runs agree at a position exactly when their images agree at its mirror position. Even the complete anonymous equality table has this symmetry.

The generator, consecutive sampling and access to the support of all possible words are hypotheses. These results concern report support. They make no assumptions about a probability law and give no guarantee for a finite random sample. The proofs start with the 18-cell map. They do not derive the instrument, elapsed physical time or an external arrow of time.

## Replay

From this directory run against an existing build of the dependency checkout.

~~~sh
bash replay.sh /Users/will/Developer/obelisk-v6
~~~

The script copies the two source files into a temporary directory and rebuilds with Lean warnings treated as errors. [The saved log](check.log) records the dependency revision, Lean version, source hashes and 22 axiom reports. The reported dependencies are confined to `propext`, `Classical.choice` and `Quot.sound`. The proof uses no external computations.
