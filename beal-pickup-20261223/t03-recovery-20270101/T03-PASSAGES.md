# T03 (Beal) passages, 6:44 to 7:43 AM and 9:55 to 10:47 AM, copied verbatim

Copied on 1 January 2027 by lane `claude/charming-lamport-jwhw0a` from the Codex recovery archives, for the F18 work in
NEW-RESULTS section 47. Nothing below is edited. The text is the recovery's own reading of the recorded session (a reading
of the visible screens, as its own headers say), not the session's hidden context. Archive paths: `01-previous/...` is
inside `20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip` (rebuild from `.parts`),
`10-sprint30f/...` in the same zip, `11-sprint30g/...` in `20261222-codex-recovery-additions/new-in-1.69GB-version.zip`.

| file | sha256 | lines copied |
|---|---|---|
| `01-previous/Beal-arc.md` | `da171fc326ab590339ae0a57132462df9b7bb3f0b87d213856205dedc9248fc9` | 246 to 292 |
| `11-sprint30g/Beal-F18-stopping-and-growth.md` | `496df30a296fafcb71a659203d39cd67cac5db03529508a5d3073f3b291a15ee` | 1 to 201 |
| `10-sprint30f/Beal-late-F18-chronology.md` | `5223b259ffaf4073b660c9cf084f66034180b74a144c247beda85c5dd45625c8` | 1 to 260 |
| `01-previous/Beal-arc.md` | `da171fc326ab590339ae0a57132462df9b7bb3f0b87d213856205dedc9248fc9` | 617 to 719 |
| `01-previous/Beal-arc.md` | `da171fc326ab590339ae0a57132462df9b7bb3f0b87d213856205dedc9248fc9` | 738 to 750 |

---

## B05: static counting becomes the enacted random F18 process

Source: `01-previous/Beal-arc.md`, lines 246 to 292.

````markdown
## B05 · Static counting becomes an enacted random F18 process

**Witnesses:** S08-F0221 (440 s), F0220 (438 s), F0219 (436 s), F0218 (434 s), F0217 (432 s), F0216 (430 s), F0215 (428 s), F0214 (426 s), F0213 (424 s), F0212 (422 s), F0211 (420 s), F0210–F0206 (418–410 s), F0197 (392 s), F0196 (390 s). Report captions include *When to Stop Turning*, *Matching Both Signs*, *A Quadratic Exponent*.

F0221 directly addresses the missing bridge from static weighting to dynamics: at each request choose an available generated profile \(v\) uniformly and independently, including neutrality, and enact F18:
\[
T_v(x)=x+B(v,x)v,\quad W_{t+1}=T_v(W_t),\quad J_t=\dim(W_t\cap R).
\]
The report identifies the observable \(J_t\) with additional fixed dimension of the extremal completion family. The random selection law is an explicit F12 choice; \(t\) counts enacted requests, not physical seconds.

F0220:
\[
F_m(z)=\prod_{r=1}^m\frac{2^r+z}{2^r+1}
\]
is the unique stationary distribution's generating polynomial for this process, and is precisely the earlier extremal counting polynomial. The screen directly compares static counting of compatible reversible completions with dynamically selecting and enacting one F18 turn. Their agreement is exact **for the specified observable and formulation**. F0219 displays
\[
Z_t=(-2)^{J_t},\qquad
\mathbb E[Z_t]=(-2)^m\left(-\tfrac12+\tfrac3{2^{m+1}}\right)^t.
\]
The normalized positive and alternating limiting contributions at successive requests are \(1,1/2,1/4,1/8,1/16,1/32\) and \(1,-1/2,1/4,-1/8,1/16,-1/32\). This is how the half/quarter factors arise in the report, not an identification with physical rotation.

**Fixed stopping counts (F0218):** exact finite checks through \(m=8\) optimum \(2m-1\); \(9\le m\le64\) optimum \(2m\); written asymptotic proof gives eventual uniqueness, universal crossover exactly nine remains unproved beyond the checked range.

**Selection length rather than more turns (F0216/F0215/F0214/F0213):** a later report explicitly says selected trace lengths cancel the two leading consequences of the same dynamics. For fixed cancellation order \(k\), admissible lengths in
\[
2m-(4k-1)\le t\le2m
\]
have optimal error \(\Theta_k(2^{-(k+1)m})\) with \(2k+1\) possible trace lengths; no independent mixture in the stated interval improves the exponential order. The visible offset set is
\[
\mathcal R_k=\{0,1,2\}\cup\bigcup_{j=1}^{k-1}\{4j+2,4j+3\}.
\]
F0213's matching lower bound uses the positivity requirement: if \(b=2^r\), \(r\le4k-1\), all nonnegative probability distributions satisfy \(\mathbb E[b^{k+1}]/\mathbb E[b^k]\le16^k/2\); cancellation one order farther would require \(M_{k+1}/M_k=16^k(1+2^{-k})\). The obstruction is that formal signed combinations may not be genuine probability selections. F0212 says no failed normalization or positive/negative-moment checks, independent transition propagation passed; general positivity and matching lower bound written, end-to-end Lean outstanding.

**Growing order (F0211):** supervisor then extends beyond fixed \(k\). With an independently selected mixture of at most \(m+1\) lengths, each at most \(2m\) enacted requests, the claimed error
\[
d_{\rm TV}(P_m,\pi)\le2^{-m^2/4+O(m)}
\]
contrasted with the support-tail obstruction for *every* distribution supported on \(0,\ldots,m\),
\[
d_{\rm TV}(P_m,\pi)\ge2^{-m^2/2-O(m)}.
\]
The factor-of-two exponent gap remained. F0209 shows sufficient interpolation order \(k=\lfloor(m-\log_2m-13)/2\rfloor\); F0210 shows finite certificates through \(m=72\); F0208 distinguishes precision to represent the distribution from average random bits to sample (for \(m=72\) visible row 2,656 bits and 2.5722742 in respective columns, headings clipped). Do not mix representation cost with number of enacted turns.

**Later stronger numerical closure (F0196, F0197):** for the exact optimum, positive selection weights certified for \(m=5\) and every \(7\le m\le40\) (35 certificates). Tested selections for 2,3,4,6 did not yield positive weights; that is not an impossibility proof. For those 35 sizes the discrepancy is exactly the tail mass beyond \(m\); conditional distribution on attainable answers matches. F0197 confirms transition probabilities for a supplied current \(J=j\): decrease \(1-2^{-j}\), retain \((2^{-j}+2^{-m})/2\), increase \((2^{-j}-2^{-m})/2\). The subsequent conjecture is partly masked. Do not promote these finite certificates to a full all-size theorem.

**Why load-bearing:** B04 stationary polynomial + exact corrections → B05 dynamic realization **under an explicit selection law** → positive trace-length mixtures can cancel spectral contributions → quadratic approximation while maximum enacted requests remain \(2m\). This is a direct relationship between comparison, reversibility, selection, accuracy and resources. It is distinct from physical equilibrating dynamics.

````

---

## T03 chain 6:44 AM to 7:35 AM (stopping count, three lengths, fixed order, growing order; antecedents from 6:44)

Source: `11-sprint30g/Beal-F18-stopping-and-growth.md`, lines 1 to 201.

````markdown
# Beal T03: earlier stopping and growing-order chain

Companion to the v6 checkpoint's Beal-late-F18-chronology.md. Visible native text from S08, reverse scroll G00465 (438s) through G00449 (414s). Typeset formulas preserve visible mathematics; prose excerpts and tables distinguish evidence from interpretation. Original report binaries and obscured rows remain unproven. Per-gap source frame hashes and mosaic hashes are in the accompanying ledger and MOSAIC-RECEIPTS.csv.

## First stage: exact dynamics and three-length cancellation (7:26 AM footer)

**G00465.** At each request, select an available generated profile $v$ uniformly and independently, including neutrality, and enact F18.

$$T_v(x)=x+B(v,x)v,\qquad W_{t+1}=T_v(W_t).$$

Every enacted transformation is reversible. The observable is $J_t=\dim(W_t\cap R)$, the count of independent profiles shared by the transformed and original mutually silent spaces. Random selection is an explicit F12 choice; $t$ counts enacted requests.

| Change | Probability |
|---|---|
| $j\to j-1$ | $1-2^{-j}$ |
| $j\to j$ | $(2^{-j}+2^{-m})/2$ |
| $j\to j+1$ | $(2^{-j}-2^{-m})/2$ |

For $m=8$, displayed table:

| Current j | Decrease | Remain | Increase |
|---:|---:|---:|---:|
|8|99.609%|0.391%|0%|
|7|99.219%|0.586%|0.195%|
|6|98.438%|0.977%|0.586%|
|5|96.875%|1.758%|1.367%|
|4|93.750%|3.320%|2.930%|
|3|87.500%|6.445%|6.055%|
|2|75.000%|12.695%|12.305%|
|1|50.000%|25.195%|24.805%|
|0|0%|50.195%|49.805%|

**G00464.** The unique stationary generating polynomial appears as

$$F_m(z)=\prod_{r=1}^m\frac{2^r+z}{2^r+1}.$$

