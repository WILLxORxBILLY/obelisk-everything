# One wrong exchange and the price of a reusable record

## 1. What is forced

**Result.** In the formulation below, the lexicographic minimum is one supplementary bit and zero `change` nodes per addressed request. Every minimum yields an alternating order bit, the hit rule on active pairs and a path of possible moves. Transport becomes positive after a free change of coordinates. No signed word, projective action, invariant disagreement, frozen order bit, nearest-neighbor graph or positive transport is assumed. On a connected network with a branch or cycle the sharp cost at the same width is one `change` in the worst request. The result includes the refusal branch of each update.

**Cases and question.** Use an even mutually positive F8 frame of size $n\ge4$, obtained at $n=8$ from the [historical J8 production](../selection/CHARGE.md). A live batch is an ordered list $w$ of distinct frame grades, including every sublist and every ordering. Its retained profile $x$ is the XOR of the list. In this frame $x$ is equivalent to the full membership vector, using only fixed comparisons. Append an unused grade by address. The recorder does not know which challenge will be made later.

The decoder is handed two candidates for the **current** batch, one correct and one obtained by interchanging a single pair of entries. It must identify the correct candidate. Equivalently, it can be asked for the correct reply to a supplied distinguishing mechanical probe on those two alternatives. It is enough to cover adjacent interchanges of the *list positions*. The decoder's side information is the candidate pair, never available to the encoder in advance. A choice of target is essential. This is a specified F15 comparison problem, not a universal obligation to remember every permutation.

**Actions and cost.** For each named command the controller may apply one fixed F18 turn simultaneously to the live grades, leaving the list positions intact, or leave the list unchanged. The resulting list must still be legal. This is the pointwise action of the same linear map on an acted-on factorization. An individual step is one request, not a word of several turns. Demand reachability between all singleton addresses by request sequences. The persistent state is $x$ and a supplementary code which may initially depend on the entire history. The code can change on every step. It must update correctly under arbitrary continuations. Compare first the worst supplementary width, then the maximum shared Boolean product count to form the whole next record for one externally addressed command (including each fixed legal append on its domain), using the F9–11 `other`/`change` model. Constants are allowed. All raw profile comparisons are linear inputs. No extra nonlinear inputs, free data-dependent program dispatch or external history tape. Count the identity branch too. This formulation optimizes the monitor, not the cost of manufacturing its operands, performing the F18 turn, or evaluating arbitrary decoder questions.

### A real F18 distinction, with no input sign

Take $e_i$ as the edge $\{0,i\}$ in the even-subset space on $n+1$ symbols. Binary addition is symmetric difference and pairing is intersection parity. The comparison matrix agrees with the frame and is nonsingular for even $n$. The turn $T_{e_i}$ acts as the transposition $(0\,i)$, because it toggles the two coordinates precisely when they differ. Applying the successive turns of $w=(i_1,\ldots,i_k)$ therefore implements the cycle $(0\,i_1\,\ldots\,i_k)$ on symbols. Its action on pairs determines the permutation, since a vertex is the intersection of two incident pairs. Every ordering gives a distinct mechanical product. A differing action on one basis profile is separated by an F8 probe by nondegeneracy. This also recovers the historical [Order.obl](SOURCES.md) two-factor test. The construction does not access a phase register.

### A minimal bit, without imposing a two-sheeted lift

Fix a subset $S$. The graph of its possible orders has an edge for each disputed candidate pair. The hidden-encoder problem is exactly proper coloring. Unlike a fixed single target on each fibre, this problem includes decoder information. A coloring works because the candidate colors distinguish the two cases. Any equal-colored edge is a collision for that challenge.

