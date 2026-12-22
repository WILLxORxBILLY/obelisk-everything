tracker #226

# Prior-art audit: realization theory (scout: skyfire, 2026-11-14)

Scope given: statements A, E, tools T2, T3, and the question whether a classical
statement bounds the minimal dimension of an invariant subspace containing given
output functionals from below by a graph distance (this bears on C and D). I also
touched B and the positive-realization question. Not covered: T1, T4, T5, T6, T7,
F, G, H, I (other scouts or not reached).

Reading levels are stated per item. Several PDFs (Zhang-Cao-Camlibel 2014 TAC on
rug.nl; Antoulas-Sorensen-Zhou on smu.edu; Benvenuti-Farina 2003 Kybernetika)
came back as undecodable byte streams in the fetch tool, and no PDF text tool is
installed here (none was installed). Where I could only see an abstract or a
search snippet, I say so.

Conduct note (head's rule of 2026-10-27): I made single, unscripted fetches. I
did not read robots files first. I fetched the ar5iv HTML of arXiv 1608.04309
twice, with different questions, and fetched arxiv.org twice (the abstract page,
then the PDF). If two requests to one site count as "repeated", that is a lapse:
robots files were not read before the second request. I can only write in this
folder, so I record it here for the lead to copy into RESULTS.md. No user-agent
was set by me, nothing was signed into, no corpus was downloaded.

---

## A. Observable quotient = smallest closed set = span{C Q^k}

**What is published.** This is Kalman's observability theory, in the
row-vector form. The unobservable subspace is the kernel of the observability
matrix [C; CA; ...; CA^{n-1}]. Its annihilator, the row space of that matrix, is
the smallest A-invariant (under h -> hA) subspace containing the rows of C. Its
dimension is the order of the minimal realization of the map from initial state
to output. Exact linear lumping states the same thing for ODEs. Ovchinnikov,
Perez Verona, Pogudin and Tribastone, "CLUE: exact maximal reduction of kinetic
models by constrained lumping of differential equations" (Bioinformatics 2021;
arXiv 2004.11961), Supplementary Sec. I, Algorithm 2 and Proposition I.1: start
from the observable rows, multiply each new row by the (constant) matrices and
keep the part not already in the span, stopping when nothing new appears. The
result is the smallest subspace that contains the observables and is invariant.
For a linear system there is one constant matrix, and this is the Krylov span
{C A^k}. The Jacobian criterion (Prop. II.1 there) is credited to Li and Rabitz
(1989, 1991). The Wikipedia page on the Kalman decomposition (read) gives the
decomposition only through basis choices and does not state the
kernel/invariance characterisation, so it is not cited as evidence.

- Relation: **same** (classical). CLUE Prop. I.1 is a published statement and
  proof of the "smallest closed set" half for the general polynomial case. The
  linear case is a special case of it.
- Read: CLUE supplementary, full text via ar5iv (main-paper theorem numbers
  not seen). Kalman's own papers not opened (classical, from memory).
