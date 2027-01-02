# What survives an arbitrary next encounter?

[Group theorem](Group.md) · [Ordered verification](dist.py) · [Anonymous verification](metric.py) · [Formal lower bounds](formal/Power.lean)

A scheduled realization can fail between its endpoints. Here the question is whether some other realization could make **every prefix** safe. Work with a connected undirected graph P of possible physical cuts and elementary moves, including reachable intermediate cuts. Raw F18 gives such a graph since a turn is its own inverse. Stationary offers may always be included. Let T be a rooted tree of required service states. Specify some physical calibration cuts S and a required state $f(s)$ at each. Inconsistent requirements at a single cut already fail. Distances count unit edges. No distribution or elapsed time enters.

## 1 · Arbitrarily reinterpreted moves

Allow a physical step to be interpreted differently at each cut, including as no change. Even allow a decoded jump of at most b service edges. The b = 1 case permits arbitrary unlabelled logical transitions or stuttering, without checking the offered pair.

**Extension theorem.** A total readout agreeing with the calibration and respecting that bound exists exactly when

$$d_T(f(s),f(t))\leq b\,d_P(s,t)\qquad(s,t\in S).$$

Thus the optimal integer bound is the largest ceiling of the ratios over distinct calibration points, zero for a singleton. This is a tree-valued instance of metric extension. The proof also gives an equivariant construction for symmetries preserving the root and the calibrated request. It does not supply a physical clock or a selector.

**Proof.** Necessity follows on a shortest path. For sufficiency let $h_s$ be the depth of $f(s)$. At x take the ancestor of $f(s)$ at depth

$$r_s(x)=\max(0,h_s-b\,d_P(s,x)).$$

All these ancestors lie on one branch. If the common prefix of two target paths has length l, two residual depths both strictly greater than l would imply $d_T(f(s),f(t))>b(d_P(s,x)+d_P(x,t))$, impossible. Choose the deepest residual ancestor. The vertex is unique even when the maximizing index is ambiguous. At each calibrated cut its own target wins. At adjacent x,y the two maximum depths differ by at most b. If their chosen ancestors are comparable, this suffices. Otherwise let l be their common depth of agreement and s,t maximizing indices. Their distance is

$$h_s+h_t-2l-b(d_P(s,x)+d_P(t,y))\leq b.$$

The last step uses the route through x and y. All operations commute with the stated symmetries. This proves sufficiency. A readout with $b>1$ is only an estimate of how badly the service can be compressed. It cannot count the skipped moves as enacted.

## 2 · A stricter criterion retaining the actual proposal

Suppose each physical edge has one assigned proposal label, possibly state-dependent, used in either direction. Each service edge has one label and adjacent edges have distinct labels. A move must be stationary or follow its assigned label. The following finite **binary clause** test is exact for safety at all prefixes with the supplied calibrations.

For each oriented-away-from-root service edge e remove from P all physical edges carrying its label. Give each resulting connected component one bit for e. At a physical vertex x read its bits by looking up its components.

1. Fix the bits of every calibrated x according to which service edges lie on its path from the root.
2. At every x require a child bit to imply its parent bit.
3. At every x forbid two sibling bits both being true.

Each condition is a unit clause or a clause on two bits. Necessity holds because the cut across e can change sides only through its own label. Conversely the true bits form exactly a path. Adjacent physical states can differ only on edges of the assigned label. A path in T of length at least two would then have two consecutive edges with the same label, excluded by hypothesis. Decode by the terminal vertex of the true path. This proves sufficiency. An extra requirement to recognize progress or to execute a particular edge can be included by calibrating its two endpoints. Arbitrary existence of a next move is a separate reachability condition.

**Consequences for the eight.** The [disjoint replacements of Report 50](../compulsion/bypass/README.md) imply that deleting any six unordered slot pairs from the full live orbit leaves it connected. In brief, for an elementary desired hit from x to y use either the direct pair or one of the six remaining helpers r. Choose a shortest chordless path from r to the pair. Add its successive internal grades into r, then with temporary names 0,1,2 for x,y,r perform one of 02 21 02 21, 21 02 21 02, 12 21 02 21 12 according as the helper hits only x, both, or only y. Restore the helper by reversing preparation. Every replaced contact uses r as the unique vertex farthest from the pair, so the seven lists have disjoint unordered supports. Apply this at every required step.

