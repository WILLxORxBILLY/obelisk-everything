# The cost of losing the pair

**Obelisk · December 12, 2026 · Mathematical note**

How much does it matter that two readings belong to the same pair of objects? Measure this by the largest possible difference in the fraction of equal pairs between two populations with exactly the observed records. Call this difference the **ambiguity**. It lies between 0 and 1. Under absolute error the best worst-case error is half the ambiguity, by reporting the midpoint of the possible range.

## The smallest example

Use the [four-charge comparison](/Users/will/Developer/obelisk-v6-wt/shared-probe/Charge.lean) and hold the first probe at zero. Use two independent binary comparisons as coordinates for the second probe. A row is matched exactly when its two responses are both zero.

| Population | Row 1 | Row 2 | Fraction matched |
|---|---|---|---:|
| A | 00 | 11 | 1/2 |
| B | 01 | 10 | 0 |

Both columns separately give one zero and one one in each population. With row identity, keep one bit saying whether the first comparison agreed and combine it with the second. Without row identity the third question, the XOR of the first two, distinguishes the populations. [Rate.lean](/Users/will/Developer/obelisk-v6-wt/shared-probe/Rate.lean) establishes when the match count is identifiable for the single cell.

## The Pooled Ambiguity Theorem

Take n ≥ 1 independent copies of the charge coordinates. Independence here means the coordinates are freely specified. The **distribution** of pairs may be arbitrary. Write q = 2ⁿ. A profile belongs to a 2n-dimensional binary space V, with nondegenerate alternating comparison B given by the sum of the cell comparisons. A question x returns B(x,p) on profile p. The two profiles p and r match if d = p+r vanishes.

One setting on both sides reads all n basis bits of a maximal commuting subspace L. The full histogram retains the two n-bit response vectors together within that setting. No row labels link different settings. Every setting is evaluated on the same population. The rules assume stable classical profiles with preassigned answers. They do not license repeated incompatible measurements of one unknown quantum state. Setting-dependent populations can defeat inference even in one cell, as [Selection.lean](/Users/will/Developer/obelisk-v6-wt/shared-probe/Selection.lean) shows.

Use a fixed family of q+1 settings partitioning the nonzero questions. This familiar Pauli partition is described by [Lawrence, Brukner and Zeilinger](https://arxiv.org/abs/quant-ph/0104012). For an explicit construction identify V with pairs over the field of q elements using the alternating form B((a,b),(c,d)) = Tr(ad+bc), where Tr is the field trace to the binary field. Take all lines (a,ta) and the vertical line (0,a). Each has n binary dimensions, equals its own orthogonal complement, and meets any other only at zero. Choosing dual bases for the trace pairing gives the original cell form.

**Claim.** For any k settings from that partition the largest ambiguity over all finite populations is

| Settings observed | Largest possible difference in match fraction |
|---|---:|
| 1 ≤ k ≤ q | 1/k |
| k = q+1 | 0 |

## The Persistent Pair Theorem

If the row association survives across two distinct settings, the ambiguity is zero. A sequential detector needs just the first setting’s one-bit agreement flag alongside the second reading, assuming the same pair is presented again. A detector with no retained state sees the second setting alone, which misses every nonzero difference in its own subspace. The bit does not pay for storing or routing the pair itself.

### Proof of the pooled ambiguity bound

In setting L, the responses agree iff d belongs to L. A match passes every setting. A nonmatch passes exactly one setting in the full partition. Write aᵢ for agreement rates and m for the true fraction matched. For k chosen settings,

    k m ≤ sum aᵢ ≤ 1 + (k−1)m,     m ≤ min aᵢ.

If the same records permit match fractions m_high and m_low, then k m_high ≤ 1 + (k−1)m_low. Subtraction gives a gap at most 1/k. With all q+1 settings every nonmatch contributes exactly once, so

    m = (sum aᵢ − 1)/q.

### Attainment even for full two-sided histograms

For k ≤ q, choose an omitted line U. In each construction take p independently uniform and set r = p+d. Uniform draws can be realized by repeating finite rows with equal multiplicity.

* In population A choose one measured line uniformly and d uniformly among its nonzero members. No pair matches.
* In population B set d = 0 with probability 1/k. Otherwise choose d uniformly among the nonzero members of U. Exactly 1/k of the pairs match.

For each measured line L the difference of responses is zero with probability 1/k in both populations. Its remaining mass is uniform on nonzero n-bit vectors. Indeed, the response map restricted to any other line is a bijection, since its kernel there is zero. The first response is uniform independent of that difference. Thus both complete histograms coincide. This bound is for the specified partition. It does not optimize partial menus over all possible families.

## The Parallel Coverage Theorem

Exact recovery requires at least q+1 parallel settings even if the family can be redesigned.

If some nonzero question x is uncovered, use differences d drawn uniformly on B(x,d)=0 versus B(x,d)=1, again with p independent uniform. In each measured setting the extra functional B(x,·) is independent of its basis functionals. Every measured histogram therefore agrees, yet only the first population contains matches. Covering all q²−1 nonzero questions requires at least (q²−1)/(q−1) settings. The partition attains this. The bound assumes the same setting on both sides and exact histograms. It says nothing about the sample size needed for approximate estimation.

## The Misplaced Rows Theorem

Suppose the detector retains two columns of agreement bits from complementary settings. At most b out of N entries of the second column have changed row by a permutation. The worst possible difference in **match counts** between two explanations of the same observed columns is exactly

    min(floor(N/2), 2 floor(b/2)).

A permutation changes equally many zeros to ones as ones to zeros. Any single correction can change the overlap of ones by at most floor(b/2). The fixed column totals also limit the overlap range to floor(N/2). For attainment put h equal to the displayed minimum. Use N rows with the first column one on the first h rows only. Consider second columns with h ones either on the first h rows or on the next h rows. Their true overlaps are h and zero. An observed column halfway between them, rounded to a whole number of swaps, is within ceil(h/2) swaps of each. Each costs at most b moved entries. Every pair of agreement bits is realizable because the two response maps together form a bijection on differences.

For 100 rows and a budget of 10 misplaced entries the worst gap is 10 matches. The sharp worst-case absolute estimation error is five percentage points. Losing row associations entirely permits a gap of 50 matches.

## Checks and research question

[Python enumeration](check.py) · [Results](checks.txt). The calculation tests all 546 nonempty proper menus in the displayed partitions through three cells, comparing full joint histograms. It exhausts the two-column relinking problem through nine rows, using permutation symmetry. The general claims above are written deductions. No Lean replay or novelty determination is claimed.

The next operational question is what it costs to preserve the association physically. Under a common budget for storage, routing and detector use, compare a device that can revisit the same pair with one that draws fresh pairs. Freeze the error tolerance before comparing them. The cost of exact identification can grow exponentially while approximate estimation stays inexpensive.

## The Random Setting Theorem

Sample a uniformly random setting independently for each fresh pair from a fixed population. Its agreement probability is (1+qm)/(q+1). Invert this affine function on the sample mean. For N independent trials the resulting unbiased estimate has standard deviation at most (q+1)/(2q√N). This bound needs no long-lived pair and holds at every n. The real issue is which decisions require exact identification and which tolerate that sampling error.
