tracker #226

# Independent check: krylov-distance citations (prior-art audit, second reader)

Skyfire, 2026-11-14. Second, independent reading of the three citations another scout reported. I opened each source myself. The pages were read through a fetch tool that summarises the page, so "full text" below means the whole HTML page was available to that summariser. It does not mean a line-by-line reading of the PDF.

Web conduct: I read robots.txt for ar5iv.arxiv.org (only /log/ is disallowed) and arxiv.org (crawl-delay 15 for `*`; /abs is allowed) before fetching. I made one request to arxiv.org/abs. I made no repeated requests to arxiv.org, nothing was refused and I downloaded nothing. No lapses to record.

Searches: (1) the Godsil title with the journal name; (2) the Sherlock title with "journal"; (3) CLUE, constrained lumping, invariant subspace; (4) the Jensen 1953 title with "uniformization". Pages opened: ar5iv 1010.3231, ar5iv 1809.07110, arxiv.org/abs/2004.11961, ar5iv 2004.11961 (the supplementary material came through), and Wikipedia "Observability".

---

## 1. Statement D vs Godsil, "Controllable subsets in graphs"

**Bibliography.** C. Godsil, Annals of Combinatorics 16 (2012) 733-744, doi 10.1007/s00026-012-0156-3; arXiv 1010.3231. The venue and pages come from a search listing (a MaRDI portal entry and others). The arXiv page itself does not show the journal.

**What the source says.**
- §1 defines the walk matrix W = (z, Az, ..., A^{v-1} z) for the adjacency matrix A of a graph X, with z the characteristic vector of S. The pair (X, S) is controllable when W is invertible.
- §2 defines the dual degree of S as |supp(z)| - 1, counted over the eigenspaces. That makes the dual degree equal to rank(W_S) - 1.
- §4 defines the covering radius r of S as the least r such that every vertex lies within distance r of S.
- **Lemma 4.1 says r ≤ m (covering radius ≤ dual degree).** The proof is where the rank bound appears: (A^i z)_v counts walks of length i from v into S, so the entry is zero for i < dist(v, S) and positive at i = dist(v, S). This makes z, Az, ..., A^r z independent, so rank(W) ≥ r + 1.

**Correction to the scout's wording.** The scout reported Lemma 4.1 as "rank ≥ covering radius + 1". The lemma itself is stated as r ≤ dual degree. The rank form is its proof, read through the §2 identity dual degree = rank - 1. The two say the same thing, but a citation should give the lemma's actual form. The paper works only with graphs (symmetric 0/1 adjacency). Connectedness is used implicitly, since the covering radius must be finite.

**How it maps onto Obelisk.** In D, L_O is the largest number of transitions a state outside O needs to enter O. That is exactly Godsil's covering radius of O, because states inside O are at distance 0. The Krylov space of chi_O under h -> hQ is the A-cyclic space of the walk matrix with A replaced by the transpose action of Q.

**My judgment.**
- The extension to directed, weighted generators is sound but is not in the paper. The extension is the scout's observation, and I agree with it. Take c ≥ max_x |Q_xx|. Then Q + cI is entrywise non-negative, its pattern of positive off-diagonal entries is the transition graph, and it generates the same Krylov space as Q. So the "zero before the distance, positive at the distance" step carries over.
- The D_O + 1 term, which counts exits from inside O and uses column sums of zero, is not in Godsil.
- The max(...) + 1 combination is not in Godsil either.
- Relation: Godsil gives the undirected, adjacency-matrix special case of the L_O + 1 half of D. It also supplies the proof technique, a walk-count triangular argument. It is not D.

**Verdict:** confirmed as `special_case`, limited to the L_O half, with the lemma restated correctly.

## 2. Tool T1 (uniformization) vs Sherlock, arXiv 1809.07110

**Bibliography.** The author is **Chris Sherlock**; the scout had the author as unconfirmed. Published in Computational Statistics 36(4) (2021) 2863-2887, doi 10.1007/s00180-021-01102-6. The venue comes from a search listing (the Lancaster repository and PMC). The author's name is on the ar5iv page.

**What the source says.** These are row-vector conventions: rows of Q sum to zero and the vector multiplies from the left.
- §3.1, Eq. (5): rho := max_i |Q_ii| and P := Q/rho + I, which is a transition matrix.
- §3.1, Eq. (6): exp(Q) = sum_{i≥0} e^{-rho} rho^i / i! P^i, a Poisson(rho) mixture of steps of P.
- Truncation: keeping terms up to m leaves out the missing mass r_m(rho), which is the upper tail of a Poisson(rho) variable beyond m. m_eps(rho) is the least m with r_m(rho) ≤ eps.
- The control is in the l1 norm of a non-negative vector nu, expressed as the relative missing mass 1 - ||mu_hat||_1 / ||nu||_1 < eps. The paper notes that this is absolute error, not error relative to each component.
- For uniformization the paper cites Reibman and Trivedi (1988) and Sidje and Stewart (1999). **It does not cite Jensen (1953) or Fox and Glynn (1988).**