At size $k\ge2$ the adjacent exchanges alone generate all permutations, so their graph is connected. Each adjacent exchange flips inversion parity. Hence the minimum is two colors, and **every** binary solution on this subset is
$$
p(w)=\operatorname{inv}(w)\bmod 2\ \oplus\ g(S).
$$
The reference enumeration for inversions is arbitrary. Every transposition flips this bit. At sizes zero and one only a single order exists. More generally, for any menu of transposition challenges, the necessary and sufficient condition to force the same binary partition among static codes is connectivity on each fibre. On disconnected components flip the two colors independently. A spanning tree of $k!-1$ comparisons per fibre suffices in the static pairwise formulation. Composition can reduce that menu further. With all orders extendible by a common suffix, a connected challenge graph at the full set alone forces the bit on every smaller nontrivial set. Indeed two prefix orders of opposite parity extend to full orders of opposite parity, which cannot receive the same deterministic state before that common continuation.

This is a reduction to an ordinary mechanical error-detection question. If asked to identify the entire ordered product without candidates, $k!$ colors are necessary by the cycle calculation. If asked only to recover the sum, one color suffices.

### Reuse at zero product cost forces the hit law

**History dependence is removed by closure.** Even if several histories enact the same list, at size at least two all their bit values must coincide. Otherwise the opposite candidate would have no color left. With only the connected full-size challenge this argument applies to full lists, then extends to every shorter list as follows. For each fixed free append $i$, the new bit is affine in $x,p$ on its legal domain. Its coefficient of $p$ has to be one. Take two orders of the other $n-1$ names differing by one adjacent exchange and append $i$. Their required colors differ while $x$ is identical. Thus every append preserves a bit difference at fixed $x$. Extending any two histories of the same list by the identical missing suffix would propagate a hidden discrepancy all the way to a single full list, impossible. This also forces canonical tags at the empty and singleton sizes, without assuming any special reset convention.

A nontrivial fixed turn sending one live $e_i$ to a different frame vector $e_j$ must have actor $e_i+e_j$. It transposes those two addresses on every grade and fixes all others. Actors outside this form cannot make a nontrivial legal move. For an addressed pair write $x_i,x_j$ for its occupancies. Let $h=x'_i\oplus x_i=x'_j\oplus x_j$ be the membership change and $t=p'\oplus p$ the tag change. Both are affine functions of the old record at zero cost. We allow the attempted act to depend on that record. Only its effect needs to be recovered here.

1. On $00$ both changes vanish. Two other occupied addresses give both tag values on this same profile, removing any coefficient of $p$ in either affine function. The empty batch and each outside singleton then kill the constants and all spectator coefficients. Thus $h,t$ depend linearly only on $x_i,x_j$. This is why the bank includes the short batches.
2. On $11$ membership cannot change. Thus $h=0$ or $h=x_i\oplus x_j$. In the latter case both directions of every hit are enabled, irrespective of spectators or tag. This obtains reversibility of motion without assuming it.
3. When $h=0$ both unequal inputs leave the list fixed, forcing $t=0$. Otherwise $10$ and $01$ traverse the same list edge in opposite directions. The canonical tag returns on a backtrack, so the two coefficients of $t$ are equal. Hence
$$
t=\delta_{ij}(x_i\oplus x_j),\qquad \delta_{ij}\in\{0,1\}.
$$
In particular the tag is unchanged on $11$. Executing that swap on the factors would exchange two entries and flip the bit. It is therefore forbidden. The $00$ command and a refusal can differ in a separate journal but have identical effects on this record.

Consequently every **effective** command is exactly a hit-guarded swap, with a fixed tag increment on hits. This argument did not charge an arbitrary data-dependent guard as an input. Even if the guard were chosen elsewhere, its realized next record must pass the same affine test. One active edge per address pair is enough. Duplicate implementations of the same effective command are indistinguishable for this target.

### Flat transport follows from the short batches

Let $r_i$ be the actual tag of singleton $i$. A hit on that singleton gives $\delta_{ij}=r_i\oplus r_j$. Recode by
$$
\widetilde p=p\oplus\bigoplus_i r_i x_i .
$$
Every relocation preserves $\widetilde p$. Thus **all positive transport is forced by reuse of the singleton answers**. There was no assumption of a common positive labeling. In the formal difference of the two labels each hit has coefficient $+1$ in these coordinates. The width-one binary register at size one has a single canonical value on each singleton, not a second independently supplied sheet.

