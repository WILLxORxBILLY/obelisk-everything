# Shared stops across multiple observations

[Plan and Track](src/gaps.rs) · [Rust oracle](tests/gaps.rs) · [Lean](lean/Gaps.lean) · [test results](evidence/gaps.txt)

**The gap partition must include later uses of the same hidden stop.** Consider a prefix of length j ∈ {0,1,2} starting at site 0. Site 1 initially flips only for j=2. Condition on no flip. The surviving stops 0 and 1 now give exactly the same observed word. Reuse j with origin 1. The two survivors give opposite readings of site 1. Grouping by just the first observation would erase a future answer.

## A polynomial regime for weighted persistence

Supply b sorted observable sites and a finite menu of permitted uses. A use lists one or more origins. On each call it XORs a prefix of the **same** length j at every listed origin, allowing overlap. `draw` introduces a new j ∈ [0,L], applies a use and replaces the old remembered length. The supplied table of nonnegative weights can vary at each draw. `reuse` applies any declared use to the remembered j without drawing or charging it again. `keep` persists an intermediate conjunction and `ask` returns both sides. All coordinates are absolute. Operations outside the interface return None.

A site x at or after origin l flips just when j ≥ x−l+1. Put cuts at 0, L+1 and every such threshold within [1,L] for **every** declared site and origin. Consecutive cuts define half-open integer gaps. Any two j in one gap induce identical projected XOR masks at every use. The assertion survives repeated calls, overlapping origins, and tests between calls. Equality of the present visible word alone need not survive them. [Lean](lean/Gaps.lean) proves the threshold implication, equality of traces at all retained sites under any finite word of allowed uses, equality after testing those traces, and the local grouped sum. The partitions are sufficient and may be finer than necessary.

For a gap G retain two coefficients |G| and Σⱼ∈G wⱼ on draw. An incoming (count, mass) contributes

    (count × |G|, mass × Σⱼ∈G wⱼ)

to the XOR-translated bin with mode G. On reuse the coefficients are (1,1). On conditioning, zero the incompatible bins. On a new draw, sum contributions from all prior modes with the same projected output and new gap. By induction this gives the exact projected counts and masses for every permitted sequence. No individual stop has been enacted. Reconstructing the actual j, introducing a later undeclared probe, or charging a new j-dependent weight on reuse can require a finer record.

If S counts all origin occurrences, there are at most g = 1 + bS gaps. Uniform draws use gap sizes directly. Explicit weight tables take O(L+1) additions to sum. The logical table has at most (g+1)2^b bins. An explicit update needs at most (g+1)g 2^b bin contributions. The implementation uses the same reduced diagram and memoized addition as [Record](RECORDS.md). Each per-mode diagram and intermediate sum has O(2^b) nodes before sharing. Even a coarse pair-product bound per addition is polynomial when b is fixed or logarithmic in the input size. Include the cost of big integers, whose bit lengths grow with the number of draws and input weight bits. The implementation accepts up to 512 retained sites. The underlying span can be much larger.

This is a different tradeoff from the independent polynomial pairing/determinant result, which admits arbitrary observation width for final equality support and parity. Here exact weighting and persistent intermediate conditioning are tractable with bounded observation width. The full record also handles explicitly supplied finite-state dependencies. No unrestricted polynomial bound for arbitrary correlations or full-width weighted predicates follows.

## Operational checks

* On an overlapping family with duplicated origins, 729 intermediate questions agreed with the full exact backend including repeated draws and two persistent filters.
* Three sectors with 2,049 possible shared lengths, weights j mod 7 and a one-site shift on reuse required eight gaps. A 573-byte checkpoint sufficed. All 729 partial readings on six sites agreed with the weighted stop oracle.
* With 1,000,000,001 uniform shared lengths and five declared sites, three gaps suffice. After an intermediate filter and renewal the count was 1,000,000,001,000,000,000. This example uses closed-form counts without enumerating the lengths.
