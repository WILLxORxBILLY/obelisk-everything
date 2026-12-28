# Cross-lane synthesis: result

*Agent-written, 2026-11-14, by the cross-lane synthesis session working in `07_NEW_INVESTIGATION/work/`.
Candidate mathematics. Nothing is adopted, no law of either field or of the boundary is chosen, and no word of
Will's is given a meaning. The particle systems used are test models that carry the transport laws #226 already
studied; they are not proposed as how anything in Obelisk behaves.*

*Bookkeeping: this folder is outside git. The head session's tracker #240 (owner: head session d1e4e452) is the
issue for reading, re-verifying and filing it; this session made no tracker writes and no commits.*

## In plain words

Picture particles in layers, drifting and spreading toward a boundary, each one counted while it is on the far
side. To forecast the count exactly you need to know where every particle is: #226 proved that an exact record
needs about two numbers per layer. But the count also jitters, by roughly the square root of the number of
particles. If you only ask for a forecast good to a fraction of that jitter, which is all a forecast of a noisy
count can usefully give, then a few numbers are enough: how many particles sit in each of r thick slabs. With r
slabs the error is at most a 1/r share of the jitter, for every future moment at once. That holds however many
layers there are, whatever the speeds and spreads, whether the layers are cone-shaped or straight, and however far
ahead you look. One condition makes it work: the motion never lets a deeper particle get past a shallower one
without first meeting it. Without that condition there are systems where the number needed keeps growing with
size. When the particles start independently of one another, the 1/r rate cannot be improved; it is the
known rate for a front sweeping through.

## The result

