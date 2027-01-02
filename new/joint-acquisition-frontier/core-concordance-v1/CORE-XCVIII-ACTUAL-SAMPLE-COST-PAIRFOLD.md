# Core XCVIII — The exact polynomial PairFold acquisition theorem has an exponential physical sample price

This resolves a particular unpriced bridge in the original December geometric/entropy programme. It does **not** replace its exact arithmetic theorem, prove a complexity-class separation, or stipulate probability as an Obelisk primitive. We use the stochastic walk only in the already-declared PairFold interpretation, and separate independent physical draws from exact rational expectation access.

## Primary source concordance

- [F08 / Paper-frontier 07-walk, Acquisition.md at 5e321d414e](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e321d414e/new/paper-frontier/07-walk/Acquisition.md), especially its price theorem, moment basis and independent path proof (Claude reader LW-R8-93). Its all-size r=m(m−1)/2 exact reads, ceil(m/2) installed taps, deadline m−1 theorem is retained unchanged. It explicitly distinguishes a scalar exact expectation and a single draw.
- [F06 / Cold-start, Proof.md at 7d0803f78d](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d0803f78d/new/cold-start/Proof.md), §§1.2–1.5, 3.2–4 (LW-R61-02–07): exact scalar observation spans, unknown versus known table, exponential offline word synthesis vs polynomial online, and weaker F18 turn menu vs ordered braid. The shared principle is that exact rank determines algebraic identifiability, not the cost of acquiring each row. We do not identify its binary cold-start observation with the real-valued PairFold expectation.
- [Original PairFold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44), and [EndpointKernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L5-L29).
- [Core XCVII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1b7200d989c7a7820abb463ea18e0c09001387bc/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md): the parallel physical measurement issue in R-046 exact dynamism. Neither exact rank nor exact finite-basis positivity substitutes for a physical-resolution certificate.

## Theorem

Let n≥4 bins, m=n−1 cuts, T=m−1=n−2. Prepare either of two sorted two-walker distributions on the triangle. The reference is the stationary sort of two independent uniform bin positions; the alternative adds the four-entry signed rectangle of amplitude 0<α≤1/n²:
- +α at (0,T) and (1,T+1);
- −α at (0,T+1) and (1,T).

Both are valid distributions, have identical two endpoint marginals, and have the same supplied sealed PairFold dynamics: at each tick, select one walker and one direction uniformly; hold a blocked attempt, and sort for readout.

Grant independent fresh preparations of the chosen distribution. A shot selects a tick t≤T and a cut i, and returns the Bernoulli indicator of the maximum endpoint being ≤i (or the minimum endpoint version). Times and cuts may be chosen adaptively using previous shots. The two candidates, amplitude, dynamics and all cuts are given to the controller.

Then for any fixed two-sided error e in (0,1/2), the optimal worst-case number of such shots is

\[
N=\Theta_e(\alpha^{-2}T4^T).
\]

For α=1/n² this is \(\Theta_e(n^4(n-2)4^{n-2})\). No earlier-tick reading distinguishes the pair, and the optimal one-shot information coefficient at the minimum deadline is attained by the installed central cut \(i=\lfloor T/2\rfloor\). Its exact normalized coefficient converges to 32/(3π). Thus even full knowledge of the two candidates, unlimited installation and adaptive choice do not remove the exponential sample barrier. The original exact expectation algorithm, by contrast, distinguishes this pair by one nonzero late reading.

## Proof

1. The symmetric unsorted lift of the stationary preparation is uniform on the square; the lift of the difference is Vsym=(V+Vᵀ)/2. All reference probabilities at the four changed off-diagonal entries are 2/n²; the chosen amplitude preserves positivity. Row and column sums of the triangle difference vanish. Its upper double-prefix difference X has exactly one nonzero entry X_{0,T}=α; the symmetric H=X/2 lift has two corners α/2 at (0,T),(T,0).

