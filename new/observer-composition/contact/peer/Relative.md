# 20 · Can the same encounter compare its two orders?

[Verification and replay](README.md) · [Source and proof ledger](LEDGER.md) · [Offline explorer](atlas.html) · [Cross.obl](Cross.obl) · [Previous report](../joint/REPORT.md)

**Yes for disclosed signed operands and a reversible comparison of their products. A positive encounter alone does not force the physical comparison.** The distinction can be witnessed in the same program. Two actual terms generate each of two ordered products, their difference acts on a closed two-word carrier, and a second use undoes it. Replacing the installation by one with identical comparison answers leaves this calculation unchanged. Even perfect knowledge of both individual signed actions can leave one independent sign between visits.

The main algebraic result is a complete reduction of the relative order word. It identifies exactly which comparisons can reveal the difference, explains the apparent exception in the real square and gives an operational reading of mask 51. The proof uses four signed parents. There is no need to install a matrix gate or a sampling law.

![Original and alternative parents for the same square](figures/parents.png)

## 1. What is being compared

Work in the finite binary alternating chart of the pinned studies. Write the comparison as $B$. In the nondegenerate signed model each grade has a monomial representative up to scalar, and exchanging two monomials costs $(-1)^{B}$. These are hypotheses of the charge model. The dictionary by itself does not calibrate two physical sites into that model.

Retain the ordered grades $p,q,r,s$ with signed involutions $x,y,z,w$ above them. Require $B(p,q)=B(r,s)=1$. Any endpoint signs are absorbed once in the four operands. The native unsigned productions give $a=p+q,\ b=r+s$. In the specified word convention $i xy,i zw$ square to one and represent these grades. Transposing a producing pair changes this oriented lift. The native unsigned `produce` forgets that change. For comparison with the peer proofs use

$$
 U=(x+y)/\sqrt2,\quad V=(z+w)/\sqrt2,\qquad
 M=\begin{pmatrix} B(p,r)&B(p,s)\\B(q,r)&B(q,s)\end{pmatrix}.
$$

The factors are algebraic bookkeeping. All tests below can clear denominators. Neither $U$ nor $V$ is a native signed-word literal. Both square to one. Products act from the left, so $UV$ applies $V$ first. The request is a scalar sign relating the two orders, or an explicit refusal when neither sign works. A finer request is their exact relative operator $K=UV(VU)^{-1}=UVUV$. An independent question asks what a continuation using specified probes could tell.

For a homogeneous probe $T$ of grade $t$, set $i_0=B(p,t), j_0=B(q,t)$. Expanding four terms and using anticommutation gives

$$U T U=(-1)^{i_0}T(xy)^{i_0\oplus j_0}.$$

This has grade $t+B(a,t)a$. The other natural parent choice negates $y$. Throughout, the same choice is used at both visits unless a weaker contract is explicitly tested. These conventions follow the [parent-conditioned lift and both contact proofs](LEDGER.md). No central sign can be read from the unsigned turn alone.

## 2. The relative return theorem

**Theorem 20.1.** Let $m=M_{00}, u=M_{10}\oplus m, v=M_{01}\oplus m$ and $\pi=\bigoplus M_{ij}=B(a,b)$.

1. If $\pi=1$, the unsigned orders already disagree on $a$. The relative word has exactly four nonzero terms of magnitude $1/2$ in grades $0,a,b,a+b$. It cannot be a single monomial.
2. If $\pi=0$, then, even for dependent grades,

$$
\boxed{K=(-1)^m(-xy)^u(zw)^v,\qquad \delta=\operatorname{grade}K=ua+vb.}
$$

The full scalar request succeeds exactly at $\delta=0$ in this second case. On any legal collection of monomial probes the signed actions agree exactly when $B(\delta,t)=0$ for each of their grades $t$.
3. Four distinct product grades require exactly $a\ne b$ under the two positive tests. On this domain the scalar answers are $+1$ at 0000 and $-1$ at 1111, with exact refusal everywhere else. If $a=b$, only 0110 and 1001 are possible. Both are scalar cases. The sign is $(-1)^m\lambda$ where $xy=\lambda zw$ and $\lambda\in\{1,-1\}$.

**Proof.** In the odd case the two orders send $a$ to $b$ and $a+b$. In $K=U(VUV)$ the two terms in $VUV$ have grades $p+B(b,p)b$ and $q+B(b,q)b$, by the probe formula. Their two coefficients of $b$ differ. Multiplying by $U$ gives the stated grades once each, since $B(a,b)=1$ implies independence. This establishes the stronger support claim.

