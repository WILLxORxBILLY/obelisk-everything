# Joint receipts under the actual weights

[Exact data](packet.json) · [Weighted audit](packet.py) · [Reverse and refusal](extra.py) · [Formal checks](Receipt.lean) · [Alternate disclosure control](Recode.obl)

## 1. Which words and requests are counted?

The installed rank-six comparison has columns $36,20,11,4,2,1$. Its calibrated inverse has columns $32,16,8,52,10,9$. Let $F$ have rows $3,4,8,48$ in that order. Vectors and masks are low bit first. Use the five actors $140,538,553,708,884$ in two extra hyperbolic pairs. On clean ingress their output is $(DX,FX)$. A service that reverses the five turns must take that whole live output as its operand. The erasure experiment below deliberately breaks this requirement.

I audited [entropy 36](../peer/EREADME.md), [the common launch](../peer/EBridge.md), [the refusal experiment](../peer/EService.md) and [Blueprint 19](../peer/BREPORT-19.md) by recomputing their relevant quantities. The original [weighted addresses](../peer/partition1.csv) and [ordered source bits](../peer/words.json) suffice. The nine-bit windows give ranks 0 through 511 once per active name. Inverting every twelve-leaf location by the address and parity tests verifies all 4,096 active placements in [the supplied packet](../peer/packet.csv). For each active start take
$$X_i=(s_i,s_{i+4},s_{i+2},s_{i+8},s_{i+6},s_{i+10}),\quad S_i=(-1)^{51\cdot X_i}.$$
All 64 inputs occur, with multiplicities 1 through 15 in a 512-start active name. There are eight such names. The 286 flats keep their original signs, weight 512 each, and have no request. Total mass is 150,528. The frame is fixed in a run. The two frames are alternative installations and do not double this probability law.

### Sharp acquisition from the mounted leaves

The common experiment starts with twelve active leaves. Its nine window masks on those leaves are $(4095,1,2,4,8,16,32,1024,2048)$. Together with address masks $(73,146,292)$ they form an invertible chart. Thus even with the address supplied, all 512 windows occur. The last tap $f(w)=s_{i+10}$ is a Boolean function of the nine-bit window at $i$ in this prescribed trace. A direct subset-lattice inversion gives 211 nonzero monomials of degree at most eight, including one of degree eight. [The audit](window.py) implements an independent evaluation of every coefficient, 511 translation witnesses and a constructive parity decision tree. [Exact data](window.json).

* **Last tap alone, fixed linear observations.** Each nonzero window translation $v$ has an explicit argument with $f(w)\ne f(w+v)$. Any fixed linear panel of rank less than nine has a nonzero invisible translation on the fixed-address fibre. No nonlinear decoder can resolve that pair. Reading the window attains rank nine.
* **Last tap alone, adaptive parity observations.** The indicator of a leaf of depth $d$ is the product of at most $d$ affine functions on the window. Summing the indicators of leaves labelled one bounds algebraic degree by worst depth, giving eight as a lower bound. For attainment the true set has even cardinality. In any attained affine flat of dimension at least two with an even number of true inputs, choose a nonconstant parity annihilating their XOR. This exists since that XOR lies in the direction subspace. Both half-flats have even true counts. Stop on constant cells, at latest on dimension one. The exhibited tree stops on 80 windows at depth seven and 432 at depth eight.
* **All six taps.** Even adaptive parity acquisition needs nine answers in the worst case. Input $X=10$ occurs at just one window. A path to it must isolate a point in a nine-dimensional affine fibre. The nine fixed masks suffice.

These prices concern scalar parity observations followed by computation. They do not count anchor table entries or the preparation cost of arbitrary parity readers. The common program computes the response from the declared window law. A genuinely chronological tap claim would require access to the source and return of the sampling apparatus. The ten 527-turn advances and ten inverse blocks in the peer sampling construction would alone cost 10,540 turns, excluding preparation and taps. These are outside the raw-leaf tariff.