The same polynomial was reported from static extremal counting. For large $m$, both approach

$$\pi_j=\frac C{\prod_{r=1}^j(2^r-1)},\qquad C=0.4194224417951076\ldots.$$

The spectrum:

$$\lambda_i=2^{-i}-\frac{2^i-1}{2^{m+1}},\quad i=0,\ldots,m.$$

For $Y_t=2^{J_t}$, the update and expectation are:

$$\mathbb E[Y_{t+1}\mid J_t]=\frac{1-2^{-m}}2Y_t+1,$$

$$\mathbb E[Y_t]=\frac2{1+2^{-m}}+\left(2^m-\frac2{1+2^{-m}}\right)\left(\frac{1-2^{-m}}2\right)^t.$$

For $Z_t=(-2)^{J_t}$,

$$\mathbb E[Z_t]=(-2)^m\left(-\frac12+\frac3{2^{m+1}}\right)^t.$$

As $m$ grows, normalized positive and alternating contributions shown for t=0..5 respectively: (1,1), (1/2,−1/2), (1/4,1/4), (1/8,−1/8), (1/16,1/16), (1/32,−1/32). Following sentence clipped by offline UI in G00464.

**G00461:** exact numerical cases through $m=8$ favor $2m-1$, from $m=9$ through 64 favor $2m$. The text explicitly says the written proof yields eventual uniqueness, not the universal crossover at 9.

> Once we know the positive and negative contributions, we can choose an execution length that cancels both leading errors.

Select request count independently before execution:

| Request count | Selection probability |
|---|---:|
|$2m-2$|1/6|
|$2m-1$|1/2|
|$2m$|1/3|

$$d_{\mathrm{TV}}=O(m4^{-m}).$$

A dimension-dependent adjustment, derived explicitly on page 9 of the report, improves this to $O(4^{-m})$ with at most $2m$ requests. At this chronological point optimality among all randomized execution lengths remained open. The numerical comparison rightmost adjusted results for m16,32,64 are horizontally clipped, not filled. Visible row m10: equilibrium 4.10×10⁻⁴; best fixed 2.73×10⁻⁴; adjusted three length 8.72×10⁻⁷.

**G00459:** verification table: 56 native .obl force judgments passed; 153 maximal silent spaces independently enumerated; 8,892 transitions checked; 0 discrepancies; exact fixed-length rational optimization m1–64; adjusted randomized comparisons m10–64, improved all tested sizes. General transition law, spectral decomposition, asymptotically optimal fixed stopping, and improved randomized convergence written proofs; full Lean formalization outstanding. Physical time, thermodynamic heat/temperature, and spacetime geometry are unestablished in the table. Literature named Fulman and Stanton, Jimmy He, and symplectic dual polar graphs; novelty unresolved.

**G00458:** strongest visible result is three adjacent trace lengths improving $2^{-m}$ to $4^{-m}$, max requests unchanged. UI footer 7:26 AM. Next work 3m57s.

## Second stage: arbitrary fixed order, matching both signs (7:30 AM footer)

> The three-length cancellation result generalizes to arbitrary fixed orders of exponential accuracy. I also obtained a matching lower bound for the allowed range of execution lengths.

With independent selection of trace length, for fixed positive integer $k$ permit

$$2m-(4k-1)\le t\le2m.$$

$$\min_{\text{permitted length mixtures}}d_{\mathrm{TV}}(P,\pi)=\Theta_k(2^{-(k+1)m}).$$

The construction requires $2k+1$ possible lengths; no independent mixture in interval can improve the exponential order. Visible table k1..5: (3,4⁻ᵐ), (5,8⁻ᵐ), (7,16⁻ᵐ), (9,32⁻ᵐ), (11,64⁻ᵐ); each max requests 2m. Row k6 cut by offline UI, do not infer actual displayed text even where algebra predicts it. Report link labelled Matching Both Signs (10 pages).

**G00455** lower bound: $r\le4k-1$, $b=2^r\le16^k/2$, hence any nonnegative distribution satisfies

$$\frac{\mathbb E[b^{k+1}]}{\mathbb E[b^k]}\le\frac{16^k}{2}.$$

Yet matching next cancellation order requires $M_{k+1}/M_k=16^k(1+2^{-k})$, incompatible because $16^k(1+2^{-k})>16^k/2$.

Three distinct resources: F18 enacted turns (max actual trace length); F12 selection (choice/rule and probability); F15 preservation (distributional distinctions recoverable). Written proof does not license treating arbitrarily precise selection as free. A fuller cost account includes construction, representation precision, randomness, enactment, and outcome recovery.

Verification: dimensions 24,36,48; cancellation orders 1–5; 15 exact rational systems; zero negative probabilities, failed normalization, positive moment or negative moment checks; independent transition propagation passed; general positivity and matching lower bound written; end-to-end Lean outstanding. Literature named Fulman and Stanton, Diaconis, Ram and Simper; novelty unresolved.

**G00454** next boundary at 7:30 AM: fixed-k theorem does not license setting $k=\lfloor\alpha m\rfloor$. If uniform positive construction and precision could be controlled for fixed $\alpha>0$, possible $2^{-\Theta(m^2)}$ error with at most $2m$ turns. The text explicitly identifies this as OPEN at 7:30 AM. Next work 5m10s; follow-up answer reports growing-order result.

## Third stage: growing order, quarter coefficient (7:35 AM footer)

**G00451 and G00450.** For independently mixed at most $m+1$ trace lengths each at most 2m, upper $2^{-m^2/4+O(m)}$, support obstruction lower $2^{-m^2/2-O(m)}$; optimal negative log Θ(m²), leading coefficient bracket [1/4,1/2] at this stage.

Finite selection distributions rounded to binary rationals and propagated using integer arithmetic; second verification via different propagation and independent limiting constant enclosure. Visible table:

| m | Matched orders | Possible lengths | Max turns | Certified interval |
|---:|---:|---:|---:|---|
|16|3|7|32|right clipped|
|18|4|9|36|right clipped|
|24|7|15|48|right clipped|
|30|10|21|60|right clipped|
|36|13|27|72|right clipped|
|48|19|39|96|right clipped|
|60|25|51|120|right clipped|
|72|30|61|144|$2^{-1333}<d_{TV}<2^{-1332}$ separately displayed below|

> That is roughly $10^{-401}$.
>
> The number describes a distance between theoretical probability distributions. It does not imply that a finite physical experiment can measure frequencies to 401 decimal places.

The missing uniform bounds on positivity, conditioning and unmatched spectral terms were treated separately.

Uniform positivity offsets $r=2m-t$ from $0,1,2,6,7,10,11,14,15,\ldots$, last ≤4k−1; moments

$$M_i=2^{3\binom i2}\prod_{j=0}^{i-1}(2^j+1),\qquad\frac{M_{i+1}}{M_i}=16^i(1+2^{-i}).$$

Sufficient condition $m4^k2^{-m}\le1/8192$; take

$$k=\left\lfloor\frac{m-\log_2m-13}{2}\right\rfloor,\quad k/m\to 1/2.$$

**G00449:** interpolate at $J=0,2,4,6,\ldots,2d$, nodes $1,4,16,64,256,\ldots$ since observable $Y=2^J$. Bound

$$|\phi_\ell(s)|\le2^{\ell s-\ell^2+O(m)}.$$

Unmatched $\ell>k$ exponent

$$-\ell m-\ell^2+4k(\ell-k)+2k^2+O(m).$$

For $2k\le m$, decreases with $\ell$ beyond threshold, max ≤$-km+k^2+O(m)$, hence $-km+k^2=-m^2/4+O((\log m)^2)$.

Selection cost: $\mathbb E[2^r]\le3$, $\mathbb E[r]\le\log_2 3$, $H(r)\le1+\log_2 3\approx2.585$ bits, direct interval sampler mean ≤$5+\log_2 3$ fair bits (independent of m). G00449 provides the previously missing table headers for G00447.

| m | Probability precision per entry | Expected fair bits choosing length |
|---:|---:|---:|
|16|192 bits|2.5722733|
|24|352 bits|2.5722742|
|36|712 bits|2.5722742|
|48|1,216 bits|2.5722742|
|60|1,864 bits|2.5722742|
|72|2,656 bits|2.5722742|

At 7:35 AM the coefficient remained open; at 7:43 AM a subsequent written proof asserted 1/2 (separate v6 chronology), and exact finite positivity for m5,7–40 still did not prove general exact conditioning. No re-verification of the mathematics is claimed here.

## Antecedent chain recovered from 6:44 AM through 7:21 AM

Source S08 G00535→G00467 (reverse scroll). Captured result chronology, additional visual evidence beyond v6. Exact original linked report binaries remain distinct and are not claimed recovered by these images.

### Prior to 6:44 AM: first distinction, cost and causal interpretation

G00535: nonempty constant-fibre Force Logic $F_r=\{x:R(x)=r\}$, $R=r\Vdash q=y\iff F_r\ne\varnothing\land\forall x\in F_r,q(x)=y$. Four compatible-answer sets map to Infeasible/Forced false/Forced true/Undetermined; Unknown is separate checker/resource outcome. F5 four distinctions and F16 four compatible-answer sets are different constructions; equality requires derivation.

