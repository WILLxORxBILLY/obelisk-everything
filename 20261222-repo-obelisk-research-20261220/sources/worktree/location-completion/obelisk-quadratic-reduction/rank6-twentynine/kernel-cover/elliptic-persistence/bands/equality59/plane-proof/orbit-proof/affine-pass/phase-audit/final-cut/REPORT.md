# Direct Walsh Join Theorem

For the 172 normalized deletion representatives at rank six, the direct integer enumeration gives 180 masks with at most 59 triples. All have 59. They split 120 and 60 under explicit symmetries. This is a computer-assisted result. The full join has not been kernel-certified.

## Why the phase ledger disappears

Write E for the elliptic sign with sum −8, R for the indicator of a normalized deletion set of size b, P for the added indicator supported on the 36 negatives. Then h = E + 2(P − R). Mass 10 forces |P| = b+9. At a nonzero probe i let p=WP(i), r=WR(i), e=E(i), where W is the unnormalized symplectic Walsh transform. The identities are

    Wh(i)   = −8e + 2(p−r)
    W(hE)(i) = −2(p+r).

The first follows by translating E by i. The second follows from hE = 1−2(P+R). The lower coefficient bound gives p ≥ −7+4e+r. On positive probes the nearest elliptic chart gives −2(p+r) ≤ 64−2(9+2b). On negative probes the twisted form is hyperbolic, so distance at least 28 gives −2(p+r) ≤ 8. Since p+r is odd, p+r ≥ −3 in the latter case. Combine these tests by taking their maximum.

Let j be the vector sum over P and R. The identity p+r = 9+2b−2 times the number of combined sites paired nontrivially with i implies that j vanishes exactly when p+r ≡ 9+2b modulo 4 at every probe. Equivalently Wh is 2 modulo 8 everywhere, since r ≡ b modulo 2. Shape.visibleShape gives j=0 precisely for b≠1 by nondegeneracy. No phase or affine key is selected.

## Exhaustion algorithm

Join.cpp splits the 36 sites in numerical order into two disjoint halves. Every subset has one decomposition. Generate both complete 18-bit powersets, store signed Walsh columns, and bucket the right side by size and vector sum. For each left half and deletion set, the right size is b+9 minus the left size. Its sum must equal the left sum XOR the deletion sum for b>1. For b=1 visit every other sum. These buckets are disjoint. The zero probe is automatically satisfied. At all other probes subtract the left column from the threshold and compare the right column in four groups of 16 signed bytes. Absolute thresholds are at most 31, and half columns have magnitude at most 18, so byte arithmetic is exact. Enumerate each nonorthogonal line once by x<y<x XOR y. Count lines fully contained in the positive mask.

| b | blocks | joined pairs | pass | ≤59 |
|---|---:|---:|---:|---:|
|1|1|250,215,280|4,008|120|
|2|2|18,775,484|74,927|60|
|4|7|252,739,200|110,931|0|
|6|34|2,957,948,664|376,006|0|
|8|128|17,194,986,050|361,498|0|
|Total|172|20,674,664,678|927,370|180|

The Python audit independently computes bucket cardinalities by adjoining one site at a time and recomputes scores as ordered pairs divided by six for every winner. It checks all deletion stabilizers along the paths. It does not replay rejected comparisons. The direct run uses the preexisting orbit representatives only. It never reads the channel table, phase list, affine matrix, or prior endpoints. The routing step uses the two proposed roots and tests exact set equality with the direct output.

## Independent reverse join

Cross.cpp repartitions the sites by alternating positions in descending order. It uses neighbor counts instead of Walsh columns. With u added neighbors and x deleted neighbors at probe i, the simultaneous upper bound is

    u ≤ min(8 − 2E(i) + x, (16 if E(i)=1 else 6+b) − x).

Eight parallel unsigned bytes with a spare high bit implement each comparison by subtraction. No borrow can escape a lane since each limit is initially at least 128 after bias, and the total neighbor count is at most 36. The code computes the score by ordered pairs divided by six. Every block agrees on the joined, passing and low counts. The two sorted lists of 180 masks agree exactly.

## Two-Value Volume Theorem

Put N equal to the set of 36 negatives and j equal to the XOR of the deletion vectors. Let k=b+9. For a character indexed by i, the signed generating polynomial of subsets of N is the product of (1+χᵢ(x)t) over x in N. At zero this is (1+t)^36. At nonzero i the character sum on N equals 4E(i), so there are either 16 or 20 negative factors. Write K(k) for the coefficient of t^k in (1+t)^20(1−t)^16. The other polynomial has coefficient (−1)^k K(k).

Averaging with χᵢ(j) isolates exactly the subsets of sum j by character orthogonality. For nonzero j the two character sums over positive nonzero and negative probes are −1−4E(j) and 4E(j). Consequently the bucket for odd k has size

    [C(36,k) − (1+8E(j))K(k)] / 64.

For even k and j nonzero the bucket has size [C(36,k) − K(k)] / 64. At b=1 take the complement of that bucket. Thus the entire prefilter volume depends only on b and the sign of the deletion sum. The nine distinct populations are in volumes.log. This calculation verifies cardinalities, not spectral exclusion.

## Lean verification boundary

Light.lean verifies the 180 bitwise routes and the integer threshold lemma. Score.lean generates all 336 lines in coordinates and verifies all scores. Split.lean checks distinctness, the total-vector test, and the two root spectra at the floor. These are standalone coordinate proofs. The actual paths are compositions of x ↦ x + B(x,z)z, which preserve B by bilinearity, alternation and characteristic two. Vanishing of the total vector is invariant under every additive bijection, separating the two classes.

The files Cut.lean, Direct.lean and Bridge.lean are unverified integration drafts. Repository-level imports were terminated by signal 9. Bridge.lean still requires Exhausted even if compiled. The command sh verify checks the standalone files and computational witnesses only. The first enumerator uses Apple Silicon NEON intrinsics. All writes belong in this directory.

## What the record forced

On this broader screen, even allowing a minimum coefficient above −14 and dropping the detailed phase tests, the computation returns exactly the two families. The longest witnessed path uses four shears. The roots are 7407482481299944765 and 7407501097667903037. The earlier Lean labelNine and uniqueness results distinguish the two roots.

## What it did NOT force

Checking every positive path cannot exclude an omitted mask. Neither a digest nor the pair count replaces a proof of negative coverage. The same deletion count can represent different masks. For example the first two distinct masks at b=1 in hits.tsv collide. The independent arithmetic calculation uses the already established normalized deletion reduction.

## Exact minimum repair

On these 180 records, the two deletion counts have fibres of sizes 120 and 60. The pigeonhole principle requires 120 symbols to recover identity. An index within each fibre suffices. This is seven binary bits. For the orbit target the two fibres are constant, hence zero auxiliary bits. Both Obelisk recovery and finite operators reproduced these minima. This conclusion concerns the recorded table.

## Next foundational reduction

The remaining negative certificate is a finite dominance exclusion problem. For each left column, reject the right columns below a threshold in any coordinate. A checked bitset intersection across probes can certify many exclusions at once. The required final condition is that every surviving pair scoring at most 59 reaches one of the verified paths. Only a proof of this condition or equivalent coverage discharges the global Lean goal.
