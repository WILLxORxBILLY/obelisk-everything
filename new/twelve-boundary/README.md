# Where the shared-equation verifier stops

The strict-majority game of [phase-lift](../phase-lift/PROOF.md) excludes eleven contacts. **At twelve the same verifier fails.** A 307-node certificate uses just 26 terminal report words to defeat the forced opening. This is an exact boundary of this method at the next deadline. It leaves the physical bound $12\le N_*\le38$ in place. The formal escape exploits freedoms that a paired implementation may lack.

A stronger terminal theorem already rules out one leaf of this very certificate. The step from one excluded leaf to excluding every strategy is essential.

![Certificate depths and translation by eighteen](translation.png)

[Independent checker](verify.py) · [Certificate](policy.txt) · [Reproduction](HANDOFF.md) · [Ledger](LEDGER.md)

## The precise game

Take the rules of phase-lift with eleven replaced by twelve, the binary support cutoff 240 unchanged, prime 65521, and direct chronological rows from [kernel.cpp](kernel.cpp) and [classes.py](classes.py). The phase component bound doubles to 4096 and a difference is bounded by 8192, still below the prime. Transpose when reading products in reverse as in the parent. Each of the 16 exponents fits in four bits. The sufficient coefficient specialization and the two affine support closures are unchanged. The negative result concerns **these** necessary conditions. A more complete relation test may change it.

At depth n write r for the reports, A for the sorted surviving phase indices, and D for the length-twelve cylinders of the first removed half. All start with the first contact forced to report zero, so the root state is $(1,0,\{0\},\varnothing)$. A verifier proving a lower bound needs this root as well as the open one. Each node proves one of two statements.

* **Ordinary** means W is false. One controller move must escape. On a split there must be one prefix functional realizing the split and retained in both child helper sets.
* **Helper e** means the bit e is present in the helper's superset of possible controllers. W must also be false at this same node. Independently, one move must retain e on every required child. The helper carries the old equation. It delegates any new common-equation requirement to the ordinary proof at this node.

At a terminal, declare the entire zero class and every class intersecting D or a submask of the bitwise union of A outside A to be good. For a helper also declare good every class on which the parity of intersection with e varies. At least half the surviving points must **remain** uncertified. Helpers additionally reference the ordinary proof. This is the exact complement of the strict-majority test.

A force move appends one selected report and a zero phase. An open move has both reports and extends A by a free binary phase. A free split partitions A into parallel affine halves with no new contact. A raw split assigns these halves to reports zero and one respectively and appends a free phase on each. On the first split save every extension of the opposite half as D. Terminal counts, prefix support of e, the actual partition and **all** child references are checked.

The submask and uniform shortcuts in the search do not add any new axiom. A uniform suffix strategy wins on every subset with any additional dead phases by induction, since it covers both forced choices and one open choice on the full set. Thus a false certificate for this recursion also refutes the implementation with those shortcuts.

## A checkable escape

Each line of [policy.txt](policy.txt) has columns

    index depth report oldEquation ordinaryReference move argument carriedEquation left right

A negative oldEquation denotes an ordinary node. For splits the absolute argument is a parity mask on indices of sorted A. Its sign chooses which half is first. The checker also verifies affine closure directly in ambient coordinates. For a force the argument is the report bit. A helper supplies its ordinary reference and uses the same old equation for every child. A split in an ordinary proof instead sends the chosen common linear part to both child helpers. The constant term is determined by which half is first. All references point strictly backwards. No correctness assumption about the discovery search is needed.

The final node forces a second zero. The next move opens and covers both 000 and 001. The graph contains 144 force nodes, nine open nodes, six free splits, 41 raw splits and 107 terminal nodes, counting each stored node once. Rows outside the 26 terminal words never enter any test. Changing the indicated functional in node 297 causes rejection. At nodes 291 and 296 the ordinary proof and the helper for the same state use **different moves**. Requiring a single physical policy is stronger than this relaxation.

## Why equality changes the problem

At node 290, report 64, the posterior is $A=\{32,34,512,514\}$. The zero class contains 32 and 512. Points 34 and 514 escape the old test. The class of 514 is exactly $\{514,528\}$. The zero class also contains 48.

Apply the [half-threshold theorem](../haar-gap/README.md#4-extension-at-exactly-half). If the sum of active forbidden probabilities on A were below one half, both 34 and 514 would have identity-forbidden projected mass greater than one half. The signed class equality forces the normalized visible rays at 514 and 528 to be parallel. Translation by $514\mathbin{\mathrm{xor}}528=18$ must preserve every surviving ray. Thus 34 translates to 48 with the same projected mass, impossible since 48 belongs to class zero. The contradiction holds with an arbitrary adaptive free suffix. This kills node 290 and the displayed proof as a whole for the strengthened test. It does not exclude other escapes.