For chain $p,a_1,\ldots,a_L,q$ with positive consecutive pairs and silent nonconsecutive pairs, prepare p, permit intervening turns, single unknown fixed decision whether requested q turn is enacted, observe comparison with p only. Under these F12 choices, claimed exact minimum $2L+1$, attaining trace $a_1,\ldots,a_L,q,a_L,\ldots,a_1$. Native example with two intermediates: request a,z,q,z,a; refusal and admission readings equal 1 for four requests, fifth 0 versus 1 forced. Six native judgments passed.

G00534: first distinction cost does not determine cost preserving all distinctions. Two comparison tables differ by one reciprocal comparison and require costs $Lm+o(Lm)$ versus $Lm/\log_2\phi+o(Lm)$ with $\phi=(1+\sqrt5)/2$, latter 44.04% more. Third actor necessary, separation vanishes without. Fibonacci growth from no consecutive returns, prior mathematical antecedents Shannon unequal symbol durations and Cuypers line graphs. Physical-status table horizontally clipped. G00529: positively related actors have individual order two and product order three, counterexample to compulsory order four. Candidate operational distance $\inf\{C(t):\mathrm{view}_x(t)\ne\mathrm{view}_y(t)\}$; physical causal structure explicitly open. Reported 33,867 tables, 9,393 endpoint-representable, 24,474 alternative constructs all verified, 14,208 recovery assignments with zero failures, 21 native judgments, three Lean checks.

### 6:44/6:46 AM: What Must Be Remembered

G00527 boundary: 6:44 AM previous answer, next worked 2m51s. For prepared x and enacted w, $Q_x(t)=V(x\cdot t)$, and if reverse trace is permitted,

$$Q_x(t)=Q_{x\cdot w}(w^{\rm rev}t)$$

for every continuation. User-visible source claims Lean verification. G00526 selection: if selected trace $W(x)$ depends on earlier readings, retain $R(x)=Q_{x\cdot W(x)}$. Reverse gives $(R,W)\vdash Q$; deterministic selection based entirely on available readings gives $Q\equiv(R,W)$. Minimum supplement for finite admissible cases is $\max_r|\{W(x):R(x)=r\}|$.

For n disjoint positive pairs prepare $x(e)=\sum_i(b_i+e_i a_i)$; $B(b_i,x(e))=e_i$, turn $a_i$ for 1, $b_i$ for 0, both result $b_i$. After d selections first d binary distinctions disappear if choices/readings discarded; supplement precisely $2^d$. Six-pair table d0..6 remaining 64,32,16,8,4,2,1 and supplement1,2,4,8,16,32,64. Third header clipped; numbers visible. G00523 entropy $H(Q)-H(R)=H(W\mid R)\le d$ with equality in construction. Independent initial probabilities $p_i$ produce loss $\sum_{i=1}^d h_2(p_i)$; any increments in [0,1] possible, including exponential, accelerating, diminishing and S-shaped. Unique physical law not forced. G00522 6:46 AM footer: reverse execution, every-continuation restoration, joint preservation, decoder Lean claimed; 6 constructions, 69 .obl judgments, 27 recovery checks, both engines agree; general counting/entropy proofs written, Lean and novelty outstanding.

### 6:46 onward: What Selection Costs

G00521/22: next 4m14s answer. Fix two actors A,B and total request count; adapt selector to current profile. Maximum fibre 2 for silent comparison, 3 for positive. $A^2=B^2=I$, $ABA=BAB$, reduced even words I,AB,BA; odd A,B,ABA. Attaining three profiles a,b,a+b all map to a after 2 choices with same selector $B(a+b,x)$, giving $\log_2 3\simeq1.58496$ bits lost. Two fixed compositions (not just individual turns) may erase arbitrarily many distinctions: single selector $B(b_0,x)$ enacts shift $(e_0,\ldots,e_{n-1})\mapsto(e_1,\ldots,e_{n-1},0)$.

G00509: full transformation displacement rank vs least number of turns. Lean 4 basis images, positive comparison, exact fixed space, reversibility, exhaustive 4,096 three-turn lists excluded, no three-turn realization, all 16 profiles native .obl checked; 720 transformations, 67 subspaces, 10,096 partial requirements, zero min-rank/triangularization criterion violations. General theorem remains written/finite not fully Lean. External historical novelty unresolved. G00502 six-dimensional four-turn impossibility via disjoint reachability sets, explicit five-turn attaining construction; Callan 1976 full classification already known. Last strategy recommendations cropped.

### 7:00–7:08 AM: counting every completion then sharp convergence

G00500 7:00 AM footer, 4m1s next answer All Reversible Completions (9 pages). Three F12 questions: what must survive, how many compatible reversible completions, minimum enacted change. For supplied S, prescribed f, $E=\{x+f(x):x\in S\}$, $H=S^\perp,R=E\cap H,Z=H\cap S$. Five integers n=dim H, a=rank(B|H)/2, d=dim E, h=dim R, u=h−dim(R∩Z) determine exact full finite displacement-rank counts. Intermediate states $O(n^4)$; remaining free $m=n-h$. Uniform compatible weighting supplied, no probability assumption in count itself. Limit iff m→∞, first written uniform error $O(2^{-m/3})$, optimality then open. G00496 10,096 four-dimensional prescriptions, 720 full transforms, 160 six-dimensional prescriptions, 0 distribution mismatches, 960 exact moment-bound checks zero failures. F2/F7/F8/F12/F15/F16/F18/F19 chain; no physical duration, no primality assumption.

G00495 7:04 AM footer, next 3m50s Sharp Convergence: exponent 1/3→1, worst $\Theta(2^{-m})$, uniform over admissible partial prescriptions. G00492 three normalized parameters m,a,u, $u\le a,2a\le m+u$, do not cover absolute completion count or rank origin. Limit $\pi_j=C/\prod_{i=1}^j(2^i-1)$, $C=0.4194224417951076\ldots$. Quadratic tail suppression vs linear convergence in free dimension are different. G00490 attaining symmetric matrix model e_i fixed, f_i→f_i+Σ A_ji e_j, A symmetric, $p_m=\prod_{i\le m, i\text{ odd}}(1-2^{-i})$, $p_m-C\ge C2^{-m-2}$. 945 triples through m20, observed extremal a=u=m, both leading constants conjectural at this stage.

### 7:08–7:12 AM: The First Correction

G00488 7:08 AM footer, new 4m39s answer. Worst $C2^{-m}+O(2^{-3m/2})$, silent $(2C/3)2^{-m}+O(2^{-3m/2})$, ratio 3/2; exact finite extremizer still open. G00486 $a>0$ coefficient $\beta=(1-2^{-u})/(1-4^{-a})$, uniform $d_{TV}=C\beta2^{-m}+O(2^{-3m/2})$, a=u gives $2^a/(2^a+1)$, worst asymptotic attainment iff u→∞. G00485 signed identity $\mathbb E[(-2)^J]=0$ for a>0, $(-1/2)^m$ for a=0. Positive pair six transforms case I multiplicities [2,3,1] for dimensions [0,1,2], signed contributions [2,-6,4]; case II multiplicities [4,2], contributions [4,-4]. Both cancel. Lean six-term claim and general mathematical reduction separate. G00482 1,221 triples through m22, all exact signed/moment/remainder checks, 85 decimal digits. General second-order correction and exact finite extremizer open; prior art and historical priority distinguished.

### 7:12–7:16 AM: Recovering Comparison from Counts

G00481 7:12 footer, next 3m35s. For normalized exact distribution $P_{m,a,u}$, equality iff triples equal. F15 for distribution only, not full comparison table/minimum binary encoding. G00480 $F(z)=\mathbb E[z^J]$, $F(-2)=\cdots=F(-2^a)=0$, $(-1)^mF(-2^r)>0$ for r>a. Recover $m=\deg F$, $a=\min\{r\ge1:F(-2^r)\ne0\}-1$; for a>0 $F(2)=2-2^{1-m}(1-2^{-u})/(1-4^{-a})$, yielding $u=-\log_2[1-2^{m-1}(2-F(2))(1-4^{-a})]$. If a=0 then u=0. Requires exact distribution; numerical instability for noisy estimation at large negative arguments.

G00478 three branches (m−1,a,u),(m−1,a−1,u),(m−1,a−1,u−1). $F(2z)-F(z)=z(w_0F_0+w_1F_1+w_2F_2)$, for a>0 weights $w_0=1-2^{2a-u-m}$, $w_1=(2^{2a-u}-2^u)/(2^m(1-4^{-a}))$, $w_2=(2^u-1)(1-2^{-u})/(2^m(1-4^{-a}))$. Counting weights, not necessarily probabilities. For m=a=u, roots force factorization and independent Bernoulli law with probabilities 1/(2^r+1), not independence of physical interactions. G00477 exact finite family $d_{TV}=\prod_{r=1}^m2^r/(2^r+1)-C=C(2^{-m}+4^{-m}/3+O(8^{-m}))$. Global maximizer still open.

### 7:16–7:21 AM: The Exact Finite Maximum

