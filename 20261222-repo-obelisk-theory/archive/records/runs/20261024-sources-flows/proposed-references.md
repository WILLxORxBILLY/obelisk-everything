# Proposed references from the flows and pairings scan (tracker #25)

Candidates only, for the lead to accept, renumber or drop; adoption into `theory/REFERENCES.md` needs Will's ok (PLAN.md §7). `theory/REFERENCES.md` is not edited. The current last retained entry is 85; the nLab scan (#14, branch `claude/nlab-prior-art`) provisionally proposes 86–101, so these are numbered 102 onward, provisionally; if #14's entries are not adopted they shift down. Each entry follows the format of `theory/REFERENCES.md` and is marked **substantive source** or **bibliographic route**. Inclusion does not establish agreement with the full work. Passages and versions are those in `sources.jsonl`, read 2026-10-24.

## Entries

<a id="source-102"></a>

### 102. John Huerta and Urs Schreiber (2018), M-Theory from the Superpoint, Letters in Mathematical Physics; arXiv:1702.01774v2

<https://arxiv.org/pdf/1702.01774v2>

**Passage and scope:** substantive source. Abstract; §1, pp. 7–8 (method: invariance groups "discovered stagewise"; Lorentzian structure discovered alongside); Proposition 9, p. 13 (the maximal invariant central extension of ℝ^{0|2} is ℝ^{2,1|2}, from the three-dimensional space of symmetric bilinear forms on ℝ²); §3, p. 14 (Minkowski space as 2×2 Hermitian matrices); Theorem 14, p. 18 (the tower); §4, p. 18 (ℝ^{1|1}; the tower is not exhaustive); Proposition 32, p. 24 (Minkowski metric as −det). Used for #19 T2 (the first spacetime stage of the tower) and #15 F7 (the method). The future light cone, the slab and any pairing on the cone are not in this source. Journal version DOI 10.1007/s11005-018-1110-z (not read; arXiv v2 read).

<a id="source-103"></a>

### 103. Samuel Eilenberg and Saunders Mac Lane (1945), General Theory of Natural Equivalences, Transactions of the American Mathematical Society 58:231–294

<https://people.math.osu.edu/cogdell.1/6112-Eilenberg&MacLane-www.pdf>

**Passage and scope:** substantive source. DOI 10.1090/S0002-9947-1945-0013131-6 (the AMS copy was not read). Introduction, pp. 231–237: the double dual as natural, the single dual as requiring a basis (p. 232); functor as object function plus induced mapping, and the naturality condition (3) (p. 233); footnote 2, p. 234 (an isomorphism with the dual is a nonsingular bilinear form, which cannot be invariant under all nonsingular maps); "unnatural, relative to the class of mappings considered", induced mappings "an integral part of their definition", "degree of invariance" (p. 236); the Erlanger Programm (p. 237). Read in the JSTOR scan hosted at people.math.osu.edu/cogdell.1/6112-Eilenberg&MacLane-www.pdf (the AMS copy sits behind a bot check). Used for #15 F1–F3 and for the pairing question (RESULTS §3.3).

<a id="source-104"></a>

### 104. John C. Baez and John Huerta (2009), Division Algebras and Supersymmetry I, arXiv:0909.0551v2

<https://arxiv.org/pdf/0909.0551v2>

**Passage and scope:** substantive source. Abstract (dimensions 3, 4, 6, 10 with ℝ, ℂ, ℍ, 𝕆); §3, pp. 4–5: 2×2 Hermitian matrices with −det as the Minkowski metric, Spin(n+1, 1) acting by determinant-preserving maps, trace reversal ("really time reversal") and Proposition 5 (½ Re tr(AB̃) = g(A, B)). Used for the matrix form of three-dimensional Minkowski space and for the trace-reversal form of the Lorentzian pairing. The published version was not read.

<a id="source-105"></a>

### 105. Károly Bezdek and Robert Connelly (2002), Pushing disks apart — the Kneser–Poulsen conjecture in the plane, Journal für die reine und angewandte Mathematik 553:221–236

