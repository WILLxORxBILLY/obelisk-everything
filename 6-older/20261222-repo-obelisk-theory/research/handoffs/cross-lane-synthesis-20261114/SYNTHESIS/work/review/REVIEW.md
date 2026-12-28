# Adversarial review of THEOREM.md (order-kernel theorem)

*Agent-written, 2026-11-14, independent reviewer (did not write THEOREM.md or the scripts). No tracker number was
given in the brief, so none is cited. Reviewed version: `THEOREM.md` md5 `5bfea5294559e0b3661b7aa5bc606770`
(22,409 bytes, 20:16). The file changed once while this review ran (lines 72, 74 and 115 were edited); line numbers
below refer to the version named here. Scripts reviewed, none edited (md5): `check_limits.py` d2c8032d,
`check_one_over_r.py` 9e7e9213, `check_particles.py` 9415b96b, `check_quantile.py` a3b289f1,
`check_separation.py` 6bfe5b5b, `check_theorem1_exact.py` 81ce94e8, `common.py` 17e418ab, `run_all.py` c8ef6896.*

All reviewer computations are in this folder and run with
`/Users/will/Developer/obelisk/package/.venv/bin/python -I <script>` from `review/`:
`attack_b_counterexample.py`, `attack_order_search.py`, `attack_paired_beyond_edge.py`, `check_c_exact.py`,
`misc_checks.py`; outputs saved as `out_*.txt`. The author's `scripts/run_all.py` was run unchanged:
all six scripts pass (`run_all_output.txt`, about 25 s).

## Findings, most severe first

### 1. Theorem 1 (b) is false as stated; the proof has a wrong index. Verdict: fails (holds with correction).

