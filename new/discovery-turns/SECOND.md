# A direct search on the missing distinctions

[Input](other.py) · [Search](other.cpp) · [Exact comparison](other.sh) · [Receipt](ledger/other.json)

Keep the same internal candidates and tight reference as in the [census](CENSUS.md). Remove the hypothesis that two centers describe the excess and discard all lists of allowed exterior completions. The only information needed from each support is which sign assignments each observation distinguishes from the first one. The executable ignores the earlier search's exterior equations, seed panel and prices.

On one support, let R be the set of assignments giving the same readings as the first. This is a translate of a binary character group. A new reading keeps R unchanged or halves its size. Therefore log₂|R| more productive readings are necessary. When the group has one member all sixteen are distinguishable, since every relative sign character occurs from the first assignment.

Each of the 30 partitions has eight supports with disjoint exterior octets. On every partition, the number of remaining slots minus the sum of the eight log sizes starts at two. Each proposed reading consumes one slot. In a partition it either pays for one missing sign bit or uses up one unit of slack. When slack reaches zero, every future reading must separate some still indistinguishable pair in that partition. Exclude all other candidates. Reject any unresolved pair with no available distinguishing reading.

Choose a remaining pair with the fewest possible distinguishing readings. Branch on the first such reading included by the panel, excluding preceding choices to avoid duplicate branches. All valid panels belong to a branch. At full cardinality test every surviving set for size one. If all sets became trivial before then, the earlier minimum of 38 would fail and the assertion would abort the check.

This implementation visited **1,394,961 nodes**. Its 17 normalized results are identical as sets of actual grade numbers to the first run, checked by direct file comparison. Thus the two-center lemma has a computational cross-check from an elimination that only uses the fibre obstruction and remaining slots. The computations share the reduction to a tight reference and the normalization of the internal readings. Their node counts measure different units of work.
