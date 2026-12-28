tracker #226

# Second, independent check of the lumping citations (prior-art audit)

Written by the sources scout (skyfire), 2026-11-14, agent-written. This is a check of another scout's reported citations for statements A to I and tools T5 to T7. Each source below was opened by me unless I say otherwise. I paraphrase throughout. For each source I keep three things apart: what it says, how it maps onto the statements, and my own judgment.

## Conduct

- I read robots files before fetching from arxiv.org (crawl delay 15 s, `/abs` `/html` `/pdf` allowed; I made three requests, spaced out), ar5iv, people.tamu.edu, cambridge.org, rug.nl. The robots file at www.engineering.uwaterloo.ca redirects to another host, which I did not follow, so I treated that host as having no file and made one fetch there. I did not retry any refused fetch. No sign-in, no download into the repository. Two PDFs went to the tool cache, and I read them with the operating system's own PDF text layer (a Swift script in the scratchpad; nothing installed). Lapses: none noticed.
- Searches (9): the Borwein-Erdelyi title with the journal; the Buchholz 1994 title; the Franceschinis-Muntz title; the Aldous-Shepp title; the minimal coefficient of variation of matrix-exponential distributions; the steepest increase conjecture; "graph distances and controllability of networks"; the Zhang-Cao-Camlibel title; plus robots and Crossref/OpenAlex lookups.
- Not covered: Kemeny and Snell's book itself (theorem number unverified); the full text of Buchholz 1994, of Franceschinis-Muntz 1994, of Aldous-Shepp 1987 (the eScholarship page came back empty) and of O'Cinneide 1990/1991/1999 and Yao 2002; tools T1 to T4 (not in the list given to me); statements F, G, H and I (no citation was supplied, and I did no dedicated search for them).

## Verdicts in brief

| # | Statement | Source | Verdict |
|---|---|---|---|
| 1 | A | CLUE (Ovchinnikov et al., arXiv 2004.11961) | confirmed, with locator corrections |
| 2 | B | Kemeny-Snell; Buchholz 1994 | confirmed (the criterion is classical); theorem number unverified |
| 3 | E | CLUE Remark I.1 | weaker than claimed: a tool, not a more general result |
| 4 | E | Michel-Siegle 2024 | wrong: it is the dual, distribution-side notion |
| 5 | T7 | Michel-Siegle 2024 Thm 5 | confirmed |
| 6 | T7 | Franceschinis-Muntz 1994 | bibliography confirmed; content seen only second-hand |
| 7 | T5 | Borwein-Erdelyi 1996 | confirmed, with two caveats (real exponents only; the index for the wider class) |
| 8 | T6 | Aldous-Shepp; Meszaros-Telek | confirmed as related; one sentence about "the minimum is unknown" is weaker than stated |
| 9 | C, D | NEW: Yazicioglu-Abbas-Egerstedt 2016 | close prior art for the distance lower bound, not reported by the first scout |
| 10 | B, C | NEW: Zhang-Cao-Camlibel 2014 | close prior art: distance partitions give lower bounds, almost equitable partitions upper bounds |

## 1. Statement A and CLUE

**What it says.** I read the HTML of arXiv 2004.11961 on ar5iv; the text I saw is the supplementary part. Proposition II.1 (Section II): a matrix L is a lumping of x' = f(x) iff its row span is invariant under the Jacobian J(x) for every x. The observables are not part of II.1. They enter through the specifications of Algorithms 1 and 2. Algorithm 2 (Section I) returns the smallest subspace that contains the observables' rows and is invariant under given matrices M_i. Its minimality is proved inside Proposition I.1 (the correctness of Algorithm 2). Lemma I.1: invariance under M(x) for all x is equivalent to invariance under the coefficient matrices (characteristic zero). The paper cites Li and Rabitz 1991 (Chem. Eng. Sci. 46(1) 95-111), Section 2, for the Jacobian criterion, and Li and Rabitz 1989 (44(6) 1413-1430). It never mentions Krylov spaces or span{C M^k}.

**Mapping.** For a linear system the Jacobian is the constant generator. The smallest invariant subspace containing C is then span{C Q^k}. This is elementary linear algebra and is the other scout's inference, correctly labelled as such.

**Judgment.** Confirmed as "same" for the first half of A. Two corrections. (i) CLUE's minimality is among linear lumpings y = Lx. The second half of A ("the least number of numbers an observer must keep") is the classical observability-rank fact: for a linear system, the map from the initial state to the output trajectory has rank equal to dim span{C Q^k}. This comes from Kalman-style realization theory, not from CLUE, and I opened no source for it here. (ii) Credit the Jacobian criterion to Li and Rabitz 1991 (Sect. 2), not to Prop. II.1 "re-proving" it. Nothing here is interface-specific.

