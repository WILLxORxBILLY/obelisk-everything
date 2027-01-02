# The adaptive acquisition theorem

## What is forced

In the [same transfer problem](THEOREM.md) require recovery of the source and exact next contact or release. Keep the stipulation of one productive grade change at a time. Read a stable cut adaptively by scalar comparisons. In a joint probe the reader may compare the otherness of the two grades to a fixed vector, with one Boolean outcome. In a local probe it can compare only one grade. Even dimensions d≥8, either type.

| Observation | Minimum worst-case outcomes | Can attain the independent shortest write count W at this price? |
|---|---:|---|
| Fixed local | 2d | Yes |
| Fixed linear joint | 2d−1 | No, W+2^(d−1) |
| Adaptive local | 2d−1 | Yes |
| Adaptive joint | d+3 | Yes |

Thus **local adaptivity and fixed mixing each save one bit in isolation, while using both saves d−3**. On eight ports the last row takes 11, the first 16. The 11 bound is optimal even among arbitrary binary questions whose only job is to report source and next action. It uses only linear tests. No membership oracle for reachable cuts is charged to the reader. This is a promised-domain result.

## What is supplied

The charged library and home are as before. Stable access lasts through the adaptive decision and its chosen act. Reacquire after each write. A torn scan or concurrent replacement can invalidate the result. The resource is information returned at an interface. If both bits entering a joint XOR must first be purchased separately, the local lower bound applies. For the proposed reader the only mixed argument is the fixed otherness of the two grades. One can form that byte once locally or pay two individual comparisons for each such question. This is not instantaneous access at two separated physical sites.

## The minimum repair

### Lower bounds

The [kernel theorem](THEOREM.md) forces a minimum fixed joint panel to hide exactly (t,t). Separate panels have product kernels, so neither component can be blind.

At (t,t) any local adaptive reader follows a single branch on which each side must supply rank at least d−1. A remaining blind direction h other than t would alias a start or exit with grade t+h≠0,t. Suppose depth 2d−2 sufficed. At the penultimate node on that branch the side about to be queried has at least a two-dimensional blind space. Three or more inputs from its start or exit slab are still possible, since zero deletes at most one of four. One bit cannot finish. This proves 2d−1 even for the source alone.

For arbitrary questions, each source needs at least twice its one-grade distance in **distinct** next instructions plus release. Each side in isolation must visit enough different actors. One repeated involution cannot do a distance-two job. For a cold charged source y a side has to use t an odd number of times. With only one further actor u, displacement y+t would be t or t+u, forcing y=0 or u=y. But y and t are mutually cold, and neither t nor y can move either starting grade. Hence three distinct actors are necessary on each side. This gives W+N−1 = 5N−ε·2^m−9 different answers. The count is strictly between 4N and 8N. Even a nonlinear query tree needs depth d+3.

### Constructing balanced routes

Use the hot S(v), C(v) and cold y=v+bt notation and the shortest cold path of [part D](THEOREM.md). Keep the ordinary diagonals for **all** hot inputs. Each charged hot x visits (x,x) between (x,x+t) and (x+t,x). Replace the cold routing choices by two permutations per color.

On the n−1 nonzero indices, take a bipartite copy of the pairing graph for B(v,w)=j, including equal indices when admissible. It is regular of degree n/2−1 or n/2. For j=0 match each v to a right index w, then to a left index u different from w. For j=1 do likewise, also excluding the left partner already used for that right index in color zero. Each exclusion removes at most one edge per row and per column. All constrained matchings exist. Here is a direct Hall check.

With at most two permutation deletions, minimum degree is at least n/2−3. A set of at most that many vertices has enough neighbors. A set larger than n/2+2 meets every opposite neighborhood. For intermediate sizes use any two distinct rows. Their original pairing functionals are independent, so their union covers at least 3n/4−1 columns. At most four are deleted, leaving at least n/2+2 for n≥64. This proves Hall. Now each ordered central pair has distinct indices and never repeats. Mixed states identify the cold source. These are disjoint shortest routes with no stage register.

### Reading a cut

Probe the two heat bits B(t,L), B(t,R).

* **Both cold.** Only endpoint slabs remain. Read L+R by d−1 independent tests on the cold hyperplane. Zero difference means (t,t). Otherwise one additional local test which separates the two possible values identifies the side. Total at most d+2. For the local-only variant instead read each cold grade modulo t with d−2 tests on each. At most one index is nonzero. When both vanish the grades are t, since zero is forbidden. Otherwise one last local bit identifies the remaining coefficient. Total at most 2d−1.
* **Exactly one hot.** Read its remaining d−1 coordinates. There is one possible endpoint and at most one mixed state per color, because the hub indices are permutations. The other grade thus has at most three possibilities.
* **Both hot.** Read the remaining d−1 coordinates of the right grade. For its index and charge there are at most two hot-source possibilities (diagonal and a neighboring mixed-charge cut) and one cold central pair per color. At most four left grades remain.

At most four known distinct possibilities need at most two linear questions. For four, split two against two. After translation the three nonzero differences have rank three or form a plane minus zero. In both cases a functional taking value one on exactly two exists. Then separate each pair. This proves both upper bounds. [adaptive.py](adaptive.py) synthesizes and replays the trees, storing pre-order triples of mask, zero child and one child with integer cut indices as leaves. A mask encodes the two comparison grades in its high and low bytes.

## What remains

The d+3 lower bound prices immediate **source and resumption together**. It need not hold for source alone. Recovering chronology under hidden delays or arbitrary off-path disturbances is stronger. An interrupted scan can restart only if no unrecorded grade change races it. A missing readiness signal or unauthorized write is outside the theorem. The tree permits a direct next contact from fresh observations, but supplies neither an external grant nor proof of who physically acted.
