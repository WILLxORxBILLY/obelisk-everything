# 47 · The exact price of failing reuse

[Coordinated question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md#chat-casually-in-this-fork) · [Reuse proof](resident/peer/Reuse-rigidity.md) · [Dynamics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) · [Omission rigidity](REPORT-44.md) · [Native control](resident/Reuse.obl)

**One spare elementary contribution cannot hide a failure of reuse. Two can.** This holds for paired complementary transfers with a common calibrated cubic and exclusive rank-one contributions. In every even dimension from six on, two spares suffice for a fixed, genuinely shared list of profiles to pass every basis test and still fail reuse. In the actual positive rank-six bank precisely two of the twenty spurious tensors admit such a realization. One scalar check on the same repeated experiment rejects both.

This is the Origin assignment. The packet proves the Boolean classification and its finite panel counts. The results here concern which physical decompositions can pay for a counterexample. The [next report](REPORT-48.md) addresses physical alignment across the stages.

## 1 · Price the two branches together

Use the packet's separated finite binary space with a nondegenerate symmetric $g$ congruent to the identity. Let $C$ be symmetric trilinear with $C(x,x,z)=g(x,z)$. Define $g(M_xy,z)=C(x,y,z)$. In this section require the calibrated unit $u$ with $M_u=I$. It is characterized by $g(u,z)=g(z,z)$. A mere diagonal does not supply this extra premise before associativity. For a fixed selector put

$$M=M_x,\quad N=M_{u+x}=I+M,\quad D=M^2+M=MN.$$

An elementary contribution is one scalar linear response to the common through-input times one fixed output direction, credited to **one** of the two receivers. It costs one even if it vanishes on a particular input. Charge actual opportunities on a fixed linear map, counting multiplicities. The operator panels have a common domain. The two returned maps must be those of the actual branches, each without free cross-feed or a free synthesized complement. The two branches may be run on separate trials if their simultaneous implementation budget is justified. Just computing $y+My$ by a bypass is outside this price.

**Theorem.** The least total number of such contributions implementing the pair, with unrestricted profile directions for this selector, is

$$\boxed{\operatorname{rank}M+\operatorname{rank}N=n+\operatorname{rank}D.}$$

The same minimum holds requiring each summand to have the reciprocal form $v\,g(v,-)$. A fixed installed population simultaneously serving all selectors can have a higher price. For it, the expression is a lower bound for every split.

* The receiver images sum to the whole space, since $M+N=I$. Their intersection is exactly $\operatorname{im}D$. Indeed, $z=Ma=Nb$ gives $z=Nz+Mz=D(a+b)$. Conversely $D=MN=NM$. Equivalently, $(p,q)\mapsto(p+q,p+M(p+q))$ bijects the product of the two images with $V\times\operatorname{im}D$. Its inverse is $(y,d)\mapsto(My+d,Ny+d)$. [Lean](resident/Excess.lean) checks both inverse and membership calculations.
* Each summand supplies at most one dimension to its receiver. For attainment in orthonormal coordinates $M$ is symmetric with diagonal $x$, by calibration and symmetry. When $x=0$ the map vanishes. Otherwise split off its radical. The remaining nonalternating symmetric form is congruent to the identity over the binary field. To see this, split off norm-one lines until the remainder is alternating, split that remainder into hyperbolic planes, and replace each plane with an available norm-one line by three orthogonal norm-one lines. For line $a$ and hyperbolic pair $b,c$ take $a+b,a+c,a+b+c$. Congruence gives a decomposition into exactly the rank many symmetric outer products. Apply the same argument to $N$.
* $D$ is self-adjoint and $g(Dy,y)=g(My,My)+g(My,y)=g(Mu,y)+g(x,y)=0$, **where $M u=x$**. In this equality $g(My,My)=g(u,My)$ uses the characteristic vector. Thus the form $g(D-,-)$ is alternating. Its rank is even by splitting nonsingular planes. In particular, any nonzero obstruction costs at least two additional contributions. Lean checks the independent-two-output argument under the displayed form identities.

Consequently a paired budget of at most $n+1$ on a determining family of selectors forces reuse there. On a basis and its pair sums this forces a single Boolean product by the packet argument. Under the packet's full rank-six calibration with basis tests already passed, the three specified additional selectors suffice. This derives the projection identity from a cut capacity. It does not infer the budget merely because the **uncolored sum** was implemented by $n$ turns on a different trial.

The price has a second interpretation. If the two contributions $p,q$ range **independently** over their images, each delivered sum admits exactly $2^{\operatorname{rank}D}$ preimages. Under independent uniform preparation the residual conditional entropy is exactly that rank in bits. If $p=My,q=Ny$ are deterministically driven by the same $y$, there is zero such ambiguity given their sum. No sampling assumption is used for the rank result.

## 2 · What identical residents buy, and what they cost

In orthonormal coefficient coordinates let $W$ be the list of actual resident columns. At stage one launch $L^{-1}x$ and through-input $L^{-1}y$, with the packet metric $g=B L^{-1}$. In this chart $g=I$ and $L=B$. If each three-turn echo uses the same $v$ at both ends, before the XOR, the Dynamics correction returns

$$M_xy=W\,\mathrm{diag}(W^tx)\,W^t y.$$

This calculation uses the actual list, and remains true for redundant lists satisfying $WW^t=I$. The two branches literally partition this list when the columns have odd coordinate weight. At exactly $n$ columns, $W$ is orthogonal, so reuse holds. In Report 44 the full and $n-1$ omission reciprocities on $n$ paired turns of rank $n$ force diagonal actors. If these are the very legs offered to this same-source service, its normalized factor list is orthonormal. The gap is the physical requirement of reusing **these very legs**.

Here is an exact counterexample to removing minimality even when the three visits use the real slots. Partition $n$ coordinates into $H,K$ of odd sizes at least three, also denoting their indicator vectors by $H,K$. Write $u=H+K$. Install the following $n+2$ distinct columns

$$W=\{e_i:i\in K\}\ \cup\ \{K,H\}\ \cup\ \{u+e_i:i\in H\}.$$

They all have odd coordinate weight. Counting incidences gives $WW^t=I$. Each diagonal incidence is odd and each pair incidence is even. A distinct triple has odd incidence exactly when at least two members lie in $H$. Consequently calibration and the unit hold. All paired gates $(v,v)$ commute, so **every omission map is reciprocal**, even for multiple omissions. Count every installed gate as served once. The excess of two columns is the decisive resource here.

For the exact defect write $Q=W^tW$. The kernel of $W$ has basis $k,l$ given by the two dependencies

* all $K$ singletons together with the column $K$,
* all $u+e_i$ for $i\in H$ together with that same column $K$.

Both have even weight and they intersect once. Therefore $I+Q=kl^t+lk^t$ is the orthogonal projection onto that kernel. For $A=\mathrm{diag}(W^tx)$ one gets

$$D=W A(I+Q)A W^t=p q^t+q p^t,$$

$$p=WAk=x_K+g(K,x)K,\qquad q=WAl=x_H+g(H,x)H.$$

Here $x_K,x_H$ retain only their indicated coordinates. The two outputs have disjoint supports. The defect has rank two precisely when $x$ is nonconstant on **both** blocks. It vanishes otherwise. All basis selectors pass. Exactly the pair selectors across the two blocks fail. There are $(2^{|H|}-2)(2^{|K|}-2)$ failing selectors. This proves sharpness of two spares in every even dimension $n\ge6$ in the unrestricted resident model. It implies no general positive-closure assertion in other ranks.

At six, the twenty choices of the distinguished triple $H$ give twenty different tensors. The repeated-index calibration and the majority condition on distinct triples determine each tensor. These exhaust the twenty false forms by the independent census. Each fails 36 of the 64 selectors. The failure graph on pairs is a complete bipartite graph with parts of size three. Any two edges can be put within the parts of some balanced split, whereas three edges at one vertex meet every such cut. This explains the packet's minimum of three additional pair tests.

## 3 · Positive production filters the adversaries

Use the exact rank-six comparison rows $(36,20,11,4,2,1)$ of Dynamics. The two elementary lists have 5 and 9 contacts. In their common bank the 36 positive profiles are $P=\{q=1\}$, where $q$ is coordinate parity plus induced edge parity. Positive sums preserve $q=1$. The actual closures are checked, rather than inferred from charge alone. Coordinate parity and this quadratic charge are distinct filters.

For each $v\in P$ form its 41 square-free monomials of degrees one through three. For a self-bound population the XOR of these columns is exactly the proposed cubic, including its repeated indices. Conversely any solution subset supplies an implementation by one echo per member, subject to the additional generation or physical restrictions of a specified installation. Repetitions reduce to parity for this test. Thus nonmembership in the span excludes **all** populations from this bank using unweighted whole-resident XOR, even with unrestricted multiplicities.

[Elimination](resident/slack.py) gives rank 35 of 36 and the sole nontrivial kernel word is all 36 sites. Only 32 of the 1,024 calibrated tensors solve this system. After the basis reuse test just four remain. In each row the smaller set and its complement both generate the whole bank.

| Packet ID | Smaller positive list | Size of alternative list | Reuse |
|---:|---|---:|---|
| 0 | 1, 2, 4, 8, 16, 32 | 30 | passes |
| 75 | 7, 11, 13, 14, 16, 32 | 30 | passes |
| 656 | 1, 2, 8, 11, 31, 47, 52, 59 | 28 | fails |
| 800 | 1, 2, 4, 7, 31, 47, 55, 56 | 28 | fails |

These eight-slot examples are admitted as overcomplete populations of genuine positive profiles. They are **not** elementary six-frames. The other eighteen false forms are evaluated only as abstract tensors or unrestricted decompositions. No false form is called a lawful elementary basis.

**Sharp one-bit comparison after this filter.** Choose $x=17,y=2$. Compare the first and second outputs in direction 32. For the four rows above, respectively,

$$M_xy=(0,12,36,40),\qquad M_x^2y=(0,12,0,0).$$

The bit $g(32,M_xy+M_x^2y)$ is $0,0,1,1$. Zero extra observations cannot decide on the four-case promise of basis *verdicts*, calibration, unit and positive realizability. One released Boolean suffices. Knowing the entire basis matrices instead would already determine the product. This is a price for a pooled syndrome under that promise, not the price of raw calls or of physical source binding.

[Reuse.obl](resident/Reuse.obl) evaluates both full three-turn echoes with these same declared operands. It computes $B^{-1}$ by summing the transvection differences along $B^{-1}e_i$ so that the first result actually drives the next probe. Source launches are $42,16$ and the reader is $9$. The file also computes the Dynamics correction. Its 424 turn occurrences include all four fixtures and correction work. [Five judgment reversals](evidence/res-native.txt) and [all 65,536 abstract slices](evidence/res-slack.txt) are separate checks. The formulas do not identify which physical slot supplied a named operand.

### Audit boundaries

The packet's basis-plus-pair expansion and atom proof work over a common symmetric calibrated tensor. The unit used in our price is an explicit extra calibration before reuse. The packet's mask count assumes whole-operator masks on actual factors. The protected-reference [leakage proof](resident/peer/Receipt.md) bounds a different quantity, the matched-cell loss in an isometric response experiment with an inaccessible reference. Our rank cost and optional conditional entropy above use no such physical assumption. Both upstream scripts and their expected bytes are pinned unchanged in [peer](resident/peer).
