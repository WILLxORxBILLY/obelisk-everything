# The full signed calculation forces a six-turn deadline at equality

[Raw inputs](raw.py) · [Full signed recursion](raw.cpp) · [All horizon values and extrema](evidence/raw.log)

This second method works directly on 4,320 distinct signed states. Read the ten starting coordinates from the original panel statement, the actor permutations from the comparison cases and all the answers from the original coefficient table. No supports, sign-extension lemma, rank, adjacency, hit mask or previous decision tree is used.

Group the surviving states by the vector of ten ternary answers. Singleton groups are finished. Every larger group pays its size for one move, then independently minimizes over actors. Stop pricing at the specified depth regardless of success. The full chart can emulate any number of individual measurements there. A known slot permutation or sign change only relabels its observations. The resulting values exactly minimize the sum of truncated lengths. All relaxed paths can be continued if necessary because the accessible bank coordinates distinguish the states.

Along with each minimum keep the least and greatest number of states paying for each turn among the minimizing policies. At a tie take the coordinatewise extrema. At independently observed groups add their extrema. Every individual extremum is attainable because each group may choose a different continuation. The log lists the horizon, total charge, cumulative cache size and intervals in chronological order.

At horizon seven the following necessity holds for **every** policy attaining mean 398/135, regardless of its number of readings. Write n_j for the number of states requiring turn j, over the whole bank.

* n₁ = n₂ = 4,320, n₃ = 2,080 and n₄ = 1,152.
* 576 ≤ n₅ ≤ 640 and n₆ = 864 − n₅.
* n₇ = 0.

To see why the ranges apply also to policies using fewer observations, simulate their choices with full observation and stop as soon as a singleton is obtained. Any strict improvement before the cutoff would contradict optimality. No positive-length tail after the cutoff is possible at equality either. Thus minimizing the unconditional mean actually **forces** a worst-case cap of six. It also forces exactly 2,240 states to take two turns and 928 states to take three. The intervals alone do not certify every intermediate integer.
