# Beal / T03 — next native-rate continuation
Source S08; original two-second capture bounds and 911 original 30fps frame receipts in native-rate-S08/. Raw pixels, exact PTS, SHA and uncorrected OCR preserved. Historical proof status only.

## G00320 — 244–246s
“Now apply a linear projection to the requested output whose kernel is precisely” $\operatorname{span}\{v\}$. In binary field this span contains only $0,v$. Chosen column type vanishes; all other previously nonzero columns survive. The projected output gives a computational obligation $F(X)$ valid throughout elimination. Another output combination pairing positively with $v$, for each fixed $X$, is XOR of selected $Z$-block decisions, possibly complemented. Its denominator exponent is entire sum of individual costs.

$$MC(AY)\ge MC(F)+\sum_{i:A_{\cdot i}=v}(m_i-1).$$

Repeat on remaining projected matrix; matching construction computes each used selector once then requested XOR combinations.

### A broader generalization
Independent odd-weight Boolean decisions on disjoint input blocks, $m_i$ variables, odd truth-table weight $w_i$, signed mean
$$\frac{2^{m_i-1}-w_i}{2^{m_i-1}}.$$
For $m_i\ge2$, numerator odd. Same argument gives
$$MC(AY)\ge\sum_{i:A_{\cdot i}\ne0}(m_i-1).$$
Attained whenever each individual decision has multiplicative complexity $m_i-1$. Proof extends to bounds from nonzero Fourier coefficients by adding free affine parity terms before signed-average argument.

### VI. The Fano plane now has an exact computational classification
Seven expressions $a,b,a+b,c,a+c,b+c,a+b+c$, $2^7=128$ subsets. Rank $r$, used original selector decisions $\ell$.
$$\text{Paid changes}=\ell(m-1),\quad\text{Forced nonzero parities}=2^r-1,\quad\text{Maximum missing entropy}=3-r.$$
Last uses adversarial weighting convention of other session.

| Rank r | Used decisions ℓ | Number of subsets | Missing entrop… [heading clipped] |
|---:|---:|---:|---:|
|0|0|1|3 bits|
|1|1|3|2 bits|
|1|2|3|2 bits|
|1|3|1|2 bits|
|2|2|12|1 bit|
|2|3|16|1 bit|
|3|3|92|0 bits|
|||128||

“Every one of these subsets was independently enumerated against all eight original answer words.”

“This is a complete finite classification of the relationship between the underlying seven-point geometry, force, maximum conditional entropy and the computational cost of explicitly producing these expressions.”

Section VII, An especially interesting asymmetry, starts beneath UI overlay. Next continuation not invented. Exact table heading right edge remains open, not closed.

## G00331 — 258–260s, Why Seven Appears / strict-f18
“The appearance of seven does not follow from its primality in this proof. It follows from the number of nonzero vectors in three binary dimensions together with the parity constraints.”

### XI. Verification completed
“I created the isolated study `strict-f18`. The frozen inputs and previous studies remain unchanged.”

| Check | Result |
|---|---|
| Seven-pair execution length | 21 |
| Direct contacts in the seven-pair execution | 0 |
| Original inputs directly checked in the seven-pair construction | 16,384 |
| Native .obl source lines | 217 |
| Native recovery assertions | 7 passed |
| General formula dimensions checked | 1–16 |
| Parameter combinations checked | 3,416 |
| Basis input evaluations | 83,232 |
| Additional exhaustive profile evaluations through six pairs | 453,896 |
| Historical native output comparisons | 23 matched |
| Individual entropy checks | 7 |
| Pairwise entropy checks | 21 |
| Triple entropy checks | 35 |

Lean formalization:

| Declaration | Verified content |
|---|---|
| Seven.fano | The parity conditions force all seven multiplicities to equal one in the odd case of size at most seven |
| Seven.quiet | The recovery and equal-cardinality premises force realization of the completely silent comparison pattern |
| Circuit.step0 through Circuit.step20 | The twenty-one explicit binary row transformations |
| Circuit.endpoint | Their composition gives the exact required endpoint matrix |

“The two general lemmas use only `propext`, `Classical.choice` and `Quot.sound`. The explicit endpoint theorem reports only `propext`.”

“The full general optimality proof has not yet been formalized end to end in Lean. The general reduction from the operational premises to the matrix condition is a written proof.”