## 2. Statement B and lumpability

**What the sources say.** The Wikipedia "Lumpability" page (secondary) gives the continuous-time condition: equal total rate into each block from every state of a given block. It credits Kemeny and Snell (1960/1976, p. 124) and Franceschinis-Muntz for quasi-lumpability. It names no theorem number, and it mentions neither Burke-Rosenblatt nor Buchholz. Michel and Siegle (arXiv 2403.07618v3, full text, second half) give the matrix form in Definition 15: a partition is ordinarily lumpable iff the indicator matrix Λ satisfies ΛΠ = PΛ (Q and Θ in continuous time). That is exactly "the span of the block indicators is invariant". I saw only Buchholz 1994's bibliographic record (J. Appl. Probab. 31(1) 59-75, doi 10.2307/3215235) and the first sentence of its abstract, through search.

**Judgment.** Confirmed: the criterion in B is classical. Kemeny-Snell's "Thm 6.3.2" is unverified (I could not open the book), and their statement is in discrete time. The rate version is the direct analogue (Wikipedia; Michel-Siegle Def. 15). Applying it to the depth layers i - j = m is Obelisk's own step and needs no citation beyond the criterion. The first scout was right that Buchholz's "exact" lumpability is the distribution-side notion, not B.

## 3. Statement E and CLUE Remark I.1

**What it says.** Remark I.1 contrasts Li and Rabitz's 1989 method of combining proportional Jacobian coefficients, which finds no nontrivial lumping in the example, with CLUE's Lemma I.1, which finds y1 = x1, y2 = x2 + x3, y3 = x2 + x4. That lumping does overlap (x2 appears twice), so "minimal lumpings need not be partitions" is a fair reading of the example. It is not the remark's stated point.

**Judgment.** Weaker than claimed. CLUE supplies the algorithm for computing the minimal closed set (iterate until the span stops growing). It does not state or imply E's equality criterion. E compares the minimal closed set with the specific count D_O + D_I + 3 of statement C, and that comparison is Obelisk's. Calling CLUE "more general" than E overstates it. The right relation is "supplies the tool (Krylov-type termination); E is a corollary written for this setting".

## 4. Statement E and Michel-Siegle

**What it says.** Michel and Siegle, arXiv 2403.07618v3, full text in two passes. Definition 8 (Sect. 3.3): an aggregation with disaggregation matrix A is dynamic-exact iff ΘA = AQ (continuous time), in the row-vector convention p' = pQ. No stochasticity is required. Definition 15 gives ordinary lumpability as ΛΠ = PΛ. Proposition 23 shows a chain that is ordinarily lumpable but not dynamic-exact. Proposition 12 says dynamic-exact aggregations exist at every dimension (via a real Schur form), at the price of initial error.

**Mapping.** Obelisk's readings h act by h -> hQ with Q column-stochastic in the sense that columns sum to zero. In Michel-Siegle's row convention that is invariance of a column space, i.e. ordinary lumpability (the reading side). Their dynamic-exact condition is invariance of a row space of distributions: the reachability side, the dual.

**Judgment.** Wrong as "more general than E". Their framework is the dual notion, and their own Proposition 23 shows it does not contain ordinary lumpability. A second point the first scout should recheck: the text says a stated condition implies weak lumpability. That is not the same as "weak lumpability is a special case". It is useful as the dual counterpart (minimal exact aggregation for a given initial vector, i.e. reachable subspaces), not as prior art for E.

## 5. T7 and Michel-Siegle Theorem 5

**What it says.** Theorem 5 (Sect. 3.2), with e_t = p~_t - p_t and p~_t = π_0 e^{Θt} A:
1. ||e_t||_1 <= ||π_0 A - p_0||_1 + ∫_0^t <|π_u|, |ΘA - AQ| 1> du, with no generator assumption.
2. ||e_t||_1 <= ||π_0 A - p_0||_1 + ||π_0||_1 ||ΘA - AQ||_∞ (e^{t||Θ||_∞} - 1)/||Θ||_∞, when ||Θ||_∞ ≠ 0.
3. If Θ is a generator and π_0 is a distribution: ||e_t||_1 <= ||π_0 A - p_0||_1 + t ||ΘA - AQ||_∞.

Theorem 11 (Sect. 3.5) says the bounds are tight when A is non-negative, every row of A has a positive entry, and the defect is nonzero. In continuous time the tightness is only first order as t -> 0+ (the limit of (1/t)·error). The paper says the bounds are not tight for stationary distributions. It gives no lower bound on the dimension needed for a given accuracy. Section 5 looks for few aggregates under an error budget, and Proposition 12 makes small dynamic-exact aggregations always available.