In the even case $M_{ij}=m\oplus ui\oplus vj$. Put $U_u=(x+(-1)^u y)/\sqrt2$ and likewise $V_v$. Moving each term back across the other pair gives $VU=(-1)^mU_u V_v$. Thus $K=(-1)^m(UU_u)(V_v V)$. The two factors are respectively $1$ or $-xy$, and $1$ or $zw$. This is the key step in [Echo.lean](math/Echo.lean), proved over any ring as the unscaled equality with four copies on the right. The probe comparison follows by conjugating the second output by $K$. Both unsigned turns leave $\delta$ fixed when $\pi=0$, so the test can use the original input grade.

Inside each row or column the product grades differ because both actors are nonzero. The two diagonal differences are $a+b$. With four distinct slots the coordinatewise ratios are exactly $(-1)^{M_{ij}}$, proving the constant-mask criterion without requiring four independent parents. With equal actors each row and column has difference one. The two products $xy,zw$ occupy one grade and square to $-1$, so their ratio is a sign. Substitute in the box. Flipping just one parent reverses this scalar while preserving all grade comparisons. ∎

![Independent patterns and observable sectors](figures/matrix.png)

**Visibility law.** For four independent parents, the two constant masks agree under every conjugation probe, the four nonconstant stripe masks disagree on a parent, and the eight odd masks disagree already on the grades of some parent-span probes. The two checkerboards have $\delta=a+b\ne0$ but $B(\delta,p)=B(\delta,q)=B(\delta,r)=B(\delta,s)=0$. They agree on the *entire generated algebra* by linear extension. This conclusion concerns access by conjugation. Direct signed products expose other information. An additional reachable grade outside $\delta^\perp$ is necessary and sufficient for this action test. In a full nondegenerate chart exactly half the grades separate it, a counting identity.

The completion problem for **all** grade labels has a different minimum. If the four-parent Gram matrix has rank $d$, comparisons with those parents have a $(4-d)$-dimensional kernel on their span. Each new external probe removes at most one kernel dimension. Nondegeneracy extends each missing functional, attaining $4-d$ when those probes are available. The alternating four-by-four determinant is $(1+\det M)^2$ over the binary field. Hence ten masks require zero extra directions and six require two. The checkerboards require just one for this particular defect. Closing the old span under `turn`, `other` and `produce` cannot supply it.

![A comparison missing in the parent span](figures/probes.png)

## 3. Why the two actual fixtures reach this test

[Bridge and proof](fixtures/README.md) compute both resident rosters, their selector traces and the six-bin PairFold writer. The two rank blocks are separate installations in a direct sum. No cross-bank comparison is used. At rank eight the path is $7,39,103,71,7$, at six it is $7,39,55,23,7$. Both start with actor 32. The third vertex is the second plus actor 64 or 16. The successive pairs share 39 and have matrix 1001. They are outside the four-independent theorem but have distinct actors. Their returns have grades 96 or 48. The held witnesses 35 and 10 respectively hit these grades. A signed test on the parent span alone misses both.

**Theorem 20.2.** For the two actual banks a nondegenerate six-dimensional chart realizing all sixteen independent patterns is obtainable with zero additional resident service calls when two already evaluated aggregate outputs can be retained. Starting from the four-space, one extra independent direction is necessary and sufficient to realize all matrices in ambient coordinates. Two are necessary and sufficient to make the enlarged chart internally comparison-faithful as well.

Indeed the original two hyperbolic pairs are $7,39$ and $r,h$, with $(r,h)=(10,48)$ or $(36,96)$. Given the first plane, project the requested last two parents onto it using their two columns. Positivity then requires complement pairing $1+\det M$. A two-dimensional symplectic complement only has positive independent pairs. One additional perpendicular direction $k$ enables the independent silent pair $r,k$ as well. The resulting five-space has radical $k$. The second additional direction pairs with it. The two projections come from $S=L(7)$ and $S+Z=L(h)$, where $L(t)=\sum_{v\text{ resident}} B(v,t)v$ and $Z$ is the third-vertex sum. Both are retained from work already performed. The resulting axes are

| Rank | Two initial pairs | $k$ | Dual |
|---|---|---:|---:|
| 6 | 7,39 and 10,48 | 44 | 4 |
| 8 | 7,39 and 36,96 | 54 | 97 |

This pays for retention and local operations. It does not infer that these sums were kept historically. The six-space suffices for this test, even where the rank-eight roster cannot reconstruct the full ambient support. At fixed first parents and fixed second actor only four masks occur. The sixteen-pattern sweep varies the second actor. The proof and separate fixed-actor controls are in the fixture supplement.

