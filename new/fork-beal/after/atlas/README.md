# Finite ambiguity on one-bit formula lists

[December 21 evidence](../../PROVENANCE.md) · [Cap](../CAP.md) · [Repeated lists](../LISTS.md) · [Finite width](../WIDTH.md)

## 1. What the controls measure

[Pair controls](native/README.md) give explicit formula families, matrices and record partitions. Every list of four unit signs and four free suffix variables has 16 completions. Its answer is the four signs. All ordered XOR queries leave two opposite words on each attained record. One constant anchor selects one of the two. Prepending one tautology per formula leaves the same solutions and makes every answer occur at the zero record, even with the anchor. The same fixed question is used in each case. Theorem statements in [PairFamily.lean](native/PairFamily.lean) apply at every positive length. A different question can read the final signs on both families.

[The width figure](scale/README.md) tracks the actual bit counts in an explicit binary format. It measures the earlier [finite existence theorem](../WIDTH.md). The 18-sign example with 25 shared products has **64,487,637 bits per formula** in this format. The polynomial-time class measures work against that entire length. The proof permits different bounded-cost panels at different sizes. Its existential chart may depend on size.

![Cost and width by clause count](scale/width.svg)

The formula encoding, diagram coordinates and experiments here are independent work. The historical branch and rule set are unchanged.

## 2–5. Consequences on the actual promise

[Order, cost and proof report](ORDER.md) derives a triangular distinction matrix for any nontrivial minimum finite cap. The comparison must work on actual formula blocks. The proofs allow arbitrary suffix widths and distinguish the cost of emitting the transcript from exposing wires to a free decoder.

Replay with the [pinned Lean and mathlib](../../INDEX.md) and the earlier Local and Protected modules on `LEAN_PATH`. Use a fresh directory `d` on that path and run `lean -j2 -DwarningAsError=true -o "$d/$m.olean" "$m.lean"` in this directory for `Order Independent Bridge Messages` in order. The four [logs](logs) contain 18 standard or empty axiom reports.

## 6. Consistency test on a different promise

[Visible histories](history/README.md) give an explicit synthetic model with **every** finite cap $c\ge2$. The allowed questions include all ordinary polynomial-time questions. Comparing two histories determines the earlier answer, while the longest histories on a list share one unseen color. The construction has no supplied polynomial witness for the next symbol. It tests the logic of the proposed inference. It is not a counterexample for promised CNFs.

## 7–8. Every panel that misses a cube

[One fixed output](SWITCH.md) strengthens the order theorem to a single bit even for panels above the optimal cap. It uses the one-bit ambiguity premise and an independently verified infinite Ramsey lemma.