G00475 7:16 AM footer, next work 5m26s. Computer-assisted theorem asserts unique reduced triple (m,m,m) maximizes TV for every admissible finite m. Original tables may realize same triple differently. G00474 exact maximum $\Delta_m=\prod_{r=1}^m2^r/(2^r+1)-C=C\sum_{j\ge1}2^{-mj}/\prod_{r=1}^j(2^r-1)$. Expansion denominators 1,3,21,315,9765,615195. G00470 normalize differences by first-moment gap and use $\sum_i r_i=\sum_i2^i r_i=\sum_i(-2)^i r_i=0$. Weighted recurrence contraction $N(Tr)\le0.45N(r)$ propagates finite base to larger m. m1–24, 1,522 rival triples and all strict checks, smallest gap >1.49×10⁻¹⁵; largest certified base error <2.67×10⁻⁷ against .02 bound. Independent rational constants checks passed, identical repeat, larger dimension induction written, Lean/referee/priority outstanding. G00467 7:21 AM footer leads into When to Stop Turning and subsequent F18 chronology above, not proof of physical causal correspondence.
````

---

## 7:35 AM to 7:43 AM: the leading coefficient 1/2, the supplied choices, exact finite certificates

Source: `10-sprint30f/Beal-late-F18-chronology.md`, lines 1 to 260.

````markdown
# Beal thread T03: exact captured development of the F18 error-exponent result

Source S08, reverse chronological scrolling. Source frames and source video provenance are supplied in GAP-LEDGER-891-current.csv and MOSAIC-RECEIPTS.csv. Observed 7:35 AM then 7:43 AM UI footers. The precise timezone of each UI footer is not inferred from elapsed video time. This is a reading of the visible native answer, not a new proof or copy of original hidden context-window tokens. Displayed math is transcribed to LaTeX. The gap IDs are recording boundaries, not a count of missing original messages.

## Earlier answer ending 7:35 AM: G00447 → G00445 → G00444

### End-to-end resource accounting (G00447)

> This separates two quantities that are often conflated.
>
> A probability distribution can require high precision to represent while requiring relatively few random bits on average to sample.
>
> That is particularly pertinent to Obelisk’s existing acquisition and memory research.
>
> 5. The honest end-to-end resource accounting
>
> The construction has different costs under different F12 choices.

The preceding table shows rows `24 / 352 bits / 2.5722742`, `36 / 712 bits / 2.5722742`, `48 / 1,216 bits / 2.5722742`, `60 / 1,864 bits / 2.5722742`, `72 / 2,656 bits / 2.5722742`; column labels not visible in this mosaic.

| Resource | Established bound or status |
|---|---|
| Maximum enacted F18 turns | $2m$ |
| Number of candidate trace lengths | At most $m+1$ |
| Expected random bits for length selection | $O(1)$ |
| Precision sufficient per rounded selection probability | $O(m^2)$ bits |
| Storage of a straightforward rounded probability table | $O(m^3)$ bits |
| Preprocessing through rational linear algebra | Polynomial bit complexity |
| Randomness for selecting each uniform actor | $2m$ bits |
| Total actor-selection randomness | At most $4m^2$ bits |
| Distributional error | $2^{-\Omega(m^2)}$ |

> This is why the result should initially be framed as a theorem about the cost of enacted interactions, selection and distributional approximation.
>
> It does not establish a general exponential computational speedup, a separation of complexity classes or a violation of information-theoretic limits.
>
> The result demonstrates that the number of enacted interactions alone can scale linearly while the negative logarithm of the resulting distributional error scales quadratically.

### 6. The connection to the earlier universal distribution

> There is now a substantial correspondence between two independently derived exponents.

The universal limiting distribution satisfies

$$\pi_j=\Theta(2^{-j(j+1)/2}).$$

The newly constructed approximation satisfies

$$d_{\mathrm{TV}}\leq 2^{-m^2/4+O(m)}.$$

And the unavoidable error from the finite range of available dimensions satisfies

$$d_{\mathrm{TV}}\geq 2^{-m^2/2-O(m)}.$$

> The coefficient $1/2$ enters because the infinite target has probability mass outside the finite set of available dimensions.
>
> The coefficient $1/4$ enters through the optimal balance in the present interpolation argument.

$$\boxed{\tfrac14\leq\text{achievable asymptotic error exponent coefficient}\leq\tfrac12.}$$

> The remaining factor-of-two gap is a sharply formulated mathematical problem.
>
> In particular, it raises the question of whether the unavoidable missing probability beyond dimension $m$ is essentially the only ultimate obstruction, or whether the permitted reversible dynamics impose a stronger one.

### 7. What this contributes to the overall research programme (G00445)

| Research contribution | Current status |
|---|---|
| Reversible turns preserve recoverable futures when traces are retained | Lean-checked |
| Selection can erase one retained bit per binary decision | Constructed and verified |
| Minimum turn cost can depend exactly on parity | Written proof and finite checks |
| Partial reversible prescriptions admit exact completion counts | Written proof and enumeration |
| The conditional distribution is characterized by three integers | Written proof |
| Negative dyadic cancellations recover comparison parameters | Written proof with Lean-checked induction |
| Exact finite maximum discrepancy | Computer-assisted proof |
| Repeated F18 turns realize the stationary distribution | Written proof and native checks |
| Independent trace-length selection doubles the exponential accuracy order | Written proof |
| Arbitrary fixed cancellation order | Written proof |
| Cancellation order growing with dimension | New written proof |
| Quadratic negative-logarithmic error under linear turn expenditure | New written proof and finite certificates |
| Exact optimal quadratic coefficient | Open |
| End-to-end Lean formalization of the growing-order theorem | Outstanding |
| Historical novelty of the growing-order result | Outstanding |

### 8. The current mathematical research package

The successive reports remain independently accessible.

1. All Reversible Completions
2. Sharp Convergence
3. The First Correction
4. Recovering Comparison from Counts
5. The Exact Finite Maximum
6. When to Stop Turning
7. Matching Both Signs
8. A Quadratic Exponent

> My assessment is that the most promising result in this sequence has shifted from the static classification of reversible completions to the constructive relationship between selection, reversible execution, and attainable statistical accuracy.
>
> The underlying ingredients remain grounded in the original architecture. F8 supplies the comparison. F18 supplies the reversible interaction. F12 identifies the supplied selection procedure and resource accounting. F15 specifies what survives in the retained outcome.
>
> What emerged from composing them is an explicit mechanism through which increasingly precise approximation is possible without increasing the maximum number of enacted requests beyond $2m$.
>
> The strongest result is still a mathematical statement about this particular formulation. Its external priority, full formal verification and potential physical realization remain separate research questions.

[7:35 AM footer. Next answer worked 8m 3s; the user prompt preceding it is not shown here.]

## Later answer ending 7:43 AM: G00444 → G00441 → G00432 → G00431 → G00429 → G00427

> Yes. The distinction between what Obelisk stipulates, what it forces, and what we supply to investigate it is absolutely foundational. I want to preserve that distinction all the way through the mathematics, including when we investigate physics.
>
> I went back into the .obl definitions, the force logic, the formulation rules, the ontology vocabulary, and the conditional theorem governing turns. I also continued the mathematical attack from those definitions and obtained a stronger result.

### 1. The actual foundation

$$q ::= \mathrm{input}\mid\mathrm{other}(q,q)\mid\mathrm{change}(q,q)$$

Alongside it is the judgment

$$\operatorname{recover}(\mathrm{record},\mathrm{query}).$$

> Everything we introduce needs an explicit relationship to that architecture.

[Gap G00444/G00441: reference table F1, F2, F3, F4, F8, D7, F12–F14, F15–F16, F18 visible, but horizontal clipping leaves right-column words incomplete. See precise mosaic.]

The dependency diagram shows supplied anchors → reciprocal otherness → query → profile (other generates profile, extended comparison leads to turn; change leads to expression), retained record → recover(record, query) → force. This is displayed as a diagram, not asserted as independent invariants.

### 2. Force is the governing test (G00441)

> For every proposed connection, including every proposed physical interpretation, we should return to the same question.
>
> Given the retained record, what answers remain possible?

| Remaining answers | Judgment |
|---|---|
| None | Infeasible |
| Only 0 | Forced false |
| Only 1 | Forced true |
| Both 0 and 1 | Underdetermined |
| Computation exhausted its resources | Unknown |

[Gap: following sentence partly obscured by UI; G00432 begins later in the answer.]

> In particular, I will keep the boundary $\Gamma$, the point A, the two fields, the swap $\Phi$, rescaling toward A, and the law of the boundary tied to their existing definitions in the approved vocabulary.
>
> I will also keep the enacted F18 turn distinct from the geometric quarter turn. The former is an involution. Identifying the two without an intervening construction would introduce precisely the kind of unsupported equivalence you are warning against.

### 4. A concrete mathematical advance from this approach (G00432)

> I closed the leading-exponent gap in the F18 length-selection problem we were investigating.

[Two linked reports: new ten-page mathematical report (mobile PDF) and preceding bound (mobile PDF). Original report binaries not recovered here.]

