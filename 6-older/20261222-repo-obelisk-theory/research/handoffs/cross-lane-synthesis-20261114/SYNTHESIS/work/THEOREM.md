# The order-kernel theorem: finite-resolution stochastic prediction at an interface

*Agent-written, 2026-11-14, cross-lane synthesis session. Candidate mathematics. Nothing here is adopted, no law
of either field or of the boundary is chosen, and no word of Will's is given a meaning. The particle systems
below are mathematical test models carrying the transport laws already studied in #226; they are not proposed
as the dynamics of the interior field, the exterior field or the boundary.*

Status tags: **Proved** (complete proof below), **Proved, cited** (uses a published result named in place),
**Computed** (floating point, scripts in `scripts/`, no proof), **Open**.

---

## 0. Setting

**(S1) One-particle law.** A continuous-time Markov chain $X_t$ on a finite set $V$ of cells, with rates
$q(x,y)\ge 0$. An observed set $O\subset V$. The response of a cell is
$$y_t(x)=\mathbb P_x(X_t\in O),\qquad t\ge 0 .$$
In #226's notation $y_t(x)$ is "the outside's amount at time $t$ from a unit amount at $x$"; the family
$\{y_t\}_{t\ge0}$ is the transpose of the finite-horizon observability map $h\mapsto (Pe^{tL}h)_{t}$ of the
mission, for the scalar observation $P=\mathbf 1_O$.

**(S2) Order.** A depth function $d:V\to\{d_{\min},\dots,d_{\max}\}$ with level sets $V_k$.
- **(Ord)** For every $t\ge 0$, $y_t(x)$ depends on $x$ only through $d(x)$ and is non-decreasing in $d$.
- **(Ord+)** The depth process $d(X_t)$ is, from every starting cell, a Markov birth–death chain on the depths
  (its law depends only on the starting depth; moves change depth by one), and $O=\{d\ge 1\}$.