2. As in the pinned primary derivation, the prefix evolves H_{t+1}=(AH_t+H_tA)/4 with cut-path adjacency A. From diagonal (i,i) to either corner has distance T; early read differences vanish identically. At t=T exactly the monotone paths contribute; the two equal reflections cancel the factor 1/2. For every cut, the exact shift is

\[
\Delta_i=\alpha\binom T i/4^T.
\]

The reference remains stationary, so its maximum endpoint CDF is \(p_i=(i+1)^2/n^2\). Minimum endpoint CDF is the reflected complement of maximum; the same bound holds by symmetry, since its signed shift is opposite.

3. For a one-bit observation, the relative entropy of the alternative Bernoulli distribution against the reference is bounded by its χ² divergence, \(\Delta_i^2/[p_i(1-p_i)]\), from log x≤x−1. This includes extreme cuts. Write \(C_i=\binom T i^2/[16^T p_i(1-p_i)]\).

The exact maximizer does not require optimization by search. For 0≤i<T, set x=i+2. The ratio C_{i+1}/C_i is

\[
\frac{(n-x)(n-x+1)(n+x-1)}{x^2(n+x)}.
\]

If x≤n/2, then n−x≥x, n−x+1≥x+1, and the ratio exceeds one since (x+1)(n+x−1)>x(n+x). If x≥(n+1)/2, n−x≤x−1 and n−x+1≤x, so it is strictly below one. Consequently the unique maximizer is i*=floor(T/2), exactly among the originally installed cuts. With p_{i*}→1/4 and Stirling's central binomial estimate, we have

\[
T4^T C_{i*}\longrightarrow \frac{32}{3\pi}.
\]

This maximizes the exact χ² bound, not necessarily finite-amplitude KL; for α≤n^-2 the small-shift relative entropy asymptotic is uniform because the relative perturbation tends to zero (the maximum absolute shift is exponentially small and the smallest p or 1−p is order n^-2). Hence it also gives the asymptotically optimal KL coefficient up to the usual factor 1/2.

4. A deterministic or randomized adaptive experiment of at most N independent shots has transcript KL at most N α² max C_i, by the chain rule conditional on each history, including algorithmic randomness. For the two errors ≤e, TV≥1−2e, and Pinsker gives N α² max C_i≥2(1−2e)². This is the claimed lower bound, including all adaptive panels. Bounded worst-case N is the resource here; no assumption of independent adaptive choices is needed.

5. Upper bound: take only the central cut at deadline T on independent preparations. Its two Bernoulli means differ by \(\Delta_{i*}=\Theta(\alpha 2^{-T}/\sqrt T)\). Threshold the empirical frequency at the midpoint of the two candidate means. Variance ≤1/(4N); Chebyshev gives both errors ≤1/(N Δ²), hence N=O_e(α^-2 T4^T). No tomography or unknown weighting is needed.

## Reproducibility and scope

The companion replay independently evolves integer prefix arrays and exact rational unsorted two-walker arrays on n=4..40, checking every cut at every tick, including zero earlier response. It computes every exact rational one-shot χ² coefficient prior to displaying a scaled float. The finite checks are supplementary to the general proof. No new native or Lean execution is claimed.

This is a concrete interface-level complexity separation (exact expectation queries versus independent binary samples at the fixed deadline), not an unconditional computational lower bound. Joint endpoint measurement, coherent multi-copy measurements, different dynamics, controlled reversible access or later observation times are different contracts. The proof does not extrapolate to them. No worldwide novelty claim: the ingredients are classical path counting, statistical decision theory and central-binomial asymptotics, used to derive the specific sharp sample-price law for the prior Obelisk construction.

## Implication for the shared execution fixture

Use five distinct columns: exact evaluation count, observation precision, statistical repetitions, primitive contact/return cost, and physical validation. A polynomial exact real/rational reconstruction does not become a polynomial physical acquisition merely because its determinant is nonzero. This restores the standard-complexity requirement alongside Dec21 entropy and geometry, and directly connects the earlier Claude evidence families F06 and F08. Unlike the native critical binary exponential, the exponential here is the independent-draw price of resolving a path-propagated small signal; neither implies the other without an explicit interface theorem.