A. Begin with otherness. Supply $m$ pairs of anchors; within each pair comparison positive, across pairs silent. Use other to generate profiles. F8 extends comparison to $B$. The resulting space has $4^m$ profiles.

B. Apply the existing turn. For a supplied actor $v$, F18 gives

$$T_v(x)=x+B(v,x)v,$$

and self-silence gives

$$T_v(T_v(x))=x.$$

> This is already an important distinction for our investigation of irreversibility. Each enacted transformation in this construction is reversible.

C. Specify what we retain. $R$ consists of the profiles generated by the first member of each pair. After admitted composition $g$ of turns, retain

$$J=\dim(gR\cap R).$$

D. Identify exactly what we supplied.

- Independent uniform selection of actors among all generated profiles.
- An independently selected number of requests between zero and $2m$.
- A specified infinite reference distribution.
- Total variation as the measure of discrepancy.

> None of those choices is silently promoted to a foundational axiom.

Under these choices, the probabilities of decreasing, retaining or increasing the answer $J=j$ are respectively

$$1-2^{-j},\qquad\frac{2^{-j}+2^{-m}}2,\qquad\frac{2^{-j}-2^{-m}}2.$$

> This is already a striking consequence of the supplied comparisons and selection rule. The dependence on the retained dimension emerges from counting admissible actors.

E. The stronger theorem (G00431). Let $d(m)$ be the minimum discrepancy from the reference distribution when the number of requests is selected independently and is at most $2m$. Earlier achievable error $2^{-m^2/4+O(m)}$, obstruction $2^{-m^2/2-O(m)}$. The new written proof gives

$$-\log_2d(m)=\frac{m^2}2+O(m\log m),$$

equivalently

$$\lim_{m\to\infty}\frac{-\log_2d(m)}{m^2}=\frac12.$$

> The leading coefficient is optimal.

Earlier achievable bound 1/4, new achievable bound 1/2, universal obstruction 1/2.

> The main improvement came from changing which answers must agree exactly.
>
> Instead of spending the entire available freedom matching transformed averages, I used it to match the probabilities of the individual small dimensions, where most of the reference probability resides. I then bounded the remaining discrepancy using the earlier algebraic calculations.
>
> That is very much in keeping with the formulation question of .obl. Which answers actually need to be preserved?

F. An even stronger finite result (G00431/G00429).

> I also solved the corresponding rational systems exactly and independently checked the resulting weights by propagating integer counts.

| Supplied pairs $m$ | Exact result |
|---|---|
| 2, 3, 4 | The tested selection of lengths did not give positive weights |
| 5 | Exact optimum attained |
| 6 | The tested selection did not give positive weights |
| 7–40 | Exact optimum attained in every case |

> Thirty-five exact positive certificates passed the independent verification.
>
> For those 35 sizes, the entire discrepancy consists of the probability assigned by the infinite reference distribution to answers greater than $m$.
>
> There is no further discrepancy in the conditional distribution of the attainable answers.
>
> This gives us a particularly clean remaining conjecture.
>
> For every sufficiently large $m$, there exists an independent probability distribution on at most $m+1$ request counts, each no greater than $2m$, that realizes exactly the infinite reference distribution conditioned on the attainable answers.
>
> The asymptotic leading coefficient is established by the written argument. The stronger exact statement is verified for the listed sizes and remains open in general. I have not completed a general Lean verification or established external novelty for this new argument.

### 5. Why this matters to the physics investigation (G00429)

The text explicitly records 6 ingredients: reciprocal otherness, self-silence, reversible individual transformations, a specified retained answer forgetting distinctions between transformations, a distribution approaching limiting law, and a provably optimal leading approximation rate under request restriction. No spatial coordinates, physical elapsed time, mass, energy, Hamiltonian or continuous metric supplied.

> Choose the same actor repeatedly. F18 guarantees a return after two turns.
>
> Choose the neutral actor repeatedly. The original profile remains unchanged.
>
> Choose independent uniform actors. The retained dimension follows the probability law above.
>
> The underlying comparison rules are identical in all three cases. Their behavior differs because the actor selection differs.
>
> Consequently, a universal decay law cannot follow from F18 alone. The next foundational question is whether another existing Obelisk requirement forces, restricts or reconstructs the selection rule itself.

### 6. Is Obelisk itself the causal light cone?

> Can the distinctions that remain recoverable, and the transformations that can affect them, force the structure ordinarily represented by a causal light cone?

The answer asks whether the influence relation is transitive, whether two changes are mutually inaccessible, when composition preserves inaccessibility, which differences are irrecoverable for every admitted continuation, whether boundary is reconstructible from answers, whether invariants force coincidence with $\Gamma$, and under which additional hypotheses boundary law reconstructs Lorentzian geometry. The entire sequence has not been established.

### 7. The discipline I will apply going forward (G00429/G00427)

Required information table: existing definition, constituent expressions, dependency edges, supplied assumptions, retained record, query, force judgment, counterexample, minimum repair, verification. The latter distinguishes written proof, exact certificate, Lean theorem, experiment or conjecture.

> External mathematical terminology remains useful for communicating with mathematicians and finding prior art. I will treat it as a translation that must be accounted for whenever it enters the reasoning.
>
> The overarching objective is to discover how much mathematics and physics the existing definitions force before we supply any of the familiar structures ourselves.
>
> The strongest result from this pass is a concrete instance of that discipline. We separated the enacted turn from actor selection, the retained answer from the full transformation, and the number of requests from physical time. That separation made it possible to identify and close a genuine mathematical gap.

[7:43 AM footer, then visible user prompt.]

> Alright now when you next have the chance, i think you ought to see this session’s 01a29754-1262-7461-9a01-6fe4569fbb0f breakthrough on entropy mapping to the obelisk framework. My intuition is that, given the myriad precise links we have established between entropy and other foundational things, this specific connection might unlock a cascading effect of breakthroughs. You ought to relentlessly pursue this track using obelisk core and as always grounding in .obl conventions and force logic. REMEMBER YOUR GOAL COMPREHENSIVELY, AND EXECUTE FORCIBLY AND DEFINITIVELY

[Worked for 6m 28s. The new answer begins by saying it read that session and its development of comparison entropy, conditional entropy, projection identity, maximum-entropy boundaries, anticommutation and quarter-turn construction. Subsequent text is UI-obscured in G00427. Not claimed recovered in this excerpt.]
````

---

## B14 to B16 (the 9:55 AM to 10:47 AM span: quarter turn from predictive memory, arithmetic controls, prime obstruction, final 10:47 theorem)

Source: `01-previous/Beal-arc.md`, lines 617 to 719.

````markdown
## B14 · The decisive reduction: a quarter turn from predictive memory, not supplied geometry

**Witnesses:** S08-F0061–F0035 (120–68 s). Boundaries: 9:55 F0056, 10:02 F0044, 10:07 F0040. F0035's footer obscured, time not assigned. This is the chain's clearest self-described progressive removal of assumptions.

**First reduction, common-record rank two.** F0061 shows \(\langle A,TA\rangle=0\) and matrix \(T=\begin{pmatrix}0&-1\\1&0\end{pmatrix}\) in the ordered reading basis. With equal adjacent correlations t and end correlation u, rank imposes vanishing Gram determinant, and the common binary record forces t∈{−1,0,1}; the degenerate possibilities collapse the readings into one dimension. F0060 gives u=−1 and reversal at two, return at four; central obstruction, reversal and recovery implication reported Lean checked. F0058 displays 0011 cycle, entropy sequence 0,1,0,1,0,… and signed correlation 1,0,−1,0,1,…; these are two distinct signatures of the same construction. F0058 also reports quantum-boundary counterexample t=1/2, u=−1/2 (planar 60° rotations but not shared binary record). No universal claim that arbitrary planar rotations satisfy common-record force.

**Higher-dimensional power-of-two periods.** F0060 introduces q, binary dimension under XOR/constants, and r, real span of signed readings, for exact period N=2^a. F0059 table shows q=r=N/2 at N=4,8,16,32,64,128,256; specifically generation by XOR/constants, not unrestricted nonlinear decoder. F0057 reports exhaustive exact period counts and simultaneous minimal-dimensional cases at N=2,4,8,16: 2/2,12/4,240/16,65,280/256, totals 65,534/278. Equality iff half-period reversal; Lean binary correlation inequalities, three-reading obstruction, pointwise reversal and four-composition recovery passed. F0056 explicitly acknowledges still-supplied real rank and common weighted record; 9:55 boundary.

**Second reduction, two consecutive distinctions + force + full coverage + reachability.** F0055 uses \(T(a,b)=(b,g(a,b))\). Reachability implies surjectivity and injectivity on four input pairs; no fixed pair, so g(0,0)=1,g(1,1)=0; injection then g(1,0)=0,g(0,1)=1. It follows that \(T(a,b)=(b,1\oplus a)\). Orientation depends on the ordering of the two signed coordinates; do not confuse these coordinate orientations with different mathematical periods. F0054 gives unique stationary law uniform, E[x]=E[y]=E[xy]=0, H(a)=H(b)=H(b|a)=1. The countermodel without reachability is swap: reversible, full input coverage, preserves uniform distribution and determines successor, but disconnected orbits. F0053 generalizes to k-window single orbit full coverage: number of complete cycles at k=2,3,4,5 = 1,2,16,2048; number with exact half reversal 1,0,0,0. All k≥3 obstruction by parity (single even cycle odd permutation, coordinate rotation even, feedback odd weight). F0052 notes de Bruijn and linear-feedback antecedents and largest zero-paid-nonlinear-operation complete window k=2. F0051's own cumulative table explicitly lists quantum recovery → rank-two signed closure → simultaneous recurrence minima → two consecutive distinctions/force/coverage/reachability. Pair transition uniqueness and recovery theorem use reported Lean checked. No claim that source architecture entails reachability.

