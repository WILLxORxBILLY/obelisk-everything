# Does the persistence of otherness force coupled memory?

[Compare two histories](index.html) · [Lean and finite checks](check.log) · [Earlier execution question](../execution/README.md)

**Preserving comparisons under a common history requires no extra memory. Preserving the original distinction across different, unreported histories can force a two-way coupling.** In the finite binary comparison model, a stronger constraint follows. Every probe produced by the recording dynamics is blind to the resulting trace. A probe that can read it must come from beyond that repertoire.

## 1. The shortest decisive comparison

Keep the [four original names](../README.md#1-three-probes-and-the-fourth). Each compares positively with each of the others and negatively with itself. Charges are their binary sums. The internal probes A, B, C determine the question

$$j=A+B+C,\qquad p(x)=B(x,j).$$

This is the coefficient of D and detects exactly the reports those three probes cannot generate internally. Let $T_qx=x+B(x,q)q$ be the named exchange. Every common sequence g preserves $B(gx,gy)=B(x,y)$. It already has an inverse. No separate record is needed to preserve this relation, or to recover the initial answer when g is supplied. With only internal exchanges, p itself stays constant.

Now run two one-step trials.

| Start | Original p | Step | Present | Present p |
|---|---:|---|---|---:|
| A | 0 | A | A | 0 |
| A + D | 1 | D | A | 0 |

The entire present agrees. Every common future of that present agrees as well. A clock giving the elapsed step count cannot distinguish the trials. This is the [Obelisk recovery test](../../../obelisk-v6/core/Obelisk/Recovery.lean#L7) applied to the past. [Lean witness](Four.lean#L19)

**The extra demand** is that initial answers that differed must remain distinguishable at the endpoint even when the histories differ. Equivalently, a single reader can recover the old bit from the endpoint without the history. The rule need only compare past answers for equality across arbitrary trials. Comparing to one fixed reference then gives the bit up to the choice of which answer to call zero.

If the empty history is included, the present alone suffices exactly when p is invariant under every allowed history. Indeed the empty case forces the reader to be p itself. Otherwise the two trials $x\xrightarrow{g}gx$ and $gx\xrightarrow{\mathrm{idle}}gx$ collide. [General proof](Recall.lean#L10)

This is a claim about an old distinction surviving access to new ones. A law saying merely that a positive pair stays positive under the same exchange is strictly weaker.

## 2. An extra record can be independent of the charge

For each possible history g, the function applied to a final charge y must be $p(g^{-1}y)$. A record tracking only g has to distinguish every different such function, since each history is onto. Naming that function suffices. [Lean lower bound](Recall.lean#L21)

Append total parity as a fifth coordinate. The four named exchanges swap their own coordinate with the fifth. Thus the original D bit could end up in any of five positions. An independent pointer initially at D, moved by these same swaps regardless of the input, says which position to read now. **Five pointer states are necessary and sufficient** for this uncoupled solution. This remains a counterexample even when the system receives no external log. The pointer remembers a route and never senses the charge.

For comparison, one bit of auxiliary memory suffices by recording

$$r=p(\text{start})+p(\text{present}).$$

Initially zero, it toggles precisely on a change of verdict. It is the unique two-label encoding on nonzero endpoints up to names if all starts use the same blank label, the empty history is allowed, and both old answers are possible at each such endpoint. At zero only the blank is needed. For direct verification, a blank at y must mean the old bit was $p(y)$. The opposite answer needs the other label, leaving no room for any different assignment at y. Linearity fixes zero in the comparison model below.

Therefore in an ordinary factorized record (current charge, auxiliary label), a budget of two to four auxiliary labels forces source dependence. A budget of five allows an independent pointer. With no factorization specified, what follows is a bound on distinguishable states.

### Counting actual records

The present charge must still be available. Even if access is limited to the question p after arbitrary further named turns, the [previous two-turn proof](../critical/Names.lean#L56) recovers every present coefficient. The minimal record is therefore the pair (present charge, original bit), restricted to pairs that can occur.

A nonzero word, extended by its parity, marks two or four of the five positions. Permutations can place either a mark or a blank in D's original position. Silence alone always has original answer zero. Thus **31 records** are necessary and sufficient on the full domain. With just silence and the ten nonzero charges generated from individual names, the same argument gives **21**. A bare record of 31 values needs five fixed bits.

For any even number $n$ of independent, pairwise positive names and the outside test associated with dropping one name, this count becomes $2^{n+1}-1$. The parity extension has odd length $N=n+1$. Every nonzero even word has at least one mark and at least one blank. The original name test here is a coordinate, which is a distinct generalization from keeping exactly three internal probes in higher dimensions.

For k specified original coordinates, the sharp number of joint records is

$$\sum_{w\ \mathrm{even}}\binom Nw\sum_{a=\max(0,w-N+k)}^{\min(k,w)}\binom ka.$$

A present word of weight w permits every pattern on the k old positions whose remaining marks fit elsewhere. A history-only pointer instead tracks the ordered positions of those k bits. Distinct coordinates give distinct functions on even words.

| Old coordinates required | Joint records, four names | History-only labels, in addition to the present | Extra binary dimensions in a nondegenerate comparison system |
|---:|---:|---:|---:|
| 0 | 16 | 1 | 0 |
| 1 | 31 | 5 | 2 |
| 2 | 56 | 20 | 4 |
| 3 | 91 | 60 | 6 |
| 4 | 126 | 120 | 8 |

If the past comparison of **any** two original charges must remain recoverable across independent histories, comparisons against all untouched reference charges recover the entire original charge. This is the last row. The cost depends on which otherness must persist.

## 3. Deriving a coupling without postulating a writer

Now require all states, including memory, to be charges in a finite nondegenerate alternating binary comparison space Z. The original V sits in Z by a linear comparison-preserving inclusion i. We impose no register size, writer, direction, update formula or decoder form. The extra assumptions are these.

* Each ordinary history h acts reversibly on Z by $F_h$ preserving comparisons. On V its intended action is $g_h$. The paired actions compose. The attainable pairs form a group because they are permutations of finite spaces and arbitrary finite repetitions are allowed.
* The present still answers every original probe correctly, $B_Z(F_h i(x),i(y))=B(g_hx,y)$. Testing just the original basis suffices.
* The initial answer is recoverable from the final joint state across histories, including idle. We will separately ask which probes can read it.

The comparison completion and this recording contract are premises. Bare otherness does not assert them. In particular a nonzero preset clock or an external path label is outside the stipulated blank inclusion.

Since the original comparison is nondegenerate, $Z=i(V)\oplus M$ with $M=i(V)^\perp$. This splitting is derived. Each comparison-preserving bijection is linear by testing sums against all images. The untouched-probe condition forces

$$F_h i(x)=i(g_hx)+r_h(x),\qquad r_h(x)\in M.$$

Whenever $p(g_hx)\ne p(x)$, we must have $r_h(x)\ne0$ by comparison with idle. Meanwhile $r_h(0)=0$. **The same operation has to affect the auxiliary state differently for different charges.** This rules out the independent pointer. [Lean dependence](Recall.lean#L62)

There is a reverse influence too. If the action sent all of M into M, finiteness and injectivity would make that restriction onto. Orthogonality would then force it to send V back into V, contradicting the trace just found. Some initial auxiliary state therefore changes the original-space output. This is a mathematical property of the full reversible operation. The relevant auxiliary input might be inaccessible to the ordinary dynamics. [Lean reciprocity](Recall.lean#L80)

### Why the memory is invisible from inside

Apply the inverse of the second history to both endpoints, and then compare with an untouched input.

$$\begin{aligned}
B_Z(F_h i(x),F_k i(y))
 &= B_Z(F_{k^{-1}h}i(x),i(y))\\
 &= B(g_k^{-1}g_hx,y)=B(g_hx,g_ky).
\end{aligned}$$

[Lean reduction](Recall.lean#L33) · [Failure of any decoder from the resulting comparisons](Recall.lean#L46)

This holds across **different histories**. Consequently all traces pair to zero with each other. They span a totally isotropic subspace L of M. The span of ordinary endpoints is $i(V)\oplus L$, with radical exactly L. Two endpoints sharing their present charge have the same answers against **every** ordinary endpoint. XOR combinations of those probes add nothing. Neither do further ordinary common continuations.

This is a limit on a closed ontology. If charges are identified by agreement on all probes obtainable by the same recording process, the trace is identified with silence. Such a closed system cannot both preserve the stipulated present responses and make the old answer recoverable after the collision. A larger comparison space supplies a mathematical witness to the trace. Using it requires access beyond the ordinary recording process.

### The exact cost of k independent historical questions

Take any rank-k linear map P on the original n-dimensional space, with the pairwise positive named turns. One pass through all n names cycles the $n+1$ extended positions. Its only fixed even word is zero because the length is odd. For this g, $I+g$ is invertible. The map $P(I+g)$ has rank k. If $r_g(x)=0$, comparing with idle forces $P(I+g)x=0$, so $\dim L\ge k$. Since $L\subseteq L^\perp$ inside nondegenerate M, $\dim M\ge 2k$. [Lean dimension inequality](Recall.lean#L108)

Attain it by adjoining k perpendicular pairs $d_i,e_i$ and identifying a k-bit vector with its combination of the $d_i$. Replace each named turn around q by a turn around $q+P(q)$ in the joint space. The memory remains along the d directions and cannot affect the ordinary turn test. The joint output from a blank start is

$$\boxed{\big(g_hx,\ P(x)+P(g_hx)\big).}$$

The increments telescope. Thus $2k$ extra binary dimensions are necessary and sufficient, although only k of them store varying marks on ordinary trials. This is a dimension count on charge labels. It gives no physical memory size or number of conscious states.

## 4. Which operations are actually forced?

At minimum size for one old answer the auxiliary space is a plane. Name the one nonzero trace d and choose e with $B_M(d,e)=1$. For every nonzero current y both old answers occur. Idle fixes the blank interpretation. The only possible joint endpoint is therefore $(y,(p(x)+p(y))d)$. The zero input stays zero. [A linear version of the uniqueness step](Recall.lean#L126)

The four required joint operations on the reachable states agree exactly with turns about

$$A,\quad B,\quad C,\quad D+d.$$

A recorded D turn changes the flag by $B(x,D)$, precisely the change of p. In the two one-step trials the endpoints are now A and $A+d$. Their difference d pairs to zero with every ordinary endpoint. The complementary probe e sees that difference. **The past is read by $j+e$**, since it adds the present answer to the change bit. The only other single probe reading it exactly is $j+e+d$. [Lean replay for words of every length](Four.lean#L31) · [Reader classification](Four.lean#L47)

The four maps are fixed on the span of the 31 endpoints. On the full six-dimensional space each has precisely two extensions. Composing with the inverse of the displayed turn fixes the hyperplane $d^\perp$ pointwise. The remaining probe e can only stay fixed or become $e+d$, and both work. Thus one can append an optional $T_d$ to each generator. There are three choices of nonzero d in a given register basis, giving $3\cdot2^4=48$ labelled implementations. The compulsory coupling on D survives every choice. In particular the image of e has original component D in both extensions of the recorded D step.

## 5. Why remembering still falls short of the hidden exchange

The [preceding three-write theorem](../execution/README.md#2-three-writes-leave-exactly-one-hidden-exchange) used a device that writes the answer while **returning the entire original charge**. Persistence requires a weaker capability. The compulsory recording takes place as the original charge evolves. For a word returning the charge to its initial value, the trace vanishes too.

Even grant separate turns about d and e, plus the historical probe $h=j+e$ as a turn. These are additional controls used outside ordinary recording. The optional extensions in the previous paragraph become interchangeable once $T_d$ is free. The resulting seven axes are exactly seven edges of a tree.

| Axis | A | B | C | D + d | e | d | h |
|---|---|---|---|---|---|---|---|
| Positions | 01 | 02 | 03 | 04 | 45 | 56 | 67 |

Represent a pair by its two positions, add by symmetric difference, and identify complements in the eight-position set. Even subsets modulo complement form a six-dimensional space. Comparing by intersection parity reproduces the given table. The tree spans every pair by adding along paths. The final edge 67 is consistent because $h=A+B+C+e$ occupies the complementary six positions. This recovers the [eight-port comparison model](../critical/README.md#6-eight-ports-and-the-earlier-exponent) from the memory controls.

A pair turn simply interchanges its positions. The tree swaps generate all $8!=40,320$ permutations. No such permutation can change a pair into a four-position split. Yet $j$ is the split 0123, and $T_j$ takes the pair 04 to the split 1234. Thus $T_j$ is unavailable at any length, even with those extra controls. [Lean obstruction](Four.lean#L69)

The 63 nonzero labels are precisely 28 pairs and 35 four-position splits modulo complement. Grant **any one** additional turn on a split and conjugation by permutations makes every split available. In particular the bare D axis is the sum of 04 and 56. Access to both the recorded and unrecorded versions of this same visible turn suffices. The following word acts as $T_j$ on all 64 joint states, restoring the register. Read left to right.

$$ (D+d),\ e,\ d,\ h,\ D,\ h,\ d,\ e,\ (D+d). $$

The last four turns transport D to j and the first four undo that transport before the middle turn. [Lean identity](Four.lean#L78)

This threshold concerns extra **turns** in the stated menu. It does not classify all possible dynamics. The unrecorded D operation deliberately steps outside the recording contract. Inserting it at will into the histories whose past must remain recoverable would break the guarantee.

## 6. Interpretation and replay

The original question of otherness came from the charge j that the three internal probes could not detect. Requiring its old answer to survive unreported changes produces a second invisible direction d. Access to its partner makes a historical question possible. The pattern has repeated once with a precise mechanism. The proof gives no obligation to repeat indefinitely, and no implication that such a record is experienced.

Run `bash check.sh /Users/will/Developer/obelisk-v6` in this directory with the existing workspace and built checkout. The [log](check.log) records the revision, Lean version and axiom reports. [Recall.lean](Recall.lean) proves the general recovery, dependence, reciprocal effect, internal blindness and dimension steps. [Four.lean](Four.lean) proves the concrete binary identities and the eight-position obstruction. The splitting, parity-cycle proof, enumeration formulas and group interpretation are written arguments. [Python](verify.py) checks the finite counts, the 48 extensions, the two readers, every additional axis and examples through ten names. [Viewer checks](test.cjs) use Chrome and Playwright. [Browser log](browser.log)
