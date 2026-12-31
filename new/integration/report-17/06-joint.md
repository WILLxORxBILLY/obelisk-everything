# 06 · A receipt can disappear at one cut and still be recovered

**Theorem 17.9 (exact joint price).** Take the anonymous experiment of [04](04-aperture.md), even $n\ge4$, with all $N=2^{n+1}-4$ frame and mask pairs. Add one protected receipt input at the beginning from an alphabet of size $a\ge1$. Every pair is possible for every receipt. Then allow $n+1$ adaptive scalar calls. At the deadline return the receipt, frame and mask, and restore an initial independent payload of size $b$ (classical values or a quantum input of dimension $b$ with arbitrary reference). Reject on any flagged loss, including loss of the receipt, with arbitrary junk thereafter. The exact closed prices coincide:
$$
 \boxed{D_C=D_Q=b\left[1+a(2^{n+2}-8)-\lfloor a/2\rfloor\right].}
$$
If the receipt must also be sharply recoverable just after reply $n-2$, both prices become $b[1+a(2^{n+2}-8)]$. That larger price already supports sharp receipt access at every successful cut after capture. Both formulas hold even with compulsory hit coverage by the end.

The protocol issues deterministic classical requests from the live carrier, independently of the unknown payload. The **same** reversible gate acts for each delivered reply bit, regardless of request, time or receipt. Requests do not copy history out of the register. The receipt symbols are a separate initial input type. The detector and honest query execution are supplied, with no silent faults. The decoder receives no transcript. This is an observer of a specified interaction with a stable exterior, not a cost for building the exterior plant. Only the payload requires coherent preservation. The receipt symbols are classical inputs. For a requirement of coherences *between* receipts or an actuator retaining a copy of a choice, one must change the channel test.

### Why at most one saving per pair

The sum law of [03](03-composition.md) applies to a fixed lawful decision tree. A realization also needs to generate the requests. The lower bound allows the compiler to choose any such tree. For each receipt all $N$ reply words must be different. Otherwise the same gates on the same blank would give opposite sharp verdicts. There are only four missing words among $2^{n+1}$ possibilities. This argument charges access to choices. A controller retaining a separate answer would invalidate it.

At depth $j$ after the receipt each binary prefix has $C=2^{n+1-j}$ possible suffixes. Write $S$ for its actual suffix set in a specified receipt tree. Whenever two distinct (receipt, prefix) nodes have intersecting suffix sets, their whole payload supports are orthogonal or disjoint. Apply that very suffix to both. This uses common **reply** gates even when the future requests differ. Each node costs at least $b$ since a fixed successful completion returns the entire payload. Mixed seeds do not change these tests.

* For $0\le j\le n-3$, each $|S|\ge C-4>C/2$. Every pair conflicts. The live cost is at least $a2^j b$.
* For $j=n-2$, $C=8$. Every prefix occurs. All sets have size at least four, with at most one four-set per receipt. All pairs conflict except possibly two complementary four-sets. Group these four-sets by **unordered complementary pair**. Different groups and all larger sets are mutually orthogonal across groups. If one group has counts $r,s$ on its two sides, the two sides separately require $rb,sb$ dimensions. The group costs at least $\max(r,s)b$. Summing saves at most $b\lfloor a/2\rfloor$. This argument works even for noncommuting subspaces and odd $a$. If the receipt must be sharp here the exceptional overlaps are forbidden as well.
* At $j=n-1,n,n+1$, the final dimension is at least $aNb$ and each reply can at most double dimension, by the sum of the two gate images. This gives respectively $aNb/4,aNb/2,aNb$.

Add the initial blank of dimension $b$ and sum. The flagged erasure argument makes these simultaneous lower bounds on the actual memory. No chronology register has been added.

### Two trees on the cube

Pair receipt names arbitrarily. For one pair use local names 0 and 1. The following is a complete construction at $n=4$. All pairs of probe masks below are in the pin coordinates of Chapter 04. Denote a binary query and its two subtrees by $[p,q](L,R)$ with zero going left. A sole pair means a last query. Let
$$
 J=[7,1],\quad K=[7,2],\quad L=[11,1],\quad M=[15,8],\quad
 V=[15,4],\quad W=[15,1].
