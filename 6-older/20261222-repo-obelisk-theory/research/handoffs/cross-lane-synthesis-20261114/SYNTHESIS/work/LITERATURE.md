# Prior art: what the literature search found

*Agent-written, 2026-11-14, after Will's direction to use Emergent Mind, arXiv and Semantic Scholar. All queries
were generic mathematics, with no names or project details. Abstracts were read; full texts were not. "Not found"
below means not found by these searches, not that it does not exist.*

## Searches run

| Service | Queries | Notes |
|---|---|---|
| Emergent Mind (arXiv index) | 14 semantic queries in two batches, 3 paper records | about 15 requests of the monthly allowance |
| Semantic Scholar | 13 keyword queries | 5 refused for rate (HTTP 429); 8 answered |
| arXiv API | 4 field queries | 1 hit |
| OpenAlex | 2 semantic queries, 1 full record | |
| Lune (peer-reviewed full text) | 1 sweep, 4 angles | no relevant hit (mostly ML venues) |

## What is known, claim by claim

**Theorem 3 (the sharp-front rate) is a known rate.** For linear transport with discontinuous data the Kolmogorov
$N$-width decays like $N^{-1/2}$: Greif and Urban, *Decay of the Kolmogorov N-width for wave problems* (2019,
arXiv 1903.08488); Arbes, Greif and Urban, *The Kolmogorov N-width for linear transport: exact representation and
the influence of the data* (2023, arXiv 2305.00066; Adv. Comput. Math.), who also prove $N^{-r}$ for data in
$H^{r-\epsilon}$. The usual first reference, Ohlberger and Rave (2016), was not retrieved in this session. THEOREM.md's
Theorem 3 is the discrete, time-averaged form of this rate, with an explicit lattice constant from the singular values
of the summation matrix. Arbes–Greif–Urban's "influence of the data" is the counterpart of the diffusion (Péclet)
cut-off seen in `check_limits.py`: smoother fronts give faster decay.

**The core of Theorem 1 (1.1) is classical approximation theory.** Kolmogorov and shape-preserving widths of
monotone (more generally $s$-monotone) function classes: Konovalov (2004–2005), Konovalov and Leviatan (2001–2003),
Gilewicz, Konovalov and Leviatan, *Widths and shape-preserving widths of Sobolev-type classes of s-monotone
functions* (J. Approx. Theory 2006); background in Lorentz, Golitschek and Makovoz, *Constructive Approximation:
Advanced Problems* (1996). Weighted Volterra singular numbers: Birman and Solomyak, *Estimates of singular numbers
of integral operators* (Russian Math. Surveys 1977). The exact statements in these sources were not read; the
independent review reached the same classification from memory (`review/REVIEW.md`, "Novelty").

**Widths of linear dynamical systems are Hankel singular values.** Unger and Gugercin, *Kolmogorov n-widths for
linear dynamical systems* (2018, arXiv 1806.09880). This is the classical observability picture the mission warned
against renaming. THEOREM.md's object is the initial-state response family weighted by the fluctuation profile $\chi$,
and its content is the order factorisation, which a Gramian spectrum does not see.

**Conditional-expectation closure is "optimal prediction".** Chorin, Hald and Kupferman, *Optimal prediction and the
Mori–Zwanzig representation of irreversible processes* (PNAS 2000) and *Optimal prediction with memory* (Physica D
2002). Theorem 1 is an explicit-error instance with block counts as the resolved variables.

**Independent walkers crossing into an absorbing set form an infinite-server queue without arrivals** (each particle
is "in service" until it crosses). Prediction of the number in system from the current state is studied there:
Whitt, *Predicting queueing delays* (Management Sci. 1999); and, closest in spirit,
Sonenberg, Volodina, Challenor and Smith, *Using infinite server queues with partial information for occupancy
prediction* (J. Oper. Res. Soc. 2023, 75(2) 262–277), on occupancy prediction when the elapsed times of the initial
content are unknown. From its abstract, it gives no uniform bound on how coarse that information may be. Theorem 1 (c)
is such a bound for the case without arrivals.

**Nonlinear widths with continuous encoders.** Cohen, DeVore, Petrova and Wojtaszczyk, *Optimal stable nonlinear
approximation* (2020, arXiv 2009.09907), stable manifold widths; also *Lipschitz widths* (arXiv 2111.01341, authors not
checked). Context for BRIDGE_AUDIT Proposition B, whose Borsuk–Ulam lower bound is the classical Alexandrov-width
argument.

**Exclusion.** Bénichou and Grabsch, *Exact microscopic one-body reduction in the symmetric exclusion process* (2026,
arXiv 2610.18626): the hierarchy of current–density correlations collapses at large scales. This bears on the
covariance channel of Investigations X–XI, not on Theorem 1. Proposition 5 (closed one-point law iff symmetric rates)
is folklore.

## What was not found

None of the searches returned a statement combining these: a bound on the conditional law of a conservative particle
system's interface count, given coarse block counts, that is uniform in system size, rates, horizon and geometry,
together with a matching necessity result (Theorem 2) and a sharpness result (Theorem 3). Nor did they return the
encoder-class split of #226's lower bounds (BRIDGE_AUDIT §2). On the evidence, the result is a **synthesis of known tools
applied to a question the lanes posed**, not a new technique. The sharp-front rate in particular is known.
