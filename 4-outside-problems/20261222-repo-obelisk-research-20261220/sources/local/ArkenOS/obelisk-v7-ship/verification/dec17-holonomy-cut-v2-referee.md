# Referee audit of holonomy-cut v2 (17 Dec 2026)

Target: `obelisk-v7-ship/papers/holonomy-cut/holonomy-cut.tex` (21 pp.) and `checks.py`. Both repositories were read only. All runs used copies in `/tmp/dec17-holonomy/`, and independent scripts are in `/tmp/dec17-holonomy/work/`. The registry is `obelisk-v7/WALL.md` at `a8768943`.

## Verdict: ready after the fixes below, not ready as it stands

The Lean side is now honest:
- All 92 Lean names cited in the body, plus the 2 appendix-only names, are registered in WALL.md. None is private.
- The count "twenty-one choice-free theorems (15 propext+Quot.sound, 5 propext, 1 none)" is exactly right.

Build and checks:
- The .tex has 0 non-ASCII bytes.
- The log shows 0 undefined references and 0 overfull boxes.
- `checks.py` reruns in 0.06 s with output identical to `checks.out`.

Five mathematical errors remain, plus several statements of axiom and computation scope that need correcting. Every one can be fixed with a sentence-level edit, and none needs new Lean. I personally confirmed items B1–B4 and W1–W2 against the source and the registry, and reran the B2 counterexample.

## Must fix (bugs)

| # | Line | Problem | Repair |
|---|---|---|---|
| B1 | 662 | The text claims Q8 feasibility is in P on an *arbitrary* oriented 2-complex. General 2-complexes encode arbitrary Q8 equation systems, which are NP-complete (Goldmann–Russell), and the paper's own Table 2, row 3, says so. | "Let $\mathcal K\in\mathrm{TriSystem}(E,F)$ be a closed, connected, coherently oriented triangulated surface (each edge in exactly two faces); on general $2$-complexes the problem is $\mathsf{NP}$-complete~\cite{GoldmannRussell2002}." |
| B2 | 667 | "Making $\Omega(u_0,v_0)$ independent of the particular lift" is false even on $S^2$. On the tetrahedron with $\tau=(1,1,i,i)$ the instance is satisfiable (256 solutions), yet 32 of the 64 Klein lifts have odd Ω. Over the 1,024 Klein-feasible target tuples, Ω depends on the lift in 768. So a one-lift test is wrong. Polynomial time survives: Ω restricted to the affine lift space is one quadratic. | Replace "Crucially, … lift $(u_0,v_0)$)" with: "On a closed connected surface the sign layer is solvable iff $\Omega(u,v)=0$ for some solution $(u,v)$ of (1); $\Omega$ is a quadratic function on that affine space, so feasibility is decided by checking whether it is identically $1$ (it is not lift-independent, even on $S^2$)." |
| B3 | 365 | "Restricting to closed loops drops the half-rank by exactly $2$ for $L\ge2$" contradicts the paper's own lists. $r_{\rm full}(2..12)=[2,3,3,5,6,6,8,9,9,11,12]$ and $r_{\rm loop}(2..12)=[1,1,3,4,4,6,7,7,9,10,10]$, so the drops are $1,2,0,1,2,0,\dots$ | "restricting to closed loops ($\ab=0$) lowers the half-rank by $1$, $2$, $0$ according as $L\equiv2,0,1\pmod3$" |
| B4 | 360 (also 119, 163, last sentence of 365) | The text says $\sigma_K$ "is not the unrestricted sign". But `q8ClosedFourLoopChain_changeCount_ge` assumes `D.eval x = q8WordSign (4K) …` for every 12K-wire input, which is exactly the unrestricted sign. Separately, for $\sigma_K$ as a promise function on closed loops, the restricted half-rank is $3K$ for every $K$ (computed for $K=1,2,3$), so "tight only at $K=1$" is false for $\sigma_K$. | Line 360: "Every shared-wire DAG computing the unrestricted sign \leanid{q8WordSign}$(4K)$ on all $12K$ wires satisfies $\cand(D)\ge3K$ (by restriction to the closed-loop subspace); this is tight only at $K=1$, while for inputs promised to be closed loops $3K$ is tight for every $K$." Line 119: "Restricting to closed loops, whose abelianization vanishes, gives the kernel-checked bound $3K$ for the unrestricted sign, tight only for $K=1$." Line 163: "Unrestricted $12K$-wire sign: $\cand\le8K$ (sequential); kernel bound $3K$, tight only at $K=1$". |
| B5 | 599 and the 591 header | "A direct check of the same cochain satisfies the $-1$ defect" is wrong. $\mathcal A_{u,v}$ has identity entries; `heawoodTorus_twisted_imag_sat` uses the separate all-imaginary `heawoodTorusWitness`. The "+1 is unsatisfiable" claim is true. It is computational: 48 Klein colourings, and sign flips preserve the parity of −1 faces, which is odd for all of them. | "Over purely imaginary $Q_8$ a different, all-imaginary cochain (\leanid{heawoodTorusWitness}) satisfies the $-1$ defect; with $+1$ on face $13$ the system is unsatisfiable, since sign flips preserve the parity of $-1$ faces and all $48$ Klein colourings give odd parity (a computation)." |

