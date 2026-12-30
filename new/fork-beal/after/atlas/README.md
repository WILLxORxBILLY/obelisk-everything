# Finite ambiguity on one-bit formula lists

[December 21 evidence](../../PROVENANCE.md) · [Cap](../CAP.md) · [Repeated lists](../LISTS.md) · [Finite width](../WIDTH.md)

## 1. What the controls measure

[Pair controls](native/README.md) give explicit formula families, matrices and record partitions. Every list of four unit signs and four free suffix variables has 16 completions. Its answer is the four signs. All ordered XOR queries leave two opposite words on each attained record. One constant anchor selects one of the two. Prepending one tautology per formula leaves the same solutions and makes every answer occur at the zero record, even with the anchor. The same fixed question is used in each case. Theorem statements in [PairFamily.lean](native/PairFamily.lean) apply at every positive length. A different question can read the final signs on both families.

[The width figure](scale/README.md) tracks the actual bit counts in an explicit binary format. It measures the earlier [finite existence theorem](../WIDTH.md). The 18-sign example with 25 shared products has **64,487,637 bits per formula** in this format. The polynomial-time class measures work against that entire length. The proof permits different bounded-cost panels at different sizes. Its existential chart may depend on size.

![Cost and width by clause count](scale/width.svg)

The formula encoding, diagram coordinates and experiments here are independent work. The historical branch and rule set are unchanged.