- **One caution about the second half of A** ("its dimension is the least
  number of numbers an observer of C must keep"). Realization theory proves
  this for *linear* reduced states, which is also what CLUE and Li-Rabitz
  lumping mean by it. For an arbitrary, possibly nonlinear or discontinuous
  encoding it is false as stated: an r-dimensional linear space of output
  trajectories can be coded injectively into one real number. It is true for
  continuous injective encodings, by invariance of domain. My own judgment, not
  from a source: A should say "linear (or continuous) state". This matters for
  the next step's distinction between an autonomous Markov state and an
  encoding.
- **Hankel / Kronecker point, relevant to the next step (classical; secondary
  confirmation only).** The order of the minimal realization equals the rank of
  the Hankel matrix of Markov parameters (Ho-Kalman; Kronecker's
  finite-Hankel-rank theorem). Search results confirm this phrasing (Tether,
  IEEE TAC 1970, abstract-level). Over *all* initial patterns, the realization of
  the map from initial pattern to output trajectory has dimension equal to the
  observable-quotient dimension. To reproduce the output of *one fixed* initial
  pattern you need only the Hankel rank of that scalar sequence, i.e. the number
  of exponential modes it actually excites, which can be much smaller. The first
  is a reusable dynamical state; the second is a precomputed trajectory
  encoding. Classical theory already separates them.

## E. Equality criterion (closure when the next derivatives fall in the span)

**What is published.** The Krylov / observability-index mechanism is
classical. For one output, the sequence h, hA, hA^2, ... becomes invariant at the
first k where hA^k lies in the span of the earlier vectors. For several outputs,
the rows c_i A^k are taken in order until each becomes dependent. The resulting
counts are the observability (Kronecker) indices, and the dimension of the
observable subspace is their sum (Luenberger 1967 canonical forms;
Brunovsky). CLUE Prop. I.1's invariant ("rspan(L_k M) is contained in
rspan(L_{k+1})", Supplementary Sec. I) is the same stopping argument, proved
there.

- Relation: **same technique**. E is the observability-index statement for two
  outputs (chi_O, chi_I), with lower bounds on the two indices supplied by C.
- Read: CLUE supplementary (full text). Observability indices: **from memory,
  unconfirmed** (I did not open Luenberger or a textbook).
- **Possible gap in E as worded (my check, not from a source).** C counts chi_O,
  f_1..f_{D_O+1} and g_1..g_{D_I+1}: D_O+D_I+3 readings. chi_I is not among them.
  Any closed set in C must contain chi_I. So equality needs chi_I to lie in
  span{chi_O, f's, g's}, besides f_{D_O+2} and g_{D_I+2} lying in the span of
  the f's and g's. Pairing with the stationary vector pi shows what that means:
  pi annihilates every f_k and g_k, so chi_I would have to equal
  (pi(I)/pi(O)) chi_O plus an element of span{f, g}. This is not automatic. If
  the derivation shows it from the other two conditions, the statement should
  say how. If not, E's "iff" is missing a third condition. The audit should
  check this.

## C and D: is there a classical graph-distance lower bound?

**Yes, in networked-systems controllability. It is the dual (controllability)
form, for Laplacian dynamics.**

1. Zhang, Camlibel and Cao, IEEE CDC 2011, and Zhang, Cao and Camlibel,
   "Upper and lower bounds for controllable subspaces of networks of
   diffusively coupled agents", IEEE TAC 59(3):745-750, 2014 (DOI
   10.1109/TAC.2013.2275666). With a single leader, the dimension of the
   controllable subspace is at least the number of cells of the *distance
   partition* from the leader, i.e. 1 + the largest distance to the leader.
   Read: **abstract and secondary only** (search summary, and the restatement
   in Yazicioglu et al. below). The rug.nl PDF did not decode.
2. Yazicioglu, Abbas and Egerstedt, "Graph distances and controllability of
   networks", IEEE TAC 2016 (DOI 10.1109/TAC.2016.2546180; arXiv 1608.04309).
   **Read: full text via ar5iv HTML.** System x' = -Lx + Bu, L the weighted
   Laplacian, any positive weights (Sec. II-B, eqs. 4-8).
   - Lemma 3.1: [(-L)^r]_ij = 0 for r < dist(i,j), and nonzero at
     r = dist(i,j). The leading term counts shortest walks and has no
     cancellation.
   - Theorem 3.2: rank of the controllability matrix >= delta_L, the length of
     the longest "pseudo-monotonically increasing" sequence of
     distance-to-leaders vectors (eqs. 9-11).
   - For one leader this reduces to 1 + max distance, credited to [16] (Zhang,
     Camlibel, Cao, CDC 2011).
   - Directed case: a remark at the end of Sec. III says Lemma 3.1 and
     Theorem 3.2 "can be extended to strongly connected networks". That is a
     remark, not a full proof.
   - The paper does not mention observability or duality.
3. Shabbir, Abbas, Yazicioglu and Koutsoukos, "Computation of the
   distance-based bound on strong structural controllability in networks",
   IEEE TAC 2023 (arXiv 1909.03565). The same distance-to-leaders bound is a
   lower bound on the *strong structural* controllable subspace, i.e. it holds
   for every weighting. Read: **search snippet/abstract only.**

