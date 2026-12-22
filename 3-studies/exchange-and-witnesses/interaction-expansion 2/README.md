# When interaction expands its state space

**Obelisk · 17 December 2026**  
[Interactive 3D experiments](Index.html) · [Exact certificates](certificate.json) · [Replay](#verification)

**Repeated interaction can force unbounded growth under explicit rules for reuse.** The strongest result here is that the smallest compatible output space fills itself in at most two rounds of permitted sums. The proof works for every encoding at the sharp dimension bound, including ones chosen to suppress growth. Repetition alone admits bounded counterexamples.

The dimension in this study counts binary coordinates of a comparison space. It has no established identification with physical dimensions. The growing object is a set of possible charges across all encounters. We do not claim a single isolated pair spontaneously creates a population.

## Precisely what is being changed

Use a finite binary vector space with nondegenerate alternating bilinear form $B$. Charges are nonzero vectors. Two charges are compatible when $B(x,y)=1$. Start with all compatible ordered pairs. As in the earlier [interaction study](../interaction-without-agreement/README.md), the two sides return $L(x,y)$ and $L(y,x)$ using the same deterministic rule. Changing either argument with the other fixed must sometimes change the local answer on legal inputs. Relabeling the input by any linear comparison symmetry must preserve equality of answers. We add one requirement for reuse. The two emitted labels must be compatible charges in some possibly different nondegenerate binary comparison space. In particular they differ.

We distinguish three choices.

* **Availability.** Retain the set of labels emitted across all legal inputs. Allow any two available compatible labels to meet. This includes combining labels from different possible encounters.
* **Positive sums.** When explicitly enabled, also admit $u+v$ whenever $u,v$ are available and $B(u,v)=1$. A round adds all such sums in parallel and keeps existing labels. This is the third member of the binary comparison triangle. Permission to use it is an extra rule. No other charges are inserted.
* **Space selection.** In the minimum experiment choose the least possible ambient dimension for a legal law. The choice concerns capacity and imposes no recovery task. Equality symmetry does not require the encoding to preserve all cross-comparisons of the outputs. The separate doubling construction satisfies a stronger symmetry.

We distinguish one generation of interaction from the rounds of positive sums within it. Neither the occurrence of interactions nor a physical clock is derived.

## The Minimum Expansion Theorem

For a full input space of even dimension $d\ge6$, the least possible output dimension is exactly

$$d'=2d-2.$$

At least $2^d(2^d-1)/6$ distinct local labels must be emitted. The bound on labels and the bound on dimension are attainable together.

**Lower bound.** Put $N=2^d$. Each of the $N-1$ nonzero charges has $N/2$ partners. Each nondegenerate binary plane contains three nonzero charges giving six ordered encounters. Thus there are $P=N(N-1)/12$ planes. The [plane argument](#why-the-plane-is-forced) implies that local outputs from different planes cannot coincide for any legal law. Within a plane a reversal must change the label because compatible outputs differ. At least $2P$ labels are required. The next smaller even dimension $2d-4$ provides only $N^2/16-1<2P$ nonzero labels. Nondegenerate alternating spaces have even dimension because one can successively split off paired basis vectors.

**Upper bound.** In dimension $2d-2$ put $M=N^2/4$. Choose disjoint compatible pairs greedily until none remain. The unused vectors are pairwise orthogonal, so their linear span lies in its orthogonal complement. There are at most $\sqrt M-1$ unused nonzero vectors. Hence at least $(M-\sqrt M)/2\ge P$ pairs can be chosen.

Assign one such pair to each plane. On its three nonzero points choose either cyclic orientation. The three ordered edges following that orientation all emit one label and the reverse three emit its partner. The local equality classes are exactly the two cycles on each plane. Input symmetries can exchange these cycles, so the equality partition is invariant. Either argument affects the output, since fixing the other still permits different planes. This implementation does lose the choice among three edges. No premise required preserving it.

### Why the plane is forced

Here is the relevant argument in full. Suppose encounters spanning different planes $H,K$ have equal local answers. Choose $q$ perpendicular to $H$, outside $K$, pairing to one with some member of $K$. Such a member exists since $K$ is not contained in $(H^\perp)^\perp=H$. There are $2^{d-3}\ge8$ solutions for that member before excluding the four elements of $K$.

The comparison symmetry $w\mapsto w+B(w,q)q$ fixes $H$. Hence the original encounter in $K$ and its transformed encounter have equal answers. Of the three ordered positions $x,y,x+y$, one has a fixed value $v$. Another changes from $a$ to $a'$ with $B(v,a)=B(v,a')=B(a,a')=1$ and $a'\ne a+v$. This equality transports to all such triples in those positions. Indeed $a'=a+v+w$ for a nonzero $w$ perpendicular to $v,a$. Extend the pair $v,a$ to a paired basis using $w$ and a partner in the complement. Mapping bases transports the configuration.

Take independent orthogonal $e,f$ in the complement of $v,a$. Consecutive members of the following list satisfy the transported equality at fixed $v$.

$$a,\quad a+v+e,\quad a+f,\quad a+v.$$

Hence either endpoint can replace the other. Any further $u$ pairing to one with $v$ pairs to one with exactly one endpoint and so joins the same class. The answer therefore depends only on the fixed position. Either of the first two positions violates essential dependence on both inputs. The sum position gives identical answers under reversal, incompatible with a positive output pair. This proves the lower bound.

## The Two Rounds Theorem

**Every** legal encoding in the minimum output dimension for $d\ge6$ generates every nonzero output charge after at most two rounds of positive sums. Two are sometimes necessary.

Write $A$ for the emitted set, $M=2^{2d-2}$ for the ambient cardinality, $D$ for the missing nonzero vectors, and $E$ for those still missing after round one. Write $h=|D|$, $k=|E|$. The lower bound above yields

$$h\le M-1-2P=M/3+\sqrt M/3-1\le 11M/32,$$

since $M\ge1024$. For any $z\in E$, partition its $M/2$ positive neighbors into $M/4$ pairs $u,u+z$. A pair entirely in $A$ would generate $z$, since $B(u,u+z)=1$. Thus at least $M/4$ neighbors belong to $D$. In particular

$$\sum_{u\in D}(-1)^{B(z,u)}\le h-M/2.$$

Summing the square of this sum over **all** $z$ gives $Mh$. Expand the square. Equal choices of $u$ contribute $M$ each. Unequal choices cancel by pairing each $z$ with a translate reversing the sign, possible by nondegeneracy. It follows that

$$k\le \frac{Mh}{(M/2-h)^2}\le\frac{352}{25}<15.$$

At most **14** nonzero labels remain missing after one round, independently of dimension. A label still missing after round two would require at least $M/4\ge256$ holes after round one by the same pairing argument. This is impossible.

**Sharp example.** In dimension ten use the coordinate form pairing adjacent bits. Keep charge 1 absent and exclude every odd positive neighbor of 1. Every candidate pair summing to 1 and comparing positively has lost an endpoint. The [witness](certificate.json) lists 336 disjoint compatible output pairs from the surviving pool, one per six-dimensional input plane. Direct enumeration yields **672 → 1,022 → 1,023**. Charge 1 alone requires the second round. [SVG](fast.svg) · [16K PNG](fast.png)

## The Iterated Expansion Theorem

If all available positive pairs can interact, positive sums are enabled and the output space is chosen minimally at each generation, the theorem renews its own full-input hypothesis. For $d_0\ge6$ even,

$$d_{j+1}=2d_j-2,\qquad d_j=2+(d_0-2)2^j.$$

| Generation | Binary dimension | Available nonzero labels after closure |
|---:|---:|---:|
| 0 | 6 | 63 |
| 1 | 10 | 1,023 |
| 2 | 18 | 262,143 |
| 3 | 34 | 17,179,869,183 |
| 4 | 66 | 73,786,976,294,838,206,463 |

The stages after the first are calculated from the proof. No gigantic tables were simulated. In this class there can be no periodic return of capacities. One can infer a direction of increasing dimension from two successive capacities. The premises supplying this direction include continued interaction and the selected availability rules.

## The Four-Dimensional Fork Theorem

At $d=4$ the smallest compatible dimension is six. The preceding [six-label obstruction](../interaction-without-agreement/README.md#the-six-label-obstruction-theorem) excludes dimension four. Equivalently the included [partition audit](partitions.log) shows that every genuine reversal-sensitive rule using at most 15 labels has six labels, with 30 distinct ordered output pairs. They must all be different-label pairs. Six mutually compatible charges require rank six as shown below.

Two equally small embeddings behave differently.

* The six mutually compatible labels from the outer-endpoint rule generate exactly **21** active labels. The next theorem explains this smaller family.
* For each of the 20 input planes assign three distinct outputs forming a compatible triangle, disjoint across planes. Return the label for the first input in that plane. The partner receives the second. This equality pattern is invariant and both arguments matter. The [certificate](certificate.json) gives the 20 output triangles inside dimension six. The resulting **60** labels become **63** in one round, entering the full expansion sequence above.

Thus four dimensions can launch the rapid sequence but minimum capacity alone does not select the branch at four.

## The New Mark Theorem

A second trajectory uses only the outer-endpoint interaction and its compatible sums. Represent each charge by an edge of the complete graph on $n\ge6$ marks. Comparison means sharing exactly one endpoint. Dimension four starts at $n=6$. One realization uses even binary subsets on six marks modulo complementation, with comparison given by intersection parity. Two-element sets represent all 15 nonzero charges.

The legal encounter $\{a,b\},\{b,c\}$ returns $a,c$. Both inputs matter. The equality pattern respects all comparison symmetries because the stars are characterized as the maximal cliques of size $n-1$ in the edge comparison graph. Any pairwise intersecting family avoiding a common endpoint has size at most three. Every two distinct tips occur together. Represent the tips by $v_1,\ldots,v_n$ with all off-diagonal pairings one.

The binary comparison matrix is $I+J$ with $J$ all ones. Its kernel consists of the constant vectors when $n$ is odd and only zero when $n$ is even. Its rank is $2\lfloor n/2\rfloor$. This is the exact minimum ambient dimension because quotienting the coordinate space by the radical of that matrix realizes the rank with the required pairings.

One round adds every $v_i+v_j$. These sums are distinct and different from the tips. Any dependence must lie in the matrix kernel and so cannot have support of size one through four. Introduce a mark $*$ to draw $v_i$ as edge $\{i,*\}$ and its sum with $v_j$ as edge $\{i,j\}$. Bilinearity gives precisely the sharing-one-endpoint comparison on the enlarged graph. Adding two compatible edges gives the third edge of their triangle. The set is closed.

Thus **$n$ marks become $n+1$**, without the insertion of an extra input vector. The new mark is a name for the recovered graph structure. The output comparison dimension along the route is **6, 6, 8, 8, 10, 10, …**. Active charge counts progress **15, 21, 28, 36, 45, …**. The output rule is fixed here. These are minimum dimensions for representing its tips. [SVG](slow.svg) · [16K PNG](slow.png)

There is a useful strengthening. If one additionally requires **no common nonconstant exact answer** from the two outputs, the two tip rules are forced on this family. To check this, consider the subgroup of mark permutations preserving the local class of a fixed triple $(a,b,c)$. It contains every permutation of unused marks. Connect marks when their transposition is in this subgroup. The subgroup acts by permutations of components and contains all permutations within each component. The component containing the unused marks has size at least $n-3$.

If it has size $n$ the answer is constant. At size $n-1$ the omitted position is the entire answer. Only the two tips avoid a common answer. At size $n-2$ one learns the remaining pair, either ordered or unordered. The two outer marks together give a shared set. Either original input alone fails essential dependence, and its ordered version reveals the pivot. At size $n-3$ one learns the triple as a set, possibly only the unordered split with its complement at six marks. Both sides share this information. The subgroup determines the local class because the action on ordered triples is transitive. Conversely the tips have connected bipartite output support since any two first outputs have a common second partner. This proves forced linear growth under this further restriction, without requiring minimum ambient dimension.

## The Covariant Doubling Theorem

One can preserve all output comparisons under simultaneous input symmetry. Take two copies of $V$ with the orthogonal direct sum form. Return $(x+y,y)$ and $(x+y,x)$. These outputs compare positively. Each local record determines both inputs and simultaneous relabeling acts diagonally by the same linear isometry. Dimension $2d$ suffices. No minimality claim under this stronger symmetry is made.

Exactly the pairs $(a,b)$ with $B(a,b)=1$ are emitted. For each nonzero $v$, choose $u$ with $B(u,v)=1$. The emitted vectors $(u,v)$ and $(u+v,v)$ compare positively and add to $(v,0)$. Swapping coordinates gives $(0,v)$. In round two any missing $(x,y)$ with both entries nonzero and $B(x,y)=0$ is the positive sum of $(x,b)$ and $(0,y+b)$ where $B(x,b)=1$. Therefore the full doubled space is available. The [checks](experiments.log) include **2,016 → 4,032 → 4,095** starting from six dimensions.

## The Bounded Reuse Theorem

Repetition by itself does not force continued expansion. Start in four dimensions on the six marks. Launch with $(a,b)$ and $(c,b)$ as the two local outputs. Use these 30 ordered labels as vertices. Give distinct vertices comparison one when they have the same second mark or are reverses. The alternating adjacency matrix has rank 20 and distinct rows, checked by binary elimination. The vector space modulo its radical realizes these 30 distinct charges in dimension 20.

Retain only the emitted labels and admit all compatible pairs. This gives six groups of five with one reversal bridge per vertex. Swap the participants inside a group. Leave both unchanged on a bridge. The rule is intrinsic because precisely the within-group edges belong to triangles. Both arguments affect the result even with the other fixed at any individual label. This is an involution on all 150 ordered encounters. The same 30 labels support it indefinitely. It uses no positive-sum closure. [SVG](loop.svg) · [16K PNG](loop.png)

## The Split Space Theorem

Even permission to add all positive sums is insufficient in general without the minimum requirement. A control starts in four dimensions and encodes the 60 unordered encounters as 60 disjoint compatible pairs, using opposite endpoints for the two input orders. Local labels are injective, so equality symmetry holds. Place 30 pairs in a six-dimensional summand and 30 in an orthogonal eight-dimensional summand. The [explicit pairs](split.json) fill both summands under positive sums. No mixed sum is permitted between them. The resulting 318 labels are closed inside dimension 14.

Swap on the smaller component and hold on the larger. Component sizes distinguish the two cases under every symmetry. The two arguments are essential globally, as defined, with different components witnessing their necessity. Inside each component the rule just routes inputs. This control would fail a stronger requirement that both arguments affect the answer at every fixed charge. The bounded 30-label example meets that stronger dependence requirement but does not close under sums.

## Verification

[experiments.py](experiments.py) gives exact constructions at dimensions four and six and bound checks through 500. [repeat.py](repeat.py) tests the bounded model, the split model and the new-mark sequence through 20 input marks. [partitions.py](partitions.py) is the previous invariant partition audit. All proofs above are written, with finite computer certificates where indicated. No Lean or scientific priority claim is made.

~~~sh
bash replay.sh
node browser.cjs
~~~

The mathematical replay uses standard Python 3.9 or later. The separate [browser test](browser.cjs) requires Chrome and Playwright. It checks all three scenes and all 39 slider positions at desktop and phone widths and produces the SVG and 16,000 × 12,160 PNG figures. The graph coordinates are for visualization only.

[Experiment log](experiments.log) · [Reuse log](repeat.log) · [Browser log](browser.log)