With $Y=63$, the product is $X$ on either frame, and relaunching the actual result gives $X$ again. The two public readers $1,40$ are parities of that result. Every linear reader can be served later iff $X$ can be recovered, since the six coordinate questions distinguish all $X$. The certified frame bit is additionally required for the continuation $(1,2,4)$, whose answers differ. The prescribed initial discriminator and the later product answer can carry that **same** bit on the accepted fixed service. Equal values do not certify that either action occurred. For each frame the checker recomputes every middle gate against the base-only arm and verifies the discrepancy $51\cdot X$ independently of the resident. The scalar answer alone does not establish that contact.

## 2. A single decoder across the release and a refusal

For the four-slide sign, information retained privately and information released to the public observer play different roles. Given one active public cell of counts $a,b$, the visible compression of multiplication by the sign is $m=(a-b)/(a+b)$. The squared off-block map is $1-m^2$. Thus the active weighted defect is
$$
U_{\rm active}=1-\sum_{\rm cells}\frac{(a-b)^2}{512(a+b)},\qquad U_{\rm packet}=\frac4{147}U_{\rm active}.
$$
The last factor is the fraction of total mass on active names. The public observer keeps the name. These formulas also follow directly by replacing two signed columns by the normalized constant and its orthogonal complement in each mixed cell. Equality to the maximum requires balance in every occupied cell.

For the same input, let $t=FX$, $a=1\cdot X$, $b=40\cdot X$. The public packet is $(ok,ok\,a,ok\,b)$. The clean private tag is taken **before** any fault. In [packet.json](packet.json) the row order within each service is $[X,t,ok\,a,ok\,b,ok]$.

| Public field | Clean counts $(+,-)$ | Erase tag before inverse |
|---|---:|---:|
| Pass 00 | 63,63 | 14,0 |
| Pass 01 | 65,65 | 1,0 |
| Pass 10 | 65,65 | 4,0 |
| Pass 11 | 63,63 | 9,0 |
| Refuse | absent | 228,256 |

The clean inverse uses $X_0=a,\ X_1=a+t_0,\ X_2=t_1,\ X_3=t_2,\ X_5=b+t_2,\ X_4=t_3+X_5$. Every public value has 16 inputs. The four-bit tag is optimal for a detached receiver with these public bits. The public defect is maximal. Releasing the raw tag instead would reveal the sign by $t_0+t_3$. The passing record is usable for repeated questions about this same input. A public reply itself refines the record. A later release of $51\cdot X$ ends the crossing. Repeating the same two published bits on the same corrected product adds nothing. Replacing the ingress by $DX$ is a different future, as the [descent audit](../peer/EDescent.md) explains.

On erasure the return test accepts exactly $\ker F=\{0,3,48,51\}$ by injectivity of the inverse. The active defect is $114/121$, the whole one $152/5929$, both for the zero reader and for the two gated parities. The latter parities refine only the already positive pass cell. All erased nonzero tags cause refusal. In that cell the held tag alone leaves four possible inputs per occupied tag. If later questions about the failed input are still legal, **60** states are needed in the largest public fibre. If refusal is a terminal symbol, only one refusal answer is owed. To claim recovery on both clean and erased cases one must specify the stronger record. Six bits encoding $X$ always work. Even 60 labels suffice globally as a precommitted code with these public fields. Assign distinct labels to the 60 outside the kernel, then give each kernel element a label used by an outside input with a different public parity pair. Within each clean public cell this is injective. On refusal the kernel is absent. The decoder uses the received status and parity pair. This does not repair an actually damaged register.

For the hidden frame and every independent $X$ permitted, with no prior frame bit in the public release, the clean and recoverable-refusal prices become 32 and 120 states respectively if later $(1,2,4)$ is owed in both branches. The product bound holds because the questions distinguish every pair inside the relevant public fibre. A carried frame bit meets it. Giving that bit to the receiver in the earlier transcript removes the extra factor. If the demanded answer is exact phase rather than input, the clean public fibre capacity is 130 and the damaged refusal capacity is 484 per active name. None of these numbers budgets an extra unknown clock.