**Third reduction, persistence and minimum predictive record instead of predeclared states.** F0050 defines binary reading b, deterministic continuation T, and sufficient record R:
\[
R(x)=R(y)\Longrightarrow b(T^jx)=b(T^jy)\quad \forall j\ge0.
\]
This explicitly invokes the existing force condition for every continuation. Require either symbol persist m readings and then change; F0049 adds that each such run be entered immediately after opposite symbol. At equality \(|\mathrm{im}R|=2m\),
\[
b(T^mx)=1-b(x),\quad b(T^{2m}x)=b(x).
\]
F0048 specializes m=2, four states, unique observable sequence 00110011…, successive pairs 00→01→11→10→00, T(a,b)=(b,1⊕a), signed T(x,y)=(y,−x), T²=−I, T⁴=I. Crucial: four states and two-bit representation now *derived* from predictive minimum. F0047 stability table at m=4: (states, extra, guaranteed reversal)=(8,0,100%),(9,1,88.89%),(10,2,80%),(12,4,66.67%),(16,8,50%),(24,16,33.33%). Bound reportedly attainable at every e≥0 (full statement above viewport). F0046 gives irreversible countermodel: both symbols repeat before changing, thereafter alternate forever; meets four-state lower bound but lacks quarter-turn law. Entry requirement is essential. Reported Lean min 2m, classification at equality, and forced half-period reversal; exhaustive word/persistence 203,304; seven native .obl constructions passed. F0045 marks stability and entropy formulas written, additional Lean and novelty outstanding. Removed quantum Hilbert space, spatial/angular coordinates, prior inner product, uniform law, rank-two closure, four predetermined states, two predetermined readings. F0044 10:02: open question is whether original architecture itself forces minimality/persistence, or demands these as independent conditions.

**Fourth reduction is a falsification of unrestricted stochastic minimum.** F0044 next result: under prescribed finite observation frequencies, directed change frequencies and compulsory consecutive occurrences, one process simultaneously minimizes stored predictive information and maximizes entropy production per observation. F0043 lists binary run length≥2, all with four predictive states: deterministic 0011, stored bits 2; random all-length≥2 runs mean4, stored bits 1.8113; random even-length runs mean4, stored bits 2. Thus minimum state count alone *does not* imply quarter turn once stochastic continuation allowed. F0042 shows quarter-turn survives saturation of change frequency, with ordered continuation, stationarity, and minimum repetition constraint still supplied. The table distinguishes state-count minimization (family), stored predictive entropy minimization at fixed frequencies (unique continuation law, clipped condition), and a further principle below the viewport. F0041 verifies Lean lower bound and concentration implication, native .obl for min lengths 2–9, 4,544 binary and 1,000 asymmetric alphabet examples, general stationary extremum written, complete measure-theoretic Lean outstanding. Literature antecedents: computational mechanics/renewal processes and constrained entropy-rate theory. Boundary 10:07.

**Fifth reduction, sharp quantitative stability and ergodic isolation.** F0040 defines Δ excess storage, L entropy-rate shortfall, P true next distribution conditioned on entire past, Q distribution from current symbol and compulsory repetition progress. Exact main quantitative expression begins below view. F0039 gives sharp four-state witness for parameter b: Δ∼2b², L∼b log(1/b), mean prediction discrepancy∼2b, so
\[
L\sim\sqrt{\Delta/2}\log\sqrt{2/\Delta}.
\]
This is a specific asymptotic relation from an explicit optimization, not a universal exponent. F0038 reports 14,736 numerical examples, native recovery/collision and Lean mass-transfer inequality passed, full stationary theorem and independent novelty still outstanding. F0037 specializes fixed symbol/directed change frequencies and minimum runs, defines γ smallest positive benchmark transition frequency and gives sufficient condition
\[
2(\sqrt{\Delta/2}+\Delta)<\gamma\Longrightarrow L=0,
\]
with stronger conclusion that entire observable probability law matches benchmark for stationary ergodic observations. Earlier stability allowed observable frequencies to vary; fixed frequencies yield isolation. F0036 compares permanent orbit's surprise −log(1−p) against quarter-turn surprise −½ log p. Exact crossover p=(1−p)², p*=(3−√5)/2=1/φ². Report describes quarter-turn extremal below p*, permanent orbit above, equal surprise at crossover. This explicitly relates same number selected earlier by maximum entropy of length-two repetitions. F0035 reports weighted agreement, deterministic propagation and exact decoding Lean passed, general stationary/asymptotic written, complete Lean and priority open. The statement that golden-ratio transition, quarter turn and entropy optimum might arise from same continuation constraint is established **for the specific binary system only**.

**Causal significance:** The 9:52–10:07 stretch is a real result arc rather than an analogy. It starts with quantum recovery optimizing orthogonal axes, replaces supplied angles with common-record rank two, then drops rank and supplied probability through finite pair reachability, then drops predetermined state space via minimal predictive information at exact persistence. Explicit stochastic and irreversible countermodels force each additional qualification. The 10:07 onward stability result studies the cost of moving away, rather than asserting the extremum always happens. This is the most directly evidenced route from the earlier force/memory kernel to an emergent quarter turn. Its remaining premise (why choose minimum memory and saturate run changes?) is not proven by Obelisk's kernel in these frames.

## B15 · Arithmetic controls on when a distinction becomes observable

**Witnesses:** S08-F0034–F0017, visible answer footers 10:17 F0031, 10:20 F0026, 10:24 F0021, 10:30 F0017.

**Selection by successive equalities.** F0034–32: the continuation constraint produces growth factor λ and entropy-maximizing change probability p for minimum repetition m: (m,λ,p)=(1,2,.5),(2,1.618034,.381966),(3,1.465571,.317672),(4,1.380278,.275508),(5,1.324718,.245122). Golden ratio at m=2, plastic constant at m=5. The next report compares competing exceptional periodic cycles of equal average surprise near small excess storage. F0033 gives
\[
L_P(\delta)=\frac{C\delta}{t+\log t+1-I_P+o(1)},\qquad t=\log(1/\delta).
\]
C and I_P definition not present in this viewport; prose names surprise per continuation first, distribution of retained distinctions across orbit second. It explicitly revisits constant 0000 and quarter-turn 0011 at golden-ratio transition. F0032 status: general analytic reduction written, full Lean and novelty outstanding. It tabulates spectral radius→growth, log spectral radius→max entropy rate, transition-probability products→periodic surprise, distinctions for future recovery→predictive storage. 10:17 boundary.

**Finite termination and arbitrarily deep ties.** F0031 explicitly says previous small-storage optimization was reduced to choosing between periodic orbits, initially by average surprise then divergence between orbit occupancy and ordinary occupancy. F0030 shows continuation of lexicographic comparisons involving E[X^j−Y^j] then E[Y^j] (initial ranks and X,Y definitions clipped). For cycle lengths n,m it suffices to check through power k=n+m−1; if all comparisons tie, storage/entropy-loss curves coincide exactly on common small-budget branch. This is described as finite recovery of the optimization itself. To delay the first difference, F0029 gives equal product transformation
\[
\sum_{u\in U}u^j-\sum_{w\in W}w^j=(1-2^j)\left(\sum_{a\in A}a^j-\sum_{b\in B}b^j\right).
\]
Visible example U=(1,4,4,6), W=(2,3,2,8); both length4, product96, sum15; squares69 vs81, cubes345 vs555. Embedded in common stationary system with equal vertex masses and both cycles maximizing average surprise, difference first appears at (δ/log(1/δ))³. General construction produces (δ/log(1/δ))^(k+1). F0027 checks exact arithmetic k1–12, largest 4096 elements each, stationary flows k1–6, native .obl k1–5, Lean finite moment recovery/equal-product/power-sum transformation; analytic theorem and novelty outstanding. Prouhet and finite-support moment recovery explicitly have antecedents. F0026 10:20 states connection does not establish Beal, RH zeros, gravity or physical decay.

**Real realization linear, rational realization Diophantine.** F0025 uses roots of P(t)=∏(t−x_i), first n−1 powers determine nonconstant coefficients by Newton identities, product determines constant coefficient. Therefore distinct equal-length lists first differing at power k, same product, require n≥k+1. F0024 provides real construction by perturbing exactly one coefficient: \(Q(t)=P(t)+t/(2^n(n+1))\), roots stay positive real each in (i−½,i+½). Hence exact real minimum k+1. Rational realization imposes positive integer equal products, equal lower powers, different kth power. F0023 reports quadratic existence bound for k≥4 using Vinogradov mean-value theorem (external theorem cited on-screen, not independently reverified here):
\[
k+1\le n_{\mathbb Q}(k)\le k(k-1)+2.
\]
F0022–21 reports positive integer witnesses k1–7, Lean Newton coefficient implication passed, general attainment over real and quadratic bound written, full Lean/priority outstanding. The sharp open question n_Q(k)=k+1 for all k appears at 10:24 boundary, not claimed proved. This is the core carrier-independence distinction: the abstract recovery requirement is separable from cost in a specific arithmetic number system.

