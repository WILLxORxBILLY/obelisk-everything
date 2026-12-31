# Rank six · One decoder, with a real repeated comparison required on refusal

[Exact data](prices.json) · [Independent enumeration](check.py) · [Lean](Split.lean) · [Source theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md)

## 1 · The acquisition contract

Use a **single fixed** symmetric calibrated unit-preserving product on six orthonormal binary coordinates. As a promise, or from a separately priced prior test, every coordinate selector has passed reuse on every column. The population is exactly 32 genuine unordered frames and 20 other products. All minima below are conditional on this population. One cannot use the 32-frame promise before certification. The 20 are algebraic rivals, with no claim that any of them comes from a lawful elementary frame.

For a chosen triple $(x,y,z)$ a single call launches $y$ at selector $x$, with a paid scalar reading against $z$. Write $m=M_xy$. With the usual dot product and coordinate product $x\odot y$, define
$$
 c(x,y,z)=\langle m+x\odot y,z\rangle,\qquad
 d(x,y,z)=\langle M_x m+m,z\rangle.
$$
The normalization of $c$ subtracts known reference arithmetic. A repeated chain delivers that first observation and a second against the same $z$ after applying the same selector **to the actual first result**. Their unnormalized XOR is $d$. It consumes two product calls and two scalar readings. The only exported information is the indicated bits. No class identity, first vector or free alternative reader is delivered. This tariff counts product calls, independently of register routing, issuance, release protection, inverse and temporary storage. The same-recipient contact, availability of the retained operand and association of the two readings are **premises**. A computation that merely simulates the stated scalar pair has no claim to its physical history.

The joint task requires a single program and decoder that identify every true frame and reject all other candidates. In addition **every refusal must exhibit an actual repeated chain with $d=1$**. A valid run must also exercise reuse. This extra condition matters. Inferring that the candidate would fail elsewhere is a different duty.

| Requested output | Fixed | Adaptive | Cost unit |
|---|---:|---:|---|
| Joint task with observed discrepancy | **8** | **6** | Product calls, including repeats |
| Same task with every chain repeated | 10 | 10 | Product calls |
| Frame or refusal without required mismatch | 6 | 6 | Scalar answers $c$, or $c,d$ separately |
| Full identification, even which of the 20 | 7 | 6 | Scalar answers $c$, or $c,d$ separately |
| Validity alone, $c$ only | 4 | 3 | First readings |
| Validity alone, $d$ available | 2 | 2 | Discrepancy bits, each requiring two calls in this apparatus |

For $d$ alone no number of readings identifies a frame. The normalized coordinate integers label choices in the **reference** chart, independent of the hidden frame. Bit zero is the first axis. In all displayed codes the first observation is least significant.

## 2 · Eight fixed calls versus six adaptive

**Fixed construction.** Use the following five chains. Repeat the first three.
$$
 (3,4,9),\quad(5,3,16),\quad(10,6,18),\quad(1,2,8),\quad(3,12,17).
$$
The five first bits exhaust all 32 codes on frames. The three repeat discrepancies cover the 20 others, hitting 8 apiece. Any hit gives a witnessed refusal. The retained output need distinguish just 33 classes if the witness is consumed at the check. Keeping its position or the full transcript is another task. In a clean, freely programmable terminal alphabet 33 classes require and suffice with six binary bits.

**Adaptive construction.** Ask these four first readings.
$$
 (1,2,4),\quad(3,5,8),\quad(3,9,16),\quad(5,9,17).
$$
If the first three bits are all equal, use $(21,3,12)$ as the last, repeated chain. Otherwise use $(3,12,17)$. The all-equal test can use two XORs, one OR and a complement, with control values and routing accounted for in an actual compiler. Each four-bit prefix leaves two valid frames. The fifth first reading separates them. Every remaining spurious case has $d=1$ on precisely this selected continuation. Read $d$ to refuse, or use the five first bits for the frame. The decision uses a single binary choice at the final chain. [prices.json](prices.json) gives the 16 conditions and all 52 outputs. The checker also verifies an alternative three-endpoint implementation of the same optimum. Use $(21,3,12)$ on prefixes 0 and 7, $(3,12,16)$ on 3, 4, 8, 11, 12 and 15, and $(3,4,8)$ elsewhere.

**Converse.** Every second bit repeats the first on the genuine population. Distinguishing 32 frames needs five first bits. Under the all-repeated contract that costs ten calls even adaptively. A distinct refusal in addition to the 32 frames needs at least six binary returns. This proves both adaptive minima.