**Judgment.** Confirmed as "related". Two additions. (a) The error is measured on distributions. Any reading h then has error at most ||h||_∞ ||e_t||_1; that is my inference, not in the paper. (b) "Tight (Thm 11)" means tight at small t only, not over a fixed horizon. These are upper bounds by a defect matrix and cannot supply the dimension lower bound the next step needs.

## 6. T7 and Franceschinis-Muntz

**What the sources say.** Crossref record (api.crossref.org, doi 10.1016/0166-5316(94)90015-9): "Bounds for quasi-lumpable Markov chains", G. Franceschinis and R. R. Muntz, Performance Evaluation 20(1-3) 223-243, May 1994. OpenAlex has no abstract. Wikipedia (secondary) describes quasi-lumpability as a chain that a small change of rates would make lumpable, and gives the year as 1993. Search also surfaced a companion paper on quasi-lumpable stochastic well-formed nets, IEEE TSE 20(7) 516-525, 1994, built on Courtois-Semal bounded aggregation; I saw that only in snippets.

**Judgment.** The bibliography is confirmed, and the year is 1994. The content is seen only second-hand. Nothing I opened shows dimension lower bounds there.

## 7. T5 and Borwein-Erdelyi

**What it says.** I read the authors' preprint (people.tamu.edu, crelle2.pdf), all 15 pages. The publication record is J. reine angew. Math. 476 (1996) 127-142 (EuDML/Mathdoc records, via search). Definitions:
- E_n = {a_0 + Σ_{j=1..n} a_j e^{λ_j t} : a_j, λ_j real}, which is n+1 terms with a constant first term.
- The symmetric class: E_2n = {a_0 + Σ_{j=1..n} (a_j e^{λ_j t} + b_j e^{-λ_j t})}.

The results:
- Theorem 3.1: the supremum over the symmetric class of |f'(0)|/||f||_[-1,1] equals 2n - 1.
- Theorem 3.2: for every n and every y in (a, b), the supremum over E_n of |f'(y)|/||f||_[a,b] is at most (2n-1)/min{y-a, b-y}.
- The interval form ||f'||_[a+δ,b-δ] <= (2n-1) δ^{-1} ||f||_[a,b], for δ in (0, (b-a)/2), is stated in the introduction as Schmidt's inequality with c(n) = 2n - 1. It follows from 3.2.
- Theorem 3.3 (lower bound): the same supremum is at least (1/(e-1)) (n-1)/min{y-a, b-y}. That settles the constant the first scout could not read.
- Theorem 3.4 is a Nikolskii-type inequality.

**Judgment.** Confirmed: the brief's statement, class and constant are right. Two caveats matter for use on generators.
- **Real exponents only.** Remark 8.2 extends Theorems 3.2 and 3.4 to E*_n: sums of polynomials times e^{λ_j t}, λ_j real, Σ(k_j+1) = n. Remark 8.3 extends only Theorem 3.4 (Nikolskii) to complex exponents. So the Bernstein bound 2n - 1 is not established for a reading of a non-reversible generator with complex eigenvalues.
- **The index for E*_n.** E*_n has no separate constant term, so its index runs one off from E_n. The introduction also says Theorems 3.1 to 3.3 extend to E*_n, while Remark 8.2 names 3.2 and 3.4. Check the index and the constant before applying them to the wider class, ideally in the published version, which I did not read.

## 8. T6: Aldous-Shepp, Meszaros-Telek and the steepest increase property