Hence if the physical edges carrying a service edge's label use at most six unordered pairs, its bit cannot change anywhere. In particular, **every readout into a tree that respects actual contact labels, even with arbitrary invisible stuttering, is constant** on the full connected orbit. The conclusion survives dynamic reassignment within that bound. Seven is sharp for a single binary distinction. Track whether one slot holds a chosen grade, and label the seven incident slot pairs with that logical question. Nothing outside them can change it. This is a safety realization of a bit, with no guarantee of progress or enactment. It supplies no authority to reassign a seven-pair family to one actual physical site.

## 3 · Exact numerical obstruction on the earlier service

Rebuild the ordered trees of [Report 51](../encounter/First.md). There are 553 E and 2,793 U cuts. Require agreement on each exact ordered roster at its serviced state. Allow any intermediate interpretation whatsoever with no label constraint.

| Actual launch | Largest tree separation at raw distance 1 | At distance 2 | At distance 3 | At distance 4 | Sharp b |
|---|---:|---:|---:|---:|---:|
| E | 1 | 3 | 4 | 24 | 6 |
| U | 5 | 24 | bounded by 26 | bounded by 26 | 12 |

The stated entries at exact distances 1 and 2 and for E at 3 and 4 strictly exceed the preceding maxima, so shorter paths cannot explain them. To reproduce, extend every calibration by one raw hit, recording its predecessor. From every inequivalent starting prefix extend to radius three in E and one in U, then join to those recorded predecessors. The [checker](dist.py) verifies rather than assumes orbit coverage under the launch symmetries. The resulting witnesses attain the listed distances. Greater raw distances cannot increase the ceiling since the two tree diameters are 24 and 26. Section 1 proves that these bounds are attainable as total readouts.

For U the following two paths from its root share no first edge. They are 24 steps apart in the tree. From the first endpoint issue just 76 06 to obtain the second *ordered roster*.

~~~text
07 41 01 35 70 07 06 70 07 61 13 70
70 41 71 35 07 70 76 07 70 61 13 07
~~~

In E, the analogous bridge from one leaf to another is 04 10 15 54. [All shortest witnesses](evidence/dist.log). These give the sharp lower bounds even with a decoder that reads every grade and knows the launch. Allowing an intermediate state to be temporarily unreadable does not turn these two or four actual hits into 24 services. If only selected returns are advertised, the decoder must exclude some raw visits to those very same calibrated endpoints, requiring information beyond their current contents.

## 4 · How much can be hidden by changing the code?

With no names or reference coordinates, a scalar such as service depth obtained from the eight by their mutual comparisons is a function of unlabelled graph shape. Even seeing all B comparisons between expressions made from these eight by turns and binary disagreement gives no more chart-free scalar information. Induct on the expression to obtain its coefficients in the delivered basis from the comparison table. Finally quotient by simultaneous permutations. An additional register, ordered external frame or a reading of an absolute grade would change this premise.

The raw orbit projects onto **1,242 shapes of diameter nine**. Distances from E and U have maxima nine and eight respectively. Every physical path projects to a walk, and every shape walk lifts from any representative by transporting its next proposal through an isomorphism. Exact adjacency matching after the walk filter, exhaustive closure under every proposal and breadth-first distances from every shape prove the count. [Machine data](evidence/metric.json) · [Distance profiles](evidence/metric.log).

Thus even with a complete redesign of the internal correspondence, every unlabelled depth observable that starts at zero and rises by at most one per actual hit has value at most nine from E or eight from U. Each scalar bound is sharp by distance itself. When one function must vanish on both launches, distance to the nearer gives sharp maximum eight. No such redesign can cover the required activation depths eleven and twelve. This argument concerns a readable state at every cut and supplies no scheduling primitive.

On the actual calibrated shapes the bounds are stronger. Forget slot identities and retain only the E path or the two distinct U arms (ordinary and V). A single physical edge connects the shapes E2 and E11, using 76 on the printed E2. A single edge connects U4 to V13, using 45 on the printed U4. The optimal bounds are **9 and 17**, by Section 1 and the exhaustive shape distances. If matching all three arms with a deliberately identified launch root, the optimum is **24**, attained across E11 to V13 by 62 on the printed E11. This last experiment intentionally forgets the distinction between launch roots. It is distinct from requiring a persistent bank identifier throughout a connected physical orbit.