For fixed acquisition at least two repetitions are necessary. For any mask $x$, three of its six entries agree. The split having that triple on one side passes the entire map test at $x$, as proved below. Thus at seven calls we would need exactly five first readings and two repetitions. All five first bits must be balanced on frames, since their labels exhaust a five-bit alphabet. **Each balanced first reading can witness a failure on at most eight spurious candidates**, so the two cannot cover 20. The eight-call program attains the bound. This also proves a strict cost for the observed discrepancy condition.

Here is the finite compatibility calculation for that bound. Count distinct coupled truth tables of $c$ on frames and $d$ on spurious candidates. Sorting by the two Hamming weights gives

| First ones among 32 | Discrepancy ones among 20 | Distinct tables |
|---:|---:|---:|
| 0 | 0 | 1 |
| 8 | 0 | 45 |
| 8 | 8 | 45 |
| 16 | 0 | 95 |
| 16 | 8 | 225 |
| 24 | 0 | 15 |
| 24 | 12 | 15 |

The enumeration is exact. A calibrated product differs from coordinate AND by an alternating trilinear defect annihilating the unit. Write its coefficients on the ten triples among the first five axes. Each bit adds 1 on all ordered triples of different indices in the corresponding four-set obtained by adjoining axis 5. This is the unique extension with vanishing contraction by the unit. The frame set includes the zero form and each singleton coefficient, so restriction to the frames is faithful on linear tests. Enumerate $x,y,z$ in 0 through 31. Adding the all-ones vector to $x$ replaces $M_x$ by $I+M_x$, leaving $M_x^2+M_x$ fixed. Adding the unit to $y$ or $z$ also leaves $d$ fixed by self-adjointness and $M_x^2 1=M_x1=x$. The reduced triples therefore cover all possible cases. The table is computed by multiplying the actual candidate matrices, without assuming the split formula.

## 3 · Structure of the obstruction in all even ranks

Let $n\ge6$ be even. Choose a subset $A$ of odd size with odd complement $B$, both of size at least three. Use the same letters for characteristic vectors. Put $u=\mathbf 1$, $s(x)=u\cdot x$ and
$$
 P_A x=A\odot x+(A\cdot x) A,\qquad K_A(x,y)=(P_A x)\cdot y.
$$
Here $P_A$ projects orthogonally onto the even words supported in $A$. Define
$$
 x*y=x\odot y+s(x)P_A y+s(y)P_A x+K_A(x,y)u.
$$
The added cubic is the cyclic sum of $s(x)K_A(y,z)$. It is symmetric, alternating and annihilates $u$ as $n$ is even, $P_Au=0$ and $K_A$ is alternating. Its coefficient on different $i,j,k$ equals 1 precisely if at least two lie in $A$. Thus reversing the split changes the cubic by the all-triples defect.

**Exact failure formula.**
$$
 (M_x^2+M_x)y=K_A(x,y)P_Bx+K_B(x,y)P_Ax.
$$
To see it, abbreviate $X=\mathrm{diag}(x)$, $p=P_Ax$, $s=s(x)$, $a=A\cdot x$ and $v\wedge w=vw^t+wv^t$. Then $M_x=X+sP_A+p\wedge u$. The last summand squares to zero since $p,u$ are even and mutually orthogonal. The cross terms use $XP_A+P_AX=p\wedge A$, $Xp=(1+a)p$, $P_Ap=p$, $P_Au=0$. Thus the defect is
$$
 p\wedge\big[x+sA+(s+a)u\big]=p\wedge(p+P_Bx)=p\wedge P_Bx.
$$
The two vectors have disjoint support. Hence the defect vanishes iff $x$ is constant on at least one side. Otherwise its rank is two. In particular all singletons pass, and a pair detects the failure iff the pair crosses the split. Both orientations have identical whole-map discrepancy data at **every** selector. The cut graph recovers the unordered split, while the full cubic distinguishes the orientations. In rank six direct enumeration recovers exactly these 20 labeled spurious products, one per triple. The same classification in higher ranks is not assumed.

**Consequences.** The following prices are exact against the odd-split family, hence necessary for universal tests in this calibrated basis-pass model. Even adaptive tests obey the lower bounds along the common all-zero path on a true frame.

