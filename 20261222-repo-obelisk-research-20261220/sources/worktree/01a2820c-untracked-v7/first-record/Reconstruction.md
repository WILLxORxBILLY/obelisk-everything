# Recovering the first distinction from the relation

## Start with actual Obelisk sites

Work on one meridian and on the common two-lift range $0<a,b\le1$. The site $(b,\theta,1-a)$ has the two setpoints of depths $a$ and $b$. If $a<b$, it is a strict exterior cell. Its swap is strict interior. The diagonal is exactly the lateral interface. This follows from the [native definitions](../../../core/Obelisk/Primitives.lean) and [pair recovery](../../../core/Obelisk/Pairs.lean). Restricting to positive depths avoids the unpaired axis. We do not assign an angle or a physical length to a mark.

There is an immediate distinction even if no question is asked. The set of strict sites with first depth $a$ gives an order cut in the second coordinate. For $a<b$ in the rational or real interval, $t=(a+b)/2$ gives opposite field memberships at $(a,t)$ and $(b,t)$ in pair coordinates. Neither boundary point has been used as a test. The existence of an intermediate depth suffices. See `open_cut` in [FirstRecord.lean](FirstRecord.lean). A static difference in extensions exists whether or not a detector uses it.

Now remove much more. For a set $V$ of marked depths take **all** strict pairs in each field. Keep only the two sorts and the relation

$$
R(s,t)\quad\Longleftrightarrow\quad
\text{some projection of }s\text{ equals some projection of }t.
$$

This relation is a formula of two native maps (`incidence`). It is not an observed history. Forget both coordinates, the marks themselves, the diagonal, the names of the projections, the order, and even which interior site corresponds to each exterior site. Labeling the two sides by two-subsets for the proof gives $R(e,f)=1$ precisely when $e\cap f\ne\varnothing$. Row and column names may be permuted independently.

This choice of reduct matters. Two sets named interior and exterior with no incidence data would allow arbitrary independent permutations and have no such recoverable marks. The full menu is a mathematical restriction of the native domain. Sparsity of an actual sample does not imply completeness.

## A coordinate-free inverse

A rectangle consists of a family of rows and a family of columns such that every cross entry is positive. Take all **maximal** rectangles with at least four sites on each side. For $|V|\ge5$ these rectangles are exactly

$$
S_i^{\rm left}\times S_i^{\rm right},\qquad S_i=\{e:i\in e\}.
$$

Here is a direct proof. If two rows are disjoint, the columns can only be the four ways of taking one endpoint from each (`four_only`). To have four columns one must take all four. Only the two original rows can hit all four. Thus with at least four rows and columns, rows intersect pairwise. Three pairwise intersecting distinct edges either form a triangle or have a common endpoint. Only the three sides of a triangle meet all its edges (`triangle`). Any fourth forces a common endpoint. Three edges through the same mark with distinct other ends force every opposite site to contain that mark (`three_arms`). Maximality fills both stars. Conversely each full star pair is maximal.

This proof applies to infinite menus as well. It supplies actual definitions in the erased structure. For the finite algorithm, enumerate row quadruples, keep their common columns when there are at least four, close back to all common rows, and deduplicate. A recovered mark is one such pair of sets. A site belongs to exactly two marks. Two opposite sites correspond exactly when they belong to the same two marks. No initial pair correspondence is needed.

**What survives?** The two roles, mark identity, pair membership and opposition are recoverable. Every permutation of the hidden marks preserves $R$. No individual mark, numerical depth, preferred direction, total order or clock is selected. At $n\ge5$, the sort-preserving automorphism group is exactly the mark permutations since a site's two memberships determine it. An anonymous boundary can have a determinate number of distinctions even if none has a preferred name.

## Why every smallest classical realization gives the same answer

Let a classical explanation assign arbitrary sets of labels $L(e)$ and $U(f)$ with $R(e,f)$ iff the sets intersect. The labels cover the positive entries by rectangles. The sets may initially have any size. The question is the minimum size of the common label alphabet. This is Boolean rank, distinct from the number of local row records.

For finite $n\ge5$, count only pairs sharing **exactly one** mark, using the original labeling for the proof. There are $n(n-1)(n-2)$ such ordered cells. One star rectangle covers $(n-1)(n-2)$ of them. Any rectangle contained in a star attains this number only if it fills the whole star on both sides. For all other rectangles the following bounds are strict.

* A singleton on one side has at most $2n-3$ partners. Two distinct sites on one side have at most $n$ common partners, or four if disjoint. These give area at most $2n$.
* With three or more on each side, a pairwise intersecting side either forces a common star or gives only a triangle, of area at most nine. If a side contains disjoint edges, its opposite side is contained in the four cross choices. All four would leave only two sites on the first side. Three of the four form a path with three edges. Exactly three two-vertex sets cover that path, so the area is at most nine.

