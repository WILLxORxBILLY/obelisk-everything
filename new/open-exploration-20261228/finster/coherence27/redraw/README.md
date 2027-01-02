# 176 · One future price bit needs full linear memory forever under independent redraw

[Peer redraw theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9726b365639560f33ba98d048daaf9393ee80b57/new/joint-acquisition-frontier/CHARGED-REDRAW-DYNAMICS-20270102.md) · [Actual charged bank, 164](../../resolve26/charged/README.md) · [Complete rounds and the price test, 165](../../resolve26/round/README.md) · [Shared frame contrast, 162](../../advance25/Reuse.md) · [Algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/algorithm-20261223/ALGORITHM.md#41-the-protocol)

## 1. What is forced

Use the 120 charged grades of the original eight. The F18 actor i sends a target j to $T_i j=j+B(i,j)i$ over the binary field. Count the silent case as target retained. For strictly positive real weights x normalize $p=x/\sum x$ and at each step draw actor and target independently from the current law, so
$$
 F(p)_w=\sum_i p_i p_{T_i w}.
$$
For the output after r rounds, condition on sensitive grades with even fivefold sign, read the 16 possible sign labels of 164 and denote their conditional probability by $\pi_r$. As in 165, two **fresh** conditional draws give the normalized D price above W at $\kappa=7/172$,
$$
 \Delta_r=10\|\pi_r-\mathbf1/16\|^2 .
$$
The decision is the single bit $\Delta_r=0$. It asks whether the two prices are equal. It does not assume unrestricted optimality of either.

**Theorem 1.** The minimum number of real linear readings of the initial x determining this bit is as follows. The reader and decoder may depend on r, but the linear map is fixed before seeing x. The decoder can be arbitrary. Even restriction to an arbitrarily small open neighborhood of a uniform positive input preserves the lower bounds.

| Input contract | r=0 | r=1 | **Every finite r ≥ 2** |
|---|---:|---:|---:|
| Positive weights, no given total | 15 | 111 | 120 |
| Probability or total supplied free | 15 | 111 | 119 |

Thus the linear memory cost **stays saturated** in spite of geometric convergence. The limiting law from every positive input is uniform by the peer contraction argument, so the limiting bit needs zero readings. For complete hit rounds omitting silence, 165 gave 15, 89, 120 for the first three columns at r=0,1,2 with no free total. The new 111 uses silence. Even the map on a single pulse differs. Starting with one copy of every grade and t additional copies of mask 1 or 104, all 64 current sensitive counts agree. After one redraw the unnormalized output is
$$
 120\mathbf1+t(64I+A+\mathbf1\mathbf1^t)e_i+t^2 e_i .
$$
Mask 104 leaves the even samples uniform. Mask 1 creates conditional first-sign mean $-t/(240+3t)$ and breaks equality. The bias cannot exceed $1/3$ in magnitude here, whereas 165's complete-round bias approaches one.

**Theorem 2.** For the actual equal eight-port input, $\Delta_r$ is strictly decreasing, **never zero** at any finite r, and
$$
 \Delta_r=A_0(9/25)^r+A_1(3/10)^r+A_2(1/4)^r+O((27/125)^r)
$$
with $7.695872<A_0<7.695873$, $-2.336500<A_1<-2.336498$, $6.763970<A_2<6.763971$. For the separate fixed-triple action measurement of 165, using all sensitive grades, the iid right derivative is negative initially and positive after **every** positive number of redraw rounds. Sharing the frame instead gives $-1/40$ throughout under that measurement. These are statements about specified conditional experiments. The location of a global multiplier transition is a different unknown.

## 2. What is supplied

The eight initial grades, quadratic refinement, sign convention, repeated independent redraw, real input domain, accessible comparisons, Clifford representation, and spectral action are the hypotheses of different steps. No intrinsic choice law or physical sampling follows from the comparison table. Full support is used for the linear memory theorem. The distinct eight-port test uses a fixed starting law, for which the equality decision itself is constant. A tree of redraws has two independent subtrees, even if a previous level contains many duplicates. Feeding one realized sample to both inputs gives $T_i i=i$ and no relaxation. Fair birth order need not implement either process.

## 3. Minimal repair by a two-variable certificate

Put $A_{ij}=B(i,j)$, $u=\mathbf1/120$. Let H be the 32 signed observation rows of 165 including the sensitive indicator. In bit-mask order $Y_j=(H_j+H_{31-j})/2$ for $0\le j<16$ and $K=Y_{1:}$ consists of the fifteen nonconstant parity-restricted rows. The decision is exactly $K F^r(p)=0$. The code [rebuilds](common.py) $A,H,Y$ and all 120 turns. It checks $A^2=32I+4A+24\mathbf1\mathbf1^t$. On the centered subspace write
$$
 S=DF_u=(64I+A)/120,\quad P_0=(30(A+4I)-15\mathbf1\mathbf1^t)/360,
 \qquad P_1=I-\mathbf1\mathbf1^t/120-P_0 .
$$
The $P_i$ are orthogonal projections, $\lambda_0=s=3/5,\lambda_1=f=1/2$ their rates. Extend centered maps by annihilating constants. Write $\mathcal B$ for the symmetric bilinear polarization of F. On centered inputs its values are centered since $\mathbf1^t F(v)=(\mathbf1^t v)^2$. We have $F(u+v)=u+Sv+\mathcal B(v,v)$.

### Exact jets at all horizons

Use independent formal variables $X=s^r,\ y=(f/s)^r$. The degree-one, two and three Taylor terms of $(F^r(u+v)-u)/s^r$ are
$$
 Mv=(P_0+yP_1)v,\qquad
 H_2(v)=\sum_{a,b,c} h_{abc}\,P_c\mathcal B(P_a v,P_b v),
$$
$$
 H_3(v)=2\sum_{a,b,c,d,l} k_{abcdl}\,P_l\mathcal B(P_a v,P_d\mathcal B(P_b v,P_c v))
$$
with all indices 0 or 1 and
$$
 h_{abc}=\frac{y^c-X y^{a+b}}{\lambda_c-\lambda_a\lambda_b},\qquad
 k_{abcdl}=\frac{h_{adl}-(y^l-X^2 y^{a+b+c})/(\lambda_l-\lambda_a\lambda_b\lambda_c)}
 {\lambda_d-\lambda_b\lambda_c}.
$$
Indeed an insertion of two linear terms at step j acquires the factor $\lambda_c^{r-1-j}(\lambda_a\lambda_b)^j/s^r$. Summing gives h. For the cubic term substitute the resulting inner sum of length j, multiply by $\lambda_a^j$, propagate with $\lambda_l^{r-1-j}$ and sum the two resulting geometric progressions. All denominators are nonzero and also units modulo 1000003. No infinite series approximation is being used for a finite jet.

Write $L=K M$, $G=(3/32)P_0 K^t$. Then $LG=I$ since $K P_0 K^t=(32/3)I$. For each of eleven sample columns z used by [verify.py](verify.py), set
$$
 v=z-u(\mathbf1^t z)-G Lz,\qquad h=K H_2(v),\qquad w=-G h .
$$
Then $Lv=0$. The implicit function theorem applied in the fifteen directions G gives an exact positive probability curve
$$
 c(\epsilon)=u+\epsilon v+\epsilon^2 w+O(\epsilon^3),\qquad K F^r(c(\epsilon))=0 .
$$
The order-two coefficient follows by solving $Lw+h=0$ in the image of G. Sample j has entries $1+((i+7+13j)^{2+(j\bmod3)}\bmod101)$, with $i=0,\ldots,119$ in increasing mask order and $j=0,\ldots,10$.

If a linear memory forgets a direction b, then through each such point all sufficiently small displacements along b remain ties. Differentiating the normalized input means acting on $b-(\mathbf1^t b)c(\epsilon)$. Thus b annihilates the following stack of rows obtained at orders zero, one and two,
$$
 L,\qquad K DH_2(v),\qquad K DH_2(w)+K DH_3(v)-h\mathbf1^t .
$$
Here the last subtraction uses $Lw+K DH_2(v)v=-h+2h=h$. This correction matters when the total is not given. The same test at any positive scalar multiple of u works by homogeneity. With a free total one restricts b to the centered subspace.

### Why this is a finite proof for infinitely many decisions

The stacked matrix has degree at most two in X and six in y. Indeed h has bidegree at most $(1,4)$, v at most $(0,1)$, and $k_{abcdl}$ at most $(2,3)$. Select 120 independent rows at $(0,0)$ using modular elimination. The rational matrix J of this minor there has inverse with every entry smaller than 27 in absolute value by exact rational inversion. For each r from 2 through 349 the same minor is invertible modulo 1000003 by [the finite ledger](minor.csv). The replay builds its coefficients on the $3\times7$ integer grid starting at zero via exact interpolation and checks against direct evaluations. For r=0,1 the full stacks have modular ranks 15 and 111. Adding the all-ones row raises both by one.

For the infinite tail use the sum over polynomial coefficients of the Euclidean operator norms of multilinear maps. Products and substitutions are bounded by multiplying these sums. We have $\|K\|<6$, $\|G\|\le1$, $\|M\|_\Sigma\le2$, $\|\mathcal B\|\le\sqrt{120}<11$ by the triangle inequality on the sum of permutations. Each $\|v\|_\Sigma<20000$ since $\|z\|\le1200$. Each h coefficient function $h_{abc}$ has sum of absolute coefficients at most 15 and each k at most $(15+8)8$, by the displayed denominators. Thus the bilinear and trilinear coefficient sums are bounded by $8\cdot15\cdot11<1500$ and $2\cdot32\cdot23\cdot8\cdot11^2<2\cdot10^6$. Both h and w have norm sums at most $3.6\cdot10^{12}$. Every entry of the stack has coefficient sum below $10^{17}$ since the last row block is bounded by
$$
 6\cdot 2\cdot1500\cdot3.6\cdot10^{12}
 +6\cdot3\cdot2\cdot10^6(2\cdot10^4)^2
 +11\cdot3.6\cdot10^{12}.
$$
Every nonconstant monomial is at most $(5/6)^r$ on the actual sequence. Hence the infinity norm of the product of $J^{-1}$ with the perturbation is at most $120^2\cdot27\cdot10^{17}(5/6)^{350}<1$ for all remaining r. The Neumann criterion proves invertibility.

The matching upper bounds are immediate except at r=1. Stack $K DF_{e_i}$ over the 120 coordinate vectors. Its integer rank is 111 by exact elimination. The kernel annihilates $K DF_x$ for every x by linearity, so a row basis determines $K F(x)$, which can be tested without normalizing. On the simplex the augmented ranks above prove no further reduction beyond removing the known total at full rank.

**An integer consequence.** If a summary of strictly positive integer counts must accept arbitrary additional nonnegative counts and then give the *exact price value* at any one fixed $r\ge2$, it must be injective. Otherwise the difference b of two colliding tables would preserve price on each adjacent pair of the chain $\lfloor Np\rfloor+j b$ up to $j=\lfloor N t\rfloor$ for a short interior segment from p to $p+t b$. Every link has the same added context on the two colliding inputs once N is large. Homogeneity and continuity imply price constancy on the real segment in the limit, contradicting Theorem 1. On inputs in $\{1,\ldots,m\}^{120}$ this requires exactly $\lceil120\log_2 m\rceil$ fixed bits before additions, attainable by mixed-radix encoding. This argument uses equality of real prices, since equality of Boolean decisions does not pass to a limit at the tie surface.

## 4. Actual eight-port proof and cost

[trajectory.py](trajectory.py) starts with $1/8$ on each of the original eight. It keeps integer lower coordinates on denominator $N=2^{320}$, applying the ordered-pair polynomial and flooring once per coordinate per round. The polynomial has nonnegative coefficients. Its total is the square of the previous total. Thus the lower vector $\hat p_j$ is componentwise valid and its exact deficit $\epsilon=1-\sum\hat p_j$ bounds its entire one-norm error, at most $120(2^j-1)/N$ by induction. The first four populations agree with the peer exact counts. For the 16-label comparison, $a=Y_0p$ is the acceptance mass and Parseval gives
$$
 \Delta=\frac58\frac{\|Kp\|^2}{a^2}.
$$
The error in $Kp$ is at most $\sqrt{15}\epsilon$ since the entries of K have modulus at most one. The fixed-triple iid derivative, by the independent-product formula of 165, is
$$
 \frac{3}{1072}\left[\frac{47}{30}-3\sum_{j=1,2,4}\mu_j^2
 -\tfrac12\sum_{j=3,5,6}\mu_j^2\right],\qquad \mu_j=H_j p/(H_0 p).
$$
Every numerator and denominator is bounded separately by the same one-norm error. The script encloses norms using integer square roots and verifies all the strict inequalities through n=80. On the first redraw $\Delta$ drops from $35/8$ to $305/216$.

Set $z_j=p_j-u$. From the verified $\|z_n\|\le s^n$ and $\|P_1z_n\|\le 10^{-4}s^n$, put $q_*=61/100$. Since $s+11s^n<q_*$,
$$
 \|z_{n+j}\|\le s^n q_*^j,\qquad
 \|P_i z_{n+j}-\lambda_i^j P_i z_n\|
 \le \lambda_i^j\frac{11s^{2n}}{\lambda_i-q_*^2} .
$$
The first estimate follows by induction and the second by summing the propagated quadratic errors. Consequently $\lambda_i^{-r} K P_i z_r$ has a limit $U_i$ by absolute convergence, differing from $\lambda_i^{-n} K P_i\hat p_n$ by at most
$$
 6\lambda_i^{-n}(\epsilon+11s^{2n}/(\lambda_i-q_*^2)) <10^{-8}
$$
for both modes. The bound holds for **every** later partial sum as well. The first approximate vector has norm between $.93574$ and $.93575$. The second mode, if divided by $s^r$ instead, has norm below $.0006+10^{-8}$ after applying K. Thus $.93s^r<\|Kp_r\|<.94s^r$ and $|a-4/15|\le6s^n<10^{-4}$ thereafter. It follows that $7s^{2r}<\Delta_r<8s^{2r}$, giving strict decrease since $8s^2<7$. Each fixed-triple bias is bounded by $8s^n/(8/15-8s^n)$, preserving positive derivative.

The same estimates give $z_r=O(s^r)$ since $f<s$. Summing the tail from r with this sharper bound gives $K p_r=s^rU_0+f^rU_1+O(s^{2r})$. Since $a=4/15+O(s^r)$, the three coefficients in Theorem 2 are
$$
 \frac58(15/4)^2\left(\|U_0\|^2,2U_0^t U_1,\|U_1\|^2\right).
$$
All coefficient brackets in [the log](trajectory.log) are rational outward bounds. The rounded [plotting table](trajectory.csv) is not used to establish the signs.

### Preparation, acquisition and computational cost

* Given exact counts, one vector update has 14,400 ordered input contributions, 6,720 hits. The preparation of the 120 distinct grades is the 112 successful productions of 164 given the eight. Counts, acquisition and controller memory remain separate charges. With b-bit inputs through r updates unreduced counts have $O(2^r(b+\log 120))$ bits. Fixed-dimensional table arithmetic takes a constant number of integer products per step with these growing widths. Truncated coordinates give certified approximate responses with $O(r+\log(1/\epsilon))$ bits per entry for absolute law error $\epsilon$, by the deficit bound with sufficient initial precision. Exact equality is not a bounded-tolerance question.
* In the literal full-tree sampler one raw level-r draw uses $2^r$ independent base selections and $2^r-1$ turn requests, including self and silent requests. Its expected number of changed targets is $\sum_{j<r}2^{r-1-j}p_j^t A p_j$. Under independent rejection for the even sensitive event, divide all these counts by $a_r$ per accepted draw by the geometric restart identity. Two independent accepted draws double the expected costs. This is the price of a specified sampler. Tabulation of the final law trades the tree for prior arithmetic, storage and access to fresh random bits. No sampler optimality is inferred.
* With **only** iid accepted sign labels as observations, no fixed sample size can distinguish exact tie uniformly from all nonzero gaps with error $<1/2$. For a promised gap at least $\eta$ and fixed $0<\epsilon<1/2$, the sharp order is $\Theta_\epsilon(1/\eta)$ accepted samples for any fixed horizon. Indeed every sufficiently small positive gap occurs since L has full row rank on the centered subspace at u. Against the uniform null the one-sample chi-squared divergence at gap $\eta$ is $8\eta/5$. Tensorization and Cauchy require $(1+8\eta/5)^k\ge 1+4(1-2\epsilon)^2$ at k samples. Conversely the empirical vector has mean squared error at most $1/k$, so thresholding its Euclidean distance to uniform at $\sqrt{\eta/40}$ works for $k\ge40/(\epsilon\eta)$ by Markov. This uses fixed alphabet size and independent draws. These are classical statistical estimates. They do not concern coherent preparation or measurement.

### Replay and audit boundary

Run in this directory with Python, NumPy and python-flint, assertions on. Compare the two stdout logs and the regenerated CSVs to the release. Intermediate modular products use FLINT or explicitly reduced integer arrays. The largest grid interpolation dot products on signed 64-bit arrays sum only 21 products of residues below 1000003. The trajectory uses Python integers and rational arithmetic, converting to binary floating point solely for the plotting rows.

~~~sh
python3 -B verify.py > mine
cmp mine verify.log
python3 -B trajectory.py > pathlog
cmp pathlog trajectory.log
~~~

The linear information method follows 165. The peer redraw proof supplied the exact transition and local rates. This pass uses the two-rate jet polynomial to go beyond any fixed horizon, and a separate positive integer enclosure to certify the observed trajectory. The implicit-function, convergence and sampling arguments are written proofs. Linear statistics are real coordinates. This does not establish a bit lower bound on unrestricted nonlinear encoding of a real vector. The binary labels alone do not guarantee that a comparison refers to the same external bearer on two successive visits.