In general, on a fixed transcript and with explicit refusal answers, form the complete vector of demanded responses on the allowed futures. A detached deterministic receiver needs at least as many labels as different such vectors in that transcript. Indexing the vectors suffices for the static question. Requiring the same encoder **before** knowing which observation will occur is stronger. The common codes above and below handle this timing explicitly. None of these static counts supplies missing physical permission, repeated source access, or the actual reverse.

## 3. New obstruction under the same weights

For the shortest rank-six graph word consider the alternative service that requires every transport turn to hit and otherwise refuses. All actors commute. The all-hit domain is $\{11,56\}$, with masses $15,13$ and both signs positive. This is checked for all 720 shortest orders in [the census](chronology.json) and follows also because all-ones hit coordinates are fixed by any orthogonal change of actor basis.

The two pass supports $\{0,3,48,51\}$ and $\{11,56\}$ are disjoint. **The entire public joint law of name, sign, zero reader and status is identical.** The histories even agree on both signs of the refusal cell as counted above. Recovering this law to arbitrary precision cannot identify the service. The actual status at a single known start can. Without the start, the two public parity readings distinguish the distributions but leave overlaps on pass 00 and pass 11. Every two-bit plane recovering $X$ together with $FX$ is bijective on $\ker F$, hence leaves an overlap. On a passed case one extra authorized parity, mask 11, is sharp. It vanishes on the four kernel elements and is one on both all-hit inputs. This statement concerns an additional reading of the same $X$, available directly or through unit-product access. Two refused histories on the same $X$ can still be identical at every value-only reader.

## 4. New sharp protection against a single erased auxiliary coordinate

Change the disclosure task. Keep the four-slide sign fair for a clean run and for **each** known possible coordinate erasure before the inverse, with that coordinate fixed independently of $X$. Require later recovery of $X$ even on refusal. The release always includes status and gates every other public data bit to zero on refusal. A coordinate index $j$ is side information only when explicitly supplied by the test contract, e.g. a named challenge. A fault need not identify itself. This distinction changes the answer.

First, the clean design with two fair public bits cannot keep this guarantee. In the actual measure set
$$
W(m)=\sum_{i=0}^{511} S_i(-1)^{m\cdot X_i}.
$$
Its nonzero support is $\{2,4,\ldots,30,51\}$. A public linear mask space $P$ is fair iff $W$ vanishes on $P$, by expanding each fibre indicator in characters. A coordinate erasure with tag mask $e$ passes iff $e\cdot X=0$. Thus fairness for clean and erased runs requires and suffices that $W$ vanish on $P$ and $P+e$. Indeed each clean public signed mass and each corresponding pass mass must vanish, forcing the complementary mass to vanish even if all refusals are pooled. Every fair linear $P$ has dimension at most two by projection to the two endpoint bits 0 and 5, since every nonzero mask with endpoints 00 is forbidden. If $P$ complements the tag and has dimension two, any tag coordinate makes the span three. **Even one such status then destroys fairness.**

A matching solution uses five private bits. Take the public parity $a=1\cdot X$ on acceptance. Reorient the auxiliary chart by the symplectic matrix $S$ with rows $(8,13,10,11)$, leaving the six data axes fixed. Its new tag $z=SFX$ has masks $(48,59,52,55)$. The five conjugated actors are $(780,986,1001,580,500)$. This preserves the initialized projection and the full pairing. It changes the prescribed auxiliary coordinates, so this is a separate implementation choice when those coordinates are negotiable. The actual order and synthesis must be supplied. For every coordinate the three nonzero masks in its span with 1 avoid the forbidden set. Hence all these gated public reports are fair.

Store the following word before a possible erasure, with one common encoder:
$$
(b,z_0+a,z_1+a,z_2+a,z_3+a).
$$
On acceptance $a$ is visible. On refusal at known coordinate $j$, $z_j=1$ and hence $a=1+(z_j+a)$. Invert $S$ and use the clean decoder. The refused case for any given $j$ has exactly 32 possible inputs and only one public word, so no smaller private alphabet works even with arbitrary nonlinear coding. If $j$ is concealed, the union of refusals contains 60 inputs with a single public word. The bound of 60 is attained by the assignment of §2 using the opposite parity $a$ for each reused kernel label. Thus the index matters even when it is independent of the source. If the entire mounted bank is still queried for free, these detached bounds do not apply.

