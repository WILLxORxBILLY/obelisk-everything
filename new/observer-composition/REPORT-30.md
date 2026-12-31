# 30 · Buying a certificate without knowing the law

[Original certificate](receipt/peer/positive/README.md) · [Algorithm](receipt/law/model.py) · [Exhaustion](receipt/law/check.py) · [Exact results](receipt/law/results.json) · [Pivot proof](receipt/law/Pivot.lean)

**To bring back a minimum positive certificate for an unknown nondegenerate alternating law takes exactly twice its size in worst-case scalar queries.** The loss is unavoidable even with unlimited inference. An interrogation can learn the law earlier, and can then use it to decide which additional evidence to obtain. Its private conclusions cannot replace missing positive receipts.

## 1 · Three experiments

Use disclosed binary coordinates of even dimension $n=2t\ge2$. Write $N=\binom n2$ and $m=N-t$. A specimen carries one fixed unknown nondegenerate alternating bilinear form $B$. Each requested pair returns one sound bit $B(u,v)$, including zero, with both labels bound to that request. The complete-address model permits all such pairs. No other information about the specimen is returned. A strategy can adapt only to previous answers. Count every request. Worst-case results apply to exact terminating policies. With randomness and a hard bound, fix any seed correct on the whole finite population. Expected costs are different.

A **positive delivery** must exhibit an actual subset of the successful requests whose equations alone single out the law under the promise. The recipient may ignore ordering and never needs to infer anything from an absence or from a choice of schedule. In particular it cannot just decode a message from a controller's choice of labels. We can require the subset to have exactly $m$ elements.

| Task | Rank 4 | Rank 6 | All even dimensions $n\ge4$ |
|---|---:|---:|---:|
| Minimum evidence for a specified target, signed or positive | 4 | 12 | $m$ |
| Learn, fixed labelled scalar list | 6 | 15 | $N$ |
| Learn, adaptive | 5 | 14 | $N-1$ |
| Deliver minimum positive evidence, adaptive | 8 | 24 | $2m$ |
| Deliver positive evidence, fixed list | 12 | see §5 | exact finite cover in §5 |
| Persistent bits for the identified law under a common decoder | 5 | 14 | $N-1$ |

All entries are zero at $n=2$. The extra cost in the fourth row is incurred even though the active law itself never changes. In particular there is no universal all-positive first question at $n\ge4$.

## 2 · Auditing the certificate premise

The [new source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/README.md) is correct under its promise. A scalar equation has coefficient row $u_i v_j+u_j v_i$ for $i<j$. On a consistent affine slice of dimension $k>t$ the Pfaffian has degree below $k$, so there are evenly many nonsingular points. The source's four positive rows force $a=1,b=e=0,f=1+c+d$ in its indicated order. The remaining Pfaffian condition is $c+d+cd=0$, forcing both to vanish. Mixed positives eliminate cross terms **before** inferring nondegeneracy on individual blocks. The [original checker](receipt/peer/positive/verify.mjs) row-reduces and tests rank independently of the polynomial identity. It enumerates $2^t$ compatible arrays through $t=10$. Its JavaScript number shifts for enumeration are sufficient at those sizes.

There is also a determinant-free lower bound. Fix one coordinate functional $f$. On any incident-edge slice through a nondegenerate $B$, the perturbations are $B+f\wedge g$. Choose $a$ with $B(a,-)=f$. If $g(a)=1$, then $a$ is radical in the perturbed form. Otherwise $x\mapsto x+g(x)a$ is an involutive change of variables carrying the original form to the perturbed one. Thus the nondegeneracy indicator is affine on each star, including stars with no nonsingular point. Every two-edge face sharing a vertex has even parity. In the multilinear Boolean expansion only matchings can occur, giving degree at most $t$. Multiplication by fewer than $m$ affine agreement factors still has degree below $N$ and even total parity. [Lean](receipt/parity/Star.lean) formalizes this argument and the decision-tree lower bound. [Constructive upper proof](receipt/positive/Upper.lean).