**Correction to the scout's note.**
- The scout put the Jensen origin next to this source. Jensen is not in Sherlock.
- I confirmed only from search listings that A. Jensen, Skand. Aktuarietidskr. 36 (1953) 87-91, exists and that the method is called "Jensen's method": a PRISM bibliography entry and the Wikipedia uniformization page, which also credits Grassmann 1977 for a later formalisation. I did not open Jensen's paper. I did not open Fox and Glynn.

**How it maps onto Obelisk.** Obelisk uses columns summing to zero, a pattern e with de/dt = Qe, and readings h. Over a horizon t, take Lambda ≥ max|Q_xx| and P = I + Q/Lambda. In this convention P is non-negative with columns summing to 1. Its transpose is row-stochastic, so ||h P^k||_inf ≤ ||h||_inf, and therefore ||h e^{Qt} - sum_{k≤K} Pois(Lambda t; k) h P^k||_inf ≤ ||h||_inf P(N > K) with N ~ Poisson(Lambda t). I re-derived this and agree with it. It is the scout's duality step, not a sentence in Sherlock.

**Judgment.** Sherlock is a correct and citable secondary statement of the tool. "Same" fits as a statement of T1. It is not the original source: cite Jensen 1953 (bibliography confirmed only) alongside, plus a standard numerical reference for the Poisson weights.

**Verdict:** confirmed, with the author and venue supplied and the misplaced attribution corrected.

## 3. Statement A vs CLUE (Ovchinnikov, Pérez Verona, Pogudin, Tribastone)

**Bibliography.** Bioinformatics (2021), doi 10.1093/bioinformatics/btab010; arXiv 2004.11961. The venue and DOI come from a search listing; the arXiv abstract page lists no journal reference.

**What the source says.**
- Abstract: exact reduction of polynomial ODE systems by constrained *linear* lumping. It finds the smallest-dimensional linear map of the state space that preserves the dynamics of user-chosen linear combinations of the variables.
- Supplementary material, §II, Proposition II.1: L is a lumping if and only if the row span of L is invariant under the Jacobian J(x) at every x. The section reproves Li and Rabitz (1991, §2).
- §I, Lemma I.1: invariance under J(x) for all x is equivalent to invariance under each constant coefficient matrix.
- §I, Algorithm 2 with Proposition I.1: computes the smallest subspace that contains the observable rows and is invariant under those constant matrices.
- Remark I.1 contrasts this with the procedure of Li and Rabitz (1989).
- Kalman and observability are not mentioned.

**How it maps onto Obelisk.**
- For a linear system the Jacobian is the constant matrix. The criterion then reduces to invariance of the row span under the system matrix. This is my inference; the paper does not state the linear case.
- With the system matrix being the transpose action h -> hQ, the CLUE minimal subspace is span{C Q^k}, which is the first half of A.
- So CLUE is more general (polynomial ODEs). For linear Q it reduces to the classical observability construction.

**Classical source for A.** Wikipedia "Observability" (secondary; sections "Observability matrix" and "Unobservable subspace") gives three facts:
- O = [C; CA; ...; CA^{n-1}];
- the unobservable subspace is ker O, contained in ker C and A-invariant;
- the unobservable subspace is the largest such subspace.

The row space of O is then the smallest A^T-invariant space containing the rows of C, which is the first half of A. The second half of A says this dimension is the least number of quantities an observer must keep for an autonomous closed linear prediction. That is the classical minimal-realization fact (the observable part of the Kalman decomposition). I did not open a primary source or a textbook for it: **from memory, unconfirmed at primary level.**

**Judgment.** The relation `more_general` is right. CLUE is not the primary prior art for A; Kalman (observability) and Li and Rabitz (lumping) are. For Obelisk's linear Q, A should be labelled classical, not new.

**Verdict:** confirmed (`more_general`), read at abstract plus supplementary level.

---

## What I did not cover

- I did not open the Springer versions of Godsil or Sherlock, Jensen 1953, Fox and Glynn 1988, Li and Rabitz 1989/1991, or any Kalman or realization textbook.
- I did not search for a directed or Markov-generator version of Godsil's lemma. "Not found" here means not searched, not that none exists.
- Tools T2-T7 and statements B, C, E-I were outside these three citations and were not checked here.