* For pair selectors the minimum is $n/2$. The tested edge graph must intersect every admissible odd cut. A perfect matching works. Conversely, if the graph has no proper odd cut of sizes at least three separating components, each odd component has size 1 or $n-1$. There are at most two singleton components, since any three make a forbidden union. With two singletons, at most one further nonempty even component is possible, since otherwise a singleton and one even component form a proper odd side. With an $n-1$ component there are only two components. With all even components there are at most $n/2$. Thus at least $n/2$ edges are required.
* For arbitrary **whole** selector-map tests the minimum is $t=\lceil\log_2(n/2)\rceil$. Write at each coordinate its $t$-bit signature across masks. Three identical signatures permit an undetected triple. For attainment use all $2^t$ signatures at least once and each at most twice. If every mask fails to detect a split, assign each mask a side on which it is constant. If one side is assigned every mask it has identical signatures, impossible. Otherwise choose one assigned mask per side. The code disagreeing with both stipulated constants occurs somewhere in the full cube and cannot be on either side. This contradicts coverage.
* For **scalar** discrepancies the cost grows linearly. In fact at least $(n-4)/2$ are needed. Write $p=X A+(x\cdot A)A$. In the wedge formula the apparent cubic dependence on $A$ drops out. The term with $A\wedge A$ is zero and $(x\cdot A)^2=x\cdot A$. Thus each scalar answer has degree at most two in the indicator of $A$. On all odd $A$, the product of the zero indicators for the chosen queries must equal the indicator of sizes 1 and $n-1$, which always give genuine products by the same defect formula. Eliminate the last coordinate by parity. In $n-1$ variables those sizes correspond to weights $0,1,n-2,n-1$. Every square-free monomial of degree $n-4$ has coefficient $1+(n-4)=1\pmod 2$ by summing on its coordinate subcube. A product of $k$ zero indicators has degree at most $2k$, even after multilinear reduction. For an upper bound independent uniform $x$ gives two nonzero projections with probability at least $(3/4)^2$, since each dimension is at least two. Given this, independent uniform $y,z$ hit the rank-two alternating form with probability $3/8$. Greedily choose a triple detecting at least fraction $27/128$ of remaining splits. Fewer than $2^{n-2}$ unordered splits are present and $(101/128)^3<1/2$, so $3(n-2)$ scalar discrepancies suffice. These bounds concern the stated family. No claim of a sharp scalar constant in all dimensions is made.

## 4 · Other outputs of the same acquisition interface

These prices distinguish certificate, diagnosis and explicit instance of failure.

* **Verdict by repeats.** The two triples $(3,4,8)$ and $(21,3,12)$ give complementary discrepancy supports on the 20 false forms. No single discrepancy can hit all splits. No first scalar alone separates, as each nonconstant normalized first row varies among frames.
* **Verdict by first readings alone.** Four fixed triples $(3,5,9),(3,12,17),(3,8,17),(2,12,21)$ separate validity. A fixed row panel works iff its kernel misses the 320 differences between true and false candidates. The checker intersects all triples of the 155 possible nonzero first rows. Every intersection misses detection on some difference. Adaptively ask $(3,12,21)$. On one use $(1,2,12),(3,12,16)$, on zero use $(1,10,16),(2,5,24)$. The two verdict populations give disjoint response sets. Two adaptive queries fail even on the first zero branch. Along that branch a second row must hit every remaining spurious form and vanish on every remaining frame, since zero is a frame. Each first row hits at most ten spurious forms. If both hit ten, each has weight 16 on frames. The second row must then equal the first there, hence everywhere. These checks use the separately enumerated first rows, whose pairs of weights on frames and spurious forms are $(16,10),(8,8),(16,0),(24,8)$ with multiplicities $80,45,15,15$.
* **Frame or refusal.** Six fixed first readings suffice by the literal panel in [the checker](check.py). The 33 disjoint demands force six bits. The corresponding adaptive construction also has six bits. In this weaker task refusal may follow from a candidate identifier alone.
* **Full diagnosis.** A seven-row fixed first panel and a six-deep deterministic first-reading tree are in [prices.json](prices.json). The latter has leaves labeled by the ten-bit defect and internal nodes $[q,\text{zero child},\text{one child}]$. Cardinality 52 forces depth six. Six fixed first readings cannot distinguish all candidates. Any kernel would contain a four-space avoiding all nonzero pair differences. Enumerate reduced bases of increasing highest pivot with earlier pivot coordinates zero. Retain a candidate extension $v$ exactly when its new coset $v+S$ of the selected space avoids all differences. Extending $S$ by $w$ only requires checking the additional coset $v+w+S$. The counts in dimensions one to four are $552,25920,54720,0$. Allowing discrepancy rows does not rescue six fixed bits. At least five first rows are necessary to distinguish frames. If there are exactly five, the frames occupy every possible first code, and the sixth discrepancy must hit all 20 spurious cases to avoid a collision.