## Must fix (overclaims and scope)

| # | Line | Problem | Repair |
|---|---|---|---|
| O1 | title 108, abstract 123, 145, 653, 656 | The title and abstract frame a Q8 versus A5 complexity separation. By the paper's own Table 2, both groups are in P on surfaces and NP-complete for systems. The only Q8/A5 contrast is single-equation solvability, which is cited, not proved. | Title of 653: "Tractable Surface Holonomy and Unrestricted-$A_5$ $3$-CNF Encoding". Sentence at 656: "Goldmann and Russell~\cite{GoldmannRussell2002} show systems of equations are $\mathsf{NP}$-complete over every non-abelian group, $Q_8$ included; we show $Q_8$ holonomy on closed surfaces reduces to $\F_2$-linear algebra plus one quadratic check, and give a kernel-checked $3$-CNF encoding into unrestricted $A_5$ systems." Paper title: "… Lean-Checked Lower Bounds and Complexity Comparisons". |
| O2 | 191, 888 | "Part of Theorem~\ref{thm:blindness}" is wrong: all six of its declarations use `Classical.choice`. Undisclosed choice users: `a5ChiralComm6_changeCount_ge_five` and five §5.1 declarations (`abelian_transversal_sum_zero`, `same_pair_marginals`, `regular_fractional_cover`, `signed_exact_margins`, `mod2_parity_margins`). Line 888 also mislocates `a5BoolDomainEq_iff`. | Replace "and part of Theorem~\ref{thm:blindness}" with "all of Theorem~\ref{thm:blindness}, Theorem~\ref{thm:barrington}(2), and the §5.1 marginal identities other than \texttt{no\_binary\_cover} and \texttt{opposite\_cover\_answers}". At 888, delete ", while \texttt{a5BoolDomainEq\_iff} does not". |
| O3 | 612 | "Zero \texttt{Classical.choice}" is attached to a part whose Q8 half uses choice. | "with zero backtracking (the $A_5$ declaration uses \texttt{[propext, Quot.sound]}; the $Q_8$ declaration \texttt{sphereSys\_twisted\_punctured\_sat} uses \texttt{Classical.choice})" |
| O4 | 191, 886 | `polySignClass_change` and `polySignClass_other` are counted in the 21 but never cited in the body. | Either cite them in the body, or change 886 to: "… nineteen record no use of \texttt{Classical.choice}. Thirteen depend on \texttt{propext} and \texttt{Quot.sound}, five on \texttt{propext} alone, and one on none." and delete "and two sign-class identities" at 191. |
| O5 | 893 | These enumerations are neither marked as computations nor shipped: Remark 270–272 (16/128/256, 152/256, the 5-gate tree, 1,152/896), Remark 404–406 (2,825 subspaces), §5.1 line 496 (576 squares, rank 28, ∧-count 90, 800 graphs, rank 621), "20 surfaces" (667), and "20/20" (719). Thm 5.2(3) asserts $\mathcal A_{u,v}$ for all $u,v$, but `a5_heawoodTorus_all_defects_sat` covers only $(u,v)=$`a5CommWitness g`. The claim is true: all 3,600 pairs were checked by program. | Add: "The finite enumerations in the remarks of Sections~\ref{sec:dag}, \ref{sec:symplectic}, \ref{sec:holonomy} and \ref{sec:dichotomy} (exact-synthesis counts, subspace enumeration, Latin-square and cubic-graph ranks, the $20$-surface and $20$-formula benchmarks) are further computations, not in \texttt{checks.py} and not kernel proofs; the kernel statement of Theorem~5.2(3) covers $(u,v)=$\leanid{a5CommWitness}$\,g$." |

## Should fix (wording and gaps)

