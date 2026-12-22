# Learning an installed subgroup from completion tests

This extends the [v7 restriction calculation](../../obelisk-v7/research/v7/convergence/audit/README.md) under a specified readout rule. Treat the class as C76 and grant an exact Boolean test for nonzero restriction. We have no procedure here to physically measure that bit or select C76 over zero.

The unknown installed subgroup projects onto W in V = F₂³. All 16 subspaces are allowed starts. Adding controls spanning U gives the answer [W + U = V]. Count a test with U = 0 as one query. In the named menu, a,b,c are the basis and U is spanned by any subset. The larger menu allows every subspace. Restricting the starts to named subsets would change the problem.

| Resource | Named menu | Every subspace |
|---|---:|---:|
| Fixed queries with fresh starts | 7 | 6 |
| Adaptive queries with fresh starts, worst case | 5 | 5 |
| Maximum different answer transcripts on one irreversible run, fixed deterministic strategy | 4 | 4 |
| Identical initial preparations needed with irreversible additions, worst case | 3 | 3 |

## Proof

For fixed queries enumerate subsets by increasing size from four, the binary information lower bound. Require 16 distinct answer rows. For adaptive tests split the candidate set on each nonconstant query, take the larger child depth, minimize over tests and add one. Singletons have depth zero. No first question splits 8 against 8. The possible yes counts are 1, 5, 11 and 16. This rules out depth four. [check.py](check.py) verifies the matching upper bound and both fixed minima with Python standard library only.

In dimension d each irreversible run follows nested cumulative additions. After yes all later answers are yes. Until yes the protocol follows a single path where only strict increases matter. The first yes can occur at one of at most d+1 ranks including zero and d. A complete flag attains this by choosing complementary suffixes of its basis as starts.

**Even adaptive protocols need at least d initial preparations in dimension d.** Follow the transcript for W = 0. A line L differs from zero only on a hyperplane missing L. Each run visits at most one hyperplane. Fewer than d hyperplanes have a nonzero common vector, whose line therefore mimics zero throughout, including all adaptive choices. This assumes only the stated bit and independent repeatable starts with no other readout.

In dimension three, use three runs starting from the same W. Read the initial bit once. Then test a followed by adjoining b, b followed by adjoining c, and c followed by adjoining a. These are exactly the seven informative named tests. The checker verifies separation, so three is sharp. The lower bound alone does not give sharpness in higher dimensions.

The new question is which allowed internal operation could preserve or restore the original installation while exposing the completion bit. A repeatable preparation here refers to a subgroup description. No copying of an arbitrary quantum state is assumed.