**An independent check on the original labels.** Origin 62 derives a unique all-positive star under positive closure of the retained square and witness. The principal [Cross.obl](Cross.obl) uses that star. Derive 32 from 7 and 39, recover 64 from 32 and the selected 96, return the held 35 to 3, then use positive productions to obtain 35, 4 and 68. The same pair of actors has the following five presentations. Mask bits read by row, left to right.

| First parents | Second parents | Matrix | Relative result |
|---|---|---|---|
| 3,35 | 4,68 | 1111 | scalar −1 |
| 3,35 | 39,103 | 0011 | grade 32 |
| 7,39 | 39,103 | 1001 | grade 96 |
| 3,35 | 36,100 | 0000 | scalar +1 |
| 67,99 | 36,100 | 1111 | scalar −1 |

All five pass on E and U through the same comparator body. The silent pair requires leaving that positive closure. The competing star changes the witness. The first and fourth rows alone rule out an actor-only decoder even with full knowledge of both unsigned turn maps. The independent four-mark chart is an embedding with its own parent assignment. No collision of labels is used to infer a physical joint contact.
## 4. The exact native comparator and its limit

**Theorem 20.3.** On a fixed calibrated chart with four installed signed operands, two positive receipts and a retained common monomial root, an alias-free, reversible native comparison of the two ordered product lists exists. It realizes exact scalar classification and the two-sector response on a single occupied input for each distinct cell. One sign bit of carrier state is optimal for a faithful action of the two possible relative signs. Neither the list comparison nor the existence of the two signed actions supplies a physical coherent use of $U,V$.

**Construction.** [emit.py](emit.py) expands fixed words using [the original types](semantic/README.md). No host loop chooses the sector or returned sign. All four cells are evaluated on every installation. At rank eight the six-axis subchart is named by the native selector. The remaining word axes are required to be zero for parents. The chart convention, width, named roster, route, root and word bindings are installed information. In particular the program does not convert an anonymous incoming profile into a word.

* Compare both unsigned pairs. Check the four word squares, and compare each word's commutators against the chart axes with the responses of its assigned parent. Compare the two root copies in grade and both phase bits using `enact`, inverse and `"sign"`. The sign of $iW$ XOR that of $W$ gives the low phase bit. This tests exact literal equality. Initialization supplied the root. Equality does not authenticate its origin.
* Form both positive actors and signed lifts. Compute both unsigned orders and reverse them. For each cell with operands $X,Y$ form $L=XY,R=YX$. Run each leg on its own retained copy of the root and undo by its literal inverse. The difference $LR^{-1}=(-1)^{M_{ij}}$ is itself a native word. Use it as a right multiplier on `anchor`, the **two different** words $T,-T$. The closed action is either identity or exchange. Both are self-inverse. The sign reading distinguishes the roots, and `reuse` plus `reversible` check the complete four-transform family. A singleton cannot carry the exchange faithfully.
* Keep each left monomial together with its sector tag. When roots agree the right monomial differs by the tag alone. The formal split $(L+R)/2,(L-R)/2$ places $L$ in exactly one sector. The active tag and retained left monomial determine both orders by sum and difference. The code computes presence and the rejoined high sign. It retains the literal words too. The two-case sign orbit supplies both possible starting orientations. The separate presence calculation starts in the plus sector and uses the tag twice. At the level of bits the full update on any sector pair $(P,N)$ is the two multiplexers $(P,N)$ or $(N,P)$. Dropping the hidden sector gives $PTP=0$ on the plus input for a swap, while $PT^2P=P$. This realizes the F09 lost-return control without requiring a physical splitter.
* `wordOK` admits the even reduction. All four candidate monomials are formed and `branch` selects their **readings**, with the high phase corrected by $m$. The boxed grade is computed by `change` and `other` on comparisons. `scalarOK` additionally checks zero grade. `answer` is gated by that success flag and `refused` is its complement. `directOK` and `directSign` separately implement the strict distinct-slot service, which declines coincident actors. In those cases per-cell tags still describe the uncollected list. Only the reduced echo certifies the scalar of the sum. Scratch results, including signed lifts computed under failed prerequisites, are never authorized by their mere presence.

The signal is actually computed and the sector carrier actually permuted by the interpreter. There is no new instruction for adding words, turning a bit into a word, scheduling a visit or extracting an answer from a Force proof. Some diagnostics still run on invalid input. A response guard is a data condition, not a physical interlock. An evaluator error is outside this successful refusal contract.

