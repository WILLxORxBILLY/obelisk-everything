# A complete eight-bit sender for active and inactive pins

[Generator](guard.py) · [Circuit](guard/guard.json) · [Native source](guard/Guard.obl) · [Swift repair](guard/repair.json) · [Converse](mask_bound.py)

**Sixteen products and 57 XORs, depth ten in products, no domain input, table read or side channel.** The same eight bits now distinguish every live key, including the residual alias, and admit an inactivity test without the raw state. There are 231 live labels, 16 inactive labels, nine unused. Thus the [unrestricted full-domain interval](../discovery-uniform/PACKING.md) is now 6 to 16. The lower bound allows the weaker residual contract. This construction supports future key recovery too.

## What four bits can survive?

At most four independent affine combinations of any sufficient eight-bit message can be raw affine readings. Otherwise retain five. Every prefix value has 32 raw states and eight available labels. With only one alias it cannot be wholly active. All 32 prefixes consume distinct inactive labels, leaving 224 for 230 demands. This is the affine case of [Projection](../discovery-uniform/PROJECTION.md). The following construction attains four, and after that choice it also attains the smallest possible number of inactive labels.

Compute admission from the supplied ten pins. Extract the support from all eight command deltas. In each low-nibble column the upper six pins form an initial interval. The generator checks all 1024 entries before using this fact. The sixteen lengths in pin order are

    0 0 0 19 0 59 19 8 0 19 8 36 19 8 36 0

Obtain the six height bits by span closure with five products on the four low pins. Compare rank against height by propagating a borrow from the low end. At pin a, threshold t, prior borrow b the next borrow is t + (b+t)(1+a+t). This costs six more products. Call the last borrow V.

From collisions obtain seven parity masks 8,16,32,68,257,516,133, in order. For an eighth bit use parity 1019 plus the product of parities 768 and 4. The live labels avoid an affine four-flat. It projects to the 16 prefixes with bits 0,4,5 zero. Above those prefixes the forbidden eighth bit is one plus parity 78 of the seven readings. Subtract this affine function from bit 7 everywhere. Retain bits 1,2,3,6 directly and multiply each remaining bit by V. Inactive words now have four zero bits and no live word passes that test. This uses 11+1+4 changes. The address is transient. Reconstructing a reply is separate work.

The original live search stopped at product trial 41. Here we require an unoccupied flat and search 294533 ordered-by-mask trials in the first kernel. [Native](guard/Guard.receipt.json) checks the original 1024 cases, the guard by force, covers for the entire target, derive for admission, each bit deletion and every relevant admission failure. The first 1024-row Swift call exceeded the wrapper limit. After confirming equality of all probe/target tuples, deduplicating identical rows gives 247. Core then requires all four masks among the proposed probes.

## A sharp architectural converse

Consider senders with these explicit stages, allowing affine basis changes and reuse.

1. Form all height pins from the grade nibble by affine logic and products. Run the stated six-product borrow chain.
2. Form an eight-bit chart of the 231 live keys with at least seven independent raw affine combinations. All grade and borrow intermediates are available. Additional products count.
3. Keep independent affine raw pins and gate each other coordinate by admission, one product apiece, allowing affine changes to align a vacant subspace. No cancellation across stage boundaries is assumed.

**The minimum under these conventions is 16.** For the height bank the target span gains four dimensions over the affine span. With only four products every added wire must lie inside the target span. Repeatedly adding any available independent product inside it is complete, since enlarging a span preserves all old options. [Exhaustion](guard.py) closes at gain two. A fifth product suffices. The adder stage is fixed. Five or more masks already reach 16. Four masks require an empty affine four-flat in the live chart, even under arbitrary invertible affine relabelling. All combinations of the retained four bits occur on inactive states by the same fibre count as above.

Could any such chart reuse the bank with no extra change? Allow the eighth reading to be the sum of an arbitrary raw parity, **any** function of the grade nibble and any combination of the six borrows. This even permits uncomputed grade readings. Seven affine observations have a three-dimensional kernel. Each coset contains at most two live keys. Among 1024 admissible kernels, 512 have two empty cells, 384 have four and 128 have five. A vacant four-flat cannot project to dimension three since that would need eight empty cells. Its projection must be a four-flat meeting no paired cell. Enumeration gives exactly 512 such projections.

For each paired cell require opposite eighth readings. For every singleton on the projected flat require the eighth bit to disagree with a single affine graph on that flat. Both are linear equations in the unknown functions and graph coefficients. Every system fails. [Certificates](guard/refutations.json) list between five and eleven cells per projection whose equations XOR to zero equals one. So the chart requires at least one more change. This proves the converse. Dropping the seven-affine chart condition or optimizing across the comparator and the masks reopens the question. The architecture is a supplied implementation family, not a rule of Obelisk.
