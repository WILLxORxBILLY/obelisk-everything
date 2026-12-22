# COPY changes the growth law

COPY asks how large a calibrated quantum realization must be to meet a menu of simultaneous requirements. Call that price β(S). The realized experiment, the predictor of its price, and a physical machine that updates that prediction reversibly are three different systems. This distinction lets us apply P036, J064, B013 and the new partial-readout recurrence to X012 without equating their resources.

## The concrete answer

Keep all 15 triples of the [two-cell contract](../../../universal-record/Contract.md) available for future addition. Every one of the 32,768 starting menus is allowed. A letter adds one chosen triple by union. Repetition is legal. From one initialized machine ask only for the current optimum β at any chosen stop from zero through T. The permissible answers are 4, 8 and 16. At each horizon optimize the machine anew. A single permutation, or a single unitary, implements each letter without discarded memory. These reversible implementation conditions are added here. COPY itself allows redesign of the device being priced.

| Allowed additions T | Exact forecast classes | Minimum reversible states or dimensions | Binary capacity |
|---:|---:|---:|---:|
| 0 | 3 | 3 | 2 |
| 1 | 475 | 572 | 10 |
| 2 | 11,285 | 17,047 | 15 |
| 3 | 22,417 | 59,604 | 16 |
| 4 | 23,698 | 128,825 | 17 |
| 5 | 23,713 | 265,345 | 19 |
| 8 | 23,713 | 2,183,441 | 22 |
| 12 | 23,713 | 32,658,322 | 25 |
| 20 | 23,713 | 3,219,740,635 | 32 |

The second column belongs to X012. The third and fourth are computed here. The full finite-horizon sequence through 20 is in [copy-result.json](../../copy-result.json). The count at 20 is a dimension implied by the constructive recursion. No billion-state array was allocated. The binary capacity is the ceiling of log₂ dimension. It is neither an entropy measurement nor the size of the original quantum implementation.

**In the limit the exact minimum is eventually a polynomial with leading term (286 / 11!) T¹¹.** Equivalently, the capacity in bits is 11 log₂ T + O(1). The initial near-doubling is misleading.

## Why a polynomial appears

Let U be finite, β any finite-valued function of subsets, and allow one-element additions. Define the future closure of S to be all t such that adding t changes no price after any common addition. Two menus have identical cost futures precisely when their closures coincide. In one direction test every T, then T with t added. In the other, add the free members of each closure one at a time, using previously added members as context. Consequently each class has a largest representative, the union of its members. Its transition for a is the closure of adding a. This is X012's theorem. It requires the full addition grammar.

Work on the stable classes, ordered by inclusion of those representatives. Each addition is extensive and idempotent. A strict arrow goes upward and its destination is fixed by the same letter. Every class is reached from the empty closure. For full-class readout the reversible slot recursion therefore simplifies to

    m₀(y) = 1
    mₜ₊₁(y) − mₜ(y) = maxₐ Σ mₜ(x) over strict predecessors x with a(x)=y.

Indeed a letter with any predecessor of y also fixes y. A letter without a predecessor contributes zero to the original demand. The identity demand preserves the old slots. For each y let h(y) be the longest path of strict arrows ending at y. Give the bottom weight w=1. For any other y put

    w(y) = maxₐ Σ w(x) over a(x)=y with h(x)=h(y)−1.

By induction, mₜ(y) is eventually polynomial of degree h(y), with leading coefficient w(y)/h(y)!. At height zero the count is constant. A finite maximum of eventual polynomials eventually agrees with one of them, since each pair has eventually fixed order. The highest-degree predecessor terms have positive coefficients, and the maximum selects their greatest sum. Discrete summation raises degree by one and divides the leading coefficient by the new degree. This proves the induction.

The top class is unique and has strictly greater height than any other class, since every other class has a strict path to the top. Thus its term gives the total's leading coefficient. Now return to reporting **only β**. If d is the forecast stabilization depth, the first T−d layers run on the stable quotient. The last d layers use finite maxima and sums of those polynomial counts, hence still give an eventual polynomial. The full-cost bounds F(T−d) ≤ D(T) ≤ F(T) in [Reversible.md](Reversible.md) have the same leading coefficient. This proves the formula for partial readout too.

## Certificate for height and leading coefficient

The number of classes at successive heights, from zero through eleven, is

    1, 15, 105, 455, 1365, 3003, 4995, 6240, 5325, 2050, 158, 1.

A longest strict path adds triples 1, 3, 4, 5, 6, 7, 9, 10, 11, 12, 2 in the supplied numbering. The resulting closed masks, starting at the empty one, are

    0, 1, 5, 13, 29, 61, 125, 381, 893, 1917, 3965, 32767.

The top weight is 286. [First implementation](../../copy_capacity.py) computes future classes by forward refinement, then the weight by increasing height and the exact capacity by directly pushing demands to their destinations. [Second implementation](../../independent.py) starts with all free bits at the top, intersects over supersets while rejecting locally price-changing additions, and builds strict incoming lists. It separately computes the truncated forecasts and the descending layers. [Every horizon and answer count agrees](../../independent.log). These checks share the same [input price table](../../copy-cost.json) from X012. I did not reprove its quantum classification. The numerical conclusion is conditional on that input.

On the 64 subsets of triples 1,2,4,5,10,12, the [native quotient](../../receipts/copy-cube.json) separates all 64 classes. Empty and singleton 1 agree through the four-step test. The five remaining additions expose 4 versus 16. The full depth calculation checks all 15 generators, not just the six on this witness. The 23,713-class instance exceeds the native 512-case limit and is calculated by the two independent programs.

## Which COPY conclusions survive the transfer?

- X004–X011 separate linkage of readings on the same pair, the cost today, and the cost after two new requirements. In one example two separately affordable additions together raise 8 to 64. The semilattice argument needs only a price table and an addition operation. It survives X007's failure of κ and X017's failure of central commutation as a universal optimizer.
- X013 changes the test universe. Restricted and unrestricted continuation of the same 26 candidate relationships need 15 and 26 predictive bits. A different alphabet changes the quotient and potentially the height. No degree eleven is asserted outside the declared two-cell model.
- X018–X024 change the access problem again. Signed commuting rows can enforce a dimension separation between general and central solutions. Ordinary unsigned homogeneous equations admit the identity solution. The count of equations cannot replace the signs, calibration and commutation hypotheses.
- X025–X038 seek one menu of graph settings valid for many cuts. This reverses the quantifiers of a separate optimum for each context. In X026 three tests admit every pairwise balance condition yet lack a common sign. In the [square](Square.md) every pair of ZW menus admits a common bit but 48 triples obstruct every binary instruction. These are different finite instances of a common failure of pairwise tests.

The unrestricted eleven-site decision is outside the polynomial theorem. X030 reports 2³⁰ ≤ N(11) ≤ 3·2²⁹. A sharp menu must simultaneously induce bijections on all 462 balanced cuts and obey the smaller-cut demands. A reproduced pattern of low-dimensional dependencies is no justification for assuming such a pattern in every sharp menu. X037's conditional chart restrictions survive X038. Its proposal to return to the same quadratic quotient does not. The missing implication is from unrestricted simultaneous feasibility to a usable global constraint, or a construction escaping the proposed restriction.
