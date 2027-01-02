# The cost hidden in a travelling word

A program can omit all intermediate ancestral *answers* and still need information about **which operation goes where**. Fix a labelled positive binary tree with n independent leaves. A designated terminal read is at depth k, counting edges to the root. Inputs to preparation are the tree shape, its positivity promise and the designated leaf. The alternating comparison table on the leaves is otherwise unknown. Advice or binary questions refer to that structure only, never to the unknown travelling case. The emitted word uses the leaf turns and one fixed terminal read. This prices deterministic exact scheduling with no branch on a private case. Case-dependent selection is a different information channel.

**Sharp preparation theorem.** The worst-case price to attain n−1 turns is exactly **n−1−k structural bits**, even with arbitrary yes/no questions or arbitrary advice.

*Upper bound.* In [the constructive compilation](CARRY.md), the k internal nodes on the path to the reader are already ordered. At every remaining internal node ask which child meets the current accumulated profile. Exactly one does by the positive promise. Each query is one Boolean comparison of two prepared structural expressions. There are n−1−k such nodes. These are bit costs. Preparing an expression to compare can entail other work.

*Lower bound.* Assign one binary variable to each of the choose(n,2) leaf comparisons. Every pattern occurs on independent leaves by adjoining n dual axes and using the block matrix with upper left block the chosen alternating table, off-diagonal identity blocks and lower right zero. This is nonsingular. The n−1 positivity equations say the parity across the two children of each internal node is one. Their nonempty supports partition the leaf pairs by least common ancestor. They are independent.

At the n−1 turn limit every non-reader leaf must be used exactly once and must be hot when appended in reverse travel order. Thus a fixed word gives a second partition, grouping pairs by the later leaf in label-building order. Each of those n−1 parities must also be one. Form the bipartite incidence graph of the two partitions. Each leaf pair joins the two classes to which it belongs. The combined constraint rank is 2(n−1) minus the number of connected components. Indeed a row dependence assigns equal binary coefficients across every edge, hence exactly one free coefficient per component.

The k subtrees hanging off the reader path partition all non-reader leaves. For each such subtree, every later-leaf class in it joins the very same split class through the pair consisting of that leaf and the reader. Every split class has an edge. Thus there are at most k components. Relative to the promised diagrams, a given word works on at most a fraction 2^−(n−1−k), with inconsistent systems counting as zero. Covering all diagrams needs at least 2^(n−1−k) words. A binary policy with a smaller worst-case budget cannot output that many. This also prices a fixed-length advice alphabet. It assumes the schedule has no free access to the undisclosed diagram.

## Exact information versus turn tradeoff on a family

Start at leaf a. Append m disjoint positive pairs by a left-associated tree. Within each pair uᵢ,vᵢ exactly one endpoint meets a, controlled by an unknown bit. Distinct pairs are mutually silent. All 2^m settings obey the promise, and the bilinear extension above retains independence. With p structural bits, 0≤p≤m, the exact worst-case turn count is

    3m − p.

Read p switches, spending two turns for each known pair in the appropriate order. For each unknown pair use three turns by conjugation, Tᵤ Tᵥ Tᵤ = Tᵤ₊ᵥ. Each pair sum meets the running profile. Reverse the label-building word for travel.

For the lower bound any working word uses both members of each pair. Whenever it spends just two turns on a pair, the first of them in label-building order must meet a. Its mate is absent at that moment and all other pairs are silent. Even if the word also uses turns by a, it cannot evade this necessity. A word of length L therefore fixes at least 3m−L switches. At most 2^(L−2m) settings per word and 2^p possible words must cover 2^m settings. This gives the lower bound. Extra advice cannot improve the 2m minimum. The result is for this family, with no claim of that tradeoff for all tree shapes.

## Verification

[prepare.py](prepare.py) uses eight native 14-port instances at m=3. Native force selects the structural bits, then each diagram tests all 15 policy words across the four preparation budgets, including deliberately wrong choices. [One such suite](data/Chart5.obl) · [Native coverage](data/Keys.obl) · [Swift Core minimum](data/PrepCore.json). Each of the 720 possible six-turn permutations works on exactly one of these eight settings. Zero advice requires nine turns, then eight, seven and six with one, two and three bits. The additional binary rank audit checks 32,054 pairs of plane tree shapes and labelled orders up to six leaves. [Exact data](data/prepare.json).

The finite audit is exhaustive in the stated ranges and factorial in the number of leaves for explicit order enumeration. It is not required by the constructive recursion. A direct dense comparison-table implementation can maintain leaf masks and evaluate each structural parity in O(n²) scalar bit operations, giving an O(n³) bit-operation upper bound for preparing a route, with O(n²) bits for the table. Actual comparison topology, transport, synchronization and loss are outside this model.