**Cancellation improves bound, not closing the open minimum.** F0020 shows five additional integer witnesses (k8,9,10,11,12) with respective lengths 12,15,18,21,20 against necessary lower bounds 9,10,11,12,13 and previous uppers 58,74,92,112,134. Full twelve-entry witness is partly hidden by overlay, so not reproduced. F0019 gives exact positive rational scale q≠1 transform U=A∪qB, W=B∪qA, equal products automatically, Δ_j(U,W)=(1−q^j)Δ_j(A,B). Choose common translation/scale to match ratios; cancel shared entries 18,36,20,58 in 16-entry construction to give twelve-entry result. F0018 all five witnesses independently Python integer arithmetic, native .obl distinction/recovery, Lean kernel passed; general cancellation written. Prior art on-screen Borwein–Lisoněk–Percival, Choudhry and Bourgain–Demeter–Guth. F0017 10:30 concludes with 9≤N(8)≤12: same-length rational minimum still open. This is not contradicted by the next unequal-length result; the question is different.

## B16 · Unequal-period real/rational separation, prime obstruction, and the final 10:47 theorem

**Witnesses:** S08-F0017–F0001. The latest complete visible answer footer is 10:47 AM (F0002). More algorithm work visibly begins after that footer, with no completed result preserved. S08-F0001 is the recording's latest in this reverse-scroll chain but shows the earlier witness table: do not treat its recording position as a later message time.

**Separate problem, now unequal lengths.** F0016 gives minimum *combined* real length
\[
M_{\mathbb R}(k)=2\lfloor k/2\rfloor+3=\begin{cases}k+3&k\text{ even},\\k+2&k\text{ odd}.\end{cases}
\]
Sharp bound and existence proof reported. For odd prime p, consider k=2p−2 or 2p−1; F0015–14 use residue counting, higher-power divisibility, then infinite descent to force a common value for lists of the forbidden lengths. Table for p=11,13,17,19 gives real combined 23,27,35,39 versus rational ≥25,≥29,≥37,≥41 respectively. Smallest exact separation M_R(3)=5, M_Q(3)=6. F0013–12 reports two-versus-three impossibility, infinite descent, rational attaining witness, general index inequalities Lean checked; general prime theorem then still outstanding. This precedes the stronger prime threshold and its verification, so do not freeze status at F0012.