**How this maps onto C and D (my mapping).**
- Transposing turns controllability of (Q^T, b) into the closure of a reading
  h under h -> hQ. A Markov generator's off-diagonal pattern is a weighted
  directed graph with non-negative weights, and -L also has non-negative
  off-diagonal entries. So Lemma 3.1's zero-pattern/no-cancellation argument is
  the same argument as C's ("f_k vanishes on O-levels >= k, strictly negative on
  level k-1").
- Since 1Q = 0, chi_O Q^k = -chi_{O^c} Q^k for k >= 1. So the closure of chi_O
  differs from the closure of chi_{O^c} only in the k = 0 term.
- D's bound max(D_O+1, L_O)+1 is then the single-leader distance-partition
  bound applied with a *set* as leader (O^c, giving D_O+2 cells; or O, giving
  L_O+1 cells), together with the pairing against pi, which keeps chi_O out of
  span{f_k}. I judge D to be an **adaptation (special case after dualization
  and set-valued leader)** of Zhang-Camlibel-Cao.
- C (two regions, sum D_O+D_I+3) is the two-leader situation. Its triangular
  argument is the same kind as Yazicioglu et al.'s PMI argument. I have **not**
  verified that D_O+D_I+3 is literally an instance of Theorem 3.2: their
  leaders are single nodes with separate inputs, ours are set indicators, and
  the separator S with no O-I transitions is specific.
- My verdict on C: **technique = same (published); the exact two-region
  statement with the +3 from the stationary pairing is plausibly new as
  stated, but elementary given the cited lemma.** The variant "with direct O-I
  transitions the bound is max(D_O, D_I)+2" was not checked against the
  literature.
- Not found: the same bound stated for Markov generators with observability
  outputs in the Markov-chain literature. Queries tried are listed at the end.

## B. Lumpability (touched, not assigned)

The criterion in B is *ordinary* (strong) lumpability of a CTMC: every state
of a block has the same total rate into each other block. Kemeny and Snell;
Buchholz, "Exact and ordinary lumpability in finite Markov chains", J. Appl.
Probab. 31(1):59-75, 1994 (Cambridge abstract page in search results). Read:
**secondary** (search summaries of several pages restating the outgoing-rate
condition). In the reading-closure language: indicators of the blocks span an
invariant subspace exactly when ordinary lumpability holds. Relation: **same**
(classical); the application to depth layers is a special case.

## Positive / Markovian realization (context for G and for "Markov state")

Benvenuti and Farina, "Minimal positive realizations: a survey of recent
results and open problems", Kybernetika 39(2):217-228, 2003, and their 1999
Systems & Control Letters example. The minimal dimension of a positive
realization can exceed the McMillan degree by an arbitrary amount: degree-3
transfer functions whose minimal positive realizations have order at least N,
for any N. Benvenuti's 2022 Automatica survey says minimality is still open.
Commault and Mocanu, Int. J. Control 2003, frame minimal phase-type
representation as a positive-realization problem. Read: **search snippets /
abstracts only.** The Kybernetika PDF did not decode, and the 2024 arXiv paper
2408.10142 (read, HTML) does not discuss minimal order.

Mapping (my judgment): G's remark that diagonal-uniform laws reach the minimum
through a zero-sum invariant subspace, rather than a lumping, is an instance of
the classical fact that the observable quotient need not be realizable by a
lumped (positive, Markov) chain. A *Markovian* reduced state may need more
dimensions than the linear minimum. A proposal that needs the reduced state to
be itself a Markov chain on lumped cells inherits this gap. Not checked: any
published graph-distance lower bound on minimal *positive* order. Not found in
these searches.

## T2. Finite-horizon (time-limited) Gramians; balanced truncation; initial-value problems

- Gawronski and Juang, "Model reduction in limited time and frequency
  intervals", Int. J. Systems Sci. 21(2):349-376, 1990. This reference is
  confirmed from the bibliography of Redmann and Kurschner (arXiv 1710.07572).
  The paper itself was not opened.
