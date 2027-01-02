# Minimize the number of joint turns first

The original [seven addresses](../22/Controller.md) are $5,48,58,64,104,252,197$. The first six are pair rotations. Address 197 is exceptional. Use the actual signed representatives after preparing them in the order of Papers 22. In both charts the actors 104 and 252 have a negative sign. Start with positive 5. A target is one signed noncentral odd axis commuting with h in each chart. The issue stream must work unchanged in both.

**Exact law.** Write each target in its even representative excluding 9, ignoring sign for the following count. Assign level 0 to a pair in 0–6, 1 to a six-set containing 78, 2 to a six-set avoiding 78. These exhaust the possibilities. Then
$$
\min \#197=\max(\mathrm{level}_E,\mathrm{level}_U).
$$

A pair pulse permutes the first seven coordinates and leaves the level unchanged. The special turn is a transvection by a level-one mask. A hit on a pair changes it to level one, since it replaces one of the first seven endpoints in that mask. A hit on level two has intersection three, so the output includes 78 and still has weight six. Thus no step can skip a level. A miss is inert on grades. This proves the lower bound even for inverse pulses.

The matching upper bound is constructive by exhaustive shortest synthesis on the *signed* product graph. Use weights (0,1) for the six addresses and (1,1) for 197, ordered lexicographically and added along the path. All weights are positive in this order. On extraction the first settled path is optimal since a shorter path would have a first unsettled vertex with lower tentative priority. The exact check in [compile23.py](compile23.py) tests every settled distance against the formula and replays all witnesses forward and backward. The state space has at most $(2(21+35+7))^2=15,876$ vertices since each chart has exactly 21 pairs, 35 level-one masks and 7 level-two masks. The search reaches that many distinct valid pairs. Counting cumulative level sizes squared yields the following independently verified partition.

| Minimum special turns | Signed target pairs | Worst total forward length at that minimum |
|---:|---:|---:|
|0|1,764|14|
|1|10,780|16|
|2|3,332|15|

This trades up to two more turns than the previous worst length for a bound on the expensive resource. With predecessor pointers the search takes $O(7V\log V)$ heap work and $O(7V)$ records for V vertices. The executable also retains paths. A flat issue table needs at most 16 three-bit addresses and five length bits per target pair, excluding indexing. The bound is for moving an axis. Using the axis by conjugating another pulse can require the inverse path as well.

A two-use path does not necessarily consume twelve units of nullity. Compiling the entire unitary for a *specified* chart can use a different resource. Among distinct six-sets on nine vertices, intersection 3, 4 or 5 gives joint cost 9, 8 or 6 respectively, checked by independent paired-state stabilizer enumeration in [inject.py](inject.py). In fact a singleton outside both survives. Inside just the first, its first image has size five. A hit by the second yields size $11-2r$ for intersection r, hence a singleton only for r=5. Inside just the second it ends of size five. Inside both, the second hits precisely for even r, in which case the final size is $11-2(r-1)=5$ for r=4. Counting the surviving outside singletons and the one survivor for r=5 gives the table. Pair permutations can be moved through monomials by relabeling. The [general cost theorem](Threshold.md) prices the resulting word. A chart-dependent magic state is not a common coherent factory.

## Why native profile closure alone fails

The Rust reader implements produce(x,y) by XOR on a hot pair and zero on a miss. Turn keeps the target on a miss. Two elementary pairs are hot just when they share one endpoint. Their sum then remains a pair. Zeros, pairs and their ordered braid outputs are therefore closed, including arbitrary classical adaptive selection and repetition. The actual cold factors 10,53,78 of 197 commute. Multiplication in the signed word type can record their product. It cannot by itself apply a coherent sum of identity and that product. The [physical bound](Threshold.md) even grants continuous Gaussian angles and measurements, so it addresses a much larger class than this discrete invariant.

With original roots the obstruction changes. Both [E](E.obl) and [U](U.obl) programs compute 5,69,197 by actual turns, check the three-pulse identities on eight root inputs against all eight comparisons and test signed order in the original word algebra. The signed encoding uses $X_i Z_i$ with extra Z factors from row i strictly below the diagonal. Ascending products have positive sign. The two legal orders 69·128 and 128·69 have the same unsigned profile and opposite sign. Force reports free on the collapsed read. A genuine orientation read distinguishes them. This is the Dec 21 compression test on this pair of alternatives. It does not promote a signed word value to an emitted physical rotation.