Since $\max(2n,9)<(n-1)(n-2)$ for $n\ge5$, at least $n$ labels are needed. Equality forces every rectangle to be a full star with no duplicated exclusive entry. The minimum explanation is unique up to renaming. The two-element membership of each site has been **derived** within this explanation class.

For a general infinite menu the same large rectangles still reconstruct every mark. We make no uniqueness assertion about all covers having minimum infinite cardinality. An extra redundant label need not increase an infinite cardinal.

### Why four fails exactly 30 ways

At $n=4$ each row misses precisely one column. Reorder the missing pairs to the diagonal. With $k$ labels the six row sets must be incomparable. If $L_i\subseteq L_j$, column $j$ could not meet $L_i$ while missing $L_j$. Each permutation of $k$ labels contains at most one row set as a prefix, so $\sum_i1/\binom{k}{|L_i|}\le1$. Six sets require at least four labels. Equality at four forces all six two-subsets. A missing column must be the full complement of its paired row, since omitting another available label loses a required intersection. All $6!$ assignments work, with $4!$ renamings per solution. Hence 30 inequivalent minimum explanations. At three marks every entry is positive and one shared label suffices. [Switch among these regimes](index.html#lab).

The Boolean rank of this uniform intersection matrix and its largest identity submatrix are established combinatorial results. See [Parnas and Shraibman, *On maximal isolation sets in the uniform intersection matrix*](https://arxiv.org/pdf/1907.11632). The rectangle proof here also determines the minimum covers and their failure of uniqueness at four. No priority is claimed.

## How many records are forced locally?

For $n\ge4$ any two distinct rows differ on a column. Choose an endpoint unique to one row and a second mark outside the other row and different from the chosen endpoint. This column hits the first alone. Thus if $R$ can be decided from a separate record of each site, both encoders must be injective (`separates`, `local_forced` and `recovered`). Exactly $\binom n2$ local states per side suffice and are necessary. For $n=3$ a constant works.

There is a sharper operational count if a record consists of answers to a fixed list of actual opposite-site comparisons. Draw the chosen probes as a graph $H$ on marks. The profile of $\{i,j\}$ lists all edges of $H$ incident to either endpoint.

**The least number of fixed probes is five at four and five marks, and $n-1$ for $n\ge6$.** At three no list separates.

Two offers sharing $u$, say $uv,uw$, collide precisely when $v,w$ are both isolated in $H-u$ or form a component of size two in $H-u$. This follows by removing the common incident edges of $u$. The remaining incident edge sets must coincide. Two disjoint offers collide precisely when their four vertices have no edges to the outside and every edge among them runs between the two offers.

There can be at most one isolated vertex. A two-vertex component is impossible by choosing a third vertex $u$. In any larger tree component consider an endpoint of a longest path. Its neighbor has either two leaf neighbors, or degree two. In the first case deleting that neighbor leaves two isolated vertices. In the second, deleting the third vertex on the path leaves an isolated edge. Both force collisions. Every nontrivial component must therefore have at least as many edges as vertices. This gives the lower bound $n-1$.

At equality there must be one isolated vertex. There can be no leaf because removing its neighbor would produce two isolated vertices. The other components are cycles, by degree count. A triangle fails on deleting a vertex and a four-cycle fails on its two opposite-vertex offers. Conversely a disjoint union of cycles of length at least five and one isolated vertex works by both collision criteria. A single cycle on $n-1$ marks attains the bound for $n\ge6$. For five marks a five-cycle works. At four, every probe removes exactly one row from an otherwise constant column, so five probes are necessary and sufficient.

The failed four-probe path on five marks illustrates the need for both collision criteria. On AB, BC, CD, DE the rows AC and BC both give 1110. The [kernel](native.txt) and [independent enumeration](checks.txt) agree on all 162 minimum five-mark lists considered as unordered probe sets.

## What changes if matching is ordered?

Here we add a different operation. A site is an ordered pair and $ab\cdot cd=ad$ when $b=c$, with a common failure symbol $0$ otherwise. Failure absorbs multiplication. The equality check uses the shared setpoint. Treating the result, including failure, as a total reusable operation is an extra choice.

Any record map for which this product can be computed on records is either constant or injective. If one nonzero site has the same record as failure, multiplying on the left and right transports the equality to every site. Otherwise two different rows can be separated by a left multiplier matching exactly one, and different columns by a right multiplier. The complete argument is checked as `all_or_none`. The minimum nonconstant record therefore has $n^2+1$ values. Forgetting failure would invalidate this argument. A rule required only on successful joins can send every endpoint through the same coarsening, joining the coarsened pairs after being told success.

With complex linear combinations and reversal as adjoint, $ab\mapsto |a\rangle\langle b|$ gives the standard matrix units. The ordered diagonal records are orthogonal projectors. On a nonzero unital representation of this matrix algebra the sum of diagonal projectors is the identity and equivalent diagonal projectors all have the same nonzero rank, so the least dimension is $n$. The [native operator checks](native.txt) include all 256 products at four marks. This algebra describes possible operations. It contains no requirement that one be executed.
