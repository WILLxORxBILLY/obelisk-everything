# What a comparison preserves

> Two fields meet at a boundary. The dualities emerge.

What changes if a meeting's answer must be carried to another meeting? **The next meeting determines which distinctions the first may forget.** A claim that the answer can be carried must then name the mechanism. A comparison can specify a swap exactly while offering no means to perform it. A machine can perform that swap while lacking any way to tell which participant it started with.

The six investigations give a way to calculate these differences. Begin with one case space and change one demand at a time. The [earlier proof library](../Derivations/Book.html) preserves the long derivations. This edition consolidates the repeated arguments and develops the cases where the answer changes.

## 1 · The smallest record and the cost of choosing a representative

Let $H$ consist of admissible histories. Let $r(h)$ be available now and $S(h)$ the set of answers that count as correct. A record value $u$ is usable exactly when
$$\bigcap_{h:r(h)=u} S(h)\ne\varnothing.$$
One answer has to work throughout the fibre. Choosing a member proves sufficiency. With a prescribed answer $q(h)$ this reduces to equality of targets whenever records agree. With alternatives, pairwise agreement fails already for the three two-element subsets of three objects.

If the question arrives later, use the entire answer profile. If the record must update, include all admissible continuations. Appending $a$ replaces each subsequent test $w$ by $aw$. Hence profile equality survives updates, and any exact reusable machine separates different profiles. Include refusals when observable. For stochastic words keep their probabilities and divide by the prefix probability only on possible branches. For histories used as subexpressions include contexts on both sides. These choices explain why a predictive state can forget an arbitrarily long past and why equality of final maps can conceal the generating history.

Now impose the absence of names. Let a finite group $G$ act on histories, records and answers, with $r$ equivariant and $S(gh)=gS(h)$. Write $K=G_u$. The [control theorem](join/Control.md) adds exactly one condition to the intersection. It must contain an answer fixed by $K$. An invariant rule may exchange two hubs while being unable to select either.

**Exact minimum with symmetry.** Suppose everything is finite. An encoder sees the full history. Allow a separate alphabet over each record, with relabelings transporting the alphabets. Both writer and decoder must respect these relabelings. Measure cost by the maximum number of extra symbols at a record. For one representative $u$ of each record orbit take representatives $h_i$ of the $K$-orbits within its fibre. Form the sets
$$B_i=S(h_i)\cap\operatorname{Fix}(G_{h_i}).$$
Then the exact minimum is
$$\boxed{\max_{[u]}\ \min_{a_i\in B_i}\left|\bigcup_i K a_i\right|}$$
with value infinite if any $B_i$ is empty.

The decoded answer at $h_i$ has to be fixed by its stabilizer. All its translates occur in that same record fibre, so the union needs at least that many symbols. Conversely encode $kh_i$ by $ka_i$. The stabilizer condition makes this independent of the choice of $k$. Transport the entire alphabet and rule to other records by $G$. Different transports differ by $K$ and agree by construction. Decoding returns the symbol itself. This proves attainment. Equivalently select answer orbits meeting all the $B_i$, charging their sizes once each. It is a weighted covering problem.

Three consequences distinguish resources often called a bit.

* Prescribed equivariant answers give exactly $\max_u|q(r^{-1}u)|$. Labels that distinguish values within a record suffice.
* If a history itself has the symmetry exchanging two equally acceptable hubs, no equivariant encoding of that history selects one. Giving the writer an oriented reference changes its input. Two orientations then suffice and are necessary for a hub choice on that orbit.
* If a record admits a common answer but it is not invariant, an **external** reference independent of the hidden history has minimum number of orientations $\min_a[K:K_a]$ over common answers. Any reference producing $a$ must also produce each translate on a translated reference. Conversely supply the orbit $Ka$ and return its designated member. Adding such an independent reference cannot resolve incompatible targets within one fibre.

The last two calculations distinguish breaking a symmetry from finding out a fact. A freely supplied arrow cannot say whether a past event happened.

## 2 · From otherness to a measurable graph

A symmetric irreflexive yes-or-no relation $B$ gives a comparison row per participant. If comparison with a composite means disagreement of the two replies, its row is their binary sum. Recursive expansion on both sides then gives the XOR of all leaf comparisons. Bilinearity here comes from the specified composition rule. Equal rows can be identified, leaving a quotient by the radical. The demand that a positive pair have a **participant** realizing that sum is a further closure condition.