(Ord+) implies (Ord): two copies started at depths $k\le k'$, run independently until they meet and together
afterwards, never cross (one step at a time, no simultaneous jumps in continuous time), so
$\mathbb P_k(D_t\ge1)\le\mathbb P_{k'}(D_t\ge1)$. This is the proof of #226 part 3, F3 (a). (Ord+) holds for every
*depth-uniform law of links* of #226 part 2 (the laws whose depth projection closes, I3), with
$d=i-j$, on boards of every size; it also holds for every birth–death column with depth-dependent rates.

**(S3) Particles.** Configurations $\eta\in\mathbb N^V$. Two dynamics:
- **(IW)** independent walkers, each with the law (S1), any rates;
- **(SE)** symmetric exclusion, $\eta\in\{0,1\}^V$, rates $q(x,y)=q(y,x)$.

Both have *linear one-point duality*: $\mathbb E[\eta_t(x)\mid\eta_0]=\sum_z\eta_0(z)\,\mathbb P_z(X_t=x)$
(IW: linearity of expectation; SE: Spitzer 1970, Liggett 1985 ch. VIII). Hence, for the observed count
$Y_t=\eta_t(O)$,
$$m_t(\eta):=\mathbb E[Y_t\mid \eta_0=\eta]=\sum_x \eta(x)\,y_t(x). \tag{0.1}$$

**(S4) The law at the conditioning time.** $\eta$ is random with law $\mu$. Write
$\rho_x=\mathbb E\eta(x)$, $\chi_x=\operatorname{Var}\eta(x)$, $X=\sum_x\chi_x$, $\bar N=\sum_x\rho_x$, and
$\chi(A)=\sum_{x\in A}\chi_x$, $\rho(A)$ likewise.
- **(NC)** $\operatorname{Cov}(\eta(x),\eta(y))\le 0$ for $x\ne y$.

(NC) and $\chi_x\le\rho_x$ hold for: product Bernoulli or Poisson laws; IW started from any deterministic
configuration, at every later time ($\eta_t=\sum_i e_{X_i(t)}$ with independent $X_i$, so
$\operatorname{Cov}=-\sum_i p_i(x)p_i(y)$); SE started from any deterministic or product configuration, at every
later time (**Proved, cited**: negative correlation of SSEP, Liggett 1985 ch. VIII (the first version cited "Liggett 1977" from memory, unverified); preservation of the strong Rayleigh
property, Borcea–Brändén–Liggett 2009). Checked exactly on a 7-site SSEP in `scripts/check_particles.py` (A).

**Block counts.** A *block partition* cuts the depths into consecutive intervals $B_1<B_2<\dots<B_{r'}$. The
statistic is $M(\eta)=(n_{B_1}(\eta),\dots,n_{B_{r'}}(\eta))$, the number of particles in each block; equivalently
the cut counts $C_c(\eta)=\#\{\text{particles at depth}\ge c\}$ at the block starts (the lowest of which is the total).
Block counts are physical, non-negative counts of the configuration, the occupation numbers of a coarser board. The
blocks of (1.1) and (c) are chosen from the depth profiles of $\chi$ and $\rho$ only, never from the transport law;
the blocks of (b) also use the time weights $\tau_j$, which depend on the law and the horizon.
(The counts at the block *tops* also satisfy (1.1) by the same proof; `scripts/check_theorem1_exact.py` checks both.)

**Fluctuation units.** Counts divided by $\sqrt{\bar N}$, the scale of the fluctuations of $Y_t$.

---

## 1. Statements

**Theorem 1 (order-kernel sufficiency). Proved.** Assume (S1)–(S4), (Ord) and (NC). For every $r\ge1$ there
is a partition into at most $r$ blocks, determined by the depth profile of $\chi$ alone (the greedy rule of §2), whose block
counts $M$ satisfy, for **every** $t\ge 0$,
$$\mathbb E\big[(m_t(\eta)-\mathbb E[m_t(\eta)\mid M(\eta)])^2\big]\;\le\;\max_i\chi(B_i^-)\;\le\;\frac{X}{r}. \tag{1.1}$$
(a) The bound does not depend on the number of cells or bands, the rates, their depth dependence, the time
$t$ (including $t\to\infty$), or how many cells share a depth (cone, cylinder, board). In counts it grows with the
particle number through $X$; in fluctuation units the right side is $X/(\bar N r)$, which is $\le 1/r$ whenever
$\chi_x\le\rho_x$ (true for all the laws named in (S4); false for over-dispersed laws).

(b) *(time-integrated form; corrected after review)* With at most $r$ blocks chosen from $(\tau,\chi)$ as in §2 and
$M$ the **cut counts at the block tops**,
$\mathbb E\int_0^T (m_t-\mathbb E[m_t\mid M])^2\,dt\le \tau(V)X/r$, where
$\tau(V)=\int_0^T y_t(d_{\max})\,dt\le T$. With the block counts instead the bound is $3\tau(V)X/r$; the first version
of this statement claimed $\tau(V)X/r$ for block counts, which is false (review finding 1: exact counterexample at
$1.49\,\tau(V)X/r$, $r=32$; `scripts/check_b_corrected.py`).

(c) *(full conditional law, IW)* Assume (Ord+) and (IW). With at most $3r$ blocks (the blocks of (1.1) refined by
blocks of the mean profile $\rho$, §2), for every finite set of times $0\le t_1<\dots<t_L$, with $W_2$ the
Wasserstein distance on $\mathbb R^L$:
$$\mathbb E\,W_2^2\Big(\operatorname{Law}\big((Y_{t_\ell})_\ell\mid\eta\big),\ \operatorname{Law}\big((Y_{t_\ell})_\ell\mid M(\eta)\big)\Big)\ \le\ \sum_{\ell=1}^L\Big(\max_B \mathbb E[n_B]^{\ast}+2\,\mathbb E\operatorname{Var}(m_{t_\ell}\mid M)\Big)\ \le\ L\,\frac{2\bar N+2X}{r}, \tag{1.2}$$
using up to $3r$ block counts for a bound written in $r$. If moreover $\chi_x\le\rho_x$ (true for the laws named in
(S4)), then in fluctuation units $\mathbb E W_2^2\le 4L/r$; without it the fluctuation-unit form fails (review
finding 2: occupations in $\{0,20\}$ give $5>4$). Here $n_B$ is the number of particles in block $B$ and
$\max^\ast$ runs over blocks spanning more than one depth (single-depth blocks cost nothing).

(c′) *(any law)* Without (NC), the first inequality of (1.2) still holds for every law $\mu$:
the only way coarse cut counts can fail to predict the future law is through
$\mathbb E\operatorname{Var}(m_t\mid M)$, the conditional variance of the hidden-to-observed mean response.

**Theorem 2 (order is needed). Proved (Gaussian fluctuation model with uncorrelated fluctuations, equivalently
linear decoders under a product law).** For every $m\ge 2$ and $\delta>0$ there is a conservative finite chain with
an observed set $O$ (the *binary-delay chain* with $s$ substeps per slot, $s$ large enough, §3), no depth order
satisfying (Ord), $2^m$ start cells each of variance $\chi=1/4$ ($X=2^{m-2}$), and times $t_0,\dots,t_{m-1}$, such
that for every $r$ linear statistics $M$ of the fluctuation and every decoder, in that model,
$$\max_{i<m}\mathbb E\operatorname{Var}(m_{t_i}\mid M)\ \ge\ \frac{m-r}{4m}\,X-\delta\qquad(1\le r\le m).$$
The inequality without $\delta$ is exact in the limit of sharp slots; at $s=20000$ the slot matrix is within $10^{-6}$
of that limit (Computed). At fluctuation accuracy
$X/16$ this needs $r\ge 3m/4$ statistics, growing like $\log_2$ of the number of start cells, while under (Ord)
Theorem 1 gives $r=16$ for every size. At $m\ge 17$ the lower bound exceeds the value $X/r$ that Theorem 1 would give
if order held.

**Theorem 3 (the rate $1/r$ is sharp). Proved (Gaussian model with uncorrelated fluctuations, equivalently linear
decoders under a product law).** For the sharp front
$y_t(x)=\mathbf 1\{x>vt\}$ on depths $1..K$ with $\chi\equiv1$ (the limit of pure transport toward the surface,
a limit of chains satisfying (Ord+)), every $r$ linear statistics and every decoder satisfy
$$\sup_{t}\ \mathbb E\operatorname{Var}(m_t\mid M)\ \ge\ \frac vK\int_0^{K/v}\mathbb E\operatorname{Var}(m_t\mid M)\,dt\ \ge\ \frac{(2K+1)^2}{4\pi^2K}\Big(\frac1{r+\frac12}-\frac1{K+\frac12}\Big)\ \approx\ \frac{X}{\pi^2(r+\frac12)} .$$
So, over linear statistics in that model and for some law of the class of Theorem 1,
$\inf_M\sup_t\mathbb E\operatorname{Var}(m_t\mid M)=\Theta(X/r)$, with constants between $r/(\pi^2(r+\frac12))\ge
2/(3\pi^2)$ and $1$ (asymptotically in $K$). For negatively correlated laws of the class (walkers from deterministic
starts, SSEP) $X$ can overstate the error badly (review finding 3: one walker per pair of depths has error $\le1/4$
with no statistics at all), so Theorem 3 is a statement about product laws, not about every law of the class.
(The sharp-front rate itself is the known $N^{-1/2}$ Kolmogorov width of linear transport; see `LITERATURE.md`.)

**Proposition 4 (where the geometry of the observation enters). Proved.**
(i) *Pooling.* If cells at equal depth have equal responses (depth-uniform laws on any graded geometry: #226's
board, a cone, a cylinder), Theorem 1 holds with the pooled profile $\chi(V_k)$; two geometries with the same law
differ only through $X$ and the profile, not through the bound.
(ii) *Monotone width.* If $V$ is the disjoint union of $w$ sets $V^{(1)},\dots,V^{(w)}$, each carrying its own
depth order satisfying (Ord), then with $r_c\ge1$ blocks in part $c$ ($\sum r_c=r$)
$\mathbb E\operatorname{Var}(m_t\mid M)\le\sum_c X_c/r_c$. With whole numbers
$r_c=\lceil (r-w)\sqrt{X_c}/\sum_{c'}\sqrt{X_{c'}}\rceil$ this is at most $(\sum_c\sqrt{X_c})^2/(r-w)\le wX/(r-w)$ for
$r>w$ (corrected after review finding 5: the first version wrote $/r$, which whole numbers cannot always reach).
(iii) *Boundaries of the observed set.* If $O$ is a union of $k$ intervals of the depth order (so that
$\mathbf 1_O$ is a signed sum of $k_\partial\le 2k$ up-set indicators) and each up-set response satisfies (Ord)
(true for every up-set when the depth process is a birth–death chain, by the coupling of (Ord+)),
then $\mathbb E\operatorname{Var}(m_t\mid M)\le k_\partial^2\,X/r$.

**Proposition 5 (obstruction to a common exclusion model). Proved.** For exclusion with rates $q$ on any finite
graph, $L\eta_x$ is an affine function of $\eta$ for every $x$ if and only if $q(x,y)=q(y,x)$ for all $x\ne y$.
Hence the stochastic results of Investigations X–XI, which rest on SSEP's closed linear one-point law, cannot be
carried to #226's directed laws (toward $a$, away $b$, $a\ne b$) inside exclusion. Independent walkers carry every
law of #226 with (0.1) intact. (The first version called them "the smallest" such model; that was not proved and is
withdrawn: other systems with linear one-point duality exist, e.g. Liggett's linear systems.)

**Proposition 6 (two limits). Computed; the uniform bound Proved.**
(i) *Refinement of a fixed column* $[0,1]$ with drift $V$ and diffusivity $D$ held fixed (lattice rates
$D/h^2\pm V/(2h)$, $\chi=h$ per site): successive refinements $N=50,\dots,800$ give relative errors that agree to
better than 1% at $r=4$ (to about $10^{-6}$ absolute), at $V/D=50$; at $V/D=500$ the two finest agree to three
digits (`check_limits.py` (P), (P′)). Convergence to a continuum operator is expected but neither computed nor
proved, and the dependence on $V/D$ alone was not tested (no two runs share a Péclet number at different $V$).
(ii) *Extension at fixed microscopic rates* (horizon proportional to the depth): the relative errors increase
with the depth, in the direction of the sharp-front envelope $\frac1{\pi^2}\sum_{k>r}(k-\frac12)^{-2}\approx\frac1{\pi^2 r}$
(an approach seen at small $r$; at $r=16$, $N=1024$ the value is still 60 times below it), and never exceed the bound
$1/r$ of Theorem 1 (b) (`check_limits.py` (E)). #226's reading of refinement with all
rates proportional to $n$ is case (ii) after a change of time: the physical diffusivity goes to zero.

---

## 2. Proofs

**Lemma A (cumulative representation).** Under (Ord), writing $y_t(k)$ for the common value on $V_k$ (depth levels
are taken non-empty; empty levels are dropped from the depth range),
$$y_t(k)=\sum_{j\le k}w_{t,j},\quad w_{t,d_{\min}}=y_t(d_{\min}),\ w_{t,j}=y_t(j)-y_t(j-1)\ge0,\quad \sum_j w_{t,j}=y_t(d_{\max})\le 1,$$
and therefore, from (0.1), $m_t(\eta)=\sum_j w_{t,j}\,C_j(\eta)$. *Proof.* Telescoping; the increments are
non-negative by (Ord) and sum to $y_t(d_{\max})\in[0,1]$. Exchange the sums over $x$ and $j$. ∎

This is the structure the mission asked for: the hidden-to-observed map factors as
*(sub-stochastic mixing in $j$)* $\circ$ *(cumulative counts)*. It is #226's F3 (a), read as a statement about
configurations instead of amounts.

**Greedy blocks.** Given non-negative weights $a_j$ on the depths (in increasing order) and $r\ge1$, put
$s=\sum_j a_j/r$. Walk up the depths accumulating $a_j$ into the current block while the accumulated mass stays
$\le s$; the first depth whose addition would exceed $s$ (or the last depth) becomes the block's *top* $b$, and a
new block starts above it. Write $B^-$ for a block without its top. Then $a(B^-)\le s$ for every block, and the
number of blocks is at most $r$: every block except the last has $a(B)>s$, so there are fewer than
$\sum a/s=r$ of them.

**Proof of Theorem 1, (1.1).** Take $a_j=\chi(V_j)$ and greedy blocks; $M$ = their counts. For a depth $j$ let
$\alpha(j)$ be the start of its block and $W_j=C_{\alpha(j)}-C_j$, the number of particles at depths in
$[\alpha(j),j)$. Since $j\le$ the top of its block, $[\alpha(j),j)\subseteq B^-$. $C_{\alpha(j)}$ is a function of $M$
(a sum of block counts). Define the predictor
$$\hat m_t=\sum_j w_{t,j}\big(C_{\alpha(j)}-\mathbb E W_j\big),$$
a function of $M$. By Lemma A, $m_t-\hat m_t=-\sum_j w_{t,j}(W_j-\mathbb EW_j)$. By Cauchy–Schwarz with the
non-negative weights $w_{t,j}$ of total at most 1,
$$\mathbb E(m_t-\hat m_t)^2\le\Big(\sum_j w_{t,j}\Big)\sum_j w_{t,j}\operatorname{Var}(W_j)\le\max_j\operatorname{Var}(W_j).$$
$W_j$ is a sum of $\eta(x)$ with coefficients $1$, so by (NC)
$\operatorname{Var}(W_j)\le\sum_{x:\,d(x)\in[\alpha(j),j)}\chi_x\le\chi(B^-)\le X/r$. Finally the conditional
expectation is the best predictor in mean square, so
$\mathbb E(m_t-\mathbb E[m_t\mid M])^2\le\mathbb E(m_t-\hat m_t)^2$. Nothing used depends on $t$. (With the counts at
the block tops $b(j)$ instead, use $Z_j=C_j-C_{b(j)}$, the count in $[j,b(j))\subseteq B^-$; the same lines apply.) ∎

**Proof of (b).** Set $\tau_j=\int_0^Tw_{t,j}\,dt$, so $\sum_j\tau_j=\tau(V)$. Use the top-count predictor
$\hat m_t=\sum_jw_{t,j}(C_{b(j)}+\mathbb EZ_j)$, $Z_j=C_j-C_{b(j)}$ = the count in $[j,b(j))$, which is empty for
$j=b(j)$ and contained in $B^-$ otherwise. Integrating the Cauchy–Schwarz step,
$\mathbb E\int_0^T(m_t-\hat m_t)^2dt\le\sum_j\tau_j\operatorname{Var}Z_j\le\sum_i\tau(B_i^-)\chi(B_i^-)$, because only
the depths of $B_i^-$ carry a non-zero $Z_j$. Take greedy blocks for $a_j=\lambda\tau_j+\chi(V_j)/\lambda$ with
$\lambda=\sqrt{X/\tau(V)}$: then $\sqrt{\tau(B^-)\chi(B^-)}\le a(B^-)/2\le\sum a/(2r)=\sqrt{\tau(V)X}/r$, and the
sum over at most $r$ blocks is $\le r\cdot\tau(V)X/r^2$. ∎ *With block counts* (the start-count predictor of (1.1),
$W_j$ = the count in $[\alpha(j),j)$), the top depth $b_i$ of each block also carries $\operatorname{Var}W_{b_i}\le\chi(B_i^-)$,
so the sum gains $\sum_i\tau_{b_i}\chi(B_i^-)\le\tau(V)\max_i\chi(B_i^-)\le2\tau(V)X/r$ (as
$\chi(B^-)\le\lambda a(B^-)\le2X/r$), giving $3\tau(V)X/r$. The first version of this proof wrote the block-count
sum as $\sum_i\tau(B_i^-)\chi(B_i^-)$; that index error (review finding 1) is what made the first statement of (b) false. (This also gives $\sigma_{r+1}\le\sqrt{\tau(V)X}/r$ for the singular values of the
operator $g\mapsto(\sum_x y_t(x)\sqrt{\chi_x}g_x)_{t\in[0,T]}$ into $L^2[0,T]$, by using the same blocks as a
rank-$r$ approximation, here through the top-cut approximation and the operator norm, a maximum over blocks;
`check_one_over_r.py`, whose predictor is the top-cut one.)

**Proof of (c), (c′).** *Blocks.* Refine the blocks of (1.1) by a second partition built from $\rho$: walk up the
depths; a depth with $\rho(V_k)>\bar N/r$ ("heavy") is a block of its own; otherwise accumulate greedily with
threshold $\bar N/r$. Each non-singleton block of this partition has $\mathbb E n_B\le 2\bar N/r$ (its part below the
top is at most $\bar N/r$ and its top is not heavy); it has at most $2r$ blocks; the common refinement with the
$\chi$-blocks has at most $3r$ blocks, and refining can only lower $\mathbb E\operatorname{Var}(m_t\mid M)$ (law of
total variance). Let $M$ be the counts of all blocks of the refinement. Every top of a $\chi$-block is the top of a refined block,
and every refined block lies inside one $\chi$-block, so the bound (1.1) holds for the refined $M$ as well.

*Convexity.* $\operatorname{Law}(Y\mid M(\eta))=\int\operatorname{Law}(Y\mid\eta')\,\mu(d\eta'\mid M(\eta))$ by the tower
property (the future depends on $\eta$ only, and $M$ is a function of $\eta$), and $W_2^2$ is convex in each argument, so
$W_2^2(\operatorname{Law}(Y\mid\eta),\operatorname{Law}(Y\mid M(\eta)))\le\int W_2^2(\operatorname{Law}(Y\mid\eta),\operatorname{Law}(Y\mid\eta'))\,\mu(d\eta'\mid M(\eta))$.

*Coupling for $\eta,\eta'$ with equal block counts.* In each block list the particles of $\eta$ by depth,
$x_1\le\dots\le x_{n_B}$, and those of $\eta'$, $x'_1\le\dots\le x'_{n_B}$; pair $x_i$ with $x'_i$. Run each pair's
depth processes with the order-preserving coupling of (Ord+), different pairs independently (this is a valid
coupling of the two IW systems because IW particles are independent). For a pair with $x\le x'$ the coupling keeps
$D_t\le D'_t$, so $D_{i,t}:=\mathbf 1\{D'_t\ge1\}-\mathbf 1\{D_t\ge1\}\in\{0,1\}$ and
$\mathbb E|D_{i,t}|=|y_t(x'_i)-y_t(x_i)|$; symmetrically if $x>x'$. With $Y_t-Y'_t=-\sum_iD_{i,t}$ and the pairs
independent,
$$\mathbb E(Y_t-Y'_t)^2=\sum_i\operatorname{Var}D_{i,t}+(m_t(\eta)-m_t(\eta'))^2\le\sum_B n_B\operatorname{osc}_B(y_t)+(m_t(\eta)-m_t(\eta'))^2,$$
using $\operatorname{Var}D\le\mathbb E D^2=\mathbb E|D|$ and $|y_t(x'_i)-y_t(x_i)|\le\operatorname{osc}_B(y_t):=y_t(\max B)-y_t(\min B)$.
Single-depth blocks have $\operatorname{osc}=0$. Blocks are disjoint intervals of depths and $y_t$ is monotone with
values in $[0,1]$, so $\sum_B\operatorname{osc}_B(y_t)\le1$. The same coupling serves all times $t_1,\dots,t_L$
at once, so $W_2^2$ on $\mathbb R^L$ is at most the sum over $\ell$.

*Averaging.* $\mathbb E\sum_Bn_B\operatorname{osc}_B=\sum_B\mathbb E[n_B]\operatorname{osc}_B\le\max^\ast_B\mathbb En_B\le2\bar N/r$,
because the blocks are fixed. For $\eta'$ drawn from $\mu(\cdot\mid M(\eta))$ independently of $\eta$ given $M$,
$\mathbb E(m_t(\eta)-m_t(\eta'))^2=2\,\mathbb E\operatorname{Var}(m_t\mid M)$. This proves the first inequality of (1.2)
for every $\mu$ (c′); under (NC) the second follows from (1.1). The fluctuation-unit form uses in addition
$X\le\bar N$, i.e. $\chi_x\le\rho_x$. ∎

**Proof of Proposition 4.** (i) is Theorem 1 with $V_k$ the set of all cells at depth $k$. (ii) Apply the
predictor of (1.1) in each part with $r_c$ cuts. The error is $\sum_cU_c$ with $U_c$ a non-negative combination
of centred counts of disjoint cells; under (NC) $\operatorname{Cov}(U_c,U_{c'})\le0$, so
$\mathbb E(\sum_cU_c)^2\le\sum_c\mathbb EU_c^2\le\sum_cX_c/r_c$; minimise over $\sum r_c=r$ (Lagrange: $r_c\propto\sqrt{X_c}$). (iii) The
error is $\sum_e\pm U_e$ over the $k_\partial$ up-sets, each $\mathbb EU_e^2\le X/r$ with common cuts; Cauchy–Schwarz
gives $k_\partial\sum_e\mathbb EU_e^2$. ∎

**Proof of Proposition 5.** For exclusion,
$L\eta_x=\sum_y\big[q(y,x)\eta_y(1-\eta_x)-q(x,y)\eta_x(1-\eta_y)\big]=\sum_y\big[q(y,x)\eta_y-q(x,y)\eta_x\big]+\sum_y\big(q(x,y)-q(y,x)\big)\eta_x\eta_y .$
The monomials $\eta_x\eta_y$ ($y\ne x$) are linearly independent of the affine functions on $\{0,1\}^V$, so $L\eta_x$
is affine iff every coefficient $q(x,y)-q(y,x)$ vanishes. (Checked on all configurations of a 3-site graph in
`check_particles.py` (B).) ∎

## 3. Proofs of the lower bounds

**The Gaussian fluctuation model.** $\xi=\eta-\rho$ is replaced by a centred Gaussian vector with covariance
$\operatorname{diag}(\chi)$ (the central-limit model of uncorrelated fluctuations). The best linear predictor's error
depends only on the covariance, so this model also describes linear decoders in the discrete model **for laws whose
occupations are uncorrelated** (product laws); for negatively correlated laws the covariance is not
$\operatorname{diag}(\chi)$ and the lower bounds below do not apply as stated (review finding 3). For linear
statistics $M=L\xi$ and any decoder, $\operatorname{Var}(m_t\mid M)$ is then deterministic and equals the
squared $\chi$-distance from the functional $y_t$ to the span of the rows of $L$.

**Proof of Theorem 3.** For $t\in[(c-1)/v,c/v)$, $y_t=u_c:=\mathbf 1\{x\ge c\}$, $c=1..K$; so the time average is
$\frac1K\sum_c\|(I-\Pi)u_c\|^2=\frac1K\|U(I-\Pi)\|_F^2$, with $U$ the $K\times K$ upper-triangular matrix of ones
and $\Pi$ the projection on the span of the statistics (rank $\le r$). By Eckart–Young this is at least
$\frac1K\sum_{k>r}\sigma_k(U)^2$. The singular values are $\sigma_k(U)=1/(2\sin\frac{(2k-1)\pi}{4K+2})$ (verified to
$10^{-14}$ for $K\le100$; it follows from $U^{-1}$ being the bidiagonal difference matrix), so
$\sigma_k\ge\frac{2K+1}{\pi(2k-1)}$, and $\sum_{k=r+1}^K(k-\frac12)^{-2}\ge\frac1{r+\frac12}-\frac1{K+\frac12}$ by
comparison with an integral. ∎ The sharp front is the limit $s\to\infty$ of pure transport with $s$ substeps of rate
$s$ per depth (a birth–death chain, so (Ord+) holds at every $s$); `check_separation.py` shows the bound reached to
$0.97$ at $s=4096$, $r\le16$.

**The binary-delay chain and proof of Theorem 2.** Start cells $x\in\{0,\dots,2^m-1\}$. From $x$ a particle runs
along a private path of $m$ slots of $s$ cells each, at rate $s$ per step, then into a sink outside $O$. A path cell
of slot $i$ is in $O$ iff bit $i$ of $x$ is 1. At $t_i=i+\frac12$, as $s\to\infty$, $y_{t_i}(x)\to\mathrm{bit}_i(x)$.
No depth order satisfies (Ord): cells $1$ and $2$ are ordered one way by $y_{t_0}$ and the other way by $y_{t_1}$.
With $\chi=\frac14$ on start cells, the covariance of $(m_{t_i})_i$ is
$\Sigma=\frac14 BB^{\mathsf T}=2^{m-4}(I+J)$ ($B$ the bit matrix; $BB^{\mathsf T}=2^{m-2}(I+J)$ since each bit is 1 on
half the cells and each pair on a quarter). Its eigenvalues are $2^{m-4}(m+1)$ once and $2^{m-4}$ with multiplicity
$m-1$. The residual covariance after $r$ linear statistics is $\Sigma-P$ with $0\preceq P\preceq\Sigma$ of rank
$\le r$, so by Weyl's inequality $\lambda_i(\Sigma-P)\ge\lambda_{i+r}(\Sigma)$ and
$\operatorname{tr}(\Sigma-P)\ge(m-r)2^{m-4}$. The largest diagonal entry is at least the trace over $m$:
$(m-r)2^{m-4}/m=X(m-r)/(4m)$ in the sharp-slot limit. At finite $s$ the covariance is $\frac14S\,BB^{\mathsf T}S^{\mathsf T}$
with $S$ the slot-occupation matrix, $S\to I$ as $s\to\infty$, and the eigenvalues move continuously, which gives the
$-\delta$ of the statement. ∎ The rate $R\,T$ (moves within the horizon) of this chain is about $ms$; at a fixed
$RT$ no chain can grow without bound (#226 F1 (a) gives $2\lceil eRT+\ln(1/\varepsilon)\rceil$ numbers at
per-unit accuracy $\varepsilon$, which bounds the fluctuation error by $2\varepsilon^2X$). So the binary chain
grows only because its horizon contains ever more moves; order is what removes that growth.

## 4. What is not claimed

- That any of these particle systems is the dynamics of anything in Obelisk. They carry #226's transport laws as
  test models; no law is chosen.
- A conditional-*law* statement for symmetric exclusion. (1.1) holds for SE; (1.2) is proved for IW only (the
  pairing coupling uses independence). The SE version is **Open**.
- Lower bounds for nonlinear decoders in the discrete model. On a finite configuration space one generic real
  linear statistic determines $\eta$; "dimension" lower bounds there need a precision or bit budget (as in
  Investigation XI's quantisation $b$). Theorems 2 and 3 are for the Gaussian model and for linear decoders.
- An autonomous reduced dynamics. The cut counts of the current configuration predict at every later time (the
  bound is uniform in $t$), but they do not evolve by a law of their own; the decoder is a precomputed forecast map
  that uses the fine law. #226 F2 (Proved there, with the Borwein–Erdélyi inequality) shows that autonomous states
  without oscillation, including reversible Markov states, need at least a constant times $\sqrt{\text{depth}}$ numbers
  at per-unit accuracy; whether an autonomous state reaches fluctuation accuracy with a number of variables
  independent of the size is **Open**.
- Arbitrary initial laws. Under mixtures of macroscopically different profiles (positive correlations),
  (c′) still holds, but $\mathbb E\operatorname{Var}(m_t\mid M)$ then contains a macroscopic part that must be
  resolved at precision $\varepsilon\sqrt{\bar N}$ in counts, which is #226's per-unit-amount forecasting problem at
  accuracy $\varepsilon/\sqrt{\bar N}$; its cost grows with $\bar N$. No bound is claimed for it here.
- That the constants are good. The bound $X/r$ is within a factor $\pi^2(1+\frac1{2r})$ of the sharp-front lower
  bound, asymptotically in $K$ (the first version said "a factor $\pi^2$"; review finding 4); for
  diffusive laws at moderate Péclet number the true errors are far smaller (Computed, `check_one_over_r.py`).
- Cone-specific effects. None are found: the cone enters only through the depth profile of $\chi$
  (Proposition 4 (i)).
