tracker #226

# Prior-art audit: Krylov subspaces and distance bounds (statements C, D, H; tool T1)

Scout: skyfire. Date 2026-11-14. Agent-written. Prior art can motivate; it adopts nothing.
Each entry keeps apart (a) what the source says, (b) how it maps onto the statement, (c) my judgment.
"Read" levels: full text = I read the theorem and proof in the HTML rendering (ar5iv) via a fetch
tool that summarises; I did not read every page line by line. Search-snippet-only items are marked
and are not evidence.

## Web conduct record (for the lead to copy into RESULTS.md)

- Fetches: ar5iv.arxiv.org (8 requests: 1608.04309 twice, robots.txt, 2008.07495, 1010.3231, 1304.1205,
  1608.02256, 1809.07110, 2403.07618), arxiv.org/abs (2 abstracts), rug.nl (1 PDF, binary, not readable;
  no local PDF tool, nothing installed), maths.ox.ac.uk (1 request, HTTP 403; not retried by any route).
- Possible lapse: I read ar5iv.arxiv.org/robots.txt only after my third request to that host (it
  allows everything except /log/, no crawl delay, so no request broke it). I did not read robots for
  arxiv.org, rug.nl or maths.ox.ac.uk; each got one or two single requests, none scripted. The tool's
  default user-agent was used throughout; I set none. I cannot write RESULTS.md (brief restricts me to
  this folder), so the lead should record this.

## Statement C (two sets, distance to exit, +3)

**Closest published result.** Yazicioglu, Abbas, Egerstedt, "Graph distances and controllability of
networks", IEEE Trans. Automatic Control 61(12):4125-4130, 2016; arXiv 1608.04309.
https://ar5iv.arxiv.org/html/1608.04309 (full text read, Sec. III).
- (a) Model x' = -Lx + Bu, L weighted Laplacian of a connected undirected graph with positive weights,
  B = columns that are indicators of single leader nodes. Lemma 3.1: the (i,j) entry of (-L)^r is zero
  for r < dist(i,j) and nonzero for r = dist(i,j), for every positive weighting (no cancellation).
  Theorem 3.2: rank of the controllability matrix >= delta_L, the length of the longest
  "pseudo-monotonically increasing" sequence of distance-to-leaders vectors. Proof: the vectors
  (-L)^{r_p} b_{alpha(p)} form a staircase. An unnumbered paragraph "(Directed Networks)" at the end
  of Sec. III says Lemma 3.1 and Thm 3.2 extend to strongly connected directed networks. Tight
  examples are given (path with leaf leader, cycle with two adjacent leaders). Observability duality is
  not discussed. It credits the single-leader bound "1 + max distance to the leader" to Zhang,
  Camlibel, Cao (CDC 2011) [16] and the multi-leader bound mu_L = max over nodes and leaders of
  distance + 1 to Zhang, Cao, Camlibel, IEEE TAC 59(3):745-750, 2014 [17] (Eq. 19-20:
  rank >= delta_L >= mu_L).
- (b) Mapping. C is the observability dual (rows chi Q^k = columns (Q^T)^k chi^T), and its proof is the
  same staircase-with-no-cancellation technique. Differences, precisely:
  1. Outputs. Published bounds use single-node leaders/sensors; C uses indicators of whole sets O and I.
     In C the "distance" is not distance to a sensor node but distance, inside O, to an exit state of O.
     That arises because columns of Q sum to zero (1Q = 0), so chi_O Q = -chi_{not O} Q is supported only
     at exit states of O and entry states outside O; the leader-follower papers have no analogue of this
     step.
  2. Matrix class. Published: weighted Laplacians (undirected; directed strongly connected by remark).
     C: an irreducible generator with arbitrary non-negative directed rates; columns sum to zero. A
     Laplacian is (up to sign and transpose) a generator, so the class is comparable, but the results
     are phrased for different input vectors.
  3. The "+3" and the separating middle set S with no O-I transitions; the pairing with the positive
     stationary vector to show chi_O is outside the span of the derivative readings: not found in any
     source I opened. The variant max(D_O, D_I) + 2 with direct O-I transitions: not found.
  4. Equality cases: Yazicioglu et al. give tight examples only (no characterisation); statement E's
     criterion is the standard fact that the Krylov sequence closes at the first dependent vector,
     applied to two generators. Not a published interface-specific result as far as I found.
- (c) Judgment: relation = technique (with C a new specialisation: set indicators, generator, exit
  distance, two sets separated by a middle set). Not the same result. Confidence medium-high that the
  technique is the published one; medium that the exact two-set +3 statement is unpublished (I did not
  search the zero-forcing / output-controllability literature exhaustively).

