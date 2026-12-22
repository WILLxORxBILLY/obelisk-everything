tracker #226

# Prior-art audit: lumpability and aggregation (scout: skyfire)

Scope: the statements B, E, F, G, I and tool T7 from the brief, plus what turned up along the way for A, C, D, T1, T5 and T6. Not covered: T2, T3, T4 (Gramians, singular-value decay, n-widths). Those belong to the other scouts' literatures and I ran no searches for them.

Read levels: "full text" means I read the paper's own text, sometimes only the pages that bear on the claim, and I say which. "Abstract" means the abstract or listing page only. "Secondary" means another paper or a reference work describing the source. Every search query used generic mathematical terms only.

Conduct: I read robots.txt for people.tamu.edu (no relevant restriction) and arxiv.org (crawl delay 15 s; /abs and /html allowed) before fetching there. Every other site got one fetch each, which is not scripted or repeated access. I do not control the fetch tool's user-agent string. No fetch was refused. One host failed to resolve (math.pku.edu.cn, a DNS failure, not a refusal), and I did not retry it by another route. I downloaded no corpus and signed in nowhere. Two PDFs went into the tool cache only, and I pulled their text out in the session scratchpad with a short zlib script. Nothing was copied into the repository. No lapses to record.

---

## A. The smallest closed set of readings is span{C Q^k}

**Published.**
- Constrained linear lumping (Li and Rabitz; CLUE).
  - Li, G. and Rabitz, H., "A general analysis of exact lumping in chemical kinetics", Chem. Eng. Sci. 44(6) (1989) 1413-1430.
  - Li and Rabitz, "New approaches to determination of constrained lumping schemes for a reaction system in the whole composition space", Chem. Eng. Sci. 46(1) (1991) 95-111.
  - Ovchinnikov, Pérez Verona, Pogudin and Tribastone, "CLUE: exact maximal reduction of kinetic models by constrained lumping of differential equations" (arXiv:2004.11961; Bioinformatics 2021).
  - In the CLUE supplementary material (ar5iv), Proposition II.1 re-proves the Li-Rabitz criterion: L is a lumping iff the row span of L is invariant under the Jacobian. Algorithm 2 computes the smallest subspace that contains the observables' rows and is invariant under given matrices, and Proposition I.1 proves that it is minimal.
- For a linear system dx/dt = Mx the Jacobian is the constant M. The minimal constrained lumping is then the smallest M-invariant row space containing the observables, which is the Krylov span span{C M^k}. This last step is my inference: the CLUE supplement does not write the linear case out.
- The classical control version, Kalman's observable subspace, is outside this literature and I did not open a source for it.

**Relation:** same (the linear case of constrained exact lumping, and the classical observable/Krylov subspace). Nothing interface-specific.

**Read:** CLUE supplementary material, full text (ar5iv HTML). Li-Rabitz only as cited there (secondary).

**Related, different object.** Gilbert, E. J., "On the identifiability problem for functions of finite Markov chains", Ann. Math. Statist. 30(3) (1959) 688-697. The abstract defines a rank-type count n(e) per observed value, with sum n(e) <= N, and shows that sequences of length <= 2(N - D + 1) determine the law.
- This counts the hidden states needed to reproduce the whole law of the observed process. It is not the dimension of a linear observation closed under h -> hQ. Do not equate the two.
- Read: abstract and secondary listing only.

## B. Indicator readings of a partition are closed iff block-to-block rates are uniform

**Published.** This is the Kemeny-Snell (strong) lumpability condition, Kemeny and Snell, *Finite Markov Chains* (1960; 2nd ed. Springer 1976).
- It is cited as Theorem 6.3.2 by arXiv:2402.05513 and by Michel and Siegle (arXiv:2403.07618).
- It is p. 124 in Wikipedia's reference list.
- For continuous time, Buchholz calls it "ordinary lumpability": P. Buchholz, "Exact and ordinary lumpability in finite Markov chains", J. Appl. Probab. 31(1) (1994) 59-75.
- Wikipedia states the continuous-time rate form, citing Hillston (1995).
- Burke, C. J. and Rosenblatt, M., "A Markovian function of a Markov chain", Ann. Math. Statist. 29(4) (1958) 1112-1122, is the earlier origin of the question (bibliographic record only).

**Mapping.** With e' = Qe and a row reading h, (chi_b Q)(x) is the total rate from x into block b, counted with sign. So chi_b Q is constant on every block a exactly when the Kemeny-Snell condition holds. Equitable partitions of graphs are the same condition for an adjacency matrix. A search summary of arXiv:2005.00337 and related papers said so; I did not open those texts.

