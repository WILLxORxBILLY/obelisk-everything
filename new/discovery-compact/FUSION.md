# The compact routing layer has an exact price of 24

[Generator](fusion.py) · [Actual 13-input 64-output circuit](fusion/net.json) · [All choices and prices](fusion/trials.json) · [Native static proof](fusion/Apply.obl)

**188 products, ten stored bits, three raw request bits, no externally supplied dispatch.** This is 47 fewer products than the wide implementation while retaining all logical answers. The 230 internal indicator outputs specific to the wide representation are unnecessary here. The raw compact comparison is 257. Both have identical interfaces, including all unused codes.

## Expose exactly the missing mutual exclusions

A smaller static circuit can lose useful intermediate readings. Instead of independently minimizing each stage, require the static synthesis to support both directions of each committed letter and their overlap, then reapply [shared vector pairing](PAIRS.md). These are state functions derived from the actual edges. This does not add output ports. Of the two previously winning cuts, mask 525 now uses 160 products. Its rank sum is 150, 64 pairs are shared, the local bank costs 57, the mask plan 11, and restoration 6.

Use the 12 varied replies: six history differences, five committed letter pulses and the pop pulse. Success and the new four grade pins are linear functions of these and the current pins. For each nonzero XOR of replies compute its optimal matching in the [overlap language](COMPACT.md). Elimination by increasing cost admits the first independent directions. They form a minimum-weight basis by exchange. The mask 525 run considered 4,095 possible reply combinations, 73,556 recursive alternatives and 17,357 distinct overlap queries. It finds six single-product readings and six three-product readings. Two selected history combinations also involve letter pulses. The commitments and their combinations are determined before any supplied request. The identical net serves all steps.

The decoder costs four. Routing costs 24 more. The six pulse outputs include five individual crossed products and one successful-pop product. The successful marker uses the very same formula. On raw requests 6 and 7, denials and unused keys all changes vanish. The executable checked 524,288 output bits against an independent reference including both directions of E. The product reduction has a cost in linear wiring. This first emission takes 2,708 binary XORs, depth 51.

## Why 23 cannot suffice even with arbitrary free state predicates

This lower bound concerns **one layer of products mixing state and request**, with no previously mixed signals feeding another product. Give the layer *every* Boolean function of state alone and of request alone for free, and allow arbitrary XOR before and after. This includes stronger preprocessing than the emitted implementation.

For each state write a matrix with 12 output rows and a column per request. Subtract the idle column from every column and the corresponding matrix at an unused key. This eliminates all pure terms. Let W be the span over states. Its dimension is 45 by the [binary rank check](fusion.py). Transposition gives the equivalent rank calculation on the 72 columns of state functions, including zero and duplicate columns. One product with output distribution vector y has two mixed terms. Thus its contribution to W lies in a rectangle y times a request subspace of dimension at most two. At 23 products the sum of these rectangles can have dimension at most 46.

Project to the last six outputs (five letter pulses and success of pop). Denote the five letter axes by e_i, and pop by b. The projected W consists of **independently variable** columns

* at each offer i, a scalar times e_i,
* at pop, any element of the five-dimensional space H spanned by e_i + b,
* at reserved requests, zero.

This follows from the pulse definitions and checked rank ten. This space contains no nonzero two-dimensional rectangle with fixed output direction. A direction confined to more than one command would belong to two distinct column spaces, whose pairwise intersections are zero.

Suppose 23 products suffice. If their rectangles span dimension 45, every rectangle lies in W. Any gate with nonzero pulse projection can then contribute at most one dimension. There must be at least six such gates because their output directions span all six pulse axes. This would leave at most 40 dimensions, impossible.

The remaining case is dimension 46. Every rectangle must have dimension two. Let P be their projected sum. It contains the ten-dimensional projected W with at most one extra direction. Equality is impossible by the rectangle observation. Since the projected W is the **direct product** of its column spaces, some column space must enlarge. At any enlarged column every projected gate direction must lie in the enlarged column space: each nonzero projected rectangle extends beyond the projected W, hence contains a vector in the unique nonzero coset, nonzero modulo the old column space there. The directions must span six dimensions. A reserved or offer column enlarged by one cannot do that. Thus only pop can enlarge. Every nonzero projected rectangle would then need some nonzero offer column for its second independent request direction. Its output direction would have to be one of the e_i. Those directions miss b, a contradiction.

Therefore **24 is necessary and attained**. The 160 static gates and four decoder gates are counted separately. This proof does not establish unrestricted minimality of 188 or cover mixed cascades.

## Replay

Use [the pinned environment](COMPACT.md#reproduce) and the regenerated [cut bounds](PAIRS.md). From this directory

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B fusion.py
diff -r fusion "$tmp"
```

Python 3.12.14, exit 0. The 24-product proof is mathematical with finite dimension checks. No assertion of a Lean proof of the complete lower bound.