Now a path of hits that returns the membership set and exchanges two occupied entries would both preserve and flip $\widetilde p$. A vertex $o$ with neighbors $a,b,c$ gives this collision using
$a\to o\to c,\ b\to o\to a,\ c\to o\to b$ from $\{a,b\}$. On a cycle $1,\ldots,k$ start with $1,2$, move the second through $3,\ldots,k$, the first to $2$, and the second home to $1$. Thus the active graph has maximum degree two and no cycle. Singleton reachability makes it **one path**. Without reachability one only gets a linear forest.

Conversely enumerate any path in order. The inversion bit of the live list in this enumeration is unchanged when an occupied address moves into an adjacent vacancy. A hit uses one F8 comparison and the occupancy update is just the coordinate transposition. All tag and membership outputs are affine. Appending a new letter $i$ at the right toggles parity by the XOR of occupied addresses greater than $i$, also affine. This meets the lower bounds. For a connected path the recoded tag differs from this inversion convention only by a constant per size, since adjacent occupied-to-vacant moves connect all subsets of a fixed size without crossing. The $n!/2$ labeled paths are equivalent under relabeling. Selecting a specific one still requires a tie-break or an asymmetric preparation.

### Consequence for the fermion signs

The integer differences of opposite order colors change sign on an interchange. Equivalently form the free integer module on ordered lists with the relations $[w']=-[w]$ for an adjacent interchange. Each subset supplies exactly one independent oriented generator by the coloring proof, including the empty and singleton cases. Right append and its transpose obey the [canonical anticommutation relations](../selection/CHARGE.md). This is the signed reading of the minimum record. The unsigned sum is still a distinct available reading. The orientation module uses ordinary integer differences and no primitive Hilbert geometry.

## 2. What is supplied

F12 leaves the challenge, legal cases, actions and cost open. F14 distinguishes an ordered product from its XOR and a commanded attempt from a successor. F20 permits empty traces but does not turn an empty trace into an action of unit duration. The frame, distinct live grades, same-turn action on their factorization, canonical state of that list, cost order, singleton service and decoder challenge are substantive. The result prices fixed-address updates on the entire retained record. If branching on current data or taking a supplied nonlinear lookup is free, the affine lower bound does not apply. A transcript of which action was refused can require more information.

## 3. Minimum repair and sharp controls

* **No challenge.** The unsigned subset alone supports a complete graph of unconditional F18 profile transpositions at zero Boolean product cost. It cannot answer the two-factor order probe. The mechanical table is identical on the available static inputs.
* **A different challenge.** For $k\ge3$, retaining whether the first entry is a particular name is one bit and is not parity. Preserving some arbitrary nonconstant distinction cannot replace the connectivity or continuation condition.
* **No simultaneous factor action.** Acting on the XOR and then freely relabeling or rebuilding a list can make the tag stay constant on an exchange. This fails to preserve the stated factor identity. Full F19 braid updates of ordered factors can also leave the distinct-frame case space. They are not this action.
* **Larger retained state.** Storing the current address of every labeled participant in one-hot coordinates makes arbitrary unconditional transpositions linear, at increased width. The primary cost matters.
* **One paid product.** In a fixed enumeration let $z=\bigoplus_{i<k<j}x_k$. For arbitrary edges, hit-guarded transport has $t=(x_i\oplus x_j)z$. Unconditional transposition has $t=(x_i\oplus z)(x_j\oplus z)\oplus z$, since swapping two occupied entries also flips parity. Both use at most one `change` per addressed command. Both update membership by interchanging the two coordinates. Any connected graph other than a path requires at least one paid node in some command at minimum width by the theorem. This is a worst-command result, not a simultaneous-circuit size claim.

## 4. Next irreducible reduction

At this interface the path can be forced without postulating positive transport. What the algorithm cannot infer is **which order distinctions a user or a carrier must still answer**, whether the actual factorization is acted upon, and the admissible price of a reusable update. Even after these are settled, endpoint closure does not require counting histories. The [deferred question theorem](PRICE.md) identifies exactly when the hit count is an unavoidable information price.
