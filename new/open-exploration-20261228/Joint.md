# The first question is forced by keeping two answers together

[Seven inputs](Unique.md) · [All 203 partitions](Reports.py) · [Replay](replay.log)

The example has a sharp threshold. If a different continuation may be chosen for each future request, preserving every binary and ternary report still leaves six first questions. A **single four-valued report** forces XₐXᵦ uniquely. Even a controller asked for just these two bits must start with a question whose immediate reply excludes no source.

## The two bits

Use the seven labels in order A,B,C,D,E,F,G. Report

    A,E,F → 00       B → 01       C,G → 10       D → 11.

The first bit asks for membership in {C,D,G}. The second asks for membership in {B,D}. The only possible first question guaranteeing the two together is 24. If the first question is 8 instead and the reply is 0, either bit can still be obtained, their XOR can be obtained, and every function of them with at most three values can be obtained. But the two together cannot. This is a claim about one actual branch with surviving candidates A,B,C,D,F,G. The signed check and the independent table-of-amounts check both verify the obstruction.

## Complete finite classification

Identify reports that differ only in the names of attained answers. By [the maximal report proof](Unique.md), partitions of the six classes enumerate every attainable report, with C and G inseparable. The last column intersects the successful first moves across every report of the given size **and smaller**. Only the first question has to be shared. Later questions may depend on which report was requested and on the replies.

| Attained answers | Reports | Reports forcing 24 alone | Common first questions |
|---:|---:|---:|---|
| 1 | 1 | 0 | All 527 |
| 2 | 31 | 0 | 8,16,24,72,256,512,768 |
| 3 | 90 | 0 | 8,16,24,256,512,768 |
| 4 | 65 | 14 | 24 |
| 5 | 15 | 9 | 24 |
| 6 | 1 | 1 | 24 |

[Reports.py](Reports.py) enumerates partitions by naming each new class in order of appearance. For each partition it requires orthogonality only across different answers, and accepts a leaf as soon as all surviving sources have the same answer. It checks all alternatives still in the cumulative intersection and, if necessary, searches the other moves for a witness against uniqueness. The root 24 always works by postprocessing the six-class tree. A separate signed recursion checks the displayed four-answer report against all 527 moves and the smaller reports on the specified branch. These are exact finite results for this bank.

## Why a pair test can miss joint failure, in general

**Theorem.** On any number of wires, take four mutually pairwise distinguishable signed candidates. Every report on them with at most three values is guaranteed by at most three questions, even if four-way identification is impossible.

**Proof.** Two labels, say A and B, have the same requested output. Choose a conflicting common charge for each pair. Ask the witness between C and D first. At least one of C,D drops out. The surviving endpoint can still be tested against each of A and B by its original witnesses. Both witnesses are silent to the first question and to one another because they share an endpoint. Ask them if necessary. Any possible endpoint answer pattern differs from each of A and B on at least one of these probes. In the other case report the common A,B value. This covers all branches.

For the [Shifts quartet](Families.md), all proper coarsenings therefore work while the four-way report fails. In the branch 8/0 above, A,B,C,D themselves already form an obstructed quartet with a common signed charge. This explains failure of the displayed report even before considering F and G. The direct checks cover the remaining candidates as well.

## Exactly where D4 enters

For one **fixed** record R, F15 is unchanged. If R recovers each bit then it recovers the pair, using the two decoders on the same record. Here the record is the transcript produced by a strategy. Having a strategy for each bit allows different transcripts from incompatible interactions. It does not supply a single strategy whose record covers both bits.

Consequently the full set of individually attainable reports in this branch cannot be represented as all functions of a single fixed record. Such a set would be closed under pairing. This obstruction is independent of how many bits that proposed record has. Any theory of action using only a list of separately answerable yes-or-no questions loses the distinction seen here.