**Stronger obstruction.** F0011 prints (literal LaTeX in app) for prime p≥5, lists a of length p and b of length m:
\[
0<m<\frac{p(p-1)}2,\quad p\nmid m,\quad
\frac1p\sum_i a_i^j=\frac1m\sum_i b_i^j\ (1\le j\le p-1)\Longrightarrow a_i=b_j\quad\forall i,j.
\]
This does not require the earlier logarithmic observation. F0010 calls it written proof, independently finite checked; complete Lean then outstanding. F0009 gives residue isolation polynomial (after translation, with S occupied nonzero residues, chosen r∈S):
\[
g(x)=x^3\prod_{t\in S\setminus\{r\}}(x-t)^2,\quad f(x)=g(x)\left(1-\frac{g'(r)}{g(r)}(x-r)\right),
\]
coefficients modulo p lifted to integers, f(r)≠0, f′(r)=0 mod p; every other occupied residue eliminated mod p², forcing selected count divisible by p², impossible in range; descent. This is a proof fragment, not the full proof; p≥5 and length constraints required.

**Status transition demonstrated by the last screens.** F0007 full table: general odd-prime obstruction integer/rational, translation invariance, residue isolation, higher-order divisibility, infinite descent, p=3 threshold-lowering counterexample all Lean verified; native .obl check passed; quadratic-range theorem written and finite checks through 31 then still outstanding. **F0006 subsequently explicitly reports the stronger triangular-range theorem kernel checked for the family**, listing p=5,7,11,13,17,19 alternate max lengths 9,20,54,77,135,170, required consecutive powers 4,6,10,12,16,18. The most recent reported status supersedes F0007; we preserve both. F0004–3 supplies intermediate formally verified residue identity \(r c(r)\equiv-\sum_i b_i\pmod p\); if right side nonzero occupancy remainders permute 1,…,p−1, exact triangular cost. It lists theorem names `Wide.shift`, `Wide.zeroFirst`, `Wide.powers`, `Wide.constantWeight`, `Wide.sparse`, `Wide.divCore`, `Wide.flat`, `Wide.zeroSec` (latter description clipped). Perturbation tolerance on known grid \(\epsilon_j < j!/(2pmD^j)\); D and assumptions partially cropped; stated as written corollary, not kernel checked or universal scale-free bound.

**Back to force/recovery.** F0005 gives the exact explicit reuse of the existing theorem:
> I proved this directly using the existing `Obelisk.recovery_iff_constant_on_fibres` theorem.
The record is moment averages R, target T is which length alternative generated the record; R(x)=R(y)⇒T(x)=T(y), hence ∃D, D(R(x))=T(x) on attainable readings. Does **not** recover full list. Need exclude common constant degenerate cases as in the actual theorem; full declaration not visible. F0001 concrete p=7, m=15 sharp witness:
\[
A=(1,2,3,4,5,6,7),\quad B=(1,1,2,2,2,4,4,4,4,4,6,6,6,7,7).
\]
Mean powers 1–5 both 4,20,112,668,4144. The initially displayed sixth row was 26403 versus 26396.8 (difference 31/5); historical correction recovered below, so do not use these rounded/erroneous figures. F0004 explicitly says sharpness witnesses ordinary power averages, **not** the additional equal-geometric-mean condition of preceding entropy construction; analogous p=5 exact four-observation threshold. F0002 10:47 concludes infinite family of recovery results, exact combinatorial modular ambiguity cost, formally verified decoder existence, sharp consecutive observation examples; external novelty and physical interpretation still open. Then agent begins turning existence proof into an algorithm operating on moments alone, normalizing using formula for maximal common power p, explored one search and ran five commands. No complete algorithm result visible. Preserve this as right-censored/open, not completed.

**Causal significance:** B14 predictive storage extremum → B15 exceptional orbit selection and ordered moment ties → equal-product arithmetic construction → distinguish real and rational realization costs → B16 modular obstruction and formal recovery theorem. The final result is not an unsupported appeal to number theory. There is a specific arithmetic lower bound and formal mapping back to the original recovery primitive, with equality witnesses, a clear change of target (length vs list), and a visible next algorithm milestone. The last frame is not the server's last state, and missing report text, code, proof declaration and post-10:47 continuation must still be recovered.

### B16 supplemental original-video recovery (0.2-second witnesses; supersedes the provisional rounded table)

Original iCloud media reacquired, 14/14 original member SHA-256 match. The fine-frame mosaic G00150 shows the historical assistant itself **corrected** the rounded sixth-moment row: the exact cross-multiplied difference `(2772300 - 2771580)/105 = 48/7`; exact A average `2772300/105 = 184820/7 ≈ 26402.857142857`, B average `2771580/105 = 26396`. I independently recomputed all six average powers from the visible integer lists with exact Python `Fraction`; first five equal 4,20,112,668,4144, sixth exactly those values. The earlier displayed 26403 and 26396.8, and the 31/5 subtraction above from those displayed numbers, are **not correct**. The supplementary frame gives the correcting passage; do not use the earlier table as a numerical receipt.

G00153 recovers the original answer footer **10:41 AM**, followed by `Worked for 5m 43s` and the actual report opening: "The full quadratic-range prime obstruction is now formally verified in Lean, including its direct consequence for Obelisk recovery." This establishes the missing status-transition boundary. Exact statement: A,B rational lists p,m, entries can repeat, p≥5 prime, 0<m<p(p−1)/2, p∤m, equality ordinary power means j=1,…,p−1 implies every entry equal. G00151 recovers explicit nonconstant restriction on length-p list, alternative fixed m satisfying conditions, moment record through p−1, decoder recovers length alternative. Multiples p excluded because whole-list repetition preserves every power average. Full table also includes (p,max m,powers)=(23,252,22),(29,405,28),(31,464,30),(101,5049,100).

G00157 recovers missing proof mechanism: after translating to common residue, count nonzero residues c_r; \(\sum_{r=1}^{p-1} c_r r^j=0\pmod p\), j=2,…,p−1. One-dimensional nullspace generated by reciprocal vector c_r∝r^{-1} mod p. Every nonzero multiple contains each nonzero residue once, min integer mass triangular p(p−1)/2. Below threshold all c_r=0 mod p; isolate via second-order vanishing polynomial, force p², descend. G00149 recovers final finite-precision statement with actual D definition: rational grid denominator D, first differing mean at j, \(|M_j(A)-M_j(B)|\ge j!/(pmD^j)\). Falling factorial lower terms cancel, degree-j integer factorial divisible by j!. Five- and seven-entry witnesses attain equality at D=1; error tolerance ε_j<j!/(2pmD^j). Written corollary; no denominator/scale restriction ⇒ arbitrarily small differences. This fills several previously missing load-bearing conditions exactly, without re-proving missing general Lean code. The identified theorem count and names remain historical reported verification, not rerun. See supplemental mosaics G00149–151,G00153–154,G00157 and receipts.

Supplemental earlier chronology: G00180 fixes the 10:20 AM footer, then 4m26s work and the equal-length exact real theorem. G00177 gives the complete constructive perturbation: n=k+1, P(t)=∏_{i=1}^n(t−i), Q(t)=P(t)+t/[2^n(n+1)]; roots remain positive, one in each (i−1/2,i+1/2), product unchanged, first differing power k. Newton's identities establish lower bound. G00176 identifies the earlier equal-product integer problem (Choudhry 2013 is cited in the recording, independent priority not checked here) and Shuwen-attributed A=(1899,1953,1957,2079,2117,2231,2241,2323), B=(1909,1919,2001,2037,2163,2187,2263,2321). First six sums and products agree; seventh sum difference magnitude 121197197721600. G00174 gives the original existential rational bound k+1≤n_Q(k)≤k(k−1)+2 for k≥4, using the Vinogradov mean value theorem; G00168 subsequently improves the upper bound to k(k−1), and conditional ideal Prouhet–Tarry–Escott pair of k distinct entries through k−1 yields ≤2k−2. This remains an upper bound, not equality for all k. G00173 closes the 10:24 report, 100 root-bracketing tests and seven native recovery configurations, Newton implication Lean checked, general real and rational bounds written proofs (not full formalization then). G00169 recovers degree-8 witness A=(9,13,32,50,55,59,22,40,78,96,114,116), B=(10,11,29,39,48,57,26,64,72,100,110,118), first seven power sums and products equal, eighth difference −2470051584000. Common translation + scaling, A⊔qB vs B⊔qA, multiplies power differences by (1−q^j), then shared 18,36,20,58 cancel. G00167 records 10:30 status: five additional witnesses Lean verified, not certified minimum beyond the established range. G00159 fixes the 10:35 footer and next 5m34s report general odd-prime obstruction through degree p for 0<m<2p, p∤m; stronger triangular-range p≥5 written then kernel-verified only in later report. G00162 recovers k=3 real/rational separation and exact attaining rational pair: A=(45,28), B=(49,36,36,25); common geometric mean √1260, ordinary means 36.5, 1404.5, third 56538.5 versus 56646.5. For rational two-versus-three centered lists (a,−a) and (x,y,−x−y), matching second means gives 3a²=2(x²+xy+y²), mod-4 infinite descent rules out a nonconstant pair. G00163 recovers infinite odd-prime family k=2p−2 or 2p−1, real combined minimum 2p+1 and rational ≥2p+3.

15fps witness G00166 fixes the 10:30 AM right edge and 5m02s transition: the equal-length rational problem retained the open bound 9≤N(8)≤12; the next report deliberately removes equal-length assumption. For positive lists of lengths n,m with matching average logarithms and ordinary mean powers up to k−1, first differing at k, maximal k=n−1 if n=m, 2n−1 if n<m. Combined-minimum formula in B16 refers to the unrestricted unequal-size problem; do not mistake the new unequal-size separation for a closure of N(8).

````

---

## Supplementary B14: the 9:58, 10:07 and 10:17 AM footers and quantitative laws

Source: `01-previous/Beal-arc.md`, lines 738 to 750.

````markdown
## Supplementary B14: the exact intermediate timestamp and quantitative laws

G00219 newly recovers **9:58 AM** footer after the finite force/reachability result, then 3m52s work, *How Much Memory Forces a Future?* (four pages). It explicitly removes two predeclared readings, four predeclared states, even invertible underlying operation. Predictive sufficient record force applied at every j≥0; both values can persist m readings then change. G00217 adds entry immediately after opposite value and equality |im R|=2m; implies b(T^m x)=1−b(x), b(T^(2m)x)=b(x), but underlying state may still contain hidden states/irreversible merging. G00216 gives missing sharp uniform phase inequality for a recurrent binary word of least period N=2m+e where both values have runs ≥m: Pr[b(T^m x)=b(x)]≤e/(2m+e) and reversal probability≥2m/(2m+e), attained every e≥0. Selection principle of minimizing sufficient predictive memory still required. G00215 exact minimum-period correlation C(j)=1−2j/m and entropy H(b(T^j x)|b(x))=h₂(j/m), 0≤j≤m, under uniform phase. Even m yields max conditional entropy at quarter period, reversal at half, agreement full. Counterexample sequences 001010101... and 110101010... plus tails give exactly four distinguishable futures without entry requirement, then alternate forever. G00214 additionally verifies 707 exact sharpness cases, 203,304 exhaustive word/persistence combos, seven native .obl, Lean three central claims, no placeholder axioms; stability and entropy formulas still written only.

G00203 recovers crucial missing inequality from report beginning after 10:07 AM and 3m50s work. Under same prior stationary finite-alphabet assumptions, natural logs, Δ excess predictive storage above optimum, L entropy-rate shortfall below prescribed maximum, P full-past-conditioned next distribution, Q present symbol/compulsory-run-progress prediction, r=√(Δ/2), for r≤1/2:
```math
L \le \Delta+H_2(r),\qquad \mathbb E\,\operatorname{TV}(P,Q)\le \Delta+\sqrt{2\Delta}.
```
H₂ is binary entropy **in nats**. Independent of alphabet size, min run lengths and number of predictive records within stated assumptions. Both leading constants asymptotically sharp: binary min repetition two, at each even run position flip with probability 1−2b, otherwise continue to next even. Four records; as b→0 quarter turn. Δ∼2b², L∼b log(1/b), mean discrepancy∼2b. These are **asymptotics**, not exact equalities. Update earlier B14 prose if read as equalities. This is why the final arithmetic moment optimization is a continuation of a quantitative theorem rather than an analogy.

Supplemental B02 6:51→6:56→~7:00. G00517 exact prefix table for 12 distinctions removing first four: 0000→16,0001→17,0011→18,0111→17,1111→18, odd actor sum compares positively (one turn), even sum silent; additional turn necessary even arbitrary alternative compositions. 15 formulations,165 judgments,22 independent shortest-list exact searches, all n≤3 branches, prefix widths n≤5, two engines agree, positive two-actor ceiling Lean checked; parity general lower written/upper construction, end-to-end Lean outstanding. G00511 all 720 dimension-four symplectic transformations, 704 positive-comparison and 494 rank-equals-length, 210 exceptions (29.83%); ranks1/2/3/4 totals15/85/300/304 and respective 15/85/210/184 rank-equality. G00508 fixes 6:56 footer and 4m08s next report; explicit historical path otherness→fusion/comparison→turn/crossing→selection/preservation→min enacted change→decomposition obstruction. G00507 identifies David Callan *The Generation of Sp(F₂) by Transvections*, J Algebra 42 (1976)378–390 Theorem5.1 already classifies exceptions one additional transvection (historical attribution, not independently checked in this pass); reported 2021 counterexample valid, historical novelty false. For linear comparison-preserving injection f on S, E={x+f(x):x∈S}, d=dim E, r=rank(B|_{S×E}), L=min rank(I+G)=2d−r=dim E+dim(E∩S^⊥) over ambient invertible comparison-preserving extensions, actual min enacted length L or L+1. G00505 precise count of minimum-rank distinct transformations N=2^{h(n−h)−u²+h(h+1)/2}∏_{i=0}^{u−1}(2^u−2^i), K fixed inputs, h=d−r, n=codim S, t=intersection dimension of two induced subspaces in E^⊥/K, u=h−t. Precise induced subspaces only on missing page2, not asserted recovered. h=0 gives unique, h>0 multiple. All 10096 four-dimensional prescriptions passed formula; h=0 5371 all attain L,1365 none; h=1 3330 some; h=2 30 some. Conjecture nonunique minimal-rank extension implies some attain L fails in six dimensions. This is precisely why minimum rank cannot replace enacted cost.

Full original-frame 30fps witnesses (rather than interpolation) now bridge two additional late gaps: G00189 gives 10:17 AM footer, 3m06s next arithmetic report, exact previous two selection criteria (average surprise per continuation, divergence between orbit occupancy and ordinary record occupancy) then arbitrarily deep ties. Historical report says max-entropy construction classical; candidate contribution is exact small-budget reduction and second-order selection rule, no supplied clock or spatial metric. G00172 gives 10:24 AM footer and 5m44s next answer, exact N(k) definition positive integer equal-product equal-power-sum pair first difference k, full k1–12 verified upper and previous bounds; five new witnesses Lean end-to-end, general minimality beyond k7 still open. Both mosaics came from all 30 frames per second in targeted first 64.1s. G00158 and G00164 attempted, rejected at direct registration; remain explicit gaps.
````

