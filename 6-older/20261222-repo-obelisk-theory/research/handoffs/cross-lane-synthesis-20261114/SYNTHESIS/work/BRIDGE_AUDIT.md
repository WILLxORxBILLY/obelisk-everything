# Bridge audit: what the four lanes actually share

*Agent-written, 2026-11-14, cross-lane synthesis session. Candidate mathematics; nothing adopted. Every lane
statement below was read in the primary capture; the line-level extracts are in `extract/` (lane225.md,
lane226_p12.md, lane234.md, investigator.md), and the #226 part-3 statements were read directly
(`04_CLAUDE_INTERFACE_226/runs/20261114-finite-accuracy/STATEMENTS.md`, `DERIVATION.md`). Status words follow
the lanes' own tags.*

## 1. The objects, side by side

| Lane | State | Dynamics | Observation | Notion of "closure / dimension" | Status of the central result |
|---|---|---|---|---|---|
| #225 | Densities on a solid cone (continuum), 2×2 tables | Several separate pictures; one column law $\partial_t\rho=\partial_w(D\partial_w\rho-v\rho)$; no law chosen | The fold $P$ (column totals; kernel: zero total on every column) | Exact lumpability $L(\ker P)\subseteq\ker P$ | Lean (`closure_iff`), standard axioms; textbook lumpability. Stochastic: none |
| #234 | Lattice meridian slice of the cone, $(M+1)^2$ cells; continuum PDE on paper | Linear master equation, conservative, walls closed; reversible in round 2 | The fold (column sums) | Exact closure iff $PGQ=0$; Mori–Zwanzig kernel $K(s)=PGQe^{sQGQ}QGR$ | Lean core (finite matrices), standard axioms; geometry results numerical; "geometry not intrinsic" (straightening columns maps cone to cylinder) |
| #226 | The $n\times n$ board, depth $i-j$ | Linear master equation $\dot e=Qe$, links and paired moves, directed or not | Outside and inside amounts | Part 2: minimal exact closed observation ($\ge 2n-1$; $=2n-1$ iff depth-uniform, I3/I4). Part 3: forecast tables, autonomous states, Markov states at per-unit accuracy | I4 Lean (`interface_lower_bound`); F1–F3 proved on paper (F3 (b),(e) with Hoeffding; F3 (c) with Alon's lemma); F4 computed |
| Investigator X–XI | SSEP configurations on the ring $\mathbb Z/N$ | SSEP, symmetric, diffusive scaling | Fourier fluctuation modes $F^a=N^{-1/2}\sum\varphi_a\eta$ | Averaged $d_3$ distance between $\operatorname{Law}(F_{\rm fut}\mid\eta_\tau)$ and $\operatorname{Law}(F_{\rm fut}\mid M_{N,K,b}(\eta_\tau))$ | Proved in the chat with sketched steps (gradient bound, multi-time, $O(b)$); constants never computed; self-audited only; numerics redacted |