**Theorem 1 (order-kernel sufficiency).** For independent walkers with any law that keeps depth order (every
depth-uniform law of links on #226's board; every birth–death column), or for symmetric exclusion with a symmetric
such law, conditioned on a configuration whose law has non-positive pairwise correlations (product laws;
deterministic starts followed by any waiting time), the counts of particles in at most $r$ depth blocks (chosen
from the variance profile alone) predict the conditional mean of the future observed count with
$$\mathbb E\big[(\mathbb E[Y_t\mid\eta]-\mathbb E[Y_t\mid M])^2\big]\le X/r\quad\text{for every }t\ge0,$$
$X=\sum_x\operatorname{Var}\eta(x)$. For independent walkers, at most $3r$ block counts give the whole
conditional law of the future counts at any $L$ times within $\mathbb E W_2^2\le L(2\bar N+2X)/r$, which is $4L/r$ in
fluctuation units when each site's variance is at most its mean (true for the laws above).
**Proved** (THEOREM.md §2), and confirmed by the independent review, including exact $W_2$ computations. Sharp in
rate, for product laws: in the sharp-front limit no $r$ linear statistics do better than about $X/(\pi^2(r+\frac12))$
(Theorem 3; this rate is the known $N^{-1/2}$ width of linear transport). Order is needed: without it a chain with
$2^m$ start cells needs $3m/4$ statistics at fixed accuracy (Theorem 2, in the sharp-slot limit). Statements, proofs
and limits: **THEOREM.md**.

**Corrected after review.** The time-integrated form, Theorem 1 (b), first claimed the bound $\tau(V)X/r$ for block
counts. That is false (exact counterexample at $1.49\times$, review finding 1). It holds for counts at the block
tops, and with block counts the bound is $3\tau(V)X/r$. Eight lesser findings were applied (see `SELF_AUDIT.md`,
"After the independent review").

## What the combined theory explains that the lanes, taken separately, do not

1. **Why exact closure is expensive and stochastic prediction is not, at the same interface.** #226 proved that
   exact closure of the two amounts needs $2n-1$ numbers for depth-uniform laws (I3/I4, Lean) and that
   linear forecast tables need a growing number at per-unit accuracy (F3 (c)). Investigation XI gave a bound
   for inexpensive stochastic prediction (proved in the chat, some steps sketched, constants never computed), but
   for an observation that commutes with the dynamics (Fourier modes on a
   homogeneous ring), where the hidden-to-observed mean coupling is exactly zero. Neither explains cheap
   stochastic prediction where that coupling is present. Theorem 1 does, for exactly the laws where #226's exact
   bound $2n-1$ is attained, and names the mechanism: order makes every future response a positive mixture of
   cumulative counts (Lemma A), and negative correlation stops the lost within-block positions from adding up.
2. **Which of #226's growth results are about the interface and which about the encoder or the norm.** The
   logarithmic lower bound F3 (c) needs a decoder linear in the stored numbers (a rank argument). Continuous
   nonlinear encoders cost $\Theta(1/\varepsilon)$, independent of size, horizon and law (quantile upper bound,
   Borsuk–Ulam lower bound; BRIDGE_AUDIT Proposition B). At fluctuation scale even linear physical counts suffice
   (Theorem 1). The computed $\sqrt N$ growth of the mean-square count (F4 (e), unproved in #226) is proved here to
   be at most $\sqrt{2(2N+1)}/\varepsilon+1$.
3. **What refinement does.** #226's "refinement" (all rates proportional to $n$) is a vanishing-diffusion limit.
   Refining a fixed geometry with a fixed diffusive law makes the predictive errors converge; extending the domain
   at fixed rates moves them up to a sharp-front envelope; Theorem 1 bounds both (Proposition 6; computed, bound
   proved).
4. **Where the geometry of the observation enters, and where the cone does not.** Through how the observed region
   sits in the transport order: an up-set costs $X/r$, $k$ intervals at most $k_\partial^2X/r$, no common order can
   cost without bound. With the same depth-uniform law, cone and cylinder differ only in how many cells sit at each
   depth (Proposition 4 (i)); no cone-specific mechanism appears, consistent with #234's finding that straightening
   the columns maps the cone onto a cylinder.
5. **What hidden-mode relaxation does and does not do.** In XI, waiting time is necessary, because the
   uncertainty there is macroscopic (arbitrary initial laws) and sits in the covariance channel. Here relaxation is
   only an improvement: Theorem 1 holds with no diffusion at all, and diffusion adds a cut-off beyond about
   $\sqrt{\text{Péclet}}$ statistics (computed). The decomposition (c′) shows that for independent walkers the
   noise channel never needs more than block counts; every predictive failure comes from the conditional variance
   of the hidden-to-observed mean response.

## The four obligations

- **Bridge audit** (BRIDGE_AUDIT.md §1–3). The shared objects are a conservative linear one-particle law, a
  non-invertible linear observation, and (only for the stochastic lane) linear one-point duality. Lumpability,
  rank at per-unit accuracy, conditional laws at fluctuation scale and nonlinear worst-case encoding are four
  different questions in four different norms. F3 (c) requires linear decoding; the two limits are separated.
- **Common model** (§4 there). Independent walkers carrying a depth-uniform law of links, observed by the count
  beyond the surface row, with the transport law held fixed and the geometry entering only as cells per depth.
  **Obstruction, proved** (Proposition 5): exclusion has a closed linear mean law only for symmetric rates, so XI's
  SSEP framework cannot carry #226's directed laws; the smallest compatible subsets are listed.
- **Explanatory invariant** (§5 there). The order factorisation of the finite-horizon response,
  $y_t=\sum_jw_{t,j}\mathbf 1_{\{d\ge j\}}$ with $w\ge0$, $\sum w\le1$, together with the variance profile $\chi$.
  The relaxation spectrum is secondary.
- **Decisive result** (THEOREM.md). Theorem 1 with sharpness (Theorem 3) and necessity (Theorem 2).

## Physical assumptions the theorem needs, explicitly

1. Particles that do not interact, or that interact only by symmetric exclusion with symmetric rates
   (linear one-point duality). Directed transport requires the first.
2. A transport that keeps depth order: moves change depth by one, and the depth process does not depend on where
   along a layer a particle sits (a depth-uniform law). Paired moves are allowed only up to Massey's edge
   (#226 F3 (d)) for (1.1), and not at all for the conditional-law statement.
3. An observed region that is the far side of one cut in that order (or a few cuts, Proposition 4 (iii)).
4. No macroscopic uncertainty about the configuration's law: non-positive correlations. Under mixtures of
   different profiles (c′) still holds, but the macroscopic part then costs more as the particle number grows.
5. The forecast is a precomputed map that uses the fine law. The block counts do not evolve by a law of their own.

## Comparison with known results (searched; see LITERATURE.md)

Searches ran on Emergent Mind, Semantic Scholar, arXiv, OpenAlex and Lune. They found the ingredients, all known.
The sharp-front rate is the $N^{-1/2}$ Kolmogorov width of linear transport (Greif–Urban 2019; Arbes–Greif–Urban
2023). Widths of monotone classes go back to Konovalov, Leviatan and others; weighted Volterra singular numbers to
Birman–Solomyak. Widths of linear systems are Hankel singular values (Unger–Gugercin). Conditional-expectation
closure is Chorin–Hald–Kupferman's optimal prediction. For an absorbing interface the system is an infinite-server
queue without arrivals, and occupancy prediction with partial information about the initial content has been studied
(Sonenberg–Volodina–Challenor–Smith 2023). Their abstract gives no uniform information bound. One-point duality,
monotone couplings and negative correlation are textbook (Spitzer; Liggett; Massey; Borcea–Brändén–Liggett).
Not found in the searches: the combination stated here, uniform in size, rates, horizon and geometry, for the
conditional law, with matching necessity and sharpness, and the encoder-class split of #226's bounds. The
independent reviewer and the search agree: this is **a synthesis of known tools answering the lanes' question**,
not a new technique.

## Not claimed; open

The SSEP conditional-law version; an autonomous reduced law of size-independent dimension at fluctuation accuracy
(#226 F2 shows autonomous states without oscillation need a growing number at per-unit accuracy); the macroscopic
channel at an interface under arbitrary initial laws; the fold observation of #225/#234; convergence under
refinement (computed only); any statement about what the cone, the fields or the boundary are or do.

## Files

| File | Contents |
|---|---|
| `THEOREM.md` | Setting, Theorems 1–3, Propositions 4–6, proofs, what is not claimed |
| `BRIDGE_AUDIT.md` | Obligations 1–3: shared objects, F3 (c) audit and Proposition B, the two limits, common model and obstruction, invariant |
| `SELF_AUDIT.md` | Author's attacks on every claim, and the corrections they forced |
| `review/REVIEW.md` | Independent adversarial review (10 findings; reviewer's scripts and outputs beside it) |
| `LITERATURE.md` | The prior-art search: services, queries, what is known claim by claim |
| `extract/*.md` | Line-cited extracts of the four lanes' exact statements (read against the primary captures) |
| `scripts/` | `run_all.py` runs seven checks (about 35 s): `check_b_corrected.py` (the corrected Theorem 1 (b), with the reviewer's counterexample kept as a regression marker), `check_one_over_r.py` (bounds on #226's laws; reproduces #226 table F exactly), `check_limits.py` (two limits), `check_theorem1_exact.py` (exact conditional variances), `check_separation.py` (Theorems 2, 3), `check_particles.py` (SSEP duality and correlations, exclusion obstruction, coupling Monte Carlo), `check_quantile.py` (Proposition B1) |

Run: `cd scripts && /Users/will/Developer/obelisk/package/.venv/bin/python -I run_all.py`. The scripts are floating-point checks of the
proved bounds, not proofs. No Lean was written in this session.
