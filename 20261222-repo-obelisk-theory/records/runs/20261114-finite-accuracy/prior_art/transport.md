tracker #226

# Prior-art audit: conservative network transport and delay (statements F, G; tools T4, T5, T6; side notes on C and E)

Scout: skyfire (sources). Written 2026-11-14. Agent-written. Nothing here adopts anything: prior art can motivate a proposal, it never adopts one.
Every item says what was read: full text (I extracted the text of the PDF from the tool cache and read the theorem statements), abstract (abstract page only), or secondary (another paper's account of it). No PDF was copied into the repository.

Web conduct: requests went through the WebSearch and WebFetch tools, which identify as themselves. I read people.tamu.edu/robots.txt before the second request to that host (it disallows only /css/, /error/, /images/, /includes/; the paper paths are allowed). Every other host got one request each. Nothing was refused. No lapses to record.

Each item below keeps three things apart: what the source says, how it maps onto Obelisk, and my own judgment.

---

## T5. Bernstein-type inequality for exponential sums (Borwein and Erdelyi, 1996): CONFIRMED, with two corrections

**Source.** P. Borwein and T. Erdelyi, "A sharp Bernstein-type inequality for exponential sums", J. reine angew. Math. 476 (1996) 127-142. Author's preprint: https://people.tamu.edu/~terdelyi/papers-online/crelle2.pdf ; record: https://geodesic.mathdoc.fr/item/JRAM_1996__476_153831 . **Read: full text** (statements in Sections 1, 3 and 8, and the proofs of Theorems 3.2 and 3.3).

**What it says.**
- The class (Section 1): E_n = { f(t) = a_0 + sum_{j=1..n} a_j e^{lambda_j t} : a_j, lambda_j real }, that is n+1 terms with a constant first term.
- Theorem 3.1: sup over nonzero f in Ẽ_2n of |f'(0)| / ||f||_[-1,1] = 2n - 1, where Ẽ_2n = { a_0 + sum_{j=1..n} (a_j e^{lambda_j t} + b_j e^{-lambda_j t}) } with everything real. The value is exact.
- **Theorem 3.2 (the tool):** for every n and every y in (a, b), sup over nonzero f in E_n of |f'(y)| / ||f||_[a,b] <= (2n - 1) / min{y - a, b - y}. The norm is the sup norm on [a, b]. The proof notes that E_n sits inside Ẽ_2n and applies Theorem 3.1 after a linear substitution.
- The interval form the brief quotes follows at once: ||f'||_[a+δ, b-δ] <= (2n-1)/δ · ||f||_[a,b] for 0 < δ < (b-a)/2. The paper's introduction states this form as Schmidt's inequality with c(n) = 2n-1. **The brief's statement is correct.**
- Theorem 3.3 (sharpness): sup |f'(y)| / ||f||_[a,b] >= (1/(e-1)) · (n-1) / min{y-a, b-y}. So the linear growth in n is sharp up to an absolute constant. The extremal functions are Chebyshev polynomials composed with an exponential.
- Theorem 3.4 (Nikolskii type): ||f||_[a+δ, b-δ] <= 2^{2/p} ((n+1)/δ)^{1/p} ||f||_{L_p[a,b]} for p in (0, 2].
- Remark 8.2: Theorems 3.2 and 3.4 extend "trivially" to the class E*_n of sums of P_{k_j}(t) e^{lambda_j t} with real lambda_j, where the P are real polynomials and the degrees satisfy sum (k_j + 1) = n. **Check the indexing against E_n before using it:** E_n has n+1 terms, but this remark counts to n. Remark 8.3 extends only the Nikolskii inequality, Theorem 3.4, to complex exponents and complex coefficients.

**Correction 1 (exponents must be real).** The constant 2n-1 is proved only for real exponents. My own elementary check, which is not from the paper: no Bernstein inequality whose constant depends only on n can hold for complex exponents. For example, cos(ωt) is a sum of two exponentials with exponents ±iω, and its derivative has sup norm ω. That is unbounded while n stays fixed. Erdelyi, "Inequalities for exponential sums", Sb. Math. 208 (2017) 433-464 (https://www.mathnet.ru/eng/sm8670), treats complex exponents. **Read: abstract only.** The abstract states L_2-type point bounds for purely oscillatory sums. I did not confirm any sup-norm derivative bound for complex exponents.

**Correction 2 (repeated exponents).** For a generator with repeated eigenvalues (Jordan blocks), use the E*_n extension of Remark 8.2, not E_n itself.

**How it maps onto Obelisk.** Take an autonomous linear state of dimension m that predicts a reading, h e^{tA} x_0. That reading lies in E*_{m} (more precisely, in a class with at most m exponential terms) whenever A has real spectrum. This holds for any reversible Markov generator, and for any real-diagonalisable surrogate. If A has complex eigenvalues, Theorem 3.2 does not apply.

**My judgment (a derivation, not reviewed).** This is how T5 would give a lower bound that does not vanish. Suppose a reading g must rise by Δ within time τ on a fixed horizon. Suppose also that some f in the class approximates g to within ε in sup norm. Then f must rise by at least Δ - 2ε, so ||f'|| >= (Δ - 2ε)/τ somewhere inside. Theorem 3.2 bounds ||f'|| by (2m-1)(||g|| + ε)/δ. So m >= (1 + (Δ - 2ε)δ / (τ(||g|| + ε)))/2.
The bound has teeth only if the readings of the actual conservative laws contain features that sharpen as the band count grows. Those would be front-like rises whose width τ shrinks with n. Whether the readings have them is the open question, not something this source settles.
An approximant with complex spectrum escapes the bound. Its oscillation frequencies are not free for a Markov generator, though: by Gershgorin, its eigenvalues lie in a disc of radius q_max around -q_max, where q_max is the largest total exit rate. So a version of the argument restricted to Markov approximants may survive, with constants that depend on q_max.

---

## T6. Order versus variability for phase-type and matrix-exponential distributions

### Aldous and Shepp (1987)
**Source.** D. Aldous and L. Shepp, "The least variable phase type distribution is Erlang", Comm. Statist. Stochastic Models 3(3) (1987) 467-473. The eScholarship copy (https://escholarship.org/content/qt7w51x4rb/qt7w51x4rb.pdf) is a scanned image. I could not read its text, and I did not try another route.
**Read: secondary.** Two accounts agree. Arnold, "Majorization: here, there and everywhere", Statist. Sci. 22 (2007) 407-413, Section 6, arXiv:0801.4221 (full text read). Battagliola and Peralta, arXiv:2604.26304, Eq. (1) (full text read via HTML).
**Statement (as those accounts give it).** "Order n" means the least number of transient states in any representation. Among phase-type distributions of order n, the Erlang (gamma(n, λ)) distribution has the smallest coefficient of variation. So SCV >= 1/n, with equality for Erlang. Arnold says the proof uses martingale methods; that comes from a listing, and I have not confirmed it.

### O'Cinneide (1991): a robust, majorization version
**Source.** C. A. O'Cinneide, "Phase-type distributions and majorization", Ann. Appl. Probab. 1 (1991) 219-227. The Project Euclid page returned nothing to the fetch tool.
**Read: secondary** (Arnold 2007, Section 6, full text). Per Arnold: the Erlang T* of order n satisfies T* <=_L T in the Lorenz order for every phase-type T of order n. This is the "robust" generalization the brief asks about. The Lorenz order controls every convex measure of spread, not only the variance.

### The steepest-increase property (O'Cinneide 1999; Yao 2002), and a sharp form
**Sources.** C. A. O'Cinneide, "Phase-type distributions: open problems and a few properties", Stoch. Models 15 (1999) 731-757 (not opened). R. Yao, "A proof of the steepest increase conjecture of a phase-type density", Stoch. Models 18 (2002) 1-6 (not opened).
The account I read is Q.-M. He, G. Horvath, I. Horvath and M. Telek, "Moment bounds of PH distributions with infinite or finite support based on the steepest increase property", Adv. Appl. Probab. 51 (2019) 168-183, doi:10.1017/apr.2019.7. Author copy: https://www.engineering.uwaterloo.ca/~q7he/Z_PDF_PS_Published/2019_AAP_PHD_Bounds.pdf . **Read: full text** (Section 2 and Theorem 2).
**What it says.**
- (He et al., Section 2) The density f of any phase-type distribution with a representation of size m satisfies f'(t)/f(t) <= (m-1)/t for t > 0. Equivalently, f(t)/t^{m-1} is non-increasing. O'Cinneide (1999) first published and partly proved this; Yao (2002) completed the proof.
- He et al., Lemma 1 (sharp form): f'(t)/f(t) <= (m-1)/t - λ, where -λ is the eigenvalue of the sub-generator with the largest real part. Equality holds for Erlang(m, λ).
- Corollary 2.1: such a Y is stochastically smaller than or equal to Erlang(m, λ), with the moment bounds that follow.
- Theorem 2: a phase-type distribution conditioned to a finite support (0, B), with a representation of size m, has SCV >= 1/(m(m+2)).

**My judgment (derived here, not found in a source, not reviewed).** The steepest-increase property already gives a quantile, or "robust", version of order versus variability for phase-type distributions. Since f(u) <= f(s)(u/s)^{m-1} for u >= s, and F(s) >= s f(s)/m, it follows that F(t) <= F(s)(t/s)^m for s < t. So the time to go from probability p to probability p' > p is at least a factor (p'/p)^{1/m}. A phase-type front cannot sharpen faster than this at order m.

### Matrix-exponential (signed) distributions: what is proved and what is numerical
- Horvath, Safar, Telek and Zambo, "Concentrated matrix exponential distributions", EPEW 2016, LNCS 9951, 18-31. Not opened; cited through Battagliola and Peralta.
- G. Horvath, I. Horvath and M. Telek, "High order concentrated (non-negative) matrix-exponential functions/distributions", arXiv:1901.08627; published version Stoch. Models 36(2) (2020) 176-192, citation taken from Battagliola and Peralta. **Read: abstract only.** The method is numerical optimization over a "hyper-trigonometric" representation. The abstract says no symbolic construction of the most concentrated functions is available.
- A. Meszaros and M. Telek, "Concentrated matrix exponential distributions with real eigenvalues", Probab. Engrg. Inform. Sci. 36(4) (2022) 1171-1187. **Read: abstract only.** The most concentrated ME distribution of order N = 2n+1 with **real** eigenvalues has SCV below n^{-1.85}, reported from computation ("our investigations show"). The abstract also says complex-eigenvalue constructions reach below n^{-2.1}. Neither is stated as a theorem.
- M. L. Battagliola and O. Peralta, "Optimization-free concentrated matrix-exponentials", arXiv:2604.26304 (April 2026). **Read: full text via arXiv HTML** (Theorem 6, Corollary 7, Section 5). It gives an explicit family, a Fejer kernel raised to a logarithmic power times e^{-t}, of minimal ME order n_m = 2 r_m(m-1) + 1 with r_m = ceil(log m). Theorem 6 proves SCV = Θ(log m / m^2) = Θ(log^3 n / n^2), with no explicit constants. Corollary 7 then gives SCV = o(1/n), so the family beats Erlang asymptotically. The crossover is near n ≈ 7260 (their Table 1).
- **What is open (their Section 5):** whether a closed-form family reaches Θ(n^{-2}). **Not found anywhere I read:** a proved lower bound on the SCV of ME distributions of order n. I do not know of one; that is not evidence that none exists.

**How it maps onto Obelisk, and my judgment.** These sources separate two compression rates for a delay-like, front-like reading.
- Positive (Markov, phase-type) surrogates of dimension m make fronts of relative width about m^{-1/2} (Aldous and Shepp; steepest increase).
- Unrestricted linear (signed matrix-exponential) surrogates can reach about m^{-1}, up to logarithms. The log-free m^{-1} rate is numerical only; the log^{3/2} version is proved by Battagliola and Peralta.
This bears directly on the request's split between "an autonomous Markov state" and a general linear state. Whether an approximate state must itself be a Markov chain, or may be any linear system, changes the asymptotic rate by a square root. The transfer has a limit. These results concern absorption-time densities or CDFs. An Obelisk reading, the mass on one side of the interface, is a linear functional of e^{tQ}e_0 and need not be a CDF or monotone. So the transfer holds only where the reading at issue is a hitting-time or passage-time quantity.

---

## T4. Kolmogorov n-width: transport-dominated versus diffusive problems

**Sources.**
- C. Greif and K. Urban, "Decay of the Kolmogorov N-width for wave problems", arXiv:1903.08488 (published in Appl. Math. Lett. 2019; the venue is from memory, unconfirmed). https://ar5iv.labs.arxiv.org/html/1903.08488 . **Read: full text (HTML).** Theorem 4.5: for the 1D wave equation with speed parameter μ in [0,1] and discontinuous data, the solution manifold in L_2 has d_N >= (1/4) N^{-1/2}. For the same N^{-1/2} limit on first-order linear transport it cites M. Ohlberger and S. Rave, "Reduced basis methods: success, limitations and future challenges", Proc. Algoritmy 2016 (not opened). For exponential or fast decay in the elliptic and parabolic case it cites Buffa, Maday, Patera, Prud'homme and Turinici, ESAIM M2AN 46(3) (2012) (not opened).
- F. Arbes, C. Greif and K. Urban, "The Kolmogorov N-width for linear transport: exact representation and the influence of the data", arXiv:2305.00066 (v3 Nov 2024). **Read: abstract only.** It gives an exact representation of the N-width via Fourier analysis for half-wave-symmetric data, and decay of order N^{-r} for data in H^{r-ε}. So the rate is set by the smoothness of the data; N^{-1/2} is the discontinuous-data case.

**How it maps onto Obelisk.** These are widths of parametrized families of PDE solutions, with the parameter being speed, and the family running over time and parameter. They are not widths for one fixed finite generator observed over a horizon. The analogous Obelisk object is the image, under the finite-horizon observability operator, of the set of initial patterns. The linear-algebra fact that the n-width of the image of a unit ball under a compact operator between Hilbert spaces equals its singular values (Pinkus, *n-Widths in Approximation Theory*, 1985) is **from memory, unconfirmed**.

**My judgment.** The transport-versus-diffusion contrast transfers as a heuristic. The N^{-1/2} barrier comes from shifted discontinuities, and the rate improves with data smoothness. This suggests the answer to the finite-accuracy question turns on whether the actual interface laws propagate sharp fronts across depth (drift-dominated depth chain) or smear them (diffusion-dominated). It also turns on how rough the admissible initial patterns are. That is a statement to test on the actual generators. It is not a substitute for them, and "transport-dominated" must not be assumed for Obelisk.

---

## F. The lattice with single moves (bound 2n-1, attained exactly by depth-chain laws): NOT FOUND as such; ingredients are classical

- The lumping criterion used is Kemeny and Snell's strong lumpability (Statement B). It is standard, and other scouts own it.
- I found no paper that lumps a nearest-neighbour walk on the n×n grid onto the diagonal layers i - j = m (with reflecting edges), or that proves that only diagonal-uniform laws attain a lower bound on the dimension of a closed set of readings.
- Search discovery only, not opened and not evidence: an arXiv paper on stochastic oscillators (arXiv:2505.10256) appears, from the snippet, to project a 2D grid walk onto diagonals y = x + r, with boundary truncation. It would be worth opening before claiming novelty for the projection step. It is not a match for the "attained exactly by" part.
- Queries tried: "two-dimensional random walk lumpable projection onto diagonals i-j birth-death chain exact lumpability grid"; together with the lumpability and observability searches below.
- **Judgment.** The equality characterisation in F looks specific to this interface set-up. Its proof ingredients, Krylov dimension plus lumpability plus a birth-death chain having 2n-1 states, are classical.

## G. The lattice with king moves (2·floor((n-2)/2) + 3; zero-sum invariant subspaces of the half-chain): NOT FOUND
No source found. Queries: the grid-lumpability query above, plus the observability and distance queries under C. I did not search specifically for invariant subspaces of killed skip-free chains with steps +1, -1, -2; a skip-free or "ladder" chain literature search is the next step if wanted.

## Side note on C and E (owned by other scouts; recorded because it surfaced here)

**C, the technique.** The structure of C's proof is the dual, observability form of the known distance-based lower bounds on controllable-subspace dimension in networks. That structure is: entries of powers vanish below graph distance and are non-zero at it, with non-negative weights so nothing cancels, and the resulting triangular independence.
- A. Y. Yazicioglu, W. Abbas and M. Egerstedt, "Graph distances and controllability of networks", IEEE TAC 61(12) (2016); arXiv:1608.04309. **Read: full text (HTML).** Lemma 3.1: [(-L)^r]_ij = 0 for r < dist(i,j) and is non-zero at r = dist(i,j). Theorem 3.2: rank of the controllability matrix >= δ_L, the length of the longest "pseudo-monotonically increasing" sequence of distance-to-leaders vectors. It holds for every positive weighting (strong structural), for x' = -Lx + Bu with L a symmetric weighted Laplacian of an undirected connected graph.
- The single-leader bound "max distance + 1" is attributed there to Zhang, Camlibel and Cao, IEEE CDC 2011. That paper was not opened.

**Relation.** This is the technique only. C differs in four ways: it is for a non-symmetric Markov generator; the outputs are set indicators; distance is measured to exit states; and it adds the stationary-vector pairing, which gives the +3. So C is not the same result, but its triangular step is prior art. Statement A, the Krylov/observable subspace, is classical realization theory.

**E and "two masses".** In the ion-channel literature on aggregated Markov models, one path is observed through a two-class (open/closed) label. That literature has classical counts. Dwell times in a class are mixtures of at most as many exponentials as the class has states (Colquhoun and Hawkes 1981). At equilibrium, at most 2·n_O·n_C parameters are identifiable (Fredkin, Montal and Rice 1985; Fredkin and Rice 1986). There is also the Bauer-Kienker uncoupled canonical form.
**Read: secondary only**, via Siekmann et al., "Modelling ion channels with a view towards identifiability", arXiv:2510.26728, Sections 1 and 3.1-3.3 (first part of the HTML).
**Relation: merely related.** Those results concern path-level data from a single trajectory, which carry more information than the ensemble masses that Obelisk's closed readings track. They should not be equated with A or E.

**Compartmental identifiability (merely related).** Linear compartmental models have distance-based identifiability results (Bortner, Gross, Meshkat, Shiu and Sullivant on bidirectional trees; Meshkat and Sullivant 2014). These came up in snippets only and were not opened. They concern parameter identifiability, not the dimension of the observable subspace.

---

## Tools not covered here
T1, T2, T3 and T7 belong to other scouts' literatures and were not searched by me. Only Battagliola and Peralta mention numerical inverse Laplace transformation, which touches T1 tangentially.

## Searches run (13 queries)
1. Borwein Erdelyi sharp Bernstein-type inequality exponential sums (2n-1)/delta
2. Aldous Shepp least variable phase type distribution is Erlang
3. concentrated matrix exponential distributions minimal squared coefficient of variation order n
4. O'Cinneide phase-type open problems density cannot increase too steeply order n
5. Kolmogorov n-width linear transport slow decay n^{-1/2} versus exponential decay diffusion reduced basis
6. Hurtado Kirosingh generalizations of the linear chain trick Erlang delays
7. Hankel singular values of a pure time delay ... Glover Partington
8. Bernstein-type inequality exponential sums complex exponents Erdelyi
9. graph distances lower bound rank controllability observability ... distance-to-leaders
10. compartmental system observability structural identifiability graph distance
11. two-dimensional random walk lumpable projection onto diagonals
12. Fredkin Rice aggregated Markov processes identifiability
13. (fetches only after this)

**Linear chain trick.** P. J. Hurtado and A. S. Kirosingh, "Generalizations of the 'linear chain trick'", J. Math. Biol. 79 (2019) 1831-1883, arXiv:1808.07571. **Read: search snippet only, not opened.** It is a modelling framework, giving ODE forms for Erlang and phase-type dwell times. It contains no error bound on order versus delay accuracy as far as the snippet shows.

**Pure delays and Hankel singular values.** Glover, Lam and Partington, "Rational approximation of a class of infinite-dimensional systems I: singular values of Hankel operators", Math. Control Signals Systems 3 (1990) 325-344, bounds Hankel singular values for rational-times-exponential symbols. **Read: search snippet only, not opened.** I did not confirm the claim that a pure delay's Hankel operator has all singular values equal to one. It is a natural reference for the "delay cannot be compressed" side, and is worth opening next.