**Genuinely shared.** (i) A conservative linear one-particle law (#225's column law, #234's lattice generator,
#226's $Q$, the random walk underlying SSEP). (ii) A non-invertible linear observation of amounts. (iii) For the
stochastic lane, linear one-point duality turns the one-particle law into the conditional mean of the observed
count (THEOREM.md (0.1)); this is the only exact bridge between the deterministic lanes and XI.

**Not shared, and not to be identified.** Exact lumpability (#225, #234, #226 part 2) is a statement about an
invariant subspace; #226's forecast tables are rank statements at per-unit (worst-case, $\ell^1\to\ell^\infty$)
accuracy; XI is a conditional-law statement at fluctuation scale, averaged over the initial law; the steering
quantile encoder is a nonlinear worst-case statement. Four different norms and four different encoder classes.

## 2. The audit of #226's logarithmic lower bound (F3 (c))

**Finding A (what F3 (c) needs). Read in the proof.** The proof (DERIVATION.md lines 253–255) uses one property
of a scheme: the table $\tilde G_{kj}$ of its forecasts at times $t_k$ from unit amounts at depths $x_j$
factors as *(rule at $t_k$)* · *(the $r$ numbers of the unit amount at $x_j$)*, hence has rank $\le r$. This
requires the forecast to be **linear in the stored numbers at each time** (a linear decoder). It does not use
linearity of the encoder on unit amounts (any vector per depth will do), but STATEMENTS.md's extension from unit
amounts to all patterns uses linearity of the encoder too. So F3 (c) is correct for #226's defined classes (forecast
tables and autonomous linear states, both linear) and says nothing about nonlinear decoders. With a nonlinear
decoder one number (the depth) already reproduces every unit-amount forecast exactly.

**Proposition B (nonlinear encoders: the cost is $\Theta(1/\varepsilon)$, independent of size). Proved.**
Let the law keep order (#226 F3 (a): $y_t$ monotone in depth for every $t$; both the outside, non-decreasing, and
the inside, non-increasing).

(B1) *Upper bound.* For a non-negative pattern $\mu$ with total $|\mu|$, let $q$ be the quantile function of
$\mu/|\mu|$ over depths and $z_i=m\int_{(i-1)/m}^{i/m}q(u)\,du$, $i=1..m$. The encoder $\mu\mapsto(z,|\mu|)$ has
$m+1$ numbers, is continuous on $\{|\mu|>0\}$, and does not depend on the law or the horizon. With $\tilde y_t$ the
piecewise-linear interpolation of $y_t$, the decoder $|\mu|\frac1m\sum_i\tilde y_t(z_i)$ satisfies, for every
$t\ge0$, $|\text{forecast}-\langle\mu,y_t\rangle|\le|\mu|\,\mathrm{TV}(y_t)/m\le|\mu|/m$.
*Proof.* $z_i$ and $m\int_{\rm bin}y_t(q(u))du$ both lie in $[y_t(q((i-1)/m)),y_t(q(i/m))]$ after applying the
monotone $\tilde y_t$; the bin errors telescope to at most $(\max y_t-\min y_t)/m$. ∎ Signed patterns: split
into positive and negative parts ($2m+2$ numbers). `scripts/check_quantile.py`: worst error $0.0139$ against the
bound $0.0156$ at $m=64$ on four #226 laws, including the paired law on Massey's edge.

(B2) *Lower bound.* For the sharp front ($y_t=\mathbf 1\{x>vt\}$ on $K\ge m+2$ depths), every continuous encoder
$E$ of non-negative patterns of total 1 into $\mathbb R^m$, with any decoder, has worst-case error at least
$\frac1{2(m+2)}$. *Proof.* Cut the depths into $m+2$ consecutive groups $G_0<\dots<G_{m+1}$ with uniform
distributions $u_i$. Put $\mu^\pm=\sum_i(\frac1{m+2}\pm\beta_i)u_i$ for $\beta$ on the boundary of
$\{\beta:\sum\beta_i=0,\ \|\beta\|_\infty\le\frac1{m+2}\}$, a symmetric convex body in an $(m+1)$-dimensional space;
$\mu^\pm$ are non-negative patterns. By Borsuk–Ulam some $\beta$ on that boundary has $E(\mu^+)=E(\mu^-)$, so the
two forecasts coincide. At the time when the front stands at the start of $G_k$, the true values differ by
$2T_k$, $T_k=\sum_{i\ge k}\beta_i$. Since $\beta_i=T_i-T_{i+1}$ and some $|\beta_i|=\frac1{m+2}$,
$\max_k|T_k|\ge\frac1{2(m+2)}$, and one of the two patterns has error at least that. ∎

So, at per-unit (worst-case) accuracy $\varepsilon$: linear forecast tables need at least
$\frac34\log_2p-2\to\infty$ numbers (F3 (c), proved in #226), while continuous nonlinear encoders need between
$\frac1{2\varepsilon}-2$ and $\frac1\varepsilon+1$ numbers, **whatever the number of bands, the horizon and the
law** (Proposition B). The steering thread's quantile-average encoder (turn 63) is correct; it is the time-domain
version for a pure absorbing transfer, and B1 above is a law-independent space-domain version covering every
order-keeping law and every horizon at once. The logarithmic growth is a property of linear decoding, not of the
interface.

**Finding C (the computed $\sqrt N$ growth of #226's mean-square count). Proved upper bound, new.**
#226 F4 (e) computed that the number of singular values of the observability operator above a fixed $\varepsilon$
(Euclidean depth norm, root mean square over the horizon) grows by about $\sqrt2$ per doubling, and §2 of its
STATEMENTS lists a proof as not claimed. THEOREM.md Theorem 1 (b) gives
$\sigma_{r+1}\le\sqrt{\tau(V)X}/r$; in #226's normalisation (two channels, $X=2N+1$ depths, $\tau(V)\le 2T$) this
is $\#\{\sigma>\varepsilon\}\le\sqrt{2(2N+1)}/\varepsilon+1$ for every law of links that keeps order and every
horizon. The growth can therefore be at most $\sqrt N$, matching the computation in rate (not in constant: at
$N=256$, $\varepsilon=0.1$ the bound is 321 against the computed 16).

## 3. Fixed-domain refinement versus domain extension

The two limits are different and the lanes' scalings fall on different sides.

- **Refinement of a fixed physical column** with drift $V$ and diffusivity $D$ held fixed needs lattice rates
  $D/h^2\pm V/(2h)$ (rates growing like $n^2$, their difference like $n$). Under it the lattice operators converge;
  the predictive errors converge to the continuum values and depend on the Péclet number $V\ell/D$ only
  (`check_limits.py` (P), (P′): changes below $10^{-6}$ by $N=800$). This is #226's F4 (i) "spread held fixed",
  where #226 found the lower bounds stop growing.
- **Extension at fixed microscopic rates** (more bands, horizon in proportion) raises the Péclet number of the
  horizon linearly; the relative errors climb towards the sharp-front envelope $\approx\frac1{\pi^2r}$
  (`check_limits.py` (E), $N=32$ to $1024$).
- **#226's own reading of refinement, all rates proportional to $n$,** is the second case after a time change: the
  physical diffusivity goes to zero like $1/n$, so the front sharpens. The growth #226 reports under "refinement"
  (F2 (c), F3 (c), F4 (e)) is a vanishing-diffusion effect; it is not what refinement of a fixed geometry with a fixed
  diffusive law does. The steering thread's warning (turn 63) is borne out.

Theorem 1 is uniform across all three: the fluctuation-scale bound $X/r$ does not depend on the rates or their
scaling.

## 4. One common model, and the obstruction

**The model.** Independent walkers on #226's board (or on any graded geometry: cone, cylinder) whose one-particle
law is a depth-uniform law of links of #226, observed through the number of particles beyond the surface row. Its
generator is $L_N f(\eta)=\sum_{x,y}\eta(x)q(x,y)[f(\eta-e_x+e_y)-f(\eta)]$; the observation is
$P\eta=\eta(O)$; the interface is #226's surface row, conservative; the stochastic covariance is exact
($\operatorname{Cov}(Y_s,Y_t\mid\eta)=\sum_x\eta(x)[\mathbb P_x(X_s\in O,X_t\in O)-y_s(x)y_t(x)]$); the transport law is
the same in every geometric comparison, the geometries differing only in how many cells sit at each depth. The
deterministic lanes are its mean (by duality): #226's amounts, #225's column law and #234's fold kernels are
statements about $\mathbb E[\eta_t\mid\eta_0]$.

**Obstruction (THEOREM.md Proposition 5, proved).** Exclusion has a closed linear one-point law only for symmetric
rates. So no exclusion model carries #226's directed laws with (0.1) intact, and XI's SSEP machinery (closed
two-point equation, strong Rayleigh concentration) applies in the common model only to symmetric laws (no net
transport). The smallest compatible subset: {#226 all laws, #225 column law, #234 linear generators} with
independent walkers; {#226 symmetric laws, XI} with SSEP. XI's observation (Fourier modes of a homogeneous ring)
commutes with the dynamics and has no analogue at an interface, so XI's theorem is not imported onto the cone and is
not needed for Theorem 1.

**What is not in the common model.** #225's 2×2 table geometry and its incompatible identifications (static,
topological); #234's fold observation (column totals, transverse to the depth order; Theorem 1 does not cover it,
see THEOREM.md §4).

## 5. The explanatory invariant (third obligation)

The candidate in the mission was the finite-horizon map $h\mapsto\{Pe^{tL}h\}$ on $\ker P$. For an interface the
decisive structure in that map is not its spectrum but its **order factorisation** (Lemma A of THEOREM.md):
$$y_t=\sum_j w_{t,j}\,\mathbf 1_{\{d\ge j\}},\qquad w_{t,j}\ge0,\quad \sum_jw_{t,j}\le1,$$
every future response is a sub-stochastic mixture of cumulative indicators. Combined with the variance profile
$\chi$ of the microscopic fluctuations and with negative correlation, this gives the fluctuation-scale cost
$X/r$ (Theorem 1), and it is also what makes the nonlinear quantile encoder work (Proposition B). The
relaxation hierarchy (the spectrum of $L$) enters only as an improvement: diffusion cuts the singular values off
beyond about $\sqrt{\mathrm{Pe}}$ (computed), and Theorem 1 holds with no diffusion at all. The geometry of $P$
enters through how $O$ sits in the transport order: an up-set costs $X/r$; $k$ intervals cost at most
$k_\partial^2X/r$; no common order can cost without bound (Theorem 2). This goes beyond classical
observability, which sees only the Gramian's spectrum. Two cautions on what is and is not new. (i) That few
singular values exceed the *fluctuation* threshold $\varepsilon\sqrt{T\bar N}$ is trivial for any bounded observation
(their squares sum to at most $TX$, so at most $X/(\bar N\varepsilon^2)$ of them); the content of Theorem 1 is the
**residual** after $r$ statistics, uniformly in time, which the binary-delay chain (Theorem 2) shows is not
automatic: there the count is bounded too, but the residual needs $3m/4$ statistics. (ii) In #226's absolute
normalisation the order factorisation improves the trivial count bound $(2N+1)/\varepsilon^2$ to
$\sqrt{2(2N+1)}/\varepsilon+1$ (Finding C).
