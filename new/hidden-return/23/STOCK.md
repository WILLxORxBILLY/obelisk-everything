## 23.9 · A live process on the Report 22 bank

Use [22.3–5](../22/ROUTE.md) on the installed 63 and 94 pair. The target vertices in circuit order have grades $7,92,71,61$. The independent odd vertices pair to one off diagonal. Each edge sum moves the target between its endpoints and leaves it fixed elsewhere. Four edges are installed in the square and the complete variant allows all six. Either sign of a duplicated actor gives the same grade action. A tap uses the current target as actor on child $Y$ or $Z$, initially at 97 and 64. A requested miss is reported as a refusal and leaves the state in place. Successful taps are observations that also write. The current frame releases the target vertex and both tap permissions. This release is a supplied interface. It is richer than the single terminal cut in 22.

**General form.** Let $N\ge2$ independent pairwise hitting vertices have a connected undirected edge graph. Each passive child $j$ has $h_j$ initial hits. Its mask $H_j$ consists of all vertices from which it currently accepts a tap. These are latent capabilities. At $x$ only $\mathbf1_{x\in H_j}$ is released. A successful tap there keeps that bit one and complements all other bits by bilinearity. Thus a recording at one site can alter future admission at every other site.

For a child of initial weight $h$ define
$$
 D_h=\begin{cases}\{0\}&h=0,\\
 \{h,N+1-h\}&h>0.
 \end{cases}
 \qquad L_h=\sum_{w\in D_h}\binom Nw .
$$
These are sets, so a repeated weight occurs once. Every mask in these layers is reachable. A tap changes size $w$ to $N+1-w$. Two taps can replace any one member by any outsider. Connected travel without taps permits these exchanges independently on each child. A positive child has a first tap. An empty one is frozen.

<!-- page -->

## 23.10 · The quotient, the window and the exact experiment

**Point theorem.** The minimum predictive state is $(x,H_1,\ldots,H_m)$, with exactly $N\prod_j L_{h_j}$ values. The frame and this tuple determine all actions. Conversely from a common position, walk to a vertex witnessing a differing bit. A single covering walk from each start distinguishes the whole starting tuple by its full transcript, so the point kernel also has full row rank. No sign is predicted. In odd dimension with $2h=N+1$, the two parity layers of 22.14 yield the very same masks. The grades need not coincide.

**Window theorem.** In any reported segment let $S$ be the set of visited sites, $d=|S|$. Undo known toggles *on the reported bits* to get each child's initial values on $S$. For a consistent segment with $a_j$ initial ones observed on $S$, the exact number of possible current predictive points, allowing all starts, is
$$
             \prod_j\sum_{w\in D_{h_j}}
                            \binom{N-d}{w-a_j}.
$$
Use zero outside the binomial range. Indeed every unvisited completion of an allowed size generates those same answers. All known changes are permutations, so none of the completions merge. This is backward inference without any executed inverse.

Consequently no finite lag suffices if any child is active. Choose two masks containing a common vertex but differing elsewhere, possible also for $N=2$ by using weights one and two. Repeat a successful tap at that common vertex arbitrarily often. The reported frame is unchanged. A remote discrepancy persists and can be queried later. With no active children the frame alone works.

A covering walk also separates any two distinct **sets** of current points in a frame. Its transcripts identify the starting point injectively, so the two sets give different supports. Supplied different distributions on those points likewise give different transcript probabilities.

<!-- page -->

## 23.11 · An exact price for active identification

For any active child define $q_h=N$ if its two allowed sizes are consecutive and $q_h=N-1$ otherwise. Put $q=\max_h q_h$ over active children. With no active children one initial site suffices. Starting at a fixed vertex, the minimum worst-case number of moves needed to identify the point is the shortest walk visiting $q$ distinct sites, counting the initial site. Taps, refusals and adaptivity cannot reduce this price.

**Proof.** The window count is one after full coverage. If a single site is missing it has at most one completion unless consecutive weights are available. Conversely for consecutive weights $k,k+1$ answer the first $N-1$ new sites with any fixed sequence of $k$ ones and $N-1-k$ zeros. The last bit retains both possibilities. In the other active case choose an available weight $1\le k<N$ and answer the first $N-2$ new sites with exactly $k-1$ ones. The remaining pair can be filled in two ways. These prescriptions are for original bits. Carry through the known toggles for the actual answers, and fix the other children arbitrarily. At every stop before the required coverage a common history still has two completions. This adversary is consistent with a fixed starting point along every realized policy branch. It proves the lower bound even for promised successful moves only.

For 22 both children have allowed sizes two and three. All four vertices are required. Three moves suffice on either graph. In contrast the longest shortest **pair** distinction is two on the square and one on the complete graph. More generally the first distinguishing distance is the distance to the nearest differing site. Common taps toggle exactly the same coordinates until a difference becomes visible.

For these prices a frame is read at every visit. Asking only for a terminal grade or supplying independent access to all masks changes the answer.

<!-- page -->

## 23.12 · Unknown starts can cost more than the process

Initialize by the entire point fibre of the reported frame, with no prior weights. The exact observer state is the set of possible current points. It consists of the independent mask layers restricted to specified bits on a common connected visited set containing $x$. Conversely any such nonempty restriction can be reached by traversing that set without tapping and ending at $x$. Allow every initial frame. Count **distinct subsets**, since different tours can specify the same set. A reset to the installation produces a singleton already attainable by a covering tour. This proves both completeness and minimality by 23.10. The same count holds under a uniform full-support preparation, since permutations preserve uniformity on the surviving points.

| Quantity | Square | Complete |
|---|---:|---:|
| Actual signed states from 22 | 3,200 | 3,200 |
| Public frames | 16 | 16 |
| Point partitions at depths 0, 1, 2 | 16, 196, 400 | 16, 400, 400 |
| Largest point fibre | 36 | 36 |
| Exact unknown-start observer states | 932 | 992 |
| Maximum behind one frame | 81 | 85 |
| Additional binary width at that frame | 7 | 7 |

For each bit, a hot frame allows six masks and a cold one four. Thus even the known-start machine can need six extra bits behind a frame. A full observer index takes ten bits versus nine for a point. The larger count is a memory price for the supplied uncertainty. An implementation need not physically store a set of hidden worlds.

[Python](stock.py) projects all signed edges, compares forward refinement and restriction enumeration, and tests the binomial law. [Rust](checks/audit.rs) starts from independent vertex coordinates, computes transitions on grades instead of masks, and determinizes the reported branches. Both counts include refusals.