- Redmann, "An L^2_T-error bound for time-limited balanced truncation", arXiv
  1907.05478 (Systems & Control Letters 2020). **Read: full text via ar5iv.**
  - Sec. 1 defines P_T and the observability Gramian
    Q_T = integral_0^T e^{A^T s} C^T C e^{A s} ds, which solves
    A^T Q_T + Q_T A + C^T C - e^{A^T T} C^T C e^{A T} = 0.
  - Theorem 2 / Corollary 3: ||y - y_r||_{L^2_T} <= 2 c_T (sum of truncated
    time-limited singular values) ||u||_{L^2_T}, with c_T -> 1 as T -> infinity.
  - Assumes A Hurwitz and *zero initial state*.
  - The introduction says that the reduced model need not stay asymptotically
    stable.
- Redmann and Kurschner, "An H2-type error bound for time-limited balanced
  truncation", arXiv 1710.07572. **Read: full text via ar5iv (targeted
  questions).**
  - Time-limited singular values are invariant under change of state
    coordinates.
  - Time-limited Gramians exist for unstable A.
  - The Lyapunov-equation form needs Lambda(A) and -Lambda(A) to be disjoint.
  - Kurschner, arXiv 1707.02839 (Adv. Comput. Math. 2018), is the large-scale
    method. Not opened.
- Initial-value problems: Schroder and Voigt, "Balanced truncation model
  reduction with a priori error bounds for LTI systems with nonzero initial
  value", arXiv 2006.02495 (J. Comput. Appl. Math.). **Read: full text via
  ar5iv.**
  - Setting: x0 = X0 z0, with X0 spanning the feasible initial states.
  - Theorem 1: ||y - y_r|| <= 2(eta_{r+1}+...+eta_n)(||u|| + beta||z0||).
  - Theorem 2: a separate-projection bound with its own singular values theta
    for (A, X0, C).
  - They report earlier a-posteriori bounds:
    - Heinkenschloss, Reis and Antoulas, Automatica 2011 ("augmented BT",
      with a term in eta^{2/3}).
    - Beattie, Gugercin and Mehrmann, Systems & Control Letters 2017 (a term
      in eta^{1/2}).
  - For u = 0 the relevant object is the observability Gramian; the output
    energy is x0^T Q x0 (their eq. 21c). The energy formula is my
    inference.

**Mapping (mine).** For the next step the operator is
O_T : e0 -> (H e^{Qt} e0)_{t in [0,T]}. Its squared singular values are the
eigenvalues of the time-limited observability Gramian W_T built from (Q, H).
Two features of a Markov generator matter:
- Q has eigenvalue 0 (stationarity), so it is not Hurwitz. The
  infinite-horizon Gramian does not exist, and the Lyapunov form of W_T is
  singular because 0 is in Lambda(Q) and in -Lambda(Q). W_T must be taken from
  its integral definition, or the stationary mode split off.
- Balanced truncation gives an *autonomous reduced linear model*, which is a
  reusable state. Its time-limited error bounds are proved for zero initial
  state and input. Schroder-Voigt is the right template for
  initial-pattern-driven outputs, but it is infinite-horizon and needs A
  Hurwitz. **Not found:** a published a priori error bound for time-limited
  balanced truncation of a purely initial-value (unforced) system with a
  singular A.

## T3. Decay of Gramian / Hankel singular values

- Penzl, "Eigenvalue decay bounds for solutions of Lyapunov equations: the
  symmetric case", Systems & Control Letters 40(2):139-144, 2000. Citation
  confirmed via MaRDI/Scilit listings and as [18] in Baker-Embree-Sabino. The
  exact formula was **not read**; the preprint PDF was not opened. Secondary
  sources say the bound is for symmetric A and a low-rank right-hand side,
  depends on the condition number of A and not on n, and comes from ADI/shift
  products.