## 3 · Signed learning

Deleting the last vertex of a nonsingular alternating matrix leaves an odd restriction with radical dimension one. Its radical has dimension at most one since the last column must be injective there. Conversely coupling its nonzero radical vector $z$ to the last axis with value one suffices. Indeed pairing a putative radical vector with $z$ first kills its last coordinate, and then the last column kills the remaining radical. Read the odd restriction, choose any nonzero coordinate of $z$, read every other last-column entry and infer the omitted one. This takes $N-1$ calls with basis names only.

Counting ordered symplectic bases gives
\[
 L_n=2^N\prod_{i=1}^{t}(1-2^{1-2i}).
\]
To see this, divide the number $\prod_{j=0}^{n-1}(2^n-2^j)$ of ordered bases by the product of $(2^{2i}-1)2^{2i-1}$ choices of a hyperbolic pair in each remaining orthogonal space. The first probability factor is $1/2$, and the sum of all subsequent deficits is below $1/6$. Hence $2^{N-2}<L_n\le2^{N-1}$. Both the decision tree and the retained law need $N-1$ bits in the worst case. Reuse of a complete law can answer every basis comparison, so an indistinguishable pair of stored laws is impossible.

For a fixed list, the map on coefficient arrays is linear. **Every nonzero alternating difference** $D$ arises from two nonsingular forms when $n\ge4$. In a basis splitting its nondegenerate part into two equal-sized halves, $D$ has an identity off-diagonal block of size $s$ and zero diagonal blocks there. For $s\ge2$ replace the identity by $M$ and $I+M$ respectively in the two forms, using the transpose in the opposite block. Take $M$ a direct sum of companion matrices of $X^2+X+1$ and $X^3+X+1$, possible since $s$ is a sum of twos and threes. Both blocks are invertible. Give the radical part a common nondegenerate pairing. For $s=1$, pair each of the two axes with a different spare axis. Flipping the original edge preserves invertibility. Therefore the fixed map must have zero kernel. All $N$ coordinate pairs attain the bound. The basis change in this proof exhibits rivals and is never handed to the controller.

## 4 · Exact online price of positive delivery

**Lower bound.** Maintain the set of laws consistent with the zero answers alone. Answer zero whenever that set contains a law giving zero, otherwise answer one. The ones are then forced by the preceding zeros. Inductively the maintained set equals the complete transcript fibre and is nonempty. At a successful leaf, the zero equations alone must therefore isolate the law, so there were at least $m$ misses. The positive delivery condition independently forces at least $m$ hits on the **same run**. Even mistaking a forced hit for a free receipt would invalidate the argument's experimental contract.

**Construction.** Work with a list of disclosed vector addresses initially the axes. It spans a nondegenerate remaining space. At a step of dimension $d>2$, choose its first member $a$. Search the next $d-2$ members for the first partner $c$ giving one. If all fail, the final partner is forced by nondegeneracy and remains unqueried. For every other member $w$ learn $B(a,w),B(c,w)$, reusing all earlier misses. Replace its address by
\[
 w'=w+B(a,w)c+B(c,w)a .
\]
The replacement gives a basis of the orthogonal complement by an invertible triangular elimination. Pairing with $a,c$ shows orthogonality. The complement is nondegenerate. At dimension two use the promised pairing without a query. No physical port is renamed by this arithmetic. Every actual query addresses the resulting original-coordinate labels.

A step costs $2(d-2)+h$ where $h=1$ if a pivot hit was actually read, else zero. Thus the learning phase costs $m+H$, with $H=\sum h\le t-1$. To reach $2m$ every one of these pivot hits has to be usable in the certificate of this construction. A direct application of disjoint standard certificates does not establish that property.

