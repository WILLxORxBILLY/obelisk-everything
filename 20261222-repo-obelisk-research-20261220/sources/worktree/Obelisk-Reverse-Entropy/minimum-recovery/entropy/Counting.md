# Why the logarithm appears

**Count the different arrangements that a record of otherness can distinguish.** Then count the binary answers needed to specify one arrangement exactly. These are two different counts. Inverting the second produces the logarithm.

## What is kept

There are N distinguishable positions. Each carries one of two possible answers. Keep every pairwise same/different comparison. Erase the answer names. The class sizes a and b are fixed for the family of records being encoded, with a+b=N.

Pick any one position. Its comparisons to all other positions recover the partition. Giving the anchor either name produces the two possible absolute assignments. This is the [relative-only result](../../forcing/RecoveryForcing.lean#L121). It requires no ordering or distance between positions.

Put C = choose(N,a). Each subset of a positions defines a comparison record. Two subsets give the same record exactly when equal or complementary. Hence for N positive the number M of distinct comparison records is

- C when a and b differ, since only one of the complementary subsets has size a.
- C/2 when a and b agree, since both complements have size a.

This counts arrangements of the positions, with the answer names erased. Erasing position identities as well would leave only the unordered counts.

## The operational choice

Require a lossless, fixed-length binary description of **any** one of the M records. No probabilities are assigned to the records. With d bits we can give distinct descriptions to at most 2ᵈ records. Conversely we can enumerate them and send the binary index. The exact minimum is the least integer d such that 2ᵈ ≥ M.

Only now introduce log₂, the inverse of doubling. This is the binary storage argument behind [Shannon's choice of units](https://people.math.harvard.edu/~ctm/home/text/others/shannon/entropy/entropy.pdf). The minimum is ⌈log₂ M⌉. The cost allows any binary encoding of the whole record. Restricting each query to a literal comparison of two original positions gives a different problem.

## Why the weighted logarithms appear

Take a,b positive. Expand Nᴺ = (a+b)ᴺ. Its term at k is Tₖ = choose(N,k) aᵏ bᴺ⁻ᵏ. These are counts. Among N possible symbols, mark a of one kind and b of the other. Tₖ counts strings with k symbols from the first kind.

The largest term occurs at k = a. For consecutive terms,

    Tₖ₊₁/Tₖ = (N−k)a / ((k+1)b).

This is greater than one before a and less than one from a onward. So

    C aᵃ bᵇ ≤ Nᴺ ≤ (N+1) C aᵃ bᵇ.

Inverting doubling and dividing by N leaves the leading term

    [N log₂ N − a log₂ a − b log₂ b] / N
      = −p log₂ p − (1−p) log₂(1−p),    p = a/N.

The weights in Shannon's formula came from the exponents a and b. No entropy functional, chain rule, independent-source law or quantum measurement postulate was assumed. This is a binary [method-of-types](https://home.ttic.edu/~madhurt/courses/infotheory2021/l7.pdf) argument with the name-erasure count included.

Call that expression h₂(p). Because M ≤ C ≤ 2M, the minimum description length obeys

    N h₂(p) − log₂(N+1) − 1 ≤ d ≤ N h₂(p) + 1.

[Count.lean](Count.lean) proves the peak, integer inequalities and the finite log bounds, using natural logs and multiplying bit counts by ln 2. Its depth theorem assumes the two bounds on M supplied by the partition proof above. Dividing through by N and taking the limit gives d/N → h₂(p) along any sequence of proportions approaching p, by continuity. The two constant records give a single unnamed arrangement and zero cost. The combinatorial partition argument and limit are written proofs.

## Obelisk's fold

On a binary fold the disagreement fraction over all ordered pairs is q = 2ab/N². It determines the smaller frequency as (1−√(1−2q))/2. Consequently the limiting rate can be read entirely from the comparison fraction. The exact rate is maximal at the balanced split, where the sign record is orthogonal to the constant record. The earlier [tree proof](Entropy.lean#L114) adds the local costs weighted by the masses reaching the splits.

The count also extends directly to fixed finite alphabets. With k nonempty classes the named count is N! divided by the product of the class factorials. Forgetting class names divides this by at most k!. Split one class at a time and apply the binary bound to each successive binomial factor. The leading terms telescope to N log₂ N minus the sum of nᵢ log₂ nᵢ. The total correction is bounded by (k−1) log₂(N+1) + log₂(k!) + 1 bits. For fixed k the same per-position limit gives the full finite Shannon functional.

**Scope.** This measures storage for every arrangement with the prescribed counts. An additional rule restricting the possible arrangements can reduce the rate, even to zero for one known pattern. Orthogonality alone specifies a maximum. Exact binary identification specifies the quantity to be maximized.

[Lean output](count.log) · [Integer checks](counts.txt) · [Source](count.py). Run `bash count.sh` and `python3 count.py` here against the sibling v6 checkout. The counting proof imports only Mathlib.