- **W1, line 196.** "… formalized in  and ." has empty slots. Replace with "… lower bounds proved below."
- **W2, line 117.** Comma splice. Replace "\texttt{Quot.sound}, They are not" with "\texttt{Quot.sound}; they are not".
- **W3, line 128.** Delete `\noindent\textbf{Keywords.} \texttt{cs.LO}, \texttt{cs.CC}.` Categories belong in the arXiv metadata.
- **W4, line 365.** Replace "$6$ sequential" with "$8$ $\wedge$-gates in \leanid{q8WordSignDecider}$(4)$". This matches `q8WordSignDecider_eval` (2L = 8) and line 393.
- **W5, line 163.** "∧-count = 8K" should read "≤ 8K"; this is covered by the B4 repair.
- **W6, line 310.** $\Theta_U$ is surjective, not injective. Replace with "is surjective by non-degeneracy, so $\dim\ker\Theta_U=2r-\dim U$".
- **W7, lines 429–430.** The ceilings are attached to the wrong arities. Replace with "(degree-$2$ recognition ceiling, $d=3$)" and "(degree-$4$ arbitrary-readout ceiling, $d=5$)".
- **W8, line 604.** "$\ne g$" fails when $x_3^{\rm raw}$ commutes with $g$. Replace with "which need not equal $g$".
- **W9, line 405.** On $\F_2^6$ the maxima are $6-r$ and $5-r$, not $r$ and $r-1$. Replace with "Exhaustive enumeration of all linear subspaces of $\F_2^{2r}$ ($r\in\{1,2,3\}$; $2{,}825$ for $r=3$) confirms …".
- **W10, line 509, definition of $A_N$.** The Klein rows are not specified. Replace "uses the Klein four-group rows" with "uses the twelve rows $(a,\beta_a\oplus k,a\oplus\beta_a\oplus k)$, $a\in\{0,..,3\}$, $k\in\{0,1,2\}$, $\beta=(0,2,3,1)$", as in `checks.py`.
- **W11, lines 121 and 173–175.** The Q8 entry is the product sign, not a commutator. Replace with "$6$-wire pair predicate (product sign over $Q_8$, commutator test over $A_5$)".
- **W12, line 496.** Replace "$V_4$-isomorphic … $\Z/4\Z$-isomorphic" with "isotopic to the $V_4$ … $\Z/4\Z$ Cayley table".
- **W13, line 727.** Replace "(by the Section~\ref{sec:barrington} $(2,1,1)$ $\F_2$-degree ceiling)" with "\cite{GoldmannRussell2002,Horvath2011}".
- **W14, Appendix A.** Give module paths. The short names `Gate`, `latticeRows`, `no_binary_cover`, `opposite_cover_answers`, `same_pair_marginals` and `signed_exact_margins` also exist in other modules.
- **W15, citations.**
  - Move `\cite{Bouchet1987}` from line 305 to line 513.
  - Add "B.\,G.~Teubner, Leipzig" to Dickson1901.
  - Add "LNCS 1893, Springer" to BarringtonMcKenzie2000.
- **W16, Appendix.** `commutator_toggles_change` is a Boolean identity, not an alternating-group fact.

## The nine earlier items (dec17-manuscript-prep-referee.md §4)

| # | Item | Status | Evidence |
|---|---|---|---|
| 1 | cut-rank 12N | **Resolved** | L502 gives both 4N and 2N; L511 defines the measure; L513 says "a computation, not a kernel theorem". Remaining nits: W10, and the C1 check below. |
| 2 | choice-free claim | **Partly** | L117 now says the results are not choice-free throughout, and the 21 (15/5/1) count is exact. Still wrong: O2, O3, O4. |
| 3 | "every result formally verified" | **Partly** | Now flagged at L150, 599, 660, 365, 724, 893–895. Still unflagged: O5. |
| 4 | 3K via Dickson | **Partly** | 8 at K=2 and 12 at K=3 are now correct. The new framing inverts the Lean hypothesis (B4), and "exactly 2" is false (B3). |
| 5 | `poly_circuit_escape`, ln 2, non-relativizing | **Resolved** | All removed. |
| 6 | dependencies and private names | **Resolved** | Mathlib and the prior quaternion formalization are disclosed; all 92 body names are registered. Nit: W14. |
| 7 | citations | **Resolved** | All 13 requested references are present; polish in W15. |
| 8 | jargon | **Partly** | Everything else is gone; the arXiv-category line remains (W3). |
| 9 | hard-coded references | **Resolved** | No "Sec. x.y" remains; all labels resolve. New defect: W1. |

## Every cited declaration against WALL.md

All 94 names are registered: 25 locked definitions (no axioms) and 69 theorems. Axioms: P = propext, C = Classical.choice, Q = Quot.sound.

- **Definitions.**
  - SignCircuitCut: `Decider`, `Prog`, `IsAffineOn`, `Gate`, `latticeRows`.
  - CommutatorHolonomyCut: `q8PairSign`, `q8WordSign`, `tetraSys`, `sphereSys`, `heawoodTorusSys`.
  - NonSolvableHolonomyCut: `GroupWordProg`, `evalGroupWordProg`, `SpanDegLE`, `delta2At`, `affineCoset`, `q8PrefixProg`, `q8WordSignDecider`, `closedFourLoopMap`, `barAlpha`, `a5CommWitness`, `compileBarrington`, `a5ToAlphaBit`, `a5NotAlpha`, `a5AndAlpha`, `a5ClauseAlpha`.
