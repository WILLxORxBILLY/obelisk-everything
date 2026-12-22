# Can comparison be applied to its own answers?

[Rotate the triple table](applicability.html) · [Lean](Applicability.lean) · [Enumeration](test_applicability.py) · [Log](applicability.log) · [Staircase](nesting.md)

Let D be symmetric, Boolean, and silent on the diagonal. Suppose D(a,b)=1. Separate mathematical representation, information recoverability, and operations a device can execute. The first two are properties of the table. The last depends on what can be done with a reading.

## The Unique Return Theorem

Put P={a,b}. Given any comparison result r and either starting point u in P, there is exactly one v in P satisfying D(u,v)=r. For 0 it is u. For 1 it is the other endpoint. Thus each possible answer already specifies a unique permutation of P, the identity or the exchange. No orientation of P or preferred truth-bearing item is needed.

If D(u,v)=r and D(u,w)=s, then D(v,w) is 1 exactly when r and s differ. Equivalently if D(u,v)=r and D(v,w)=s, then D(u,w) gives that same answer. Both statements follow from the four entries on P. Either endpoint works and so does every positive pair. The shared reference matters in the first version. Reversing the reference for only one answer complements the resulting comparison.

Consequently any finite expression built by comparing two earlier answers has a representation using this same pair at every depth. Each leaf is an original question. Concatenate the paths of the two children. The endpoint comparison is the correct answer by induction. This is a static path identity. There need not be a physical walk, a clock, or an item representing an entire relationship profile.

In particular a single fixed return map g from bits to original items implements the original D as disagreement on answers exactly when D(g(0),g(1))=1. With a positive pair such a map always exists. A unique choice of map is impossible in general. On the two-item table the permutation exchanging the items preserves the entire comparison and fixes neither candidate for g(0). The permutation representation above avoids choosing a preferred orientation.

Apply **Obelisk.recovery_iff_constant_on_fibres** to the reading D(u,v) on ordered pairs in P and target (u,v). Simultaneously exchanging both endpoints preserves the reading. Every fibre consists of exactly these two possibilities. Applying the same theorem to an augmented reading shows an extra label must distinguish each pair from its simultaneous exchange. One bit specifying the start suffices and is minimal for recovering the ordered endpoints. The bit is unnecessary for the relative answer.

## The Common Reference Theorem

When can the whole table replace the selected positive pair? The following are equivalent.

1. The two readings D(x,y),D(y,z) determine D(x,z) on all triples.
2. Every triple has even parity of its three answers.
3. There is a coloring c by two values with D(x,y)=1 exactly when their colors differ.

For the first implication no composition law is specified. Repeated items force the decoder. Triples (a,a,a), (a,a,b), (a,b,b), (a,b,a) give inputs 00,01,10,11 and outputs 0,1,1,0. Thus the only possible law is disagreement. Fix p and put c(x)=D(p,x) to obtain the coloring. The coloring immediately gives the decoder. The all-silent case also satisfies the equivalence with one color.

Apply **Obelisk.recovery_iff_constant_on_fibres** directly with reading (D(x,y),D(y,z)) and target D(x,z). Any odd triangle has the same inputs as one of those repeated-item triples and the opposite target. For the augmented reading, one additional bit, the parity of the triangle, gives fibre constancy and is minimal when such a conflict exists. This bit is a price for side information, not an independent method of measuring the target.

Hence more than two distinct rows make a universal common reference impossible even though every positive pair supplies one locally. This differs from the [earlier triangle spectrum](../hidden-overlap/README.md) in that only functional recoverability of the third answer is demanded.

## The Flat Comparison Theorem

A stronger claim fails. Let a device offer D on original inputs and expose the readings as terminal outputs, with no map back, no branching and no operation on readings. In the two-item table any designated raw output reads at most two of four independently supplied inputs. The target comparing D(x₁,x₂) with D(x₃,x₄) changes when any one of the four inputs flips. No single designated raw output can be that target. Even a device exposing the full table may lack this operation. An external decoder seeing all readings can compute the target, which is a different claim.

There is a sharp cost in a more permissive static model. Permit a disjunction of fixed tests, each an existential conjunction of positive or negative D constraints, equality constraints and optional constants, on two items. For m disjoint pairs of input variables, accepting exactly when an odd number of the m readings is positive takes **2^(m−1) such tests**.

For the lower bound, each consistent conjunction ties variables in a connected component to one another up to fixed flips. Fixing a constant pins the component. Each remaining free component touching the inputs must contain an even number of input variables, since flipping that whole component preserves the conjunction and must preserve parity. Thus at most m free components affect the inputs. Each conjunction covers at most 2^m of the 2^(2m−1) accepted assignments. For the matching upper bound, use one conjunction per odd m-bit answer pattern. This bound concerns the specified flat format. It does not constrain general Boolean circuits.

## The Cross Comparison Theorem

For the [staircase rule](nesting.md), a level-zero item is an original item. A level-(d+1) item is a positively comparing pair of level-d items. Given two legal level-d items, put their 2^d leaf occurrences on opposite sides. Their comparison equals the parity of the 4^d original cross-comparisons, counted with multiplicity. At every step the four rectangles partition the larger rectangle. This proves the formula inductively, including repeated leaves, whose repeated terms may cancel.

Intermediate relationship tables therefore need not be materialized. For a fixed table with repeated leaves or special structure the work may shrink further. The statement does not guarantee a legal pair at every depth. The staircase with at least three steps has a persisting triangle after the first comparison, so such items do exist there.

For arbitrary tables, known legal disjoint trees and an oracle giving individual raw comparisons, 4^d cross-queries are necessary in the worst case for exact deterministic evaluation. Trees of every finite depth can be made legal on disjoint copies by setting one positive cross-entry between each pair of sibling subtrees. Once both trees are legal their mutual cross-entries remain unconstrained. Flipping any unqueried entry and its symmetric mate changes the answer while preserving all internal tests. One pass over the cross-entries suffices. For d=2 there are 16 cross-entries and 65,536 possible assignments. This oracle bound and the separate flat-test bound above concern different input models.

## Verification

Run `sh verify.sh` and `python3 test_applicability.py`. Lean 4.36.0 checks uniqueness on a pair, serial and shared-reference representations for arbitrary finite expressions, the fixed-code criterion, the four-input raw-output obstruction, the whole-table criterion, and the v7 recovery and repair statements. The static conjunction count, cross-rectangle induction and query bound are handwritten. The checker enumerates all labeled symmetric diagonal-silent tables on 1–6 items and every cross pattern through depth two on disjoint legal trees. No priority claim is made.
