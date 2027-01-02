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