**What the sources say.**
- **Aldous and Shepp.** Stochastic Models 3(3) 467-473, 1987, doi 10.1080/15326348708807067; bibliographic data through search only. The result "SCV >= 1/m among phase-type distributions of order m" is confirmed through a full text I did read: He, G. Horvath, I. Horvath and Telek, Adv. Appl. Probab. 51(1) 168-183 (2019), doi 10.1017/apr.2019.7. Its Figure 1 calls 1/m "the well known" lower bound and cites Aldous-Shepp and O'Cinneide.
- **Meszaros and Telek.** PEIS 36(4) 1171-1187, October 2022, published online August 2021, doi 10.1017/S0269964821000309; abstract read on cambridge.org. They report numerical methods for concentrated matrix-exponential distributions with real eigenvalues. By their own "investigations", the most concentrated one of order N = 2n+1 has SCV below n^-1.85. Earlier complex-eigenvalue work gives below n^-2.1 at the same odd orders.
- **"The minimal-SCV ME distribution is unknown."** This is not in that abstract. Indirect support only: the abstract of arXiv 1901.08627 (G. Horvath, I. Horvath, Telek, 2019) says no symbolic construction of the most concentrated ME functions is available. A search snippet says the order-3 minimum (about 0.2009) is conjectured, not proved; it is attributed to a Springer chapter I did not open.
- **The steepest increase property** (not searched by the first scout). From He et al. 2019, full text, Section 2:
  - The original lemma (O'Cinneide 1999, partly proved; Yao 2002, Stochastic Models 18, complete proof) says f'(t)/f(t) <= (m-1)/t for t > 0. Equivalently, f(t)/t^{m-1} is non-increasing.
  - Lemma 1 sharpens it to f'(t)/f(t) <= (m-1)/t - λ, where -λ is the dominant (real) eigenvalue of the sub-generator. Equality holds for Erlang(m, λ).
  - Lemma 2 compares density ratios with the Erlang density.
  - Corollary 2.1: Y is stochastically at most Erlang(m, λ), so E[Y^n] <= (m+n-1)!/((m-1)! λ^n).
  - For phase-type distributions with finite support (Ramaswami-Viswanath class), SCV >= 1/(m(m+2)).

**Judgment.** Confirmed as "related", with one correction: "the minimum for N > 2 is unknown" is only indirectly supported, and is weaker than stated. The extension "O'Cinneide 1991 extends to the majorization order" I saw only in a search snippet; unverified. The steepest increase lemma is the nearest thing I found to a pointwise (not variance) form. It concerns phase-type densities, which are non-negative absorption-time densities, not general readings.

## 9. NEW, not reported by the first scout: distance lower bounds in network controllability

**What it says.** Yazicioglu, Abbas and Egerstedt, "Graph distances and controllability of networks", IEEE TAC 61(12) 4125-4130 (2016), arXiv 1608.04309. I read the HTML on ar5iv. The model is x' = -Lx + Bu, with L the Laplacian of a connected undirected graph with arbitrary positive weights, and one input column per leader.
- Lemma 3.1: [(-L)^r]_{ij} = 0 for r < dist(i,j) and ≠ 0 at r = dist(i,j). The proof is the no-cancellation argument: the non-negative terms preserve the walk pattern.
- Theorem 3.2: rank of the controllability matrix >= δ_L, the longest "pseudo-monotonically increasing" sequence of distance-to-leaders vectors. The proof uses a leftmost-nonzero (staircase) argument.
- For a single leader, δ_L = max distance + 1 (eq. 19-20).
- An unnumbered remark extends this to strongly connected directed graphs.

**Mapping (my judgment).** Observability of (Q, readings) is controllability of the transposed pair. Two consequences follow.
- D's term L_O + 1 is the single-leader distance bound with leader set O. Since columns of Q sum to zero, χ_O Q = -χ_{O^c} Q, so D's other term D_O + 1 is the same bound for the complement.
- C's proof (vanishing on deep levels, strict sign at the first level, triangular independence) is the argument of Lemma 3.1 and Theorem 3.2, carried to a directed non-negative generator.

The additive two-set count D_O + D_I + 3 with the +1 from pairing with the stationary vector is not stated in this paper. The two-input PMI bound δ_L is its closest analogue, and I have not checked whether δ_L reproduces it. So C and D should be presented as "classical distance bound (dualised, directed), plus an interface-specific count", not as new in technique.

## 10. NEW: Zhang, Cao and Camlibel 2014

**What it says.** "Upper and lower bounds for controllable subspaces of networks of diffusively coupled agents", IEEE TAC 59(3) 745-750 (2014). I read the full PDF from the author's page (rug.nl), but the PDF text layer lost most symbols, so I have the prose and not the formulas.
- Theorem 2: for a connected graph, the controllable subspace's dimension is bounded below in terms of the distance partition relative to the leaders.
- Lemma 2, citing Cardoso et al., Prop. 1: a partition is "almost equitable" (every vertex of one cell has the same number of neighbours in each other cell) iff the span of its characteristic vectors is invariant under the Laplacian. That is statement B's criterion, for unweighted Laplacians.
- Theorem 3: any almost equitable partition whose cells separate the leaders gives an upper bound, because the controllable subspace is the smallest invariant subspace containing the inputs.
- Remark 2: both bounds are tight on some graphs, and neither is tight on another.

**Judgment.** This is the dual, network-control version of the pair "lumpable partitions give upper bounds (B, F), distance levels give lower bounds (C, D)". Cite it next to Kemeny-Snell when presenting B to F. Formula-level details are unverified because the symbols were lost.

## What is classical and what may be interface-specific (my judgment)

- **Classical:** A (observability/Krylov; Li-Rabitz/CLUE for the invariant-subspace form); B (Kemeny-Snell lumpability; almost equitable partitions); the technique of C and D (distance/no-cancellation lower bounds, Yazicioglu et al. 2016, Zhang et al. 2014); E's criterion (Krylov termination).
- **Possibly specific, not found in what I read:** the two-set additive count with the stationary-vector +1 in C; the lattice counts in F and G; H; I. I did no dedicated search for F to I, so "not found" here is not "does not exist".
