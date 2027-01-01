# The full length filtration on trees

## Which minus?

Start from the [joint guarded-subset theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L3-L18) and [its normal form](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/GUARDED-WORD-NORMAL-FORM-20270101.md#L3-L22). A paid call is total. Misses do nothing. The actors are independent grades with normalized squares one and alternating binary comparison matrix $\Gamma$. In a chart based at the initial target, the grade coordinate $x$ is the odd-hit mask, initially zero. At call $i$ compute
$$
 a=h_i+\Gamma_i x,\qquad (x,b)\longmapsto
 (x+a e_i,\ b+a\sum_{j>i}\Gamma_{ij}x_j)
$$
over the binary field. Here $h$ is the initial guard vector. This is ordered right multiplication on hits. The displayed increment counts swaps past larger indices. Changing the ordered representatives adds endpoint terms which cancel on loops. Each call is involutory. Use only the orbit $\Omega$ of zero. Let $G$ be the faithful grade group and $K$ the kernel above it, a vector space of sign functions on $\Omega$. The signed group has order $|G|2^r$ for $r=\dim K$.

* [CP14's sharp bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9aeae5a43015e028acb8917a7e14519e0c4e2925/new/paper-frontier/14/Length.md#L3-L18) charges normalized **sums** of two parents with even named counts and requires literal scalar $-1$. Here we charge guarded **products**. There is no substitution of one alphabet into the other at unit cost.
* [CP14's occupied return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9aeae5a43015e028acb8917a7e14519e0c4e2925/new/paper-frontier/14/Hits.md#L3-L16) asks about one live starting value. A kernel word must restore **every** live grade. A nonzero kernel element need only negate one of them. A uniform minus is the constant function one.
* Define $K_L$ as the span of kernel words of length at most $L$. Write $r_L=\dim K_L$. This measures independent words bought separately. One relation with arbitrary free conjugations is a different resource.

## Exchange charts and sign transport

Let the actors be the edges of a tree $T$ on $N$ vertices. Two different edges compare positively just when they share an endpoint. Write $\partial$ for binary endpoint incidence. Solve $h=\partial^t P$ by propagation from a root. The two solutions are complements. Set $p=|P|$. Discard the inactive case $h=0$ where everything is trivial. Then $S=P+\partial x$ is an exact chart. Each call transposes the two endpoint bits, including when equal. The columns are independent by leaf deletion. Edge transpositions generate the full symmetric group by transporting along paths. Thus $\Omega$ is the entire $p$-layer and $G=S_N$, faithfully since a vertex is the intersection of all layer sets containing it. Among charts with independent binary columns of weight two this exhausts the connected case. Cycles sum to zero. Disjoint forests factor over active components, with the sum of component filtrations on the product orbit since component words commute and project to loops. Shared constant functions coincide and must be counted once.

Track distinct tokens, even on misses. For an identity permutation let $k_{uv}$ count direct swaps of original labels $u,v$ modulo two. Each label returns along a tree, so all degrees are even. Total size is even by permutation parity. Write $E(H)$ for this even-size cycle space on a simple graph $H$. The loop sign is
$$
 \Phi_p(k)(S)=\sum_{\{u,v\}\subseteq S}k_{uv}.
$$

**Proof.** For bookkeeping represent an oriented edge by $i\gamma_u\gamma_v$ with distinct vertex symbols anticommuting and squaring to one. This respects all swaps and squares. Hit counts on every edge are even since $\partial$ is injective. Hence inversion sign is the same scalar in this representation, independent of prior mask. Instead multiply the sorted occupied product on the right by $\gamma_{\rm depart}\gamma_{\rm arrive}$ on hits. Reordering contributes exactly the parity of occupied positions strictly between endpoints, by deletion and insertion. The omitted factors $i$ and $-i$ cancel by balanced traffic across each cut. Ordinary orientation of the occupied tokens returns positive on the identity. The only missing transpositions are the doubly occupied misses, giving precisely the sum displayed. No realization of these auxiliary symbols as physical objects is used.

This also extends the joint compositional record to every tree. Store the final token permutation $\sigma$ and parity graph $k$. Following by $(\tau,l)$ gives $(\tau\circ\sigma,k+\sigma^{-1}l)$ by pulling the second swaps back to their original labels. Reversal gives $(\sigma^{-1},\sigma k)$. For equal permutations the ratio is an identity loop with graph the XOR of the records. Their actions agree exactly when this graph lies in the layer nullspace. To synthesize, sort a permutation along tree paths, then correct the residual with the computed basis on the appropriate side. This prices independent generators, without claiming a shortest compiler for an arbitrary product.

For a path every pair crosses evenly in linear order. At a fork (degree at least three), three incident calls give the [joint eight-call square](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L15-L17). Its conjugates give all four-cycles. These span $E(K_N)$ by pairing triangles through one vertex, linking their other edges along incident edges. Thus one normal generator suffices whenever the image is nonzero.

## The rank seen at each budget

For each fork $c$ let $w_c(u)=\max(0,d_T(c,u)-1)$. Arms are components after deletion of $c$. Define
$$
 \lambda_c(u,v)=w_c(u)+w_c(v)+[u,v\text{ in the same arm}],\quad
 H_c(q)=\{uv:\lambda_c(u,v)\le q\}.
$$
The bracket is zero if an endpoint is $c$.

**Filtration theorem.** Below eight calls $K_L=0$. For $q\ge0$,
$$
 K_{8+2q}=K_{9+2q}=
 \Phi_p\left(\sum_{c\text{ fork}} E(H_c(q))\right).
$$
This sum is in one common edge space. Adding the dimensions separately overcharges overlaps. The formula uses only distances, binary elimination and the [joint nullspace](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L21-L35). In particular it avoids constructing the $\binom Np$ rows. The rest of this proof establishes both inclusions.

**Localization.** Choose a rooted preorder traversal. On swapping a parent $c$ with its child the two moving labels cross each other in this order and both cross every label in earlier child subtrees. Every pair finishes in its starting order. Thus $k=\sum_c k^c$, where $k^c$ counts just the latter jumps at parent $c$. Each jump contributes two edges. A jumped label gets degree two and the moving labels each get one per jumped position. The number of jumped positions is fixed per tree edge and each token traverses each edge evenly. Hence $k^c$ has even degrees and size.

Fix a pair occurring oddly in $k^c$. Track the **unordered** locations. Collapse each arm to its name, denote the center by O. Ignoring stays, the projected closed walk has states OA and unordered AB (possibly AA). A move is across a spoke and involves just one tracked token. A direct swap of the two is a stay. From OA the walk can go via AB to OB or back to OA. A return contributes zero modulo two. A transit between distinct child arms contributes one jump since just one arm precedes the other. Transits involving the parent arm contribute zero jumps and occur evenly in total by the closed walk degree at that arm. Thus the contracted closed walk on arm names has an odd number of transits. In particular $c$ must be a fork.

## Why six center moves do not suffice

There are at least three transits, hence six spoke moves. If the starting pair is in one arm there are two additional moves for the pendant AA state. Deeper movements cost at least $2(w_c(u)+w_c(v))$. Indeed follow the two walkers ignoring direct exchanges between them. Both visit O since a transit takes the walker at O into a different arm and the other into O. Equivalently one walker permanently off O would prevent any transit. Each initial depth beyond one must be climbed before visiting O, and each final depth regained after the last visit, even if the walkers trade destinations. This counts disjoint steps besides the spoke moves. So the length is at least $6+2\lambda_c(u,v)$.

Suppose equality. Every call then moves exactly one tracked token. The contracted walk is a triangle, with at most the extra pendant excursion. Rotate the time origin to begin at OA, just after that excursion if present, naming the other two arms B and D. The uninterrupted spoke sequence is
$$
 {\rm OA}\to{\rm AB}\to{\rm OB}\to{\rm BD}\to{\rm OD}\to{\rm DA}\to{\rm OA}.
$$
Deeper calls may interleave. The B spoke occurs exactly twice. Its first crossing brings a filler token from B to O. The next spoke sends that filler into A. It cannot be at O when B is crossed again since no intervening A spoke exists. But a cut crossed just twice in a full token identity must exchange the very same two labels back. This contradiction survives rotation because the whole permutation is identity. Permutation parity forces two further calls. Every edge of $k^c$ therefore belongs to the claimed threshold graph.

## Buying each new direction

Apart from isolates, $H_c(q)$ is a cone with apex $c$. Specify the noncentral edge coordinates freely subject to even total parity. The incident edges to $c$ are forced by degrees. At zero radius all even combinations are generated by local squares, using connectivity of the graph on neighbor pairs joined when incident. For positive radius eliminate each newly allowed pair $x,y$ by a transported square with all other noncentral edges cheaper.

* Different arms. Move each label to the nearest neighbor of $c$ on its arm, paying $w_c(x)+w_c(y)$. Use a third untouched neighbor $b$. Choose the local square with noncentral edges $xy$ and $xb$, taking $y$ to have positive weight. Undo the transport.
* Same arm. Bring the shallower label to the center and the other to the vacated neighbor, paying $w_c(x)+w_c(y)+1$. The first route cannot disturb the deeper label, even in a tie. With untouched neighbors $b,d$ use the square $xy,yb,bd,dx$ and undo. Every other pair is strictly cheaper in original coordinates.

Transport and reverse transport cancel their contributions. The three possible local squares are all available by renaming the three spokes. This proves the reverse inclusion by induction. [Construction](trees.py) generates actual call indices and checks each permutation and original-label parity.

For clarity, put $D=N(N-3)/2$ for $N\ge3$. This is the number of freely chosen noncentral edges less one. For $p=1,N-1$ the entire image vanishes by even degrees and total size. On interior layers the joint nullity inside the full $D$-space is as follows.

| Condition | Nullity |
|---|---:|
| Odd $N\equiv1\bmod4$, $p\equiv0,1\bmod4$ | 1 |
| Other odd $N$, or even $N$ with even $p$ | 0 |
| $N\equiv2\bmod4$, $p\equiv1\bmod4$ | $N-1$ |
| Remaining even $N$, odd $p$ | $N-2$ |

Indeed constant evaluation on a layer forces $k_{ia}+k_{ib}$ constant outside $a,b$ by exchanging one member in a test subset. For even $p$ this difference must vanish. For odd $p$ it gives $k_{ab}=u_a+u_b+t$ off diagonal by fixing one reference column. Odd $N$ forces constant edges. Even $N$ then requires $t=\sum u$, $(1+N/2)t=0$, with $u$ modulo common shift. Evaluate $\binom p2t$ for the constant value. These give exactly the null vectors used before elimination.

## Sharp dimension law

On $p=2$ or its complement the full rank of every branching tree is $D$. A star buys every direction at eight. The slowest branching tree, coordinate by coordinate in the sorted minimum basis, is a broom with two short leaves and one arm of length $m=N-3$. Its multiset is
$$
 \{6+2i:1\le i\le m\}\ \uplus\
 \{6+2(i+j):0\le j<i\le m\}.
$$
In particular maximum length and total price are
$$
 4N-8,\qquad 8D+m(m-1)(m+2).
$$
The broom has a single fork. The noncentral short-leaf pair absorbs the parity constraint. At depth $i$ the two short-leaf edges cost $8+2(i-1)$ each, and the edge to depth $j<i$ costs $8+2(i+j-1)$ for $j\ge1$. Summing proves the formulas.

For any fork reserve two neighbors and list the remaining noncentral vertices $x_i$ by increasing depth. Depth of $x_i$ is at most $i$ since a third arm exists and each further depth needs a predecessor. More explicitly, if depth $d$ occurs there are at least $d-1$ vertices at smaller positive depth after the two deletions. Charge the edge between the two reserves to parity. For $x_i$ choose two earlier neighbors of the center outside its arm (including the reserves among the earlier pool). Both edges cost at most $6+2i$. The remaining $i-1$ earlier vertices have the depth multiset of $x_1,\ldots,x_{i-1}$, since the two removed were neighbors. Their $j$th edge costs at most $6+2(i+j)$. The cone rank proves coordinatewise domination. Quotient layers only delete some jumps, hence cannot increase the maximum or total.

In a nondegenerate alternating carrier of even dimension $d$, the tree generators require $N-1$ independent dimensions. Their Gram form is the dot product on the even vertex subspace via $\partial$, nondegenerate for odd $N$ and with one radical dimension for even $N$. Thus $d\ge N-1$ or $N$ respectively, attainable by pairing the radical with one extra coordinate. Every guard functional extends by nondegeneracy. At fixed even $d\ge4$, $N=d+1$ attains the simultaneous worst maximum $4d-4$ and the displayed total with $m=d-2$. This permits a target in the actor span. Requiring an independent target changes the dimension budget.