- **Location.** Statement lines 74-76 ("With blocks chosen from $(\tau,\chi)$ as in §2,
  $\mathbb E\int_0^T(m_t-\mathbb E[m_t\mid M])^2dt\le\tau(V)X/r$"); proof lines 167-171.
- **The error.** The proof integrates the predictor of (1.1), which reads the cut count at the block *start*,
  with $W_j=C_{\alpha(j)}-C_j$ (particles in $[\alpha(j),j)$). Then
  $\sum_j\tau_j\operatorname{Var}W_j\le\sum_i\tau(B_i\setminus\{\text{start}_i\})\,\chi(B_i^-)$: the $j$ that carry
  weight run over the block *without its start* (including its top), while the variance is over the block
  *without its top*. Line 168 writes $\tau(B_i^-)\chi(B_i^-)$, which is false. The greedy rule on
  $a=\lambda\tau+\chi/\lambda$ controls only $a(B^-)$, so a block whose top carries most of $\tau$ is not controlled.
- **Counterexample (exact).** `attack_b_counterexample.py`: birth–death column on depths 0..40 with the #226 rates
  (toward 2, away 1, surface 1), observed up-set $O=\{d\ge30\}$ (relabel to $\{d\ge1\}$; (Ord+) holds, order
  checked), horizon $T=0.01$ (so $\tau$ sits at depth 30), product Binomial law with 120 cells at depth 30
  ($\rho=1/2$) and a light variance $\approx1.6X/r$ below it. The greedy rule of §2 returns the blocks
  $[0,30],[31,40]$. With $M$ = block counts and the conditional expectation as decoder (exact DP):

  | r | $\mathbb E\int\operatorname{Var}(m_t\mid M)\,dt$ / $(\tau(V)X/r)$, block counts | same, cut counts at block tops |
  |---|---|---|
  | 4 | 0.940 | 0.000 |
  | 8 | **1.252** | 0.000 |
  | 16 | **1.410** | 0.000 |
  | 32 | **1.489** | 0.000 |

  In the Gaussian limit of this family the ratio is $2(1-2/r)\to2$.
- **Why the scripts pass.** `scripts/check_one_over_r.py` (B3) tests a *different* predictor: it replaces $C_j$ by
  the cut count at the block **top** (`Cb[s:b+1] = C[b]`, line 47), for which the proof does work
  ($Z_j=C_j-C_{b(j)}$, count in $[j,b)\subseteq B^-$, so $\sum_{j\in B}\tau_j\operatorname{Var}Z_j\le\tau(B^-)\chi(B^-)$).
  Its laws have uniform $\chi$ and no heavy-$\tau$ top, and its bounds have from 3x to more than $10^6$x slack.
- **Minimal correction.** Either (i) state (b) for the cut counts at the block tops $C_{b_1},\dots,C_{b_r}$ (then
  the proof is right once $W_j$ is replaced by $Z_j$), or (ii) keep block counts and weaken the bound to
  $3\,\tau(V)X/r$: the top terms add $\sum_i\tau_{b_i}\chi(B_i^-)\le\tau(V)\max_i\chi(B_i^-)\le2\tau(V)X/r$ because
  $\chi(B^-)\le\lambda a(B^-)\le 2X/r$. Also line 57 ("never from the transport law") contradicts (b), whose blocks
  depend on $\tau$, i.e. on the law and on $T$; say so. The singular-value remark (lines 171-173) is true, but only
  through the top-cut approximation and an operator-norm (max over blocks) estimate; the Hilbert–Schmidt bound alone
  gives only $\sigma_{r+1}\le\sqrt{\tau(V)X/r}$.

### 2. "In fluctuation units $\mathbb E W_2^2\le4L/r$" does not follow from the hypotheses. Verdict: fails as stated (holds with correction).

- **Location.** Line 82; proof line 203 ("under (NC) the second follows from (1.1) and $X\le\bar N$").
- **Claim/defect.** $X\le\bar N$ is $\sum\chi_x\le\sum\rho_x$; (NC) does not imply it, and (IW) allows
  $\eta\in\mathbb N^V$ with over-dispersed occupations. The current version fixed the same gap for (a) (line 72:
  "whenever $\chi_x\le\rho_x$") but not for (c).
- **Counterexample (exact, `misc_checks.py` (FU)).** Two cells at depths 0 and 1, $O=\{1\}$, independent
  $\eta(x)\in\{0,k\}$ with probability 1/2 ((NC) holds), $r=1$, $L=1$, $t=0$. Then
  $\mathbb EW_2^2=k^2/4$, so $\mathbb EW_2^2/\bar N=k/4=5>4L/r$ at $k=20$. Both inequalities of (1.2) hold
  ($5\le$ first term $\le22$).
- **Correction.** Add "$\chi_x\le\rho_x$" to the fluctuation-unit sentence of (c), as was done for (a), and
  delete "and $X\le\bar N$" from the derivation of the second inequality (which does not need it). Also note that
  (1.2) uses up to $3r$ statistics while its bound is written in $r$.

### 3. The Gaussian model with covariance $\operatorname{diag}(\chi)$ does not "describe any linear decoder in the discrete model". Verdict: fails as stated; Theorems 2 and 3 hold with the restriction made explicit.

- **Location.** Lines 220-222; consequence lines 103-104 ("$\inf_M\sup_t\mathbb E\operatorname{Var}(m_t\mid M)=\Theta(X/r)$
  over the class of Theorem 1").
- **Defect.** The best linear predictor's error depends on the covariance, but the covariance of a law satisfying
  (NC) is $\operatorname{diag}(\chi)$ only if the occupations are uncorrelated. The class of Theorem 1 includes laws
  with strong negative correlation (IW from deterministic starts, SSEP), for which $X$ overstates the error.
- **Counterexample (`misc_checks.py` (GM)).** Independent walkers, one per adjacent pair of depths, each at either
  depth with probability 1/2 ((NC), $\chi\equiv1/4$, $X=K/4$). For every sharp-front response
  $u_c=\mathbf 1\{x\ge c\}$, with **zero** statistics, $\operatorname{Var}(u_c\cdot\xi)\le1/4$, while Theorem 3's
  bound scaled to $\chi=1/4$ is 1.07, 4.31, 17.3 at $K=64,256,1024$ for $r=1$.
- **Also.** Read in the discrete model with all statistics, $\inf_M$ is 0 (one generic linear statistic determines
  $\eta$, as §4 itself says, lines 257-259). Line 103 needs both restrictions.
- **Correction.** Line 221: "for laws whose occupations are uncorrelated (e.g. product laws)". Line 103: "over linear
  statistics in the Gaussian model (equivalently, linear decoders under a product law), for some law of the class".

### 4. Theorem 3's constant and §4's "factor $\pi^2$". Verdict: holds with correction (minor).

- **Location.** Lines 103-104 ("constants between $1/\pi^2$ and 1"); line 270 ("within a factor $\pi^2$").
- **Defect.** The proved lower bound divided by $X/r$ is $\approx r/(\pi^2(r+\frac12))$: 0.0675 at $r=1$, 0.0811 at
  $r=2$, 0.0982 at $r=16$ (`misc_checks.py` (T3c)), below $1/\pi^2=0.1013$. The factor is $\pi^2(1+\frac1{2r})$,
  not $\pi^2$, and it is only asymptotic in $K$.
- **Correction.** "constants between $2/(3\pi^2)$ and 1", "within a factor $\pi^2(1+1/(2r))$".
- **What holds.** The window identity $y_t=\mathbf 1\{x\ge c\}$ on $[(c-1)/v,c/v)$; Eckart–Young for a projection fixed
  across time (time-dependent linear decoders allowed); the singular values
  $1/(2\sin\frac{(2k-1)\pi}{4K+2})$ (max relative deviation $4\times10^{-15}$ for $K\le300$, `misc_checks.py`
  (T3a)); the integral comparison (no violation for $K\le300$, all $r<K$, min ratio 1.085, (T3b)); "Gaussian model /
  linear decoders" is in the header.

### 5. Proposition 4 (ii): the "best split" value is not attained by whole numbers of cuts. Verdict: holds with correction.

- **Location.** Line 112 ("which is $(\sum_c\sqrt{X_c})^2/r\le wX/r$ at the best split"); proof line 208.
- **Counterexample (`misc_checks.py` (P4)).** $w=2$, $X_1=X_2$, $r=3$: the best whole-number split gives $3X/4$,
  above $(\sum\sqrt{X_c})^2/r=wX/r=2X/3$. Same for $(1,1,1)$ at $r=4$ and five equal parts at $r=6$.
- **Correction.** With $r_c=\lfloor(r-w)\sqrt{X_c}/\sum\sqrt{X_{c'}}\rfloor+1$ one gets
  $\sum_cX_c/r_c\le(\sum_c\sqrt{X_c})^2/(r-w)\le wX/(r-w)$ for $r>w$; or state the bound for real $r_c$. The first
  inequality $\le\sum_cX_c/r_c$ and its proof (non-negative combinations of disjoint centred counts, cross
  covariances $\le0$) are right. (iii) holds as written (signed sum of $k_\partial$ up-set errors, common
  $\chi$-blocks, Cauchy–Schwarz), now with the birth–death sufficient condition stated (line 115).

### 6. Proposition 5's last clause is not proved. Verdict: the equivalence holds; the "smallest model" clause fails (unproved).

- **Location.** Lines 121-122 ("the smallest particle model carrying every law of #226 with (0.1) intact is
  independent walkers").
- **Defect.** "Smallest" is not defined and nothing in the proof addresses other models with linear one-point
  duality (linear systems in Liggett's chapter IX class, for instance). The equivalence itself is right: the
  expansion of $L\eta_x$ is correct, multilinear monomials are a basis of functions on $\{0,1\}^V$, and necessity
  for a closed one-point *law* (not only an affine generator) follows by differentiating
  $\mathbb E[\eta_t(x)\mid\eta_0]$ at $t=0$.
- **Correction.** Drop the clause, or replace it with "independent walkers carry every law of #226 with (0.1)".

### 7. Theorem 2 is stated for a chain but proved only in a limit. Verdict: holds with correction (minor).

- **Location.** Lines 89-97, proof 236-249.
- **What holds.** The binary-delay chain is a legitimate conservative finite chain (absorbing sink, no killing)
  with a fixed $O$. Bits Gram $2^{m-2}(I+J)$ and its spectrum are right; $0\preceq P\preceq\Sigma$, rank $\le r$,
  Weyl gives $\lambda_i(\Sigma-P)\ge\lambda_{i+r}(\Sigma)$; max diagonal $\ge$ trace$/m$; result
  $X(m-r)/(4m)$. "No depth order satisfies (Ord)" is right at every large finite $s$ (cells 1 and 2 swap between
  $t_0$ and $t_1$). The comparison with Theorem 1 is fair: a max over $m$ times is a lower bound on $\sup_t$, and
  Theorem 1's predictor is linear, so both sides are about linear decoders. $m\ge17$ is exactly the first $m$
  with $\max_r r(m-r)/(4m)>1$ (`misc_checks.py` (T2)).
- **Defect.** At finite $s$ the inequality holds only up to an error (shown within $10^{-6}$ at $s=20000$,
  Computed). Indices: the statement uses $t_1..t_m$, the proof $t_0..t_{m-1}$.
- **Correction.** "for every $\delta>0$ there is $s$ such that $\max_i\ldots\ge\frac{m-r}{4m}X-\delta$".

### 8. Proposition 6's computed claims go beyond what the script computes. Verdict: partly unsupported (Computed claims overstated).

- **Location.** Lines 125-131; `scripts/check_limits.py`.
- **Defect.** "converge as $h\to0$ to those of the continuum drift–diffusion operator" is not compared with any
  continuum computation; "depend on $\mathrm{Pe}$ and not on $h$" is never tested (one $V$, two $D$, no
  same-Pe pair). The convergence check was loosened after it failed (script comment: "first version demanded
  strictly shrinking changes; it failed only at the 1e-7 quadrature floor"); the printed successive changes at
  $r=4$ are $3.7\times10^{-5}$, $7.1\times10^{-6}$, $3.1\times10^{-7}$, $7.0\times10^{-7}$ (not monotone). (E) checks
  only that $\mathrm{rel}(r)$ does not fall by more than 2% as $N$ doubles; at $r=16$, $N=1024$ it is
  $1.1\times10^{-4}$ against an envelope of $6.3\times10^{-3}$, so "towards the envelope" is a direction, not an
  approach that was seen.
- **Correction.** Reword as "successive refinements agree to 1% at $r=4$"; drop or test the Pe claim.

### 9. The scripts: what they test and what they cannot detect. Verdict: run passes; several checks are not tests of THEOREM.md's statements.

- `run_all.py`: all six pass (`run_all_output.txt`).
- `check_theorem1_exact.py` is the one genuinely sharp test of (1.1) (ratios to $X/r$ up to 0.986), for both
  statistics. It has no heavy-variance depths ($\nu\le11$). The reviewer's search below covers them.
- `check_one_over_r.py`: (B3) tests the top-cut predictor, not the block counts of (b) (finding 1); its bound
  checks have from 3x to more than $10^6$x slack; "Eckart–Young tail $\le$ block error" is a theorem and cannot fail; the
  "bounded uniformly in N" check (values $10^{-8}$ to $10^{-1}$ against $2/r$) cannot fail at five sizes and says
  nothing about uniformity (which (b) proves).
- `check_particles.py` (C): docstring (line 9) calls it "Theorem 1(b)"; it is (c). It checks an intermediate inequality, not
  (1.2), with equal blocks instead of §2's partition, and tolerance $\times1.08+0.05$ (line 168): at $t=40$ the slack (0.05)
  is 2.4 times the quantity (0.021), so the check is empty there. The useful part is "order never violated"
  (0 violations). (A) and (B) are exact and correct.
- `check_separation.py`: Theorem 3 is compared with $0.9/(\pi^2(r+\frac12))$, the continuum approximation with a
  10% allowance, not with Theorem 3's own closed form (which it would pass anyway: at $s=4096$, $r=16$, 1.18
  against 1.13). "Reached to 0.97" (line 233) matches the printed $0.0059/0.0061$.
- `check_quantile.py` tests a statement of `BRIDGE_AUDIT.md`, not of THEOREM.md.
- Monotonicity ("order kept") checks on coarse time grids miss early-time order loss: with paired moves at 1.05
  times the single rate, the violation ($-1.06\times10^{-3}$) occurs at $t\le1$ and was invisible to the reviewer's
  own first 400-point grid on $[0,69]$. Harmless for the scripts' birth–death chains (order is proved there), but
  such a check is not evidence of order by itself.

### 10. Small points. Verdict: hold, with wording fixes.

- Line 183, "by the Markov property": the mixture identity
  $\operatorname{Law}(Y\mid M)=\int\operatorname{Law}(Y\mid\eta')\mu(d\eta'\mid M)$ is right, but it is the tower
  property plus independence of the dynamics from $\eta$.
- Lemma A assumes every depth level is non-empty ($y_t(k)$ is undefined on an empty $V_k$); trivial to patch.
- (a), "does not depend on ... the particle number": true only in fluctuation units and only with
  $\chi_x\le\rho_x$ (now stated in line 72); in counts the bound $X/r$ grows with the particle number.
- "Liggett 1977" for negative correlation of SSEP was not verified (no search made); Liggett 1985, ch. VIII, is the
  usual reference.

## What holds (the attack list of the brief)

1. **Lemma A and the Cauchy–Schwarz step of (1.1): holds.** Under (Ord) the increments $w_{t,j}$ are
   $\ge0$ with total $y_t(d_{\max})\le1$; $m_t=\sum_jw_{t,j}C_j$; $(\sum w Z)^2\le(\sum w)(\sum wZ^2)$.
   $\operatorname{Var}W_j\le\chi(B^-)$ under (NC) because $W_j$ has coefficients 1: right, including SSEP (cited) and IW
   from deterministic starts ($\operatorname{Cov}=-\sum_ip_i(x)p_i(y)$). Exact enumeration of 60 SSEP / IW laws from
   deterministic starts (`attack_order_search.py` Part 2): largest off-diagonal covariance $-8.9\times10^{-20}$.
   Greedy rule: at most $r$ blocks (each non-last block has $a(B)>s$), $a(B^-)\le s$, heavy single depths become
   tops with $B^-$ untouched; the code's $10^{-12}$ guard is harmless. $C_{\alpha(j)}$ is a function of the block
   counts. The top-cut variant (line 58, 165) is also right.
2. **(Ord+) implies (Ord): holds.** Independent copies of a birth–death chain cannot jump at once, so they meet
   before crossing. **For #226's depth-uniform laws of links: holds.** A link changes $i$ or $j$ by one, so it always
   changes $d=i-j$ by exactly one; there are no along-layer moves with links; strong lumpability (I3: equal total
   rates to each depth from every cell of a depth) makes the depth process Markov from every start cell; the
   surface row is an ordinary depth; $O=\{d\ge1\}$ is the outside. Paired moves along a layer would be harmless
   self-loops of the depth chain; two-depth paired moves and moves straight across break the birth–death property.
3. **Theorem 1 (c): holds as stated in its two inequalities.** Convexity of $W_2^2$ in each argument (mixing
   optimal couplings); the pairing coupling is valid (pairs are independent IW particles; each pair's coupled depth
   processes have the right marginals jointly in time); for sorted pairs inside a block
   $D\in\{0,1\}$ (or $\{-1,0\}$) and $\mathbb E|D|=|y_t(x')-y_t(x)|$; $\operatorname{Var}D\le\mathbb E|D|$;
   $\sum_B\operatorname{osc}_B\le1$; $\mathbb E(m(\eta)-m(\eta'))^2=2\mathbb E\operatorname{Var}(m\mid M)$ for
   conditionally independent copies; the heavy-depth $\rho$-partition has at most $2r-1$ blocks and every
   multi-depth block has $\mathbb En_B\le2\bar N/r$; the refinement has at most $3r-1$ blocks and refining lowers
   $\mathbb E\operatorname{Var}$. The joint-in-time claim needs nothing more: one process coupling serves all times.
   Exact check (`check_c_exact.py`, no Monte Carlo): $L=1$, 12 random cases with heavy depths; $L=2$, 3 cases by a
   transport linear program; every case satisfies
   $\mathbb EW_2^2\le$ (proof's intermediate) $\le$ first bound $\le$ second bound. Only the fluctuation-unit
   corollary fails (finding 2).
4. **Theorem 3: holds** with the constant corrected (finding 4) and the restriction of finding 3.
5. **Theorem 2: holds in the sharp-slot limit** (finding 7).
6. **Proposition 4 (ii) holds with correction (finding 5); (iii) holds; Proposition 5's equivalence holds (finding 6).**

## Constructive attacks

**(a) A law with order kept where (1.1) fails: none found** (`attack_order_search.py`).

- Part 1, exact product-Binomial laws, conditional expectation: 400 random birth–death columns, rates over four
  decades, random up-set $O$, 15% heavy depths (10-40 cells), $\rho$ including 0, 0.01 and 0.99, random $r$,
  times $10^{-3}$ to $10^{3}$ over the mean rate and $t=10^7$. Largest $\sup_t\mathbb E\operatorname{Var}/\max\chi(B^-)$:
  0.972; largest ratio to $X/r$: 0.721.
- Part 2, exact non-product (NC) laws (SSEP and IW from deterministic starts, full enumeration): 0.992.
- Part 3, linear decoders against the worst monotone response. The error is a convex quadratic in $y$, so its
  maximum over monotone $y\in[0,1]^K$ is at a step function $\mathbf 1\{d\ge c\}$; exact maximum over $c$ for 300
  random IW covariances: 0.855. The constant 1 relative to $\max\chi(B^-)$ is approached (heavy top: 0.999999), so
  (1.1)'s first inequality is sharp.
- Part 4, (NC) is needed: a block whose lower cells are perfectly positively correlated, below a heavy top, gives
  ratio $L$ (2, 8, 32 for $L=2,8,32$).

**(b) #226 laws with paired moves beyond the order edge** (`attack_paired_beyond_edge.py`, $\chi\equiv1$ on the
$2N+1$ signed depths, greedy blocks, outside channel).

- Order is lost already at a two-depth rate 1.05 times the single rate (early times; minimum increment
  $-1.06\times10^{-3}$), up to $-0.47$ at 10 times. In these laws the block error stays at most 0.3 $X/r$ for
  $r\le16$, mostly fixed by $t=0$. So mild loss of order does not visibly break the bound.
- A parity-dominated paired law (single moves at $10^{-4}$, two-depth moves at 1, $N=64$) breaks it: the
  block-count error saturates near 7.3 to 8.6 whatever $r$, which is 1.01, 1.87 and 3.63 times $X/r$ at $r=16,32,64$.
  The best $r$ linear statistics reach a time-averaged error of about $10^{-8}$ already at $r=16$ (Eckart–Young
  is attained by the top singular directions; a sup-in-time version was not computed). So beyond the edge the
  order-based statistic fails while good low-dimensional linear statistics still exist, at least on average in time. That is consistent with THEOREM.md's claim that order is what the block construction
  needs. It also shows that this kind of order loss is not Theorem 2's: plausibly two interleaved orders (odd and
  even depths, Proposition 4 (ii) with $w=2$) suffice. That last point was not checked.

## Novelty (no literature search was made; from memory, unchecked)

The core of (1.1) is classical approximation theory once duality (0.1) has made $m_t$ a linear functional with a
monotone $[0,1]$-valued kernel. Monotone (bounded-variation) function classes have Kolmogorov and linear $n$-widths
of order $n^{-1/2}$ in $L^2(\mu)$. A single partition into $n$ intervals of equal $\mu$-mass, chosen from $\mu$ alone,
achieves this for the whole class. That is exactly why one $\chi$-partition serves every $t$. The $B^-$ device is the
usual treatment of atoms. The other ingredients are textbook too:

- negative correlation gives $\operatorname{Var}(\text{sum})\le\sum\operatorname{Var}$;
- the order-preserving coupling of birth–death chains (Lindvall, Massey);
- negative correlation for SSEP (Liggett; Borcea–Brändén–Liggett);
- the singular values of the summation matrix (the discrete Volterra operator), and the Eckart–Young, Weyl and Ky Fan
  inequalities;
- convexity of $W_2^2$ and coupling bounds.

Prop. 5 is folklore: exclusion has closed one-point equations only when the rates are symmetric. The author's own
`SELF_AUDIT.md` row 14 says much the same. What may be new is the packaging: a bound on the conditional mean and the
conditional law of a conservative particle system's interface count given coarse block counts, uniform in size,
rates, horizon and geometry, with a matching necessity example and a sharpness example. That should be called a
synthesis of known tools, not a new technique, until a search is made.

## Overall verdict

Theorem 1 (1.1) is **correct as stated**, for both the block counts and the top-cut counts. The proof (Lemma A,
the greedy rule, Cauchy–Schwarz with sub-stochastic weights, (NC) for unit-coefficient sums, optimality of
conditional expectation) has no gap. Exact searches over product, SSEP and IW laws with heavy depths found no
violation, and the constant 1 in its first inequality is attained in the limit. As mathematics it is essentially the
classical $n^{-1/2}$ width of monotone kernels, transported through duality.

Theorem 1 (c) is **correct as stated in both inequalities of (1.2)**. The mixture identity, the convexity, the
pairing coupling, the oscillation sum, the heavy-depth refinement with at most $3r$ blocks and the joint-in-time
claim all check, and exact $W_2$ computations at $L=1$ and $L=2$ agree. Its fluctuation-unit corollary
"$\mathbb EW_2^2\le4L/r$" needs $\chi_x\le\rho_x$, which (NC) and (IW) do not supply (exact counterexample: 5 > 4).

The serious defect is elsewhere. Theorem 1 (b), as written with block counts, is false: the proof puts
$\tau(B^-)$ where $\tau$ of the block without its start belongs, and an exact counterexample exceeds the bound by
1.49x at $r=32$, tending to 2x. It is repaired by reading the cut counts at the block tops (what the script
actually tests) or by the constant 3.