**Supporting classical facts.**
- Ahmadi, Alinaghipour, Cavers, Fallat, Meagher, Nasserasr, "Minimum number of distinct eigenvalues of
  graphs", Electron. J. Linear Algebra 2013; arXiv 1304.1205. https://ar5iv.arxiv.org/html/1304.1205
  (full text read for Thm 9, Cor 10). Thm 9: a unique shortest path of length d gives q(G) >= d+1 for
  all symmetric matrices with graph G. Cor 10: for non-negative A in S(G), q(A) >= diam(G)+1; the
  unique-path hypothesis is needed for signed matrices. The classical adjacency-matrix version is
  credited there to Brualdi and Ryser, Combinatorial Matrix Theory (1991) (not opened). Mapping: same
  no-cancellation mechanism as C's "rates non-negative, no cancellation"; the paper's remark that signs
  break it is the reason C needs non-negative rates. Note direction: distinct eigenvalues bound the
  minimal polynomial from below; C bounds a single Krylov space from below, which is stronger and needs
  the vector-specific staircase.
- van Waarde, Camlibel, Trentelman, "A distance-based approach to strong target control of dynamical
  networks", IEEE TAC 62(12):6266-6277, 2017; arXiv 1608.02256. https://ar5iv.arxiv.org/html/1608.02256
  (full text read for definitions). Defines the qualitative class of a directed graph and
  "distance-information preserving" matrices ((X^k)_{ij} nonzero when d(j,i) = k), and says Laplacians
  and adjacency matrices are in it. Inputs single nodes only. No dimension lower bound theorem for the
  reachable subspace (its results are target-controllability conditions). Relation: related; it is
  the right directed-graph matrix class in which a generator-version of the staircase lives.
- Yazicioglu, Shabbir, Abbas, Koutsoukos, "Strong structural controllability of diffusively coupled
  networks: comparison of bounds based on distances and zero forcing", arXiv 2008.07495 (Automatica
  2022). https://ar5iv.arxiv.org/html/2008.07495 (full text read, Sec. II). Restates the distance bound
  as Thm 2.2 for directed graphs with positive weights and Laplacian dynamics; Remark 2.3: holds for
  strongly connected graphs; zero-forcing bound Thm 2.4. Relation: related (survey of the same
  bound in the directed weighted Laplacian setting).
- Zhang, Cao, Camlibel 2014 itself: I fetched the PDF from the author's page but could not extract its
  text (binary; no local tool, nothing installed). Its content above is from Yazicioglu et al.'s
  description only (secondary). Search summaries also say it gives an upper bound via maximal almost
  equitable partitions (that upper bound is the lumpability side, statement B) - unconfirmed.

## Statement D (one set)

**Closest published result.** Godsil, "Controllable subsets in graphs", Annals of Combinatorics 2012;
arXiv 1010.3231. https://ar5iv.arxiv.org/html/1010.3231 (full text read, Sec. 4).
- (a) For a graph with symmetric adjacency matrix A and a vertex subset S with characteristic vector z,
  the walk matrix W_S = (z, Az, ..., A^{v-1}z); its column space is the A-cyclic subspace generated by
  z, and its rank equals the number of eigenvalues in the support of z (number of poles of
  z^T (tI - A)^{-1} z). Lemma 4.1: if S has dual degree m (rank - 1) and covering radius r (every vertex
  within distance r of S), then r <= m; i.e. rank W_S >= r + 1. Proof: (A^i z)_v vanishes for
  i < dist(v, S) and is positive at i = dist(v, S).
- (b) Mapping. This is the one-set Krylov bound with the "distance from outside into the set" term:
  L_O in D corresponds to Godsil's covering radius r, giving dim >= L_O + 1. A generator Q and the
  non-negative matrix Q + cI generate the same Krylov space (my observation), so Godsil's walk argument
  transfers to generators with directed non-negative rates, measuring distance in the direction rates
  run. The other term, D_O + 1 (distance inside O to an exit state) plus the extra +1, uses columns
  summing to zero and is not in Godsil.
- (c) Relation: the L_O half is the published covering-radius bound (special case / transfer from
  symmetric adjacency to directed generator, which is not stated there); the D_O half and the
  max(...) + 1 combination: not found. Confidence medium.

## Statement H (band-resolved readings)

- (i) Reading every diagonal cell separately is the multi-sensor (multi-leader) setting, so the
  Yazicioglu et al. PMI bound (Thm 3.2, dual form, directed by the Sec. III remark) applies directly as
  a lower bound. I did not compute its value on the n x n lattice; whether it gives n(n+1)/2 is
  unchecked. The specific count n(n+1)/2: not found. Relation: technique.
- (ii) "Generically full rank" is the structural (generic) observability notion (Lin 1974 for
  controllability; Montanari et al. PNAS 2022 for structural functional observability, seen in search
  results only, not opened). From memory, unconfirmed: generic rank results of this kind are standard.
  The specific statement about the marginal tally of one half: not found. Relation: related.