There are 720 ordered symplectic bases of the tag coordinates. Among the 2,825 linear mask spaces, 1, 47, 240 are fair in dimensions 0, 1, 2. Respectively 1, 36, 96 of those have zero intersection with the tag row space. Testing all associated symplectic charts gives 224, 1,152, 0 robust combinations. The original chart even leaks at zero prior on a single erasure of mask 4 or 8.

**Sharp stop at two.** Requiring fairness for every singleton and every pair of erasures is impossible even with only public status. The singleton tests force all four independent tag masks to have nonzero endpoint signatures. Some two signatures coincide. Their sum is nonzero with endpoints 00 and therefore has nonzero signed mass. But a simultaneous erasure of these two coordinates passes precisely when both bits were zero. Expanding this indicator leaves one quarter of that nonzero mass, since the constant and the two singleton signed sums vanish. This argument also holds when the failure is allowed to be silent at zero lost coordinates. It assumes every such test can actually be requested. No erasure is promoted to a reversible primitive.

## 5. Chronological reverse in the same service

For a fixed installed word known to the executor no hidden choice of final order is owed. If the actor order is undisclosed and may vary over **all shortest** realizations of the specified graph, the numbers are different. By [Blueprint 19 §3](../peer/BREPORT-19.md), the actor coordinates are precisely orthonormal changes of the fixed displacement basis, with one shared full extension at minimum length. Enumerate odd binary columns successively perpendicular to all previous ones and retain extendible prefixes. [Independent enumeration](extra.py) gives:

| Chart | Extendible prefixes by depth including zero | Terminal orders | All prefixes |
|---|---|---:|---:|
| Six with four extra coordinates | 1,15,120,360,720,720 | 720 | 1,936 |
| Eight | 1,8,24,48,48 | 48 | 129 |

Different prefixes require different chronological reverse lists, even if a hit is silent. This proves the lower bound at a detached cut without the order or progress supplied. Even with the current live target all prefixes can coincide there on $X=0$ in either full input chart. On actual nonzero all-hit starts the terminal obstruction still holds. The six-bit packet has $X=11$ at phase 27. The eight-bit extension has $X=15$ at phase 85. The word index attains the static upper bound. A prefix tree extends legal push and pop actions by partial injective maps. This prices allowed exact chronology, not a total implementation with self-loop refusal. For a completed single undisclosed rank-six word independent of $X$ and installation, while the public transcript is just the two clean parities and status, all-reader plus frame plus order recovery needs $16\cdot2\cdot720=23,040$ alternatives. This product is sharp in that declared finite service. The fixed published program owes no such order factor. A weak inverse-effect request also needs no order. A prior trace, repeated use of the same order, correlated choices or a retained controller modify the joint fibre.

## 6. Replay and scope

Run `B=/path/to/obelisk-lang bash verify.sh` with Lean 4.36 and Python 3. The [packet checker](packet.py) tests both actual frames, 64 input values, all six-bit readers, independent graph correction and both releases. The orientation census is exact. The [Lean file](Receipt.lean) verifies the two inverses, tag identity, erased kernel, explicit collision, successful and failed decodes, and endpoint pigeonhole lemma. The complete proofs use the measured signed sums in addition to these lemmas.

[Recode.obl](Recode.obl) is a diagnostic of the optional §4 transformation generated by [adapter.py](adapter.py). It applies the five turns to every input, computes the five private fields, returns a clean copy and four separately damaged copies by reverse order, and derives acceptance by testing all ten residual coordinates. To erase bit $j$ it uses two actual turn displacements with paired then original unit actors and XORs the result from the target. The many-to-one operation is deliberate. The five runs per value are independent audit copies, with 2,432 written turns, 1,315 occurrences of other, 59 of change and 60 compare expressions over 64 cases, and ten independently reversed judgments. Holding the private fields is a specified release obligation. Test diagnostics expose intermediate values to the harness. The optional recoding neither supplies the source nor validates the separate common schedule by proxy.