<https://pi.math.cornell.edu/~connelly/pdf/10.1515_crll.2002.101.pdf>

**Passage and scope:** substantive source. Abstract and §1 (the conjecture and its history; the planar proof); §4, p. 226 (truncated Voronoi cells and walls); §5, Theorem 2, pp. 227–228 (Csikós's formula: under a smooth motion of distinct centres, the derivative of the volume of the union of balls is Σ d′ᵢⱼ·vol(Wᵢⱼ) over the nearest-point Voronoi walls; for the intersection it is −Σ d′ᵢⱼ·vol(W^{ij}) over the farthest-point walls). Used as the counterpart of #20 W3 (pull through shared walls, none after separation). DOI 10.1515/crll.2002.101.

<a id="source-106"></a>

### 106. Jorge Cortés, Sonia Martínez and Francesco Bullo (2005), Spatially-distributed coverage optimization and control with limited-range interactions, ESAIM: Control, Optimisation and Calculus of Variations 11:691–719

<https://www.numdam.org/item/10.1051/cocv:2005024.pdf>

**Passage and scope:** substantive source. Theorem 2.2, p. 700 (gradient of the multi-centre function); the area problem, pp. 703–704 (gradient of the area of a union of disks as the integral of the normal over exposed arcs; an agent with no exposed arcs does not affect the area); Appendix A, Proposition A.1, pp. 715–716 (derivative of an integral over a moving strictly star-shaped set, proved in polar form about a star centre). Used as the counterpart of #20 W4 (frozen covered cells) and of #19 T1's moving-boundary corollary. arXiv:math/0401297 (record page read, PDF not reachable).

<a id="source-107"></a>

### 107. Orlando Romero and Mouhacine Benosman (2020), Finite-Time Convergence in Continuous-Time Optimization, ICML 2020, PMLR 119; MERL TR2020-100

<https://merl.com/publications/docs/TR2020-100.pdf>

**Passage and scope:** substantive source. Abstract; eq. (11) (gradient dominance of order p), Theorem 1 (finite-time convergence of the q-rescaled gradient flow near a strict local minimizer when p < q; q = 2 is the plain gradient flow, q = ∞ Cortés's normalized flow), report PDF pp. 1, 5–6. Used to name the mechanism of #20 W2 (order 3/2 for the tent); its hypotheses are not met verbatim (non-isolated minimizers, no second derivative at the surface).

<a id="source-108"></a>

### 108. Jorge Cortés (2005), Achieving coordination tasks in finite time via nonsmooth gradient flows, Proc. 44th IEEE CDC–ECC, pp. 6376–6381

<https://folk.ntnu.no/skoge/prost/proceedings/cdc-ecc05/pdffiles/papers/0207.pdf>

**Passage and scope:** substantive source. Abstract and §I; normalized and signed gradient flows, eqs. (6a)–(6b); Proposition 3.2 (asymptotic convergence to critical points) and Theorem 3.3 (finite-time convergence under Hessian conditions), p. 6378. Conference version of Cortés, Automatica 42 (2006) 1993–2000, which was not read (unreachable). Used for #20's unit-speed trajectories (the normalized flow).

<a id="source-109"></a>

### 109. João Gouveia and Bruno F. Lourenço (2022), Self-dual polyhedral cones and their slack matrices, arXiv:2207.11747v2

<https://arxiv.org/pdf/2207.11747v2>

**Passage and scope:** substantive source, §2.1 only, p. 3: the dual cone under the inner product xᵀAy is A⁻¹K*_Euc (eq. 2.4); self-duality is relative to an inner product (Definition 2.1). Used for the general form of #19 T3 (extended, as an own reading, to indefinite forms). The paper's results on slack matrices are not used.

<a id="source-110"></a>

### 110. G. W. Gibbons (2001), Aspects of Born-Infeld Theory and String/M-Theory, arXiv:hep-th/0106059v1

<https://arxiv.org/pdf/hep-th/0106059v1>

**Passage and scope:** substantive source for one remark, §2.1 "The language of cones", pp. 3–4: the dual cone lives in the dual space; a Lorentzian metric identifies a cone with its dual; with more than one metric the distinction must be kept; the identification tied to "the unique Einstein light cone demanded by the Equivalence Principle". Informal (no proof). Used for where the Lorentzian identification is a physical commitment.

<a id="source-111"></a>

### 111. Ethan Kharitonov and Argam Ohanyan (2025), Topological cones and positively polarizable hyperbolic norms, arXiv:2508.17052v1

<https://arxiv.org/pdf/2508.17052v1>

**Passage and scope:** substantive source, §3, p. 19 only: Definition 3.23 (dual cone in a Lorentzian vector space, among causal vectors) and Proposition 3.25 with proof (a cone is a future cone iff it is self-dual with a core point of nonzero norm). Used for the Lorentzian self-duality of the cone. Recent preprint; not peer reviewed as read.

<a id="source-112"></a>

### 112. Stephen Boyd and Lieven Vandenberghe (2004), Convex Optimization, Cambridge University Press; web PDF

<https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf>

**Passage and scope:** substantive source (textbook). §2.6.1, pp. 51–53: the dual cone (eq. 2.19); the positive semidefinite cone self-dual under the trace inner product (Example 2.24, with proof); the dual of a norm cone (Example 2.25); K** as the closure of the convex hull of K. Web PDF dated 2024-02-28. Used for the trace-pairing reading of the adopted Euclidean pairing. (CONNECTED-RESEARCH may already cite second-order-cone self-duality through references 74 and 79; this entry adds the trace pairing.)

<a id="source-113"></a>

### 113. Igors Gorbovickis (2018), The central set and its application to the Kneser–Poulsen conjecture, arXiv:1511.08134v3

<https://arxiv.org/pdf/1511.08134v3>

**Passage and scope:** bibliographic route. Abstract and §1.1, p. 1: statement of the conjecture; proved for n = 2, "wide open for n ≥ 3"; proofs go through continuous contractions. Used only for the status of the conjecture.

<a id="source-114"></a>

### 114. Károly Bezdek, Zsolt Lángi and Márton Naszódi (2025), Selected topics from the theory of intersections of balls, arXiv:2411.10302v2

<https://arxiv.org/pdf/2411.10302v2>

**Passage and scope:** bibliographic route. Abstract and §2.1–2.2, pp. 1–3: Kneser–Poulsen conjectures for unions and intersections; Theorem 2.3 (true for continuous contractions, via Csikós's formula); Csikós's extension to flowers and to spherical and hyperbolic space. Used only for the status of the conjecture and of Csikós's results.

<a id="source-115"></a>

### 115. Keenan Crane, Discrete Differential Geometry (CMU 15-458/858, Spring 2019), Lecture 16: Discrete Curvature II, slides

<https://brickisland.net/DDGSpring2019/wp-content/uploads/2019/03/DDG_458_SP19_Lecture16_DiscreteCurvatureII.pdf>

**Passage and scope:** bibliographic route (lecture slides, informal). Slides "Discrete normal via volume variation" through "Discrete volume gradient": enclosed volume as a sum of pyramids from any point; the gradient of enclosed volume with respect to a vertex is the discrete area vector. Used only for the hull-vertex gradient, labelled informal.

<a id="source-116"></a>

### 116. Wikipedia, Mixed volume, revision 1376494432 (2026-09-24)

<https://en.wikipedia.org/w/index.php?title=Mixed_volume&oldid=1376494432>

**Passage and scope:** bibliographic route. § Definition: the volume of a Minkowski combination of convex bodies is a homogeneous polynomial in the scalings, with mixed volumes as coefficients; § Quermassintegrals: Steiner formula. Used only to name the classical route to derivatives of Minkowski-sum volume. Encyclopedia revision, not a primary source.