**Relation:** same. The use on the depth layers i - j = m is an application of the classical criterion.

**Read:** secondary (Wikipedia; Michel and Siegle full-text HTML, first half; search abstracts). I did not open Kemeny-Snell or Buchholz themselves, so the theorem number 6.3.2 comes from secondary sources.

**Not the same as Buchholz's "exact lumpability".** Buchholz's exact lumpability is the condition on the distribution side, uniform rates into a block. It is not B.

## C, D. Distance lower bounds on the dimension of a closed set

**Published, closest.**
- S. Zhang, M. Cao and M. K. Camlibel, "Upper and lower bounds for controllable subspaces of networks of diffusively coupled agents", IEEE Trans. Autom. Control 59(3) (2014) 745-750.
  - Theorem 2: for a connected simple undirected graph with single-integrator Laplacian dynamics, the dimension of the controllable subspace is at least the number of cells of the distance partition relative to the leaders.
  - Theorems 3-4: almost equitable partitions give upper bounds.
  - Read: full text, extracted from the PDF. The symbols were lost in extraction, so the statement is reconstructed from the surrounding words and the paper's own summary.
- A. Y. Yazicioglu, W. Abbas and M. Egerstedt, "Graph distances and controllability of networks", IEEE Trans. Autom. Control 61(12) (2016) 4125-4130, arXiv:1608.04309.
  - Theorem 3.2: rank of [B, (-L)B, ..., (-L)^{n-1}B] >= delta_L, the length of the longest "pseudo-monotonically increasing" sequence of distance-to-leader vectors. It holds for any positive weights.
  - Lemma 3.1 gives the technique: [(-L)^r]_ij = 0 for r < dist(i,j) and is nonzero at r = dist(i,j). This is walk counting with non-negative off-diagonal entries, so there is no cancellation.
  - With a single leader the bound is 1 + max distance. They credit that bound to Zhang, Camlibel and Cao (CDC 2011).
  - Section III remarks that the results extend to strongly connected digraphs.
  - Read: arXiv abstract page and ar5iv full text, through the fetch tool's summary of the sections named.

**Relation:** technique. By duality (observability of (Q, chi) is controllability of (Q^T, chi^T)), the triangular "first nonzero at the distance" argument in C is exactly Lemma 3.1 plus the staircase-rank step of Theorem 3.2.
- Those papers use point leaders (unit vectors) and undirected Laplacians. C observes indicators of sets and measures levels by distance to the exit states of O inside O.
- C has two observed sets separated by S, and it pairs with the stationary vector to show chi_O is not in the span. I did not find that two-set exit-level version published.
- D (one set, max(D_O + 1, L_O) + 1) has the same flavour as "1 + max distance to the leader" for a set-valued sensor. Also not found in this form.
- Partition form: arXiv:2404.03910 (directed distance-regular graphs) defines "distance-faithful" partitions, which have a singleton cell and at least eccentricity + 1 cells. This is related but is a definition, not a bound on invariant subspaces. Read: search snippet only.

**My judgment:** C and D are adaptations of a published technique to set indicators with an exit structure, not new methods. Any novelty is in the exit-level bookkeeping and the two-set count D_O + D_I + 3.

## E. When the minimal closed set is not a partition; the equality criterion

