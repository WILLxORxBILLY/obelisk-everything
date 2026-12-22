# Seven answers, nine starting parents

[Main argument](Synthesis.md) · [Interactive witness](Reader.html) · [Geometry](Geometry.md) · [Source question](J.md)

In the completed six-bit model of J04, **seven signed parent readings can determine every remaining sign. The best starting set for producing those parents by exact commuting triples has size nine. Some complete sets of seven cannot take a first step even with all 315 four-point dependencies.**

## What is supplied

Use u and v in three binary coordinates apiece. The label x is the integer u+8v. All vector additions below are XOR. The 28 parents N have q(x)=u·v=1. With P(x)=XᵘZᵛ, multiplication contributes the sign (−1)^(vₓ·uᵧ) to P(x+y). Thus P(x)²=−I. The polarized form B records whether two products change sign when interchanged.

Fix the two complementary planes and their multiplication convention. A signed lift is L(x)=(−1)^f(x) P(x). A block consists of four distinct parents whose sum is zero. Three libraries on exactly the same addresses matter.

| Library | Blocks | What a step uses |
|---|---:|---|
| Q | 315 | Infer a fourth sign bit by parity from three known bits |
| M | 105 | Multiply three mutually commuting parents and permit correction of the product's sign |
| E | 28 | Multiply three mutually commuting parents and obtain exactly the fourth signed parent |

In E the product of all four is −I. Block membership here is computed on the reference lifts. The promise is that all E equations continue to hold. Their binary incidence rows have rank 21, checked by elimination in [experiments.py](experiments.py). The 128 functions f(x)=c+ℓ(x), ℓ linear, are distinct because the augmented columns (1,x) span seven dimensions. They satisfy all 315 parity equations, so they exhaust the E solutions. This gives the same information as every Q equation. It also proves the seven-reading lower bound and the sufficiency of every affine basis. The [finite receipt](receipts/affine.json) tests two full bases and all six-element deletions of the first. Numeric labels and the calibration promise are supplied.

**The critical distinction is between adding rows and using a row.** Adding equations can cancel two unknown bits appearing in both. Neither equation alone may have three known entries. [trace.json](trace.json) gives a set of E rows whose XOR proves each inference for two different seven-parent witnesses. Indices start at zero.

## Exact trade between initial parents and corrected calls

Start with **9, 11, 13, 18, 19, 29, 37**. The seven augmented columns are independent. No triangle survives and no E step is available. Two raw products have the correct address and wrong sign. Reusing an input twice supplies the minus sign internally.

    L9 L13 L29 L9 L9   = L25
    L13 L18 L37 L13 L13 = L58

All the factors within either word commute. They are exact for all 128 sign choices. The resulting nine grow by plain E products through populations 10, 11, 12, 14, 16, 18, 22, 28. The different triangle-free nine of J04 grow 9 → 15 → 24 → 28. The [native checks](native.txt) multiply all 420 triples and both five-factor repairs. The affine identity extends the checks to every allowed calibration.

Let s count supplied signed parents and r count sign-corrected calls. Reuse is free. Count each corrected call once, even when implemented as a five-factor word. Then

    s ≥ 7                 s + r ≥ 9.

The first inequality follows from information or affine span. For the second, supply every corrected output at the beginning. By monotonicity the remaining E steps still suffice. [Exhaustion](census.txt) finds zero successes among 3,108,105 eight-sets, which excludes all smaller sets. Of 6,906,900 nine-sets, 2,822,904 succeed. The two displayed calls attain (7,2). Supply 25 to attain (8,1), and both to attain (9,0). These are existence minima. They do not measure peak live storage, work to discover a route, or universal success for a randomly given basis.

## A complete classification at seven

Of 1,184,040 sets of seven, 509,184 are affine bases. Of these 147,960 cannot start with E. The following table partitions **all** the bases.

| Minimum corrected calls | Bases | What happens |
|---|---:|---|
| 2 | 489,912 | All parents regenerated |
| 3 | 2,184 | All parents regenerated, with one more correction |
| Impossible | 16,800 | No commuting start. The full parity library reaches everyone |
| Impossible | 288 | Even Q cannot make one inference locally |

[The recurrence](costs.cpp) first closes under every free step. It then branches on every new target with three known commuting inputs and minimizes one plus the remaining cost. Each transition strictly enlarges the set. Free closure preserves all optimal routes because no availability is consumed. The sentinel 29 in [the output](costs.txt) means unreachable. This also gives an independent reachability check using M.

## Why exactly 288

Label the eight vertices by 9, 19, 30, 39, 44, 53, 58, 0. The first seven sum to zero, have rank six and every pair has B=1. Their 28 edge sums exhaust N. A sum of edges is zero precisely when the odd-degree vertices are empty or all eight. This follows from the sole dependence of the first seven and even cardinality of the odd set. Four distinct edges therefore sum to zero precisely on a four-cycle or a perfect matching.

A seven-set with no Q move and affine independence contains neither a three-edge simple path nor a three-edge matching. Conversely either pattern completes a block. A connected graph without a three-edge path is a star, a triangle, or a singleton. To see this, any cycle must have length three and cannot have an attached edge, while a tree has diameter at most two. There are at most two components with edges. Seven edges on eight vertices force either a spanning star or a triangle beside a four-edge star. There are 8 + C(8,3)·5 = **288** choices.

All are affine bases. Even dependence on two or four edges is excluded already. With six edges a spanning star gives six odd leaves. In the second shape, omitting a star edge gives four odd vertices, omitting a triangle edge gives six. Neither zero nor eight occurs. For example **9, 15, 19, 22, 26, 29, 36** cannot move. In this example every missing sign is the parity of exactly five starting bits. In fact this holds for all 288. An affine basis gives a unique odd subset for each target. Sizes one and three are excluded, and the sum of all seven edges lies outside N. For a star that sum is zero. For the other shape the four leaves have XOR of square zero, since four nonzero vertex labels contribute four unit squares and six positive pairings, or three unit squares and three pairings when one label is zero.

This last calculation names a capability that would suffice. An external decoder can evaluate five-bit parities. The argument grants no five-way physical encounter and makes no claim that those five operators commute. J04's ordered five-factor orientation witness, the two repeated-factor repairs and these five-bit equations have three different meanings.

## The smallest visible cancellation in the first witness

In the seven **9, 11, 13, 18, 19, 29, 37**, look at the elementary blocks {11,30,41,60} and {18,30,37,41}. Each needs unknown signs. Their sum gives f(60)=f(11)+f(18)+f(37). The two hidden signs 30 and 41 can vary together in these two equations. The [SAT check](receipts/implied60.json) finds two internal solutions for each correct boundary and zero for each incorrect boundary. [Force checks](force.txt) rule out both parities for the incorrect boundary after factoring out their common flip. This is the T94 mechanism with two four-place equations in place of four three-place ones.

## Allowing arbitrary ordered words

For the 288 sets in the last class, [five.py](five.py) constructs a word for every missing target and checks its signed action on all eight basis states. Every word uses five distinct inputs. No five of these can all commute, since a totally isotropic span has dimension at most three and the restricted square is linear there, giving at most four negative-square points. Put a noncommuting pair first and use its order to set the desired sign. Affine calibration changes cancel. Unique odd address representation excludes all shorter words. This is exact for all 6,048 cases **with a known split**. [Proof](Weave-Math.md) · [All words](five.json) · [What changes when the split is hidden](Universal.md)
