# When does a persistent relationship become a reference?

[Lean](Reference.lean) · [Finite checks](test.py) · [Log](check.log) · [Obelisk trials](recovery.json)

**Conservation alone permits indifference. One genuine replacement forces every stable judgment made from the two current comparison bits to factor through the conserved relationship.** This is a statement about which information survives, with no premise that the system evaluates anything.

## The change and the question

Use the nondegenerate binary alternating pairing B. Begin with B(x,y)=1 and retain the sum r=x+y. Any other ordered realization of this sum has the form (x+d,y+d). It remains a positive pair precisely when B(d,r)=0. Exclude d=0 (unchanged) and d=r (swapped). Both new members are then different from both original members. Such replacements occur from dimension four onward. A specific replacement is an assumption here. The [earlier conservation theorem](../fixed/README.md) guarantees no particular replacement.

For every positive realization, both members pair to one with r. The change d itself pairs to zero with r. The relationship is blind to these internal replacements. A system could keep changing both charges by d and never evaluate incoming probes. Even an active evaluator could return only B(x,q), which can change under replacement. For a symmetric example it could return the OR of the two readings, which changes from 0 to 1 for a probe constructed below.

## A unique surviving distinction

Compare the same possible incoming charge q with both constituents. The old readings are i=B(x,q), j=B(y,q). The new readings are i+k, j+k with k=B(d,q). The evaluator may use any rule f before replacement and any rule g after it. Its only information about q at each stage consists of the two readings at that stage. Neither a saved copy of r nor an instruction to add the readings is supplied.

For a verdict to agree across this replacement on every possible q, we need

    f(i,j) = g(i+k,j+k).

All eight triples i,j,k occur. Indeed d is outside the span of x,y. Of the four vectors in that span, x and y pair positively with r and the remaining two were excluded. Nondegeneracy makes the three comparison functionals independent. Lean constructs a probe silent to x and y but positive to d, then uses it to adjust the third answer independently.

Taking k=0 forces f=g. Taking k=1 identifies 00 with 11 and 01 with 10. Equivalently, for any output alphabet there is a map p such that

    f(i,j) = g(i,j) = p(i+j) = p(B(r,q)).

Conversely every such verdict survives. For binary answers the four possibilities are constants zero and one, XOR and its complement. No ordering of the labels is forced. This is an operational equivalence and supplies no evidence for an explicit internal copy of r.

In finite dimension with uniform q each triple has equal weight. In each class of fixed parity the old and new first bits vary independently. Comparing two truth tables on this two-by-two grid produces zero, two or four disagreements. Thus any unstable pair of rules disagrees on at least one quarter of all probes. This bound is attained by a constant zero and a rule positive only on 00. The threshold need not hold for biased probes.

## What the reference predicts

Apply the same elementary turn about q to both charges. Their new sum is

    T_q(x)+T_q(y) = T_q(r) = r+B(r,q)q.

Exactly one participant changes precisely when B(r,q)=1. This is exactly when the relationship changes. Both may change while the sum survives. This interpretation uses a common turn, not an arbitrary intervention. Whether the system favors preservation remains open.

If all probes are not available, if a separate memory supplies additional information about q, or if the original pair merely swaps, the uniqueness argument can fail. A swap for example leaves OR intact.

## Verification

Run ./check.sh with a built v6 checkout as optional argument. Lean checks probe construction, factorization and the common-turn identity. The finite checker tests every legal replacement in dimensions four and six, all 256 pairs of binary decision rules, and Obelisk recovery on one four-dimensional replacement. The mismatch bound is a written counting proof.