**Published.**
- (i) In the linear case, a Krylov sequence stops at the first power whose vector lies in the span of the earlier ones. So "equality iff f_{D_O+2} and g_{D_I+2} lie in the span" is the standard Krylov stopping criterion applied to the two-generator block Krylov space. This is classical, and I opened no specific source for it.
- (ii) Minimal linear lumpings need not be partitions:
  - CLUE supplement, Remark I.1, gives an example with overlapping observables (y2 = x2 + x3, y3 = x2 + x4).
  - Michel and Siegle, "Formal error bounds for the state space reduction of Markov chains" (arXiv:2403.07618; Performance Evaluation 2024) allow non-stochastic aggregation and disaggregation matrices. Definition 8 calls an aggregation "dynamic-exact" when Theta A = A Q (full-text HTML, first half).
  - P. Sonnentag, "Finding the smallest possible exact aggregation of a Markov chain" (arXiv:2507.11157, a bachelor's thesis) uses Arnoldi iteration. Its abstract says the method finds usable aggregations where the partition-based tool (Exlump) finds none. Read: abstract only.
- Coarsest-partition algorithms:
  - Derisavi, Hermanns and Sanders, "Optimal state-space lumping in Markov chains", Inf. Process. Lett. 87(6) (2003) 309-315, O(m log n). Abstract or listing only.
  - Valmari and Franceschinis, "Simple O(m log n) time Markov chain lumping" (TACAS 2010). Listing only.
  - Cardelli, Tribastone, Tschaikowski and Vandin, "Maximal aggregation of polynomial dynamical systems", PNAS 114(38) (2017) 10029-10034. Bibliographic record only.
  - These give the coarsest lumpable partition, which can be strictly larger than the minimal linear (Krylov) closed set.

**Relation:** E's equality criterion is a special case of classical Krylov termination. "Not a partition" is known in general (CLUE Remark I.1). G's diagonal-law example, a zero-sum invariant subspace, is a concrete instance and was not found published.

## F. The n x n lattice with single moves: 2n - 1, attained by laws uniform along diagonal layers

**Not found as a published statement.** Its parts are classical:
- the lower bound is the C technique above;
- "attained exactly by laws uniform along each layer" is B (Kemeny-Snell) applied to the layer partition, which yields a birth-death chain on 2n - 1 depths.

I found no published lumping of two walkers on a bounded path (or of one walker on a square grid) by the signed difference i - j with boundary-uniformity conditions.

Queries tried:
- "two independent random walks lumped by distance between particles lumpable Markov chain difference walk": hits were tree-valued chains, multinomial composition chains, and a hypercube grouped by distance. None matched.
- "lower bound on the number of states of a lumped Markov chain minimal lumping dimension observable distance": hits were bisimulation quotients and k-state approximation complexity. None matched.

**My judgment:** the count 2n - 1 is a direct consequence of the classical tools. What is specific to the interface is the identification of the laws that attain it. Calling that a theorem is fine; calling the method new is not.

## G. King moves: 2 floor((n-2)/2) + 3; the zero-sum invariant subspace of dimension N - ceil(N/2)

**Not found.** Searches for distance and equitable partitions with a singleton cell, and for lumping by distance, surfaced nothing on king-move lattices or on the half-chain with steps +1, -1, -2 killed at depths 1 and 2. I treat it as an unpublished computation. The minimal-partition part again rests on B. The non-partition part is an instance of E(ii).

## H. Not in my brief's list for this literature. No searches run.

## I. The no-crossing lemma

**Not found.** I ran no query aimed at this exact form. The nearby queries on lumpability, distance partitions and controllability bounds returned nothing like it. Its non-negativity and positivity mechanism is the same one as in Lemma 3.1 of Yazicioglu et al. (no cancellation with non-negative rates), but the statement itself was not seen. Treat it as unsearched, not as absent.

## T7. Quasi-lumpability and approximate aggregation: error bounds

- **Franceschinis, G. and Muntz, R. R.**, "Bounds for quasi-lumpable Markov chains", Performance Evaluation 20(1-3) (1994) 223-243, doi:10.1016/0166-5316(94)90015-9. Wikipedia gives the year as 1993. The volume is the 1994 issue, so cite 1994.
  - Content (secondary): perturb the rates slightly so that the chain becomes lumpable, then derive upper and lower bounds on performance measures.
  - Read: secondary (Wikipedia; search abstracts).
- **Dayar, T. and Stewart, W. J.**, "Quasi lumpability, lower-bounding coupling matrices, and nearly completely decomposable Markov chains" (SIAM J. Matrix Anal. Appl.). Seen as a search title only: NCD chains are quasi-lumpable.
- **Courtois, P. J.**, "Error analysis in nearly-completely decomposable stochastic systems", Econometrica 43(4) (1975) 691-709 (secondary; one source gives 1977, probably confusing it with his 1977 book *Decomposability*). Simon and Ando (1961) is the origin. The epsilon-dependent bound itself: not opened.
- **Buchholz (1994)**, as in B: exact and ordinary lumpability give exact results. Buchholz's later approximate-aggregation bounds were not opened.
- **Michel and Siegle (2024)**, the most usable for a finite-horizon step. Read: full text, first half only; the comparison section was cut off.
  - Theorem 5 (continuous time), with error e_t = pi_0 e^{Theta t} A - p_t:
    - ||e_t||_1 <= ||pi_0 A - p_0||_1 + integral_0^t <|pi_u|, |Theta A - A Q| 1> du;
    - an exponential form with (e^{t ||Theta||_inf} - 1)/||Theta||_inf;
    - when Theta is a generator and pi_0 a distribution, a linear form: initial error + t ||Theta A - A Q||_inf.
  - Theorem 11: the bounds are tight for non-negative A.
  - Theta and A may be arbitrary, so the reduced model need not be Markov.
  - **Caution:** these bound distribution (forward) errors through a defect matrix. They are not a finite-accuracy dimension count. To use them for "approximate rank over a horizon" you still need a construction of a small Theta with a small defect.

**Relation:** related tools. None of them gives a lower bound on the dimension needed for finite-accuracy prediction.

## T1. Uniformization

Jensen (1953) and Fox and Glynn, "Computing Poisson probabilities", CACM (1988), came up in search results only. **From memory, unconfirmed:** the truncation error of the uniformized series at K terms is at most the Poisson(Lambda t) tail P(N > K) in l1 for a probability vector. Not verified; open Fox-Glynn or a textbook before relying on it.

## T5. Bernstein-type inequality for exponential sums (confirmed)

P. Borwein and T. Erdélyi, "A sharp Bernstein-type inequality for exponential sums", J. reine angew. Math. 476 (1996) 127-142. Venue checked on the mathdoc record. Read: full text, pp. 1-3, extracted from the author-hosted PDF.

- Class: E_n = { a_0 + sum_{j=1..n} a_j e^{lambda_j t} : a_j, lambda_j real }, that is n + 1 terms with a constant first term.
- Theorem 3.2: Schmidt's inequality ||f'||_[a+delta, b-delta] <= c(n) delta^{-1} ||f||_[a,b] holds with c(n) = 2n - 1, in sup norms. Pointwise form: sup over nonzero f in E_n of |f'(y)|/||f||_[a,b] <= (2n - 1)/min{y - a, b - y} for y in (a, b).
- Theorem 3.3 gives a matching lower bound of order (n - 1)/min{y - a, b - y}. The absolute constant is garbled in my extraction; it looks like 1/(e - 1) but is unconfirmed.
- Theorem 3.1, the core: sup |f'(0)|/||f||_[-1,1] = 2n - 1 over the symmetric class with terms a_j e^{lambda_j t} + b_j e^{-lambda_j t}.

**Verdict:** the brief's statement is correct (class, constant 2n - 1, the delta^{-1} factor, sup norms). It follows from the pointwise form because min{y - a, b - y} >= delta on [a + delta, b - delta]. Earlier constants were Schmidt's c(n), Lorentz's, and the authors' own 4(n + 2)^3 (their paper on upper bounds for the derivative).

## T6. Phase-type and matrix-exponential concentration (partial)

- Aldous, D. and Shepp, L., "The least variable phase type distribution is Erlang", Stochastic Models 3(3) (1987): among order-n phase-type laws, the squared coefficient of variation is at least 1/n, with Erlang attaining it. Martingale proof. Read: secondary.
- O'Cinneide (1991, Ann. Appl. Probab.) proves that Erlang is also least variable in the majorization order. Read: secondary.
- Concentrated matrix-exponential distributions:
  - Horváth, Horváth and Telek, "High order concentrated matrix-exponential distributions", Stochastic Models (2020).
  - Mészáros and Telek, "Concentrated matrix-exponential distributions with real eigenvalues", PEIS (2022).
  - Secondary or abstract-level findings:
    - order N = 2n + 1 reaches a squared coefficient of variation below n^{-2.1} with complex eigenvalues;
    - with real eigenvalues the figure is below n^{-1.85} (these are numerical results);
    - the minimal-variation matrix-exponential distribution of order N is not known for N > 2.
- I did not search for O'Cinneide's "steepest increase" property or for any robust, quantile or sup-norm version.

## T2, T3, T4. Not covered (outside this literature; no searches run).

---

## Summary of verdicts

| Statement | Verdict | Closest source |
|---|---|---|
| A | same, classical | Li-Rabitz / CLUE; Kalman observable subspace |
| B | same, classical | Kemeny-Snell strong lumpability; Buchholz ordinary lumpability |
| C, D | technique published; the two-set exit-level form not found | Zhang-Cao-Camlibel 2014 Thm 2; Yazicioglu-Abbas-Egerstedt 2016 Thm 3.2 / Lemma 3.1 |
| E | the criterion is Krylov termination; "not a partition" known in general | CLUE Remark I.1 |
| F | not found; consequence of B and the C technique | |
| G | not found | |
| I | not found (not directly searched) | |
| T5 | confirmed | Borwein-Erdélyi 1996, Thm 3.2 |
| T7 | bounds exist, none on finite-accuracy dimension | Michel-Siegle 2024 Thm 5 the most usable |

**Classical versus interface-specific.** A, B and E are classical realization and lumping theory. C and D adapt a published network-controllability technique. F and G (exact counts and attaining laws on the lattice) and I were not found and may be specific to the interface. Even so, the methods behind F and G are classical.
