# Exactly what a fixed schedule can learn

[Tour](README.md) · [Lean](Backward.lean) · [finite checks](dual.py) · [report solver](fixed.py)

Use the signed question law of [Futures.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8e969c9557e1bc8e88e1162436ba6d407d86ddd/obl-20261223/checks/Futures.lean) on the split binary space of n wires as in [Signed](../Signed.md). A fixed list is chosen before any replies and may use the entire record in its decoder. There is no status oracle. We ask which functions of the original source can be guaranteed. Earlier [Action](../Action.md) ruled out one fixed-list task on six inputs by pulling back transports. Here is a test for any list and any finite bank.

## Read the questions backward

Start with L = {0}. Take the last question c first and proceed in reverse order, each time applying the familiar unsigned update

    F_c(L) = (L ∩ c-perp) + span(c).

The resulting L is totally singular. **For guaranteed reporting, the entire list is equivalent to asking a basis of L.** In particular a pair of original states can be separated iff they force opposite signs on some common charge in L. The fixed list works for a report iff this holds across each pair needing different answers. A basis requires at most n questions. The final physical states of the two experiments need not coincide.

For example, in the complete [tour](README.md) every adjacent pair has B=1. Reading any finite prefix backward keeps just the current line. It ends on 24. A million such questions can guarantee precisely what asking 24 once could guarantee from the same bank.

## Signed proof

For a proposed record carry a set T of required signed charges, starting with (0,0). At a backward step (c,r) keep the members (v,b) with B(v,c)=0 and include also

    (v+c, b XOR r XOR β(v,c)).

Keep contradictions. An original source fits T if every requirement whose charge it forces has the required sign.

**The record is legal from exactly the sources fitting T.** At one step the requirement (0,0) ensures (c,r) appears, checking legality of r. After a legal r every forced charge is a retained v or a v+c with the sign above. Agreement on the retained tests is unchanged. Agreement on tests shifted by c is equivalent to agreement with the backward-shifted requirement since β(c,c)=0. Induction proves the claim. [Backward.exact_test](Backward.lean) proves this against Futures.fut for arbitrary good starting states, including records with no possible source. Backward.tests proves that forgetting signs gives exactly the reverse scan above.

For completeness, the signed requirements are closed under fusion (v,b)(w,e) = (v+w,b XOR e XOR β(v,w)). Initially this holds trivially. The retained part is a subgroup and the added generator (c,r) commutes with it and squares to the identity. Associativity follows by bilinearity. Thus contradictory signs imply (0,1), impossible for any good source. Otherwise T gives one fusion-consistent sign per charge of L.

Every consistent signing of L occurs. Start with any legal record. Two signings of L differ by a linear form. Extend it to the carrier and flip each recorded reply by the form evaluated on its question. The backward formula changes each sign by that same form on its charge. A basis measurement gives precisely these signings too.

Two sources fit one signing iff they agree where their supports intersect inside L. Indeed relative to any reference signing their prescribed differences on the two subspaces are linear, glue on their sum by that agreement, and extend to L. Consequently the pair test is exact. If every pair with different report values is separated, the decoder returns the unique value among all sources compatible with the record. This proves the reporting theorem. For a finite bank, even reading an infinite fixed schedule cannot help beyond some prefix. If two sources share records of every length, their finitely branching tree of common records has an infinite branch. Take the largest separating length over the finitely many required pairs.

## How much feedback matters

For any report, its minimum fixed length equals the minimum dimension of a totally singular space containing at least one conflicting witness for every required pair. The reverse scan adds at most one dimension per question. A basis realizes the converse. To search, start at zero, choose an uncovered pair and branch over each conflicting witness silent to the span so far. Each step increases dimension. Every solution extending that span includes at least one of the branches. A pair with no compatible witness closes a branch.

[fixed.py](fixed.py) takes the same 203 reports up to renaming as [Joint](../Joint.md). Each report is attainable adaptively. The solver exhausts the simultaneous witness test and directly replays every successful basis on all branches.

| Number of answers | 0 questions | 1 | 2 | 3 | 4 | 5 | Impossible with a fixed list |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 4 | 2 | 4 | 21 |
| 3 | 0 | 0 | 0 | 0 | 0 | 4 | 86 |
| 4 | 0 | 0 | 0 | 0 | 0 | 0 | 65 |
| 5 | 0 | 0 | 0 | 0 | 0 | 0 | 15 |
| 6 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

A short certificate for the single bit “B or D?” uses just two pairs. The sole conflicting charge for A,B is 32. For D,G it is 1. These have B(32,1)=1. No totally singular L contains both. Yet the bit is a coarsening of the six-way adaptive report.

Even two wires suffice. Use the four product states 00, 10, +1, −1 (notation of [Families](../Families.md)) and ask which member of its pair, first or second, was supplied. Reading Z₂ tells which pair and hence whether to ask Z₁ or X₁. Every witness within the first pair is Z₁ optionally plus Z₂, and every witness within the second is X₁ optionally plus Z₂. Every cross choice has B=1. Four inputs are minimal for this **binary** gap. With up to three inputs the smaller output class is a singleton. Its witnesses against the other class all lie in that source's support, hence commute. One wire cannot have the gap either since every first question leaves either a shared fixed state or a known output on each reply.

## Verification

From here run `sh replay.sh` with the pinned Git object available (fetch command in [REPLAY](../REPLAY.md)). Local exit 0, Lean 4.36.0 (611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9), Python 3.12.14. The original Futures file is built in isolation. No holes or extra axioms. The two new printed dependencies are propext and Quot.sound, plus Classical.choice for exact_test. The fusion, extension, report and minimality arguments are written proofs.

The independent forward check enumerated all lists and replies through length six on one wire and four on two wires. Against 4 and 24 full states respectively it checked 21,844 and 2,667,624 source-record cases, 762 and 2,037,156 pair-list cases. It also tested the dimension identity for the forward and backward scans on 381 and 118,096 subspace-list cases.
