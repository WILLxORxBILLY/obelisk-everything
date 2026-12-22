# What otherness gives before a choice of coordinates

Obelisk · 12 December 2026

**Independence is detectable from the table. An ordered list of directions need not be intrinsic.** All possible shifts and controls have a composition law before selecting a list. A joint comparison of two witness records identifies their simultaneous sign reversal. Identifying their quarter-turns is a further requirement, and the correction it entails can itself be computed by comparison.

[Raw comparisons](#the-four-name-theorem) · [Minimum context](#the-two-anchors-theorem) · [Three data directions](#the-three-directions-theorem) · [Composition](#the-shared-sign-theorem) · [Exact replay](verify.log)

## The starting point

The [otherness study](sources/OTHERNESS.md#L15) proposes a symmetric yes-or-no relation with a zero diagonal. Ordinary inequality is one special case. The [original direction](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28) was “degrees of freedom must be derived from otherness.” The [subsequent correction](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) was “the dualities emerge.” No number of names, list of directions, closure of the original objects or physical process follows just from “there exists an other.”

For the rest of this report we use the repo's [open questions](input/minimum-recovery/recursive-otherness/Terms.lean#L12). At the same probe, ask if the two answers differ. Identify expressions giving identical answers on every probe. This specifies the family of questions under study. It constructs comparisons without postulating a new original object for every question. On binary answers disagreement is XOR. If one asks only for a symmetric local operation compatible with the recursive rules, [three operations survive](sources/Classify.lean#L125), including AND and constant zero. The choice to ask about disagreement matters.

Write $M$ for the table on $m$ original names. A finite question is represented by the names occurring an odd number of times. Its answers are the sum of those rows of $M$ modulo two. Two expressions agree precisely when their difference lies in the kernel. Thus

$$W=\mathbb F_2^m/\ker M,\qquad B([u],[v])=u^\mathsf{T} Mv,\qquad r=\dim W=\operatorname{rank}_{2}M.$$

The pairing is alternating by symmetry and the zero diagonal, and separating by the quotient. This is the [completed comparison algebra](input/minimum-recovery/identity/Identity.lean#L55). The [uniqueness](input/minimum-recovery/recursive-otherness/Terms.lean#L102) and [flattening](input/minimum-recovery/recursive-otherness/Terms.lean#L178) results say that repeating this inherited comparison adds no new degrees of freedom.

## The Four-Name Theorem

**For any original positive comparison $D(d,p)=1$, the first extra independent pair exists exactly when some two further original names $x,y$ give an odd number of positive perfect matchings on those four names.**

The three possibilities for pairing all four give the test

$$D(x,y)\oplus D(x,d)D(p,y)\oplus D(x,p)D(d,y)=1.$$

Remove the readings of $d,p$ by setting $x'=x+B(x,p)d+B(x,d)p$ and similarly for $y$. Direct expansion gives the displayed bit as $B(x',y')$. The residuals span $\langle d,p\rangle^\perp$ because the original profiles span $W$ and the projection is the identity there. That complement is nondegenerate. Thus an extra dimension exists exactly when some residual pair compares positively. Two matching edges give even parity and cancel. A failed quartet rules out that quartet alone.

![Three four-name examples](raw-plate.svg)

There is also an exact operational interpretation. In [Four.lean](Four.lean#L66) the test is equivalent to existence of a permutation whose square swaps partners on the original witness family. The proof uses the full family of open questions. A pair of names alone or a triangle produces rank two. In a complete bipartite graph every name has the same row as all the names on its side. Such graphs have rank two however large either side becomes.

[Lean proof](Four.lean#L44) · [Exhaustive checks](raw_check.py) · [8K figure](raw-plate-8k.png)

## The Independent Directions Theorem

**At any active distinction $d$ the table supports exactly $r-2$ independent data slots at maximum. Requiring one common quarter-turn reduces this maximum to $r-3$ when $r\ge4$.**

A witness $t$ has $B(d,t)=1$. Its partner is $Jt=t+d$. A change preserving the witness condition belongs to $d^\perp$. Changes differing by $d$ differ by a global partner reversal. Thus the data directions are the classes in $E=d^\perp/\langle d\rangle$. The form induced on $E$ is nondegenerate. Choosing a witness $p$ represents $E$ by the residual space above, so $N=\dim E=r-2$.

A data slot is a translation $a_i$ and control $b_i$ in $E$. Independence means $B(a_i,b_j)=\delta_{ij}$, exactly the condition that shift $i$ toggles control $i$ and leaves all other controls unchanged. Both lists are then independent by testing a proposed relation against their duals. To construct the maximum, take a positive residual pair $a,b$, use both $(a,b)$ and $(b,a)$ as slots, project off their plane and repeat. Each step removes two dimensions. This proves that the rank is even and realizes $N$ slots. It does not require original names representing all those sums.

Reserve one slot $(u,v)$ and define $I(t)=t+u+B(t,v)d$ using representatives. It commutes with all remaining slots and squares to $J$. The full $N$ slots leave no such root by [the centralizer calculation](Weyl.lean#L178). At rank two the sole witness pair has no square root. At rank zero there is no active distinction.

[Construct a frame](directions.py#L79) · [Earlier shared-scalar criterion](input/Common.lean#L112)

## The Unmarked Directions Theorem

**The completed algebra, even with $d$ fixed, has no distinguished nonzero direction in $E$. It has no distinguished unordered basis either.**

For any candidate $a$ choose $b$ perpendicular to $d$ with $B(a,b)=1$. The comparison-preserving flip $t\mapsto t+B(t,b)b$ fixes $d$ and sends $a$ outside $\{a,a+d\}$. More strongly, [one or two flips](NoAxes.lean#L17) carry any nonzero direction to any other while fixing $d$. Therefore an invariant nonempty collection must contain all $2^N-1$ directions. For even $N\ge2$ that is more than a basis. Even an unordered decomposition into several proper complementary subspaces would have a nonempty invariant union of their nonzero vectors, missing sums across factors.

This obstruction applies when only the completed algebra and $d$ are retained. The original comparison graph can break some of those symmetries.

[Lean obstruction](NoAxes.lean#L62) · [Transitivity](NoAxes.lean#L97) · [Ordered pairs](NoAxes.lean#L106)

## The Original Components Theorem

**When the original names remain marked collectively, the finest orthogonal decomposition keeping every original in a single factor is determined by the nontrivial connected components of the positive comparison graph.**

Different components compare zero across every pair, so their spans are orthogonal. A vector in the intersection of one span with the sum of the others is silent against all names, hence zero. The same argument proves each span is nondegenerate. A positive edge cannot cross two orthogonal factors, so every connected component must stay together in any such decomposition. Isolated names represent zero. For example, two disjoint positive edges and the complete four-name graph both give rank four. Only the former splits into two factors keeping all original names local. The completed spaces are isomorphic by splitting off positive pairs.

[Component finder](directions.py#L64)

## The Two Anchors Theorem

**For ordinary inequality on an even number $m\ge4$ of names, any ordered positive comparison $(A,B)$ supplies all $m-2$ independent directions at once. A third name supplies a common quarter-turn for the other $m-3$.** The remaining names need no ordering.

For this paragraph use $\langle\, ,\,\rangle$ for the completed comparison so that $B$ can denote a name. The inequality matrix is the identity plus the all-ones matrix over the binary field. Its square is the identity for even $m$. Thus all sums of different subsets have distinct row masks and the sum $d$ of all names is the unique profile reading one against every original. Its witnesses are the odd subsets. The directions are the even subsets modulo complement.

For each other name $i$, set

$$a_i=A+i,\qquad b_i=B+i.$$

On even subsets the pairing is the parity of their intersection. The two pairs of names meet once exactly when $i=j$. Therefore $\langle a_i,b_j\rangle=\delta_{ij}$. This gives the duality without assuming an independent list. For an odd subset $t$, write $t_i$ for membership. Then $x_i=t_i\oplus t_B$ and $k=t_B$ specify it uniquely since parity determines $t_A$. The shift adds $a_i$. The control adds $d$ exactly when $x_i=1$. Reserving name $C$ gives the quarter-turn $(x_C,k)\mapsto(1-x_C,k\oplus x_C)$. The other coordinates stay fixed. Changing the sign convention for every witness merely adds one to $k$ modulo two.

![The duality of the two stars on six names](anchor-plate.svg)

**Minimality under renaming.** Count individually distinguished original names. With one name marked, represent every nonzero direction by the unique even subset excluding that name. Its orbit under the remaining permutations has at least $m-1$ members, too many for an invariant basis of size $m-2$. With two marked, the only nonzero fixed direction is the class of their pair. Indeed a representative excluding the first mark must contain either all unmarked names or none. A saturated family of $N-1$ dual slots requires two invariant and positively paired normal directions, as proved below. One fixed direction cannot supply them. Thus two and three are sharp for these respective tasks. This is a bound on individual name marks for this table and this kind of frame.

For odd $m$, the all-ones vector spans the kernel and the rank is $m-1$. The sum of all names is now zero. Marking one name as $d$ leaves an even inequality table on the remaining names, with sum equal to $d$ in the quotient. The construction applies there. The even-case minimality claim makes no assertion about the optimum for odd $m$.

[Lean duality](Anchors.lean#L17) · [Lean phase action](Anchors.lean#L60) · [8K figure](anchor-plate-8k.png)

## The Two Cliques Theorem

**The two-anchor formula works algebraically on a larger class of raw tables.** With $D(A,B)=1$, its cross matrix is the identity exactly when each remaining name compares equally to the two anchors and two distinct remaining names compare positively exactly when their answers to the first anchor agree. Expand the cross matrix as $1\oplus D(A,j)\oplus D(i,B)\oplus D(i,j)$. The diagonal forces the first condition. Substitution at the other entries forces the second. Thus the graph consists of at most two disjoint cliques, with both anchors in the same clique. For the sum of the names to see every original as well, each nonempty clique must have even size.

[Lean characterization](Anchors.lean#L23)

## The Three Directions Theorem

**At rank six a chosen scalar of the form $X_u Z_v$ determines one unordered triple of data slots invariant under all comparison symmetries preserving that scalar up to sign.** No ordering survives. At ranks eight and above, a scalar of this form alone cannot select a saturated unordered basis.

Work in $E$ with $B(u,v)=1$. Compatible pure translations form $U=v^\perp$ and pure controls form $V=u^\perp$. Their pairing is perfect since the only possible kernel on the translation side is $U\cap\langle u\rangle=0$. Conversely, any saturated dual family spans two hyperplanes $U,V$ paired perfectly. Their perpendiculars are lines with unique nonzero members $v,u$ that pair to one. This recovers the scalar pair up to the sign of its witness action. In particular choosing a saturated family and choosing its common scalar are linked.

Let $C=\langle u,v\rangle^\perp$ inside $E$. Then $U=\langle v\rangle\oplus C$. Every comparison symmetry of $C$ extends by the identity on the chosen plane and on the original $d,p$ plane. The nonzero translation orbits are $\{v\}$, the nonzero part of $C$ and its translate by $v$ when $C$ has positive dimension.

At rank six $C$ is a plane. Its three nonzero vectors sum to zero. Their translates by $v$ are independent and are the only invariant basis of $U$. The corresponding dual slots are exactly

$$\boxed{(v+c,\ u+c)\quad\text{for each nonzero }c\in C.}$$

Indeed the cross test is $1+B(c,c')$, equal to one exactly when $c=c'$. All six permutations of these slots occur. For $\dim C=k\ge4$ the two large orbits have size $2^k-1>k+1$, ruling out any invariant basis. At rank four there is just the single slot $(v,u)$.

In the six-name inequality example the 120 ordered choices of three distinct names are exactly the 120 scalar pairs in $E$. Each nonzero class has a unique two-name representative. Two such representatives compare positively precisely when they have one shared name. The shared name is the reserved phase and the two other names are the ordered anchors. The remaining three names supply the displayed triple.

[Exact enumeration](triples.py) checks all 720 symmetries of $E$ at rank six and all 28 unordered dual bases for each of 120 scalar choices. The seven orbit sizes for each choice are 1, 3, 3, 3, 6, 6, 6.

## The Composition Without Axes Theorem

**Once a distinction is under study, the entire multiplication table of shifts and controls is available without selecting a basis.** For $a,b\in d^\perp$ define

$$W(a,b)t=t+a+B(t,b)d.$$

Take the right-hand map first. The next control reads the earlier shift, giving

$$W(a,b)W(c,e)=J^{B(c,b)}W(a+c,b+e).$$

In particular, two gates commute precisely when $B(c,b)=B(a,e)$. This decides whether order matters before naming any factors. Commutation alone does not imply independence. Squaring gives $J^{B(a,b)}$. Adding $d$ to either parameter reverses sign. Adding it to both parameters preserves the operation, and these are the only coincidences. The proof is independent of finite dimension.

At finite rank there are $2|E|^2$ such permutations. The only functions on witnesses commuting with every one are identity and partner reversal. Thus selecting a shared scalar also restricts which operations can be treated as compatible with it. This proves a statement about the available maps of the comparison family. It does not require every map to be a physical operation.

[Lean product](Weyl.lean#L40) · [Commutation](Weyl.lean#L73) · [Exact coincidences](Weyl.lean#L146) · [All commuting functions](Weyl.lean#L178)

## The Shared Sign Theorem

**If two inputs can be probed independently and their joint answer is disagreement, the full joint profile identifies precisely simultaneous partner reversal.**

For witnesses $t,s$ and arbitrary witness probes $p,q$ in the respective families, use the comparison

$$G((t,s),(p,q))=B_1(t,p)\oplus B_2(s,q).$$

Suppose two input pairs have identical joint answers. The change in the first answer must equal the change in the second for every independent choice of $p,q$. Each is therefore constant. If both are zero the respective profiles coincide. If both are one the [partner characterization](input/minimum-recovery/witness/Family.lean#L65) forces reversal in both families. Either possibility preserves all joint answers. This step uses the full independent product of probes. A restricted list need not distinguish the same records.

For any number of inputs the same argument gives precisely the even sets of reversals. Thus successive composition is independent of bracketing. For two eight-witness families there are 32 distinct joint records. Three have 128. A single component reversal is the reversal of the composite, whichever component is used.

![Two ways of composing a phase](glue-plate.svg)

[Lean proof](Glue.lean#L51) · [Sign action](Glue.lean#L23) · [Pair and triple check](glue_check.py) · [8K figure](glue-plate-8k.png)

## The Rank Addition Theorem

**Joining two independent witness tables by disagreement adds their data capacities.** In the orthogonal sum of the two completed spaces put $h=(d_1,d_2)$. The new completed space and distinction are

$$W_{12}=h^\perp/\langle h\rangle,\qquad d_{12}=[(d_1,0)]=[(0,d_2)].$$

Indeed the tuple witnesses are precisely the pairs whose two tests against $d_1,d_2$ both give one. Their sums include every pair of directions that individually miss $d_1,d_2$, by subtracting one fixed witness tuple from all the others. They therefore span the equal-answer subspace $h^\perp$. Its radical is $\langle h\rangle$. The surviving comparison is exactly $G$. The witness family for $d_{12}$ is exactly the signed quotient. Taking directions perpendicular to $d_{12}$ and factoring by that line gives $E_{12}=E_1\oplus E_2$ canonically. Thus $r_{12}=r_1+r_2-2$ and $N_{12}=N_1+N_2$.

The orthogonal sum here calculates the profile quotient of the specified joint answers. Whether a pair of proposed systems can actually be probed independently is outside the calculation.

## The Signed Tensor Theorem

**Upon taking real odd readings the preceding joint comparison gives a natural real tensor product.** Associate a formal vector $e_t$ to each witness with $e_{Jt}=-e_t$ and no further relations. Send the vector of a joint class to $e_t\otimes e_s$. Simultaneous reversal cancels the signs, and one reversal negates the tensor. Choosing a representative of every partner pair on either side exhibits a bijection of bases. This proves the map is an isomorphism independently of those representatives. The same proof works over the rationals. The extra step is allowing linear combinations.

There is a second way to see the role of a data frame. For a complete dual family, the control answers label all $2^N$ partner pairs, since the marked shifts toggle them independently. Choose a representative at the zero address and obtain the others by commuting shifts. On the signed basis the shift at $i$ toggles address bit $i$ and its control multiplies by $(-1)^{x_i}$. Sending the address to the product of its bit vectors realizes the usual factor action. The directions supply this representation once chosen. Their choice is generally an additional context.

## The Phase Carry Theorem

**Identifying the two local quarter-turns loses a distinction still visible to the joint comparison. Requiring either local turn to advance the output phase fixes the missing calculation uniquely once its origin is fixed.**

For a single slot let $(y,k)$ denote the phase $i^{y+2k}$. The turn is $(y,k)\mapsto(1-y,k\oplus y)$. To share a complex phase require that applying one turn to the left has the same output effect as applying one to the right. Thus a turn on one and the inverse on the other cancel. If the output of two zero phases is zero and either input turn advances the same output turn, traversing the two four-cycles forces every entry of the table.

$$y_{\rm out}=y_1\oplus y_2,\qquad
k_{\rm out}=k_1\oplus k_2\oplus y_1y_2.$$

This is the unique normalized rule under those conditions. It is associative and symmetric. With many inputs the high bit is $\bigoplus_i k_i\oplus\bigoplus_{i<j}y_i y_j$. It follows by induction using distributivity. The extra requirement is visible in an exact counterexample. In the earlier four-bit code $k1xy$, the two input tuples $(0100,0100)$ and $(0101,1101)$ have the same address and phase sum. The joint probe $(0100,0100)$ answers zero on the first and one on the second. Thus two eight-witness factors give 32 joint profiles and only 16 combined complex basis records. Three give 128 and 32.

![The four carry values on a cube](carry-plate.svg)

**Why fixed probes fail.** Any XOR of fixed probes is again a fixed probe. If $B_1(t,p)\oplus B_2(s,q)$ is unchanged under opposite turns, fix $s$. The change in the first term under a turn is then independent of $t$. Two turns cancel that change. Therefore the first test is blind to sign. The same applies to the second. In particular no individual pair of witness probes survives the full phase identification. In coordinates the missing carry has odd parity over its four input combinations, while every affine Boolean expression has even parity. Merely reusing fixed answers by XOR cannot produce the high bit.

**How the same comparison computes the carry.** Allow both arguments of a test to depend on the input. Use the repo's [comparison-preserving flip](input/minimum-recovery/origin/Origin.lean#L69) to form $P_a(t)=t+\operatorname{flip}_a(t)=B(t,a)a$. For any two active probes $a,b$ there is a common detector $p$ by [the common-probe lemma](input/minimum-recovery/origin/Origin.lean#L92). Then

$$B\big(P_a(t),P_p(P_b(s))\big)=B(t,a)B(s,b).$$

The first argument is zero or $a$. The second is zero or $p$, and $B(a,p)=1$. For the carry use $s=t$ equal to the joint witness, with $a,b$ reading the two low phase bits. Any common detector yields the same result. This needs one comparison between two variable expressions in addition to joins, fixed-direction flips and fixed probes. Zero such comparisons cannot suffice in this model. No separate Boolean AND gate is needed. This describes the resources of a mathematical computation. It does not imply a particular physical execution rule.

In the real tensor space, with chosen orthogonal complex structures $I_1,I_2$, the product $I_1\otimes I_2$ squares to the identity. Sharing the oriented scalar means imposing $I_1\otimes1=1\otimes I_2$. Multiplying by the first turn shows this keeps the minus-one sector of $I_1\otimes I_2$. The other sector identifies opposite orientations. The comparison construction before balancing retains both. This locates the additional step in [v6 P5 and P6](sources/THEORY.md#L53).

[Lean fixed-probe obstruction](Phase.lean#L11) · [Variable test](Phase.lean#L46) · [Existence](Phase.lean#L53) · [Forced table](Phase.lean#L79) · [8K figure](carry-plate-8k.png)

## Backend and verification

[The table interface](directions.py) returns the rank, component supports and capacities without choosing a frame. Its separate exhibit method uses input order to produce one example. It does not present that order as an invariant. [The composition interface](composition.py) keeps the signed and shared-phase operations separate. Factor widths are given by the input record types.

~~~python
from directions import Otherness
from composition import Record, signed, balance

M = Otherness((62, 61, 59, 55, 47, 31))
assert M.analyze().directions == 4
d, slots = M.anchored(0, 1)
assert d == 63 and slots[2] == (5, 6)
a = Record((0,), 1, 0)
b = Record((0,), 1, 1)
assert signed(a,b).sign == 1
assert balance(signed(a,b)) == Record((0,0), 0, 0)
~~~

Run **bash verify.sh** from this directory using Lean 4.36.0 and Python 3.9 or newer. Pass the obelisk-v6-wt parent directory as the first argument to use live dependencies. The supplied [verification log](verify.log) includes all declaration reports and checks. Six new Lean modules and eleven source dependencies compile with warnings treated as errors. The copies under sources are contextual documents. The checks do not require a network connection.

The Lean files check the four-name equivalence, movement of axes, anchor identities, gate algebra, joint-profile equality, fixed-probe obstruction, variable comparison and phase table. General rank and dimension counts, the minimal number of name marks, the symmetry classification of triples and the linear tensor arguments are written proofs. The Python checks cover every labeled symmetric zero-diagonal table on one through six names, every scalar pair in the rank-six example, the complete two- and three-factor witness products and 65,536 carry evaluations. These finite checks complement the general arguments.