**A converse for the word interface.** A single word-valued native term, even at arbitrarily padded width, cannot implement the K4 parent action on a comparison-faithful rooted encoding. On grade differences of a variable word every such term acts by $0,I,J,I+J$, with $J$ the global exchange of the two binary halves. This follows from the exact term classification in [20S](semantic/README.md). Both nilpotent options cannot fix a nonzero difference and the $J$-fixed plane is comparison-silent. Fixing a positive pair therefore forces identity on every difference. The four-mark contact fixes marks 3 and 4 in grade, which form a positive pair, and moves 1 to 2. The contradiction survives nonlinear encodings keeping those rooted comparisons. On a closed list of words a further problem appears. Native target lookup always chooses the first equal representative. Forward followed by inverse returns that representative, so literal reversibility on indices is equivalent to no duplicates. [Alias.obl](semantic/Alias.obl) is the two-index sharp reversal.

These arguments leave multiwire simulations open. In particular the comparison above evades the one-word obstruction by acting on **the relative sign**. A literal $U$ on an arbitrary input requires a coherent sum outside the monomial type. Its action on disclosed finite data can be described by Boolean circuits or by signed lists. Neither implementation itself establishes that the listed event occurred.

![Two visits and their retained sectors](figures/returns.png)

## 5. Minimal missing information and the loss of a compiler

**Theorem 20.4.** On distinct slots three contracts have different exact answers.

* If both arms use the same installed lifts, the four cross bits suffice. Even a common rephasing of each contact cancels between orders.
* If only the two **individual signed conjugations** are known to agree across visits, and the possible parent changes are signs, the two signs of each pair must change together. Apply the action to its first parent. Negating just one of the two changes the output to the opposite second parent. Conversely simultaneous negation preserves every conjugation. One remaining XOR between the two visit offsets can reverse the entire scalar answer. Refusal on mixed masks is stable.
* If only grades are fixed, let $e_i,f_j$ be the two sets of visit sign offsets. The effective comparisons become $M_{ij}\oplus e_i\oplus f_j$. Their four-bit parity is a complete invariant. Necessity follows by cancellation. For sufficiency, any even difference is the rectangle of §2 with a constant absorbed into one row-offset vector. Every odd mask must refuse. Every even mask permits both signs and a mixed refusal as the offsets vary.

The [ring and Boolean proofs](math/README.md) include all three claims. On a scalar instance in the middle contract, any further lawful record permits a correct deterministic decoder **iff** it separates the two effective signs, including all nuisance histories on each side. The two-history restriction is `rooted_iff`. For general fibres, a collision proves impossibility and disjoint answer fibres define a decoder on attained records. One distinguishing bit is information-theoretically exact. This criterion neither produces a probe nor removes its cost. A pair of separate probes of the two conjugations, repeated arbitrarily, cannot reveal a simultaneous sign change. A direct reading of an exposed signed word can. These are different access models.

**Sharp countermodel to an unconditional physical reading.** Start at the same positive receipt. Keep identical all grade responses, parent data, resident transitions and answers to allowed individual conjugation calls. Consider a completion with both arms using the common lift, and one whose second visit to the first contact uses its negative as an operator. Both agree on every declared separate call by cancellation. By induction every deterministic adaptive policy using those calls issues identical choices. The outcomes of a relative test would differ. This completion is excluded by a genuinely retained common-lift contract. It is admissible when only separate actions were retained. If the contract includes the actual signed word readout of both visits, the countermodel must be tested against that richer interface instead.

Separately, replace the source after preparation by an indistinguishable copy, or allow the pending world to stop. A clone can even reproduce every exposed word. The stopped world agrees on the entire cut before the act. Neither example posits a reference or a compulsory next step. An independently authenticated occurrence would separate the stopped continuation, and an independently source-linked comparison would separate the copy. A receipt reconstructed by the same deterministic compiler from that common cut separates neither. Thus a two-element collision suffices for each failure. No one-world counterexample to record sufficiency is possible.

**Loss.** A total deterministic policy loses on at least one of two colliding, opposite instances, hence has worst-case unit error there. A sound partial policy refuses on the shared record. In an explicitly randomized guessing game only, the two success probabilities sum to at most one, so minimax success is $1/2$ if a fair guess is allowed. It is $1/3$ for a full three-way collision under the same convention. With $d$ equipriced admissible labels in a fibre, the elementary bound is $1/d$ with uniform guessing. These game calculations charge no physical prior to Obelisk. The phase-quotient game's richer controlled character access requires its own premise. For exact deterministic compilation a common response has to exist on each joint history class, with a legal common initialization and every required continuation. The sign bit alone says nothing about availability of those operations.