The sharp counterexample to conflating these operations is the pentagon with two adjacent universal hubs. The hubs are intrinsically recognizable. Exchange them and leave the rim fixed. This gives the missing third's action on the original population. The swap is unique under that prescription. In the finite completion studied in [Otherness](read/O.md), providing a stable rigid representative costs five companions beyond the representative, and retaining the full action costs nine. Keep all relational facts fixed and interpret occurrence as empty or as the graph of the swap. The two histories agree on every structural test. No deduction in that language decides occurrence.

Here is what closure can buy when assumed. In the [explicit quadratic family](../Derivations/Cuts.md), the survivor space has perpendicular spanned by mutually orthogonal singular $d_j$. For missing roles $e_i$ with $B(e_i,d_j)=[i=j]$, every restoration preserving the survivor comparisons is
$$e_i^X=e_i+\sum_j d_j X_{ji}.$$
The quadratic values force a zero diagonal. Comparing restored roles forces symmetry. Every such binary matrix gives an involutive isometry fixing the survivors, hence transports the entire positive closure. The $2^{\binom{k}{2}}$ possible origins are exactly graphs. Across two preparations,
$$B(e_i^X,e_j^Y)=X_{ij}+Y_{ij}.$$
This converts origin recovery into the [COPY](read/X.md) cut problem. A common change of origin cancels. Relative data are therefore intrinsic even where absolute labels remain inaccessible.

## 3 · One graph, four experiments

| Allowed reply | Exact distinction retained |
|---|---|
| Every crossing bit separately | Independent relative values on each connected component of the corresponding pair graph |
| Parity of all crossing bits | Vertex degrees modulo two, even with every possible cut |
| Sum over the reals | All pair weights with the full cut family |
| Joint entropy lost across a cut | Even-order combinations of support weights, with a calculable ambiguity at higher orders |

For a triangle these results can be seen without a large calculation. Each cut crosses zero or two of its edges. The parity is always zero. Real sums isolate edge $ij$ by adding the two singleton cuts and subtracting the joint cut, then halving. Yet if a three-site contribution is admitted, twice its crossing indicator equals the sum of the three pair indicators. That one identity explains both why real pair reconstruction succeeds and why it fails at the next order.

[Network](Network.md) proves the component, character and fault laws. Exact repair after a fixed loss costs one bit per extra component per pair. In one complete sweep on even $s\ge4$ sites, demanding survival of any one lost meeting drops capacity from $2^{s-1}$ roles to $2^{s-2}$. The separate COPY problem of constructing a common row set covering every cut of eleven roles is still open at its lower endpoint. A good interrogation schedule and a smallest covering family have different quantifiers.

The [pooled measurement theorem](Pool.md) explains when time can separate terms in a sum. Modes evolving at different rates can be separated by their traces. At a shared rate, their projections must be separated spatially. For free scalar sensors and identical known dynamics the exact requirement is as many edge-disjoint spanning trees as the largest eigenspace dimension. This recovers the cut criterion for simple modes and gives a higher-multiplicity extension of the repo's two-sheet cancellation argument. With three roles on three sites the best ranks are six, five and three as three distinct rates coalesce first into two and then one. Waiting before recording may destroy zero modes permanently.

[Curvature](Curvature.md) connects the original two setpoints to the determinant of the remainder form and the entropy curvature of a qubit. For $n$ sites and unrestricted joint contributions of orders two through $p$, every possible cut together has rank
$$\sum_{2\le j\le p,\ j\text{ even}}\binom nj.$$
An explicit four-qubit pair agrees on every cut, total loss and every one-site loss. Patch $\{1,3\}$ separates them. A proposed identification with focusing must specify the patch and the coupling. The mathematical identity alone selects neither.

## 4 · Where the past enters the price

In [the recursive comparison](read/P.md), erase equal aligned pairs and emit the first letter of each unequal pair. Encode a desired successor $u$ by $E(A)=AB,E(B)=BA$. Then $AAE(u)r$ and $E(u)AAr$ give the same nonempty successor and pending digit $r$, but opposite first decisions. Iterate. A fixed predictive tape can conceal $2^d$ decision strings. Above a fixed deeper tail the first $d$ pending digits themselves have $3^d$ choices, and the two data together have $6^d$. The extra $2^d$ histories survive **inside** the prediction fibre. Refining prediction by longer tests cannot recover them.