- Beckermann and Townsend, "On the singular values of matrices with
  displacement structure", SIAM Review 2019 (arXiv 1609.09494). **Read: full
  text via ar5iv (first 100k characters).**
  - Theorem 1: for AX - XB = MN^* of rank nu, with A and B normal and spectra
    in E and F, sigma_{j+nu k}(X) <= Z_k(E,F) sigma_j(X).
  - Corollary 4: for E = [a,b], F = [-b,-a],
    Z_k <= 4 rho^{-2k} with rho = exp(pi^2/(2 mu(a/b))).
  - Using mu(lambda) <= log(4/lambda), this gives
    Z_k <= 4 exp(-pi^2 k / log(4 kappa)), where kappa = b/a.
  - Corollary 2: for non-normal A, B there is a factor K^2 from K-spectral
    sets.
  - A Lyapunov equation is the case B = -A^*.
- Antoulas, Sorensen and Zhou, "On the decay rate of Hankel singular values
  and related issues", Systems & Control Letters 46:323-342, 2002. Read:
  **secondary** (restated in Baker, Embree and Sabino, "Fast singular value
  decay for Lyapunov solutions with nonnormal coefficients", arXiv 1410.8741,
  read via ar5iv).
  - For diagonalizable A and one input:
    s_{k+1} <= (n-k)^2 ||V||^2 ||V^{-1}||^2 ||B||^2 delta_{k+1} (their eq. 11).
  - So this bound has an explicit n factor and an eigenvector-conditioning
    factor.
  - Baker-Embree-Sabino eq. 5 is the shift-product form (Penzl, then
    Sorensen-Zhou). It has no explicit n.

**Mapping (mine; not proved by any source).**
- A reversible Q (detailed balance) is symmetric in the pi-weighted inner
  product, so the "normal" hypotheses can be met in that inner product.
- Two obstructions to applying Cor. 4 directly:
  - The spectrum of -Q contains 0, so E and F touch and the Zolotarev number
    gives no decay.
  - The time-limited equation has right-hand side rank 2 nu, not nu.
- A plausible route, which is a conjecture for the parent and not a sourced
  result: on a horizon T, modes with rate below about 1/T act like constants,
  so the effective condition number is about lambda_max T. That would give
  approximate rank O(nu log(lambda_max T) log(1/eps)). The bound is independent
  of band count when lambda_max stays bounded as resolution grows. It grows
  only logarithmically if rates scale with resolution (diffusive n^2 scaling).
- The paired-move (non-reversible, transport-like) laws fall under Cor. 2 and
  Antoulas-Sorensen-Zhou or Baker-Embree-Sabino. There non-normality enters
  through eigenvector conditioning or pseudospectra, and slower decay is
  possible (T4, not covered).

---

## Queries tried (generic terms only)

1. graph distances and controllability of networks lower bound rank
   controllability matrix distance to leaders
2. upper and lower bounds for controllable subspaces of networks of
   diffusively coupled agents distance partition
3. eigenvalue decay bounds for solutions of Lyapunov equations the symmetric
   case Penzl
4. distance-based approach to strong target control of dynamical networks
   qualitative class lower bound dimension controllable subspace
5. time-limited balanced truncation error bound L2 time interval Gramian arXiv
6. balanced truncation model reduction for systems with inhomogeneous initial
   conditions error bound
7. phase-type distributions and representations some results and open
   problems for system theory minimal order positive realization degree
8. tutorial on the positive realization problem Benvenuti Farina minimal
   positive realization dimension larger than degree
9. walk module dimension at least eccentricity plus one graph adjacency
   vector characteristic vector controllable subsets (nothing on an
   eccentricity bound found; Liu-Siemons arXiv 1911.00062 only by snippet)
10. CLUE exact maximal reduction of kinetic models by constrained lumping
    smallest invariant subspace containing observables
11. ordinary lumpability continuous-time Markov chain condition aggregated
    rate equal for all states in block Buchholz
12. Ho-Kalman algorithm minimal realization rank of Hankel matrix Markov
    parameters Kronecker theorem

Not found: a graph-distance lower bound stated for Markov generators with
observability outputs (as opposed to Laplacian controllability); a time-limited
a priori bound for unforced, singular-A systems; a graph-distance lower bound on
minimal positive (Markov) realization order. Searching for a thing and not
finding it does not show that it does not exist.