Deliverable labels: Why Seven Appears — mobile mathematical report; Seven-pair .obl construction; Native Core execution receipt; Lean proof and turn-by-turn certificates; Lean verification receipt; General optimal construction; Seven-pair construction verification; Independent entropy enumeration; General verification results.

### XII. My assessment
“This is the first point in this particular sequence of investigations where I would elevate the appearance of seven from a numerical observation to a proved structural necessity in an explicitly specified Obelisk problem.”

Visible chain (screen's plaintext code block):
```
F8 comparison
   |
F18 turn
   |
Acquisition and restoration
   |
Strict access
   |
Equality in the lower bound
   |
Completely silent histories
   |
CᵀC = 0
   |
Binary self-orthogonality
   |
Odd-cardinality obstruction
   |
SEVEN
   |
Fano plane
```
Bottom overlay: further continuation outside visible edge remains unestablished.

## G00333 — 260–262s
[Prior-art table visible rows, heading outside viewport]
| Subject | Disposition |
|---|---|
| Binary [7,3,4] simplex code | Classical |
| Self-orthogonality of that code | Classical |
| Pairwise independence with three joint bits | Classical consequence |
| Minimum seven-point obstruction for distinct nonzero self-orthogonal columns | Established antecedent |
| Derivation of self-orthogonality from optimal F18 execution requirements | Candidate novel reduction |
| Exact 21-turn strict-access realization | Candidate novel construction |
| Complete optimal length formula including the exceptional regimes | Candidate novel theorem |
| Conditional force and entropy interpretation of the execution obstruction | Candidate synthesis |

“The priority question for the execution problem remains open.”

### X. The larger connection to arithmetic and geometry
| Arithmetic expression | Mechanism |
|---|---|
| $2^m$ | Number of independent binary answer words |
| $2^m-1$ | Number of nonzero binary comparison masks |
| $2^m+1$ | Denominator of the earlier equilibrium recoverability probability |
| $2^{m+1}$ | Expected spontaneous restoration count under uniform selection |
| $2^3-1=7$ | Number of nonzero three-dimensional binary vectors |
| $7\cdot3=21$ | Fano incidences and the achieved seven-pair turn count |
| $2a+7b$ | Dimensions constructible by the optimal two- and seven-pair blocks |
| 1,3,5 | Exact exceptional positive dimensions |
| $2^4-1=15$ | Number of nonzero four-dimensional binary vectors |
| $2^5-1=31$ | Number of nonzero five-dimensional binary vectors |

First eight rows explicit roles in preceding derivations; last two immediate larger projective geometries. Seven first odd cardinality compatible with demonstrated self-orthogonality obstruction and execution exists. “The appearance of seven does not follow from its primality in this proof.” Recovered section XI continues in G00331.

## G00342 — 270–272s
“No Euclidean inner product was assumed. The binary comparison arose from the original `other` and `change` expressions.”

### IV. The seven-point obstruction
Every row of $C$ nonzero. $C^TC=0$, so column space lies in its perpendicular and $\operatorname{rank}(C)\le\lfloor\ell/2\rfloor$. For odd $\ell\le7$, rank at most three. Choose column basis and zero-pad to three coordinates; every row remains nonzero. Seven patterns, in displayed order: 001,010,011,100,101,110,111.

Write multiplicities $a,b,c,d,e,f,g$. Six exact congruences rendered as literal LaTeX:

$$\begin{aligned}
c+g&\equiv0,\\
e+g&\equiv0,\\
f+g&\equiv0,\\
a+c+e+g&\equiv0,\\
b+c+f+g&\equiv0,\\
d+e+f+g&\equiv0
\end{aligned}\pmod2.$$

All have same parity, total odd, all seven odd. Hence $\ell\ge7$; at equality $a=b=c=d=e=f=g=1$. “There is no alternative arrangement up to the relevant linear equivalence.” Optimal counting bound excluded at deficits one, three and five. “At seven, the geometry is forced.”

### V. The Fano plane emerges
Seven nonzero vectors give $PG(2,2)$; lines are triples summing zero. Existing .obl operation $other(a,b)=c$. Point map 1=001,2=010,3=011,4=100,5=101,6=110,7=111.

| Line | Constituent points | Forced relationship |
|---|---|---|
|1|1,2,3|1+2=3|
|2|1,4,5|1+4=5|
|3|1,6,7|1+6=7|
|4|2,4,6|2+4=6|
|5|2,5,7|2+5=7|
|6|3,4,7|3+4=7|
|[remaining row beyond interval; recover from adjacent frame]|||

The visible proof is continuous across the mosaic. The seventh row is not transcribed from this interval.

## G00346 — 276–278s (partial)
Top generalized formula prior cases cut off: visible $N(m,t,j)=L+1$ for $t=m,m-j\in\{1,3,5\}$, $L$ otherwise, with preceding part not visible. Do not infer earlier exception or definition of $L$ from this frame alone. Written proof claims no unmatched bounds in specified formulation.

### II. The unexpected sequence
For all original hidden answers retained and direct access completely prohibited, $t=m,j=0$. Original profile including hidden half must return; observer contains all desired hidden answers.

$$N(m,m,0)=\begin{cases}3m+1&m\in\{1,3,5\},\\3m&\text{otherwise}.\end{cases}$$

| Number of pairs | Counting lower bound | Exact optimum | Add… [clipped] |
|---:|---:|---:|---:|
|1|3|4|1|
|2|6|6|0|
|3|9|10|1|
|4|12|12|0|
|5|15|16|1|
|6|18|18|0|
|7|21|21|0|
|8|24|24|0|
|9|27|27|0|
|10|30|30|0|
|11|33|33|0|
|12|36|36|0|
|13|39|39|0|
|17|51|51|0|
|19|57|57|0|

“Seven is the first odd dimension at which the elementary counting bound becomes attainable. Every larger dimension attains it. The explanation is structural.”

$$m=2a+7b,\qquad a,b\in\mathbb N_0.$$

Representable dimensions 0,2,4,6,7,8,9,10,11,…; missing positive integers 1,3,5. Semigroup generated by two and seven, Frobenius $2\cdot7-2-7=5$, conductor six. “The arithmetic classification follows from the execution constructions and the obstruction that rules out the three exceptional dimensions.” Section III starts with combined original/observer profile $(O,W,M,N)$.

## G00364/G00366 — 300–304s (partial)
Two mutually silent collections of $m$ positive pairs; original visible/hidden $O,W$; observer visible/hidden $M,N$. Initially $(O,W,M,N)=(Y,U,0,0)$. Actor generated profile $v=(a,c,d,e)$, F8 extended comparison
$$L=a\cdot W+c\cdot O+d\cdot N+e\cdot M.$$
F18 enacted transformation (literal LaTeX displayed as boxed):
$$(O,W,M,N)\longmapsto(O,W,M,N)+L(a,c,d,e).$$

“Every product comes from change. Every binary addition comes from other. All enacted operations are counted.” Fixed list of actors; no separate controller performing uncounted changes, retaining external transcripts, or choosing actors by external computation during execution. Intermediate visible comparisons of both profiles must determine entire original input; original profile restored exactly at end; observer may be required to return blank or retain specified answers.

### II. Exact result — Complete restoration of both profiles
Observer acquires everything and returns blank, original profile restored:
$$N_{\rm joint}(m)=2m.$$
Additional condition: every interaction involving observer accesses original exclusively through its visible comparisons:
$$N_{\rm visible}(m)=4m.$$
Both sharp. Table displayed Original pairs 1,2,3,4,7,8,16,64,256; unrestricted joint actors 2,4,6,8,14,16,32,128,512; interaction through vi… comparisons 4,8,12,16,28,32,64,256,1024. Third heading cropped; body describes visible comparisons explicitly. “The ratio is exactly two at every positive dimension.” Original comparison permits both formulations; restriction on admitted actors distinguishes them.

### III. The more general law
First formulation: $j$ maximum turns permitted nonzero visible directions in both profiles; $t$ prescribed original hidden answers observer retains at end.

$$N(m,t,j)=\max\{2m,4m-t-j\},\qquad m\ge1,\ 0\le t\le m,\ j\in\mathbb N_0.$$

Necessity and attaining construction historically reported established. Eight original pairs:

| Retained answers t | j=0 | j=2 | j=4 | j=6 | j=8 | j=12 |
|---:|---:|---:|---:|---:|---:|---:|
|0|32|30|28|26|24|20|
|1|31|29|27|25|23|19|
|2|30|28|26|24|22|18|
|3|29|27|25|23|21|17|
|4|28|26|24|22|20|16|
|5|27|25|23|21|19|16|
|6|26|24|22|20|18|16|
|7|25|23|21|19|17|16|
|8|24|22|20|18|16|16|

Saturation $t+j=2m$. Below boundary additional retained answer or permitted shared turn saves one enacted operation; above, minimum $2m$. In normalized coordinates $\tau=t/m,\gamma=j/m$:
$$\frac Nm=\max\{2,4-\tau-\gamma\}.$$

“The relationship follows from the force and restoration requirements. We did not prescribe the shape of this boundary.” Section IV starts at bottom, title “Why the factor of two is necessary”; A heading partly obscured.

## G00380 — 322–324s (partial)
Strict entropy inequality:
$$H(M_{\rm final}\mid Y)>s\qquad(s\ge1).$$
Actual Shannon entropy, applies to arbitrarily distributed final records in named model. Examples s=1,2,3,7,11,13,17,19 require greater than s bits; primes illustrative, every positive integer saving covered.

For fixed final record, reverse observations distinguish at most $2^b$ original hidden inputs; maximum probability $2^{b-m}$, hence $H(M_{\rm final}\mid Y)\ge m-b$. If acquisition took more than $m$ turns, strict result follows; if exactly $m$, equality requires each occupied record have maximum probability. At most one record can use completely silent reverse pattern, others fall below maximum, so strict. “It does not yet establish the exact minimum Shannon entropy for every possible saving. The exact fixed-width optimum is established.” Attaining construction requires exactly $m$ observer bits, split t retained and $m-t$ cleared. Final line partly overlaid.

## G00392 — 338–340s (partial)
$$B(D,z)=B(x+z,z)=B(x,z)+B(z,z)=1,$$
$$T_D(z)=z+B(D,z)D=z+D=x.$$
If no change occurred, already restored, accumulated difference zero. $m$ acquisition turns + 1 restoring turn; both halves return exactly.

### VII. Why even unrestricted feedback cannot do better
Fixed initial visible $Y$, $2^m$ possible hidden words; next actor determined by prior history, one F18 turn at most two distinct visible outcomes given it. Final visible reading must equal original; last observation cannot distinguish equal preceding histories. $2^{n-1}\ge2^m$, hence $n\ge m+1$; construction attains against every deterministic visible-history-based actor selection procedure.

### VIII. Entropy interpretation of feedback
Uniform input; increments $1,1,1,\ldots,1,0$,
$$H(\text{history}\mid Y)=m,\qquad H(\text{final visible answer}\mid Y)=0.$$
Underlying profile exactly restored. Table: initial (0,m), first independent test (1,m−1), second (2,m−2), after i (i,m−i), after m (m,0), final restoration (m,0). Third heading “Remaining u…” horizontally clipped. “There is a very important physical qualification. The observer still possesses the record.”

## G00403 — 354–356s
[Prior displayed chain ends Exact conditional entropy ⇒ Orthogonality and quarter turns ⇒ Rapid loss and exponentially delayed return.]

“The outstanding foundational question is whether the additional selection and retention rules can themselves be forced, or substantially constrained, by existing Obelisk requirements.”

“That is where the difference lies between a mathematical model demonstrating how thermodynamic behavior can emerge and a foundational derivation explaining why it must emerge.”

$$\text{Mean requests until loss}=2,\quad
\text{Mean requests until spontaneous restoration}=2^{m+1},\quad
\text{Ratio}=2^m.$$

“Every enacted turn remains exactly reversible.”

7:50 AM close. Worked for 6m 7s, new answer: “The entropy connection has produced a sharp separation between two ways of acquiring information and reversing change. This result requires no random actor selection, probability distribution, physical clock, spatial geometry or Hilbert space.”

Two optimal request counts written proofs; attaining procedures executed corresponding .obl expressions through Obelisk Core, four supporting results Lean checked. *Learning and Return* seven-page mathematical report and preceding entropy/recovery report are visible links.

### I. The new theorem
$m$ supplied pairs anchors with positive comparison within pair and silence across pairs. Unknown profile m visible answers and m hidden partner answers. Allowed observe visible, enact F18, observe resulting visible, continue until entire original recoverable, restore entire original profile. Choice of actor may or may not depend on preceding observations:

$$\text{Actors fixed in advance}=2m,\qquad
\text{Actors selected using feedback}=m+1.$$

Both exact, necessary even relaxing restoration to only visible answers, attainable restoring entire original including hidden half.

## G00340 — seven-point incidence vs enacted 21-turn realization
Reverse scroll witness, S08 frames 8040–8100. The visible text explicitly states: “The optimal seven-pair execution also takes exactly 21 turns. At present the equality of those two counts follows numerically from their respective derivations. I have not established a canonical correspondence assigning one enacted turn to each incidence.” All seven lines (addition means XOR): 1+2=3; 1+4=5; 1+6=7; 2+4=6; 2+5=7; 3+4=7; 3+5=6. Points 1–7 are 001,010,011,100,101,110,111. Each point lies on three lines; each line contains three points; pairs of points/lines determine unique line/point. The 21-turn construction uses seven-bit actors (a,c,d), decimal display, hidden observer direction e=0. Exact visible rows:

| Turn | a | c | d |
|---:|---:|---:|---:|
|1|1|15|0|
|2|0|15|1|
|3|1|0|0|
|4|16|48|0|
|5|0|48|16|
|6|16|0|0|
|7|2|0|0|
|8|32|0|0|
|9|0|63|2|
|10|2|63|0|
|11|64|64|0|
|12|0|64|102|
|13|4|63|0|
|14|0|79|4|
|15|4|112|0|
|16|0|112|42|
|17|8|112|0|
|18|0|127|8|
|19|8|15|0|
|20|32|48|0|
|21|64|[arrow occludes leading character; visible 4]|0|

Following line occluded by offline banner; no native proof source reconstructed from this table. 

## G00354–G00355 — observer asymmetry and integrated mathematical canvas
The historical claim: “The $m+1$ advantage depends on the formulation of the observer.” Under the same fixed linear F18 transformation system the external feedback advantage disappears; excluding direct access doubles cost again. Exact visible table, normalized math typesetting only:

| Foundational relationship | Exact consequence |
|---|---|
| Self-silence | Every F18 turn is involutive |
| Reciprocal comparison | The generated comparison form is alternating |
| A retained record | Determines the admissible remaining answers |
| Force | Recovery is constancy on attained record fibres |
| Uniformly weighted linear answers | Conditional entropy equals missing rank |
| Complete conditional balance | Orthogonality to visible functions |
| Signed multiplication and conditional projection | Anticommutation and a quarter turn on the specified invariant space |
| Independent uniform actor selection | Exponential uninterrupted survival $2^{-n}$ |
| Spontaneous restoration | Expected waiting count $2^{m+1}$ for a lost comparison |
| Fixed-actor acquisition | Exact $n\ge 2r-d$ region |
| External feedback | Complete acquisition and profile return in $m+1$ turns |
| Blank reversible observer | Complete reset in $2m$ turns |
| Partial record retention with that observer | $2m-\max(0,t-1)$ |
| Joint F18 observer | $\max(2m,4m-t-j)$ under the shared-visible-direction budget |
| Interaction restricted to visible comparisons | Complete reset in $4m$ turns |
| Critical direct-contact budget | Additional rank obstruction at $j=2m-t-1$ |

The dependency diagram begins Otherness → F8 comparison → [overlay] → Reversible transformations. G00355 retains unresolved continuation.

## G00395 — exact fixed-actor acquisition boundary
$0\le d\le r\le m$, $n\ge2r-d$. Every integer combination satisfying this is attainable by neutral turns. Uniform input: $n\ge2H(\mathcal R\mid Y)-H(O_n\mid Y)$. Independent new directions add one acquired dimension and one visible dependence rank; dependent turns reduce rank by at most one. Thus $n\ge r+(r-d)$; attain with $r$ coordinate directions, repeating $r-d$. Eight hidden bits case: $r=8$, $d=8,7,\ldots,0$, minimum turns 8 through 16. Complete acquisition and return $n_{\min}=2m$. Next section “VI. Feedback breaks the fixed-sequence bound,” tests successive coordinate directions, hidden component zero until first change, then remembers first changed coordinate $h$. The continuation lies beyond witness.