**The shift that pays for the pivots.** Group consecutive steps by twos. In each four-block choose its images of axes $1,2$ as $a+c,a$ for the first pivot. Its actual hit, if present, has the exact labels of receipt $(2,3)$. For the second pivot use images $4,8$ equal to $a'+c',a'$. During its partner search only, ask $(c+a',w)$ in place of $(a',w)$. The answer is unchanged since the earlier partner $c$ is orthogonal to the remaining space. The actual hit now has labels $(11,12)$ since $11=3+8$ and $12=4+8$. No change of labels after observing the outcome is used. If a final two-block is left, its pairing was inferred and there is no hit to pay for. Transport the source construction through this computed frame. Request the remaining $m-H$ positive receipts, including any compulsory encounter previously only inferred. The result is exactly $m$ authenticated positives in $2m$ probes. This works without an acquisition oracle. [Implementation](receipt/law/model.py) · [Lean pivot lemmas](receipt/law/Pivot.lean).

If each probe costs $c>0$ and a silent probe has a further surcharge $s\ge0$, this same policy attains exactly $2mc+ms$ in the worst case. It has at most $m$ misses. Fixed transport of $m$ authenticated pairs adds its own fee. No optimality for arbitrary directional bus prices follows.

**Joint register.** Keep the $m+H$ learning answers in chronological order and pad trailing zeros through width $N-1$. Learning stops on a prefix-free set of transcripts since the algorithm knows from past answers when its frame is complete. Padding is injective on that set. Every continuation can reuse one address. The remaining positive emissions must still be made. In particular the compact law address by itself cannot attest that they occurred.

## 5 · What a fixed positive bank has to cover

For each labelled wedge $q$ let $P_q$ be the laws giving one. For a fixed list $S$, the received positives determine every true law iff
\[
   \forall B\ne C\ \exists q\in S:\quad B\in P_q,\quad C\notin P_q .
\]
Necessity takes $C$ as a rival to the delivery for $B$. Sufficiency excludes all such rivals using the positives. Equivalently the supports of the answers are an antichain. For exact minimum-sized delivery additionally require, for each $B$, a subset of $m$ positives whose intersection of $P_q$ is $\{B\}$. These are finite necessary and sufficient minimum-weight cover formulations, including restricted banks with unequal fixed query prices. Signed tests instead allow either direction of disagreement. They do not implement a positive evidentiary channel.

For rank four the [integer exhaustion](receipt/law/fixed.cpp) has 35 nonzero wedges. The single quadratic relation for a decomposable two-form in four dimensions is the vanishing Pfaffian. Equivalently enumerate the 35 planes. The 28 laws give 588 distinct directed covering constraints. Symmetry permits fixing the first wedge to 1. Branch on an unmet constraint with the fewest possible witnesses and exclude earlier siblings. At least four hits and four misses are necessary for each law by the antichain test and the parity bound. The [run](receipt/law/fixed.txt) rejects 11 in 377,015 nodes. Any shorter list could be enlarged to 11. A 12-entry list in coefficient bit order $12,13,14,23,24,34$ is
\[
 1,3,4,5,9,10,16,17,20,52,55,61 .
\]
[Independent verification](receipt/law/results.json) gives actual operand names and a four-hit witness on every law. Reusing a single fixed four-hit certificate as the observation panel cannot work.

In rank six the count lower bound improves to **25** even for an unrestricted size of the output certificate. Every informative query misses on exactly 6,720 of 13,888 laws by symmetry of ordered independent pairs. Each law needs 12 misses, giving $\lceil12\cdot13888/6720\rceil=25$. A fixed positive bank of 65 queries suffices for identification. Read every basis pair and $B(e_i,e_j+e_k)$ for $i<6$ and distinct $j,k\ne i$ as unordered pairs. For each $i<6$ at least one basis comparison is positive. Any zero entry is forced by the positive comparison with the sum using such a partner. For exact twelve-receipt delivery all 651 planes suffice, **when allowed to choose the actual queried representatives for the corresponding wedge**. That bound can also be reduced to the union of the transported templates over the laws. The precise minimum in rank six for a fixed positive bank is left open here. The adaptive 24 is sharp.

## 6 · Which names exist?

Assume $n\ge4$ in this section. A name bank closed only under successful turns may be too small. Start with the standard $2t$ basis names. Within each isolated pair only its three nonzero vectors can ever occur. A positive-only transcript from these operands cannot exclude adding one cross edge between components. This perturbation is still nonsingular, and keeps all those successes. Silence can be inferred from a separate signed interrogation, never from waiting for more of the same local successes.

**One additional mixed seed is necessary and sufficient for this target with reusable generated operands.** Supply a single name whose vector has one nonzero component in every pair. Within-pair turns vary the occupied values independently, yielding every full-support vector. Adding two such vectors that differ in precisely an odd set of components is a hit. This yields every specified odd-support value. For even $t$, summing a full vector and one supported on all unwanted components plus one desired component, different on just that last component, also yields any nonempty even support. For odd $t$ the parity of occupied components is a quadratic refinement, so odd values are closed under hits.

For even $t$ use the original certificate. For odd $t\ge3$ start with [these twelve actual odd-support pairs](receipt/law/seed.json) on the first six axes. [Exact verification](receipt/law/bridge.py) tests all 13,888 laws. The following short list is essential because the restriction to the first six coordinates need not yet be nonsingular. The wedge rows of
\[
(2,33),(4,9),(8,36),(21,36),(37,6),(46,15),\qquad(5,18)
\]
belong to the linear span of the twelve rows, by direct [binary elimination](receipt/law/bridge.py). Each evaluates to one in the target and is therefore already forced to one without any rank assumption. The first six left entries are an odd-support basis and their right entries have even support. For every remaining axis $w$ and each of these six pairs $(a,b)$ use $(a,b+w)$. This forces all comparisons between the six-block and the later axes to vanish. For two later axes $i,j$ from different planes use $(5+i,18+j)$, writing $i,j$ as vectors. Both inputs have odd support, and the last forced equation gives $B(i,j)=0$. Now the full form is block diagonal. Nondegeneracy descends, fixing the six-block and every remaining plane. Counting the twelve initial and all cross-block entries gives $m$ exactly.

The one-seed claim prices **new starting profiles** on the standard fixture. It allows retaining generated comparison operands and additional hits to construct them. The [recorded schedules](receipt/law/seed.json) use 6 and 22 formation turns for ranks four and six, before the selected comparisons, when earlier profiles are retained. These are expression counts. In a destructive slot model every live earlier operand also needs a carrier or reconstruction. No generated operand becomes a literal line port. The extra-name problem when only named operands may be compared has a different answer. See [positive witness audit](receipt/positive/README.md) and [Origin 30](receipt/peer/Origin30.md).

## 7 · A joint lower bound with two different unknowns

In a separate product experiment require identification of both $B$ and an arbitrary hidden $x$ on the whole $n$-cube. Allow interleaving the scalar law probes with linear observations of the current target after total linear turns. No hit flag, copies or implicit data-dependent names. Allow all basis observations of $x$ directly. On the $x=0$ branch all state readings vanish for every law. Thus the law adversary above survives. With the law fixed on that branch, fewer than $n$ state readings leave a nonzero common kernel, hence an indistinguishable second start. This proves a **simultaneous** lower bound of $2m+n$ for positive delivery and state diagnosis. For signed diagnosis the deepest zero-state branch needs $N-1+n$ queries. Both are attained by appending the $n$ direct observations and solving against the identified law. The data cut needs $\lceil\log_2 L_n\rceil+n$ bits. Fixed lists give the corresponding sum if state probes are fixed too. These claims charge independent unit observations and leave the target unchanged. A restricted sensor bank changes the result, as does letting the controls add a known nonzero offset to the hidden zero specimen.