## Tool T1 (uniformization and truncation error)

- (a) Secondary, full text read: (author name not checked; from memory Sherlock, unconfirmed) "Direct statistical inference for finite Markov jump
  processes via the matrix exponential", arXiv 1809.07110, Sec. 3, Eqs. (5)-(6) and Sec. 3.1
  (https://ar5iv.arxiv.org/html/1809.07110). With rho = max_i |Q_ii| and P = I + Q/rho (stochastic),
  exp(Q) = sum_{i>=0} e^{-rho} rho^i / i! P^i; truncating at m for a non-negative initial vector nu loses
  exactly the mass ||nu||_1 r_m(rho), r_m(rho) = Poisson(rho) upper tail beyond m, so the l1 error equals
  that tail (because nu^T P^i 1 = ||nu||_1). m_eps is the Poisson quantile at 1 - eps; m = O(rho). It
  cites Reibman and Trivedi (1988) and Sidje and Stewart (1999) for uniformization. Origin: A. Jensen,
  "Markoff chains as an aid in the study of Markoff processes", Skandinavisk Aktuarietidskrift 36:87-91,
  1953 - bibliographic details confirmed only by search listings (PRISM bibliography; van Dijk 1990
  letter in Adv. Appl. Prob.), paper not opened. Fox and Glynn, "Computing Poisson probabilities",
  Commun. ACM 1988 (rigorous truncation of the Poisson weights) - search listing only, not opened.
- (b) Mapping: replace exp(Q) by exp(Qt) and rho by Lambda t, Lambda >= max exit rate. In the project's
  convention (columns sum to zero, de/dt = Qe) P = I + Q/Lambda is column-stochastic; for a reading h,
  h P^k has sup-norm <= ||h||_inf, so ||h e^{Qt} - sum_{k<=K} Pois(Lambda t; k) h P^k||_inf
  <= ||h||_inf * P(N > K), N ~ Poisson(Lambda t). This orientation and sup-norm form is my derivation
  from the published l1 statement by duality, not a quoted statement.
- (c) Relation: same (tool). Confidence high for the statement, medium for the Jensen citation details.

## Not my literature, touched only in passing

- A: Ovchinnikov, Perez Verona, Pogudin, Tribastone, "CLUE: exact maximal reduction of kinetic models
  by constrained lumping of differential equations", arXiv 2004.11961 (abstract read): lowest-dimensional
  linear lumping preserving user-given linear observables, for polynomial ODEs; the abstract does not use
  invariant-subspace wording (search summaries say the algorithm closes the observables' row span under
  constant matrices, citing Li and Rabitz). For linear Q this is the observable quotient of A (more
  general). The Krylov closure itself is the Kalman observability subspace (classical; no source opened).
- T7: arXiv 2403.07618, "Formal error bounds for the state space reduction of Markov chains"
  (full text partly read, first half only): Thm 4 (discrete) and Thm 5 (continuous time, directly,
  without uniformization) bound transient aggregation error; Prop 13 characterises zero error by equal
  normalised block sums. Bibliography not reached, so its attributions are unread.
- Phase-type order (T6 neighbourhood): search listings point to Aldous-Shepp, O'Cinneide, He and Zhang
  (Hankel order of ME distributions), Ryden (order of aggregated Markov chains); none opened by me.

## Queries tried

1. Zhang Cao Camlibel upper and lower bounds controllable subspaces distance partition
2. Yazicioglu Abbas Egerstedt graph distances controllability lower bound
3. van Waarde Camlibel distance-based strong target control qualitative class
4. minimum number of distinct eigenvalues diameter unique shortest path
5. Godsil controllable subsets walk matrix rank
6. Buchholz exact and ordinary lumpability continuous time
7. exact maximal reduction constrained lumping smallest invariant subspace observables
8. uniformization truncation error Poisson tail Jensen 1953
9. Jensen 1953 Markoff chains aid Markoff processes
10. observability aggregated output cluster indicator Krylov distance to boundary Laplacian
11. zero forcing distance bounds observability compartmental Metzler output set
12. O'Clery observability coarse graining external equitable partition (paper found; abstract page
    refused with 403, not retried)
13. phase-type minimal order lower bound longest path absorption
14. functional observability minimal order functional observer networks

Not found after these: any bound using set-indicator outputs with a within-set distance to the exit;
the two-set +3 bound with a separating middle set; the n(n+1)/2 count; the marginal-tally full-rank
statement. Not covered: the zero-forcing output-controllability literature in depth, Monshizadeh et al.
(zero forcing, almost equitable partitions; not opened), Lanczos/Krylov-on-graphs numerical literature,
the HMM/aggregated-chain rank literature (Gilbert, Ito-Amari-Kobayashi, Ryden).