## 6. Paid acquisition and reuse

On distinct grades put $A=\prod_{j=1}^3(1+M_0+M_j)$ and $Y=A M_0$ in binary arithmetic. A valid all-zero mask gives $(1,0)$, all-one gives $(1,1)$ and mixed gives $(0,0)$. Exact fixed affine readings need four bits. A nonzero kernel vector collides with zero and has a different answer. The full classifier costs exactly three shared binary products after acquisition with free XOR and a supplied one. Its singleton indicator $Y$ has degree four and $k$ products give degree at most $k+1$ by reverse substitution in multilinear form. On the even domain three free coordinates suffice and exactly two products are required. On the constant promise just one comparison suffices. The [16-case Panel](Panel.obl) derives its rows by native signed exchanges, checks failure on deleting any coordinate and includes a fourth product for an infeasibility control. It checks nonempty forced, varying and empty fibres separately.

| Executed installation | Bytes | Turns | Enact occurrences | Explicit change | Branch | Checker sum |
|---|---:|---:|---:|---:|---:|---:|
| Six-axis standalone | 17,637 | 8 | 469 | 143 | 10 | 153 |
| Eight-axis standalone | 20,742 | 8 | 573 | 177 | 10 | 187 |
| Cross including both banks and taps | 125,883 | 775 | 573 | 183 | 10 | 193 |
| Panel | 6,254 | 0 | 256 | 4 | 0 | 4 |
| Seam plus phase test | 1,063,029 | 30,730 | 0 | 273 | 0 | 273 |

These are reproducible [source and checker counts](native.json) for the actual scripts, including diagnostics. They are not minima for a physical machine. Cross has 3,356 bindings and 8,330 checker leaf occurrences. The native pair tests retain four tagged slots and two root orientations. There are no hidden input tables of signs. The 16 input rows and all comparison axes are literal installation costs. The selectors and six-bin writer are inside Cross. In the [fixture replay](fixtures/replay.log) the two taps return $(3,3,4,4)$ of 96 and $(21,18,21,18)$ of 384 under the specified fixture conventions. A different physical capture model must also pay for origin, contact, persistence and reference.

## 7. An actual geometric consequence

The positive pairs $(7,8),(11,55)$ in the low six of Report 19 give $a=15,b=60$, checkerboard 1001 and $\delta=51$. The Gram map fixes 51. Consequently **the exact signed order distinction on an incoming probe is the conserved question $51\cdot X$**. These are a new installation inside that chart, not a relabeling of the rank-eight square. For the actual chronological input, [Phase.inc](Phase.inc) extends the unchanged Seam expression by the two productions and their difference. It computes the comparison before transport, on the five-turn result and on the pool. The independent signed expansion checks the word, while the native phase extension evaluates its comparison functional. It never injects the expected mask as an input.

On the declared count of 512 mounted phases, 256 return each sign. The original 17 nonconstant public records remain exactly balanced by sign. Publishing this distinction destroys the crossing on every cell where it is determined. More quantitatively, for any public partition with signed cell means $m_c$ and observed frequencies $w_c$ summing to one, the best empirical agreement $P$ and residual $U$ satisfy
$$
2P-1=\sum_c w_c|m_c|\le\sqrt{\sum_c w_cm_c^2}=\sqrt{1-U}.
$$
Take the majority per cell and apply the weighted square inequality. Equality requires constant absolute bias on occupied cells. A compulsory exact answer on only some cells can cover at most $1-U$ of the count, attained when the other cells are balanced. No sampling law is inferred.

The chronological shift is a single cycle of length 512. Any nonconstant deterministic quotient must follow a cycle whose period is an even divisor of 512. It therefore separates the two parity residues. Their signed sums are $-20,+20$. A partition with every cell balanced cannot refine that distinction. The native recomputation also checks every one of the 17 has more chronological transition pairs than labels. Projected reuse, literal inverse and progression in time are separate requirements.

![Actual phase inputs and failed chronological updates](figures/clock.png)

## 8. What has closed

The positive-selection receipts suffice for a chart and an exact two-order test **on installed signed data**. The even relative return is a monomial. Its visibility is an exact comparison condition. An alias-free native sign action and reversible sector model follow. A live coherent comparison still requires an attained joint visit retaining its relative orientation, a legal way to use the two arms together and evidence linking that act to its source. The two-history argument rules out deriving these from the stated separate observations. It does not rule out a richer, independently justified physical encounter. All four obligations in the [handoff ledger](LEDGER.md) remain separately accounted for.