[Time](join/Time.md) proves the analogous linear loss after a delay $\ell$. First quotient out permanently invisible directions. If the induced evolution has zero-eigenvalue Jordan blocks of sizes $n_i$, the extra observable coordinates lost are $\sum_i\min(\ell,n_i)$. An invertible update preserves the whole-meeting distance for a shifted window. In contrast a reversible implementation of a visible reset on $d$ orthogonal inputs must keep its hidden histories distinct. With a fixed update and $T$ settled steps the minimum hidden dimension is $1+(d-1)T$. Add a swap to a binary reset and the two incoming demands evolve by $(u,v)\mapsto(u+v,\max(u,v))$, giving Fibonacci growth. [The general growth proof](../Derivations/Growth.md) explains why the number of visible states can stay two throughout.

## 5 · What one physical carrier must do

For sharp effects a unital completely positive decoder obeys $P=\Phi(E)^2\le\Phi(E^2)\le\Phi(E)=P$ when $\Phi(E)=P$ is a projection and $0\le E\le I$. Equality forces products to be preserved on the generated algebra. This is why exact recovery of every sharp Majorana pair carries all its products, although separate numerical means can lose a product entirely. On a fixed parity sector of $2m$ endpoints the resulting matrix algebra requires dimension $2^{m-1}$.

At positive error [Joint records](read/J.md) charges the actual common encoder and decoder. The [quantum integration](join/Quantum.md) traces the later repository improvement through a cubic Clifford inequality, interpolation, entropy and the shared hopping cost. In the stated parity-invariant variational model the interval now reads
$$1.078066172756<C_{\rm occ}\le C_Q\le 3/2,\qquad
\lim_{t\to\infty}t(1-R_t(\varepsilon))=
-\tfrac12\ln(1-\varepsilon)\,C_Q.$$
Here the number of modes tends to infinity first, then the product order grows, with $0<\varepsilon<1$. The two-mode-per-side optimum equals the occupation value. The unrestricted optimum remains open. These are written research deductions. The older upper bound 1.91227328896 in the long volume is superseded.

Three other tests expose the same requirement that the witness work jointly.

* [ONE BIT](read/B.md) has a rank-three response family on a qubit but exponentially growing directional likelihood ratios. In the symmetric three-start test each designated yes probability is $3/4$ and the others $1/4$. The common quantum price is the root of $r^4+2r^3-19r^2-20r-12=0$ in $(4,5)$. Pairwise tests miss it. The equality model mixes classical alternatives with a trine qubit.
* [COPY](read/X.md) requires reuse of the same calibrated observables. A joint positive measurement with sharp marginals has each outcome supported on the intersection of its marginal ranges. Adding the compatible parity challenge therefore forces products. Independent realizations for different queries would erase that inference.
* [CLOCK](read/C.md) asks a single operation to preserve two basis states and exchange their signed superpositions. The transpose imitation passes symmetric inputs but fails positivity on a correlated partner. In the ordered restricted model, basis wins $A$, basis errors $B$ and superposition wins $P$ obey $P=2B-W$ with $W\ge0$. The score $(2A+P)/(3(A+B))$ is at most $2/3$ at positive retention. The identity attains it. A genuine relative sign reaches one.

## 6 · The reversal that connects the sessions

For a fixed unknown state, adding a measurement refines its profile. For an unknown **origin of an operation**, adding a control can do the opposite. Write $M_i$ for the menu generated by origin $i$. Adding common resources takes both menus to their closures under those resources. This preserves inclusion but can turn strict inclusion into equality. No test of the resulting unmarked set can then recover its origin.

CLOCK gives an exact realization. If $w$ marks the bulk, $c$ contraction and $x$ independent interchange, the two available generators have indicators $(w\lor c,w\lor x)$. The four algebras have dimensions 64, 96, 96 and 128. The middle two are incomparable. Grant both permissions and even the complete coefficient-map sets coincide across bulks. A marked repeated crossing or fold restores the lost bit. This conclusion is conditional on the stated coefficient language. Implementing independent interchange in the mixed junction theory remains a separate question.

This is the same logical loss as erasing a generator in Otherness or a first decision in the recursive comparator. The object being observed has changed from a history to what the history can now produce. **The useful reduction is to keep one representative of each class only after naming everything it must still do.** If the demand includes how it was produced, retain that distinction before taking the quotient. If it includes occurrence, supply a law or a record of events. If it includes simultaneous physical use, give a common positive realization. Each extra requirement has an explicit collision above showing what fails without it.

[Sources, turn table and verification limits](Scope.md)