## 5 · Proof and replay boundaries

Run `bash verify.sh` here with Python 3.10 or later and Lean 4.36. [Split.lean](Split.lean) checks the local bit simplification of the general defect formula. For $w=M_x y$, the parities on all, $A$, and $A\cap x$ are respectively $d,ab,c+(s+a)(c+ab)$ where $d=x\cdot y$, $a=A\cdot x$, $b=A\cdot y$, $c=A\cdot(x\odot y)$ and $s=u\cdot x$. The Lean calculation takes these parities as inputs to the second call. It also proves complement symmetry, one-call impossibility and two-call success for splits, rejection in both joint protocols, and absence of duplicate labels on the 32 frame formulas. The latter formulas use the zero transformation or an even four-set switch $v$, optionally composed with the full six-set switch. Replacing each column by the orthogonal transformation $x\mapsto x+(x\cdot v)v$ gives the displayed `fRead` by multilinear expansion. The full switch adds its own defect since the four-set defect annihilates $u$. These are 32 different frames as witnessed by their labels. [check.py](check.py) independently builds every orthonormal frame from increasing odd columns, computes the product on every basis pair, enumerates every calibrated candidate, and checks all finite assertions. The general graph and polynomial lower bounds and their connection to the operational contract are written proofs.

An idempotent output on a copied frame passes all these numerical tests. A physical claim about the actual source still requires a protected connection or another observation excluding such histories. Neither the finite enumeration nor the Lean formulas add this resource.

## 6 · How long must the source persist?

There is an exact intermediate contract. The good installation keeps one genuine frame. The alternative installation may select **any of the 20 spurious products afresh on each chain**, even knowing the requested triple. Within a repeated chain the selected product stays fixed and uses the actual returned operand. The verdict must name the genuine frame or reject the switching alternative, and each genuine path must exercise a repeat. A refusal here may use the whole transcript. Insisting on an actual discrepancy on every bad run is impossible. The adversary can always choose a split with one side monochromatic on $x$, so that this chain has $d=0$.

**Seven product calls are necessary and sufficient, fixed or adaptive.** Ask five single readings
$$
 (3,5,9),\quad(3,5,17),\quad(3,9,17),\quad(5,9,17),\quad(1,2,4),
$$
then the repeated chain $(21,3,12)$. The first five bits are a bijection on frames. On the switching alternative the first four bits are all zero, even using four different products. Among frames those four zeros leave only forms 0 and 1023. Both give normalized second bit zero on the final chain. Every spurious product gives normalized second bit **one** on that chain, since $c\oplus d=1$ on every split. Thus reject if the first four bits are zero and that second bit is one, otherwise decode on the genuine transcript. The four additional Lean checks at the end of [Split.lean](Split.lean) verify these facts.

For necessity, suppose six calls suffice. On genuine runs second answers are forced by first answers. Delete those unary continuation edges from the genuine decision tree. Every path now has at most five binary questions, and 32 distinct leaves require the full depth-five tree. The switching adversary can arrange $d=0$ locally at each query and allow its resulting first answer to select the branch. Every such branch at any genuine decision is occupied by a genuine frame. Thus some full genuine transcript is reproduced. This also handles adaptive decisions to repeat after seeing a first bit. The argument requires that repeats be adjacent with their input and within-chain product held as stated.

**Single-boundary negative control.** Allow a second spurious product to take over *inside* the final chain. Use form 7 through the first six calls and form 25 on the last. The first five bits give code 16 just as for genuine 1023. The initial product $M_{21}^{(7)}3=61$ gives zero against 12. Reusing 7 would have yielded one. Switching to 25 on that very same value returns 16 and gives zero, completing the exact genuine transcript. The checker verifies every equality. Operand continuity alone has not preserved the operation. This counterexample targets this seven-call program. No universal lower bound on arbitrarily different interleavings is inferred from it.

The switching model includes no counterfeit *genuine* box. A coherent genuine clone with identical released answers to every experiment is a stronger alternative. Authentication against it still requires external causal separation.