- **No axioms:** `commutator_toggles_change`.
- **P only:**
  - `a5_every_elem_is_commutator`
  - `a5_hom_to_commGroup_trivial`
  - `heawoodTorus_twisted_imag_sat` (prose mismatch, B5)
  - `a5_heawoodTorus_all_defects_sat` (weaker than the prose, O5)
  - `a5BoolDomainEq_iff`
- **PQ:**
  - SignCircuitCut: `opposite_cover_answers`, `no_binary_cover`, `polySignClass_change`, `polySignClass_other` (the last two are uncited, O4).
  - CommutatorHolonomyCut: `sphereSys_van_kampen_closure`, `sphereSys_twisted_unsat`.
  - NonSolvableHolonomyCut:
    - group laws: `a5ToPerm_mul`, `a5Mul_assoc`, `a5Inv_mul`;
    - programs and compilation: `compileBarrington_correct`, `a5_computes_conjAll`;
    - sphere systems: `a5_sphereSys_van_kampen_closure`, `a5_sphereSys_defect_unsat`, `a5_sphereSys_punctured_sat`;
    - CNF encoding: `a5_3cnf_equisatisfiable`.
- **PCQ** (everything else): all `isAffineOn_*` helpers, the cut and cover lemmas, the symplectic and affine-coset lemmas, `q8PairSign_*`, `q8ClosedFourLoopChain_changeCount_ge` (mismatch, B4), `sphereSys_twisted_punctured_sat`, `sphereSys_abelian_blind`, the LP and exact-marginal theorems, `q8WordProg_*`, `q8WordSignDecider_eval`, `seam_cut_wires_ge`, `spanDegLE_mul`, `sum_cube_eq_zero_of_spanDegLE_lt`, `a5ChiralComm6_changeCount_ge_five`, `a5Swap_*`, and `a5Defect_uniform_LP_marginals`.
- **Count:** 21 of the 69 theorems avoid choice (15 PQ + 5 P + 1 none), as line 881 says.
- **Statement mismatches:** B4, B5 and O5; every other statement matches. The full per-name table is in `/tmp/dec17-holonomy/work/blocks.txt`.

## checks.py

- **Rerun:** output identical to `checks.out`. `LATTICE_ROWS` equals Lean `latticeRows`.
- **Connectivity:** 4N versus 2N is a genuine computation, and I reproduced it independently for N = 1..5.
- **Crossing count 12N:** correct but definitional.
- **A_N witness:** real.
- **C1 (gap).** The per-N unsatisfiability check of B_N, `assert not satisfies([0]*variables, …)`, tests only the zero vector. Unsatisfiability does hold: any B_N solution restricts to a binary cover of block 0, and `single_covers(LATTICE_ROWS)==[]`. Repair: `assert not any(all(sum(a[r] for r in range(12) if LATTICE_ROWS[r][ax]==lab)==1 for ax in range(3) for lab in range(4)) for a in product((0,1),repeat=12))`.
- The "chain" topology is dead code.

## Written proofs found valid

- Lemma 2.3, Thm 2.4 (both ∧ cases), Cor 2.5, Thm 2.7.
- Lemma 3.1, Thm 3.2, Lemma 3.4, Thm 3.5.
- Thm 4.1: the δ-indicator expansion and $(-1)^{x_0x_1}i^{x_2}j^{x_3}=-k$.
- Thms 4.2 and 4.3.
- Thm 5.2(1) (tetrahedron and induction), Thm 5.2(2) (skip cases and gauge conjugation), Thm 5.3.
- Lemma 6.1, Thm 6.2.

Independently verified group data:
- Q8 cocycle (3.2) and $[i,j]=-1$.
- All A5 indices and cycles, and that every element is a commutator.
- The Heawood torus is a closed, coherently oriented surface.
- $\mathcal A_{u,v}$ is valid for all 3,600 A5 pairs.
- The imaginary untwisted spheres are satisfiable and the twisted ones are not.

## Reproducibility

The scripts are in `/tmp/dec17-holonomy/work/`:
- `verify_groups_fast.py`
- `verify_ranks.py` (B3, B4)
- `verify_cover.py` (C1)
- `verify_misc.py` (W9, O5 counts)
- `verify_tree.py`
- `verify_sphere_imag.py`
- `verify_lift.py` (B2)
- `wallparse.py` and `dumpblocks.py` (registry)

**Not reproduced**, because no artifact or definition is available:
- 152/256, ∧-count 90, and the 800-graph rank 621;
- the 20-surface and 20-formula benchmarks;
- the Dickson synthesis for L ≤ 6.