$$
In the following expressions $M,V,W$ can also be internal queries. Use the following suffix programs:
$$
 \begin{aligned}
 U&=W\big(V(M(J,J),M(K,K)),V(M(K,K),M(J,J))\big),\\
 H&=W\big(V(L,M),V(M,L)\big),\\
 F&=W\big(M(J,J),M(J,J)\big),\\
 G&=W\big(V(L,M),V(L,M)\big).
 \end{aligned}
$$
The two trees are $[3,3]([5,5](H,F),U)$ and $[3,3]([1,6](G,H),U)$. The third launch is always 15, which hits every selected actor in both frames. The short programs $F,G$ each see eight cases and give all eight words. Each $U$ sees sixteen and gives all sixteen. The two occurrences of $H$ together see eight cases with **the same requests**. Here are all of them, in suffix order.

| Remaining replies | Receipt | First replies | Frame | Mask |
|---|---:|---|---|---:|
| 000 | 0 | 00 | E | 8 |
| 001 | 0 | 00 | U | 7 |
| 010 | 1 | 01 | U | 11 |
| 011 | 1 | 01 | U | 12 |
| 100 | 1 | 01 | U | 3 |
| 101 | 1 | 01 | U | 4 |
| 110 | 0 | 00 | U | 8 |
| 111 | 0 | 00 | E | 7 |

Merge exactly the two roots of $H$. The incoming bits differ, so no same-letter injection is broken. Use a full binary subtree from that one root. Until then use distinct points, and use distinct subtrees elsewhere. The paired live sizes including the blank are
$$
                   1,\ 2,\ 4,\ 7,\ 14,\ 28,\ 56 .
$$
**One missing instant suffices.** In $H$ write the first two responses as $x,y$. The table shows that $x+y$ is the receipt over the binary field. Both queries use the same launch 15. Ask $(15,5)$ and then $(15,1)$ instead, obtaining $x+y,x$ directly, and use the original final query. This triangular change leaves the suffix tree full, preserves hit coverage, and returns the receipt on the very next reply after the merge. The cheaper price therefore suffices even with receipt access at every successful cut **except** $n-2$. [Merged.obl](Merged.obl) checks the genuine eight-case comparisons, the two single-query ambiguities and the direct recovery by the combined pin. This is a check of the received data. It does not turn the actor choice or the merged slot into a native primitive.

The physical gate never consults a receipt flag at the merger. The common suffix questions are executable from the merged state, and the stable exterior itself provides the distinguishing responses. For a terminal chronological reward the entire successful request and reply sequence is computable from the final triple. This reconstruction does not imply availability of every intermediate answer at the merger. At the merged point even an all-powerful decoder cannot guess the receipt with worst-case success above $1/2$ without further interaction.

The [tree witness](certificates/cohort.json) contains both trees, with shared leaves labeled by the frame and subset index. [joint.py](joint.py) checks the port formula, coverage, routing consistency, leaf bijection, gate completion, and failure behavior. [Explicit paths and permutations](certificates/joint.json) order gates as replies zero and one, receipt zero and one, then loss. There are 112 points including the initial blank. An unpaired receipt uses Chapter 04. For the variant with sharp intermediate access, run that same single-receipt program inside disjoint receipt branches.

### Every even face

First use $n-4$ queries $p=q=e_0+e_i$ for $4\le i<n$. They give $d_0+d_i$, with $d=\tau^u s$. If any reply is one, use four diagonal queries on the first four coordinates, then test a known unequal pair by the off-pair comparison of Chapter 04. These five remaining replies range over all 32 words conditional on the early nonzero pattern. All assignments of the first four coordinates and frame are admissible in this case.

If the early replies vanish, all extra entries of $s$ equal $s_0$. Thus the first four are a proper nonempty subset. Extend each probe of the two four-coordinate trees by zeros. The unused coordinates of each transformed probe are constant. Their aggregate contribution vanishes since there is an even number of equal extra entries. The first four contributions are exactly the cube experiment. Every extra actor was covered in the initial comparisons. This proves the same single merger at depth $n-2$ and saturation at every other layer. Only the four-coordinate case is a claim about the native cube.

