# Thirty excess incidences must form a single point pencil

[Original equal-record test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#L34-L60) · [Observation model](../discovery-recursion/STATE.md) · [Bank](bank.py) · [Incidence checks](pencil.py) · [Receipt](pencil.log)

Suppose a fixed list of 37 distinct scalar coefficient readings forces the identity of an unknown signed state. Allow all 135 singular axes, even those beyond three turns. Any shorter successful list can be extended to 37. On each support G the selected points must span G. Otherwise multiplying signs by a nontrivial character trivial on the selected span gives identical records and distinct required answers. Conversely, spanning on each support suffices by taking the span of the hits and recovering the signs. The source columns verify that every support has all 16 signs. This is the original force obstruction on a fibre, with a second application below to the remaining choices of a panel.

Write e(G) for the number selected on G minus four. It is nonnegative. Join two supports when their intersection has seven points. The graph has two sides of 135 vertices, degree 15. Each axis occurs on 15 supports per side. Thus the sum of e on either side is 15. Each axis in G occurs on seven neighbors and each external axis occurs on exactly one. Adding over the selected axes gives

    sum over neighbors H of e(H) = 6 e(G) + 1.

This identity forces the whole excess pattern.

1. If e(G) ≥ 2, no neighbor can have zero excess because such a neighbor sees total one. All 15 neighbors must be positive, hence each has excess one by the opposite side budget. But 15 cannot equal 6 e(G)+1. So e is binary.
2. Call the 30 positive supports S. Every vertex outside S has exactly one neighbor in S. **Any two positive neighbors force their common neighbors positive.** Each positive G has seven positive neighbors. The 15 neighbors correspond to the nonzero linear functionals on G by taking the kernel G ∩ H. For any two of the seven, their three common neighbors are positive. The common neighbors of those three are again positive and correspond at G to the two functionals and their XOR. Hence the seven, with zero, form a three-dimensional linear subspace. Their kernels have a unique nonzero point x in common.
3. Start with G and its seven neighbors containing x. Repeatedly add every vertex with at least two already present neighbors. For every possible (G,x) this closes to all 30 supports through x. No other choices remain. Equivalently, the graph inside this pencil is the rank-three dual polar graph. The second layer has three predecessors per vertex and the third has seven.

Thus **e(G) = 1 exactly when x belongs to G**. This is a necessary condition. The center need not have been selected. The argument uses no initial guess of that center, schedule, panel shape, fixed coordinates or access depth.

The finite checks reconstruct the incidences from the pinned native columns. They test all 28,350 local pairs and 4,050 rooted closures. The XOR is computed by symmetric difference of the two nonzero sets of functionals. The choice to study the excess vector, its graph and the arithmetic proof are supplied mathematics. The same closure can be expressed as a fixed point of Horn implications. No claim of a unique discovery procedure follows.