Use orthogonal payload copies at each point. The gates act by permutation of points tensored with identity. The final response returns the quantum payload on all matrix units. A single path closure per symbol and identity on loss implement the entire joint service. No storage outside the count survives from call to call in the receiver.

### Binding to an actual service

For one initial grounded co-write, idle plus 945 raw codes gives $a=946$ if the **code** is owed. For site-or-off only use $a=64$. Distinct raw input letters encoding the same site may use the same initial permutation. A lower bound follows by retaining one representative per site. At $b=1$ the prices are

| Initial obligation | Terminal only | Also sharp at the critical cut |
|---|---:|---:|
| Two grounded names | 112 | 113 |
| Site or idle | 3,553 | 3,585 |
| Raw code or idle | 52,504 | 52,977 |

These are conditional joined experiments. They require independent realizability of the initial alternatives and later masks and legitimate control of the requests by the receipt. The rank-22 implementation alone supplies neither premise. If receipt-dependent requests are forbidden, all labels have the same reply tree. At the critical level even identical four-sets overlap and complementary four-sets cannot occur in the same tree. This gives the larger price with a matching receipt-independent protocol. Thus receipt-dependent routing, even with **just one changed second probe**, can have a strictly measurable value. If a forged first symbol can impersonate an obligatory occurrence and all later answers coincide, even this larger carrier is insufficient.

The operational distinction is specific. The experiment may borrow a future distinction from a stable correlated exterior through legal requests. It cannot borrow a distinction from a hidden programmer or from a forecast of an unexecuted call. When the exterior no longer answers, a mandatory intermediate receipt changes the exact minimum.
### Rigidity of the optimal price and the December defect

For **even** $a$, every minimum-price implementation loses the same amount in a particular intermediate game, even in quantum memory. Interrupt immediately after reply $n-2$ and ask for the original name. This is a terminal diagnostic on the installed strategy, with no subsequent calls. Optimal worst-case success is **$1/2$**. With a uniform name, uniform independent hidden case, and maximally mixed independent payload (uniform classically), optimal success is **$1-2/N$**. At four this is $13/14$. These statements concern the cheaper optimum with this additional diagnostic evaluated afterward.

Indeed exact equality forces all $a$ exceptional four-sets to occur, and every complementary group must have equal counts $r=s$. At that layer the dimensions of all the orthogonal summands must be minimal. Inside each complementary group the two lists of payload spaces are **two complete orthogonal decompositions of the same $rb$-space**. Equality requires this, but does not a priori identify the two bases. Each exceptional node has a different name. On an input uniformly mixing the payload basis, each node carries the normalized projection onto its own summand. To see this, distinct basis inputs must be perfectly distinguishable there under a common completion. Their $b$ nonzero orthogonal supports fill dimension $b$, so each is a unit line, even if preparation allowed a mixed seed.

Choose either side uniformly in a group, then a uniform node and compatible case on that side. Both mixtures are the same normalized identity. Even guessing the side has value at most one half. Conversely within the group choose equally between the two decompositions as one terminal POVM with half-weight projectors and return the indicated name. Outside exceptional groups read the name sharply. This attains the worst-case bound and is optimal on the uniform population, since exactly $4/N$ of the population enters the exceptional groups with equal node weights. No randomized choice of installed hardware is involved.

In the point construction orient the two sides of each group by signs and use the sign of the receipt. On the lawful finite population choose any full-support law and let $P$ condition on the actual live point, $T$ multiply by the sign. The [December identity](../report-09/07-defect.md) gives
$$
 L=(I-P)TP,\qquad D=L^*L=P-(PTP)^2
$$
on the record space. At a shared point let $w$ be the conditional plus probability. Its normalized indicator has eigenvalue $4w(1-w)$. Every other eigenvalue is zero. In this construction the defect rank is exactly $b a/2$, the extra price of forcing sharpness at this cut. Uniform independent data give eigenvalue one there and best side loss $2/N$ over the entire trial. On the direct recovery route the next reply reduces the rank to zero. The extra price is unchanged under reweighting by a full-support law, while the eigenvalues and game losses can change. The rank statement uses the actual point realization. The common mixed state argument supplies the quantum obstruction without positing a simultaneous classical record of two incompatible bases.
