# Study cards: research-repository

Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study's own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.

<!-- reading list R001 -->
Date for every unit: 2026-12-20, the research date written in README.md for the whole snapshot (Archive.md: prepared 2026-12-21 00:39 UTC). The program sheets carry no date of their own.

### research-repo/top-level files   (2026-12-20; date written in README.md)
- **Asks:** What do the branches add up to, and which 25 of 64 research programs rank first?
- **Shows:** Shared question: what a machine must retain when the next task's chooser can change. F01: minimum tests 2^d−1. F06: P=NP iff a uniform polynomial record avoids live/dead collisions. J17: late reader 84 fixed bits against 67. J09–J10 census 3, 475, 11285, 22417, 23698, 23713, 23713: fifteen bits. B03a: k=Θ_ε(√log n), d≥n^{1−ε}. [ST-R001-001 to 007]
- **Status:** survey, no result of its own. Scores are "research judgments"; proofs "require independent mathematical review". [ST-R001-008]
- **Takes as supplied:** The 64-program assessment, its scores, the archive's proofs and finite checks, and each result's stated experiment and cost classification. [ST-R001-006]
- **Does not show:** Export verifies files, not theorem truth. P/NP collisions not proved unavoidable. B03a optimum open. Nine-mode entropy extension fails 240 of 283 lists. [ST-R001-004, ST-R001-008]
- **Builds on:** programs/01–64, F01, F02, F06, J09–J17, obelisk-reductions-20261220 (join, qary, group, graph, rate, menu, sharp), b03a-frontier-20261220, obelisk-audit522.
- **Links:** 9, 7, 10, 8, 14
- **Open step:** yes. It says the memory needed depends on who selects a command, when the question is revealed, which observations remain, and whether history may be discarded.
- **Weight:** central. It states the retention question and the costs that must be kept apart (answer, any future question, acquire, encode, reverse).

Results in this unit that matter most by logic and mathematics, with numbers:
- **F01** (overall rank 50): XOR-closed binary tests with minimum detecting width d of W have min|R(W)|=2^d−1. [ST-R001-002]
- **F06** (rank 34): P=NP iff a uniform polynomial-time record with polynomially many values per formula and depth avoids every live/dead collision. An equivalence, not a separation. [ST-R001-003, 004]
- **J17**: fixed bits 66 (first demand), 67 (worst advance), 84 (late), 25 (late, pooled observations). Count 3¹⁸×2⁵⁵; the old exponent 53 gave 82. Penalty 17 bits. [ST-R001-005]
- **J09–J10**: a present two-bit answer can need fifteen bits of reusable future information. [ST-R001-006]
- **F08**: two intersecting b-dimensional coordinate spaces, 2^{b+1}−1 states, width b+1, exact AND cost b−1. Ten coordinates: 10 bits 0 gates, 7 bits 2, 6 bits 4.
- **F02**: M_h=2^{dim L_h} on the full binary state space; example 2→4→16.
- **B03a**: k=Θ_ε(√log n), d≥n^{1−ε}; the general Lean theorem imports its inputs. [ST-R001-007]
- **Synthesis, running a generator:** at signal 0.0001 Wyner cost 0.000291 bits; running a Wyner optimizer about 1.859151 bits per update; another generator 0.004664 (an upper bound).

### research-repo/programs/01.md   (2026-12-20; snapshot date)
- **Asks:** What is the Wyner common information (least shared randomness for conditional independence) of noisy n-bit parity?
- **Shows:** Law 2⁻ⁿ(1+λ∏sᵢ), t=|λ|. n≥3: a atanh a=n f(a), z=aⁿ; C+f(t)=n f(a)t/z for t≤z, else n f(t^(1/n)); n=2 uses the latter. Minimum alphabet 1, 1+2ⁿ⁻¹, or 2ⁿ⁻¹. [ST-R001-009]
- **Status:** written proof. "SOTA-NEW · Ready", rank 3. [ST-R001-010]
- **Takes as supplied:** The noisy parity law and the Wyner cost; credits the DSBS (two-bit symmetric) case, symmetry reduction and mean-field tangent. [ST-R001-011]
- **Does not show:** No extrapolation to the regularized exact cost. q-ary case not covered. [ST-R001-011]
- **Builds on:** Wyner 1975; Liu, Xu and Chen 2010; obelisk-reductions join.md; branches wyner, noisy, ternarycheck.
- **Links:** 8, 4, 14
- **Open step:** no.
- **Weight:** central. Exact closed form for all n and all noise, with equality cases; prices the one product-sign dependence.

### research-repo/programs/02.md   (2026-12-20; snapshot date)
- **Asks:** Can binary linear constraint systems need different dimensions for unrestricted operator solutions and signed Pauli solutions?
- **Shows:** Separations 4 versus 8, 4 versus no Pauli realization, and family 64ᵏ versus 128ᵏ for positive integer k. A central-commutator restriction has the signed Pauli minimum. [ST-R001-012]
- **Status:** written proof. Rank 18, "Needs Audit Closure"; small systems rest on a search. [ST-R001-014]
- **Takes as supplied:** Hermitian involution variables, pairwise commuting inside each equation, signed products, exact relations. [ST-R001-013]
- **Does not show:** Small systems and the ≤7-equation obstruction are not covered by the formal power-family evidence; no uniform rank obstruction yet. [ST-R001-014]
- **Builds on:** Cleve–Mittal; Cleve–Liu–Slofstra; Slofstra–Zhang; Frembs v2; branch pauli.
- **Links:** 14, 4, 15
- **Open step:** no.
- **Weight:** supporting. Finite exact separations; outside problem, audit not closed.

### research-repo/programs/03.md   (2026-12-20; snapshot date)
- **Asks:** How stably do six indefinite quadratic measurements in temporal order I,T,U,TU,UT,TUT reconstruct a real four-vector?
- **Shows:** With differences 1−6, 2−5, 3−4 appended: 3D ≤ ‖L(F(v)−F(w))‖² ≤ 6D, D=‖v−w‖²‖v+w‖², both sharp. The six-measurement phenomenon is already known. [ST-R001-016, ST-R001-015]
- **Status:** written proof. Rank 60, "KNOWN/COLLISION · Ready"; appendix use only. [ST-R001-015]
- **Takes as supplied:** The quadratic form, the maps T and U, the orbit of six words and the weighted metric. [ST-R001-016]
- **Does not show:** No constrained optimality or robustness theorem; normalizing away scale changes the problem. [ST-R001-017]
- **Builds on:** Wang and Xu 2016; Peng, Han and Huang 2025; Rajaei 2026; reductions menu.md.
- **Links:** 7, 14
- **Open step:** no.
- **Weight:** routine. Sharp constants from Cauchy; existence is prior work.

### research-repo/programs/04.md   (2026-12-20; snapshot date)
- **Asks:** What are the extreme Fisher ratios (statistical information ratios) of a rank-two commutator resolvent as spectral diameter η grows?
- **Shows:** Suprema of 4‖X‖²op over S² and over S²+J² equal 1+η² through η=2√2. For δ=η²−8↓0 the excesses are δ²/384+o(δ²) and δ²/784+o(δ²). [ST-R001-018]
- **Status:** written proof. Rank 12, "AHEAD-OF-CURVE · Needs Audit Closure". [ST-R001-018]
- **Takes as supplied:** Hermitian G of diameter ≤η, orthonormal u,v, T=uu*−vv*, X=(I+i ad_G)⁻¹T, equal port allocation, known noise baseline. [ST-R001-019]
- **Does not show:** No uniform rank-three reduction above threshold; F₄(3)=F₃(3) has no all-dimension stabilization theorem. [ST-R001-020, ST-R001-021]
- **Builds on:** quant-ph/9901063; Tegmark–Taylor–Heavens; Beckermann–Townsend; reductions menu.md; branch acquisition.
- **Links:** 8, 14, 15
- **Open step:** no.
- **Weight:** supporting. Exact dimension-free threshold with two distinct onsets; specialized setting, audit open.

### research-repo/programs/05.md   (2026-12-20; snapshot date)
- **Asks:** When can signed products be recovered or produced under hidden calibration and erasures?
- **Shows:** 28 nonsingular parents on binary six-space: seven signs identify calibration; nine parents necessary and sufficient for complete production; a universal product needs eleven factors. Loss twelve: 231 peeling stalls, 63 ambiguous, 168 full-rank. [ST-R001-022, ST-R001-023]
- **Status:** finite check by a program, reported. Rank 52, "Needs Audit Closure"; a census. [ST-R001-023]
- **Takes as supplied:** The quadric q(u,v)=u·v, the 28 elementary rows, retained outputs and the hidden rule family. [ST-R001-022]
- **Does not show:** No higher-rank claim; the [28,7,12] code and tetrads are classical; rule family and phase convention must be stated first. [ST-R001-024]
- **Builds on:** Lévay–Saniga–Vrana; Bergvall; Chikamai–Moori–Rodrigues; Schwartz–Vardy; program 14; branch operators.
- **Links:** 4, 7, 10
- **Open step:** no.
- **Weight:** supporting. Shows that linear decoding and permitted production differ; one finite family.

### research-repo/programs/06.md   (2026-12-20; snapshot date)
- **Asks:** What dimension is forced when a shifted involution first anticommutes with itself at lag n?
- **Shows:** Aⱼ=TʲAT⁻ʲ commuting at lags 1 to n−1 and anticommuting at n generates an algebra containing M_(2ⁿ)(ℂ), so 2ⁿ divides the dimension. No longer-lag signs assumed. [ST-R001-025]
- **Status:** written proof. Rank 47, "Needs Audit Closure"; exact proof "triangular". [ST-R001-025]
- **Takes as supplied:** A Hermitian involution A, one unitary T, finite complex space, the lag pattern. [ST-R001-025]
- **Does not show:** No stable noisy divisibility substitute. [ST-R001-027]
- **Builds on:** Price 1998; Chao et al. 2017; Gao 2014; reductions menu.md.
- **Links:** 9, 4, 14
- **Open step:** no.
- **Weight:** supporting. A short local hypothesis forces an exponential dimension. [ST-R001-026]

### research-repo/programs/07.md   (2026-12-20; snapshot date)
- **Asks:** Does adding a pair-parity question help adaptive recovery of bits over a noisy binary symmetric channel?
- **Shows:** Two bits: adding x⊕y never improves any fixed horizon. Three bits with that one pair question: equal risks through five reads; at six the improvement is p(1−2p)(1−p)⁴, 0<p<½. [ST-R001-028]
- **Status:** written proof. "SOTA-NEW · Ready", rank 35; induction, sixth step finite. [ST-R001-028]
- **Takes as supplied:** Randomized adaptive whole-vector minimax recovery, independent BSC(p) replies, a shared read budget, the question menu. [ST-R001-029]
- **Does not show:** The general constrained finite problem stays open; no first-use criterion for other linear menus. [ST-R001-030]
- **Builds on:** Burnashev 2022; Nitinawarat–Atia–Veeravalli; reductions join.md.
- **Links:** 7, 10, 9
- **Open step:** yes. The next question is chosen adaptively from earlier replies, and the extra pair question first changes the achievable risk at six reads.
- **Weight:** supporting. Exact all-horizon redundancy, then a counterexample showing it does not compose to three bits.

### research-repo/programs/08.md   (2026-12-20; snapshot date)
- **Asks:** When can one fixed list of k points in the cube realize the scaled cross-polytope ±ceⱼ by convex mixtures?
- **Shows:** Iff cB₁ⁿ⊆conv(vᵢ)⊆B∞ⁿ. At c=1 a list of n+1 exists iff a Hadamard matrix of order n+1 exists. For n=5, k=6 the threshold is 3−4√3/3. [ST-R001-031]
- **Status:** finite check by a program, reported (152-orbit converse). Rank 57, "Needs Audit Closure". [ST-R001-033]
- **Takes as supplied:** A fixed vertex list in [−1,1]ⁿ and preparation-dependent convex mixtures. [ST-R001-031]
- **Does not show:** The nine-duality eleven-state result awaits a sign-pattern check; no stability gap away from Hadamard orders. [ST-R001-032]
- **Builds on:** Gillis–Glineur; Nevskii; Adams–Zvengrowski; reductions graph.md.
- **Links:** 10, 7
- **Open step:** no.
- **Weight:** routine. One sharp constant; the Hadamard reduction is elementary.

### research-repo/programs/09.md   (2026-12-20; snapshot date)
- **Asks:** How many distinct equality tables of two labelings share one row and column parity record, and which record maximizes?
- **Shows:** Large N×N: last switching scale N/(ln N−2 ln ln N+c_N+o(1)), c_N=ln 2 (N even), ln 4 (N odd). For min(m,n)≥12q ln(2q), q≥3, the maximizing difference has constant bit [q even][m≡n mod 2]. [ST-R001-034]
- **Status:** written proof. Rank 27, "Needs Audit Closure". [ST-R001-036]
- **Takes as supplied:** Two labelings with at most q labels and one prescribed parity record. [ST-R001-035]
- **Does not show:** Constant 12 is only sufficient; analytic uniformity still to be checked. [ST-R001-036]
- **Builds on:** Huq; East–Vernitski; Belmonte et al.; branch geometry.
- **Links:** 7, 14
- **Open step:** no.
- **Weight:** supporting. Exact asymptotics of record fibres; weakly tied to the chain.

### research-repo/programs/10.md   (2026-12-20; snapshot date)
- **Asks:** When does keeping only a visible statistic Ke allow exact future dynamics, and what does constancy on a fibre force?
- **Shows:** If Kf is constant on a K-fibre, the diagonal of local derivatives preserves ker K, so derivatives agree on each circuit. A component strictly larger than each circuit gets affine dependence with one slope, depending on Ke,z,t. [ST-R001-037]
- **Status:** written proof. Rank 55, "HIGH-VALUE JOIN · Needs Audit Closure". [ST-R001-037]
- **Takes as supplied:** Coordinate laws fᵢ(eᵢ,Ke,z,t), differentiable, on a stated open product domain. [ST-R001-037]
- **Does not show:** The exact and approximate costs are not yet compared on one common class of admissible states. [ST-R001-038]
- **Builds on:** Li–Rabitz 1989; Rogers–Pitman 1981; reductions sharp.md; branch predict.
- **Links:** 9, 7, 11
- **Open step:** no.
- **Weight:** supporting. Says exactly when a kept statistic determines what follows; tools are familiar. [ST-R001-039]

### research-repo/programs/11.md   (2026-12-20; snapshot date)
- **Asks:** What is the least reversible quantum memory that answers sharp tests after any command word of length ≤T?
- **Shows:** Componentwise maxima of multiplicities over nested test algebras; the dimension-weighted sum is the exact minimum for one stationary unitary per command. Deterministic incidence releases, all selectors, T≥1, r≥2: D=min(χ,r)+2^(T+1)τᵣ. [ST-R001-040, ST-R001-041]
- **Status:** written proof. Rank 8, "Needs Audit Closure". [ST-R001-043]
- **Takes as supplied:** Finite sharp tests, total commands, one final test, all pulled-back tests remain projections. [ST-R001-042]
- **Does not show:** Full-selector graph proof, restricted menus, bounded-error bound, products are separate checks; general channels can destroy sharpness. [ST-R001-043]
- **Builds on:** Witsenhausen 1976; Nayak; Bluhm–Rauber–Wolf; F02, D11; reductions sharp.md; branches execution, classicalcheck, ratecheck.
- **Links:** 9, 10, 15
- **Open step:** no.
- **Weight:** central. Exact minimum memory for all later tests, derived from the test algebras.

#### Reader of list R001: the line of argument

The top-level files sit over the program sheets and join them by one question: what must be kept when the later task is not yet fixed. Programs 11 and 10 answer it for reversible quantum tests and for visible statistics. F01, F02, J17 (described only in the top-level files) give counts: 2^d−1 tests, 2^{dim L_h} records, 17 extra bits for a late reader. Program 07 shows a redundant question that is useless for two bits yet helps for three at the sixth read. Program 01 prices generating a noisy parity; the synthesis says running it step by step costs far more. Programs 04, 06 and 05 are exact thresholds, dimension bounds and production counts in operator settings. Programs 02, 03, 08 and 09 are mostly outside problems, loosely tied to the chain. F06 restates P=NP as a collision criterion and proves no separation. Shared gaps: audits not closed, proofs not independently reviewed, and nothing here says which question or command actually occurs.

#### Reader of list R001: not read

All files on the reading list were read in full. Files that these link to (other programs, reductions, reports, conversation branches, F and D sheets) were not on the list and were not read. The F01, F02, F06, F08, J and B03a statements come from Synthesis.md and Top-25.md only.

<!-- reading list R002 -->
Each unit is one program sheet. A sheet states a result, says what is known or open, and gives scores. The scores (novelty, hardness and so on) are the sheet's own and are not used here as logic.

### research-repo/programs/12.md   (2026-12-20; folder date of the repository)
- **Asks:** With one anonymous positive ray per pair versus one per triple of five coordinates, how well can a signed angle be recovered under a calibrated mask?
- **Shows:** The best maximum aligned signed angle over passive and active transcripts is Θ(ca/K), for 0<a≤1/32, 0<c≤1/2, K≥14, with mask diag(1−c,1,1,1,1). The lower bound comes from stationary rays (six pair rays, four triple rays). A matched collision and stretch give the upper bound. [ST-R002-001, ST-R002-002]
- **Status:** conjecture or proposal. The sheet is marked "Needs Audit Closure"; no proof is given on the sheet. [ST-R002-001]
- **Takes as supplied:** Active shares at least a, an independent receiver condition that caps K, and a calibrated mask of the stated form. [ST-R002-001]
- **Does not show:** Nothing carries over from the eight-read noise floor or equal-half rigidity, which belong to different protocols. [ST-R002-003]
- **Builds on:** Bronski–DeVille–Ferguson; Garfinkle–Hillar Theorem 1; Cao et al.; Gao et al. (sheet's references). Related branch: sensing.
- **Links:** 7, 14
- **Open step:** no
- **Weight:** supporting. An exact rate for recoverable angle; the sheet wants a calibration-drift lemma next. [ST-R002-004]

### research-repo/programs/13.md   (2026-12-20; folder date of the repository)
- **Asks:** How many arrows must one simultaneous round of raw-setting transmission use to simulate GHZ statistics, and can signed pair records be reused?
- **Shows:** For n≥3 parties, even-parity settings, output XOR ∑ᵢ<ⱼ xᵢxⱼ mod two, a fixed directed graph needs n−2 arrows. At equality the graph is two inward stars allowing a singleton. There are binom(n,2)2ⁿ⁻² labeled choices. [ST-R002-005]
- **Status:** conjecture or proposal. Marked "Needs Audit Closure"; the spectral step needs correction. [ST-R002-006]
- **Takes as supplied:** Even-parity settings, the stated output XOR, and a fixed directed graph with one simultaneous round. [ST-R002-005]
- **Does not show:** The communication count is already known (Tessier et al.). Entanglement, an expectation, and a whole classical record are different resources. [ST-R002-006, ST-R002-007]
- **Builds on:** RX04, RX05; Tessier et al. §§III–IV; Maudlin; Walck and Lyons. Related branch: ghz.
- **Links:** 7, 9
- **Open step:** no
- **Weight:** supporting. The equality classification is exact; the reuse question separates keeping an expectation from keeping a record.

### research-repo/programs/14.md   (2026-12-20; folder date of the repository)
- **Asks:** How many unanimous singular outputs can a split binary quadratic space have, and what must local order choices obey?
- **Shows:** In the stipulated split binary quadratic space of dimension 2m, unanimous singular outputs number at most 2(2ᵐ−1). Saturation constrains the two planes and forces compatibility of local order choices under the stated signed multiplication convention. [ST-R002-008]
- **Status:** conjecture or proposal. Marked "Needs Audit Closure"; the proof is only linked. [ST-R002-009]
- **Takes as supplied:** The stipulated space, the signed multiplication convention, and the return, orientation and lift assumptions of the linked proof. [ST-R002-008, ST-R002-009]
- **Does not show:** Count saturation alone does not rebuild phases or prove a global order. [ST-R002-009]
- **Builds on:** Lévay–Saniga–Vrana; Cameron–Liebler; De Beule–Hallez–Storme; Gavrilyuk; program 05. Related branch: operators.
- **Links:** 4, 3
- **Open step:** no
- **Weight:** supporting. Unsigned counts are classical; the sign-dependent constraint is the new part, as the sheet says. [ST-R002-010, ST-R002-011]

### research-repo/programs/15.md   (2026-12-20; folder date of the repository)
- **Asks:** What do a half-circle response, adaptive location cuts and a time-lag statistic show, and what does adding histories do?
- **Shows:** A stationary half-circle response keeps the constant and weighted odd Fourier modes and kills nonzero even modes. Binary location cuts on one persistent point halve the search interval. A directed time-lag statistic in the stated moving model separates signs hidden at equilibrium. [ST-R002-012]
- **Status:** survey, no result of its own. The sheet says the transform and bisection are known. [ST-R002-013]
- **Takes as supplied:** Temporal structure and a persistent point must be declared. [ST-R002-013]
- **Does not show:** No new general result; the sheet gives the headline results as routine. [ST-R002-014]
- **Builds on:** program 10 (two-time example); Gautier–Kitamura; Rubin; Jiao–Zhu; Kamilov et al.; Levitt–Guţă–Nurdin. Related branch: sensing.
- **Links:** 9, 7
- **Open step:** no
- **Weight:** routine. Known tools; only the hidden-sign pair is used, to show when adding histories refines a quotient. [ST-R002-013]

### research-repo/programs/16.md   (2026-12-20; folder date of the repository)
- **Asks:** For which exponents is the heat semigroup on the even Clifford algebra sharply contractive, and what projection bounds hold?
- **Shows:** In the even complex Clifford algebra on 2n Majoranas, heat u^N is sharply contractive from 2 to q=3,4 at u=(q−1)^(−1/4). For orthonormal frames of ranks r,s, ∑ⱼ‖E*γⱼF‖²HS≤min(2rs,rs+r+s). S≤R log₂ R holds for R≤8 or R/2ⁿ≥1/8. [ST-R002-015]
- **Status:** negative result. One part fails: nine-mode entropy loses 240 of 283 multiplier lists; the endpoints survive. [ST-R002-017, ST-R002-018]
- **Takes as supplied:** Full normalized Fock trace and the stated parity model. [ST-R002-015]
- **Does not show:** Carlen–Lieb's full-algebra threshold uses a missing degree-one witness, so it is not carried over. [ST-R002-016]
- **Builds on:** M03; X01 (fails); Carlen–Lieb; Gross; Quantum KKL §6.1; Hastings–O'Donnell. Related branch: hypercontract.
- **Links:** 9, 7
- **Open step:** no
- **Weight:** supporting. Exact endpoints and an independent rectangular bound survive; the entropy route is closed off by a counted failure.

### research-repo/programs/16c.md   (2026-12-20; folder date of the repository)
- **Asks:** How many AND gates does an XOR–AND circuit need to compute the parity HC₄ of directed Hamiltonian four-cycles?
- **Shows:** HC₄ is the XOR of six monomials on twelve arc bits; the record is 9 ≤ J₁(HC₄) ≤ 14. Every Walsh coefficient has valuation four, divisibility gives eight, and the next digits exclude an eight-gate DAG. The 14-gate DAG is 6+4+4 ANDs, checked on all 4,096 inputs. J₂(HC₄) ≥ 8 is separate. [ST-R002-019, ST-R002-020, ST-R002-021, ST-R002-022]
- **Status:** finite check by a program, reported. The 14-gate DAG and the HC₅ data are exhaustive checks; the lower bound is a written proof. [ST-R002-022, ST-R002-025]
- **Takes as supplied:** The XOR–AND model with arbitrary affine operations and fanout; arcs as independent bits; the M04 and X02 receipts as reported. [ST-R002-019, ST-R002-022]
- **Does not show:** No gate count from 9 to 13 is settled as the optimum; nine-gate spectra that agree modulo 8 do not compute the target. [ST-R002-023, ST-R002-026]
- **Builds on:** M04; X02; F08; Boyar–Peralta–Pochuev (March 2000); Braulov et al. (14 December 2026); OpenAI (November 2026).
- **Links:** 10, 14
- **Open step:** no
- **Weight:** central. Exact Walsh-digit exclusion and an explicit circuit pin the cost to 9..14; an outside theorem gives at most 7, so the bound is not implied. [ST-R002-024]

### research-repo/programs/16t.md   (2026-12-20; folder date of the repository)
- **Asks:** In a 16-state triangle-update machine, how many writes are needed before every joint reply is reachable at one endpoint?
- **Shows:** The universal saturation horizon is 18 writes, counting the supplied first key as write 1. The witness from (1,3) with first key 0 reaches five replies through write 17 and all six at endpoint (3,0) at write 18. [ST-R002-027]
- **Status:** kernel-checked by the study's own account, in part. Seven finite goals are refuted (229,417 clauses, 700,079,729 steps); the closed application was never compiled whole. [ST-R002-029]
- **Takes as supplied:** The Core model: 16 states, three keys, visible shifts, and the oriented-triangle guard. The seven goal types are hypotheses of the checked theorem. [ST-R002-028, ST-R002-029]
- **Does not show:** The audit read saved logs without replaying them; no broad recovery claim; no formula over graph or update families. [ST-R002-029, ST-R002-031]
- **Builds on:** X03; D48; Yin (2019) survey; Zhang (June 2026) §§2.4–3.
- **Links:** 9, 11
- **Open step:** no
- **Weight:** supporting. An exact finite extremum with a clear scope; the sheet keeps it as an appendix example. [ST-R002-030]

### research-repo/programs/B03a.md   (2026-12-20; folder date of the repository)
- **Asks:** Can binary CSS codes with all in-block logical CNOTs by coordinate permutations have near-linear distance, and how does that compare to ordinary hypergraph products?
- **Shows:** For k≥3, D≥2, n = O(kFₖ D log(2D)) with Fₖ = ∏(2ⁱ−1), weight five, incidence six. At k/√log₂ n → c the distance exponent is 1−c²/2. Ordinary hypergraph products have optimum min(½,1−c²/2) and length Θ(D max(D,kFₖ)) at D≥4. [ST-R002-032, ST-R002-033]
- **Status:** written proof. The sheet says "the written construction"; marked Ready. [ST-R002-032]
- **Takes as supplied:** CSS codes; the logical gate set realized by permutations; fixed intrinsic weight five for the product comparison. [ST-R002-032, ST-R002-033]
- **Does not show:** At c = ½ the unrestricted optimum is only known to lie in [⅞,1]. At D = 3 a 1,337-site example defeats pivot deletion, so length stays open. [ST-R002-034, ST-R002-035]
- **Builds on:** Koh et al. Table 2; Mao–Sun–Zhang §§5–6; branches independent_css, gaugelean, flaglean, hll, redteam_fix.
- **Links:** 14, 2
- **Open step:** no
- **Weight:** central. It settles attainability from Problem 6.2 and gives a sharp converse for ordinary products. [ST-R002-036]

### research-repo/programs/B03b.md   (2026-12-20; folder date of the repository)
- **Asks:** What is the minimum length of a binary stabilizer code with full logical (g,g⁻ᵀ) action by site permutation, under a distance and weight budget?
- **Shows:** For k≥7, d≥2, W≥2d, with N=2ᵏ−1, L=2ᵏ⁻¹−1: M=⌈d/2⌉NL for 2d≤W<3d, M=dN for W≥3d. If the part of |GL(k,2)| on primes above (W−1)² exceeds M, the minimum length equals M, and CSS attains it. [ST-R002-037]
- **Status:** written proof. Marked Ready; the mixed-Pauli reduction "has now had a separate read". [ST-R002-037, ST-R002-039]
- **Takes as supplied:** The arithmetic condition on the large-prime part, tested for each k. [ST-R002-038]
- **Does not show:** The condition is not monotone: for d=3, W=10 the part stays 11,303 from k=11 to 12. No bounded-incidence corollary follows. [ST-R002-038]
- **Builds on:** Koh et al. Table 2; Mao–Sun–Zhang §§5–6; branch codes_b_c.
- **Links:** 14, 2
- **Open step:** no
- **Weight:** central. An exact minimum under a stated number-theoretic test; it separates point and line costs, even for mixed Pauli checks.

### research-repo/programs/B03c.md   (2026-12-20; folder date of the repository)
- **Asks:** Is the optimal length-15 CSS code with all ordered logical CNOTs by permutation, k=3, d≥4, unique?
- **Shows:** Exactly one pair of row spaces, up to permutation and global X/Z exchange. The two final orbits have sizes 56 and 168, with image orders 168 and 7. The enumeration reduces 6,336 cases to 224 survivors. [ST-R002-040, ST-R002-041]
- **Status:** finite check by a program, reported. The sheet speaks of an "independent enumeration". Marked Ready. [ST-R002-041]
- **Takes as supplied:** CSS row spaces on 15 qubits with k=3 and d≥4. [ST-R002-040]
- **Does not show:** The length 15 is already in Koh et al. Table 2. Extension beyond CSS needs a new reduction. [ST-R002-041, ST-R002-042]
- **Builds on:** B03b; Koh et al. Table 2; Mao–Sun–Zhang §§5–6; branch codes_b_c.
- **Links:** 14, 2
- **Open step:** no
- **Weight:** supporting. A uniqueness class at one small exact case; the orbit data make it checkable.

### research-repo/programs/B03d.md   (2026-12-20; folder date of the repository)
- **Asks:** What redundancy must a returned list of checks have when a logical Singer cycle acts by a physical permutation?
- **Shows:** For a binary stabilizer code with physical permutation acting as diag(A,A⁻ᵀ), A Singer of order 2ᵏ−1, a returned indexed check list has at least n entries or at least k redundant checks. For an independent list with return period t, m=(2ᵏ−1)/gcd(2ᵏ−1,t): φ(m)∣k and (ℤ/m)ˣ=⟨2,−1⟩. [ST-R002-043, ST-R002-044]
- **Status:** written proof. The sheet says the character identity "follows by filtration and duality"; marked Needs Audit Closure. [ST-R002-044]
- **Takes as supplied:** Cyclic equivariance of the list, and the independent-list return convention, stated explicitly. [ST-R002-044]
- **Does not show:** These are check-presentation statements and do not imply hardware latency. Small k must be checked separately. [ST-R002-045]
- **Builds on:** B03a, B03b; B10; Zhan–Ye–Deng Theorems 1–2; Kuehnke–Eisert; Prakash; Koh et al. (characteristic-polynomial obstruction).
- **Links:** 14, 2
- **Open step:** no
- **Weight:** supporting. An exact obstruction on how a symmetric code can be presented; compatible with a full-Clifford no-go. [ST-R002-046, ST-R002-047]

### research-repo/programs/B05.md   (2026-12-20; folder date of the repository)
- **Asks:** Which positive sums of translated Kramers–Wannier lines are possible, and can they have a bounded-bond product form?
- **Shows:** Nonnegative integer sums of every Tᵏηᵉ and TᵏD, one identity line and at least one D line, are classified by odd divisors d∣L. With q=L/d, invertible support ⟨Tᵈ,η⟩ and duality support one coset. R(A)≥2ᴸ/(4q) (even L≥6) and ≥2ᴸ/(16q) (odd L≥11); an MPO has χ⁴≥R(A). [ST-R002-048, ST-R002-049]
- **Status:** written proof, with finite checks reported. Spin-kernel traces and Fourier multiplicities confirm support for 5≤L≤12. Marked Needs Audit Closure. [ST-R002-050]
- **Takes as supplied:** Full physical character support at L≥5, identity coefficient one, a compatible output tensor cut for the MPO. [ST-R002-052]
- **Does not show:** General spatial gauging may change the line basis or multiplicities. With identity multiplicity two, G=I+D has bond at most three. [ST-R002-049, ST-R002-051]
- **Builds on:** Seifnashri–Shao (November 2026); Seifnashri–Shao–Yang; a local translation audit and character checker.
- **Links:** 15, 2
- **Open step:** no
- **Weight:** central. A complete classification with an exponential obstruction; a counter-case shows exactly which assumption carries it.

#### Reader of list R002: the line of argument

These twelve sheets split into two groups. Programs 12 to 16t are scattered small results, each tied to an earlier study label (M03, M04, X01, X02, X03, RX04, RX05). Program 16c carries the clearest exact content: Walsh valuation four, divisibility giving eight, and an explicit 14-gate circuit, so the cost of HC₄ lies between 9 and 14. Program 16 shows a route that fails: 240 of 283 lists lost, while the endpoints stand. Programs 15 and 16t are examples that calibrate what records and histories can recover.

The B03 sheets form one chain. B03a builds permutation codes with near-linear distance, B03b gives the exact minimum length under a prime-part test, B03c fixes the length-15 case as unique, and B03d proves a redundancy law from the Singer cycle. B05 is separate but similar: an exact classification, then a rank bound, then a control case that shows which assumption is needed.

#### Reader of list R002: not read

Nothing on the list was left unread. All twelve files were read in full. No Lean, log or linked paper was opened; links in the sheets were not followed.

<!-- reading list R003 -->
### research-repo/programs/B08.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** Is there a smallest quantum channel that is informationally degradable (complete Rényi sense) but not conjugate degradable?
- **Shows:** Rational channel with (d_A,d_B,d_E)=(2,3,3). Variance-defect Choi matrix 18x18, PSD of rank six. 9x9 Farkas dual positive definite, trace -743264/771147: no degrading map. Partial-transpose form -8772524/2313441: not conjugate degradable. Coherent information 0.1564365196 bits/use. Qubit-output rigidity argument gives minimal input and receiver dimensions. [ST-R003-001, ST-R003-002, ST-R003-003, ST-R003-004, ST-R003-006]
- **Status:** written proof. Plus exact rational certificates checked by program; sheet says "Ready", "Local draft". [ST-R003-002]
- **Takes as supplied:** Zhu–Wang Proposition 3.4 and Theorem 3.5 (variance order gives the dominance); Wolf–Pérez-García normal form; a source still needed for the rank-two classification. [ST-R003-002]
- **Does not show:** Nothing for larger input dimensions. Not the first nondegradable examples: Hirche has them for 1/2 <= x < 4/7. [ST-R003-005, ST-R003-006]
- **Builds on:** Hirche Corollary 5.2 and Example 5.4; Zhu–Wang §3; Wolf–Pérez-García §III; statistical-experiments join.md.
- **Links:** 15, 8, 7
- **Open step:** no.
- **Weight:** supporting. Exact certificates and a minimality argument, but an outside problem with close prior work.

### research-repo/programs/B09.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** How heavy must the parity checks of a CSS quantum code be if it carries a transversal diagonal (coordinate-by-coordinate phase) gate?
- **Shows:** Binary C2 in C1, t>=2, nonzero rank K_tau: if d_Z>=2, some active X row has weight at least 2^t. If d_Z>=3 and every X row has total weight at most 2^t, every Z generating list has a row of weight at least four. Boundary examples exist. Also K_tau+max{d_X-1,(t-1)(d_Z-1)}+(d_Z-1) <= n. [ST-R003-007, ST-R003-009]
- **Status:** written proof. Sheet says "Needs Audit Closure"; witness generated for 2<=t<=7. [ST-R003-009]
- **Takes as supplied:** The form tau(u1..ut)=sum w_i prod u_j,i vanishes when one argument is in C2; dual Reed–Muller bound; asymmetric Singleton bound. [ST-R003-008]
- **Does not show:** The sheet retires the joint distance bound as implied by Singleton and Prakash, and asks to prove the physical gate reduction first. [ST-R003-010]
- **Builds on:** Reddy–Kashyap; Prakash; a local theorem and certificates.
- **Links:** 15, 10
- **Open step:** no.
- **Weight:** supporting. Sharp two-sided weight boundary with a matching example; peripheral to the chain.

### research-repo/programs/B10.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** Can Hadamards on a subset of qubits, plus a permutation, be a gate when the code has the full logical GL(k,2) from permutations?
- **Shows:** For k>2, such a gate preserves a pure-Y logical Lagrangian, which must be one standard sector (X or Z type). In CSS codes the exchange ranks agree, so both off-diagonal blocks vanish. k=2 is a saturated exception. [ST-R003-011]
- **Status:** written proof. In a local paper, not in the sheet; "Needs Audit Closure". [ST-R003-011]
- **Takes as supplied:** Full standard logical GL(k,2) symmetry and a fixed logical frame. [ST-R003-011, ST-R003-013]
- **Does not show:** Stronger no-full-Clifford statements already overlap Koh et al.; only the exact gate no-go, the k=2 exception or the classification-free proof is offered. [ST-R003-012]
- **Builds on:** B03; Koh et al.; Zhan–Ye–Deng Theorems 1–2; Kuehnke–Eisert; Prakash.
- **Links:** 15
- **Open step:** no.
- **Weight:** routine. A short exact no-go that sits close under a published classification.

### research-repo/programs/CUT.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** If two sets of edge-labelled bit rows give identical counts on every cut of a graph, how different can they still be?
- **Shows:** (1) Odd girth g: distinct row sets differ by at least 2^(g-1) rows each way; equality exactly for a parity switch on the cube of a shortest odd cycle. Bipartite: cuts determine the set. (2) K_11: 55 edges, balanced 5|6 cuts, multiplicity 1320: all 165 triangle parities are free. (3) n>=12: all C(n,3) parities free at multiplicity at most T*2^(n+3), T=C(n,3). (4) Two owners: 2^165 records remain after publishing a xor b. [ST-R003-014, ST-R003-015, ST-R003-016, ST-R003-017, ST-R003-019]
- **Status:** written proof. Both extensions "written proofs"; K_11 rank counts independently confirmed (31, 30 on 462 cuts). [ST-R003-019]
- **Takes as supplied:** Record = the histogram on every cut (balanced cuts for K_n); subset inversion; a random code with union bounds for n>=12. [ST-R003-014]
- **Does not show:** Least multiplicity for n>=12. The girth theorem needs all cuts, not only balanced ones. One inequality on line 13 is garbled in the sheet. [ST-R003-018, ST-R003-019]
- **Builds on:** the cut study and Observatory (K_11 witness); Diaconis–Sturmfels; Krotov; covering and detecting array papers.
- **Links:** 7, 4, 9
- **Open step:** no.
- **Weight:** central. Exact least size of what a record cannot see, with the equality case, plus independent hidden bits.

### research-repo/programs/D10.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** What is the smallest reversible machine that reproduces a finite deterministic system's final report on all words up to depth T?
- **Shows:** Recurrence: equate future rows at remaining depth j; sum incoming multiplicities per destination; take the maximum over commands and over forgetting one layer; start with one per depth-T class. The last sum is the exact permutation and unitary dimension. [ST-R003-020]
- **Status:** written proof. Held elsewhere (Growth, item 11); three-state searches are controls. [ST-R003-022]
- **Takes as supplied:** A finite total deterministic system, all initial states, one fixed final deterministic report, all words through T. [ST-R003-021]
- **Does not show:** No separate priority: it is the commutative case of item 11. [ST-R003-022]
- **Builds on:** Growth; item 11 (the commuting proof).
- **Links:** 9, 10, 11
- **Open step:** no.
- **Weight:** superseded. By the sheet's own words, a special case of item 11.

### research-repo/programs/D11.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** What must be remembered about an alternating binary form to predict all responses to adjacent moves that fire only when the two positions pair to one?
- **Shows:** For every length n: merge adjacent intervals while their cross pairing has a nonzero entry; keep the final cuts and B inside each block. Two preparations answer every word alike exactly when these records are equal. Seven slots: 1,771,437 predictive states among 2,097,152 tables. [ST-R003-023, ST-R003-026]
- **Status:** written proof. "Needs Audit Closure"; counts checked to seven by census, to six again. [ST-R003-026, ST-R003-027]
- **Takes as supplied:** Named ordered positions; output B(x,y); zero leaves the frame, one replaces (x,y) by (x+y,x). Degenerate forms allowed. [ST-R003-024]
- **Does not show:** Nothing about unrestricted moves. The necessity induction awaits an independent referee check. [ST-R003-027]
- **Builds on:** Brown–Humphries; Sjöstrand; Seven; a concurrent direct census; endpoint induction.
- **Links:** 9, 11, 7, 10
- **Open step:** yes. The requester names the adjacent pair, and the pairing value alone decides whether that interaction changes the frame.
- **Weight:** central. Exact all-length minimal state with both directions: a silent cut suffices, a restoring learner proves necessity.

### research-repo/programs/D71.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** In a synchronous two-row erasure ladder, when do unequal erasures become detectable, and how many records must be kept up to horizon H?
- **Shows:** Erasure masks x,y in {0..2^L-1}: equal masks survive; unequal masks reach vacuum at 2L+2+min(x,y). Record count K_L(H)=min(2^L, 1+max(0,H-2L-1)). All 2^L types are needed first at H=2^L+2L; L bits first at H=2^(L-1)+2L+1. [ST-R003-028, ST-R003-029]
- **Status:** written proof. All mask pairs at widths 1–5 checked by an independent program. [ST-R003-030]
- **Takes as supplied:** A four-bit synchronous rule with local carry and presence; the erasure domain of preparations. Two other preparation domains give other counts. [ST-R003-028]
- **Does not show:** Forever survival is not from the finite check. No general survival or memory law; engineered automata already do such tests. [ST-R003-030, ST-R003-031]
- **Builds on:** the D71 rule and proof; Kutrib–Malcher; Arrighi–Fargetton–Wang.
- **Links:** 9, 11, 7
- **Open step:** no.
- **Weight:** supporting. Exact horizon-to-memory law for one engineered ladder.

### research-repo/programs/F01.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** How many different reports must an XOR-closed family of tests produce to separate every required distinction from zero?
- **Shows:** If d is the least number of tests that avoids the zero answer on W, then even longer covers give at least 2^d-1 distinct reports on W. At width two the third nonzero word is compulsory. [ST-R003-032]
- **Status:** written proof. One quotient and finite descent; sheet says "Ready". [ST-R003-034]
- **Takes as supplied:** A required set W, an XOR-closed family of tests with a finite cover; reports need only differ from zero. [ST-R003-032, ST-R003-033]
- **Does not show:** Little novelty: critical exponent and full support are prior art; where W comes from is left to F02. [ST-R003-033, ST-R003-034]
- **Builds on:** Johnsen–Shiromoto–Verdure; an eight-position census; F02.
- **Links:** 3, 4, 7
- **Open step:** no.
- **Weight:** supporting. Small but exact: XOR closure forces the third answer at width two.

### research-repo/programs/F02.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** How many reusable records does a binary detector need when any word of up to h transvections (shears along an axis) may follow?
- **Shows:** Join detector and axes when they pair to one. If the vertices reachable within h steps span rank r, exactly 2^r records are required on the full space, even with arbitrary deterministic encoders. [ST-R003-035]
- **Status:** written proof. Both directions, by the sheet's ratings; "Ready". [ST-R003-035]
- **Takes as supplied:** A finite nondegenerate alternating binary space, allowed axes, every word of length at most h. [ST-R003-036]
- **Does not show:** Finite-horizon observability is established. The exponential need goes away if the word is chosen in advance; restricted inputs count occupied cosets. [ST-R003-037, ST-R003-038]
- **Builds on:** Petreczky–Wisniewski–Leth; items 11 and D11; F01.
- **Links:** 9, 7, 11
- **Open step:** yes. It says that when the word is chosen matters: a choice made in advance removes the exponential memory requirement of the example.
- **Weight:** central. Exact memory from a graph rank, and timing of the choice changes it exponentially.

### research-repo/programs/F03.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** At a fixed binary encoding width, how little entropy can a randomly activated finite order (the set generated downward) carry?
- **Shows:** Independent fair activation: entropy = sum over points of 2^-(number strictly above). Full affine width m: minimum is min over b=1..m of b+(m-b)/2^b. Fixed optimal width d>=1, any number of points: minimum 2-2^(1-2^(d-1)). Maximum d is attained by an antichain. [ST-R003-039, ST-R003-040, ST-R003-041]
- **Status:** written proof. Topological ordering and chain code; "Ready". [ST-R003-042]
- **Takes as supplied:** A finite order and independent fair activation; a fixed probability law. [ST-R003-039]
- **Does not show:** Biased laws, or cost at fixed size and width; priority unconfirmed; the bounds are called elementary. [ST-R003-042]
- **Builds on:** Szczesny; F04 (equality lemma); F08.
- **Links:** 8, 10, 9
- **Open step:** no.
- **Weight:** supporting. Two sharp minima that separate stored bits from expected information.

### research-repo/programs/F04.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** How much does summing per-switch sensitivities overcount the entropy of a deterministic output of independent bits?
- **Shows:** H(Y) = sum of input entropies times flip sensitivities, minus conditional dual total correlation. Equality with the weighted sum exactly for subcube fibres. For Boolean Y only constants and signed coordinates qualify. [ST-R003-043, ST-R003-044]
- **Status:** written proof. Condition on other bits; all chain-rule orderings. [ST-R003-043]
- **Takes as supplied:** Independent binary inputs with full support; a deterministic finite output. [ST-R003-043]
- **Does not show:** Not new in substance: a short synthesis of established dependence and edge-boundary inequalities. [ST-R003-045]
- **Builds on:** Austin; Ellis–Keller–Lifshitz; serves F03.
- **Links:** 8, 3
- **Open step:** no.
- **Weight:** supporting. Exact identity with exact equality case; explains overcount when several switches cause one event.

### research-repo/programs/F05.md   (2026-12-20; archive date in the repository folder name)
- **Asks:** Can P against NP be said as a statement about pairs that fixed tests eventually fail to tell apart?
- **Shows:** P differs from NP iff an NP target admits opposite-label pairs on which each fixed uniform polynomial-time predicate eventually agrees. For a supplied NP-complete language, P=NP iff a finite panel gets zero worst-pair residual entropy over all input sizes. [ST-R003-046, ST-R003-047]
- **Status:** written proof. Diagonalization and a finite decoder; "Ready". [ST-R003-046]
- **Takes as supplied:** Countably many uniform polynomial-time predicates, closed under finite Boolean combinations; a supplied NP-complete language. [ST-R003-047]
- **Does not show:** No new lower bound; does not extend to arbitrary polynomial advice. [ST-R003-048, ST-R003-049]
- **Builds on:** Mahaney 1982; F06 strengthens it.
- **Links:** 10, 7
- **Open step:** no.
- **Weight:** routine. A correct-looking reformulation that the sheet itself calls mostly standard.

#### Reader of list R003: the line of argument

Most units ask the record-and-question test (link 7): when does a record fix the answer? CUT gives the sharpest form: the least difference all cuts miss is 2^(g-1) rows, and many parities stay free. F02 and D11 carry the test over all later words (link 9): the exact memory is 2^r, or the block record. D10 is a special case of item 11. D71 turns horizon into an exact record count. F01 shows XOR closure forces every nonzero answer. F04 gives the equality case that F03 needs, so F03 separates bits stored from entropy. F05 puts P against NP in the same record-and-question form, and F06 is said to strengthen it. B08, B09 and B10 are outside quantum problems that share the method more than the objects. The sheets name further joins: F01 to F02, F02 with 11 and D11, F03 with F08, F05 with F06.

#### Reader of list R003: not read

All 12 listed files were read in full. Not read, because not on the list: the local papers, checkers and proof notes the sheets cite, items 11, F06 and F08, the other program sheets, and the outside papers. No cited paper was checked and no proof or program was rerun.

<!-- reading list R004 -->
Date for every unit: 2026-12-20, from the folder name `20261220` (archive date). Inside the texts, dates run to December 2026 (e.g. "17 December 2026" in M10).

### research-repo/programs/F06.md   (2026-12-20; archive date in folder name)
- **Asks:** Can a small, fast record of a partial SAT assignment (a prefix) always tell live prefixes from dead ones? When does that mean P=NP?
- **Shows:** P=NP iff some polynomial-time prefix record, with polynomially many values per formula and depth, separates live and dead prefixes within every layer. Under P≠NP one sequence of live/dead pairs defeats every such fixed record eventually, with prefix and suffix lengths growing faster than log input size. [ST-R004-007]
- **Status:** conjecture or proposal. The equivalence is written; layer size and preservation are Lean-checked; existence of the defeating sequence is open. [ST-R004-008]
- **Takes as supplied:** Inequality (P≠NP) for the defeating sequence; the record families (polynomial time, polynomially many values). [ST-R004-007]
- **Does not show:** No lower bound against general efficient computation follows. The existence of the sequence is open. [ST-R004-009]
- **Builds on:** F07 (named as host); Mahaney 1982; Bova and Slivovsky 2014.
- **Links:** 10, 7
- **Open step:** no
- **Weight:** supporting. An exact equivalence between a memory-style record and P=NP; no new bound, the key sequence is open.

### research-repo/programs/F07.md   (2026-12-20; archive date in folder name)
- **Asks:** Can predictive memory, implementation cost and information be compared under one common experiment?
- **Shows:** Fix one domain, family of future questions, representation class, law and cost unit. Quotient by equality of future answers first. Then compute support, differences, entropy and AND costs on that domain. [ST-R004-010]
- **Status:** survey, no result of its own. A synthesis row. [ST-R004-011]
- **Takes as supplied:** One shared domain, question family, representation class, law and cost unit. [ST-R004-010]
- **Does not show:** No theorem freely converts entropy to reversible storage, samples, gates or physical work; reversible and sharp quantum cases need extra hypotheses. [ST-R004-011, ST-R004-012]
- **Builds on:** 11 and F01 to F08 (named as the parts it joins).
- **Links:** 9, 10, 8
- **Open step:** no
- **Weight:** supporting. Sets the common frame (quotient by future answers) but proves nothing new itself.

### research-repo/programs/F08.md   (2026-12-20; archive date in folder name)
- **Asks:** How many AND gates must an injective XOR–AND encoder use to compress the union of two coordinate subspaces that meet at zero?
- **Shows:** Subspaces of dimension a ≥ b ≥ 1; encoder to m bits saves s = a+b−m > 0. It needs at least ⌈(s+1)/2⌉ ANDs, or at least s in one parallel layer. With equal levels, minimum width b+1 costs exactly b−1 gates. For b=5, six bits cost four gates and seven bits cost two. [ST-R004-013, ST-R004-014]
- **Status:** written proof. Sheet marks it Ready; independent checking is still to be done. [ST-R004-016]
- **Takes as supplied:** A common unrestricted encoder on the union; other inputs unconstrained. [ST-R004-015]
- **Does not show:** Nonlinear acquisition and decoding are excluded. The full width frontier is not solved; the map leaves 3 versus 4 ANDs open for dimensions six and five at seven bits. [ST-R004-015]
- **Builds on:** Proof companion "Gate costs"; Find and Boyar 2014; P07 and P08 objects.
- **Links:** 10, 8
- **Open step:** no
- **Weight:** central. Exact paid-step (AND) counts with a tight bound and an explicit two-gate witness; closes the equal-level case.

### research-repo/programs/JET.md   (2026-12-20; archive date in folder name)
- **Asks:** Is a broad class of regular nonoccupation stationary branches of the Clifford commutator equation ruled out?
- **Shows:** No. An even Clifford algebra on eight Majoranas gives a counterexample: X(t,δ)=exp[tA+h(t)D+δB] with h(t)=½log(cosh(3t)/cosh t) satisfies [X,K(X)]=0, and δ=t² gives an analytic branch with a nonzero grade-four hopping term. At t=δ=log 2 a rational witness has X_xy=39/16 and K_xx=K_yy=66625/256. [ST-R004-017, ST-R004-018, ST-R004-019]
- **Status:** negative result. A counterexample to an earlier exclusion; an exact checker is cited. [ST-R004-017]
- **Takes as supplied:** The undressed one-hopping ansatz of the earlier study (its source computation survives, missing a spectator factor in extra modes). [ST-R004-020]
- **Does not show:** The unrestricted constant-one inequality stays open; only the wider stationary claim is refuted locally. [ST-R004-020]
- **Builds on:** The secular PTE study and constant-one bridge; Carlen–Lieb.
- **Links:** 14, 15
- **Open step:** no
- **Weight:** supporting. A clean exact counterexample that shows a rigidity route fails; narrow scope.

### research-repo/programs/M10.md   (2026-12-20; dated texts inside run to 17 Dec 2026)
- **Asks:** What is the preparation contextuality threshold of the full 24-cell model, and what survives against earlier public work?
- **Shows:** The threshold λ≤1/2 was proved earlier for arbitrary measurable ontic spaces (commit of 10 October 2026). The local 8-state model is a strict compression: eight vertices with zero average and second moment I/2, with affine maps reproducing the table. Fixed-visibility uniqueness fails by a small Hermitian perturbation. [ST-R004-044 to ST-R004-048]
- **Status:** taken back or corrected. The headline is already known; only the compression stays. [ST-R004-044]
- **Takes as supplied:** The Lean model uses rationals; the lower-bound argument still needs checking over the reals. [ST-R004-046]
- **Does not show:** Not an answer to the original threshold question. The Bu–Wu–Xu 18-ray theorem leaves M10's visibility and cardinality results intact (different setting). [ST-R004-044]
- **Builds on:** Hance 9 Sep 2026; trureturing proof file; Selby et al.; Spekkens et al.; Chailloux et al.
- **Links:** 15, 14
- **Open step:** no
- **Weight:** superseded. The main threshold was public first; the eight-state compression is a small appendix fact.

### research-repo/programs/README.md   (2026-12-20; archive date in folder name)
- **Asks:** How are the 64 scored programs grouped by research question, with status and wave?
- **Shows:** Six groups: Statistical experiments; Reversible evolution; Quantum acquisition; Symmetry and physical action; Computation and representation; Incidence constraints. Each has a table of rank, program, proof status, wave, plus short guidance (e.g. keep 9–14 for directed cycles until a lower bound). [ST-R004-001, ST-R004-005]
- **Status:** survey, no result of its own. Scores are those of the December 20 ranking. [ST-R004-001]
- **Takes as supplied:** The later synthesis for topic assignments and paragraphs; the ranking for scores. [ST-R004-001]
- **Does not show:** The capacity proof does not by itself cover S1; fixed-channel theorems do not apply to U1; pairwise orthogonality does not carry operator multiplication. [ST-R004-002, ST-R004-003, ST-R004-006]
- **Builds on:** `../obelisk-reductions-20261220/strategy.md`; the revised ranking Report.
- **Links:** 14, 10, 9
- **Open step:** no
- **Weight:** routine. An index with limit notes; the results sit in the sheets it lists.

### research-repo/programs/S1.md   (2026-12-20; archive date in folder name)
- **Asks:** What is the minimum simulating rank for a quantum channel with a discarded or measured input, and does it match capacity?
- **Shows:** For T = N ∘ Trₖ, block length n and error e < 1, the worst minimum rank is exactly ⌈r_N(n,e)/kⁿ⌉. For identity on d levels it is ⌈(1−e)dⁿ/kⁿ⌉. At d = k = 2 the rank rate vanishes while quantum capacity is one. [ST-R004-021]
- **Status:** written proof. Packet argument is elementary; converses need care. [ST-R004-022, ST-R004-024]
- **Takes as supplied:** Arbitrary entanglement between main and discarded inputs; the output-approximation objective (not reference preservation). [ST-R004-021]
- **Does not show:** No universal coherent-information formula; the distinction from Corollary 32 is kept. [ST-R004-023]
- **Builds on:** Atif, Pradhan and Winter (Def. 27, Conj. 33); Hayashi, Cheng and Gao.
- **Links:** 9, 8
- **Open step:** no
- **Weight:** central. Exact rank formula plus a counterexample to a published conjecture, from rank at most rkⁿ and packets.

### research-repo/programs/S10.md   (2026-12-20; archive date in folder name)
- **Asks:** What is the least purity of the first marginal after a balanced two-copy fermionic splitter on a pure six-mode state of fixed parity?
- **Shows:** With Γ_ab = (i/2)〈[γ_a,γ_b]〉, 128ν₂−23 ≥ (3/2)‖Γ‖²_F + (29/48)‖Γ‖⁴_F. The minimum is 23/128, reached on one Spin(12) orbit per parity up to phase. [ST-R004-025]
- **Status:** written proof. Backed by an independent expansion of all 78 terms. [ST-R004-026]
- **Takes as supplied:** Pure input of fixed parity on six complex modes; the objective from Hoshino–Matsuda–Ashida. [ST-R004-025]
- **Does not show:** Mixed states and parity-superposed inputs do not follow. [ST-R004-027]
- **Builds on:** Hoshino–Matsuda–Ashida; Gigena et al. Eqs. 64–65; Bedulli and Gori; Sárosi–Lévay.
- **Links:** 14, 15
- **Open step:** no
- **Weight:** supporting. An exact minimum with a short identity and orbit classification; normal form overlaps earlier work.

### research-repo/programs/S11.md   (2026-12-20; archive date in folder name)
- **Asks:** On full even Pauli shells, how far apart are the vector (Gram) relaxation value and the signed operator value?
- **Shows:** For the full weight-two shell, the Gram value is at least 29^(−1/2) and the operator value at most (3/r)^(1/4). On the incident graph J_r (degree D=2(r−1)(r−2)), least eigenvalue τ_r=−r²/4+4dist(r/4,ℤ)², so ϑ(J_r)/|J_r| → 1/9, while β(J_r)/|J_r| ≤ √(3/r) → 0. [ST-R004-028, ST-R004-029, ST-R004-030, ST-R004-031]
- **Status:** written proof. Sheet marks it Needs Audit Closure. [ST-R004-028]
- **Takes as supplied:** The Lovász theta formula for vertex- and edge-transitive graphs; the existing operator proof and fourth-moment comparison. [ST-R004-030]
- **Does not show:** The exact full-shell theta value is open; the sign quantifier and the ordered-tensor remark need correction. [ST-R004-030]
- **Builds on:** Lovász; Sason 2023; Xu–Schwonnek–Winter 2024; Hastings 2024; Xu et al. Aug 2026.
- **Links:** 14, 10
- **Open step:** no
- **Weight:** central. Fixed positive normalized theta against vanishing normalized operator value, with exact eigenvalues; no earlier case found.

### research-repo/programs/S12.md   (2026-12-20; archive date in folder name)
- **Asks:** With a fixed public classical report, how much pair coherence can a delayed reader recover?
- **Shows:** Even sector of 128 states; question is one of 28 weight-two shifts. Unrestricted upper bound 4p(1−p) = 16/25 at p=1/5, attained by measuring each qubit in a tilted basis and publishing the string. The constrained flat-affine optimum is 13148/78125 and also uses zero output qubits with private classical flags. [ST-R004-033 to ST-R004-035]
- **Status:** written proof. Sheet marks it Needs Audit Closure; ceiling and attainment written. [ST-R004-034]
- **Takes as supplied:** Report condition imposed on basis inputs; unrestricted readers with the stated contraction condition. [ST-R004-033]
- **Does not show:** No claim that quantum memory is needed; that would need a different model. [ST-R004-036]
- **Builds on:** Bar-Yossef, Jayram and Kerenidis 2008; Ohst, Schlösser and Uola July 2026; the flat-affine parity-block dual certificate.
- **Links:** 9, 7
- **Open step:** no
- **Weight:** supporting. Exact ceilings with explicit attaining instruments; the unrestricted value is a simple overlap calculation.

### research-repo/programs/S13.md   (2026-12-20; archive date in folder name)
- **Asks:** After how many steps must a monitored unitary routing on a hexagon either stay confined to an arc or show it?
- **Shows:** The uniform horizon is 2d+1: ker E_{2d+1} = S, the span of arc-confined inputs. The routing example first escapes after 2d+1 in every site dimension. [ST-R004-037]
- **Status:** written proof. Needs Audit Closure; a formal source supplies the missing scalarity step. [ST-R004-038]
- **Takes as supplied:** Fair local routings (no invariant subspace on an edge); matching operators T₀, T₁ at site dimension d. [ST-R004-037]
- **Does not show:** Unit norm and spectral radius below one are different; the wording "strict contraction" must be replaced. Other cycles and unequal sites are not covered. [ST-R004-039]
- **Builds on:** M07 horizon sections; Krovi and Brun 2006; Wang et al. 2024.
- **Links:** 7, 11
- **Open step:** no
- **Weight:** supporting. An exact finite horizon with a repaired gap, narrow to this routing model.

### research-repo/programs/S14.md   (2026-12-20; archive date in folder name)
- **Asks:** Do strictly self-dual CSS codes with full permutation logical groups exist at logical dimensions six to eight?
- **Shows:** The four existence questions were already answered by Kornstein (Theorem 2, Corollary 3). No new existence claim survives; only matched-distance, matched-length comparisons remain. [ST-R004-041, ST-R004-042]
- **Status:** taken back or corrected. Existence claim withdrawn as already known. [ST-R004-042]
- **Takes as supplied:** Matching logical group, permutation action and equivalence convention. [ST-R004-042]
- **Does not show:** No improved length or distance. Reopen only at a fixed-distance saving or certified optimum. [ST-R004-043]
- **Builds on:** Kornstein 2026; Koh et al. §VII.
- **Links:** 14
- **Open step:** no
- **Weight:** superseded. Existence is already covered by Kornstein's theorem, which uses the same 318-coordinate module.

#### Reader of list R004: the line of argument

These twelve units are program sheets from the 20 December research repository, not studies. Most share one move: fix the permitted tests, quotient by their answers, then price what is kept. F07 states that frame as a synthesis. F08 gives the exact paid-step count under it (AND gates, ⌈(s+1)/2⌉ lower bound). F06 turns the same record idea into an exact equivalence with P=NP, and notes no general lower bound follows. S1, S12 and S13 ask what a record must hold: rank for a discarded subsystem (exact ⌈r/kⁿ⌉), a public report (ceilings 16/25 and 13148/78125), and path confinement (horizon 2d+1). S11 shows a vector relaxation staying positive (theta ratio → 1/9) while the operator value vanishes. JET and S14 and M10 are corrections: a counterexample (JET), existence already known (S14), and an earlier public threshold (M10). README maps all 64 and lists gaps (directed-cycle interval 9–14, 3 versus 4 ANDs). Together they add exact small results, mostly marked Needs Audit Closure, plus honest retractions.

#### Reader of list R004: not read

Nothing in my list was skipped; all 12 files were read in full. Files linked from the sheets (the other 52 program sheets, the Report, the proof companions, Lean files) were not in my list and not opened.

<!-- reading list R005 -->
Unit names are program sheets from the research repository of 20 December. Each sheet is a short audit of one manuscript. Nobody rebuilt any proof for these cards.

### research-repo/programs/S15.md   (2026-12-20; archive date)
- **Asks:** Is the Sibson variational formula strictly below its Sibson target (an information measure) at every finite outer exponent?
- **Shows:** Local claim: both kernel readings give ratio one for 1≤r≤β, β=α/(α−1); for β<r<∞ both are bounded by exp((1/β−1/r)I_{α(1−1/r)}), so every dependent finite source is strictly separated. The binary identity case is already known. [ST-R005-001, ST-R005-002, ST-R005-003]
- **Status:** written proof. A local claim, "Needs Audit Closure"; the sheet states it and does not set out the proof. [ST-R005-001]
- **Takes as supplied:** Finite alphabets, finite α>1, Esposito-Gastpar-Issa v3 definitions and both kernel conventions. [ST-R005-003]
- **Does not show:** Tensorization and minimax extensions are unverified; the r=∞ attainment is close to the source's Theorem 5.4. [ST-R005-004]
- **Builds on:** Esposito-Gastpar-Issa v3 (§9.2, Theorem 5.4); Issa-Wagner-Kamath; paired with "M14".
- **Links:** 14, 8
- **Open step:** no.
- **Weight:** routine. Sharpens a known strict example to all dependent sources; proof not shown here.

### research-repo/programs/S2.md   (2026-12-20; archive date)
- **Asks:** Can two copies of a classical record force a quantum (non-classical, entangled) optimal reference state?
- **Shows:** In a stated classical bit-qutrit example, every unrestricted optimal joint reference for two copies is NPT (partial transpose not positive, so entangled) for 0<α<½. Cubed-affinity case: PPT optimum in [25/144,3/16), joint optimum 3/16, product value (5/12)²=25/144. [ST-R005-005, ST-R005-006]
- **Status:** written proof. "Needs Audit Closure": an extra factor 2 in the A²B² term must be removed. [ST-R005-007]
- **Takes as supplied:** A specific classical bit-qutrit source and optimized Rényi quantities for a reference state. [ST-R005-005]
- **Does not show:** No single universal witness and no exact PPT value; neither interval endpoint is shown sharp. [ST-R005-008]
- **Builds on:** arXiv 2604.14055 §3.2; Massey Theorem 3.2; Schmitt et al.; Yang and Gour.
- **Links:** 14, 8, 15
- **Open step:** no.
- **Weight:** supporting. An all-optimizer counterexample to product references; one example, proof text needs repair.

### research-repo/programs/S3.md   (2026-12-20; archive date)
- **Asks:** How much quantum memory is needed to keep all even Majorana (fermion operator) moments of length up to 2t within error ε, when classical flags are charged?
- **Shows:** Q10: lim (m→∞) 1−R_t=g(a_t), a_t=1−(1−ε)^{1/(2t)}; lim t(1−R_t)=−ln(1−ε)C_Q/2, C_Q=sup g(x)/x. Q12 (diagonal decoder): best multiplier between 1.078066172756 and 1.078066172757, a 7.8066% leading saving over random discard. C_Q≤1.5 replaces C_Q<1.91227328896. [ST-R005-009, ST-R005-010, ST-R005-012]
- **Status:** written proof. Rate theorem kept; numerical certificate for Q12; 3/2 vectorization still to check. [ST-R005-013]
- **Takes as supplied:** Integer t≥1, 0<ε<1/2, one parity sector on m modes (dimension 2^{m−1}), common CPTP pair, all flags counted. [ST-R005-014]
- **Does not show:** Unrestricted C_Q is open above 1.078066...; the certificate does not check the coding or entropy arguments. [ST-R005-011, ST-R005-013]
- **Builds on:** Shared-cut theorem, Q08-Q13, M03 interpolation derivative, cubic bound; antecedent Bluhm-Rauber-Wolf.
- **Links:** 9, 8, 15, 14
- **Open step:** no.
- **Weight:** central. Exact limiting cost of memory for a stated set of later tests; multiplier exact only under restriction.

### research-repo/programs/S4.md   (2026-12-20; archive date)
- **Asks:** Do all quadratic constraints on the Bell-sampling support of two identical pure copies follow from stabilizer and subsystem-purity constraints?
- **Shows:** The written support definition (ψ⊗ψ*) is wrong: it gives b_ψ(0)=2⁻ⁿ, forcing c=0, against the manuscript's own c=1 witness. With ψ⊗ψ the proof chain (T²=T, commuting symplectic projections) is judged plausible. Ranked KNOWN/COLLISION, priority to be withdrawn. [ST-R005-015, ST-R005-018]
- **Status:** taken back or corrected. "Withdraw the priority claim"; "Broken Extension". [ST-R005-015]
- **Takes as supplied:** Pure states, Bell sampling on identical copies, affine Clifford relabeling. [ST-R005-019]
- **Does not show:** The repaired argument is only "plausible"; closure of the constraint space under products is not proved. [ST-R005-018]
- **Builds on:** M16 manuscript and Lean algebraic certificate; Aguilar et al. 2026; Haug Theorem 1.
- **Links:** 14, 15
- **Open step:** no.
- **Weight:** superseded. Priority lost by the sheet's score line. That line conflicts with its body, which found no later proof. [ST-R005-016, ST-R005-017]

### research-repo/programs/S5.md   (2026-12-20; archive date)
- **Asks:** Just above the blocking threshold in a binary symplectic space, how few hyperbolic lines must a set contain, given its distance from every extremal set?
- **Shows:** |S|=M+1, δ(S)≥2k−1: minimum T(S)=kq(q+2)/8−k(k−1), 1≤k≤q/4; later results cover k≤q/2 for q≥16. q=8: 10, 18, 24, and 28 at k=4. q=4,k=2: 45 distance-five sets also score 4, so localization fails. q≥16, δ≥q+1: q³/16−q/8 (254 at q=16, not 252). [ST-R005-020, ST-R005-022, ST-R005-023, ST-R005-024, ST-R005-025]
- **Status:** kernel-checked by the study's own account. Lean declarations and receipts recorded; inspected without replay. [ST-R005-026]
- **Takes as supplied:** V=F₂^{2m}, q=2^m, fixed alternating form, M=(q+2)(q−1)/2, polar-compatible hyperbolic quadrics. [ST-R005-020]
- **Does not show:** The m=2 classification and the zero-line minimum are already known; checks were not replayed. [ST-R005-026]
- **Builds on:** M06 manuscript, Theorems A-C, QB.* Lean, BR08; Das et al. Theorem 4.8; Sahoo-Sastry, Sahoo-Sahu.
- **Links:** 14, 4
- **Open step:** no.
- **Weight:** central. Exact minima with stability (one nearby quadric) plus explicit small cases where the pattern breaks. [ST-R005-021]

### research-repo/programs/S6.md   (2026-12-20; archive date)
- **Asks:** Can the order-two genuine multi-entropy (a three-party entanglement measure) of fermionic Gaussian states be nonzero, and what are its extremes?
- **Shows:** Three-mode W state: Z=1/9, purities 5/9, ratio 81/125, giving ½log(125/81)≈0.216932 nats. 81/125 is claimed as global minimum ratio and maximum of GM₂. Z₃=14/6561. The W value is old; a real 2N-dimensional determinant and Schur form are the residual claims. [ST-R005-027, ST-R005-028, ST-R005-029]
- **Status:** written proof. Lean checks finite sub-lemmas only; no build or replay. [ST-R005-030]
- **Takes as supplied:** Party-grouped Fock coordinates, a four-copy permutation choice with a compensating sign, parity-definite Gaussian states. [ST-R005-027]
- **Does not show:** No general trace-to-Pfaffian theorem tied to the Fock definition was found; the (2,2,2) frontier is open. [ST-R005-030, ST-R005-031]
- **Builds on:** M12.main.1-5, T194, audit_em_p3; Gadde et al.; Berthière-Gaudin; Camargo-Iizuka-Nishida.
- **Links:** 14, 15
- **Open step:** no.
- **Weight:** supporting. An explicit nonzero value and claimed sharp extremum; the headline value was already published.

### research-repo/programs/S7.md   (2026-12-20; archive date)
- **Asks:** When can two damped reflections (flips with shrink factors) be realized by gates on one three-state classical memory, and how far off are they otherwise?
- **Shows:** For 3×3 stochastic U,V with trU=trV=tr(UV)=1: 1/A+1/B≥4. Common three-state means representation (contrast ≤1/2) iff a⁻²+b⁻²≥4. For a=b=s the error is at least λ(4s+1−√(4s²+8s+7))/12; at s=3/4 exactly λ(8−√61)/24≈0.003953. [ST-R005-032, ST-R005-033, ST-R005-034]
- **Status:** written proof. Formal statements inspected without rebuilding. [ST-R005-036]
- **Takes as supplied:** One stochastic 4×3 preparation matrix, one 3×2 response matrix, fixed probes, 0<λ≤1/2. [ST-R005-035]
- **Does not show:** No shared random choice among triples; the separate C66 objective stays conditional. [ST-R005-035]
- **Builds on:** Theory C65, C77, C66; de Vicente; Cobucci et al.; Schmid et al.
- **Links:** 9, 7, 14
- **Open step:** no.
- **Weight:** supporting. Sharp iff plus one exact radical gap: a fixed small memory provably cannot carry two operations.

### research-repo/programs/S8.md   (2026-12-20; archive date)
- **Asks:** Does the conditional Sibson chain rule (dependence costs adding over stages) hold at finite order α?
- **Shows:** No, for fixed finite α≠1. Four atoms above one (Δ=Θ(q), D_α=O(qr), q=r^{1/(α−1)}); three atoms below one (Δ=Θ(r^α), D_α=O(r)). Δ/D_α→∞, so the inequality fails for every minimization that permits the Markov reference, on one distribution per order. [ST-R005-037, ST-R005-040]
- **Status:** written proof. A new short two-regime proof is written on the sheet; "Needs Audit Closure". [ST-R005-037]
- **Takes as supplied:** Finite alphabets, Markov reference M=P_Z P_{X|Z} P_{Y|Z}, fixed order. [ST-R005-041]
- **Does not show:** Membership of M in the nine reference classes is still to be listed; nothing about competitors not bounded by that divergence. [ST-R005-038, ST-R005-039]
- **Builds on:** Esposito-Gastpar-Issa v3 §8 (167); the local Theorem 1.
- **Links:** 8, 14
- **Open step:** no.
- **Weight:** central. Small explicit counterexample with unbounded ratio closes the question for every class holding M.

### research-repo/programs/S9.md   (2026-12-20; archive date)
- **Asks:** If some Pauli measurements are omitted, when is a state that is unique among pure states also unique among all states?
- **Shows:** Equivalent for |T|≤d/2 omissions; both fail at |T|=d/2 exactly on commuting affine isotropic (n−1)-cosets. Short quartic argument: e₄(A)>0 for |T|<d/2. Structured noncommuting supports up to 2^(n+1)−1 omissions (31 at four qubits). e₄=0 alone does not mean failure. [ST-R005-042, ST-R005-043, ST-R005-044]
- **Status:** written proof. Lean proves integer sum-of-squares and block inequalities on stated hypotheses. [ST-R005-042]
- **Takes as supplied:** n qubits, d=2^n, omitted nonidentity Paulis; real kernel spanned by the omitted set. [ST-R005-042]
- **Does not show:** Arbitrary noncommuting supports at four or more qubits stay open. [ST-R005-045, ST-R005-046]
- **Builds on:** M17 (Theorem 1, centralizer certificate); Ma et al. 2016; Zhang-Zhu-Zeng; Li-Sun-Zeng.
- **Links:** 7, 15, 14
- **Open step:** no.
- **Weight:** supporting. Sharp half-dimension boundary with a short proof: exactly when missing records cause ambiguity.

### research-repo/programs/SCAN.md   (2026-12-20; archive date)
- **Asks:** For a scanner that reduces letter pairs again and again, what must be remembered about a word, and how short can a witness word be?
- **Shows:** Words are classed by their sequence of pending letters. Inside every completion-profile class all 6^d joint patterns and 2^d event patterns occur. Shortest length on a fixed tail: 2^d|u|+Σ_{j<d}2^j(2[f_j=0]+[r_j≠blank]); maximum 2^d|u|+3(2^d−1). [ST-R005-047, ST-R005-048, ST-R005-049]
- **Status:** kernel-checked by the study's own account. Joint theorem with Lean proof; independent finite check to depth three. [ST-R005-048]
- **Takes as supplied:** The aligned rule: equal pairs vanish, differing pair emits first letter, odd last letter pending. [ST-R005-050]
- **Does not show:** Alignment convention still to check; priority rests on searches. [ST-R005-051]
- **Builds on:** H31 predecessor classification; D10; Myhill-Nerode; Bennett.
- **Links:** 9, 12, 14
- **Open step:** no.
- **Weight:** supporting. Exact minimal state and exact witness length for one rule; narrow language.

### research-repo/programs/SIDE.md   (2026-12-20; archive date)
- **Asks:** With a fixed quantum memory of a binary label, how much extra classical information is needed to reach a given discrimination contrast?
- **Shows:** Minimum I(S;A)=R_g(d)=J(√((d²−1+g²)₊/g²)), J(z)=1−h₂((1+z)/2), for overlap 0<g≤1; R₀=0. Converse by concavity and Jensen; attained by a binary symmetric side channel. At g=31/36, d=4/5: squared bias 12361/24025, 0.412224242830437 bits. [ST-R005-052, ST-R005-053, ST-R005-055]
- **Status:** written proof. Both bounds sketched; "Needs Audit Closure". [ST-R005-053]
- **Takes as supplied:** Uniform binary label, pure-state memory, classical channel independent of the memory given the label. [ST-R005-052]
- **Does not show:** Only a consumptive (memory-destroying) measurement; no biased prior or noncommuting mixed pair. [ST-R005-054]
- **Builds on:** Watrous weighted Helstrom theorem; offered to join "program 04".
- **Links:** 8, 10, 15
- **Open step:** no.
- **Weight:** supporting. Exact priced tradeoff, matched both ways by a short argument; binary case only.

### research-repo/programs/U1.md   (2026-12-20; archive date)
- **Asks:** If two inputs are drawn independently from the current law and combined by a quandle operation (a self-distributive turn), where does the law go?
- **Shows:** On each positive-mass orbit of the eventually active turns, the normalized law tends to uniform on finite orbits; its largest atom tends to zero on infinite orbits. Entropy tends to orbit-label entropy plus mass-weighted log orbit sizes. [ST-R005-056, ST-R005-060]
- **Status:** written proof. Full-support transvection case has fresh Lean replay; general case written. [ST-R005-057]
- **Takes as supplied:** A countable quandle and independent redraw of both inputs from the current law. [ST-R005-059]
- **Does not show:** Nothing for a held controller, which is a different process; no general rate theorem. [ST-R005-058]
- **Builds on:** Touri-Nedić 2011; quandle idempotents (arXiv 2204.11288).
- **Links:** 11, 8, 14
- **Open step:** yes. Which pair interacts is supplied by independent resampling; holding a controller fixed, so who acts persists, gives a different process.
- **Weight:** central. From self-distributivity alone plus redraw, derives the limit law; separates interaction law from resampling choice.

#### Reader of list R005: the line of argument
These twelve sheets do not prove things from each other. They share one shape: fix what is recorded or kept, then find exactly what it can still answer. S7 and S3 price a kept memory against later operations or tests. SIDE prices the extra classical information beyond a kept memory. SCAN gives the exact state and witness length for a rewrite rule. S9 finds when omitted measurements leave ambiguity. S8, S2 and S15 test whether information quantities behave over stages or copies, and give strict failures. S5 and S6 are extremal results with exact numbers. S4 shows how a wrong definition and prior work remove a claim. U1 is the one sheet on dynamics, and it shows that the outcome depends on who is resampled. By logic and mathematics the strongest are S8, S3, S5 and U1.

#### Reader of list R005: not read
All twelve listed files were read in full. The manuscripts, Lean files, certificates and outside papers they name were not opened; they are not on the list. README.md in the same folder was only glanced at (first 40 lines and unit rows).

<!-- reading list R006 -->
### research-repo/programs/U2.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** How many fresh preparations does it take to learn a binary subspace when an exact spanning test follows each coordinate addition, with chains fixed in advance or adapted to feedback?
- **Shows:** With chains fixed in advance the minimum is the middle binomial coefficient. With feedback at most d+r(d−r) preparations suffice, r being the quotient rank. At d=4 the adaptive optimum is five even with interleaving, against six fixed. The adaptive lower bound is floor(d²/4) divided by log₂(d+1), so a logarithmic gap remains. [ST-R006-001, ST-R006-002]
- **Status:** conjecture or proposal. A ranked program sheet; quadratic necessity is still to prove or refute. [ST-R006-004]
- **Takes as supplied:** All initial binary subspaces are allowed, an exact spanning test follows each coordinate addition, and the cost counted is fresh preparations only. [ST-R006-001, ST-R006-002]
- **Does not show:** A general adaptive optimum. The logarithmic gap is open, and the sheet says to prove or refute quadratic necessity first. [ST-R006-002, ST-R006-004]
- **Builds on:** Standard symmetric chains and binary basis exchange (upper bounds); the sheet links to menu.md and to the original ranking, Report.md#pU2.
- **Links:** 10, 9
- **Open step:** no.
- **Weight:** supporting. Exact count for fixed chains and an exact value at d=4, but the adaptive optimum is open by a logarithmic factor.

### research-repo/programs/U3.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** Does gauging any order-eight subgroup of Q₈ × C₂ reveal a twist that restriction cannot see?
- **Shows:** For the specified C76 class of Q₈ × C₂, every order-eight subgroup detects the twist by simple-object fusion after gauging, for all enumerated boundary choices. The quaternion subgroups change simple counts. The three abelian ones change the invertible group from Klein four to cyclic order four. [ST-R006-005]
- **Status:** finite check by a program, reported. Exact census reproduced; needs audit closure. [ST-R006-006]
- **Takes as supplied:** The C76 cocycle class, its marking, and the enumerated boundary choices. [ST-R006-005, ST-R006-006]
- **Does not show:** The general formula, which the sheet says is public. The remaining eleven proper subgroups agree only on the data tested. [ST-R006-006, ST-R006-007]
- **Builds on:** Lin, Wang and Zheng (November 2026); the earlier M02 result; the twist review in conversation/branches/twist.md; the sheet links to sharp.md.
- **Links:** 6
- **Open step:** no.
- **Weight:** supporting. A concrete exact census that separates two tests of a hidden class, but a general formula already covers the example.

### research-repo/programs/U4.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** What is the finest identity a reader can hold continuously, and how does it differ from what is needed to predict the future?
- **Shows:** With a decoder per stage the finest common identity is the component partition generated by all within-stage equalities. A record predicting all reports instead uses the intersection of those equalities. A clockless decoder must also respect equal labels across stages. The four-bit example in R22 recovers the endpoint reversibly with no continuously available nonconstant identity. [ST-R006-008, ST-R006-009]
- **Status:** survey, no result of its own. It restates the deterministic common-part construction. [ST-R006-009]
- **Takes as supplied:** A decoder per stage, equalities within each stage, and the deterministic common-part setting. [ST-R006-008, ST-R006-009]
- **Does not show:** Anything beyond established common information theory for the general quotient. The sheet says the component argument is not new. [ST-R006-010]
- **Builds on:** Common information and components (the linked arXiv paper); R22 for the four-bit example; the sheet links to join.md.
- **Links:** 7, 9
- **Open step:** no.
- **Weight:** routine. The general statement is known; only the moving parity counterexample separates identity from prediction and endpoint recovery.

### research-repo/programs/U5.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** What is the smallest receipt alphabet that lets every offered effect be undone when each branch has an approved injective return?
- **Shows:** For each public branch, assume every offered effect has an approved injective return. Two choices share a receipt exactly when they induce the same effect map on the original worlds. The minimum alphabet is the maximum number of distinct maps over branches. [ST-R006-011]
- **Status:** conjecture or proposal. A ranked lemma stated on a sheet, without a written proof there. [ST-R006-011]
- **Takes as supplied:** A finite protocol with public branches and an approved injective return for every offered effect. Idle counts as a choice when available. [ST-R006-011, ST-R006-012]
- **Does not show:** Anything when recovery is noninjective: it can erase distinct effects with no receipt. Injectivity is needed on the compared images. [ST-R006-012]
- **Builds on:** Witsenhausen (1976), side-information coding; N28, R28 and the reversible memory paper; the sheet links to sharp.md.
- **Links:** 7, 9, 10, 11
- **Open step:** yes. It says what a second, independent party who controls the action must reveal so that the table can be restored. [ST-R006-014]
- **Weight:** supporting. The count is easy but exact, and the noninjective case shows where the converse fails.

### research-repo/programs/U6.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** Can a qubit be transferred perfectly at zero geometric invariant, and what does one uninterrupted pulse cost?
- **Shows:** The supplied coupling manuscript allows perfect qubit transfer by the specified complex sequence at zero invariant. With one uninterrupted pulse, positive v and the receiver initially zero, it gives B ≥ 3π/4 and Δ ≥ π²/(2B²) in the source normalization. [ST-R006-015]
- **Status:** conjecture or proposal. The sheet says the proof needs a fresh audit. [ST-R006-017]
- **Takes as supplied:** The coupling manuscript, its specified complex sequence, and its normalization. A same-generator comparison, pulse schedule and unit conversion are still to be demanded. [ST-R006-015, ST-R006-016]
- **Does not show:** A universal geometric cost. The manuscript and an independent proof do not yet agree on all allowed controls. [ST-R006-016, ST-R006-018]
- **Builds on:** Catalogue result R35; the general two-qubit interaction cost paper (quant-ph/0112168); the sheet links to sharp.md.
- **Links:** 15, 10
- **Open step:** no.
- **Weight:** routine. A restricted bound resting on an unverified manuscript; it only guards against reading a chosen invariant as a universal cost.

### research-repo/programs/WRITE.md   (2026-12-20; from the repository folder name 20261220, as the sheet has no date)
- **Asks:** What is the least number of writes needed for full period 2^w in a grounded four-symbol feed-forward network of depth w?
- **Shows:** In the specified grounded model over F₄ the exact least number of writes is the sum over k from 1 to w of min(⌈2^(k−1)/2⌉, w−k+1). The lower bound propagates ranks of finite differences modulo constants, and a Pascal-digit schedule meets it. Closure was checked through w=128 and sample trajectories through w=8. [ST-R006-019]
- **Status:** written proof. Finite checks reported; the sheet marks it as needing audit closure. [ST-R006-019]
- **Takes as supplied:** The grounded model over F₄, with supplied source values and held roots. [ST-R006-020]
- **Does not show:** The bipartite extension is exact only for the restricted single-Pascal-mode class; an unrestricted one-write gap remains at w=11. [ST-R006-021]
- **Builds on:** The Palomar finite temporal model proof; Pascal finite differences (the linked arXiv paper); the sheet links to sharp.md.
- **Links:** 10, 9, 13
- **Open step:** no.
- **Weight:** supporting. An exact formula with a matching schedule, but tied to one specialized model with supplied sources and an open bipartite gap.

### research-repo/obelisk-reductions-20261220   (2026-12-20; written in the report text, "20 DEC 2026")
- **Asks:** How does the cost of keeping an answer available change when a controller picks the next operation, a reader picks a question, or a reversible device cannot drop its past?
- **Shows:** Reversible memory grows at the best Holevo rate C of the possible last letters. For noisy parity the source cost and the execution cost agree above a switch τ and are strictly separated below it (τ=0.85213103 for three bits). For six points with disjoint-pair edges the online memory is 13 states at two steps against 12 static. Sharp tests give rate log₂ of a spectral radius. [ST-R006-023, ST-R006-024, ST-R006-025]
- **Status:** written proof. Internal review and finite checks; no Lean certificate or independent review. [ST-R006-026]
- **Takes as supplied:** Pure initial states for attainment, and error going to zero. The sharp-test rate also needs every pulled-back test to be a projection. [ST-R006-023]
- **Does not show:** The exact minimum execution cost below the switch is open. No priority claim is made for the separation. [ST-R006-027, ST-R006-024]
- **Builds on:** Programs 01 and 11, D10, J11, F03, F07, J17 and the 62 case tables; Nayak, Schumacher and Westmoreland, Cubitt et al., Witsenhausen, Sakai and Iwata, Blondel and Nesterov.
- **Links:** 9, 10, 7, 8, 11
- **Open step:** yes. It says an external controller picks any sequence of labels and a reader later picks one question; a rare command chosen by the controller can dominate the cost. [ST-R006-024, ST-R006-027]
- **Weight:** central. Exact capacity theorem, strict separation of two minima, and an exact six-point count of 13 against 12, all derived from the same record-and-question test.

#### Reader of list R006: the line of argument

The six program sheets are one-page ranking entries; the report is the body of results they point to. The report's method is the record-and-question test with a price: an answer is kept exactly when equal records never go with different answers, and the cost is counted as reversible memory. The last-letter capacity theorem sets the base rate. The menu chapter lets the reader choose the question. The graph chapter shows an exact difference between online memory and static codes (13 against 12). The sharp-test chapter takes in the whole past through a spectral radius. Noisy sums on groups give the strict gap between the cheapest source and the cheapest execution, with the rare-command counterexample. U5 and U4 are small lemmas of the same kind (receipts, identity versus prediction). U2, U6 and WRITE price learning, control and writing. U3 is a separate finite census. The sheets repeat their own limits: audits and priority checks are still open.

#### Reader of list R006: not read

Nothing on the list was left unread. I read every file in full, including reader.txt (127.6 KB). It is a paginated copy of chapters 01 to 09 and matches the markdown files in the folder; its math glyphs were garbled in places, so I read the formulas from the markdown. I did not open the linked papers, the original ranking, README.md of the programs, or the files tests.py and verify.py, because they are not on the list.

<!-- reading list R007 -->
### research-repo/obelisk-final-20261220   (2026-12-20; date written in Report.md)
- **Asks:** Which results of the whole research collection survive attack and prior-art comparison, how strong are they, and in what order should they be released?
- **Shows:** A ranking of 50 programs with proofs, scores and withdrawals. Strongest by logic:
  - 11, release law: minimum reversible dimension D_T(G,r)=min(χ,r)+2^(T+1)τ_r for T≥1, r≥2 (χ chromatic number; τ_r fewest vertices deleted to make G r-colourable). Triangle, T=20: 2,097,154 states with two symbols, 3 with three. [ST-R007-001]
  - 11, restricted menus: D_T=Σ_c max(p_c,m_c) (retained against incoming demand per symbol c).
  - 11, noise: for τ_r>0, error δ<1/2: log₂D ≥ (1−h₂(δ))[T+1+⌊log₂⌈τ_r/2⌉⌋] (for r=2, τ_2 replaces ⌈τ_r/2⌉).
  - 11, quantum: sharp later tests give an exact multiplicity recurrence; bounded memory iff every stabilized command is an automorphism. [ST-R007-002]
  - Memory core: predictor = rows of the future-answer table; (a, a∧b) needs 3 records, 4 if b is asked later (39 Lean theorems). [ST-R007-003]
  - B03a: full permutation CNOTs, k=Θ_ε(√log n), d≥n^(1−ε), given two published theorems. [ST-R007-005]
  - S1: simulating rank ⌈r_N(n,e)/kⁿ⌉; at d=k=2 rank rate 0, capacity 1, against Conjecture 33. [ST-R007-006]
  - First return composes with every partner iff window A is closed and P_AA²=P_AA; quantum: reducing window, scalar restriction. [ST-R007-007]
  - Also: 01 Wyner common information of noisy parity for all n≥2; S10 minimum purity 23/128; D11 exact predictive record at every length; Majorana price 2^((N−o)/2−δ).
- **Status:** written proof. Mixed: Lean for the deterministic quotient and graph optimization; other headline laws written, unrefereed. [ST-R007-008]
- **Takes as supplied:** 11: declared tests and commands, all input states, sharp pulled-back tests, one final readout, no disposal or clock. B03a: Panteleev–Kalachev and Hsieh–Li–Lin theorems as Lean arguments. [ST-R007-005]
- **Does not show:** No external referee; no exhaustive priority. Unrestricted B03a tradeoff open. No action follows from a comparison; no bulk geometry or physical ontology is selected. [ST-R007-004] [ST-R007-008]
- **Builds on:** Grand150/Return.md and Foundations.md; Five-01a289a3/Derivations/Growth.md; obl-a1-a2-derivation; obl-settlement-20261220; b03a-frontier-20261220; frontier-closure-20261220; frontier-second-pass-20261220; authored F22.
- **Links:** 9, 7, 10, 11, 14, 15, 5
- **Open step:** yes. A static answer table does not determine who must act, what they may learn, how ties break or whether an obligation exists; an optional-trace countermodel shows this. [ST-R007-004]
- **Weight:** central. Exact laws deriving memory cost from graphs and algebras, with counterexamples that close routes (scores are the report's editorial judgment).

Further points from the same unit, for the account:

- Negative results. Carlen–Lieb full-algebra threshold lacks a degree-one witness. Nine-mode entropy certificate: 240 of 283 dual lists fail after both corrections (this does not disprove the inequality). Deleting pivots at three path layers adds kernel dimensions (length 1,337: 3 to 24). S4, S14, M10 are collisions with earlier public work.
- Comparison step, as the report states it: from a symmetric zero-diagonal binary matrix M and recursive XOR extension, the quotient by ker M has a nondegenerate alternating form. Comparisons alone do not derive the extension rule. Preserving all pair comparisons leaves identity or transvection, and does not choose.
- Condensation: an algebra on a normal subgroup can exist while no strong monoidal quotient functor does (four-element example, ω=(−1)^(g₁h₂k₂)).
- framework.md is the template of Report.md, with @@ placeholders where the tables and cards go.

#### Reader of list R007: the line of argument

Inside this unit the spine is program 11. Foundations.md: what must be kept is the row of future answers. Memory.md: if the machine must also be reversible, merged histories cost room, and choosing the release becomes a graph problem (deletion number). Restricted menus refine it. Quantum.md and QuantumReview.md: sharp tests turn counting of rows into counting of matrix-block multiplicities, and the classical law is the commutative case. Lifts.md and Return.md set limits on phase tests, forgetting and composing returns. The outside results (B03a, S1, S10, S2) are separate and do not depend on the spine. All stop short of who acts or whether anything happens.

#### Reader of list R007: not read

All 18 listed files were read in full. Not opened, because not listed: the Lean, program, CSV, log, XML and HTML files in the folder, and the sibling studies that the report links to. No proof was rebuilt and no program was run.

<!-- reading list R008 -->
## Cards R008

### research-repo/Pass62   (2026-12-20; a date written in the text: capture ends 18:48:16 UTC, 20 December 2026)
- **Asks:** What must a stored record keep so that a later receiver, with a different preparation and question, can still use it, and what does that cost in bits?
- **Shows:** A record keeps a question exactly when equal records never go with different answers [ST-R008-002]. The minimum extra labels equal the largest number of different answers at one record [ST-R008-003]. Over 62 finite studies the price is 4 bits (study known), 8 bits (study must be identified, 139 labels) or 66 bits (any study asked later, 3·2^64 labels) [ST-R008-004]. A ring of 62 collision pairs is fixed by its links up to one global flip [ST-R008-005]. Ownership after pooling needs three codes, two bits [ST-R008-008].
- **Status:** written proof, with finite checks by a program, reported. Proofs are written; programs replay the finite cases. [ST-R008-003] [ST-R008-007]
- **Takes as supplied:** The 62 finite case models, the first refuted judgment per study, independent preparations, the link graph and the ownership cases. [ST-R008-004] [ST-R008-006]
- **Does not show:** That the archive compresses to 66 bits; that any sensor can obtain the extra bits; that old proofs were rebuilt. [ST-R008-006] [ST-R008-007]
- **Builds on:** The 62 earlier session studies, PLAN, RECOVERY (tables 712 and 728, prefix 33234433221234, request 5), the earlier Observatory and Grand Plan.
- **Links:** 9, 7, 10, 11
- **Open step:** yes. It leaves open who chose the request sequence, who built the cases, and which actions are enabled after admission; the Contact program gives only the five-state handoff. [ST-R008-004]
- **Weight:** central. It derives exact prices from one fibre-counting test, with matching lower and upper bounds, and shows the price changes with timing.

Main results by logic and mathematics (code, exact numbers):
- Per-study price k_i = largest answer count in one fibre. 60 studies k=2; wave study (S24) k=3, next readings 1, 9 and 5/9 at present value 6/9; translation study (S26) k=16, values 7+16j, 0<=j<16. [ST-R008-003]
- Three contracts: max k = 16 (4 bits); sum k = 139 (8 bits); product 3·2^64 (66 bits). RequestOrder.obl checks 139, 16 and 62. [ST-R008-004]
- Ring.obl: 185 cases; host check over 3,844 pairs (62 erased links times 62 sites). [ST-R008-005]
- Contact.obl: tables 712 and 728 agree through length 14; request 5 succeeds in one of two; minimum five states at handoff. Forks.obl: 13 forks, one prefix with four continuations, two bits.
- Replay account: 318 files, 2,868 satisfied judgments, 1,156 expected refutations. [ST-R008-007]
- Field62 (S30): on the 4-vertex complete graph, loop y=(1,0,1,0) reads source A+C route-independently; with BD deleted routings collide. Detector probability p_+=1/2(1+(-1)^(s+b)Re<e0|e1>).
- Science62: ownership over r coordinates gives 3^r profiles, ceil(r log2 3) bits. [ST-R008-008]
- Words62: fork of nine states; 36 preparations, 9 classes, 18 with the audit bit.

### research-repo/BlindSpots62   (2026-12-20; folder date of the repository; it names Pass62 as the work it adds to)
- **Asks:** Which recovery demands did Pass62 miss by taking only the first failed test per study, and what does the price become when all failed demands count?
- **Shows:** Using all 175 failed demands: 66 bits (first demand, as before), 67 bits (worst demand chosen before encoding, 3·2^65), 84 bits (any demand after encoding, 3^18·2^53 by the first count, corrected to 3^18·2^55), 25 bits (all menu readings available, 3·2^23) [ST-R008-009] [ST-R008-011]. A late label is a proper colouring of a collision graph; colour counts are 35 two, 18 three, 8 four, one sixteen [ST-R008-010] [ST-R008-012].
- **Status:** finite check by a program, reported. A builder computes graphs, cliques and labels; the language checks the judgments. [ST-R008-014]
- **Takes as supplied:** The collision edges, the independence of cases across studies and an "acquired" index standing for information a protocol would have to obtain. [ST-R008-013]
- **Does not show:** That every historical claim holds or that a runtime exists. A different menu or correlated cases can change the numbers. [ST-R008-014]
- **Builds on:** Pass62, PLAN and RECOVERY, the Settlement and Blueprint reports.
- **Links:** 9, 10, 11, 12
- **Open step:** yes. It says who selects the action matters: reversing the selector can change the enacted cycle on the same graph, and selection and enactment stay open. [ST-R008-016]
- **Weight:** supporting. It sharpens the Pass62 prices with exact clique and colouring bounds; the 4-colour jump in study 62 is a clean case.

Main results (code, exact numbers):
- 2^83 < 13,958,294,159,168,762,755,940,352 <= 2^84; rounding each label separately would use 91 bits. [ST-R008-011]
- Study 62 raises its worst count from two to four (colours 2,2,4; shared 4). Study 26 stays at sixteen. [ST-R008-012]
- Four-case MODES example: F, P free, route F xor P; one shared label needs all four rows, yet the union of reader inputs already holds it. [ST-R008-009]
- RECOVERY recount: all 32,768 six-slot tables give 26,280 classes at length 14 and 26,282 at lengths 15 and 16. [ST-R008-015]
- Guarded crossing: at seven slots the exact record needs 21 bits. [ST-R008-016]
- Receiver study: 57 of 96 adaptive successes against 54 fixed; nine issued trees scored 24 of 56 against a passive 28.

### research-repo/obelisk-audit522   (2026-12-20; folder date of the repository; the P35 note inside is dated 2026-11-16 in its text)
- **Asks:** Of 522 unreconciled items (415 worktree rows, 107 archive entries), which carry a result, which are corrections, and what does each check really establish?
- **Shows:** A register of per-item judgments (Proved core, Conditional, Compare, Countermodel, Correction, Superseded, Model, Experiment, Provenance) [ST-R008-021]. It rechecks the 84-bit late-reader price [ST-R008-017] [ST-R008-018], proves a closure rule in Lean [ST-R008-019], notes a Fibonacci hidden-reset cost [ST-R008-020], and keeps a group-testing note on finding a hidden pattern in k·ceil(log2 N) questions [ST-R008-023].
- **Status:** survey, no result of its own. Judgments and routing; the Lean closure file is the only new proof. [ST-R008-024]
- **Takes as supplied:** The earlier register, stored graph edges, the source of the geometric dimension result, the recurrence in the reset experiment. [ST-R008-017]
- **Does not show:** Exhaustive prior-art clearance; theorem-level validation of old compile evidence. [ST-R008-024]
- **Builds on:** BlindSpots62 (J17 exponent), obelisk-coverage-20261220, the earlier 33,993-row register, P35 and the earlier held-pair notes.
- **Links:** 14, 9, 8
- **Open step:** no.
- **Weight:** supporting. It does not derive much itself, but it sorts claims by what each check proves and fixes one exponent (53 to 55).

Results that matter by logic and mathematics (code, exact numbers):
- J17 correction: 35 binary, 18 ternary, eight four-colour and one sixteen-colour graph give 2^35·3^18·4^8·16 = 3^18·2^55, hence 84 bits; the printed exponent 53 gave 82. [ST-R008-017] [ST-R008-018]
- MS142 / entry 393: equal future costs equal exactly when the same single additions are free; verified without axioms in Audit.lean (Lean 4.36.0). Census of classes at horizons 0 to 5: 3, 475, 11,285, 22,417, 23,698, 23,713. [ST-R008-019]
- Entry 398: closed cost for h>=3 is 30F(h-1)+16F(h-2); sums 30, 46, 76; checked to horizon 41. [ST-R008-020]
- MS023 Proved core: equal records force equal decoder outputs. [ST-R008-021]
- P35: set aside in part (two-moment pair); kept as one-moment quantity. Halving finds k hidden heights; N=1000, k=5: 50 questions against 8,250,291,250,200 candidates. [ST-R008-022] [ST-R008-023]

### research-repo/obelisk-coverage-20261220   (2026-12-20; folder date of the repository)
- **Asks:** When does entropy of a finite output equal the influence-weighted sum of input entropies, and how few AND gates give an injective record on two bounded sets of points?
- **Shows:** For a full-support product law and deterministic output, three conditions are equivalent: entropy equals the sum, inputs are independent given each output, each fibre is a subcube; for Boolean output only constants, coordinates and negations [ST-R008-025]. All 65,536 four-bit tables checked: ten attain equality [ST-R008-026]. Five lower and five upper points give 63 inputs and need ten affine bits; two AND gates give a seven-bit injective output, and one AND is not enough [ST-R008-027] [ST-R008-028].
- **Status:** written proof, with finite check by a program, reported. Equality and the lower bound are written; the program enumerates tables and 63 inputs. [ST-R008-026] [ST-R008-028]
- **Takes as supplied:** Full-support independent bits; the seven-output encoder form Lx xor c xor v g(x); XOR and constants free. [ST-R008-028]
- **Does not show:** No literature priority; no proof project recompiled or experiment replayed; six bits at four ANDs is left to another proof. [ST-R008-029] [ST-R008-026]
- **Builds on:** The foundations report section "Counting a bit twice", the coverage tables and the earlier Lean registers.
- **Links:** 8, 10
- **Open step:** no.
- **Weight:** supporting. Two short, exact results (equality criterion; seven-bit gate bound) with a clean counting argument; the rest is coverage bookkeeping.

### research-repo/obelisk-foundations-recheck-20261220   (2026-12-20; folder date of the repository)
- **Asks:** What exact numbers connect covers, XOR differences, order ideals, entropy and the P against NP test, and what survives recheck?
- **Shows:** A minimum cover of width d has exactly 2^d-1 reports [ST-R008-032]. All XOR differences of two ideals occur iff no three points form a strict chain [ST-R008-033]. Seven states give ideals 7, differences 16, affine width 4, fixed width 3, entropy 2.5 bits [ST-R008-030]. Entropy of an ideal lies in 2-2^(1-2^(d-1)) <= H <= d, below two bits only for a chain [ST-R008-031]. H(Y)=sum h2(p_i)I_i minus conditional dual total correlation [ST-R008-034]. P differs from NP iff a sequence of pairs defeats every fixed polynomial test; the layer form uses a live bit per prefix [ST-R008-035].
- **Status:** written proof, with finite check by a program, reported. Entropy and SAT runtime are written; Lean recompiled 21 declarations; all 5,231 orders to six points enumerated. [ST-R008-037] [ST-R008-036]
- **Takes as supplied:** Independent fair activations; XOR-closed tests; the uniform SAT record with polynomially many labels per layer. [ST-R008-031]
- **Does not show:** P differs from NP, or equals it; the Lean layer proofs do not assume or establish it. External priority of two extensions is not established. [ST-R008-036]
- **Builds on:** The research register pp. 158 and 195, critical cover, saturation, StandardComplexity, PanelEntropy, PanelCost; Johnsen et al. (2015), Szczesny (2010), Mahaney (1982).
- **Links:** 8, 10
- **Open step:** no.
- **Weight:** central. Several exact, closed results (cover count, ideal entropy range, the correction term) and a clean equivalence for P against NP stated as a limit.

Main results (code, exact numbers):
- Seven states: code (L xor B, R xor C, B or C); every nonzero difference occurs. [ST-R008-030]
- Ideal entropy H(J)=sum 2^(-a_x); at full affine width m the minimum is min over b of b+(m-b)2^(-b). Chain of m points: H >= 2-2^(1-m); chain optimal width ceil(log2(m+1)). [ST-R008-031]
- Eight positions: 28 exchanges 3 bits (30 optima), 35 balanced splits 4 bits (56), all 63 differences 6 bits (1 optimum). [ST-R008-032]
- One bit, sixteen records: M_h=2^(dim L_h); depths 0, 1, 2 need 2, 4, 16 records.
- Entropy example: first bit with all-zero merged to first-bit-set string; residual 2^(1-n) bits on average, one full bit worst pair.
- SAT layer theorem: P=NP iff some record with polynomially many labels per formula and depth never merges a live prefix with a dead one. [ST-R008-035]

#### Reader of list R008: the line of argument

The five units build one idea: a record is good for a question exactly when equal records never go with different answers. Foundations-recheck fixes the exact counts for this test (covers 2^d-1, ideal entropy bounds, the correction term, the P against NP form). Coverage adds the equality criterion and the two-gate bound. Pass62 then applies the test to 62 session studies and prices the extra bits by timing: 4, 8 or 66. BlindSpots62 adds the failed demands and a colouring argument, giving 66, 67, 84 and 25 bits. Audit522 rechecks the 84-bit figure (exponent 55, not 53) and sorts each claim by what its check shows. All of it is finite: the studies are assembled models, and the claims about physical sensors, actors and selection remain supplied.

#### Reader of list R008: not read

Every file in the five reading lists was read in full. Not opened, by the brief: program files (.py, .lean, .obl, .json, .log, .csv, .png) in all five folders, including Pass62 models, audit.json, BlindSpots62 joint.py, joint.json and models/*.obl, audit522 Audit.lean and the CSV registers, and the coverage and foundations logs. The files studies/1.md to 62.md in Pass62 were read in full; the 62 study cards come from other batches.

<!-- reading list R009 -->
### research-repo/obelisk-results-20261220   (2026-12-20; archive date in the folder name; part 1 of 7: Acquisition.md, Blueprint.md)
- **Asks:** What do the blueprint's 273 statements say, and what does a fresh, paid measurement readout cost against the most informative single direction?
- **Shows:** V3-091: worst overhead is 1+η² exactly for 0≤η≤2√2 [001]. BP-emergence-70: below one bit, majority response is harmonic conjugation [002]. BP-emergence-50: sufficiency iff UV+VU=2κ [003]. BP-emergence-54: chart forced up to positive scale [004]. BP-dynamics-24: three states iff 3r²≤1 [005]. BP-games-47: magic-square defect is a cohomology pairing, −1 [006]. BP-information-36: one bit on both sectors forces UV+VU=0. BP-games-40/42: noisy-parity common information, every n. [ST-R009-001 to 006]
- **Status:** survey, no result of its own. Blueprint restates theorems with Lean names; Acquisition rechecks one certificate. [ST-R009-007]
- **Takes as supplied:** the blueprint's definitions, proofs and cited literature; for Acquisition, the stationary calibrated Gaussian model at g=0 and the archived reduction. [ST-R009-007]
- **Does not show:** Acquisition leaves the four-dimensional proof to the archive. Blueprint says Unruh's 2π needs an unbuilt vacuum condition. Nothing was rebuilt here. [ST-R009-008]
- **Builds on:** obelisk-v7 blueprint chapters content, information, dynamics, games, emergence, sandwich; V3-059, 060, 066, 074, 081, 082, 087, 091, 003; Audit-059, 060, 082; gap_check.py.
- **Links:** 8, 9, 4, 3, 5, 6, 7, 11, 14, 15
- **Open step:** yes. Below one bit of collision entropy, with the response law assumed symmetric and leaving the probe not a majority, the majority response is the harmonic conjugate (BP-emergence-70, BP-games-29).
- **Weight:** central. Exact thresholds, forcing theorems and counterexamples across most of the chain.

Further results in this unit that matter (exact numbers as written):
- Acquisition, departure above η²=8: with δ=η²−8, contrast excess δ²/384+o(δ²), full-pair excess δ²/784+o(δ²) (V3-082).
- Acquisition, η=3: 10.001174053854020 < F₃(3) < 10.001174053854021, and F₄(3)=F₃(3) (V3-060, V3-059). Rechecked covers: 31, 28, 31, 871 leaves.
- Acquisition, large η: sup Rq/η² tends to (3+2√2)/4; full pair R<η²+2 and sup R−η² tends to 2 (V3-081, V3-066).
- BP-emergence-1: the fourth distinction is forced, c=−1. BP-emergence-68: von Staudt over Q.
- BP-dynamics-44: a continuous spiral costs max{3, ⌈π/arctan(γ/|ω|)⌉} states, given the stochastic sector inequality.
- BP-games-44: attaining 2√2 forces anticommuting settings (rigidity).
- BP-information-25: the entropy of a cut is half the crossing words.
- Negative results: BP-dynamics-19 (a fusion rule does not force memory), BP-emergence-42 (neither handedness fixes orientation), BP-emergence-66 (the relational coordinate is allowed, not forced).

#### Reader of list R009: the line of argument
The blueprint runs one path. Harmonic ports fix four distinctions and two anticommuting swaps (emergence 1-4). Their forms give one remainder whose signatures are the invariants, then cones over R and C (emergence 9-49). Response sufficiency and one bit of collision entropy force anticommutation and harmonic response (emergence 50, 67-70; information 19, 36, 37). Memory theorems price what a classical model must keep (dynamics 23-25, 35-46). Games test the same words: Tsirelson rigidity, parity, the magic square as gapped boundaries (games 32-47). The sandwich chapter reads the sign as fusion and cohomology data, partly conditional on cited theorems. Acquisition prices a readout separately.

One wording to check at source: BP-dynamics-46 says "infinite Hankel rank at most 5", which reads as garbled.

#### Reader of list R009: not read
- The other files of the unit (Candidates.md, Coverage.md, Evidence.md, Guide.md, Heritage.md, Origins.md, Priority.md, README.md, Results.md, Return.md, Third.md and the data and program files): not on this part's list.
- The linked blueprint sources and V3 files under /Users/will/: links out of this list, not opened.
- gap_check.py and gap-check.txt: program and output, not opened or run.

<!-- reading list R010 -->
### research-repo/obelisk-results-20261220   (2026-12-20; date written in Coverage.md and Evidence.md)
Part 2 of 7 of this unit: Guide, Evidence, Heritage, Coverage, Candidates, focus and the short check outputs.

- **Asks:** Which recovered research claims are developed enough to put forward, and what does each leave open? Heritage asks whether preparations alike now stay alike after every allowed action. [ST-R010-001]
- **Shows:** A register of 10,225 records and 151 selections, grouped into 16 paper questions. Leading results, as reported:
  - D50: charge commutes with its translates at lags 1..n−1, anticommutes at n: algebra contains unital M_(2^n). [ST-R010-007]
  - D18: six readings I,T,U,TU,UT,TUT fix four reals up to sign; 3D ≤ S ≤ 6D, sharp. [ST-R010-004]
  - D63–64: two bits, noisy XOR adds nothing; three bits, ties through five reads, gain p(1−2p)(1−p)^4 at six (0.049152 at p=1/5). [ST-R010-006]
  - D01/Q56: Q_N = N/(ln N − 2 ln ln N + c + o(1)), c = ln 2 even N, ln 4 odd N. [ST-R010-005]
  - X01: 233 of 283 saved multiplier lists fail; nine-mode entropy open (claim survives through eight). [ST-R010-003]
  - D09: exact reversible prediction is feasible precisely when the forced identification of records lies inside future equivalence.
  - D08: binary symplectic d ≥ 4, connected turn graph equals: every mixed rule with a copy defeats every nonconstant reversible detector; pure XOR needs 2^d−1 states.
  - C65: three-state model for two damped reflections exactly when a^−2 + b^−2 ≥ 4 (0<a,b≤1, contrast ≤ 1/2). C93: k(9)=11 classical states.
  - M08/C68: exact Wyner common information of noisy n-parity; sharp parity costs n−1 bits.
  - D74: neither comparison nor the recovery test says which allowed change occurs. [ST-R010-008]
  - Other corrections: X02 14 ANDs for HC4 (lower bound 9); X03 horizon 18, not 20; Q08 refutes a unit degree threshold (limit 0.9275874355…); C95's connected-sum value is unsupported, only the single-factor value.
- **Status:** survey, no result of its own. Finite checks of D18, D20, X02 reported; priority and peer review outstanding. [ST-R010-002]
- **Takes as supplied:** Source files' own labels and proofs; automatically recovered session excerpts; no Lean builds run. Selection criteria: named quantity, witness or separation, stated assumptions. [ST-R010-002]
- **Does not show:** Novelty, truth of any statement (link checks check paths only), or measure of discoveries. Independent checks cover finite quantities only, not analytic implications. [ST-R010-002]
- **Builds on:** v7 THEORY.md and blueprint; grand-synthesis-1218-d; Reduction-01a28995; Grand-Recovery and Grand-Return 01a28995; tonight-theorems; minimum-recovery; parity-transition; fourth-moment-all-n; the v3 acquisition notes; the early conjecture files C-068 to C-095.
- **Links:** 7, 9, 8, 14, 5, 10, 6, 11, 15
- **Open step:** yes. D74 says neither the comparison table nor the recovery test specifies which allowed change occurs; a law of possible actions and a selection mechanism are still required. [ST-R010-008]
- **Weight:** supporting. An index with scoped statements and corrections; its strength is in the underlying studies, not rebuilt here.

#### Reader of list R010: the line of argument

The register joins many lines through one test: does equal present record force equal continuations (D73, D09, Heritage's opening question)? Where it does not, the cost is counted: states (C65, C93), memory (D11, D50), information (C68). Sharp finite statements (D18, D63–64, D50) derive much from little. Corrections X01–X08 narrow earlier claims, so the later entry should be used over the earlier. D74 and H09 mark the common gap: comparison and recovery do not supply which change occurs, or force the physical exchanges; those need extra premises.

#### Reader of list R010: not read

Within this part, every listed file was read in full. Other files in the folder (Blueprint.md, Origins.md, Third.md, Results.md, Priority.md, Acquisition.md, Return.md, README.md, the CSV, HTML and program files) are not on this list and were not opened; only their names and sizes were seen.

<!-- reading list R011 -->
### research-repo/obelisk-results-20261220   (2026-12-20 repository, part 3 of 7; unit name and reading list. Run folders cited in this part go up to 20261113, from the text)

This is part 3 of 7: `Origins.md` lines 1 to 629, the entries C-001 to C-078.

- **Asks:** What did the original research state: its open conjectures (C-001 to C-039), and its Lean-proved results on the cone's loop, stores, waves and readings (C-040 to C-078)?
- **Shows:** Results that matter most by logic and mathematics:
  - C-069: n cells, n(n+1)/2 places; arms told apart keep 2n-1, lose (n-1)(n-2)/2 (unit squares); arms added keep n, lose n(n-1)/2. [ST-R011-001]
  - C-074: two positive readings fix exactly one product pattern; a positive pattern has them exactly when readings are positive, totals equal, and Q is positive at every cut. [ST-R011-002]
  - C-075: arrivals by cell and step recover all n(n+1)/2 places when the two shares do not add to zero.
  - C-053: totals obey a law of their own exactly when aR+aL=1 (two or more places). [ST-R011-003]
  - C-067: flat slice, lossless medium: threshold at most 2, equal to 2 exactly when arrivals are level. [ST-R011-004]
  - C-070: threshold 2/(n+1) heard in full, 2 per unit of surface, 1 shared out (flat slice, even split). [ST-R011-005]
  - C-050: settled amounts cannot show balance (rates 3/2 one way, 1 the other; loop products 27/8 and 1). [ST-R011-006]
  - C-052, C-063, C-065: hardening cone has a quietest and loudest rest; under slope bounds one run per start; C-049's three rests (0,0), (2/5,1/2), (2/3,3/2), every run converges.
  - C-041: the two cast arms are equal exactly at 45 degrees.
  - C-073: product reply holds silence at every gain.
  - C-077: pooled share falls 51/100 to 59/200 while each kind's rises.
- **Status:** kernel-checked by the study's own account. C-040 to C-078 are Lean, "no gaps", three standard axioms, outside the core build; C-001 to C-039 are marked open. [ST-R011-008]
- **Takes as supplied:** The 45-degree cone and cast, the media, stores, answer laws and ways of counting; each is an encoding or example, and the theory has not chosen among them. [ST-R011-007]
- **Does not show:** Where mixed starts go on the cone (C-066); which reply count holds (C-070); anything about a real record (C-076); that expression travels as a wave (C-043). [ST-R011-007]
- **Builds on:** CURRENT-POSITION (its "Adopted results" list), Heritage.md, PRIOR-ART.md and RESULTS.md files under `records/runs/`, Lean modules under `theory/proofs/lean/Obelisk/`, recovered extensions E1 to E8.
- **Links:** 5, 9, 7, 11, 8, 15
- **Open step:** yes. It says that under the relaxation law with slope bounds each start has exactly one future (C-063), that without them one start can have two (C-060 item 3), that headings carry what totals do not (C-048, C-053), and that the geometry does not say which patch lights (C-078).
- **Weight:** central. Exact if-and-only-if results on what readings keep, when totals suffice, and where thresholds come from, with counterexamples.

Further notes on this part:

- Corrections the text records: C-036 part 1 (corrected 2026-10-20); C-044 item 8 and C-052 on patches versus points (corrected 2026-11-12); several scratch statements in C-041, C-042, C-043 and C-048 turned out false and were fixed.
- The text itself marks some items as close to true by construction: C-046 item 4, C-045 item 4, C-040's closed-system result.
- C-060 item 3 is a counterexample: with answer min(1, square root of the return), two solutions leave silence.
- C-071 item 8: on the cone's triangle the two readings have no law of their own, though on a rectangle they do; C-072 traces this to the surface row.
- C-059: measured by ring area, there is no threshold in the limit of fine bands while anything is cast across. C-061: with stores, this depends on what a store counts.

#### Reader of list R011: the line of argument

C-041's cast (two equal arms at 45 degrees) gives the places and the round trip. C-044 gives the switch. C-045 and C-049 give stores and memory. C-052, C-056, C-060, C-063, C-065 and C-066 build the dynamics of the whole. C-057, C-059, C-062, C-064, C-067, C-068 and C-070 find where the threshold sits, and show it depends on how arrivals and replies are counted. C-069, C-071, C-072, C-074 and C-075 are the record-and-question test on the lattice: what two readings keep, lose, determine, and recover with time. C-048, C-050 and C-053 say when what is held at places is too little to fix what happens next. Together: geometry fixes much, but the medium, the count and the reply law remain supplied.

#### Reader of list R011: not read

- Lines 630 to the end of `Origins.md`, and the other files of the folder: outside this part (they belong to other parts). The closing "Assumptions" and "Proof status" lines of C-078 fall after line 629.
- The linked source files, Lean modules and run records: not on the list. No proof was rebuilt or checked.

<!-- reading list R012 -->
### research-repo/obelisk-results-20261220   (2026-11-14; latest record date written in this slice. Part 4 of 7: Origins.md lines 630-1487. The folder name dates the collection 2026-12-20)
- **Asks:** For records C-079 to C-095, the retained and open statements, the early model, proofs and conjectures, and October hypotheses and dossiers: what is stated, assumed and shown?
- **Shows:**
  - C-079: among weights on link-split replies, only shared-out (w = 1/feed at each fed band) conserves what is heard [001]; at gain at most 1 only silence rests.
  - C-080: on n bands a lit rest exists for every γ ≥ 1+2√(2λ/κ); only silence for γ < 1+2√(2λ/(κn)); the ends meet at n = 1 [002]. Round the axis, shared information can rise: run from (1,2,1) on two bands.
  - C-081: separate stochastic maps never raise shared information; the all-at-once step raises it from a product [003] (instance (1,2/2,4) to (6/5,21/10 / 21/10,18/5), determinant −9/100). C-084: in one flat slice, continuous time, it never rises.
  - C-085: self-duality, equal arms, swap isometry and equal link rates each hold exactly when k² = c, so at 45° in one unit [004].
  - C-086/087: flat landing blind set = circulations, dimension n(n−1)/2; overlap with the two-point landing = unit squares, dimension (n−1)(n−2)/2 [005]. C-088: one round trip forgets the blind part.
  - C-090: at equal paces, arrivals and stores (2n numbers) close; at unequal paces they do not.
  - C-092: one rest if reflection R is non-decreasing; two rests at one drive need dR/dE < −(1−R)/E or equality on an interval [006].
  - C-082: cone = exactly the points of real trace-one 3×3 tables; departure is minus twice the least eigenvalue of the 2×2 block [008].
  - C-093: winding m ≠ 0 empties the axis.
  - Early-P3: a mean fixes E[f] for every law only when f is affine in the score (constant if the score is constant). Early-P4: direct images can lose conjunction and complement.
- **Status:** written proof, several parts Lean by the records' account (not rebuilt); C-089, C-091, C-094, C-095 marked open; C-094 "none proved"; HY1-HY5 hypotheses; Oct1 dossiers "Proposed · critique attached". [002] [006]
- **Takes as supplied:** The lattice, landing, store law, answer law and shared-out reply are encodings; several choices are recorded as Will's (arrivals add, even split, count round the axis). [007]
- **Does not show:** No law, spread profile or reading of A is chosen; instrument results only; no novelty claimed for much of the known mathematics. Least-gain position for n ≥ 2 and convergence unproved. [007]
- **Builds on:** C-044, C-049, C-052, C-057 to C-072, C-074; TC-043, W-095 to W-106; trackers #225, #226, #234; recovered-ideate-research PROOF/CONJECTURE/MODEL; recovered-research-export-20261011.
- **Links:** 5, 7, 9, 8, 11, 15, 4
- **Open step:** yes. It records that the balance at the boundary (reflected, absorbed, stored) "is to be derived from governing equations" and remains open (P323); no record says who acts or which interaction occurs.
- **Weight:** central. Exact conservation, blind-set, closure, one-rest and 45° equivalence results with stated limits; the early model and hypotheses are mostly definitions or conjectures.

Notes on corrections inside this slice (dated 2026-11-14 in the text): C-091 item 3's "sup R = e^(−2πLk_out) < 1" is false without the side restriction k_in > k_out; on the other side the supremum is 1. C-088 item 4's lattice is a stated hybrid. C-090 item 1's eigenvalue count needs K of rank n. C-092 item 3's sweeps are checked only. C-081/C-084's phrase "hidden link between distance and depth" is called false as a description.

The slice ends inside the October dossiers: Oct1-C01 (verdict repairable, 5.5/10; one claim false), Oct1-C02 (4.5/10; the finite span of places never equals the cone), and only the header of Oct1-C06.

#### Reader of list R012: the line of argument
C-079 fixes which reply conserves. C-080 puts that reply on the lattice and gets silence, a threshold bracket, non-level rests, and a failure of the arrow (hidden information never rising) round the axis. C-081 and C-084 say when the arrow holds: separate steps, or continuous time in one flat slice. C-085 ties the 45° facts to one condition and states exactly when the fold keeps products. C-086 to C-088 say what a landing cannot see and that a round trip forgets it; C-090 turns that into a two-numbers-per-band state at equal paces. C-089 studies thresholds; C-091, C-092 and C-094 ask when a boundary can hold two states (falling reflection, or an answering outside). C-082 and C-095 read the cone as the states of a three-outcome question.

#### Reader of list R012: not read
Origins.md outside lines 630-1487 (other parts of the unit, not in this list). The linked source records and Lean files (not in this list). Long entries in the slice are cut with "…" in Origins.md itself; the cut text was not available there.

<!-- reading list R013 -->
### research-repo/obelisk-results-20261220   (2026-12-20; date written in the report; part 5 of 7)
- **Asks:** Which recorded results stand, under what conditions, with what checks and what priority? This part: the Oct and Nov 14 statements, the 151-entry reading edition, the 28-operator return.
- **Shows:** RX14-20, 28 signed operators: equation rank 21, 7 signs suffice; no 8 parents regenerate all 28 (3,108,105 sets), 2,822,904 nine-sets do; 11 factors minimal (RX17); distances 4, 15, 45 (RX18); at 12 losses, failures number 63, 168, 3, of 30,421,755 (RX19-20). RX10: unanimous outputs at most 2(d−1), d = 2^m. I4/I9: least memory 2n−1 (links), 2D+3 (paired moves, none straight across, D = floor((n−2)/2)). D08: connected turn graph equals copy rules defeating every reversible detector. RX27: nonnegative order detection first at degree four. [ST-R013-001, 002, 003, 004, 005]
- **Status:** written proof. Per entry: written, formal source, computer-assisted or "independently checked"; I4(a), I9(a) Lean; nothing rebuilt here. [ST-R013-005]
- **Takes as supplied:** each entry its own model; RX10 the quadratic geometry and reusable signs; RX14-20 the six-bit labels, quadric, reference operators and signed lifts. [ST-R013-006]
- **Does not show:** literature priority or publication acceptance; RX10 does not derive split type from bare comparison; X01: nine-mode entropy certificate fails (233 of 283 multiplier lists). [ST-R013-007, 006]
- **Builds on:** Grand-Return, Foundation, Reduction, Grand-Recovery, Grand-Synthesis-01a28995 studies; runs 20261114-surface-state, interface-closure, finite-accuracy; October deep-pass 1 and 2; obelisk-v7 THEORY.md and manuscripts.
- **Links:** 7, 9, 10, 4, 11, 8, 14, 15
- **Open step:** yes. D74 says neither the comparison table nor the recovery test specifies which allowed change occurs; H09 leaves forcing of the actual exchange and noncommuting controls as a hypothesis. [ST-R013-008]
- **Weight:** central. Exact sharp thresholds with matching obstructions (7, 9, 11, 12, 2n−1, 2D+3) in stated finite models.

Other results in this slice, by code:
- M01: signed Pauli dimension gaps 4 against 8, and 64^k against 128^k (power family has formal support). M02/C76: a degree-four class on Q₈ × C₂ vanishing on all 18 proper subgroups. M08: exact Wyner common information of noisy n-bit parity; cost per sign tends to |λ| bits.
- D50: anticommutation first at lag n forces dimension divisible by 2ⁿ (written proof). D18: 3D ≤ S ≤ 6D, sharp, six readings fix a real vector up to sign (formal source). D11: execution alone distinguishes 2^((n−2)(n−3)/2) preparations.
- RX26: an order-sensitive detector with vanishing third differences exists exactly when the group maps onto the integer shear group (formal source).
- S7: a closed summary forces answers affine in a place's own amount on rich components. S9: a quantity V that never falls, whatever the paces. F3: a forecast table grows at most like the fifth power of log n, and no scheme has bounded cost.
- October pass 2, D09: N(m) = (2·4^m + 1)/3 jointly opposed contents (paper; Lean m ≤ 3; its critique says REPAIRABLE, 4/10). The other October entries read here carry critiques scoring 3 to 5 of 10, mostly "known mathematics under new names".
- Corrections: X02 fourteen ANDs for HC₄ (lower bound nine); X03 recovery horizon 18; X05 pair correlations can be classical.

#### Reader of list R013: the line of argument
The report is a register, not one argument. Its spine here: a record must be constant on whatever later questions separate (D73, D09), which gives least-memory counts (I1, I4, I9) and irreversibility obstructions (D08, D11). The 28-operator family then shows that knowing a sign, producing an operator and reading a state are different tests with different sharp thresholds (RX14-20), with RX10-13 on when full return is possible. Reversibility and comparison still do not choose what happens next (D74, H09). Priority and Coverage limits apply to every novelty label.

#### Reader of list R013: not read
Within this part all listed files and line ranges were read: Origins.md 1488-1880, parent-checks.txt, population.txt, Priority.md, README.md, recovered.txt, Results.md, Return.md, selected.txt. The rest of Origins.md and the other files of the unit belong to other parts. Linked sources and programs were not opened or run.

<!-- reading list R014 -->
### research-repo/obelisk-results-20261220   (2026-12-20; archive date in the folder name; dates written inside run to 2026-11-25)

This is part 6 of 7 of the unit: `Third.md`, lines 1 to 877. It is an index of 109 excerpts, V3-001 to V3-109. Its labels count 68 proved-theorem, 34 conditional-result, 6 candidate-model, 1 dead-end registry. Excerpts end in ellipses.

- **Asks:** How well can a coupling be read through two ports, what must memory keep, and which claimed effects of the cone survive tests?
- **Shows:** Here "overhead" is how many times more readings are needed than with the best single port; η is the generator's spectral spread; w² = 1+η².
  - V3-084/091/070: for η ≤ 2√2, every finite dimension, R ≤ Rq ≤ 1+η², attained; λmin(X) ≤ −1/√(1+η²). Sharp.
  - V3-082: just above, excess is δ²/384 (contrast only) and δ²/784 (both), δ = η²−8.
  - V3-066/081: large η: lim(R*−η²) = 2; contrast only, sup/η² → (3+2√2)/4.
  - V3-059: F4(3) = F3(3), 10.001174053854020 < Q* < 10.001174053854021.
  - V3-045/056: at η = 2√2 the three-negative-level quartic (a sufficient test) is nonpositive.
  - V3-071: two end levels plus any third, 0 ≤ h ≤ √2: the fixed witness form is ≤ 0.
  - V3-087: a coupling's sign is invisible in settled readings, visible across two times.
  - V3-106: exactly rank(I−Q²) hidden coordinates.
  - V3-107: predictive dimension depends on the task: d ≤ r; Θ(√log(1/ε)); between c log(1/ε) and C[log(1/ε)]²; none for continuous paths (error ≥ 1/2).
  - V3-100/108: overlap matrix does not tell cone from cylinder; stiffness does (37%, 112%, 40×).
  - V3-103: the amplitude mirror is not an operator on the current mode space.
  [ST-R014-001, 002, 003, 004, 005, 006]
- **Status:** written proof, many with computer certificates; some Lean-checked parts. Index labels are the sources' own. [ST-R014-007]
- **Takes as supplied:** Hermitian generator with bounded spread, orthonormal ports, a calibrated stationary Gaussian model; apex number α set from outside. [ST-R014-001, 008]
- **Does not show:** No finite-gap optimizer above 2√2; overheads are asymptotic, not finite-sample; unrestricted-support quartic open; L1 mechanism open. Proofs are not in this index. [ST-R014-002, 007, 008]
- **Builds on:** `obelisk-v3/theory` notes (acquisition, dynamics), `theory/DEAD_ENDS.md`, `canon/`, Lean files `PolarBridge.lean`, `GramChart.lean`, `Acquisition.lean`; companion pages `Heritage.md`, `heritage.csv`.
- **Links:** 8, 7, 9, 5, 15, 11, 14
- **Open step:** yes. V3-093 says which α a domain has is assigned from outside, never fitted, and that the mechanism of L1 stays open.
- **Weight:** central. The sharp threshold 2√2 closes a question in every finite dimension; temporal fold, rank(I−Q²) and the cylinder tie are exact.

Other results in this part, by group:

- **Critical-diameter campaign (V3-005 to V3-056).** Many partial certificates at η = 2√2 lead to V3-045 (all three-negative-level budgets) and V3-056 (zero spare). Negative: a polynomial majorant fails on an admissible four-level symbol (V3-041); a two-direction projection test fails at an admissible symbol (V3-053). Weight by logic: supporting; large, computer-checked, one special spread.
- **Information identities.** V3-078: volume sampling gives ℓ ~ Exp(1) and t ~ Exp(2), with divergence 1 − log 2. V3-080: conditional-information cells add to total dependence. V3-094: branch log-odds equal ℓ = log(r/D), while every swap-symmetric measure calls the branches fair. V3-057/079: relabel-invariant entropy numbers cannot recover a signed relationship.
- **Blind spots.** V3-072/077: half-circle cuts never see nonzero even angular harmonics; k adaptive queries against at least 2^k/2 nonadaptive.
- **Engine models (candidate, not canon).** V3-096 field state as mean plus covariance; V3-097 polar bridge with R³ = R; V3-098 a third memory shifts a pair; V3-099 a write-once cone fails; V3-109 a fixed noise reference never pushes toward −1.

#### Reader of list R014: the line of argument

The acquisition notes form one chain. A dual probe gives a floor on the response (V3-091, V3-070). The floor bounds the reading overhead by 1+η² up to 2√2 (V3-084). Three-mode families break it above that, so the threshold is sharp. Onset (V3-082), the far limit (V3-066, V3-081) and the diameter-3 value (V3-060, V3-059) measure what happens beyond. A separate witness question (V3-071, V3-073) leads at η = 2√2 to the long quartic campaign. The dynamics notes ask what a present reading cannot fix: a sign (V3-087), hidden coordinates (V3-106), history needed for prediction (V3-107). The geometry audits (V3-100, V3-103, V3-108) show that overlap alone does not single out the cone.

#### Reader of list R014: not read

- `Third.md` lines 878 to 1347: outside this list's range.
- The linked source notes, companion pages, checkers and Lean files: not on the list; this index gives only excerpts of them.
- Lines 1 to 877 were read from a copy with the `file://` link targets removed to save space; no other text was removed.

<!-- reading list R015 -->
### research-repo/obelisk-results-20261220   (2026-12-20; archive date in the report's folder name. Part 7 of 7: Third.md lines 878-1348. Audit entries are dated 20261123 and 20261124.)
- **Asks:** What do the v3 theory notes (V3-110 to V3-139), the 25 registry limits (Ceiling-25 to 49) and three audits claim, and where does each stop?
- **Shows:** A catalogue. The results that matter most:
  - Ceiling-34 (with Ceiling-28): a cylinder carrying the same cells reproduces the cone's Gram (cell-overlap) matrix G, so G alone does not single out the cone. Fitted power law z ∝ D^1.2711, G to 4e-16. A gradient-energy budget separates them: 122.4 (cone) vs 324.7 (cylinder), about 2.7x, leading-order plus numerics. [ST-R015-001, ST-R015-002]
  - V3-123: B_triv = vI+uU, B_+ = uI+vU, B_- = uI+vU† share one Gram matrix; the winding number lives only in the polar factor Q = BG^{-1/2}. [ST-R015-003]
  - Ceiling-45: τC⁻¹ = K if and only if [H, K⁻¹] = 0. [ST-R015-004]
  - Ceiling-26, 37, 38, V3-110: 1- and 2-variable marginals are blind to order-3 structure; priors E[x1x2x3] = ±1 give filter-internal likelihood ratio 1, yet data-fed means give E[m1m2m3] = χ/(1+ν)³. [ST-R015-005]
  - Ceiling-42, 35, 43, 44: a co-moving readout cannot tell which Hamiltonian ran; 8-cell ring sensor ranks 10, 10, 14, 16; some couplings' signs are invisible to one-mode or one-qubit reads. [ST-R015-006]
  - Ceiling-39, 40: for a fixed known phase alphabet, adaptivity saves at most 4 ln(1/δ)/ln(1/(4δ)) (about 5.0 at δ = 10⁻³); for covariance-path objectives in known linear-Gaussian models it saves nothing.
  - Audit-060: 10.001174053854020 < F3(3) < 10.001174053854021, four-mode left open there; Audit-059 passes the closing implication of an F4 = F3 archive. Audit-082 passes a sharp-onset hand proof (not Lean), t = 5d/9+o(ε) for common power. [ST-R015-007]
  - V3-113: under Lebesgue-reference diffusion, r = 1 is an entrance boundary for every Petz monotone metric. V3-120: U_R H_α U_R* = R^-2 H_{α/R}; only α = 0 and ∞ are fixed. Ceiling-41: finite-energy (H¹) constructions never see the apex parameter.
  - V3-136: full exterior density, boundary trace, C¹ matching and slice masses still allow interior densities with opposite radial gradients.
- **Status:** survey, no result of its own. Entries carry labels: proved-theorem, conditional-result, candidate-model, lens, registry limit, archived audit. [ST-R015-008]
- **Takes as supplied:** The source notes' hypotheses: declared Gaussian laws and instruments, declared A, Q⋆ and H, a gradient-energy budget to favor the cone. [ST-R015-002, ST-R015-004]
- **Does not show:** No proof is given or rechecked here; many entries are cut off with "…" and say to verify scope in the source. The three-mode bracket is no four-mode bound. [ST-R015-007, ST-R015-008]
- **Builds on:** obelisk-v3 theory notes, theory/DEAD_ENDS.md, reviews, canon rulings (R-004 to R-046), Lean files such as GramChart.lean, MediatedAcquisition.lean, ReciprocalObserver.lean; turn-master-1 and obelisk-v2 archives.
- **Links:** 7, 5, 8, 9, 14, 10, 11, 15
- **Open step:** yes. It says V3-119 picks which permitted homodyne (a field-quadrature read) best resolves the remaining records from a declared menu, while Ceiling-39 and 40 bound what such adaptive choice can gain.
- **Weight:** central. Records exact limits: what G, marginals, fixed sensors, co-moving reads and adaptivity cannot do.

#### Reader of list R015: the line of argument

Most entries hang on one test: can two different things give the same record? Ceilings 26, 35, 37, 38, 42, 43, 44 each name such a pair and a reading that separates them or says none exists in that class. Ceiling-34 applies the same test to the cone itself: the overlap matrix cannot tell it from a cylinder, so any cone advantage must come from a supplied physical constraint on stiffness. V3-123 shows the overlap matrix also loses a topological phase that the polar factor keeps. Ceiling-28 lists ways past bare 45° geometry, then its 2026-11-22 audit note withdraws two of them at the level of G. V3-137's six conditions singling out 45° are metric facts; they are not an acquisition advantage.

#### Reader of list R015: not read

- Third.md lines 1-877: outside this part (other parts of the unit).
- The other 21 files of the unit: not in this reading list.
- The linked source notes, Lean files and programs: the report points to paths outside the slice; none opened.

<!-- reading list R016 -->
### research-repo/obelisk-revised-20261220 (part 1 of 6)   (2026-12-20; stated in Report.md line 3, "Private research decision report · 20 December 2026")
- **Asks:** Of the 64 programs and results gathered by 20 December, which survive checking and prior-art search, in what order should they go out, and how do their costs join into one architecture?
- **Shows:** This is a ranking report with proof capsules, not one proof. Evidence ids in brackets; other numbers are from the files read in full and have no quote record.
  - **F08, paid steps for compressing two subspaces that meet at zero.** Saving s = a+b−m needs at least ⌈(s+1)/2⌉ ANDs, and at least s in one parallel layer. Equal levels: width b+1 costs exactly b−1 gates. For b=5: six bits cost four gates, seven bits cost two. The parity proof is the "missing word" argument. Witness: a=b=5, ten bits to seven, two sequential gates g and h. Built against lower bound at a=b: 2 gives 3 bits (1,1); 5 gives 7 (2,2); 7 gives 10 (3,3); 10 gives 14 (4,4); 5 gives 6 (4,4). [ST-R016-001, ST-R016-002]
  - **F02, detector under transvections.** Records needed on the full space: M_h = 2^(dim L_h). Example: 2, 4, 16 records at depths 0, 1, 2 (Foundations.md line 25). [ST-R016-003]
  - **F03, entropy.** H(J) is the sum over points of 2^(−strict upper count). Full affine width m: minimum over b=1..m of b+(m−b)/2^b. Fixed optimal width d: 2−2^(1−2^(d−1)) ≤ H ≤ d. Seven-state example: 7 ideals, 16 differences, affine width 4, fixed width 3, entropy 2.5 bits (Foundations.md lines 49–59). [ST-R016-004]
  - **F01, saturation.** Minimum cover width d gives exactly 2^d−1 distinct reports. Eight positions: 28 exchanges need 3 bits (30 optima); 35 balanced splits need 4 bits (56 optima); all 63 differences need 6 bits (1 optimum). 2,825 linear kernels checked (Foundations.md lines 32–42).
  - **F04, correction term.** H(Y) = sum of h₂(pᵢ)Iᵢ minus conditional dual total correlation. Equality exactly for subcube fibres. 65,536 four-bit tables checked: ten give equality (Foundations.md lines 207–230).
  - **U1, orbit law.** Independent redraw on a countable quandle: uniform on finite orbits, largest atom to zero on infinite orbits. Entropy tends to H(O)+Σ m_o log₂|o| (session.md line 73). Crossing step: r_{n+1} ≥ (1−r_n)r_n (session.md line 47). [ST-R016-005]
  - **U2, learning a subspace.** Fixed chains: C(d,⌊d/2⌋). Adaptive: ⌊d²/4⌋/log₂(d+1) ≤ N ≤ d+⌊d²/4⌋. At d=4: five adaptive, six fixed (session.md lines 90–106).
  - **D11, guarded adjacent transvections.** Free dimension D = Σ_{j>i+1} aᵢaⱼ. Seven slots: 1,771,437 predictive states among 2,097,152 tables. Checked directly through seven, recurrence recomputed through ten. [ST-R016-006]
  - **11 and D10.** Reversible memory: one six-preparation example needs 2,097,154 states; allowing three symbols, three states (Report.md line 13). D = min(χ,r)+2^(T+1)τᵣ for full-selector releases (Report.md line 251).
  - **F05, F06 (P against NP).** F05: P≠NP iff an NP target has opposite-label pairs that every fixed polynomial-time test eventually agrees on. F06: P=NP iff a polynomial-time prefix record with polynomially many values per formula and depth never merges live with dead. Existence of the separating sequence stays open. [ST-R016-007]
  - **CUT.** Odd girth g forces at least 2^(g−1) rows to differ. K₁₁: multiplicity 1320, 165 triangle parities free, 462 cuts (Report.md lines 790–792).
  - **S8, S12.** S8: finite-order counterexamples to the conditional Sibson chain rule, ratio Δ/D unbounded in both regimes. S12: unrestricted ceiling 4p(1−p)=16/25 at p=1/5; flat-affine optimum 13148/78125.
  - **Negative or taken back.** S4 priority withdrawn (Haug Thm 1 contains it). M10 threshold already public. 16/X01: correcting cap and cutoff fails 240 of 283 dual lists, 43 pass. 16c: 9 ≤ J₁(HC₄) ≤ 14. S14 existence already covered by Kornstein.
- **Status:** written proof, with some finite checks by a program, reported, and some Lean. The report's own words: no external referee; "The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics." Lean 4.36 replay of 24 modules and 39 named theorems reported. [ST-R016-008]
- **Takes as supplied:** F08 cost model: one unit per AND, XOR, constants and reuse free, injectivity only on the valid inputs, free decoder. U1: law, independence and normalization are premises. Scores are "editorial judgments, not acceptance probabilities". [ST-R016-002]
- **Does not show:** No lower bound for deciding SAT follows from the encoder bound ("No inference from this encoder bound to a lower bound for deciding SAT is valid without an additional reduction that preserves costs", Foundations.md line 309). No theorem converts entropy into reversible storage or gates (Report.md line 625). Unequal levels 6 and 5 at seven bits: three or four gates, unresolved. [ST-R016-001, ST-R016-007]
- **Builds on:** Earlier reports named in the text: obelisk-results-20261220, frontier-second-pass-20261220, frontier-closure-20261220, Grand150, obl-settlement-20261220, logic/Foundations.lean (39 theorems), Memory.md, Quantum.md. Outside work cited: Witsenhausen 1976, Find and Boyar 2014, Braulov et al. 2026-12-14, Mahaney 1982. The other five parts of this folder are not covered here.
- **Links:** 10 (main: paid steps and costs), 9, 8, 7, 11, 14, 15 (physics-facing rows B03a to S13), 3.
- **Open step:** yes. It says the first unresolved example to target is levels six and five at seven output bits, to search for a three-gate construction or exclude it; the architecture paper is to be written after independent checks, and "No mandatory action follows from a comparison" (Report.md line 1588).
- **Weight:** central. It joins the exact bit, entropy, memory and AND-cost results on one common domain and marks which hold, which fail and which collide with prior work.

Files read in this unit: Report.md (full, 1666 lines), Foundations.md, session.md, gates.md, framework.md, additions.txt. gates.md repeats the F08 section of Foundations.md word for word (lines 1 to 85 against Foundations lines 99 to 183). framework.md is the same report with the table and cards replaced by placeholders (@@TABLE@@, @@CARDS@@, @@LOOKUP@@). additions.txt holds the same F08, F02, F03, F07, F06, F04, F01, F05, U1 to U6 rows as Report.md with their scores.

#### Reader of list R016: the line of argument
The report starts from one question: what must a record keep when the next question is chosen later. F02 and D11 give the exact record for a detector under transvections (2, 4, 16 records; 1,771,437 states among 2,097,152 tables). F01 gives the 2^d−1 floor on reports. F03 and F04 separate entropy from exact memory, with the seven-state example (entropy 2.5 bits against fixed width 3 and affine width 4). F08 then prices the compression in paid ANDs: b−1 gates at minimum width, two gates for ten bits to seven. U1 and U2 add motion and acquisition. F05 and F06 state exactly what this cannot say about P against NP. The report then ranks, attacks and withdraws its own rows (S4, M10, X01).

#### Reader of list R016: not read
- Every other file in the folder (Additions.csv, Matrix.csv, Library.csv, Selections.csv, Folders.csv, Leads.csv, register.csv, control.xml, now.xml, book.md, .lean, .log, .py, .sh, .cjs, .mjs, .css and the output, outputs, persistence and tmp folders). They are not on this part's list; they belong to other parts or are program and data files the brief says not to open.
- Linked files named in the text but outside the folder (Memory.md, Quantum.md, Lifts.md, Return.md, logic/, frontier/, tripod/ and the earlier reports). Not in this list.

<!-- reading list R017 -->
### research-repo/obelisk-revised-20261220   (2026-12-20; written on the pages of the report)

This is part 2 of 6: one file, `tmp/Audit.txt`, a 219-page "Portfolio audit" read in full. Page proofs and a register are in companion volumes that are not part of this slice.

- **Asks:** Which of 64 research programs survive, at what exact scope, how do they rank, and in what order should they be published?
- **Shows:** 64 ranked units: 24 Wave 1, 14 Wave 2, 20 Wave 3, 6 archived. Results that matter most by logic and mathematics:
  - D11 (guarded adjacent transvections: a move that replaces the pair x,y by (x+y,x) when their binary pairing is 1): merge neighbouring intervals while any cross pairing is nonzero; cuts plus inside-block forms are the exact predictive record, at every length. Seven slots: 1,771,437 states among 2,097,152 tables. [ST-R017-001]
  - 11 (exact reversible memory): for incidence releases with every selector allowed, T≥1, r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ. One six-preparation example at T=20: 2,097,154 states with two symbols, 3 with three. [ST-R017-002]
  - Foundations: under recursive XOR extension a symmetric zero-diagonal comparison matrix M quotients by ker M to a nondegenerate alternating form. Preserving all target comparisons under x↦x+f(x)a leaves only identity or the transvection; both remain. [ST-R017-004]
  - CUT: graph of odd girth g, two row sets equal on every cut differ by at least 2^(g−1) rows each way; equality exactly at a parity switch on a shortest odd cycle. K11: 165 triangle parities free. [ST-R017-006]
  - B03a: distance exponent 1−c²/2 against min(½,1−c²/2) for ordinary hypergraph products; unrestricted converse open. [ST-R017-003]
  - F02: exactly 2^r records when reachable vertices within h steps span rank r. F01: minimum cover has 2^d−1 distinct reports. F04: the entropy–sensitivity equality holds exactly for subcube fibres.
  - F06/F05: restatements of P against NP as equivalences; the needed witness sequence is open.
  - S1: two-qubit counterexample to a resolvability conjecture. S8: finite-order counterexamples to a conditional Sibson chain rule.
- **Status:** written proof, inside a ranking audit; some Lean-checked parts; no external referee. [ST-R017-007]
- **Takes as supplied:** The recursive XOR extension rule; declared tests and futures; for B03a's formal theorem, two published code theorems (PK, HLL) as arguments. [ST-R017-004]
- **Does not show:** No acceptance odds (scores are editorial judgments); no free conversion between entropy, storage, samples, gates or work; no unique bulk geometry or ontology; written proofs lack outside review. [ST-R017-007]
- **Failures and retractions it records:** nine-mode entropy certificate fails, 240 of 283 multiplier lists [ST-R017-008]; S14, 03, 15, M10, S4 collide with earlier public work; JET's four-mode hopping branch refutes a blanket exclusion; a 1,337-site example defeats a proof step at distance 3; four-cycle parity stays at 9 to 14 AND gates.
- **Builds on:** Foundations reader; a 62-study compilation; Growth; studies M03, M04, M06, M07, M10, M12, M14, M16, M17; X01–X03; the December 19 study; a recovered 59-member Fisher archive; the Grand150 reading ledger.
- **Links:** 14, 9, 7, 3, 4, 10, 11, 8, 15
- **Open step:** yes. It says no mandatory action follows from a comparison: an obligation to act, invocation, acquisition and a record of occurrence each need explicit premises, and at several steps each possible reply must admit a continuation. [ST-R017-005]
- **Weight:** central. It fixes exact scope for 64 programs and states the sharpest memory, predictive-state and failure results together.

Two cautions when reusing it. The S4 card disagrees with itself: the body found "no later public proof" of the conjecture, while the score notes say "Haug Theorem 1 contains the classification" and the race was decided in September. Superscripts are flattened in the text file (for example "2g−1" for 2^(g−1), "n1−ε" for n^(1−ε)).

#### Reader of list R017: the line of argument

One rule runs through the report. First fix the question set; then equal future answers define memory (F07, D10, D11, F02). Running that memory reversibly costs more, counted by multiplicities (11, D10). Paying for gates, samples or preparations gives different numbers (F08, U2, 16c), and the report refuses any free exchange between them. The foundations give a binary form and two possible moves from comparison, but neither a choice of move nor an obligation to act. The outside-problem papers (B03a, S1, 01, CUT and others) stand without the internal vocabulary. The failures are kept beside them.

#### Reader of list R017: not read

- The other 11 files of this unit belong to parts other than part 2 and are not on reading list R017.
- The companion volumes and linked proofs, Lean sources, checkers and certificates the report cites were not opened; nothing was rebuilt.

<!-- reading list R018 -->
### research-repo/obelisk-revised-20261220   (2026-12-20; date written in the text)
- **Asks:** Part 3 of 6. What must a record keep, what does computing it cost, what limits the P versus NP argument, and which 415 unmatched folders were screened?
- **Shows:** Foundations: (R25) redraw law becomes uniform on finite quandle orbits, lim H = H(O)+Σ m_o log2|o|. (R26/27) fixed design C(d,⌊d/2⌋) copies; adaptive ⌊d²/4⌋/log2(d+1) to d+⌊d²/4⌋; at d=4, 5 against 6. Turns: record count 2^dim L_h; 2→4→16. (P07/P08) order-ideal differences are the convex sets; seven states: affine 4 bits, fixed 3, entropy 2.5. Gates: saving s needs k≥⌈(s+1)/2⌉ ANDs, one parallel layer s≤k; balanced minimum b−1; a=b=5: 6 bits 4 ANDs, 7 bits 2. P=NP layer-record criterion. Coverage: 415 folders, F001–F415. [ST-R018-001] [ST-R018-002] [ST-R018-003] [ST-R018-004]
  - Also: sharp range 2−2^(1−2^(d−1)) ≤ H(J) ≤ d at optimal affine width d; full-width minimum min over 1≤b≤m of b+(m−b)2^−b.
  - Also: H(Y)=Σ h2(p_i)I_i − DTC(X|Y); equality exactly when every occupied fibre is a subcube; 10 of 65,536 fair four-bit tables.
  - Also: (MS131) P≠NP exactly when some NP language has opposite-label input pairs on which every fixed polynomial-time test eventually agrees.
  - Also: (M02/R31) Q8×C2 gauging: four quaternion subgroups take simples 12 to 11; three abelian subgroups keep 20 simples while the invertible group goes from Klein four to cyclic of order four.
  - Also: (R21–R30) with injective returns, the smallest receipt alphabet is the largest number of distinct maps on any branch.
- **Status:** written proof for the main theorems; the text reports Lean checks of some parts and finite checks of others. The coverage ledger is a survey, no result of its own. [ST-R018-008]
- **Takes as supplied:** The redraw law, independence and normalization; an AND-only cost with free XOR and unrestricted decoder; injectivity only on the permitted set S. [ST-R018-005]
- **Does not show:** No SAT lower bound; HC₄ stays at 9 to 14 ANDs; P≠NP neither assumed nor established; external priority unconfirmed; ledger screens attest no theorem. [ST-R018-006] [ST-R018-007] [ST-R018-008]
- **Builds on:** Original Register pp. 158 and 195; GrandFinal entries 18 and 21; Critical Cover, Saturation; Consciousness, Critical and Names; Observatory, Binary; Exponential 29199; PNP Resume, Orthogonality; PNP Foundations Map §§6–8; StandardComplexity, PanelEntropy, PanelCost. The ledger points to register entries J01–J16 (for example J11 Fibonacci cost, J14 24 binary ANDs, J16 missing circuit implication).
- **Links:** 10, 8, 9, 7, 11, 14
- **Open step:** yes. Under a supplied law (controller and target redrawn independently each step) the orbit theorem fixes the long-run behaviour; it takes who acts as a premise and does not derive it.
- **Weight:** central. Exact AND-cost optima, sharp entropy bounds, an orbit-wise limit theorem, and a named missing implication for HC₄.

Ledger figures, for the index: 634 eligible folders screened; 515 lacked direct path links; 415 had no manifest match; 10,978 file occurrences, 7,078 distinct versions; 107 archive digests matched (provenance only). pnp-cycle17 and pnp-cycle18 (F308, F309) are marked "Superseded inference" (see F325 and J16).

#### Reader of list R018: the line of argument

This part has two pieces. The coverage ledger is a source screen: it names each of 415 unmatched folders, gives one heading and one of a few standard cautions, and proves nothing. The foundations paper asks one question, what a record must keep when the next question is chosen later. It answers in layers: exact state counts for later linear questions; exact differences and entropy for order ideals; then the price in AND gates of compressing those records; then the limit of that framework for P versus NP, as two equivalences about collisions. The gate bounds rest on the order-ideal example (two-level orders). The text says no step from them to a SAT lower bound is valid without a cost-preserving reduction. The orbit law stands apart, as a dynamics result under a supplied independent redraw.

#### Reader of list R018: not read

Nothing on the reading list was skipped: Coverage.txt (lines 1–4111) and Foundations.txt (lines 1–1540) were read in full. The other 10 files of this unit belong to other parts and were not on this list. No cited Lean file or internal source was opened.

<!-- reading list R019 -->
### research-repo/obelisk-revised-20261220   (2026-12-20; written in the text, "20 DEC 2026". Part 4 of 6: tmp/Proofs.txt, "Proof companion", 149 pages)
- **Asks:** What must a device, code or record keep so that declared later questions are answered exactly, and what does that cost?
- **Shows:** Main results by chapter:
  - (Ch5-6) Release on a graph: least reversible dimension min(χ,r)+2^(T+1)·τ_r for T≥1 (χ chromatic number, r palette size, τ_r vertices to delete for r-colorability); two at T=0. Restricted menus: Σ_c max(p_c,m_c). Error δ<1/2: log2 D ≥ (1−h2(δ))[T+1+⌊log2⌈τ_r/2⌉⌋] (r=2: τ_2 replaces ⌈τ_r/2⌉). [ST-R019-001]
  - (Ch4) An exact record is one that decodes onto the response rows; least added alphabet is the most distinct rows in one prior class.
  - (Ch8-9) Sharp binary tests, all states: m_T=1, m_(j−1)=max over maps of M·m_j, D=Σ d·m_0; bounded memory for all horizons iff every command is an automorphism. Retained b-level system: b(min(χ,r)+2^(T+1)τ_r). Majorana graph: 2^((N−o)/2−δ). [ST-R019-003]
  - (Ch10) First return composes with every partner iff window A is closed and P_AA²=P_AA; two tests suffice. Quantum: window reduces U and U is scalar on it. [ST-R019-004]
  - (Ch1-3, B03a) Ordinary hypergraph product, k≥3, D≥4, weight 5: length Θ(D·max{D,kF_k}), F_k=∏(2^j−1). General CSS: weight 5, degree 6 written; budgets 8 give d≥n^(1−ε), conditional in Lean. [ST-R019-005]
  - (B03b) Minimum length, k≥7, d≥2, W≥2d, under R>M: cND for 2d≤W<3d, dN for W≥3d (N=2^k−1, D=2^(k−1)−1, c=⌈d/2⌉). (B03c) Length 15, 3 qubits, distance ≥4: exactly one CSS pair realizes all 168 logical CNOT matrices.
  - (S1) Conjecture 33 false: at d=k=2, R=0 and Q=1; exact fixed-error curve [log2 d − H_k(q_e)]+. [ST-R019-007]
  - (01) Noisy parity: all optimizers; least support 1 (t=0), 1+2^(n−1) (n≥3, 0<t<z_n), else 2^(n−1). [ST-R019-008]
  - (S10) Least purity 23/128, magic entropy ln(128/23), pure fixed parity. (S2) 25/144 ≤ Q3PPT,2 < 3/16.
- **Status:** written proof. Mixed: some Lean, some conditional Lean, some finite checks; "written proofs" unless a kernel or computation is named. [ST-R019-006]
- **Takes as supplied:** Each contract (tests, commands, final readout, no free clock or side register). B03a's Lean implication takes published PK and HLL as arguments. Torus route and several quantum steps use published inputs. [ST-R019-006]
- **Does not show:** Who must act or that anything runs; an optimal tradeoff for all stabilizer codes (Problem 6.2 open in this audit); priority; the S2 PPT optimum; S1's fibre-minimized coherent-information conjecture. No end-to-end closed Lean proof of B03a's near-linear distance. [ST-R019-002] [ST-R019-007]
- **Builds on:** Earlier Obelisk work it names: Threshold, the December 19 study, the path study, Five.md, Grand150, Authored F22, Reconciliation §06, Decision 02, A1-A2, the supplied research memo, Growth. External papers (PK, HLL, Mao-Sun-Zhang, Koh et al.).
- **Links:** 9, 10, 7, 11, 14, 8, 15, 6, 12
- **Open step:** yes. It says a static answer table cannot determine who must act or whether an obligation exists; an optional-trace countermodel defeats deriving execution, and F22 leaves the enactment claim open. [ST-R019-002]
- **Weight:** central. Exact optima tying memory, price, quantum sharpness and composition to the future-test rule, with counterexamples closing routes.

Other negative results in this part. A full-GL, weight-five three-layer code family where deleting the pivots adds kernel dimensions (21 in the finite test); it refutes that compression step at distance three, not a length theorem. A pointed associator on F2², ω=(−1)^(g1 h2 k2), restricts trivially to H but does not come from the quotient. Replaying an old Lean file found two false lemmas (masks 368 and 804 used where 337 and 773 were checked).

#### Reader of list R019: the line of argument

The part is a reading edition of proofs. Its spine: exact answering means equal records never go with different answers (Ch4). Adding reversible commands and a horizon turns that quotient into a dimension count by predecessor demand (Ch5). The graph law solves the choice of release and gets an exact exponential price for one bit (Ch5-6); Ch7 formalizes the combinatorial core. Ch8-9 lift the same recurrence to operator algebras, where diagonal tests recover the classical law. Ch10-11 ask when composition and phase tests preserve or lose information. Ch1-3 and Ch15 are a coding line (permutation CNOTs, phantom codes); Ch12-14 audit quantum information results; Ch16-17 record sources and evidence classes. The coding and audit chapters do not depend on the future-test spine. Nothing here supplies enactment.

#### Reader of list R019: not read

All 7080 lines of the listed file were read. Formulas are broken by the text extraction, so some were read from their layout. The other 11 files of the unit belong to other parts and were not opened. No linked proof, Lean source or checker was opened.

<!-- reading list R020 -->
### research-repo/obelisk-revised-20261220   (2026-12-20; date written in the file's page headers)
Part 5 of 6. The unit is lines 1 to 9901 of `tmp/Register.txt`: a 435-page register of 301 reading entries (its own count), in nine sections. Sections 1 to 7 and part of 8 (manuscripts, branch editions) are read here; it is an index of results, each with a claim, a scope and a status, not a proof text.
- **Asks:** Which results does the register hold, with what status and what limits, so each can be placed, joined or withdrawn?
- **Shows:** An index, with its own short statements. The results that matter most by logic: R13, a record recovers a target exactly when equal records never hide unequal answers (worst residual entropy one bit on failure, zero on success) [ST-R020-001]. R03, minimum number of different nonzero reports over all covers is 2^d − 1 [ST-R020-002]. R73, minimum width b+1 costs exactly b−1 ANDs; at b = 5 the 63 states cost 4 ANDs at six bits, 2 at seven, 0 at ten [ST-R020-003]. R09, entropy below two bits exactly for a chain; sharp bounds 2 − 2^(1 − 2^(d−1)) ≤ H ≤ d [ST-R020-004]. N12, minimum reversible dimension min(χ,r)+2^(T+1)τᵣ [ST-R020-005]. N31, one-port and full-pair optima both 1+η² through η=2√2, excesses δ²/384 and δ²/784 [ST-R020-006]. R16, P ≠ NP restated as a moving witness pair, problem open [ST-R020-007]. X01, nine-mode entropy certificate withdrawn, fails 240/283 [ST-R020-008].
- **Status:** survey, no result of its own. Each entry carries the status of its source (written proof, finite check, open, withdrawn); the register states these, nothing is rebuilt here. [ST-R020-007] [ST-R020-008]
- **Takes as supplied:** The sources themselves. Each entry's model, e.g. the full selector menu and the edge at the reader for N12, or the free final decoder for R14. [ST-R020-005]
- **Does not show:** Open items are marked "Open problem. Do not count as a theorem" (H01 to H12). R16 is an equivalence only, with P versus NP still open. R13's worst pair says nothing about how often failure happens. [ST-R020-007]
- **Builds on:** Earlier Obelisk papers named by code (F01 to F08, D01 to D74, S, U, BR, MS series); Lean files such as Layer.lean, MissingWord.lean, Audit.lean as the entries report them.
- **Links:** 7, 9, 10, 8, 14, 11, 15
- **Open step:** yes. Entry D74 (lines 1420 to 1426, not quoted) says the positivity statement needs a law of possible actions and a selection mechanism before autonomous execution; H09 says bare predicates allow identity actions and a constant readout.
- **Weight:** supporting. Its worth is the exact numbers and the open, withdrawn and corrected markers (R13, R03, R73, N12, N31, X01), which fix what the account may call proved.

#### Reader of list R020: the line of argument
The register groups results around one test: a record answers a question exactly when equal records never go with different answers (R13, MS023, MS129). Everything else prices that test. Entropy of a random ideal and the two-bit threshold (R07 to R09) weight it. Minimum width and binary exponent (R03 to R06, R64) count what must be kept, and the AND counts (R20, R65 to R73, M04, X02, H06) price it, with the HC4 gap kept at 9 to 14 (R19, J16). Memory over later questions is N08, N12 to N20: a block recurrence and a dimension law. Quantum return and acquisition thresholds follow (N22 to N24, N31, V3 entries). Corrections stay in view: X01, X09 to X16 are withdrawn or lose priority; H01 to H14 are open. The register itself says the unrestricted P versus NP link (R15 to R18) is an equivalence and the question stays open.

#### Reader of list R020: not read
- Nothing in the assigned range (lines 1 to 9901) was skipped.
- Lines 9902 onward of Register.txt (rest of BR08 to BR13, sections 7 to 9) belong to part 6 of 6, not this unit.
- The other 11 files counted in the unit's 1356 KB were not on this reading list.

<!-- reading list R021 -->
### research-repo/obelisk-revised-20261220   (2026-12-20; date printed on the register pages; part 6 of 6)
- **Asks:** What do register pages 334–435 and sixteen study digests list as results, with what scope and status?
- **Shows:** A register of entries BR09–BR13, P01–P37, CONV-01–29, ARC-001–031, plus 16 digests. Main results by code:
  - Digest 393: under commutative, associative, idempotent joining, future costs agree exactly when free single additions agree; five-step census reaches 23,713 classes. [ST-R021-001]
  - Digest 398: hidden reset, 32 observable classes, exact cost 30 F(h−1) + 16 F(h−2), h ≥ 3. [ST-R021-002]
  - P16: every bracketing succeeds iff prefix checksums are distinct. [ST-R021-003]
  - CONV-11: fixed tag = ceiling of log₂ of largest fibre; branches use chromatic number. [ST-R021-004]
  - P07: two-ideal differences are the order-convex sets; all binary differences iff no three-element chain. [ST-R021-005]
  - ARC-006: every positive C¹ path is realized by c=γ′/γ, so that class predicts nothing. [ST-R021-006]
  - Others: digest 035, five entropy readings fix a vector up to sign. Digest 327, 24 ANDs, lower bound partly written. P01, R(N⊗F)=max(0,R(N)−log₂ m). P25, m ≥ 3, d ≥ 1+⌈3m/2⌉. P30, 1+n·2^(n−1) records. CONV-25, 6 comparisons, 8 adaptive or 10 fixed questions. CONV-27, Q₈×C₂ needs four boundary bits, others at least six.
- **Status:** survey, no result of its own. Entries range from reported Lean proofs to proposals and corrections. [ST-R021-008]
- **Takes as supplied:** Each entry has its own model and axioms. P22 says the two-fields premise supplies no filters, entropy, precision or dimension bounds. [ST-R021-007]
- **Does not show:** No proof is reproduced. Many entries are abstracts or extracts, with publication and peer review unverified. P36 withdraws a simultaneous guarantee. P04's title overstates its conclusion. [ST-R021-008]
- **Builds on:** Register codes MS006–MS023, R, S, D, M, W and X items; PR 1 at df21893; `Audit.lean`.
- **Links:** 9, 7, 11, 10, 8, 15
- **Open step:** yes. ARC-006 says that with the law unrestricted any positive path can occur, so what happens next needs further dynamic assumptions; P13 is a negative result against forcing a second-order effect from transmission alone.
- **Weight:** supporting. An index with several exact criteria (393, P16, CONV-11, P07); the proofs are elsewhere.

### research-repo/obelisk-integrated-20261220   (2026-12-20; `Evidence.md` report times; part 1 of 3)
- **Asks:** Which results survived review on 20 December, which were corrected or lost priority, and which earlier items were flagged as novel?
- **Shows:** Additions N01–N33 (with N34), X09–X16, H13–H14, an essay, a reading note and earlier flags. Main results by code:
  - N16: exact quantum memory = Σ block size × largest demanded multiplicity (sharp tests, one unitary per command). [ST-R021-009]
  - N12: minimum reversible dimension min(χ,r)+2^(T+1)τᵣ; on a triangle at T=20, 2,097,154 against 3. [ST-R021-010]
  - N21: merged intervals and internal forms are the exact record of guarded adjacent moves; invisible dimension Σ_{i+1<j} aᵢaⱼ. [ST-R021-011]
  - N22: return factors iff the window is closed and idempotent; N24 quantum: reducing and scalar. [ST-R021-012]
  - N08: rank ⌈(1−e)dⁿ/kⁿ⌉ contradicts Conjecture 33. [ST-R021-013]
  - N26: trivial on a subgroup, yet no descent (counterexample). [ST-R021-014]
  - Others: N33, at least 2^(g−1) removals at odd girth g. N32, min(2ᴸ,1+max(0,H−2L−1)) row types. N06, exact code lengths. X09, a 1,337-qubit example breaks a compression. F39, boundary summary (3^n+3)/6 bits.
- **Status:** survey, no result of its own. Items range over formal, written, computer-assisted, counterexample, corrected, open. [ST-R021-016]
- **Takes as supplied:** Positivity and the instruction that dualities emerge come first; binary extension, admissible changes and the law choosing an actual change are additional inputs. [ST-R021-015]
- **Does not show:** No Lean rebuild, no new priority search. Flagged candidates get no automatic promotion. H13 (exponent in [7/8,1]) and H14 are open. [ST-R021-016]
- **Builds on:** `Thread.csv`; obelisk-results-, obelisk-final-, frontier-closure-, frontier-second-pass- and b03a-frontier-20261220; the December register.
- **Links:** 9, 7, 10, 11, 14, 3
- **Open step:** yes. N21 fixes what every later guarded move can reveal, and the essay says the law choosing an actual change is an added input, not derived (essay line 35, ST-R021-015).
- **Weight:** central. N16, N21 and N22 are exact if-and-only-if or optimum statements about what must be kept.

#### Reader of list R021: the line of argument

Both units are indexes of 20 December, not new proofs. They share one test: what must be kept so every permitted later question has the right answer. N21, N16, N12, digest 393 and CONV-11 answer it exactly in separate models. N12 shows that a smaller reply can cost exponentially more memory when the reader has side information the device lacks. N22–N24 ask the same of returns under parallel composition. The negative items mark what does not follow: N26 (restriction is not descent), N27 (binary comparison misses braid orientation), ARC-006 (unrestricted dynamics predicts nothing), and the essay's statement that the choice of an actual change is supplied.

Cautions from the text itself: In the register, BR10 (tied to MS020) and BR11 (tied to MS008) print the same title and abstract. The BR13 attained fraction is garbled in this text copy (it reads as larger than one); `extra.txt` gives about 23.808%. CONV-21 claims zero blind space for n=2 to 10; `Candidates.md` C102 names n=5 to 10. C66 and C90 are conditional.

#### Reader of list R021: not read

Nothing on the list was skipped. `Register.txt` was read for lines 9902–12884 only, as assigned. No other file in either folder was opened, including the proofs, CSV tables and PDFs that these texts cite.

<!-- reading list R022 -->
### research-repo/obelisk-integrated-20261220   (2026-12-20; date written in README.md) — part 2 of 3
- **Asks:** Which written results, branch editions, further notes, conversation candidates and archived studies exist, and what scope does each carry? This slice is Library.md (269 entries) and README.md.
- **Shows:** A register: MS001–MS159, BR01–BR13, P01–P37, CONV-01–29, ARC-001–031. Strongest entries, as reported:
  - BR01/MS001: d_cent = d_Pauli for every binary linear system; no unitary/Pauli gap with at most 7 equations; a gap needs ≥8 equations, ≥10 variables; family 64^k against 128^k on 1201k variables. [ST-R022-001, 002, 008]
  - MS153: six fermionic modes, minimum purity 23/128, maximum magic ln(128/23). [003]
  - MS003: coefficient-one entropy bound holds through eight modes; X01 gives a nine-mode failure. [004]
  - P01: R(N⊗F) = max(0, R(N) − log₂ m). [005]
  - CONV-11: minimal tag ⌈log₂ largest fibre⌉; with branches ⌈log₂ chromatic number of the union collision graph⌉. [007]
  - MS061: a full static table does not fix continuation. [006]
  - Also BR02: a Q₈×C₂ 4-cocycle trivial on all 18 proper subgroups, spin-+1 trace +8 to −8 (MS002: that trace comparison alone cannot identify the twist). BR08: hyperbolic lines ≥ kT₁ − k(k−1), sharp, m≥2, 1≤k≤q/4, q=2^m, T₁=q(q+2)/8. MS004: HC4 needs 9 AND gates, 14 suffice (BR05 branch abstract still says 15). CONV-19: Q = log₂d, R = [log₂(d/k)]₊, against Q ≤ R. CONV-25: 6 direct comparisons, 8 adaptive or 10 fixed boundary-membership questions.
- **Status:** survey, no result of its own. Each entry states its own class; branch editions: "publication and peer review unverified". [003, 004]
- **Takes as supplied:** Each entry's source file and reported checks; the X, N, S and M codes point to other files in the report that this slice does not contain. [004]
- **Does not show:** No proof rebuilt. MS016 is covered by Haug's Theorem 1; MS010 loses priority to an earlier threshold; P36 and ARC-005 are corrections; MS131 leaves P versus NP open.
- **Builds on:** Manuscripts in obelisk-v7-ship, obelisk-v6-wt, session folders and recovered archives; README points to Obelisk.pdf, Assessment.pdf, Evidence.md, register.csv.
- **Links:** 14, 7, 6, 8, 10, 9, 3, 11, 5, 15, 12
- **Open step:** yes. MS061 says a continuation law must be added before returns can be counted, and MS097 reports two reversible laws with the same global comparison symmetries that disagree on evolution.
- **Weight:** supporting. Indexes many exact results with scopes, corrections and supersessions; proves nothing itself.

#### Reader of list R022: the line of argument

The register is a map, not an argument. Its entries fall into lines. (1) Otherness to charge, exchange and wave law (MS021–MS041, MS070–MS081). (2) Exact recovery: an answer is decodable exactly when it is constant on each observed fibre (MS023, MS129, CONV-11). (3) Forcing studies on what comparison does not decide: continuation, stabilization, subsets and silent partners need added laws (MS046–MS069). (4) Memory and entropy of fermionic and Clifford systems, with exact thresholds and a nine-mode failure (MS042–MS060, MS082–MS091, MS153). (5) Outside problems packaged as papers (MS001–MS018, BR01–BR13). (6) Older cone and gap studies (ARC). Later entries narrow earlier ones: MS019 by MS005, MS146 and CONV-20 by MS153, BR05's upper bound 15 by 14.

#### Reader of list R022: not read

- Parts 1 and 3 of this unit (the other 6 of its 8 files) are not on this reading list.
- The files that Library.md links to (PDF, TeX, Lean, CSV, transcripts) are outside the list and were not opened.
- Library.md and README.md were read in full.

<!-- reading list R023 -->
### research-repo/obelisk-integrated-20261220   (2026-12-20; date written in the unit's README, "20 December 2026", and in the folder name)
Part 3 of 3 of a long unit. This part is `Results.md`, "The integrated report": ten essays and 211 entries (M, D, X, H, E, RX, earlier source codes, V3, N).
- **Asks:** Which results survive review, what each assumes and costs, and which should be published or stay open?
- **Shows:** Main results by logic:
  - N16: least persistent quantum memory = final sum of block size times multiplicity, by a max recursion over horizons.
  - N12: reversible dimension min(χ,r)+2^(T+1)τᵣ, T≥1. Triangle at T=20: 2,097,154 versus 3.
  - N21: invisible dimension ∑_{i+1<j} aᵢaⱼ.
  - D50: lag-n anticommutation forces unital M_(2ⁿ).
  - N24: joint return factors for every partner iff the window reduces the unitary with scalar restriction.
  - N04: exponent 1−c²/2 versus min(1/2,1−c²/2); 7/8 versus 1/2 at c=1/2.
  - N08: rank ⌈(1−e)dⁿ/kⁿ⌉; at d=k=2 rate zero, capacity one.
  - V3-091: overhead worst case 1+η² exactly on 0≤η≤2√2, every finite dimension.
  [ST-R023-001, 002, 005, 006, 007]
- **Status:** survey, no result of its own. Entries carry their own labels: formal, written, computer-assisted, mixed, conditional, open. [ST-R023-008]
- **Takes as supplied:** Beyond "positivity exists" and the instruction that dualities emerge: binary extension, admissible changes, and the law choosing an actual change. [ST-R023-003]
- **Does not show:** No Lean rebuild and no new priority search. Bare predicates do not force the exchange or noncommuting controls (H09, open). [ST-R023-004, 008]
- **Builds on:** Companion files `Evidence.md`, `Selections.csv`, `Assessment.csv`, `Candidates.csv`, `Library.csv`; earlier studies under obelisk-v6-wt, obelisk-v7, obelisk-v3, obelisk-v7-ship, and records/runs of 20261114.
- **Links:** 14, 9, 7, 3, 11, 10, 8, 15
- **Open step:** yes. D74 says neither the comparison table nor the recovery test specifies which allowed change actually occurs; the law choosing it is an extra input.
- **Weight:** central. Gathers exact memory-cost laws, several counterexamples, corrections (X01-X16) and the premise audit (D74).

Further entries worth carrying into an index, from the same file:
- Premise and test: D73 (a record suffices exactly when every admitted future query is constant on its fibres; called standard). D74 (bare nonemptiness permits a singleton; a symmetric self-silent comparison with a positive witness excludes it).
- Memory: N17 (two resettable bits cost (T+2)², synchronized reset 4+3T); N18 (bounded at all horizons exactly when every command acts by automorphism, given sharp tests); D08; I4 (least 2n−1 numbers).
- Signs and return: RX10; RX15 (all 3,108,105 eight-sets fail; 2,822,904 of 6,906,900 nine-sets succeed); RX17 (11 factors); RX27 (nonnegative order detection first at degree four).
- Negative or corrected: X01 and X11 (nine-mode entropy certificate fails in 240 of 283 lists); X05; X09; X12, X13, X15 (priority lost); N26, N27.
- Open: H01, H06 (AND count in [9,14]), H09, H13 (bracket [7/8,1]), H14.

Note on the file: several V3 entries (lines 2014 to 2122) end in "…". Their full statements are not in this report.

#### Reader of list R023: the line of argument
The report is a register, so most entries stand alone. Three threads connect. First, memory: D73 gives the test (equal records must never go with different answers later). D11 and N21 compute that record for guarded moves. N12 to N19 price it for reversible and quantum hardware, with N16 the general recurrence. Second, signs: RX10 to RX20 and D50 to D52 show when products, returns and delayed comparisons recover or force structure. Third, premises: D74, H09, N26 and N27 show what comparison alone does not give. The exchange, the gluing data and the choice of change are supplied. Code results (N01 to N07), channel results (N08, N09) and acquisition bounds (V3, N31) are outside problems run by the same exact method. X entries withdraw or narrow earlier claims; read them before repeating one.

#### Reader of list R023: not read
Parts 1 and 2 of this unit and its other files were not on this list. I read `Results.md` in full (all 2,656 lines) and `README.md` of the same folder. I opened no linked source file, PDF or CSV.

<!-- reading list R024 -->
### research-repo/frontier-audit-20261220   (2026-12-20; date written in the text)
This card is part 1 of 5: `Audit.md` lines 1-1488.

- **Asks:** Which local results survive comparison with public work through 20 December 2026, what exactly do they prove, and in what order should they be released?
- **Shows:** A 34-row ranking. Results that matter most by logic and mathematics:
  - S1 (derived in the audit): a channel that discards k dimensions and keeps d has r(n,e)=⌈(1−e)dⁿ/kⁿ⌉ and R=[log₂d−log₂k]₊. At d=k=2 this refutes Conjecture 33 (Q≤R). Side law: R(N⊗F)=[R(N)−log₂m]₊. [ST-R024-001]
  - M14 (proved in the audit): conditional Sibson increment over Markov divergence, Δ/D_α→∞ for every finite α≠1. [ST-R024-002]
  - M05 (derived in the audit): AND costs J_total(L)=L−1[L≡1 mod 3], J_one-loop(L)=L−1−1[L≡0 mod 3]; K closed blocks cost 3K. [ST-R024-003]
  - M18 (checked): every optimal two-copy reference is entangled (NPT) for 0<α<1/2; at α=1/3, values 5/12, 3/16, gain 27/25. [ST-R024-004]
  - BR13: unrestricted optimum 16/25 from the public report alone, against 13148/78125 for flat-affine (stabilizer-restricted) instruments. [ST-R024-005]
  - D63-64: two bits plus parity query tie at every horizon; three bits tie through five, and at six gain p(1−2p)(1−p)⁴. [ST-R024-006]
  - Also reported: BR12, W₂≥29^(−1/2) while G₂≤(3/r)^(1/4) goes to 0; M01, constraint system with minimum dimension 4 against Pauli dimension 8; V3, F=1+η² up to η=2√2, onsets δ²/384 and δ²/784.
  - Taken down: M16 is already Haug's Theorem 1 [ST-R024-007]; M10 is known; X01 fails (233 of 283 saved dual lists invalid).
- **Status:** written proof. An editorial audit with its own short derivations; other items read, not rebuilt. [ST-R024-008]
- **Takes as supplied:** Local manuscripts, certificates, saved receipts, earlier inventories and cited public theorems; selective comparison of formal statements. [ST-R024-008]
- **Does not show:** No Lean build or fixture replay; no guarantee of compilation or non-vacuity. Priority searches are bounded; Scholar and MathSciNet were not covered. Scores are editorial. [ST-R024-008]
- **Builds on:** obelisk-results-20261220 (Guide, Evidence, Acquisition and others), obelisk-paper-discovery-20261220 (Reconciliation), v7-ship papers, v6-wt study folders, THEORY.md C65/C77, work/ checkers (css.py, 09-witness.py, M12-replica-check.py).
- **Links:** 14, 10, 7, 8, 9, 6
- **Open step:** no.
- **Weight:** central. Exact counterexamples, closed formulas and limits across many studies, with prior-art collisions that remove some claims.

#### Reader of list R024: the line of argument

The audit is a filter over the other studies. For each claim it asks three things: what exactly is proved, who already had it, and what step is missing. Where it can, it shortens the proof itself: S1 by counting ranks, M14 by a rare-event family, M05 by a period-three recurrence, BR12 by identifying the vector value with Lovász theta. That shows some headlines are cheaper or older than claimed (M16, M10, the bare BR12 ratio, BR13's unrestricted value). What remains is mostly a gap between two costs: unrestricted against restricted operators (M01, BR12, BR13), one copy against two (M18, M14), or a short horizon against a longer one (D63-64, X03).

#### Reader of list R024: not read

- `Audit.md` lines 1489-2098: outside this part (parts 2-5).
- The unit's other files (for example Decisions.csv, Matrix.csv, Checks.txt, work/): not on this reading list.
- Files and public papers the audit links to: not opened.

<!-- reading list R025 -->
### research-repo/frontier-audit-20261220   (2026-12-20; date written in the text, "Scope through 20 December 2026") — part 2 of 5
- **Asks:** Which local results in programs 03, 05-08, 10-15, Bell, gauging and the D/M entries survive prior art, proof review and publication triage?
- **Shows:** Survivors by logic, with exact numbers:
  - D11: guarded crossing (x,y) to (x+y,x) when B(x,y)=1; 2^((n-2)(n-3)/2) tables look alike at first but have distinct languages; rank version Omega(nr). [ST-R025-001]
  - D09: reversible implementation iff E is inside F; minimum |X/F|. [ST-R025-003] D08 gives the copy quotient; pure transitive turns need 2^d-1 states.
  - RX10: |U| <= 2(2^m-1), equality forces two complementary subspaces and one order. [ST-R025-004]
  - D63-64: a parity query helps first at six, by p(1-2p)(1-p)^4. [ST-R025-007]
  - M01: minimum Pauli dimension 2^(r/2); examples (4, infinity) and (4, 8). [ST-R025-008]
  - V3-091/082: F=1+eta^2 up to 2 sqrt 2; onsets delta^2/384 and delta^2/784.
  - I4: linear readings at least D_O+D_I+3. S7: closure forces fiberwise affine maps (converse gives the one-circuit exception).
  - D18: six measurements give constants 3 and 6; the audit identifies the map as sqrt 6 times the complex symmetric square.
  - D39: five-dimensional threshold 3-4 sqrt3/3. D56: n+1 vertices iff a Hadamard matrix of order n+1.
  - D51: d^2 >= 4^n(1-8n sum delta_k). D15: 235-vertex graph, two cycles of period 48.
- **Status:** written proof. A prior-art audit of local results; some short derivations of its own; Lean not built. [ST-R025-002]
- **Takes as supplied:** Each result's own model: command menus, gates, readouts. RX10 takes a reusable parent sign and a split quadratic type. [ST-R025-005]
- **Does not show:** No exhaustive priority; Lean and fixtures mostly not rerun. D11 block compression is a conjecture; its family and bounds are written, not Lean. [ST-R025-002]
- **Negative and corrected:** M16's main theorem is superseded by Haug (22 September 2026) [ST-R025-006]; the 24-cell threshold (M10) and M15's general zesting lift have earlier proofs; six-measurement existence (D18) is known; Program 15 angular results mostly fall to prior work; D30 has zero valid physical blind trials.
- **Builds on:** The local studies it cites (Grand-Synthesis, Grand-Return, Grand-Recovery, Foundation, forced-29078, fourth-moment-all-n, minimum-recovery/adaptive, obelisk-v6/v7 packages), checked against outside literature. field/01-12-15 repeat the Audit.md text with added scores.
- **Links:** 9, 11, 10, 7, 8, 6, 4, 14, 15
- **Open step:** yes. D11 and D15 bear on which interaction is admitted: D11 by the guard B(x,y)=1 with quadratic state needed to predict it; D15 executes only when the eligible menu is a singleton, in a programmed starting graph.
- **Weight:** supporting. Sorts many results and sharpens several (D09, D18, M16), but mostly referees proofs made elsewhere.

#### Reader of list R025: the line of argument

The audit is a filter, not a new chain. Its strongest thread is about exact state under later questions. D09 says when a finite action can be made reversible: the reflected closure must sit inside future equivalence. D08 applies this to symplectic turns where some turns erase. D11 keeps the same symplectic geometry but observes only whether a crossing is allowed, and shows that predicting permission needs about quadratically many bits. S7, S8, I4 and F1 ask the same question for continuous systems: what summary closes, and how large it must be. The audit's own roadmap says to join programs 10 and 11 into one predictive-memory paper. A second thread is signed binary geometry: RX09-RX20 and D62/D03 on return, erasure and line counts. The rest (M01, V3, D39, D63-64, gauging) stand alone. Several headline claims shrink once prior work is credited.

#### Reader of list R025: not read

Nothing on the reading list was skipped. Audit.md lines 1-1488 (other parts; the file ends at about line 2098), the other field files, CSVs, index.html and work/ are outside this part.

<!-- reading list R026 -->
### research-repo/frontier-audit-20261220   (2026-12-20; date written in the text; part 3 of 5)
- **Asks:** Which local results are new, correct and publishable against public literature through 20 December 2026? Also holds a binary constraint-system paper draft.
- **Shows:** Main results in this slice:
  - S1 (output-only channel simulation): r_N(n,e)=ceil((1-e)d^n/k^n), R=[log2 d - log2 k]+. At d=k=2 capacity is 1 and R=0, against Conjecture 33 (Q<=R). [ST-R026-001]
  - Binary constraint systems (parity equations solved by operators): d_cent=d_Pauli always. F (27 variables, 19 equations) has dimensions 4 and 8; H (24, 18) has 4 and infinity. A 1201k-variable family has 64^k against 128^k. Up to seven equations there is no gap, dimension <=256. [ST-R026-002] [ST-R026-003]
  - BR13: at p=1/5 the unrestricted optimum is 16/25; the flat-affine optimum is 13148/78125. [ST-R026-004]
  - M18: for 0<alpha<1/2 every optimal two-copy reference is NPT (entangled); at alpha=1/3 the cubes are 5/12, 3/16, gain 27/25. [ST-R026-005]
  - MS149: self-dual CSS codes [[66,6,4]], [[318,6,>=6]], [[325,7,3]], [[2478,8,>=3]]. [ST-R026-006]
  - MS153: six-mode convolution purity nu2>=23/128, equality exactly on the cat-state orbit.
  - BR12: exact incident-graph theta 1-D/tau_r, tending to 9.
  - M05 (derived in the audit): AND cost L - 1[L=1 mod 3] for total input; L-1-1[L=0 mod 3] with one total loop.
  - M04: 9<=J1(HC4)<=14 (the manuscript still says 15).
  - C65: 1/A+1/B>=4; at s=3/4 the error radius is at least lambda(8-sqrt61)/24.
  - M16's pure-state theorem is superseded by Haug (22 September 2026). [ST-R026-007]
- **Status:** written proof. Mixed: literature audit with some own proofs; other claims reported from manuscripts, receipts. [ST-R026-008]
- **Takes as supplied:** Local manuscripts, saved Lean files and finite receipts, and public sources found by search. Each theorem keeps its own model (for example calibrated reports, output-only error).
- **Does not show:** No Lean rebuild or replay of old fixtures; no priority beyond searched sources; finite checks do not establish physical reductions. Binary-system bounds 10<=Vmin<=24, 8<=Emin<=18 are not known sharp; the 12-variable bound is a conjecture. [ST-R026-008]
- **Builds on:** Manuscripts M01-M18, MS145-MS153, BR01-BR13, theory items C65/C76/C77, X01-X03, D-series notes; earlier inventory obelisk-results-20261220.
- **Links:** 14, 10, 9, 8, 15, 4
- **Open step:** yes. The roadmap proposes, as future work, to define which continuations are legal, what must be forecast, and whether a failed request is observed (work/back.md).
- **Weight:** central. Exact dimension theorems, a counterexample to a named conjecture and several sharp optima; also records which claims fall.

Corrections and collisions recorded in this slice:
- field/Bell.md ranks M16 highest priority and found no later proof. field/Rigidity.md and work/back.md then record Haug's earlier classification. The later reading should be used.
- Bell.md also finds M16's support definition wrong (psi tensor psi* forces b(0)=2^-n, contradicting its c=1 witness).
- X01: a cubic-row error invalidates 233 of 283 saved dual lists; the inequality stays open.
- M10's threshold 1/2 and M15's general zesting lift have public predecessors; MS147 is superseded.

#### Reader of list R026: the line of argument

This slice is a referee layer over earlier local work. Field notes test each manuscript against public sources and recheck key steps; work/*-formulation.md files fix the claims before searching; work/back.md turns the findings into decisions. Side.md, Cube.md and Extra.md add arguments of their own. What survives is a set of separate sharp results: exact dimensions and ranks, exact optima with fixed statistics, and counterexamples. Several headline claims shrink to narrower deltas (M16, M10, M13, M15, MS147). The binary constraint-system draft is self-contained: central solutions equal Pauli solutions, general operators can be exponentially smaller, and seven equations admit no gap. The audit proposes, but does not prove, a common model joining memory, legal continuations and physical observables.

#### Reader of list R026: not read

Every file in the reading list was read in full. Not on this part's list, so not read: the other field notes (01.md to 12-15.md), part-seven.tex, part-poly.tex, bib.tex, the other work files (scripts, HTML, PDFs, tables) and the CSV and check files. The proofs of the seven-equation ceiling and the exponential gap are therefore known here only from the draft's introduction and formal-verification section.

<!-- reading list R027 -->
### research-repo/frontier-audit-20261220 (part 4 of 5)   (2026-12-20; from the folder code 20261220, no date in the texts)
This is a part: 10 program sheets and papers from the 20 December research repository. They are four papers: seven-equation dimension gap, C76 Borromean gauging (plus a removed note), even Clifford contractions, and 2-adic Walsh complexity.

- **Asks:** How large must an operator solution of a binary constraint system with few equations be? What else follows by exact counting: a cocycle on Q8 x C2, Clifford norm constants, AND-gate lower bounds?
- **Shows:** Systems with at most seven equations and a finite-dimensional solution have least dimension at most 256, equal to the least Pauli dimension; at most six equations gives at most 8; 256 is reached by a 22-variable, 7-equation system. [ST-R027-001, ST-R027-002] A 4-cocycle on Q8 x C2 pairs to -3/2 with a closed 44-term chain, so it is nontrivial. [ST-R027-004] Even Clifford algebras have sharp contraction constants 3^(-1/4) and 2^(-1/4). [ST-R027-005] The four-vertex cycle parity needs at least nine AND gates. [ST-R027-006]
- **Main results by code and exact numbers:**
  - s-thm:main (part-seven.tex): at most 7 equations: du = dP <= 256; at most 6 equations: <= 8; so any gap du < dP needs at least 8 equations. [ST-R027-001]
  - s-lem:short: a shortest odd dependency has at least 5 equations; the proof is by planar graph systems and the crossing rule (s-lem:crossing).
  - s-thm:witness: S* with variables 1..22 and 7 equations; du = dP = 256; linear system for 231 pair bits has exactly one solution, of rank 16, so dimension at least 2^8; signs 0,0,0,0,1,1,1. [ST-R027-002]
  - s-prop:sevsharp: octahedron with 12 edges and 8 face variables H_t; du = dP = 128; face vectors have rank 7 (2^7). Case bounds: m=7 gives 128 (s-thm:imported7); m=6 without private variable 16 (s-thm:sixsplit); m=6 with private variable 4 or 8 (s-thm:imported6); m=5 plus two: 8, 64, 256 (s-prop:twopriv, s-prop:onepriv, s-thm:fivetwo).
  - c76 (c76-borromean-gauging.tex): omega(g,h,k,l) = (1/2) x(g)x(h)y(k)alpha(l); Theorem nontrivial: pairing -3/2 with a chain of length 44 (11 terms times 4 slots); thm:proper: coboundary on all 18 proper subgroups (19 subgroups in all); thm:two: all double slants are coboundaries, 160 commuting ordered pairs; thm:trace: Borromean spin +1 trace is +8 untwisted and -8 twisted. [ST-R027-004]
  - Clifford (even-clifford-harper.tex): Theorem A, multipliers 3^(-1/4) (2 to 4), 2^(-1/4) (2 to 3 and 3/2 to 2), sharp [ST-R027-005]; Theorem B: overlap S <= min{2rs, rs+r+s}, and tau(P N(P)) >= p log2(1/p) when R <= 8 or p >= 1/8; B(1..8) = 0,2,4,8,11,15,19,24 with 2^11<5^5, 2^15<6^6, 2^19<7^7; Theorem C: entropy rate 8/(3 ln 2) < 5120/1327 < 4 for all n, and rate 4 (sharp) for n <= 8 by a computer certificate.
  - HC4 (part-hc4.tex): f-thm:hc4: 9 <= J1(HC4) <= 15, J2(HC4) >= 8; all 4096 Walsh coefficients have 2-adic valuation 4; f-thm:noeight by a dimension count (radical dimension 6 > 16 - 12 = 4); second proof by rank 30 > 28. [ST-R027-006]
  - HC5 (part-hc5.tex): h-thm:sixteen: J1(HC5) >= 16, J2(HC5) >= 15; all 2^20 coefficients have valuation exactly 5 (162 distinct values, range -13024 to 472928); counting inequality fails for every u in 0..10 on the 2^14 radical directions. [ST-R027-007]
  - Theory (part-theory.tex): t-thm:expansion: 2^s W_f(t) = 2^n sum_m 2^|m| L_m(t); hence 2^(n-s) divides every W_f(t) when s <= n and J1(f) >= n - min v2(W_f(t)); t-prop:digits gives D = (-1)^delta + 4H mod 8.
  - Width (part-width.tex): quadratics J_w(f) = k - floor((w-1)/2) for 1 <= w < 2k; F_m = sum a_i b_i c_i: J_w(F_m) = 2m - floor(2(w-1)/3) for 1 <= w <= 3m-2, J_{3m-1} = 1, J_{3m} = 0; J1(F_m) = 2m. [ST-R027-008]
- **Status:** written proof, with finite checks by a program, reported. Seven-equation branches: written arguments plus certificates, each re-run by a second program. [ST-R027-003] HC4 and the width curve: written proofs, with exhaustive checks. HC5: written reduction plus exhaustive computation, done twice, not formally verified. [ST-R027-007] C76 and Clifford name Lean 4 declarations for part of their statements; the rest are written arguments or enumerations.
- **Takes as supplied:** A finite-dimensional operator solution exists (the seven-cycle odd system has none). [ST-R027-001] Circuit model in normal form (AND gates counted, XOR free). For C76, fluxes i, j, k, spin +1 and the base holonomy t are chosen labels. Certificates are taken as stated; they were not re-run here.
- **Does not show:** Not whether nine gates suffice for HC4 (open). Not a bound above the number of inputs. The Clifford rate 4 for n <= 8 depends on a certificate not in the source tree; the Harper bound for 9 <= R < d/8 is not claimed. The Borromean trace is not tied to every spacetime triple link.
- **Builds on:** Earlier sections of the same binary-LCS paper (f-sec:lcs, f-thm:E7, f-thm:arkhipov, f-lem:k33-k5, not in this part); Boyar-Peralta, Schnorr, Mirwald-Schnorr, Carlen-Lieb, Dijkgraaf-Witten as cited.
- **Links:** 14, 10, 15
- **Open step:** no.
- **Weight:** supporting. Exact, sharp counts (256 attained, 2-adic valuations 4 and 5) that bear on cost of AND steps (link 10); outside problems, not derived in the chain itself.

#### Reader of list R027: the line of argument
These papers share one method: a quantity is bounded by exact counting in a binary or two-element setting, and the bound is then shown to be tight. The seven-equation paper turns odd dependencies into planar-graph and exchange-matrix arguments, and ends with a witness whose dimension 256 meets the bound. The cycle-parity paper does the same for AND-gate cost, using the 2-adic size of Walsh coefficients, and gives 9 and 16 as lower bounds for four and five vertices. The width section gives exact straight-line curves. The Clifford paper gets sharp constants from sign bookkeeping. The cocycle paper separates a class that no proper subgroup sees. Each states its own status and its own limits; none was rebuilt here.

#### Reader of list R027: not read
All files on the list were read in full. Not read: part-formal.tex and bib.tex (named by hc4-walsh-complexity.tex with \input but not on the list), and earlier parts of the binary-LCS paper. No Lean, program or certificate files were opened.

<!-- reading list R028 -->
### research-repo/frontier-audit-20261220 (part 5 of 5)   (2026-12-20; date written in the text of front.md, "20 December 2026", and in the folder name)
- **Asks:** This part is a set of finished papers plus the audit's pre-search notes. Where does the step from abelian, to nilpotent Q8, to perfect A5 change what programs and relaxations can see? Related: quadric supersaturation, noisy-parity Wyner information, Pauli-shell gaps, and quantum-memory horizons.
- **Shows:** (1) holonomy-cut: Q8 single-wire programs have degree at most (2,1,1), so no AND3 or AND5, while A5 computes every formula; a single defect (-1 in Q8, any of 59 in A5) is unsatisfiable on every sphere S_N, satisfiable after any one face is removed, satisfiable on the torus (60/60), yet invisible to LP, integer and every modular relaxation. [ST-R028-001, ST-R028-002] (2) hyperbolic quadrics: minimum line count kT_1-k(k-1), T_1=q(q+2)/8, for 1<=k<=q/4, sharp. [ST-R028-004] (3) parity-wyner: one scalar envelope; n=3, t=0.4 gives 1.044827 bits against 1.195887 for fixed product. [ST-R028-006] (4) Pauli shells: W_2>=1/sqrt(29), G_2<=(3/r)^(1/4). [ST-R028-008] (5) public readout: stabilizer ceiling 13148/78125 against 929987528063646/62500000^2. [ST-R028-007] (6) hexagon: kernel of E_(2d+1) equals the arc-confined span, horizon exactly 2d+1 (Forks-monitored-quantum-memory.tex, lines 31-34, not quoted). (7) carrier undercut: M_4 costs h_2(1/4)=0.811278 against 1 bit, an 18.87 percent cut; balanced Tambara-Yamagami lock log_2 h (Forks-part files, not quoted).
- **Status:** mixed: kernel-checked by the study's own account for named Lean declarations in each paper; written proof and finite check by a program, reported, for the rest. holonomy-cut itself says "computations, not kernel theorems" for the staircase and synthesis. [ST-R028-003]
- **Takes as supplied:** Lean 4.36.0 with Mathlib; the A5 and Q8 tables by exhaustive evaluation; finite counts (576 Latin squares, 20 surfaces, 20 formulas) by program; each paper's published prior results (Barrington, Goldmann-Russell, Wyner). [ST-R028-003]
- **Does not show:** Quadric bound for k above q/4 is open, and fails at (m,k)=(2,3). [ST-R028-005] The Wyner paper's bound on auxiliary size and equality cases are written, not checked. The 2d+1 horizon needs a spectral-splitting assumption (simple spectrum as the example). The Pauli-shell weight-two to higher-weight passage is written only.
- **Builds on:** Barrington 1989; Goldmann-Russell 2002; Schnorr and Mirwald-Schnorr multiplicative complexity; Wyner 1975; Lean modules ObeliskV6 (Analysis.Information.*), QB, RecordFuture, Collapse, Cube. The work/ notes (brief.md, front.md and the *-formulation files) are the referee brief and claim statements fixed before the web search.
- **Links:** 10 (paid steps, AND count, P against NP), 7 (a test that separates records), 3 (XOR versus AND), 8, 9, 15 (Pauli and quantum memory); main 10.
- **Open step:** no.
- **Weight:** supporting. Exact bounds and counterexamples (Q8 degree ceiling versus A5 compiler; sharp quadric minimum; Wyner envelope) are real mathematics, but they sit beside the chain, not on it. The formulation notes are routine.

#### Reader of list R028: the line of argument
This part holds finished papers, not exploratory studies. holonomy-cut is the one that joins the chain. Its story is the same cut the chain makes between XOR and AND: abelian and Q8 data stay inside degree two, so AND needs a perfect group. Q8 programs never reach AND3; A5 compiles every formula; holonomy defects invisible to every abelian relaxation become unsatisfiable only when the whole sphere is checked at once. Its own two-column table sets P (Q8 closed-surface holonomy, written procedure) against NP-completeness (3-CNF in unrestricted A5). The other papers (hyperbolic quadrics, noisy parity, Pauli shells, stabilizer ceiling, hexagon horizon, carrier undercut) share the style: a sharp constant, a matching construction, a Lean statement. They are outside problems where the Obelisk method (strip one thing, test, collide, repair) is applied; none depends on the other. The audit's claim and scoring notes only record what was asserted before search.

#### Reader of list R028: not read
Every file on the list was read in full. Parity-wyner-isit.tex was read as a diff against parity-wyner.tex: identical except the document class line and three \clearpage lines. Not on this list and not opened: the other Forks parts (ceiling, collapse, pair), the other branch papers (binary-lcs, c76, even-clifford, hc4), the *.csv, *.py, *.html and *.log files of the audit, and the field/ notes (they belong to other parts or are program files).

<!-- reading list R029 -->
### research-repo/frontier-closure-20261220   (2026-12-20; date written in the text. Part 1 of 2)
- **Asks:** Which claims of seven quantum and information-theory dossiers (B03a, S1, 01, S10, B03b, S2, B03c) survive a third audit, and can any be strengthened?
- **Shows:** B03a (qubit permutations doing every logical CNOT): weight and degree ≤8, distance Ω(n^{1-η}); weight 5 gives log2 n=k²/2+O(k). One-logical-qubit codes, d=Θ(N/log N). S1: APW Conjecture 33 (Q≤R) false; d=k=2 gives R=0, Q=1. 01 noisy parity: alphabet 1, 1+2^{n-1}, 2^{n-1}. S10 minimum 23/128. B03b: minimum length cND (2d≤W<3d), dN (W≥3d), if R>M. B03c: one length-15 code (orbits 56, 168; images 168, 7). [ST-R029-001, ST-R029-002, ST-R029-003, ST-R029-004, ST-R029-005]
- **Status:** written proof. Plus finite program checks; Lean only for named declarations; nobody here rebuilt it. [ST-R029-008]
- **Takes as supplied:** Published theorems as inputs, e.g. Panteleev–Kalachev Theorem 1 and Hsieh–Li–Lin Theorem 5.1; gauging credited to Williamson–Yoder. [ST-R029-007]
- **Does not show:** No linear distance, no optimal tradeoff, no priority. No mixed-state S10 result. S2 exact PPT optimum and the general S1 coherent-information conjecture stay open. [ST-R029-001]
- **Builds on:** frontier-second-pass-20261220 (50-row comparison); the phantom-code project (TRADEOFF.md, sharp/POST.md, POST.md); Obelisk-Von-19Dec notes (Side-channels.md, N12-global.md); parity-wyner.tex; paper-09 Rényi draft; apw.txt (Atif–Pradhan–Winter text, the source S1 attacks).
- **Links:** 14, 15, 10
- **Open step:** no.
- **Weight:** central. It closes exact questions, refutes a stated conjecture, strengthens a bound and finds false lemmas.

Results in this part, by code:
- B03a, the stronger theorem: k=Θ(√log n); every distance exponent below 1−c²/2 when k/√log2 n→c∈(0,√2). The earlier exponent 2/3−ε (B03a.md) is superseded inside the unit. A 1,274-qubit test removed 252 Z rows, ranks 392 and 879 kept.
- S1 further law (Audit.md): at √n·t_n→c, the rank rate is [log2 d − H_k(q_e)]+, so it depends on the fixed error e.
- S10: 128ν2−23 ≥ (3/2)‖Γ‖² + (29/48)‖Γ‖⁴, with 78 Laurent terms matched.
- S2: every unrestricted optimum in the two-copy example is NPT for 0<α<1/2; 25/144 ≤ PPT optimum < 3/16. An extra factor 2 is deleted from the manuscript.
- Archive and Lean (Integrity.md): two helper lemmas are false as stated (masks 368/804 stated, 337/773 checked), with counterexamples. The historical two-qubit Clifford lookup theorem (depth at most 18) is salvaged through an equivalence with a 16-bit table, 11,520 keys, 0 discrepancies. October 13 handoff files are not recovered. [ST-R029-006]

#### Reader of list R029: the line of argument

This unit is an audit, not one theorem. Decisions.md ranks seven results. Freeze.md, FreezeReview.md and HLL.md share one move for B03a: fix all but one logical qubit of an almost-linear-distance code, and put the symmetry only in the outer classical factor. That replaces the exponent in B03a.md. B03bc.md checks B03b and B03c separately. Integrity.md limits what the Lean checks cover: two auxiliary lemmas are false, while the main lookup theorem survives by another route. Audit.md is the combined reading edition of these reports, plus the S1, noisy-parity, S10 and S2 audits. apw.txt is the outside paper whose Conjecture 33 S1 contradicts. The small text files are program outputs and receipts.

#### Reader of list R029: not read

All files in the reading list were read in full. Not opened because not listed: the program, Lean, log, JSON, CSV and packet files in the folder, and the separate S1.md, Parity.md and Quantum.md (their text appears inside Audit.md).

<!-- reading list R030 -->
### research-repo/frontier-closure-20261220   (2026-12-20; written in Quantum.md, matching the folder name; part 2 of 2)
- **Asks:** Which claimed quantum-information and information-theory results survive a proof audit, and how sharp are they?
- **Shows:**
  - S1: Atif–Pradhan–Winter Conjecture 33 (Q ≤ R) is false; d=k=2 gives R=0, Q=1. With identity main channel and √n·t_n→c, rate is [log2 d − H_k(q_e)]_+. [ST-R030-001, ST-R030-002]
  - 01 noisy parity: formula holds for every n≥2, |λ|≤1. Minimum optimizing support: 1 at t=0; 1+2^{n−1} for n≥3, 0<t<z_n; else 2^{n−1}. [ST-R030-003, ST-R030-004]
  - S10: minimum purity 23/128, maximum magic entropy ln(128/23); 128ν2−23 ≥ (3/2)‖Γ‖²+(29/48)‖Γ‖⁴. [ST-R030-005]
  - S2: every optimal two-copy reference is NPT for 0<α<1/2; 25/144 ≤ Q_PPT,2^3 < 3/16; k-slot constant C_k=1+kr. [ST-R030-006, ST-R030-007]
- **Status:** written proof. Audit arguments with exact finite checks; no Lean replay or rebuild. [ST-R030-008]
- **Takes as supplied:** The source definitions (APW Definitions 27–30), the audited manuscripts, and cited published theorems; strong-converse papers' proofs not independently verified. [ST-R030-002]
- **Does not show:** Priority. General fibre-minimized coherent information conjecture stays open. S10 covers no mixed parity or seven modes. PPT optimum undetermined. No whole-paper formal proof. [ST-R030-008]
- **Builds on:** Side-channels.md; U04 Theorems 1 and 19; parity-wyner.tex and ParityWynerTangent.lean; N12-global.md and ExactFiniteNOptima.lean; the 19 December Rényi manuscript; Audit.md in the same folder.
- **Links:** 14, 8, 15
- **Open step:** no.
- **Weight:** central. A conjecture closed by a two-qubit counterexample, and three exact optima with equality cases.

The rest of this part is raw output, not mathematics of its own. mount-hits.txt is 880 file paths on mounted drives, 760 of them containing "hermes". oct-targets.txt is 550 text hits, each a 10-character key and a snippet, mostly naming two 13 October reconciliation archives. quantum-test.txt (78 Laurent terms, purity 23/128) and shell.txt (120 total variation cases) support S10 and S1. torus.txt (cycle ranks 41 to 3009) and B03c_run/stdout.txt (orbit sizes 56 and 168) support results audited in Audit.md. Validation.txt reports 976 math items, 169 links, no errors, and a clean Lean chain. sizes.txt (12 hashes with byte sizes) and tables.txt are not explained by any text I searched.

#### Reader of list R030: the line of argument

This part is an audit layer over earlier papers. It keeps a narrower, exact core of each. S1 turns a rank question into a counterexample: a discarded input can purify any target, so resolvability drops while capacity does not. The same sector method then gives a fixed-error curve at the critical scale. The noisy parity, S10 and S2 results share one shape: an exact optimum, every optimizer classified, and an explicit limit on what follows. They do not depend on each other. Their checks are the small output files. The two large text files are search logs and add nothing to the argument.

#### Reader of list R030: not read

- Every file on the list was read in full.
- Not on this list, so not read in full: Audit.md (first 50 lines and searched lines only), Decisions.md, B03a.md, B03bc.md, Freeze.md, FreezeReview.md, HLL.md, Integrity.md (searched or not opened), and the program, Lean, log and data files.

<!-- reading list R031 -->
### research-repo/frontier-second-pass-20261220   (2026-12-20; date written in the text) — part 1 of 3, Audit.md lines 1 to 1838
- **Asks:** Which of 50 candidate results survive prior-art and proof checks, and in what order should they be released?
- **Shows:** A ranked audit. The results that matter most by logic and mathematics:
  - S1: partial-trace channel (keep d, discard k), error e<1: minimum input rank max{1, ceil((1-e)d^n/k^n)}; rate [log2(d/k)]_+. At d=k=2 capacity is 1 and rate 0, against Conjecture 33 as printed. [ST-R031-001]
  - D11: for any alternating binary form, the minimal predictive state is the merged intervals and the form inside each. Seven slots: 1,771,437 states among 2,097,152 tables. [ST-R031-003]
  - CUT: odd girth g: row sets equal on every cut differ by at least 2^{g-1}, equality only for a parity switch on a shortest odd cycle. On K11 all 165 triangle parities stay free. [ST-R031-004]
  - B03a: CSS codes, check and qubit weight at most 9, d=Omega(n^{2/3-eps}), k=Theta(sqrt(log n)), eps<1/6. [ST-R031-002]
  - B03b: k>=7, under stated arithmetic conditions, minimum length exactly 3cL (2d<=W<3d) or dN (W>=3d); N=2^k-1, c=ceil(d/2), L=N(2^{k-1}-1)/3. [ST-R031-005]
  - M18: for 0<alpha<1/2, every optimal two-copy reference of one bit-qutrit law is entangled (negative partial transpose); gain 27/25 at alpha=1/3.
  - D10: smallest closed reversible carrier through depth T is 1+T+ceil(T/2); 85 at T=56.
  - M08: Wyner information of n-bit noisy parity as a lower convex envelope, interior transition for n>=3.
  - JET: an explicit four-mode curve with [X,K(X)]=0 refutes a broad "no such stationary branch" claim.
  - Negative: nine-mode certificate loses 240 of 283 multiplier lists [ST-R031-008]; MS149 existence was already public (Kornstein, 29 October); two Observatory counts are known results.
- **Status:** written proof. Editorial audit; written proofs, finite checks; 22 listed Lean companions reported compiling. [ST-R031-007]
- **Takes as supplied:** Each result's own model (D11: named positions, a fixed swap-and-add move, one reply bit); cited published theorems, such as weight reduction for B03a. [ST-R031-003]
- **Does not show:** First discovery; the 10,225 register rows were not refereed; nine-mode entropy and constant-one inequalities stay open; a finite check does not establish a physical reduction. [ST-R031-007]
- **Builds on:** first edition frontier-audit-20261220; obelisk-results-20261220; obelisk-paper-discovery-20261220; obl-settlement-20261220 (Settlement, contacts/Theorem, foundations); fourth-moment-all-n; Observatory-01a289a3; native-formation-3e80; regeneration-285a9; Pass62; grand-synthesis-1218-d; open-probs drafts.
- **Links:** 14, 9, 7, 8, 11, 10, 12, 13
- **Open step:** yes. It relays that a comparison can leave several continuations admissible, and a transition is forced only when added admission, selection or preservation conditions exclude the alternatives. [ST-R031-006]
- **Weight:** central. Exact minimal states, sharp bounds and counterexamples, plus corrections that remove claims; proofs not rebuilt here.

#### Reader of list R031: the line of argument
The audit sorts many separate results by what survives. The thread that meets the chain is one test asked repeatedly: what a record fixes. CUT shows that all cut records can agree while 165 triangle facts vary. D11 and D10 give the exact state or carrier needed to answer all later requests (D11) or all requests to depth T (D10). B03a and B03b price a symmetry (full logical action) in check weight and length. S1 and M18 separate what one output needs from what a reference or a joint copy needs. Its closing architectural note says prediction alone does not force the next move; an extra condition must.

#### Reader of list R031: not read
- Audit.md lines 1839 to 2959: outside this part (parts 2 and 3).
- The other 34 unique-text files of the unit (Matrix.csv, work/ notes and the rest): not on this part's list.
- The 16 exact copies: left out by the list.
- Files the audit links to (proofs, papers, drafts, Lean, scripts): not opened.

<!-- reading list R032 -->
### research-repo/frontier-second-pass-20261220   (2026-12-20; date written in the study's text)
- **Asks:** Part 2 of 3 (Audit.md lines 1839-2960, Coverage, Validation). Which local results survive comparison with prior work and proof review, and in what order should they be released?
- **Shows:**
  - D11, guarded crossing (x,y) to (x+y,x) only when B(x,y)=1: exact state is s+W(s)^⊥; 2^((n-2)(n-3)/2) tables share one opening trace yet differ; the full record is n(n-1)/2 bits. [ST-R032-001]
  - D09: a permutation or unitary implementation exists iff E⊆F (E: least equivalence preserved and reflected by actions; F: same future answers); minimum size |X/F|. D08 uses it: 2^d-1 states under pure turns and transitivity. [ST-R032-003]
  - 07: adding query x⊕y changes nothing through horizon five; at six it cuts minimax risk by p(1-2p)(1-p)^4. [ST-R032-005]
  - MS153: six-mode convolution purity ≥23/128; even-parity equality is exactly the Spin(12) cat orbit. The cat value and orbit were already known. [ST-R032-006]
  - D18: ⟨LF(v),LF(w)⟩=6Re(⟨z_v,z_w⟩²), so six measurements are √6 times a complex symmetric square; bounds 3D and 6D. [ST-R032-007]
  - Also: M05 AND cost L-1[L≡1 mod 3] (total input), L-1-1[L≡0 mod 3] (one loop); I4 distance bound D_O+D_I+3; D50 forces 2^n to divide d; D39 threshold 3-4√3/3; F_q=1+η² for η≤2√2; M14 ratio Δ/D_α→∞.
- **Status:** written proof. A referee audit: mixed statuses per result, some new short derivations; no Lean build. [ST-R032-007]
- **Takes as supplied:** The local proofs, Lean files, saved receipts and certificates, mostly read, not replayed; public searches as bounds on priority. D15 inherits a global unique-menu decision and programmed graph. [ST-R032-004]
- **Does not show:** No global novelty or exhaustive search. No spontaneous controller forms in D15. Transitions are forced only under added admission, selection or preservation conditions. [ST-R032-002] [ST-R032-004]
  - Corrections and losses it records: M16's main theorem was already proved by Haug [ST-R032-008]. X01: a bad cubic row voids 233 of 283 saved dual lists (later 240); scalar moments alone cannot certify the sharp claim. A literal rank-24 claim for every projection in Cl_18 has a counterexample (p=3/64). The supersaturation paper understates its own proven range (all k≤q/2 for q≥16).
- **Builds on:** Local studies and manuscripts D08, D09, D11, D15, D18, D23, D36, D39, D50-D52, D62-D64, M01-M18, MS153, RX01-RX21, V3 series, C65, C77; the first pass frontier-audit-20261220.
- **Links:** 11, 9, 7, 10, 14, 8, 15
- **Open step:** yes. It says a comparison leaves several continuations admissible, and a transition is forced only when added admission, selection or preservation conditions exclude the alternatives [ST-R032-002]; D15 gets one actor only by a global singleton rule and programmed start [ST-R032-004].
- **Weight:** supporting. An audit, not a source; it pins exact statements, collisions, repairs and two chain-relevant criteria (D09, D11).

#### Reader of list R032: the line of argument

This slice is a referee pass. Each entry states a local result exactly, finds the closest prior work, and says what is left. Three strands bear on the chain. First, prediction and execution: D09 says when a finite forecast can be run reversibly; D08 applies it; D11 shows that observing only permission can require the whole hidden table. The proposed architecture paper joins these with exact predictive closure (S7, S8, I4). Second, the open step: comparison alone does not force a transition, and D15 regenerates admission only from a programmed start and a global one-choice rule. Third, outside problems: several exact bounds survive, while some headline claims turn out classical or already proved (M16, six measurements in D18, parts of M10, M15, RX01). The Validation file reports 2227 math items with 0 errors and 1360 links with 0 bad; those are document checks, not proof checks.

#### Reader of list R032: not read

- Audit.md lines 1-1838: parts of this unit outside my list (part 1).
- The other files of the 35 in the unit not named in my list: assigned to other parts.
- Linked proofs, Lean files, scripts and receipts cited in the audit: not in my reading list; none opened.

<!-- reading list R033 -->
### research-repo/frontier-second-pass-20261220   (2026-12-20; date written in notes/front2.md; this card is part 3 of 3)
- **Asks:** A second audit of the research: which outside-problem results were missed, which already have public priority, which proofs fail on rechecking, and what source material can be recovered?
- **Shows:** (B03) binary CSS phantom codes, check weight and qubit degree at most 9, d=Ω(n^{2/3-ε}), k=Θ(√log n); exact fixed-distance length M=3cL or dN. Odd girth g: all-cut twins differ by ≥2^{g-1} rows. Reversible carrier 1+T+⌈T/2⌉. Guarded transvections: exact predictive state; 1,771,437 of 2,097,152 (n=7). S1: rank ⌈(1-e)d^n/k^n⌉ refutes APW Conjecture 33. Nine-mode: 240 of 283 certificates fail. MS149 priority lost to Kornstein. [ST-R033-001, -003, -004, -005, -006, -007]
- **Status:** written proof. Mostly written arguments and reported program checks; also negative results and a priority retraction. [ST-R033-002, -007]
- **Takes as supplied:** A published weight-reduction theorem (Hsieh–Li–Lin) for the phantom family; arithmetic size conditions for the exact length; named ordered positions and a binary alternating form for guarded transvections. [ST-R033-002, -003, -006]
- **Does not show:** No efficient generation of the phantom codes; the stationary counterexample leaves the constant-one entropy inequality open; failing multipliers give no counterexample; literature searches do not establish absolute priority. [ST-R033-002, -007, -008]
- **Builds on:** obl-settlement-20261220 (Settlement, contacts, EndpointSpan, AdjacentQuotient); Observatory-01a289a3; native-formation-3e80; regeneration-285a9; continuation-readout; house-29203; fourth-moment-all-n; open-probs drafts; Pass62; the first audit.
- **Links:** 14, 7, 9, 8, 10, 15
- **Open step:** no. Request words, preparations and rules are supplied; nothing here says which interaction occurs next or who acts.
- **Weight:** central. Exact characterisations (odd girth, predictive state, carrier size, code length) plus counterexamples that close routes.

Main results by logic and mathematics, with codes and numbers (all statuses in the notes' own terms):

1. **Guard (D11), guarded adjacent transvections** (Guard.md). Any alternating binary form on n ordered vectors, degenerate allowed. Merge adjacent intervals while their cross pairing is nonzero. Two preparations answer every request word alike exactly when the final cuts and the form inside each interval agree. Free dimension D=Σ_{j>i+1} a_i a_j. The note names the endpoint induction (in the settlement study) as the step to referee. Independent checks up to n=6; recurrence through 10. [ST-R033-006]
2. **Shortest odd cycle** (Emergence.md §2). Finite graph, odd girth g, binary edge-labelled rows: distinct row sets with equal histograms on every cut differ by at least 2^{g-1} removed and inserted rows each; equality exactly for a parity switch on the cube of a shortest odd cycle. For K_11 all 165 triangle parities are free at multiplicity 1320; for n≥12 an existence bound T·2^{n+3}, T=C(n,3). Written proofs. [ST-R033-004]
3. **B03 phantom codes** (Problems.md). Check weight and degree at most 9, d=Ω_ε(n^{2/3-ε}), k=Θ_ε(√log n), 0<ε<1/6; answers the order of growth in Mao–Sun–Zhang Problem 6.2. Length 539 example: weight five, k=3, sector distances (28,6). Finite checks do not replace the asymptotic proof. [ST-R033-001, -002]
4. **Exact fixed-distance phantom length** (Problems.md). Minimum length exactly M=3cL for 2d≤W<3d, dN for W≥3d, with N=2^k−1, L=ND/3, D=2^{k−1}−1, c=⌈d/2⌉, under R>M and 2^{k−1}≥d. [ST-R033-003]
5. **D10 reversible carrier** (Emergence.md §3). Exact minimum through depth T is 1+T+⌈T/2⌉ (85 at T=56); written argument, permutations checked for horizons 1–60.
6. **D71 ladder** (Emergence.md §4). Equal erasure masks survive; unequal ones reach vacuum at 2L+2+min(x,y). Row types at horizon H: min(2^L, 1+max(0,H−2L−1)). Forever-survival of equal masks rests on the written proof.
7. **S1 output rank** (Priority.md). For Tr_K⊗id_d, r_N(n,e)=⌈(1−e)d^n/k^n⌉, so R=[log d−log k]_+ while Q=log d; at d=k=2 this refutes APW Conjecture 33 as printed. [ST-R033-005]
8. **Nine-mode entropy** (Integrity.md). Correcting two rows invalidates 240 of 283 multiplier lists (first count 233; new failures 24, 25, 74, 92, 272, 277, 281). 43 passes prove no entropy case. [ST-R033-007]
9. **Clifford stationary branch** (Delta.md, Stationarity.md). Eight Majoranas, A=Z_1+4Z_2+2Z_3+3Z_4: an analytic curve with [X,K(X)]=0 and nonzero hopping refutes the wider no-bifurcation claim; rational witness X_xy=39/16, K_xx=K_yy=66625/256. [ST-R033-008]

Other items: B09 CSS check weight threshold 2^t and (2^t,3) obstruction; B05 Kramers–Wannier positive-sum classification by odd divisors of L; B08 degradability certificate in dimensions (2,3,3); B04 SIC exclusion at d=12 with a two-qubit Pauli factor; binary pure-state information cost R_g(d); least write count Σ_{k=1}^w min(⌈2^{k−1}/2⌉, w−k+1) for period 2^w; M08 parity Wyner transition a_n atanh a_n = n f(a_n), where Indexes.md finds a published weaker bound C_W≥(n−1)f(λ); two exact counts in the Observatory and seed studies already published (Gheorghiciuc; Špitalský). M13 is a typeset paper (19 December) claiming a twisted gauging projector identity, checked in Lean by its own account. Recovery.md: the two October packet originals (C-017, C-021) stay unrecovered.

#### Reader of list R033: the line of argument

This part is an audit, not one chain. It takes earlier studies (settlement, Observatory, seed, native formation, ladder, scanner) and asks what each result is worth against the literature. The thread that matters for the Obelisk account is exact indistinguishability: which records give the same answers to every permitted request. Guarded transvections give the cleanest closed case. The odd-cycle theorem says exactly what cut views can lose. The reversible carrier and the ladder price how long memory must be kept. The two published prior counts remove novelty claims, not the constructions. The failed nine-mode certificates and the stationary branch close two shortcuts and leave the entropy inequality open. The rest is outside-problem work in quantum codes and information theory.

#### Reader of list R033: not read

- `work/delta/candidates.tsv`, `check.py`, `screen.py`, `stationarity.py`, and the other .tsv, .csv, .py, .json and log files linked from the notes: not on the reading list; programs and data.
- Empty files in `work/` (math-issues.txt, tar error logs): not on the list.
- Parts 1 and 2 of this unit, and the linked external drafts and earlier studies: outside this reading list.
- All 32 listed files were read in full.

<!-- reading list R034 -->
### research-repo/b03a-frontier-20261220   (2026-12-20; folder name and the text's "December 18–20 check")
- **Asks:** How long must a code be when every in-block CNOT (controlled NOT between logical bits) is done by permuting physical qubits, at minimum distance D and bounded check weight?
- **Shows:** Ordinary hypergraph products (HGP), fixed weight W≥5, log base two: log N = log D + max(log D, k²/2) + O_W(k). Their optimal exponent is min(1/2, 1−c²/2), where k/√log n → c. General CSS codes reach 1−c²/2. So HGP is strictly weaker for some c. Where k→∞ and kF_k=o(D), HGP length is (4+o(1))D². [ST-R034-001, ST-R034-002]
- **Status:** written proof. Lean: conditional on PK and HLL; square-root family unconditional. [ST-R034-003]
- **Takes as supplied:** Panteleev–Kalachev input codes and Hsieh–Li–Lin weight reduction (PK, HLL), outside Lean; He et al. (67) for unique active factor dimensions. [ST-R034-003]
- **Does not show:** That 1−c²/2 is optimal over all CSS codes. The HGP structural converse is a paper proof; Lean checks only its numerical consequences. No lower bound without a distance condition (counterexample at distance one). [ST-R034-004, ST-R034-005]
- **Builds on:** threshold/POST.md, next/POST.md (path study), next/distance/NEAR_LINEAR_DISTANCE.md, weight_four/REPORT.md, frontier-closure-20261220 (HLL.md, B03a.md); Mao–Sun–Zhang arXiv 2609.16542 (copy in diagnostics/mao.txt), which poses Problem 6.2.
- **Links:** 14, 10, 15.
- **Open step:** no.
- **Weight:** central. Matching upper and lower bounds, an HGP/CSS separation, and counterexample-marked limits.

### research-repo/inputs   (2026-12-20 for expanded-library.md, from its paths; deep-research-report.md not stated, it cites a 2026-12-11 archive)
- **Asks:** Which Obelisk results should be pushed next, and how many written research works does the whole collection hold?
- **Shows:** Two input documents. One inventory lists 269 entries, 159 of them manuscripts or editions. One ranks five proposed theorems, first "boundary algebra → exact memory" (target dim K = Σ n_j). It restates an archive claim: complete positivity forces the retained Pauli words to be multiplicatively closed. It also restates a map that is positive but not completely positive for d≥2. [ST-R034-006, ST-R034-007, ST-R034-010]
- **Status:** survey, no result of its own. Ranked pushes are targets; restated archive theorems are candidates. [ST-R034-008]
- **Takes as supplied:** Earlier thread archives, the live repository text, outside 2026 papers, and three parallel searches behind the inventory. [ST-R034-010]
- **Does not show:** No new proof. The graph memory formula is not kernel-checked; the inventory did no novelty audit and did not verify every proof. [ST-R034-008, ST-R034-009]
- **Builds on:** obelisk-clifford-composition-theorems.md, the 2026-12-11 thread captures, OPEN and README of the live repository, the obelisk-paper-discovery-20261220 catalogue.
- **Links:** 14, 5, 8, 9, 6, 11.
- **Open step:** no.
- **Weight:** supporting. A map of candidates; its exact claims about forgetting need checking at their sources.

### research-repo/local-paper-packages-2026-12-19   (2026-12-19; folder name and heading)
- **Asks:** Which audited results have standalone manuscript and reproduction bundles?
- **Shows:** An index of 8 LaTeX manuscript bundles (24-cell contextuality, C4 helix Paulis, fermionic multi-entropy, twisted gauging identity, Sibson chain rule, zested G-crossed, quadratic Bell rigidity, UDP/UDA obstruction), each listed with SHA256SUMS OK and a passing VERIFY run. [ST-R034-011]
- **Status:** survey, no result of its own. Index reports checks on results labelled LOCAL-VERIFIED. [ST-R034-011]
- **Takes as supplied:** The earlier cold audits and the named arXiv sources; the Lean compile runs only with RUN_LEAN=1. [ST-R034-013]
- **Does not show:** That any manuscript compiles to PDF: pdflatex was absent. It states no theorem. [ST-R034-012]
- **Builds on:** source ids em-p1, em-p2, em-p3, em-p6, em-p7, em-p8, P9, P10. The second listed file is macOS metadata with no content.
- **Links:** 14, 15.
- **Open step:** no.
- **Weight:** routine. A packaging index; the mathematics lives in the bundles.

#### Reader of list R034: the line of argument

The B03a folder extends earlier phantom-code studies (threshold, path, weight four). Its converse recovers the product grid from minimum logical words, extracts a bounded-degree graph on columns, and uses the size of GL(k,2) to force length. A cubic-graph edge count shows the flag presentation has optimal order. Separately, sparse logical fixing plus weight reduction gives general CSS codes exponents that ordinary hypergraph products cannot reach. So the cap at 1/2 belongs to the product form, not to the symmetry alone. The inputs folder is planning and inventory material. The paper-package index only records packaging.

#### Reader of list R034: not read

- `b03a-frontier-20261220/IntrinsicFive.md`: the read was interrupted when a safety classifier stopped the response, and I did not retry it. What the card says about intrinsic five rests on Report.md and Flags/IntrinsicReview.md.
- `inputs/companion-screenshot.jpg` and the other program, Lean and log files: not in the reading list.

<!-- reading list R035 -->
### research-repo/conversation   (2026-12-20 to 2026-12-21; date written in the text) — part 1 of 2
- **Asks:** What has been found across the Obelisk work, what survives attack and prior-art search, and what should be published first?
- **Shows:** Dated research threads, later entries correcting earlier ones. Main results, by code:
  - **Program 11, graph release:** D_T(G,r) = min{χ(G),r} + 2^{T+1}·τ_r(G), for T≥1 and graphs without isolated vertices; τ_r is the fewest vertices to delete to leave an r-colorable graph. Triangle at T=20: 2,097,154 states with 2 symbols, 3 with 3. [ST-R035-001]
  - **Program 11, quantum:** sharp future tests; matrix-block multiplicities m_{T,i}=1, m_{j-1,l}=max_g Σ_i m_{j,i}B^g_{il}; D=Σ_l d_{0l}m_{0,l}. Majorana graph case: D=2^{(N-o)/2-δ}. [ST-R035-003]
  - **S1:** r(n,e)=⌈(1-e)d^n/k^n⌉. At d=k=2, Q=1 and R=0, against Atif-Pradhan-Winter Conjecture 33. [ST-R035-002]
  - **B03a:** every fixed 0<ε<1: k=Θ_ε(√log n), d≥n^{1-ε}, all logical CNOTs by qubit permutation; written route with check weight 5, qubit degree 6. With c=k/√log₂n, ordinary hypergraph products have exponent exactly min(1/2, 1-c²/2); general CSS reaches 1-c²/2. [ST-R035-004]
  - **F-entropy (F03):** independent fair activation, optimal affine width d: 2-2^{1-2^{d-1}} ≤ H ≤ d, both attained. [ST-R035-005]
  - **F08:** two b-dimensional coordinate spaces meeting at 0 (2^{b+1}-1 states), output width b+1: exactly b-1 AND gates. The 63-state case: 10, 7, 6 bits cost 0, 2, 4 ANDs.
  - **F01, F02:** minimum-width detection uses exactly 2^d-1 nonzero reports; reusable records M_h=2^{dim L_h}.
  - **Others:** D50, first anticommuting return at lag n forces M_{2^n}. D64, with flip probability p, an extra parity question helps first at read six, by p(1-2p)(1-p)^4. S10, six-mode minimum purity 23/128. Program 04, transition at 2√2 with onset coefficients 1/384 and 1/784. J09-J10, records 3, 475, 11285, 22417, 23698, 23713. J11, M(h)=30F_{h-1}+16F_{h-2} for h≥3. J17, late choice of reader costs 84 bits against 67. Seven signs, nine parents, eleven factors.
- **Status:** written proof. Mixed: some Lean, some finite checks, some priority open; not rebuilt here. [ST-R035-004]
- **Takes as supplied:** Quantum memory: all initial states, fixed unitaries, sharp pulled-back tests. B03a general Lean theorem: PK and HLL inputs. Graph theorem: full selector commands. [ST-R035-003] [ST-R035-004]
- **Does not show:** No forced intervention or occurrence; no P≠NP; no optimal Problem 6.2 tradeoff (at c=1/2, between 7/8 and 1); no universal priority. [ST-R035-006] [ST-R035-008]
- **Builds on:** obelisk-results-20261220 register; December 19 manuscripts and 1-ε claim; frozen v7, v5 and v3 indexes; Mao-Sun-Zhang, Panteleev-Kalachev, Hsieh-Li-Lin; many worktree studies.
- **Links:** 9, 7, 8, 10, 11, 6, 15, 14
- **Open step:** yes. It says that a comparison alone does not force an intervention and that an admissible transformation does not force its occurrence; which command occurs stays supplied.
- **Weight:** central. Exact state-count formulas, separations and counterexamples tie memory, test, cost and reversibility together.

Negative and corrected results in this part:
- Nine-mode entropy certificate fails on 240 of 283 lists; the inequality stays open. [ST-R035-007]
- Two auxiliary Lean mask lemmas (dot10_t10z3, dot10_t10x2) are false; the optimal-cost theorem was recovered by another route.
- Prior-art collisions: self-dual CSS existence, Bell-support classification (M16), 24-cell threshold, seven-reading code. Six-reading 3D≤S≤6D is equivalent to the complex symmetric square.
- The distance-three hypergraph-product compression fails on a 1,337-qubit code. Condensation equals forgetting fails on a four-element example.
- J17's printed count 3^18·2^53 was wrong; the corrected 3^18·2^55 keeps 84 bits.
- The historical Top 25 answer writes k=Θ(log n) for B03a; the file header and other entries give √log n. Read the square-root form.

#### Reader of list R035: the line of argument

Discovery.md collects the results. Portfolio.md audits them against literature, then proves or repairs: B03a grows from distance exponent 2/3-ε to 1-ε and gains a converse for hypergraph products. Companion.md and the later Portfolio entries join the memory results. Future tests fix which distinctions must be kept (M_h=2^{dim L_h}). Reversibility adds hidden copies (graph release, J11). Quantum tests replace classes by matrix blocks. Restricting the answer alphabet or choosing the reader late changes the cost. Width, entropy and AND count are separate quantities. The stated common claim: future interactions fix the minimum state; executability, disclosure and composition fix its physical price. P versus NP enters only as a reformulation.

#### Reader of list R035: not read

- `conversation/Reductions.md`, `conversation/branches/*`, `timeline.csv`, `threads.csv`: not on this list (part 1 of 2).
- Files linked from these threads (reports, proofs, PDFs, Lean, inputs): not on the list; nothing in them was checked.
- All five listed files were read in full.

<!-- reading list R036 -->
### research-repo/conversation   (2026-12-20 to 2026-12-21; timestamps written in the text; this card is part 2 of 2)
- **Asks:** Which single theorems replace separate results (Reductions.md), and do the portfolio's proofs and priority claims survive audit (branch reports)?
- **Shows:** Main results:
  - Generation against execution, noisy parity, n>=3: C_W=Θ(t), best reversible rate Θ(t^(2/n)), rate of the Wyner optimum Θ(1); 1.859151 bits against 0.021676 at t=0.001.
  - Reversible memory rate = max Holevo capacity (proposed).
  - Finite groups of order q: C_W = n·φ_{q,n}(t) − f_q(t); depends only on q, n, t.
  - KG(6,2): D_T=(3^(T+1)−1)/2 against static 4·3^(T−1); ratio 9/8.
  - Sharp memory growth: log2 of the largest spectral radius ρ(R). Pauli memory D=2^(b−r).
  - Foundations.lean (39 theorems): unique decoder to future rows, exact minimum alphabet.
  - Unitary recurrence (QuantumReview): two commands share a unitary exactly when their Heisenberg maps agree on A_{T−1}; bounded memory exactly when every letter is an automorphism.
  - Graph.lean: minimum min(χ,r)+Lτ_r.
  - Codes (B03a): Lean-checked frame family, check weight and degree at most 5, D=Q/2, 2D²<=N<=6D².
  - APW Conjecture 33 false. [ST-R036-001, 002, 003, 004, 007]
- **Status:** written proof. Some parts Lean-checked by the reports' account; universal reductions not formalized or reviewed. [ST-R036-006]
- **Takes as supplied:** Commands the controller may invoke at will; fixed unitaries, no disposal, no fresh randomness; deterministic responses and a declared interface; published inner codes and expansion results. [ST-R036-005]
- **Does not show:** No external peer review; P versus NP open; no thermodynamic work law; no obligation to act; distance-three length theorem open (compression obstruction: 1,337 qubits, kernel 3 to 24). [ST-R036-005, 006, 008]
- **Builds on:** the 64 ranked programs (Portfolio.md), D10, J11, F07, F08, U2, B03a; the PDF Obelisk-Reductions and files rate.md, qary.md, graph.md (outside this unit).
- **Links:** 9, 7, 8, 11, 10, 14, 15
- **Open step:** yes. Reductions.md prices memory against a controller who may invoke any command consecutively; Foundations.md's optional occurrence law still allows both idle and invoked runs, so nothing forces which occurs.
- **Weight:** central. Derives capacity, growth-rate and prefix-cost laws from "keep what later questions read"; proofs unreviewed.

Notes on the audits in this unit. Priority collisions or supersessions reported: M16 pure-state theorem (Haug), M10 threshold, MS147 (Wang), MS149 CSS existence (Kornstein deposit; an earlier entry in extra.md still ranks MS149 first). M08's noisy-parity interior transition survived the searches, but priority is not established. Other negatives: the nine-mode exponent correction voids 233 of 283 saved duals; a rank-24 projection statement needs an evenness hypothesis; an exact four-mode Clifford branch refutes a claimed exclusion. Code weight bounds improve across the day (9, then 8, then 5), in different constructions.

### research-repo/sources/later-versions   (2026-12-20; Verification.md names a correction at 21:59:12.587 UTC that day)
- **Asks:** What follows when a record, a boundary and a next response are tested: which distinctions survive, what forces them, what they cost, and what the language can check?
- **Shows:** Main results:
  - A decoder exists iff each record fibre has one answer; least extra alphabet max_v |q(r^-1(v))|.
  - Comparison fixes B but not the quadratic sign form Q.
  - A comparison-preserving update along a is identity or the transvection T_a.
  - Translations show otherness plus reversibility need not keep order.
  - Two predictive classes can need (h+1,1) or (2^h,2^h) physical states.
  - Exact X and Z retention forces Y; joint carrier 2^(r+c).
  - A receipt class works iff its permitted return sets intersect.
  - Three-site loop sign: E+−E− = 4e^(−λt) sinh(at)(cosh(at)−1) > 0. [ST-R036-009 to 014]
- **Status:** written proof. Synthesis; some Lean-checked (receipt, rigidity) and finite native runs, reported. [ST-R036-012]
- **Takes as supplied:** Probes, menu of legal commands, reciprocal self-silent comparison, a promise or duty, grants, host observations; calibrated instruments for the physical tests. [ST-R036-012, 015]
- **Does not show:** That a question obligates enactment; native calibrated instruments; blind discovery. Positions on cryptanalysis and hardness were left out of the reading. [ST-R036-015, 016]
- **Builds on:** GrandRead notes 1-150, H1-H4, P17, D35; Duties.md, Return.md, Acquisition.md, Receipt.lean, Rigidity.lean; the Grand Plan.
- **Links:** 7, 9, 11, 3, 4, 12, 13, 5, 14, 15
- **Open step:** yes. Requiring an effective change selects T_a, but idle stays possible; a question-directed recursion picks an action only under a supplied duty to finish, and symmetric offers leave no equivariant choice.
- **Weight:** central. Joins the record test, sign ambiguity, rigidity and injective-execution cost, with explicit rivals showing what is not forced.

The five files: Foundations2 (logic), Language2 (language and room), Research2 (boundary and physics tests), Register (150 Codex histories plus other sources, with page counts), Verification (checks: 2,893 successful runs, 39,082 judgments; 2,360 distinct programs, 32,347 judgments). Register has no result of its own.

#### Reader of list R036: the line of argument

Both units rest on one test: a record suffices exactly when equal records never need different answers. The later-versions files apply it to names, signs, order, returns and release. They show what comparison does not force: the sign form Q, the choice between rest and T_a, retained order, any enactment. Reductions.md then prices the same test over all later commands: predictive quotient first, then carrier size under reversibility (capacity, spectral radius, projective rank, 2^(b−r)). The separation between cheapest generation and cheapest execution is its sharpest consequence, but it is a proposed result whose proofs sit in a PDF outside this unit. The branch audits are a check layer: they confirm some results, refute a few and report prior art for several.

#### Reader of list R036: not read

Every file on the reading list was read in full (37 files in conversation part 2, 5 in later-versions). Linked files outside the list (Obelisk-Reductions.pdf, rate.md, qary.md, graph.md, the audit dossiers, Lean sources, GrandRead notes) were not opened, so their claims are reported only as these files state them. Part 1 of the conversation unit was not on this list.

<!-- reading list R037 -->
### research-repo/sources/local/Developer/obelisk-target   (2026-12-10; written in DRAFT.md and NOVELTY.md; THEORY.md is dated 2026-12-08)
- **Asks:** Do the locked boundary invariants, the sandwich reading, memory, dynamics and games follow from two dualities and one remainder? Separately: can a pooled sensor see every state of a two-sheet cone?
- **Shows:** Main theorem: strata of D = ρ − hω, 4 det D = (1−h)² − x² − z². C72: one bit forces Clifford relations from n(n−1)/2 + 1 equalities. C78: n+1 states hold n dualities at full contrast iff a Hadamard matrix of order n+1 exists. C65: two damped reflections share a 3-state model iff a⁻² + b⁻² ≥ 4 (contrast ≤ ½). C67: triangle holonomy H² = −1; square tr H = −(x + 1/x). C68: Wyner common information of n-bit noisy parity in closed form, κ_n/n → log 2. C86: chart forced up to positive scale. C63/C76: anomalies no abelian subgroup sees. THEORY.md: conjectured rank min(n+k(n−1), n(n+1)). [ST-R037-001, ST-R037-004, ST-R037-005, ST-R037-006]
- **Status:** kernel-checked by the study's own account. 90 corollaries: 45 CLASSICAL, 12 NEW, 27 JOIN, 6 CITED; staircase is conjecture. [ST-R037-003, ST-R037-007]
- **Takes as supplied:** P1–P4, or O1–O3 with P3–P4, all stated choices; extra choices P5, P6, energy sign E (cited), sandwich identifications S and readings R. [ST-R037-002]
- **Does not show:** No general-n proof of the staircase. C66 rests on two certificates not kernel-checked; C90 proves only sufficiency. Nothing about provability. Several sandwich and Galois identifications are stated, not formalised. [ST-R037-003, ST-R037-007]
- **Builds on:** core/Obelisk/Primitives.lean (the locked file), Lean main at 3c71982, REFEREE.md, prior-art.md, deep-prior-art reports; THEORY.md builds on probe, spec, proof2, core, allg and exact-Q sub-reports.
- **Links:** 5, 4, 3, 6, 8, 9, 11, 15, 7, 12, 14.
- **Open step:** yes. Only under added readings: C58 has selection drive the population past one bit toward harmonic conjugation under a stated payoff; nothing derives which generator acts or who acts.
- **Weight:** central. One form and two anticommuting dualities yield exact theorems, sharp memory thresholds, parity holonomy and explicit counterexamples.

Notes on the unit.
- THEORY.md here is a different text from the "public version" THEORY.md that DRAFT.md names. It is about a sensor on a discretised cone: blind space zero is checked at n = 2..16 (two primes), extended to n = 32 and exactly over Q to n = 8. Flat controls fail: FlatMeridian is proved blind in dimension n². The proposed spectral proof needs three claims (simple spectrum off 0, disjoint sheet spectra, no eigenvector unseen) for all n; each is only checked at finite n.
- NOVELTY.md and DRAFT.md disagree on some tags. The ledger counts C64, C72, C75, C67, C76 among results with no prior art found, where the draft says JOIN. The ledger says C49 part 1 is already published, where the draft still says NEW. [ST-R037-008] "Not found" means not found by those searches.
- NOVELTY.md adds, beyond the draft: n+2 states always hold the n dualities at full contrast (construction, exact for n ≤ 47, unconditional below 668), and an abelian-blind tower for Q₈ × (ℤ/2)^k computed exactly, not yet in Lean.

#### Reader of list R037: the line of argument
Four distinctions and two exchanging dualities (or two sharp observables, each exchanging the other's outcomes) give an anticommuting pair X, Z. With positivity and comparison against ω = ½I this gives D = ρ − hω, whose signature strata are the locked invariants; ports count fixed directions. Complex scalars turn the same form into the light cone. Composing copies gives gapped boundaries, the area law and CHSH. Reading the pair as cocycles gives the sandwich and the abelian-blind anomalies. Adding entropy gives the one-bit law, which conversely forces anticommutation (C72). Adding time and chance tables gives indivisibility and exact memory counts (C64, C65, C78, C75). Transport between cells gives parity-decided holonomy (C67). Each reading is an added declared structure, not derived. The cone sensing conjecture in THEORY.md stands apart: no corollary in DRAFT.md uses it.

#### Reader of list R037: not read
- emergent-cone/em-duality-and-boundary-memory.pdf, emergent-cone/emergent cone.pdf and language/lang.pdf: present in the folder, not on the reading list.
- Lean files and sub-reports named by the three texts: not on the list; no proof was rebuilt.

<!-- reading list R038 -->
### research-repo/sources/local/Developer/obelisk-v7/OPEN.md   (2026-12-19; latest date written in this part; part 1 of 2, lines 1-2877)
- **Asks:** What is next to build: which joins, theorems and gaps remain between the boundary invariants and the sandwich (SymTFT) side.
- **Shows:** A long ledger of results said proved in Lean, each with next steps. The ones that matter most:
  - `harmonic_forced`, `XZ_sq`, `ising_selects_harmonic`: two dualities on a line force a harmonic quadruple, lifts Z and X, `(XZ)² = −1`; on fusion pairings this needs `d² = 2`. [ST-R038-001]
  - `PairingInfinite`: for `d = 2cos(π/n)` the two pairing mirrors generate a finite group only at `n = 3, 4`. [ST-R038-002]
  - `one_bit_clifford` (`OneBitClifford`, `SeedClifford`): one bit of collision entropy forces anticommuting ports and the round cone. [ST-R038-003] `one_bit`: a symmetric law with `C > ½` and `w(1) ≤ ½` has `w(−1) > ½`.
  - `AreaLawN`: on any number of cells, entropy across a cut is half the crossing words. No scale is fixed.
  - `common_memory_iff`: three classical states exactly when `a⁻² + b⁻² ≥ 4`; otherwise four. [ST-R038-004] `states_iff_hadamard`: `n + 1` states iff a Hadamard matrix of order `n + 1` exists.
  - `cone_blind_over_time_eq_zero`: no hidden vector over time on `Cone3D(n)` for `n = 2..10`; conditional for `n ≥ 11`. [ST-R038-005]
  - `sha_three_exact`: Ш³(Q₈ × ℤ/2) = (ℤ/2)³.
  - `cone_no_reading_step`: on `Cone3D(n)`, `n ≥ 2`, `g = 0`, no map, linear or not, gives the next pooled reading.
- **Status:** kernel-checked by the study's own account for most items; also exact finite checks, numerics, cited hypotheses and argued-only parts, each marked. [ST-R038-005]
- **Takes as supplied:** The duality requirement, chart and labelling choices, and literature facts as hypotheses (recoupling matrix, pairing-space dimension, ENO, Niven, Davies, Bisognano–Wichmann). [ST-R038-001]
- **Does not show:** Under the chosen labelling the boundary is not a Lagrangian subgroup. No theorem identifies invariant objects with sandwich objects without a declared choice. `(S2)`, the two sheets sharing no nonzero eigenvalue, is open for general `n`. [ST-R038-007] [ST-R038-005]
- **Negative results:** The averaged-faces lemma (a stronger target that would have closed `(S2)`) is false at `n = 3`: non-grid rings give a blind pair. Elimination exact over ℚ; rank drop numerical to 300 digits; no exact algebraic certificate. [ST-R038-006] Also: no holonomy fixes the area per crossing; 11 listed obstructions to proving `(S2)`.
- **Builds on:** `WALL.md`, `AGENTS.md`, `Obelisk/Primitives.lean`, `research/codex-studies/`, the emergent-cone derivation of 10 December, BM-001 to BM-017, STOCH-010-R4, obelisk-v1 to v5.
- **Links:** 5, 4, 6, 3, 7, 8, 9, 10, 11, 14, 15.
- **Open step:** yes. Two-cell flows that reach the one coordinate no local probe sees (`J ⊗ J`) are allowed but not forced; no law inside the derivation makes them happen. [ST-R038-008]
- **Weight:** central. Derives much from little (quadruple, sign, Clifford relation), gives exact thresholds, and records counterexamples closing routes.

#### Reader of list R038: the line of argument

One thread runs through the ledger. Two dualities, each swapping its pair and fixing the other, force four points and a sign. The sign gives the cone, its boundary and ports. On two-channel fusion lines the same requirement picks `d² = 2`, and every `n ≥ 5` gives an infinite mirror group. One bit of information independently forces the same anticommutation. The cone then carries games, entropy, memory thresholds, holonomy and observability. The limits are consistent: order and projective data come out, but group law, scale, and the inner law that makes joint flows happen are supplied or missing. `45` of `45` pairs of ten work areas are reported joined, though the invariants-to-sandwich identification still needs declared choices.

#### Reader of list R038: not read

- `OPEN.md` lines 2878 to 4363 (part 2): not in this reading list.
- Lean modules, engine certificates and research folders named in the text: not opened; no proof was rebuilt.

<!-- reading list R039 -->
### research-repo/sources/local/Developer/obelisk-v7/OPEN.md (part 2 of 2)   (2026-12-16; latest date written in the slice, line 2921, and line 4352 gives 15 December; entries run from 5 to 16 December)
- **Asks:** What is proved, what is refuted and what stays open in obelisk-v7, from the sandwich and fusion side through locality, information, old-version results and obstructions?
- **Shows:** A ledger. This slice is lines 2878-4364. Main results, by the module names the text gives:
  - `Analysis.LadderBound` (under cited `QuillenPolynomial`): a nonzero Q/Z class on (Z/2)^n that vanishes on every proper subgroup has degree at least 2^n − 2; two such classes differ by a coboundary. `LadderSqOne` later lists existence and uniqueness. [ST-R039-001]
  - `Bridges.QuaternionClass`, `QuaternionFiveClass`, `KummerAnomaly`: anomalies no abelian subgroup sees (Q8, Z/4⋊Z/4, Q8×Z/8). [ST-R039-002]
  - `Forms.CodeCensus`: 67 self-dual codes, 45 odd and 22 even; all 45 odd ones leave the Z/2 toric code. Four blocks, not in Lean: 935 orbits. [ST-R039-003]
  - `MirrorBoundaryCount` (cited lemmas): 14 minimal gapped boundaries.
  - `PairingIsing*`: loop Gram matrix positive semidefinite, rank 2^(m−1), at all sizes, d = √2. [ST-R039-008]
  - Obstructions: a fusion rule forces no memory; row-monomial processes are divisible. [ST-R039-006] [ST-R039-007]
  - `SystemONormalForm` (15 Dec): normal form for anticommuting real symmetric involutions; reduced-state entropy (|A| − dim L_A) log 2.
- **Status:** kernel-checked by the study's own account, for entries marked Proved; others are cited, computed exactly, hand proofs, candidates or open. [ST-R039-001]
- **Takes as supplied:** cited theorems (Quillen, Décoppet–Yu, Ostrik, others); chosen identifications (words as surfaces, field exchange); contact, weights, orientation, law of time are the owner's undecided choices. [ST-R039-004]
- **Does not show:** no law of time; four-block counts not in Lean; D □ D multiplicities and several citations open; no published fusion 3-category extension theory; no held-out empirical win over matched rivals. [ST-R039-005]
- **Builds on:** obelisk-v1 to v3, v5, quantum-obelisk, meridian; `research/` folders l-gct-086, essential-classes, v7/even-fourth-moment, thinkers-2026-12-10, abelian-blind-twist, holonomy-cut, causal-boundary-rigidity, categorical-overlap.
- **Links:** 6, 5, 7, 9, 10, 11, 15
- **Open step:** yes. It says no law of time is chosen by the invariants, and contact at the boundary, continuation past `A` and the law of time are not decided. [ST-R039-005] [ST-R039-004]
- **Weight:** central. Exact degree bound, abelian-blind anomalies, finite censuses and many counterexamples that close routes.

Notes on this slice:
- Some "Next" lines are stale inside the same file. The System O normal form is listed as a target and then as landed on 15 December. The all-n `Sq¹` step is "Next" in the ladder entry, and `LadderSqOne` is listed as landed in the 11 December reconciliation.
- Other exact negatives: the Tambara–Yamagami swap defect over Q8×Z/2 is impossible (every subgroup of order 4 contains (−1,0)); none of the 2295 Lagrangians on four cells is perfect (cited: Higuchi–Sudbery); coarse entropy does not orient time; an average gain near one bit does not bound the worst direction (error stays about 0.146).
- Four long obstruction entries (lines 4231-4234) bear on cost: a tree with zero AND cost still has at least 2^(⌈p/3⌉−1) cut signatures; a translation-rank sensor is capped at n and "cannot certify superlinear cost".
- `Bridges.CausalCommutator`: on four ports the summed Finster action is least, 32, exactly at the harmonic quadruple.

#### Reader of list R039: the line of argument
The sandwich entries start from the signed words and their Klein group. From it they build boundaries, a mirror that exchanges two of them, and then degree-4 and degree-5 classes. The mirror cannot preserve the degree-4 class, but it does preserve and extend the degree-5 one. The ladder bound says a class seen only by all n generators needs degree at least 2^n − 2, so degree 5 selects n = 2 while the tomography count selects n = 3. Quaternion entries find anomalies no abelian probe detects. The obstruction list records routes closed by witnesses, chiefly that unsigned or fusion-only data give no memory. Time, contact and selection stay supplied.

#### Reader of list R039: not read
- Lines 1-2877 of the same file: they are part 1, outside this list.
- No Lean files, engine scripts or cited papers were opened. Nothing was rebuilt.

<!-- reading list R040 -->
### research-repo/sources/local/Developer/obelisk-v7/THEORY.md   (2026-12-16; date written in the text, "As of 16 December 2026")
- **Asks:** What general theory is proved, from four distinctions and two dualities, and what does it still need?
- **Shows:** The six locked invariants are signature strata of one form D = rho - h omega, with 4 det D = (1-h)^2 - x^2 - z^2. 110 corollaries: 46 CLASSICAL, 19 NEW, 39 JOIN, 6 CITED. [ST-R040-001]
  - Main theorem (JOIN): D positive definite = interior; rank one = boundary; indefinite = exterior; zero = point A. In 3+1 the boundary is a cone over a sphere.
  - C72 (JOIN): n(n-1)/2 + 1 one-bit equalities (P_i U_j P_i = 0 for i<j, and Q_0 U_1 Q_0 = 0; finite minus corners, n>=2) force all ports to anticommute. Without the seed's second sector: U=diag(1,-1,-1), V = X + (-1) gives UV+VU = diag(0,0,2). [ST-R040-004]
  - C86 (JOIN): linear, predicate-keeping, swap-commuting reading with axis at omega is (t,m)=k(d,r), k>0. Boosts and (d^2,r^2)/(r+d) show the conditions are needed. [ST-R040-005]
  - C78 (JOIN), C93 (NEW): n+1 classical states hold n full-contrast dualities iff an order-(n+1) Hadamard matrix exists; k(9) = 11. [ST-R040-006]
  - C65 (NEW): damped reflections a, b fit a common three-state model iff a^-2 + b^-2 >= 4 (0<a,b<=1, contrast 0..1/2). C64: three states hold the diamond iff contrast <= 2/3 (over Q).
  - C63 (NEW for the twisted class on Z/4 x| Z/4; the Q_8 class is classical): anomaly zero on every abelian subgroup, nonzero on the whole group. [ST-R040-007]
  - C67 (JOIN): around a triangle of cells H^2 = -1; around a square H = -1 exactly at the harmonic quadruple (vector-preserving choice mu = 1). [ST-R040-008]
  - C38 (JOIN): a symmetric response law with collision probability above 1/2 has one majority response, leaving the probe or harmonic conjugation; sharp at one bit.
  - C68 (NEW): Wyner common information of the noisy n-parity law is the lower convex envelope of n f(|z|^(1/n)) minus f(lambda), for every n; sharp parity costs n-1 bits.
- **Status:** kernel-checked by the study's own account. Some items CITED, conditional on uncertified computations, or argued outside Lean.
- **Takes as supplied:** P1 line, P2 dualities, P3 positivity, P4 comparison with omega (all stated choices), or O1-O3; then complex scalars, tensor composition, cited energy sign, sandwich identifications, readings. [ST-R040-002]
- **Does not show:** Main geometry is classical. No provability theorem (C62, C88). The 2-category is not built (C26). Open targets T1-T6, T8: any number of generators, vacuum quantisation, non-pointed categories, topology. [ST-R040-003]
- **Builds on:** core/Obelisk/Primitives.lean; ObeliskV6 and Obelisk Lean modules; research/holonomy-cut, causal-boundary-rigidity, categorical-overlap; BM-008, 011, 012, 014, 016; OPEN.md; T-L; Berthier 2020; Sammani-Sebbar.
- **Links:** 5, 4, 3, 6, 8, 9, 10, 11, 14, 15
- **Open step:** no. Flows, loop holonomy and replicator rest points are computed under declared readings; no rule says which duality acts or which interaction occurs next.
- **Weight:** central. One form and one anticommuting pair carry many exact results, with counterexamples marking which premises are needed.

Notes on limits the text itself records: C59 says an earlier rational statement had an empty hypothesis (S^2 = 8 over Q). C66's unrestricted optimum is false (d >= (5-sqrt19)/24 at a=b=1); only the restricted domain ab <= 1/sqrt3 is claimed, given two certificates (the exterior bank now proved, the central envelope and peak value not). C90 is proved only in pieces. Nothing was rebuilt in this reading.

#### Reader of list R040: the line of argument

The spine is short. Two dualities on a line (or operational conditions O1-O3) give an anticommuting pair X, Z. Positivity and one comparison with omega give one form D whose signature is the invariants (main theorem; C86 forces the chart). Everything else reuses the pair or D. Adding Y gives Minkowski causal classes (C11-C17). Composing copies gives Lagrangians, J tensor J and the cut formula (C18-C23). The sign becomes a cocycle and a sandwich (C24-C37, C63, C76). Entropy gives a second road to the pair: one bit forces anticommutation (C38, C72). Asking what a classical memory must keep gives thresholds and Hadamard counts (C50, C64-C66, C77-C82, C93). Shared ports give transport and holonomy (C67). The later items C94-C110 add joins, among them complete index as the cost of new wiring (C108-C110). The open list T1-T8 says what would make it general; T7 is done as C86.

#### Reader of list R040: not read

Nothing in the list was left unread. THEORY.md was read from line 1 to 2482. No Lean files, programs or papers it names were opened; its statements were not checked against them.

<!-- reading list R041 -->
### research-repo/sources/local/Developer/obelisk-v7/research/codex-studies   (2026-12-16; date written in the text, the replay build; studies are dated Dec 11 to 13, 2026; part 1 of 2)
- **Asks:** What do the 84 Codex studies ask, show and leave open, and do their Lean files still compile? This part covers memory, recovery, forcing-exchange and otherness.
- **Shows:** 2,184 of 2,244 Lean files (97.3%) compile and pass the axiom check; 20,393 theorems (whole folder). Main results in this part:
  - Otherness-Propagation (`noNewDirection`, `Link.deterministic`): symmetry under all turns adds no new direction; an injective linear map commuting with all turns is the identity. One witnessed third answer forces x+y, period 3 (`Memory.oneWitness`, `cycle`). [ST-R041-001, ST-R041-002]
  - change-question (`nine_questions`, `nine_is_optimal`): at most four states plus four 8-bit records on XZYZYXYXZ force the native rule; 9 is the shortest word; five states break it. [ST-R041-003]
  - Otherness-Actuality (`undecidableFromTable`, `dichotomy`): empty and {B=1} are both allowed; a nonempty allowed relation equals {B=1}. [ST-R041-004]
  - invariant-of-replay (`Unbounded.equivalence`): tests separate all futures iff replay holds after every history. [ST-R041-005]
  - minimality-from-otherness (`no_greatest`): no unique minimal explanation; 4, at least 6, at least 11 states (attained) under three demands.
  - memory-from-composition (`Core.summary_separates`, `Copies.lower`): equal readings that differ in some context need different summaries; M(p,d)=min{p+1, least non-divisor of d} (assembled in prose).
  - local-boundary (written; `Boundary.full` in Lean): minimal failures have at most 4^n-2n-1 triples, attained at n=3 (57) and n=4 (247), by Python.
  - kappa-counterexample (Python and prose): kappa=5 qubits, but D=16 (lower bound written only), so kappa is not universal.
  - Otherness-Reuse (`shortage`, `sharp`): under a handoff contract, fewer than N-1 stop codes force each nonzero report r=x+y to continue; N-1 suffice.
- **Status:** survey, no result of its own. Lean replayed by the catalogue; many headline claims are written proofs or Python. [ST-R041-008]
- **Takes as supplied:** Each study adds its own inputs: binary alternating forms, turns, deterministic instruments, nine records, calibrated devices, symmetry, irreducibility. [ST-R041-006]
- **Does not show:** Summaries are not a check of the files. Unconditional reconstruction from otherness fails in minimum-recovery; no universal axiom minimum. [ST-R041-007, ST-R041-008]
- **Builds on:** obelisk-v6 and main (commits ceac0e4, b52ee00); replay build 5ef91bb; `catalogue.json`, `replay-results.json`, `research/replay.py`.
- **Links:** 7, 9, 11, 3, 4, 5, 8, 14, 15
- **Open step:** yes. It says the comparison table alone forces no event, no motion and no choice of interaction; each needs an added premise (a witnessed third answer, a live symmetric move set, a handoff contract).
- **Weight:** central. It holds exact closures and countermodels on what otherness alone does and does not force.

#### Reader of list R041: the line of argument

The studies start from a symmetric binary comparison. The test (equal records, different answers) becomes memory lower bounds: memory-from-composition, invariant-of-replay, minimality-from-otherness. These show minimal explanations need not be unique. Given more (four states, nine records), change-question recovers the native rule exactly. Then motion: symmetry alone cannot move anything (Propagation), and the table cannot decide occurrence (Actuality). One witnessed third answer forces x+y and a three-step cycle; Departure and Reuse give other added premises that force it. Memory-with-price studies (pair-memory, kappa-counterexample, local-boundary) compute the dimension a relationship costs, and refute their own candidate invariant kappa. Recovery from otherness alone is reported to fail without added hypotheses.

#### Reader of list R041: not read

- Lines 1632 to 3341 of the same README: they belong to part 2, outside this list.
- The study folders, Lean files, `catalogue.json` and `replay-results.json`: not in the reading list. No study's proof or replay was checked here; all statuses are the catalogue's words.

<!-- reading list R042 -->
### research-repo/sources/local/Developer/obelisk-v7/research/codex-studies   (2026-12-11 to 2026-12-13, with later additions of 2026-12-16; dates written in the text)
Part 2 of 2: lines 1632 to the end of the catalogue of 84 studies (from the tail of minimality-from-otherness to parity-transition, then the December 16 table).

- **Asks:** What do otherness and binary comparison force (persistence, return, operations, quarter-turns), and what do the gravity, complexity, quantum, consciousness, software and parity studies actually prove?
- **Shows:**
  - Admissible operations (written proof): two tests force F_q(x) = x + e(q)B(x,q)q; with name independence only identity or exchange. [ST-R042-001]
  - Persistence (`Fifth.at_least_four`, `at_least_five`): 3 names, 9 records give at least 4 states; lossy machines at least 5, and 5 suffice. Bare otherness forces no persistence. [ST-R042-003]
  - `ChangeQuestion.Boundary.no_greatest`: no greatest common identification of histories. A greatest one exists iff forced distinction is cotransitive (`exists_iff`). [ST-R042-004]
  - `Response.Algebra.root_iff`: a quarter-turn exists exactly when the witness is dispensable. [ST-R042-005]
  - `Triangle.replay`: two laws (Stable, Coherent), required after every history, force observable return; neither can be dropped.
  - `Otherness.pair_classification`, `exactly_four`: renaming invariance leaves four Boolean pair rules.
  - `Profile.composite/unique/impossible`: a commuting two-flip response is the direction a+b; an interacting one (B(a,b)=1) is no single direction.
  - `Perspective.internal_iff`, `balance`: dim I + dim(Q∩I^perp) = dim Q + dim(I∩Q^perp).
  - Parity (written, large N): J_N = Q_N - 2, Q_N = N/(log N - 2 log log N + c_N + o(1)), c_N = log 2 or log 4. [ST-R042-006]
  - `GravityIdentity.field`, `Five.fiveCircles`: a one-bit decoder exists iff H = kT + c(e)g; five circles suffice. [ST-R042-007]
  - `ObeliskSearch.memory_iff`: for irredundant families, two selections share all futures iff they hit the same members.
  - Complexity: exact-cover, 3-colouring and NAE gadgets are Lean; every P=NP equivalence is a written reduction; P against NP stays open.
- **Status:** survey, no result of its own. Entries range from kernel-checked Lean to written proofs; summaries are unchecked guides. [ST-R042-008]
- **Takes as supplied:** Varies by study: completed binary comparison model (nondegenerate alternating form over two elements), deterministic machines, the nine records, chosen clocks, detectors, or physical comparison postulates. [ST-R042-002]
- **Does not show:** That bare otherness gives the binary completion, persistence or return; any physical gravity, spacetime law or experience; P against NP; publication priority. [ST-R042-002]
- **Builds on:** v6 main (`Obelisk.recovery_iff_constant_on_fibres`, `PairingSpace`, `NullEnergy`, `Port`); minimum-recovery `Identity.lean`; sibling studies such as one-law, forcing, persistence-from-otherness, witness-composition and witness-frontier.
- **Links:** 3, 9, 7, 4, 11, 10, 15, 6, 8, 13, 14
- **Open step:** yes. Admissible operations leaves identity or exchange under name independence, so one observed change is needed to say which interaction occurs; several entries say no law selects phase, menu or clock.
- **Weight:** central. It indexes exact classifications, sharp state bounds and countermodels that separate what is forced from what is added.

Replay, as the report states it: not passing are `Drop.lean` (axiom-backend), `Interfaces.lean` (composition audit, 0 of 1), `exchange_colour.lean` (theorem audit, 0 of 1), two lean-walk files, five witness-scalar files and `.validation/Joined.lean` (obelisk-local). The irreducible-theorems note has no Lean.

#### Reader of list R042: the line of argument

Persistence, return and minimality show that bare otherness forces neither memory nor return; the nine records or two history laws must be added. Admissible operations and the witness studies (scalar, composition, frontier, observation) work inside the completed binary model: exchange, then quarter-turns, then composite records, where the table alone does not choose literal, signed or total-phase records, or shared against separate phase. The gravity studies are mostly conditional: a comparison or focusing postulate is equivalent to, or yields, a field form. Complexity studies reduce known NP-complete problems. Audits and prior-art reviews trim claims. Together they separate forced algebra from supplied choices: completion, menu, interaction law, clock and physical identification remain inputs.

#### Reader of list R042: not read

Lines 1 to 1631 of the report belong to part 1 (only its first 30 lines were glanced at, for the header). Lines 1632 to the end were all read. The study folders, Lean files, `catalogue.json` and `replay-results.json` that the report points to were not opened.

<!-- reading list R043 -->
### research-repo/sources/local/Developer/obelisk-week-rundown-2026-12-16   (2026-12-18; date written in all three reports; the folder name says 12-16)
- **Asks:** Do the week's and that night's results hold, what exactly did Lean check, and which headlines say more than the proofs? Three read-only audits.
- **Shows:** Most items "Hold"; some need fixes. Main results by logic:
  - Foundation (01a28830): Exact iff Doubles and Return and Live, Lean without Classical.choice; no group, inverse, sign or state count assumed. Python check: the 8-element quotient is uniquely Q8. A 4-device family on {0,1}^4 shows static charge and otherness give neither Doubles nor Return. [ST-R043-001] [ST-R043-002]
  - Agreement (01a288e6): not forced by static primitives; countermodel (169u+20u^3)/189. Two exact readings recover the curve; each single one collides (01a288f9). [ST-R043-003]
  - Common Reference (01a266e7): 6-port and 7-port sets each rebuild the frame; one more placement destroys common access (1 bit to infinitely many frames). [ST-R043-004]
  - Participation (01a2889c): 7 participants necessary and sufficient for endless fresh handoffs; 8 and 11 witnesses in Lean; 853 classes exhausted on n=7. [ST-R043-005]
  - Blocking (01a26d94): under XOR exchange, distinct-rival blocking capacity equals own charge, with converse. [ST-R043-006]
  - Horizon: d = 2d+1 for all d in LastTick.lean, after an earlier pass found only d=1 (horizon 1 = 3). [ST-R043-007]
  - Others: InternalReader n b iff n-3 <= b; 9 <= J_1(HC_4) <= 14; 9+9 <= 74.249964 <= 74.25, 6+6 < 42, 6+7 < 47; rank-6: 45 unconditional, 56 given computed Covered29; limsup W <= 1/e; rank-2 cross cap 8 refuted (cross = 12); four-edge star dimension <= 64; 16 natural sign gates all coboundaries mod 4.
- **Status:** survey, no result of its own: audit of saved Lean receipts, Python re-checks and written proofs, labelled item by item. [ST-R043-008]
- **Takes as supplied:** Saved logs and hashes as proof evidence; each study's own models (Q8 x C2 interface, cyclic-slide invariance, graph send rule, imported Clifford cut families). [ST-R043-008]
- **Does not show:** No rebuild. Consistency.lean does not prove the incidence headline; odd-routing needs its supplied Slides; BoundaryProducts.lean tail was broken at pass 2; a 28-gate elimination exists only in session memory. [ST-R043-008]
- **Builds on:** dec17-manuscript-prep-referee.md; studies under obelisk-v6-wt, obelisk-v7-wt and obelisk-frontier; pass 2 builds on pass 1.
- **Links:** 3, 11, 9, 7, 10, 14, 15.
- **Open step:** yes. Participation: a fresh handoff uses an edge added one step earlier, an anonymous graph-only policy picks at most one ordered edge, and exact symmetry cannot be broken, so who acts needs supplied asymmetry. [ST-R043-005]
- **Weight:** supporting. Second-hand check, but it fixes the exact scope of many strong results and records the overclaims.

### research-repo/sources/local/Downloads   (2026-12-10 to 2026-12-19; dates written in the texts; seven files)
- **Asks:** What must a shared memory keep; when can contrast be copied through a classical record; where does the whole inventory stand on 19 December?
- **Shows:**
  - BM-001 to BM-006 (10 Dec): for damped anticommuting reflections each word needs 3 classical states iff ab <= 1/sqrt3, one reusable memory needs 4 iff a^-2+b^-2 < 4 (quantum dimension 2). Distance delta = lambda r_s/2 up to lambda_max(s); transition s* ≈ 0.753936165235. Clifford staircase 2^(r+1-nu(r)). [ST-R043-009]
  - Approval protocol: quotient 2, 5, then 6 classes; two states split only at depth 2. [ST-R043-012]
  - Clifford retention (11 Dec): a physical forgetting channel with contrast M exists iff nuclear norm <= 1; p <= 1/d; degree 2: (a+b)/(d+ab); degree d-1: 1-1/d; diamond defect 1/4 for d=2,3. [ST-R043-010]
  - Six fermionic modes: min nu_2 = 23/128, one Spin(12) orbit. [ST-R043-013]
  - Side channels: R(N x F) = [R(N) - log2 m]_+; the proposed invariant obeys the same law. [ST-R043-014]
  - Averaged-faces lemma false at n=3 (numerical, 300 digits). [ST-R043-015]
  - SheetsDisjoint proved n = 11, 12. [ST-R043-016]
- **Status:** written proof. Mixed: Lean pasted or reported, written proofs, rational certificate, one numerical counterexample. [ST-R043-013]
- **Takes as supplied:** Composition with any reference system (not derived); declared protocols and interfaces; the fermion self-convolution definition; exposed-sector side channel form. [ST-R043-011]
- **Does not show:** General SheetsDisjoint; the n=3 blind point exactly; seven modes; universal fibre-minimised formula; Clifford packet is not Lean-checked; general-k depth-2 witness open. [ST-R043-016] [ST-R043-015]
- **Builds on:** emergent cone.pdf, foam.pdf, frontier.pdf, lang.pdf, transcript_verbatim.md (BM-001 to 005), five Clifford modules, U04 draft, em-p5 certificate, v7 KrylovPBHCert.
- **Links:** 9, 8, 7, 12, 15, 5, 14.
- **Open step:** no. It treats which state must be kept and which channels exist, not which interaction happens next.
- **Weight:** central. Exact, sharp: per-word memory does not compose; classical records cap contrast at nuclear norm one.

Note inside the unit: Obelisk-Full-Picture-19Dec.md lists global N=12 fermionic optimum as open beyond a 5-term slice. N12-global.md, same day, gives a written (not Lean) global argument. The Full Picture also reports that the U04 Lean file does not compile. Its counts: 88 Lean files, 2,793 declarations, 0 sorry; 16,068 locked theorems in v7.

#### Reader of list R043: the line of argument
Both units rest on one test: a smaller record works exactly when it keeps every difference a later question can see. The Downloads unit applies it to protocols (2, 5, 6 classes), to shared probabilistic memory (each word costs 3, both together cost 4), and to physical channels (positivity is not enough; a reference qubit breaks forgetting; contrast through any classical record has nuclear norm at most one). The 19 December survey names fibre factorisation and the commutator-radical index as the two recurring objects. The audits check the same test at the start of the chain: three observational conditions (Doubles, Return, Live) give exact composition, with Q8 as the quotient, while static charge and otherness give neither Doubles nor Return, and agreement needs a further continuation condition. So what happens next keeps needing supplied law or asymmetry.

#### Reader of list R043: not read
Every file on the reading list was read in full. Other files in these folders were not on the list and were not opened: .docx, .pdf, KrylovPBHCertEleven.lean, and any scripts or certificates named in the texts. No proof was rebuilt and no program from the collection was run.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `ST-R001-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 337 | **The casualty:** The nine-mode entropy extension fails **240 of 283** stored multiplier lists after both corrections. |
| `ST-R001-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 749 | provides an exact finite demonstration that a present two-bit answer can require fifteen bits of reusable future information under the supplied physical cost classification. |
| `ST-R001-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 737 | Proving that such collisions are unavoidable against every admissible polynomial-time record remains the central mathematical obstacle. |
| `ST-R001-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 711 | For an XOR-closed family of admissible binary tests, if the minimum detecting width of \(W\) is \(d\), then |
| `ST-R001-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 776 | The result establishes a **17-bit penalty for delaying the choice of reader** in the specified independent family. |
| `ST-R001-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Synthesis.md` : 40 | For B03a the corrected scaling is $k=\Theta_\varepsilon(\sqrt{\log n})$ and $d\ge n^{1-\varepsilon}$ for fixed $0<\varepsilon<1$. The [source report](b03a-frontier-20261220/Report.md) distinguishes th |
| `ST-R001-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/01.md` : 11 | For n ≥ 3 let a be the unique interior root a atanh a=n f(a), z=aⁿ. Wyner C+f(t) equals n f(a)t/z for t ≤ z and n f(t^(1/n)) otherwise. For n=2 use the latter throughout. |
| `ST-R001-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/01.md` : 13 | Conditional independence turns the full moment into a product of means. Convexity in log magnitude and an exact supporting line fix the magnitudes. Fourier inversion fixes sign weights. |
| `ST-R001-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/01.md` : 13 | Credit the DSBS case, symmetry reduction and the mean-field tangent. The new target is the specified noisy law with optimizer support. A support-only common-information formula misses full-support noi |
| `ST-R001-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/02.md` : 11 | Examples separate dimensions 4 versus 8 and 4 versus no Pauli realization. The explicit indexed family gives unrestricted 64ᵏ and Pauli 128ᵏ for positive integer k. |
| `ST-R001-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/02.md` : 13 | Isolate the small systems and the ≤7-equation obstruction from the formal power-family evidence. A uniform rank obstruction replacing the small search would strengthen it. |
| `ST-R001-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/02.md` : 11 | Finite binary linear constraint systems with Hermitian involution variables, pairwise commuting inside each equation and signed products. A central-commutator restriction has the signed Pauli minimum. |
| `ST-R001-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/03.md` : 9 | Let L append differences 1−6, 2−5, 3−4 to the six-vector F. For all real v,w, 3D≤‖L(F(v)−F(w))‖²≤6D where D=‖v−w‖²‖v+w‖², both sharp. |
| `ST-R001-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/03.md` : 11 | Generalized real phase retrieval already supplies the six-measurement phenomenon. What remains is a restricted finite orbit and the specified metric. |
| `ST-R001-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/03.md` : 11 | Normalize away scale and the problem changes. Require a constrained optimality or robustness theorem for a standalone paper. |
| `ST-R001-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/04.md` : 11 | The suprema of 4‖X‖²op divided by S² and by S²+J² equal 1+η² through 2√2. For δ=η²−8↓0 the excesses are δ²/384+o(δ²) and δ²/784+o(δ²) respectively. |
| `ST-R001-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/04.md` : 11 | Finite Hermitian G with diameter ≤η, orthonormal u,v, T=uu*−vv*, P=T², X=(I+i ad_G)⁻¹T, S=Tr X², J=Tr(PX). |
| `ST-R001-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/04.md` : 13 | The missing result is uniform rank-three reduction above threshold. |
| `ST-R001-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/04.md` : 13 | F₄(3)=F₃(3) is a finite full-pair supplement with a recovered archive, without an all-dimension stabilization theorem. |
| `ST-R001-022` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/05.md` : 11 | On the 28 nonsingular parents of q(u,v)=u·v on binary six-space, seven independent signs identify a coherent calibration. With the specified 28 elementary rows and retained outputs, nine parents are n |
| `ST-R001-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/05.md` : 13 | At loss size twelve there are 231 peeling stalls, 63 ambiguous and 168 full-rank. This separates linear decoding from the permitted products. |
| `ST-R001-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/05.md` : 13 | This separates linear decoding from the permitted products. State the rule family and operator phase convention before a higher-rank claim. |
| `ST-R001-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/06.md` : 9 | For a Hermitian involution A and unitary T on nonzero finite complex space, Aⱼ=TʲAT⁻ʲ. If A commutes at lags 1 through n−1 and anticommutes at n, the generated unital algebra contains M_(2ⁿ)(ℂ). Thus  |
| `ST-R001-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/06.md` : 11 | An exact retained sharp algebra containing this factor already costs a multiple of 2ⁿ in faithful dimension. A stable noisy divisibility substitute is harder. |
| `ST-R001-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/06.md` : 11 | A complete commutation matrix would permit standard Clifford rank arguments. The local lag hypothesis is the delta. |
| `ST-R001-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/07.md` : 9 | For two bits, adding x⊕y to coordinate questions never improves any fixed horizon. For three bits and only that extra pair question, risks coincide through five reads. At six the improvement is p(1−2p |
| `ST-R001-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/07.md` : 9 | Randomized adaptive whole-vector minimax recovery through independent BSC(p) replies, 0<p<½. |
| `ST-R001-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/07.md` : 11 | Feedback exponents and unconstrained binary partitions leave this constrained finite decision problem open. The fixed six-read novelty is vulnerable to automated Bellman extension. Preserve the all-ho |
| `ST-R001-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/08.md` : 9 | One fixed list of k vectors in [−1,1]ⁿ with preparation-dependent convex mixtures realizes ±ceⱼ iff cB₁ⁿ⊆conv(vᵢ)⊆B∞ⁿ. At c=1 a list of n+1 exists iff a Hadamard matrix of order n+1 exists. For n=5,k= |
| `ST-R001-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/08.md` : 18 | The 152-orbit converse and its terminal case need substantial certification |
| `ST-R001-032` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/08.md` : 11 | The Hadamard correspondence has close antecedents. Retain the finite equality classification and the stated nine-duality eleven-state result after checking the sign-pattern reduction. |
| `ST-R001-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/09.md` : 11 | For large N×N the last switching scale is N/(ln N−2 ln ln N+c_N+o(1)), c_N=ln 2 for N even and ln 4 for N odd. For min(m,n)≥12q ln(2q), q≥3, the maximizing difference vector has constant bit [q even][ |
| `ST-R001-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/09.md` : 13 | Huq counts unrestricted tables. Parity-conditioned maximizers require uniform suppression of split records, sign control at moving transitions and ties. Promote the rectangular proof with the square s |
| `ST-R001-035` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/09.md` : 11 | Count distinct equality tables for two labelings with at most q labels at one prescribed row and column parity record. |
| `ST-R001-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/10.md` : 11 | For coordinate laws fᵢ(eᵢ,Ke,z,t) differentiable in their first coordinate on the stated open product domain, Kf constant on a K-fibre makes the diagonal of local derivatives preserve ker K. Thus on e |
| `ST-R001-038` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/10.md` : 13 | Exact lumping, distinct-pace observability and uniformization are established techniques. Keep the fibre hypothesis and the separate evolution of z. |
| `ST-R001-039` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/10.md` : 19 | The exceptional single-circuit case and the interface equality test survive classical observability |
| `ST-R001-040` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/11.md` : 11 | Form the nested algebras generated by the remaining tests. Start at one copy of each simple block and take componentwise maxima of the multiplicities induced by each command and by inclusion at each s |
| `ST-R001-041` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/11.md` : 11 | For deterministic incidence releases with every selector allowed, T≥1 and r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ. |
| `ST-R001-043` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/11.md` : 13 | Full-selector graph proof, restricted menus, bounded-error lower bound, and independent products are separate checks. General channels can destroy sharpness. |
| `ST-R001-042` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/11.md` : 11 | For all input states, a finite family of sharp tests, total quantum commands and one final test after any word of length ≤T, assume all pulled-back tests remain projections. |
| `ST-R002-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/12.md` : 11 | Five coordinates, one anonymous positive ray per pair versus one per triple. With active shares ≥a, independent receiver condition caps K and calibrated mask diag(1−c,1,1,1,1), the best maximum aligne |
| `ST-R002-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/12.md` : 13 | Six pair rays and four triple rays are stationary. This supplies a lower bound, with a matched collision and stretch for the upper bound. |
| `ST-R002-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/12.md` : 13 | Do not import the eight-read noise floor or equal-half rigidity from different protocols. |
| `ST-R002-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/12.md` : 25 | One calibration-drift lemma has higher value than appending unrelated cap or fold tests |
| `ST-R002-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/13.md` : 11 | For n≥3 parties with even-parity settings and output XOR ∑ᵢ<ⱼ xᵢxⱼ modulo two, one simultaneous round of raw-setting transmission on a fixed directed graph requires n−2 arrows. At equality the graph i |
| `ST-R002-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/13.md` : 13 | Tessier et al. already have the communication count. Keep the equality structure and separately the six-qubit reuse problem after correcting the spectral step. |
| `ST-R002-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/13.md` : 13 | Entanglement, preservation of an expectation, and preservation of a whole classical record are different resources. |
| `ST-R002-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/14.md` : 11 | For the stipulated split binary quadratic space of dimension 2m the unanimous singular outputs number at most 2(2ᵐ−1). Saturation constrains the two planes and imposes compatibility of local order cho |
| `ST-R002-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/14.md` : 13 | Count saturation alone does not reconstruct phases or prove a global order. Carry the full return, orientation and lift assumptions from the linked proof. |
| `ST-R002-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/14.md` : 19 | Classical line classes cover the unsigned small equality, signed routes still impose extra constraints |
| `ST-R002-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/14.md` : 25 | Publish only once the sign-dependent portion is separated from the spread argument |
| `ST-R002-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/15.md` : 11 | A stationary half-circle response retains the constant and weighted odd Fourier modes and kills nonzero even modes. Adaptive binary location cuts on one persistent point halve the search interval. A d |
| `ST-R002-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/15.md` : 13 | The hemispherical transform and bisection are known. Temporal structure and a persistent point must be declared. Use the hidden-sign pair to show exactly when adding histories refines a quotient. |
| `ST-R002-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/15.md` : 19 | Fourier zeros, ordered search and Gaussian precision inversion exhaust most headlines |
| `ST-R002-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16.md` : 11 | In the even complex Clifford algebra on 2n Majoranas with full normalized Fock trace, heat u^N is sharply contractive from 2 to q=3,4 at u=(q−1)^(−1/4). For orthonormal frames of ranks r,s, ∑ⱼ‖E*γⱼF‖² |
| `ST-R002-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16.md` : 13 | Nine-mode entropy loses 240 of 283 multiplier lists after both corrections. |
| `ST-R002-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16.md` : 25 | The independent endpoints survive. Exclude the nine-mode entropy certificate with 240 failed lists |
| `ST-R002-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16.md` : 13 | Carlen–Lieb’s full-algebra threshold uses a missing degree-one witness. The even endpoints and rectangular estimate survive separately. |
| `ST-R002-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 11 | The function HC₄ is the XOR of six monomials, one for each directed Hamiltonian cycle on four labelled vertices, with the twelve directed non-loop arcs treated as independent bits. In a DAG with arbit |
| `ST-R002-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 11 | Every Walsh coefficient has valuation four. Divisibility by itself gives eight, and the next Walsh digits rule out an eight-gate DAG. |
| `ST-R002-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 11 | The manuscript's distinct two-output result is **J₂(HC₄) ≥ 8** with an arbitrary uncounted decoder on two affine outputs. |
| `ST-R002-022` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 13 | Six products pair arcs leaving and entering vertex 0. Each of the two directed triangles on the other vertices then contributes a four-AND block, for six plus four plus four. The X02 receipt records a |
| `ST-R002-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 19 | The adjacent HC₅ theorem claims J₁≥16 and J₂≥15 by written deductions plus exhaustive Walsh and directional-rank data. M04 reports agreement of two implementations. |
| `ST-R002-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 13 | The nine-gate spectra that agree modulo 8 after W/8 normalization are filter survivors. They do not compute the target. No gate count in 9 through 13 is resolved as the unrestricted optimum. |
| `ST-R002-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 21 | The cross-check leaves 9 ≤ cost ≤ 14. The 14-gate witness is an upper bound. The later profile filters still need a proof of necessity. |
| `ST-R002-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16c.md` : 15 | On the resulting 10-dimensional coordinate subspace the derivative in the chosen arc direction vanishes identically. Thus HC₄ requires k≥11 in their definition and the theorem gives at most 7 with n=1 |
| `ST-R002-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16t.md` : 9 | The universal saturation horizon is **18 writes**, counting the supplied first key as write 1. The witness high from (1,3) with first key 0 reaches five replies at the maximum endpoint load through 17 |
| `ST-R002-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16t.md` : 11 | The checked sharpOfTapes theorem takes those seven exact goal types as hypotheses. The final closed application was never compiled as a single declaration, and this audit read the saved logs and inter |
| `ST-R002-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16t.md` : 9 | X03 concerns the Core model with 16 states, four over each visible value, three keys, and unequal consecutive keys. |
| `ST-R002-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16t.md` : 15 | Prove a formula over graph or update families before pitching a paper |
| `ST-R002-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/16t.md` : 13 | Neither reference gives the exact value under these guards. For a fixed machine, an ordinary breadth-first search on (endpoint, last key, lamp) computes first arrival depths for all replies. The hard  |
| `ST-R002-032` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03a.md` : 11 | For binary CSS codes implementing all in-block logical CNOTs by coordinate permutations, put Fₖ = ∏ᵢ₌₁ᵏ(2ⁱ−1). For k ≥ 3 and target distance D ≥ 2 the written construction gives n = O(kFₖ D log(2D)),  |
| `ST-R002-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03a.md` : 11 | At k/√log₂ n → c in (0,√2) the achieved distance exponent is 1−c²/2. Ordinary binary CSS hypergraph products have optimum min(½,1−c²/2) for fixed intrinsic W ≥ 5. For intrinsic five and D ≥ 4 their mi |
| `ST-R002-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03a.md` : 13 | At c = ½ the verified range for the unrestricted optimum is [⅞,1]. A logarithmic lower bound adding log₂ D and k²/2 up to o(k²) would close it. |
| `ST-R002-035` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03a.md` : 13 | At D = 3 a 1,337-site example defeats pivot deletion, leaving the length problem open. |
| `ST-R002-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03a.md` : 13 | Mao, Sun and Zhang ask both attainability and general optimality. The first survives. |
| `ST-R002-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03b.md` : 11 | Binary stabilizers with full logical (g,g⁻ᵀ) by site permutation. For k≥7, d≥2, W≥2d, 2ᵏ⁻¹≥d let N=2ᵏ−1, L=2ᵏ⁻¹−1. Put M=⌈d/2⌉NL for 2d≤W<3d and M=dN for W≥3d. If the part of ∣GL(k,2)∣ supported on pr |
| `ST-R002-039` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03b.md` : 13 | This covers mixed-Pauli competitors, with Y counted once. |
| `ST-R002-038` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03b.md` : 13 | The criterion must be tested at each k. For d=3,W=10 the large-prime part stays 11,303 from k=11 to 12 as the candidate length crosses it. No bounded-incidence corollary follows. |
| `ST-R002-040` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03c.md` : 11 | For binary CSS row spaces on 15 qubits with k=3 and d≥4 there is exactly one pair up to permutations and global X/Z exchange implementing every ordered logical CNOT. The two final orbits have sizes 56 |
| `ST-R002-041` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03c.md` : 13 | Koh et al. Table 2 already has the length. The independent enumeration reduces 6,336 cases to 224 survivors. |
| `ST-R002-042` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03c.md` : 13 | Publish the orbit certificate and a matched failure beside the group argument. Extension beyond CSS requires a new reduction. |
| `ST-R002-043` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03d.md` : 9 | For a binary stabilizer code and a physical coordinate permutation acting as $\operatorname{diag}(A,A^{-T})$ with $A$ Singer of order $2^k-1$, any returned indexed check list has at least $n$ entries, |
| `ST-R002-044` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03d.md` : 9 | For an independent list with return period $t$ and $m=(2^k-1)/\gcd(2^k-1,t)$, the claimed conditions are $\varphi(m)\mid k$ and $(\mathbb Z/m)^\times=\langle2,-1\rangle$. |
| `ST-R002-045` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03d.md` : 9 | These are check-presentation statements and do not imply hardware latency. |
| `ST-R002-046` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03d.md` : 11 | The B03 subgroup \(\operatorname{diag}(g,g^{-T})\) preserves both standard Lagrangians. Its Singer cycle is compatible with the theorem, which imposes no indexed-check return period. |
| `ST-R002-047` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B03d.md` : 11 | B10 asks whether the smaller operation \(P_\pi H_M\) can have nonzero off-diagonal blocks in the fixed logical frame under the B03 subgroup. The full-Clifford no-go leaves that question open. |
| `ST-R002-048` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B05.md` : 9 | With $q=L/d$, the invertible support is $\langle T^d,\eta\rangle$, and the duality support is the single coset $(d-1)/2+d\mathbb Z_L$, all coefficients one. |
| `ST-R002-049` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B05.md` : 9 | The half-cut rank proof gives $R(A)\ge2^L/(4q)$ for even $L\ge6$ and $R(A)\ge2^L/(16q)$ for odd $L\ge11$. A periodic MPO $G$ with $G^\dagger G=A$ and compatible output cut has $\chi^4\ge R(A)$. With i |
| `ST-R002-050` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B05.md` : 9 | Independent spin-kernel traces and finite-field Fourier multiplicities confirm complete physical character support at every $5\le L\le12$ and an even-character gap at $L=2,3,4$. |
| `ST-R002-052` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B05.md` : 11 | The periodic Gram consequence assumes an MPO on a compatible output tensor cut, with even-length bound from \(L=6\) and odd-length bound from \(L=11\). |
| `ST-R002-051` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B05.md` : 9 | A general spatial gauging may alter the line basis, multiplicities or allowed output factorizations. |
| `ST-R003-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 9 | Lead with rational dimensions $(d_A,d_B,d_E)=(2,3,3)$, the explicit non-conjugate-degradability certificate, and qubit-output rigidity. |
| `ST-R003-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 16 | Exact rational Schur-complement elimination certifies that the \(18\times18\) matrix is positive semidefinite of rank six. |
| `ST-R003-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 16 | Separately, the \(9\times9\) Farkas dual is positive definite and its trace against a hypothetical positive degrading Choi matrix would equal \(-743264/771147\) by the interpolation and trace-preserva |
| `ST-R003-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 16 | The independently checked complementary Choi partial-transpose quadratic form is \(-8772524/2313441\), which excludes conjugate degradability in every output basis. |
| `ST-R003-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 18 | This gives minimal input and receiver dimensions. An extension to larger input dimensions needs a separate argument. |
| `ST-R003-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B08.md` : 18 | **B08 priority and minimality.** Hirche already proves complete domination and nondegradability of Werner–Holevo complements for \(1/2\le x<4/7\). |
| `ST-R003-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B09.md` : 9 | If \(d_Z\ge2\), every \(X\) generating list has a row of active weight at least \(2^t\). If \(d_Z\ge3\) and every \(X\) row has total weight at most \(2^t\), every \(Z\) generating list has a row of w |
| `ST-R003-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B09.md` : 13 | I independently generated the punctured simplex-pair from its columns at \(2\le t\le7\), verifying the rank of the weight-three \(Z\) generators, both sector distances, and the uniform and signed logi |
| `ST-R003-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B09.md` : 9 | For binary \(C_2\subset C_1\), mask \(w\in\mathbb F_2^n\), and \(t\ge2\), require \(\tau(u_1,\ldots,u_t)=\sum_i w_i\prod_j u_{j,i}\) to vanish when one argument is in \(C_2\). |
| `ST-R003-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B09.md` : 20 | Keep the support frontier and retire the bound implied by Singleton and Prakash |
| `ST-R003-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B10.md` : 9 | For $k>2$ with full standard logical $\mathrm{GL}(k,2)$, a subset physical Hadamard plus permutation preserves a pure-$Y$ logical Lagrangian, which must be one standard sector. In CSS the exchange ran |
| `ST-R003-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B10.md` : 11 | B10 asks whether the smaller operation \(P_\pi H_M\) can have nonzero off-diagonal blocks in the fixed logical frame under the B03 subgroup. The full-Clifford no-go leaves that question open. |
| `ST-R003-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/B10.md` : 9 | Stronger no-full-Clifford conclusions already have overlap with the Siegel parabolic ceiling of Koh et al. Isolate the exact gate no-go, saturated $k=2$ exception, or classification-free proof. |
| `ST-R003-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 11 | On any finite graph with odd girth $g$, two distinct sets of binary edge-labelled rows with identical histograms on every cut must differ by at least $2^{g-1}$ removed and inserted rows each. Equality |
| `ST-R003-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 9 | In that exact public fibre, all $\binom{11}{3}=165$ triangle-monomial count parities can be assigned independently. |
| `ST-R003-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 9 | Exchanging just the four actual even cube rows for the four odd rows preserves every cut because it omits a triangle edge. It flips exactly that triangle parity because any different triangle's produc |
| `ST-R003-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 9 | The two-owner fibre still has $2^{165}$ possible owner records after publishing the pooled vector $a\oplus b$, since fixing it only determines the second vector from the first. |
| `ST-R003-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 13 | This is an existence upper bound on achievable multiplicity, with no claim of least multiplicity. It generalizes the explicit $K_{11}$ result, whose multiplicity remains 1320. |
| `ST-R003-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/CUT.md` : 11 | For a bipartite graph a cut contains every edge and determines the full row set outright. This theorem is about all cuts. |
| `ST-R003-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D10.md` : 9 | Compute equality of future rows at remaining depth j. Sum incoming multiplicities per destination and take the maximum over commands and forgetting one layer. Start with one per depth-T class. The ter |
| `ST-R003-022` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D10.md` : 11 | This generalization already exists in Growth. The three-state searches and reset examples are controls. It is the commutative case of 11. |
| `ST-R003-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D10.md` : 9 | Finite total deterministic system, all initial states, fixed final deterministic report, all words through T. |
| `ST-R003-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D11.md` : 9 | Begin with singleton intervals. Merge adjacent intervals if their cross pairing has any nonzero entry. Store the final cuts and the restrictions of B within each final interval. Two preparations agree |
| `ST-R003-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D11.md` : 13 | The seven-slot count is 1,771,437 predictive states among 2,097,152 tables. The concurrent direct census checks both partitions through seven. The present audit independently checked up to six and rec |
| `ST-R003-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D11.md` : 11 | This induction, including the descent to a simple path, is the independent referee check to commission. |
| `ST-R003-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D11.md` : 9 | For named adjacent positions holding x,y, output B(x,y). A zero leaves the frame fixed. A one replaces the pair by (x+y,x). |
| `ST-R003-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D71.md` : 9 | Thus equal masks survive and unequal masks reach vacuum at \(2L+2+\min(x,y)\). This creates an exact deterministic equality interface from local carry and presence conditions. |
| `ST-R003-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D71.md` : 11 | At horizon \(H\), unequal masks whose smaller value is at most \(H-2L-2\) are already extinct. In the pairwise occupancy matrix, each mask up to this threshold is its own isolated diagonal row. The la |
| `ST-R003-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D71.md` : 9 | checked every pair of masks at each width 1–5, including every unequal-pair extinction time. Equal-mask continuation forever uses the written proof, not that finite check. |
| `ST-R003-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/D71.md` : 17 | Classical counter-based and collision-based automata already implement arbitrary tests and local synchronization by engineered rules. |
| `ST-R003-032` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F01.md` : 9 | For required distinctions W and an XOR-closed family admitting a finite cover, let d be the minimum number of tests to avoid the zero answer on W. Even among longer covers the minimum number of distin |
| `ST-R003-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F01.md` : 17 | - **Novelty 3** The critical exponent and full-support language are prior art. Saturation follows by projection. |
| `ST-R003-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F01.md` : 11 | Minimum test dimension belongs to the critical-exponent literature. A missing direction yields an immediate quotient. The reports need only detect against zero. |
| `ST-R003-035` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F02.md` : 9 | Join the detector and axes by pairing one. If reachable vertices within h steps span rank r, exactly 2^r different records are required on the full space, even with arbitrary deterministic encoders. |
| `ST-R003-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F02.md` : 9 | On a finite nondegenerate alternating binary space with any allowed axes, include every word of length at most h. |
| `ST-R003-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F02.md` : 11 | Count occupied cosets on a restricted input set. An advance choice of the word removes the example’s exponential requirement. |
| `ST-R003-038` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F02.md` : 17 | - **Novelty 6** Finite-horizon observability is established. The rank formula via axis distance and exact occupied alphabet is the narrower contribution. |
| `ST-R003-039` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F03.md` : 9 | For independent fair activation on a finite order, the entropy of the generated ideal is the sum of 2 to the negative strict upper count at each point. |
| `ST-R003-040` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F03.md` : 9 | At full affine width m the minimum is min over b=1,…,m of b+(m−b)/2^b. At fixed optimal width d ≥ 1 with unrestricted number of points the minimum is 2−2^(1−2^(d−1)). |
| `ST-R003-041` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F03.md` : 11 | The full-width minimum restricts height. The second allows chains. Multiplicity of causes changes the law. An exact maximum of d is attained by an antichain. |
| `ST-R003-042` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F03.md` : 23 | - **Wait 2** Including gate prices gives an operational reason to study these elementary sharp bounds. |
| `ST-R003-043` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F04.md` : 9 | For deterministic finite output Y of independent full-support binary inputs, H(Y) equals the sum of input entropies times flip sensitivities minus conditional dual total correlation. |
| `ST-R003-044` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F04.md` : 9 | Equality with the weighted sum holds precisely for subcube fibres. For Boolean Y only constants and signed coordinates qualify. |
| `ST-R003-045` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F04.md` : 17 | - **Novelty 3** Established dependence and edge-boundary inequalities make the identity a short synthesis. |
| `ST-R003-046` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F05.md` : 9 | P differs from NP iff an NP target admits opposite-label pairs on which each fixed uniform polynomial-time predicate eventually agrees. |
| `ST-R003-047` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F05.md` : 9 | For a supplied NP-complete language, equality holds iff a finite panel achieves zero worst-pair residual entropy over all input sizes. |
| `ST-R003-048` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F05.md` : 11 | A fixed unequal pair can always be separated. The quantifier is eventual for each test. Countable exhaustion does not extend to arbitrary polynomial advice. |
| `ST-R003-049` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F05.md` : 19 | - **Domain 7** The target question is important, though the equivalence imposes no new lower bound. |
| `ST-R004-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F06.md` : 9 | P=NP iff some polynomial-time prefix record with polynomially many values per formula and depth separates live and dead prefixes within every layer. |
| `ST-R004-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F06.md` : 11 | The existence of that sequence is open. The search keeps actual representatives. It does not need identical child labels. Layer size and preservation are Lean-checked. Runtime and diagonalization are  |
| `ST-R004-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F06.md` : 19 | No lower bound against general efficient computation follows. |
| `ST-R004-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F07.md` : 11 | Fix the same domain, family of future questions, representation class, law and cost unit. Quotient by equality of future answers first. |
| `ST-R004-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F07.md` : 13 | This is a synthesis row. There is no theorem freely converting entropy to reversible storage, samples, gates or physical work. |
| `ST-R004-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F07.md` : 11 | Reversible extensions and sharp quantum implementations have additional hypotheses. |
| `ST-R004-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F08.md` : 9 | An injective m-bit XOR–AND encoder saving s = a+b−m > 0 bits needs ≥ ⌈(s+1)/2⌉ ANDs, or ≥ s in one parallel layer. |
| `ST-R004-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F08.md` : 9 | With equal levels, minimum width b+1 costs exactly b−1 gates. For b=5, six bits cost four gates and seven bits cost two. |
| `ST-R004-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F08.md` : 23 | Prepare a focused paper after independent checking. Solve more widths in parallel without making the full frontier a prerequisite. |
| `ST-R004-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/F08.md` : 11 | The minimum is over a common unrestricted encoder on the union. Other inputs are unconstrained. Nonlinear acquisition and decoding are excluded. |
| `ST-R004-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/JET.md` : 9 | An even Clifford algebra on eight Majoranas already supplies a counterexample. |
| `ST-R004-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/JET.md` : 13 | The three exponent terms commute. Paired Majoranas cancel the off-diagonal contributions to $K(X)$, and its diagonal action sums one-flip neighbours. |
| `ST-R004-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/JET.md` : 13 | At $t=\delta=\log 2$, scaling $X$ by $e^h$ gives a rational witness with $X_{xy}=39/16$ and $K_{xx}=K_{yy}=66625/256$. |
| `ST-R004-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/JET.md` : 15 | The audit establishes local refutation of the wider stationary claim and leaves the unrestricted constant-one inequality open. |
| `ST-R004-044` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/M10.md` : 9 | The preparation threshold is known verbatim and the universal threshold is a formal corollary of the public witness. |
| `ST-R004-046` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/M10.md` : 10 | The local 8-state model is a strict compression. In the convention V={±e_i}∪{s/2}, take the four vertices ±e₁±e₂ and the four vertices ±e₃±e₄ of V°. |
| `ST-R004-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/README.md` : 5 | The topic assignments and explanatory paragraphs come from the [later synthesis](../obelisk-reductions-20261220/strategy.md). The scores remain those of the integrated December 20 ranking. |
| `ST-R004-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/README.md` : 88 | Keep the directed-cycle interval 9–14 until a matching lower bound. The SAT prefix criterion still needs a universal uniform lower bound. |
| `ST-R004-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/README.md` : 9 | The present capacity proof applies to exogenous commands and a final read. S1 involves a channel resolvability objective. It does not automatically follow from that proof. |
| `ST-R004-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/README.md` : 28 | For U1 the redraw distribution evolves nonlinearly. Applying a fixed-channel theorem directly would be an error. |
| `ST-R004-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/README.md` : 101 | Pairwise orthogonality alone does not preserve operator multiplication. Test a single base gadget before claiming that amplification survives. |
| `ST-R004-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S1.md` : 11 | For block length n and output trace distance e < 1 the worst minimum simulating rank is exactly ⌈r_N(n,e)/kⁿ⌉. For identity on d levels this is ⌈(1−e)dⁿ/kⁿ⌉. At d = k = 2 the rank rate vanishes while  |
| `ST-R004-022` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S1.md` : 13 | A pure purification on the discarded subsystem settles the counterexample. A rank-r input leaves rank at most rkⁿ. Grouping eigenvectors into packets attains it. |
| `ST-R004-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S1.md` : 20 | The packet proof is elementary, the exposed-face and varying-channel converses require care |
| `ST-R004-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S1.md` : 13 | Preserve the distinction from Corollary 32 and from a universal coherent-information formula. |
| `ST-R004-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S10.md` : 11 | With Γ_ab = (i/2)〈[γ_a,γ_b]〉 one has 128ν₂−23 ≥ (3/2)‖Γ‖²_F + (29/48)‖Γ‖⁴_F. Minimum 23/128, one Spin(12) orbit per parity up to phase. |
| `ST-R004-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S10.md` : 13 | Use the short identity and equality classification, backed by the independent expansion of all 78 terms. |
| `ST-R004-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S10.md` : 13 | Neither mixed states nor parity-superposed inputs follow. A next-mode normal form may outrun a bare table. |
| `ST-R004-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S11.md` : 9 | The full weight-two shell has a Gram relaxation value at least $29^{-1/2}$ and a signed operator value at most $(3/r)^{1/4}$. |
| `ST-R004-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S11.md` : 15 | For $r\ge3$ the minimum of the constant-vector eigenvalues is $\tau_r=-r^2/4+4\operatorname{dist}(r/4,\mathbb Z)^2$. |
| `ST-R004-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S11.md` : 20 | The incident class alone reaches the asymptotically sharp vector floor $1/3$. The formula leaves the exact full-shell theta value open. |
| `ST-R004-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S11.md` : 22 | Hence $\beta(J_r)/\|J_r\|\le\sqrt{3/r}$. The factor $3r$ in the fourth-moment proof can also be tightened to $3r-2$ by subtracting the diagonal sum |
| `ST-R004-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S12.md` : 16 | So the unrestricted upper bound is $4p(1-p)=16/25$ at $p=1/5$. |
| `ST-R004-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S12.md` : 9 | The even sector has 128 basis states and the delayed question is one of the 28 weight-two shifts $s=e_i+e_j$. |
| `ST-R004-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S12.md` : 31 | Any claim about the need for quantum memory would require a different model, for example a restriction on the available measurements before the report or a distinct performance goal. |
| `ST-R004-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S13.md` : 9 | The uniform horizon is $2d+1$ for the equality $\ker E_{2d+1}=S$, where $S$ is the span of arc-confined inputs. The routing example first escapes after $2d+1$ in every site dimension. |
| `ST-R004-038` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S13.md` : 13 | Both written versions apply a split lemma that assumes $E_\lambda P E_\lambda$ and $E_\lambda Q E_\lambda$ are scalar on every eigenspace. The formal argument actually supplies this missing step. |
| `ST-R004-039` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S13.md` : 13 | Unit norm and spectral radius below one can coexist. |
| `ST-R004-041` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S14.md` : 9 | The four existence questions were answered by Kornstein, Theorem 2 and Corollary 3. Only compare verified lengths at matched distance. |
| `ST-R004-042` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S14.md` : 11 | The logical group, physical permutation action and equivalence convention must all match. No new existence claim survives. |
| `ST-R004-043` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S14.md` : 17 | Kornstein Theorem 2 and Corollary 3 cover all four actions and use the same 318-coordinate module |
| `ST-R005-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S15.md` : 9 | The local finite-alphabet claim is that both readings give ratio one for $1\le r\le\beta$, with $\beta=\alpha/(\alpha-1)$, and for $\beta<r<\infty$ both are bounded by $\exp((1/\beta-1/r)I_{\alpha(1-1 |
| `ST-R005-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S15.md` : 9 | The consequence is strict separation from the Sibson target on **every** dependent finite source at **every** finite outer exponent. |
| `ST-R005-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S15.md` : 9 | already give strictness for every finite $\alpha>1$ on the uniform binary identity channel with the Radon–Nikodym reading. |
| `ST-R005-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S15.md` : 11 | Separate the universal strictness argument from unverified tensorization and minimax extensions |
| `ST-R005-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S2.md` : 11 | In the stated classical bit–qutrit example every unrestricted optimal joint reference for two copies is NPT for 0<α<½. |
| `ST-R005-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S2.md` : 11 | In the cubed-affinity instance the PPT optimum lies in [25/144,3/16), with joint optimum 3/16 and product value (5/12)². |
| `ST-R005-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S2.md` : 13 | Remove the extra 2 in the A²B² term and apply the optimizer classification across all degenerate eigenbases. |
| `ST-R005-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S2.md` : 13 | Obtain a matching analytic PPT dual before asserting either endpoint is sharp. |
| `ST-R005-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 15 | Q10 asserts the ordinary limit $1-R_t=g(a_t)$ as $m\to\infty$, and $\lim_{t\to\infty}t(1-R_t)=-\ln(1-\epsilon)C_Q/2$ with $C_Q=\sup_{0<x\le1}g(x)/x$. |
| `ST-R005-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 15 | Its best leading multiplier is the supremum over $0<q<p\le1/2$ of $[h_2(p)-h_2(q)]/[1-2\sqrt{(1-p)q}]$, certified between 1.078066172756 and 1.078066172757. |
| `ST-R005-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 19 | Q13's numerical upper bound $C_Q<1.91227328896$ is superseded as a scalar bound by $C_Q\le1.5$. |
| `ST-R005-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 19 | The scalar certificate for Q12 verifies the numerical extremum, rather than the coding and entropy arguments. |
| `ST-R005-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 11 | Fix integer $t\ge1$, $0<\epsilon<1/2$ and one parity sector on $m$ modes, of dimension $D=2^{m-1}$. |
| `ST-R005-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S3.md` : 15 | The unrestricted coefficient $C_Q$ remains open above that lower bound. |
| `ST-R005-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S4.md` : 13 | M16 literally defines the support using ψ⊗ψ*. This produces the Pauli distribution and gives bψ(0)=2⁻ⁿ for every pure state, forcing c=0 for every homogeneous written quadratic. |
| `ST-R005-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S4.md` : 14 | These steps establish plausibility of the intended conclusion beyond the literal erroneous definition. |
| `ST-R005-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S4.md` : 11 | Every qᵀMq=c on its support should follow from stabilizer and subsystem-purity constraints after affine Clifford relabeling. |
| `ST-R005-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S4.md` : 23 | Haug Theorem 1 contains the classification and Boolean structure |
| `ST-R005-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S4.md` : 12 | I found the conjecture and adjacent results in primary text and no later public proof in the scoped searches. |
| `ST-R005-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 9 | Theorems A–B prove for $\|S\|=M+1$, $m\ge 2$, and $1\le k\le q/4$ that the minimum of $T(S)$ under $\delta(S)\ge 2k-1$ is $kq(q+2)/8-k(k-1)$. |
| `ST-R005-022` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 17 | The later QB.Table.halfLaw, halfIntrinsic and QB.Space.halfClose cover every $1\le k\le q/2$ for $q\ge 16$, with minimum, witnesses, equality and localization. |
| `ST-R005-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 17 | The Lean-checked rank-six theorem gives the missing $q=8,k=4$ case with minimum 28 and a unique base at distance seven. |
| `ST-R005-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 17 | Here 45 sets at distance five also score 4, so the radius-three localization and general equality clause do not extend. |
| `ST-R005-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 17 | The later first outlying shell $q\ge16,\ \delta\ge q+1$ has corrected minimum $q^3/16-q/8$, equal to 254 at $q=16$, while continuation of the half-radius polynomial would give 252. |
| `ST-R005-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 19 | The shipped checker log includes finite $m=2$ enumeration and $m=3$ equality counts. These checks were inspected without replay. |
| `ST-R005-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S5.md` : 9 | Conversely at or below this budget there is a unique $Z_Q$ within $2k-1$. |
| `ST-R005-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S6.md` : 9 | yields (Z=1/9) and all three purities (5/9). There are nine admissible terms of weight (1/81). The ratio (81/125) gives the claimed $\tfrac12\log(125/81)$. |
| `ST-R005-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S6.md` : 20 | The ratio (81/125) is the claimed global minimum ratio and the maximum of $\mathrm{GM}_2$. |
| `ST-R005-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S6.md` : 13 | The mathematical step that settles the literal fermionic question is recognizing W as a one-particle Slater determinant. The numerical value and state should be attributed to the earlier work. |
| `ST-R005-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S6.md` : 18 | A general CAR/Pfaffian determinant theorem connected to the Fock definition was not located in this source audit. |
| `ST-R005-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S6.md` : 20 | The larger-mode frontier begins at ((2,2,2)), where two independent W copies already give $2\cdot\tfrac12\log(125/81)$ by multiplicativity. |
| `ST-R005-032` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S7.md` : 9 | Then $1/A+1/B\ge4$. No common invariant distribution is assumed. |
| `ST-R005-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S7.md` : 9 | admit the stated common invertible three-state means representation with contrast at most $1/2$ iff $a^{-2}+b^{-2}\ge4$. |
| `ST-R005-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S7.md` : 13 | At $s=3/4$ it is exactly $\lambda(8-\sqrt{61})/24$, about 0.003953 at maximal contrast. |
| `ST-R005-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S7.md` : 15 | I inspected the formal statements and construction without rebuilding. |
| `ST-R005-035` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S7.md` : 15 | A fixed, single stochastic triple matters. Shared selection among different triples for the whole experiment changes the feasible set. |
| `ST-R005-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S8.md` : 19 | In both regimes $\Delta/D_\alpha\to\infty$. In particular the inequality fails for **every** minimization permitting $M$, on the very same distribution for a given order. |
| `ST-R005-040` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S8.md` : 15 | Let $q=r^{1/(\alpha-1)}$, take $(X,Y)=(0,0)$ at $Z=0$, choose $W_0=(1/2,1/2)$ and $W_1=(1,0)$. This uses exactly four atoms. |
| `ST-R005-041` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S8.md` : 19 | The limits are for fixed order. They cannot be interchanged with the Shannon limit. |
| `ST-R005-038` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S8.md` : 9 | The paper must still list the nine feasible reference classes and show that the Markov reference belongs to each, with support conventions. |
| `ST-R005-039` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S8.md` : 9 | This argument alone says nothing about competitors that are not bounded above by that divergence. |
| `ST-R005-042` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S9.md` : 10 | M17 gives universal equivalence for \|T\|≤d/2, with both failing at \|T\|=d/2 exactly on commuting affine isotropic (n−1)-cosets. |
| `ST-R005-043` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S9.md` : 11 | The extension to arbitrary subsets of a rank-(n−1) stabilizer centralizer treats a structured noncommuting regime with up to 2^(n+1)−1 omissions, including 31 at four qubits. |
| `ST-R005-044` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S9.md` : 12 | For example a trace-zero diagonal spectrum (1,1,1,−(3+√5)/2,−(3−√5)/2,0,…) has e₄=0 with inertia (3,2). |
| `ST-R005-045` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S9.md` : 9 | Their §VI explicitly leaves arbitrary noncommuting supports at four or more qubits open. |
| `ST-R005-046` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/S9.md` : 14 | The global separation question may take much longer than the useful partial theorem |
| `ST-R005-047` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SCAN.md` : 9 | All appended-suffix tests classify a word by its sequence of pending letters, including the blank value. |
| `ST-R005-048` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SCAN.md` : 9 | Iterating backwards realizes all \(6^d\) joint patterns and all \(2^d\) event patterns inside every exact completion-profile fibre. |
| `ST-R005-049` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SCAN.md` : 11 | Hence the exact length is \(2^d\|u\|+\sum_{j=0}^{d-1}2^j(2[ f_j=0]+[r_j\ne\mathrm{blank}])\). The maximum gives the written \(2^d\|u\|+3(2^d-1)\). |
| `ST-R005-050` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SCAN.md` : 9 | In the aligned scanner, equal pairs vanish, a differing pair emits its first letter, and an odd last letter is pending. |
| `ST-R005-051` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SCAN.md` : 11 | I found no exact prior occurrence of this aligned scanner and every-fibre product, including recent targeted searches. |
| `ST-R005-052` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SIDE.md` : 9 | The hidden sidecar proof gives a sharp tradeoff for a uniform binary label, fixed pure-state memory of overlap $g$, and an external classical channel conditionally independent of the memory given the  |
| `ST-R005-053` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SIDE.md` : 14 | This is concave as a function of $J(z)$, by $(1-z^2)\operatorname{atanh}z\le z$. Jensen supplies the converse, and a binary symmetric side channel with conditional Helstrom measurement attains equalit |
| `ST-R005-055` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SIDE.md` : 14 | The point $g=31/36,\ d=4/5$ gives exact posterior squared bias $12361/24025$ and cost $0.412224242830437$ bits. |
| `ST-R005-054` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/SIDE.md` : 14 | The formula concerns a consumptive measurement. The same source's pure-state Gram-matrix construction is a standard PSD feasibility representation. |
| `ST-R005-056` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` : 9 | On each positive-mass orbit of the group generated by all eventually active turns, the normalized target law tends to uniformity on finite orbits and its maximum atom tends to zero on infinite orbits. |
| `ST-R005-060` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` : 9 | Entropy tends to the orbit-label entropy plus the mass-weighted log orbit sizes. |
| `ST-R005-057` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` : 11 | The full-support transvection case has fresh Lean replay. The general orbit argument is a written extension. |
| `ST-R005-059` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` : 9 | On a countable quandle sample both inputs independently from the current law. |
| `ST-R005-058` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` : 11 | Independent redrawing is essential. Holding a controller fixed produces a different process. |
| `ST-R006-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U2.md` : 9 | All initial binary subspaces are allowed. An exact spanning test follows each coordinate addition. The minimum number of precommitted chains is the middle binomial coefficient. Feedback uses at most d |
| `ST-R006-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U2.md` : 11 | The adaptive lower bound is floor(d²/4) divided by log₂(d+1). A logarithmic gap remains. Count fresh preparations, not queries, decoding operations or copies of unknown quantum states. |
| `ST-R006-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U2.md` : 23 | Prove or refute quadratic necessity before selling a general adaptive optimum. |
| `ST-R006-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U3.md` : 11 | For the specified C76 class of Q₈ × C₂, every order-eight subgroup detects the twist by simple-object fusion after gauging for all enumerated boundary choices. Quaternion subgroups change simple count |
| `ST-R006-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U3.md` : 13 | The exact census reproduced. Check the cocycle representative, marking and coverage of the boundary choices against the general formula. The remaining eleven proper subgroups agree only on the data te |
| `ST-R006-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U3.md` : 19 | The general formula is public. The seven-subgroup pattern and the difference from restriction survive as a specific application. |
| `ST-R006-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U4.md` : 9 | With a decoder per stage the finest common identity is the component partition generated by all within-stage equalities. A record predicting all reports instead uses the intersection of those equaliti |
| `ST-R006-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U4.md` : 11 | This is the deterministic common-part construction. The four-bit example in R22 exhibits reversible endpoint recovery with no continuously available nonconstant identity. |
| `ST-R006-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U4.md` : 17 | The component argument belongs to established common information theory. |
| `ST-R006-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U5.md` : 9 | For each public branch of a finite protocol assume every offered effect has an approved injective return. Two choices share a receipt precisely when they induce the same effect map on the original wor |
| `ST-R006-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U5.md` : 11 | Injectivity is needed on the compared images. Include idle as a choice when available. A noninjective recovery on one world can erase distinct effects with no receipt. |
| `ST-R006-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U5.md` : 20 | Measures what an independent participant must reveal to restore the table. |
| `ST-R006-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U6.md` : 9 | The supplied coupling manuscript allows perfect qubit transfer by the specified complex sequence at zero invariant. With one uninterrupted pulse, positive v and receiver initially zero it instead give |
| `ST-R006-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U6.md` : 18 | Parity of rotation indices and the exact normalization both matter. The proof needs fresh audit. |
| `ST-R006-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U6.md` : 11 | Catalogue-level control result R35. Demand a same-generator comparison, pulse schedule and unit conversion. The constraint does not give a universal geometric cost. |
| `ST-R006-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U6.md` : 23 | Delay until the manuscript and independent proof agree on all allowed controls. |
| `ST-R006-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/WRITE.md` : 9 | The value is $\sum_{k=1}^w\min(\lceil2^{k-1}/2\rceil,w-k+1)$. The lower bound propagates ranks of finite differences modulo constants. A Pascal-digit schedule meets the bound. I checked closure throug |
| `ST-R006-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/WRITE.md` : 9 | gives the exact least number of writes to obtain period $2^w$ with depth $w$ in its specified grounded model over $\mathbb F_4$, with supplied source values and held roots. |
| `ST-R006-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/programs/WRITE.md` : 9 | Its bipartite extension has an exact formula for the restricted single-Pascal-mode class and leaves an unrestricted one-write gap at $w=11$. |
| `ST-R006-023` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/rate.md` : 14 | **Theorem.** Every sequence with $e_T\to0$ has $\liminf_T T^{-1}\log D_T\ge C$, and a sequence with pure initial states attains $\lim_T T^{-1}\log D_T=C$, where |
| `ST-R006-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/join.md` : 45 | For $t\ge\tau$ the two optimizations agree. At $t=0$ both are zero. The formula for $R_W$ and strict inequalities are deductions here. No priority claim is attached to them. |
| `ST-R006-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/graph.md` : 3 | For the graph of disjoint pairs from six points, the smallest reversible memory has **13 states at two steps**, even with quantum updates. A static code for the same two symbols with suffix informatio |
| `ST-R006-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/checks.md` : 5 | No new end-to-end Lean certificate or independent journal review is claimed. |
| `ST-R006-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/join.md` : 97 | The exact optimization of $R_*$ below the transition is open in this work. Restricting to symmetric ensembles would beg the key question, since adjoining symmetry images can increase channel capacity. |
| `ST-R007-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 281 | For deterministic incidence releases with every selector allowed, T≥1 and r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ. |
| `ST-R007-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/logic/QuantumReview.md` : 65 | In particular bounded memory is equivalent to every stabilized letter being an automorphism. |
| `ST-R007-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 1186 | With declared futures, the minimal deterministic predictor is the image of the table of all future responses. Every exact record maps uniquely onto those rows on its attained states. Owing a and a∧b g |
| `ST-R007-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 82 | For fixed $0<\varepsilon<1$, sufficiently large k admit full permutation CNOTs, $k=\Theta_\varepsilon(\sqrt{\log n})$ and $d\ge n^{1-\varepsilon}$. The constants depend on ε. |
| `ST-R007-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 125 | Set T = N ∘ Trₖ, with arbitrary entanglement between the main input and the discarded k-level input. For block length n and output trace distance e < 1 the worst minimum simulating rank is exactly ⌈r_ |
| `ST-R007-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 1200 | Universal product compatibility is exactly a closed window with idempotent restriction for finite recurrent classical windows. For monitored finite unitaries it requires a reducing window and scalar r |
| `ST-R007-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Report.md` : 1258 | There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics. Machine verifica |
| `ST-R007-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/logic/Foundations.md` : 47 | A static answer table cannot determine who must act, what they are authorized to learn, how to break ties, which future family to adopt, or whether an obligation exists. The optional-trace example is  |
| `ST-R008-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Grand62.md` : 23 | A record R preserves a question Q exactly when every two cases with equal R have equal Q. |
| `ST-R008-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Proof62.md` : 11 | The minimum number of supplementary labels is exactly $k_i$. Within any one fibre, distinct answers require distinct supplements. |
| `ST-R008-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Proof62.md` : 29 | Here the 60 two-label coordinates, the three-way choice and the sixteen-way choice give $2^{60}\cdot3\cdot16$. Since $2^{65}<3\cdot2^{64}<2^{66}$ the exact cost is 66 bits. |
| `ST-R008-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Proof62.md` : 39 | A global flip preserves every link. Conversely, if two assignments agree on all links, their difference is equal at adjacent sites and therefore constant around the ring. There are exactly two assignm |
| `ST-R008-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Science62.md` : 7 | Three codes are necessary, and the two named ownership flags attain the minimum of two fixed-width bits. |
| `ST-R008-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Method62.md` : 17 | Full-text traversal is distinct from independent line-by-line mathematical review. A reference to a prior proof does not mean it was rebuilt. |
| `ST-R008-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/Grand62.md` : 48 | A claim that the entire research archive compresses to 66 bits would be false. |
| `ST-R008-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/Findings.md` : 5 | A record can be adequate for each planned question separately and still fail when a different owner chooses the question later. |
| `ST-R008-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/Findings.md` : 32 | This proves 2⁸³ < 13,958,294,159,168,762,755,940,352 ≤ 2⁸⁴. Separately rounding each label would use 91 bits. |
| `ST-R008-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/Findings.md` : 30 | For a late question join cases x and y by an edge when some demand gives identical readings and different answers. A valid common label is exactly a proper coloring. |
| `ST-R008-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/results.txt` : 3 | Counter({2: 35, 3: 18, 4: 8, 16: 1}) 172 13958294159168762755940352 84 |
| `ST-R008-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/Findings.md` : 54 | The appended findings do not certify every historical claim or a deployed runtime. |
| `ST-R008-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/Findings.md` : 34 | The extra column called acquired is a supplied local index. It stands for information a real protocol would have to obtain. |
| `ST-R008-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/language.md` : 8 | At seven slots the global fixed-width minimum remains 21 bits despite the per-preparation erasures. |
| `ST-R008-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/BlindSpots62/recovery.md` : 13 | My independent refinement of all 32,768 six-slot tables gives 26,280 classes at length 14 and 26,282 at lengths 15 and 16. |
| `ST-R008-021` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/judgement.txt` : 1 | Equal records force equal decoder outputs. Conversely test whether a true witness exists in the fibre. Lean checks both implications for a Boolean target. |
| `ST-R008-017` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/Evidence.md` : 29 | Their product contains 55 binary factors in addition to the 18 ternary ones. This preserves the 84-bit price. |
| `ST-R008-018` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/studies.txt` : 17 | Across 62 independent studies the source gives fixed-length costs of 66 bits for its first designated demands, 67 for worst demands specified before encoding, 84 for late demands with their own side i |
| `ST-R008-019` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/studies.txt` : 9 | Suppose joining requests is commutative, associative and idempotent. Two requests have identical costs after every common future addition exactly when the same single additions are permanently free at |
| `ST-R008-020` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/studies.txt` : 11 | the exact closed cost for h ≥ 3 is 30 F(h−1) + 16 F(h−2), with F(1)=F(2)=1. |
| `ST-R008-023` | 2026-11-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/P35.md` : 17 | One hidden pattern of `k` heights among `N` is then found in at most `k × ⌈log₂ N⌉` questions, by halving. |
| `ST-R008-024` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/Evidence.md` : 23 | A related source is not evidence of exact priority. No exhaustive literature clearance is implied. |
| `ST-R008-022` | 2026-11-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/P35.md` : 3 | The held pair below reads at two chronological moments and is not to be built on. What is kept is 1.3, the same quantity at one moment. |
| `ST-R008-025` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-coverage-20261220/Equality.md` : 3 | For a full-support product law on finitely many bits X and a deterministic finite output Y, the following are equivalent. |
| `ST-R008-026` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-coverage-20261220/Equality.md` : 21 | For a fair four-bit input, checks.py enumerates all 65,536 truth tables, computes entropy and edge sensitivity from separate counts, and tests the fibre condition. Only ten attain equality. |
| `ST-R008-027` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-coverage-20261220/TwoFlags.md` : 3 | There are 63 distinct inputs. Every ten-bit difference occurs. An injective affine record therefore needs all ten bits. |
| `ST-R008-028` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-coverage-20261220/TwoFlags.md` : 17 | Thus two gates are optimal for the seven-bit output, even without requiring the first five output coordinates to be the indicated XOR. This lower bound is a written argument. |
| `ST-R008-029` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-coverage-20261220/Evidence.md` : 15 | Nothing in this pass recompiled proof projects or replayed experiments. |
| `ST-R008-032` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 36 | If a nonzero report $v$ is absent, quotient by the line it spans. Only zero and $v$ now map to zero. All new coordinates are XORs of old ones. Repeat until every nonzero report appears. At minimum wid |
| `ST-R008-033` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 66 | Thus **all differences occur** exactly when no three points form a strict chain. |
| `ST-R008-030` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 55 | Every nonzero difference occurs. Any affine compression would lose one. Yet one OR is enough for an optimal three-bit code, |
| `ST-R008-031` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 83 | For a nonempty finite order with independent fair activations, entropy is below two bits exactly for a chain. |
| `ST-R008-034` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 127 | Once the other inputs are fixed, the output either reveals bit $i$ or ignores it. Thus each subtracted term is $(1-I_i)h_2(p_i)$. Independence and determinism give the identity. |
| `ST-R008-035` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 136 | Every fixed pair of distinct strings can be separated by a polynomial-time singleton test. The pair has to move. |
| `ST-R008-037` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 185 | The SAT runtime argument and entropy extrema are written proofs. |
| `ST-R008-036` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-foundations-recheck-20261220/book.md` : 198 | The new Layer proofs check the finite algorithm. They do not assume or establish P ≠ NP. |
| `ST-R009-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Blueprint.md` : 5 | These are statements from the six frozen v7 blueprint chapters. The blueprint includes elementary lemmas, known results, conditional interpretations and candidate contributions. The original files con |
| `ST-R009-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Acquisition.md` : 46 | This calculation independently checks the numerical certificate given the reduction. It leaves the four-dimensional proof to the archived analysis. |
| `ST-R010-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Heritage.md` : 5 | **If two preparations look the same now, must they look the same after every allowed action?** A static measurement can lose information and still predict perfectly. |
| `ST-R010-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/focus.txt` : 61 | If the time translates of a charge commute with it at lags 1 through n−1 and anticommute at n, the operation algebra contains unital M_(2ⁿ). The dimension is divisible by 2ⁿ. |
| `ST-R010-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/focus.txt` : 26 | On one preparation, z scores after I,T,U,TU,UT,TUT determine v up to global sign. For D = ‖v−w‖² ‖v+w‖² the weighted score difference S satisfies 3D ≤ S ≤ 6D sharply. |
| `ST-R010-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Evidence.md` : 25 | Add a third unknown bit and keep the parity question on just the first two. Now the decision of when to switch to the third bit can depend on the intermediate evidence. The two menus tie through five  |
| `ST-R010-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/focus.txt` : 9 | For large N the maximizing row and column parity record of a label-disagreement square changes at every step from three labels through Q. Q = N/(ln N − 2 ln ln N + c + o(1)), with c = ln 2 for even N  |
| `ST-R010-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/focus.txt` : 1 | The stationary contraction gives D = βE. The cubic bound needs exp(3βE/4). With the corrected exponent 233 of 283 saved multiplier lists fail. |
| `ST-R010-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/focus.txt` : 97 | Bare nonemptiness permits a singleton. A symmetric self-silent comparison with a positive witness excludes it. Neither the comparison table nor the test of recovery specifies which allowed change actu |
| `ST-R010-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Evidence.md` : 9 | These are judgments about what to review for publication. Priority and peer review remain outstanding. |
| `ST-R011-001` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 557 | at one landing, a surface that could tell the two arms apart would register everything about a pattern of expression except its little squares: the part that is a down profile plus an across profile g |
| `ST-R011-002` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 597 | with the two arms told apart, the readings of a positive pattern single out exactly one pattern among all those that share them, the one in which the two arms are independent, and it can be written do |
| `ST-R011-003` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 429 | Between the pure wave and the first-order law, each step is a weighted mixture of the two, weighted by how much memory the headings keep. And the first-order law is the only point on that line at whic |
| `ST-R011-004` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 541 | in a flat slice the number two does not belong to sharp casting. It is the ceiling of the threshold for every medium that loses nothing, and a medium reaches it exactly when it delivers the same to ev |
| `ST-R011-005` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 565 | how a patch's reply is counted decides whether the cone has a threshold at all, not only where it sits. Counted as heard in full by every place, the threshold falls away as places are added behind eac |
| `ST-R011-006` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 405 | On three or more connected places, every settled pattern a balanced law can give, including the one in which the field's gradient is the settled gradient (C-046 item 4), is also given by driven laws. |
| `ST-R011-008` | 2026-11-11 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 327 | Lean: \`theory/proofs/lean/Obelisk/SurfaceBook.lean\`, outside the core build, 96 declarations, no gaps, only the three standard axioms; axiom report \`check/SurfaceBookAxioms.lean\`; independent revi |
| `ST-R011-007` | 2026-11-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 567 | Three encodings, none chosen.\*\* Which of the three a patch's reply follows, if any, the theory has not said. |
| `ST-R013-005` | 2026-11-14 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Origins.md` : 1781 | So with links the least an observer of the two sector masses can keep, over all irreducible laws with rates that are not negative, is exactly 2n − 1 of the n² numbers of the pattern. |
| `ST-R013-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Results.md` : 1049 | The quadratic geometry and reusable signs are given. The source additionally determines which global order restores the signed lifts. It does not derive split type from bare comparison. |
| `ST-R013-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Results.md` : 773 | Bare nonemptiness permits a singleton. A symmetric self-silent comparison with a positive witness excludes it. Neither the comparison table nor the test of recovery specifies which allowed change actu |
| `ST-R014-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 5 | The text below reproduces local statements and excerpts with white space normalized. Source notation is preserved. Follow the line reference for definitions, mathematical layout and proofs. An ellipsi |
| `ST-R015-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1199 | A cylinder carrying the \*\*same cells\*\* reproduces the cone's Gram matrix \`G\`. The reproduction is exact under one height substitution whenever modes factor as depth × angle × relative-radius pro |
| `ST-R015-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1201 | A declared physical constraint\*\* (gradient-energy budget, geodesic width, resolution), which a coordinate change does not preserve. Under its own budget the cone selects layout exponent α = 1 (\`m ∝ |
| `ST-R015-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 989 | All three operators have the \*\*exact same\*\* overlap Gram matrix and spectrum: \`\`\` B\_triv† B\_triv = B\_+† B\_+ = B\_-† B\_- = (u² + v²) I + u v (U + U†) |
| `ST-R015-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1287 | For the generator the engine runs, \`m′ = −(K + iH)m\`, isotropic noise \`D\_c = 2τ I\` (\`τ ≠ 0\`) makes \`τ C⁻¹ = K\` if and only if \`\[H, K⁻¹] = 0\`. Otherwise the Lyapunov residual is \`iτ(HK⁻¹ − |
| `ST-R015-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1135 | any observation family determined solely by 1- and 2-variable marginals is \*\*blind\*\* to order-3 statistical structure |
| `ST-R015-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1263 | A readout transported by the same unitary as the state is blind to which Hamiltonian ran. |
| `ST-R015-007` | 2026-11-24 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 1337 | This is not an upper bound in dimension four. A floating four-mode score about \`2×10⁻¹⁴\` above the upper endpoint was not a certified counterexample. |
| `ST-R015-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/Third.md` : 879 | Index status. Verify the scope in the document. |
| `ST-R016-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Report.md` : 271 | An injective m-bit XOR–AND encoder saving s = a+b−m > 0 bits needs ≥ ⌈(s+1)/2⌉ ANDs, or ≥ s in one parallel layer. With equal levels, minimum width b+1 costs exactly b−1 gates. For b=5, six bits cost  |
| `ST-R016-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Foundations.md` : 108 | Charge one unit per binary AND in a common straight-line encoder. XOR, constants and reuse are free. Require injectivity only on $S$. What happens off $S$ is irrelevant. |
| `ST-R016-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Foundations.md` : 23 | Pulling a reading back through one turn adds $B(u,q)B(q,x)$. Induction gives exactly the stated span. Two inputs agree on all future answers precisely when their difference lies in $L_h^\perp$. Count  |
| `ST-R016-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Foundations.md` : 97 | The shortest chain of width $d$ has $2^{d-1}$ points and attains the minimum. A $d$-point antichain attains the maximum. |
| `ST-R016-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/session.md` : 36 | On finite orbits the conditional law converges to uniform. On infinite orbits its largest atom tends to zero. In particular, convergence in total variation to a probability occurs exactly when the inf |
| `ST-R016-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Report.md` : 515 | Each composition accounts for $2^D\prod_i f_{a_i}$ tables and $\prod_i f_{a_i}$ predictive states. Subtract all proper compositions from $2^{\binom n2}$ to obtain $f_n$. The seven-slot count is 1,771, |
| `ST-R016-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Foundations.md` : 243 | The equivalences leave the existence of such a sequence open. Arbitrary advice by length also breaks the countable exhaustion argument for P/poly. |
| `ST-R016-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Report.md` : 1665 | Independent review here means separate derivation within this audit. There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder re |
| `ST-R017-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 3196 | For arbitrary finite sequences of such requests, the minimal predictive state is the following record. Begin with singleton intervals. Merge adjacent intervals if their cross pairing has any nonzero e |
| `ST-R017-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 97 | If a reversible machine must provide a bit after any allowed word of at most twenty commands, one six- preparation example requires 2,097,154 perfectly distinguishable states. Permitting three symbols |
| `ST-R017-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 1040 | This conclusion needs the specified extension rule. The mere existence of comparisons does not derive that rule. |
| `ST-R017-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 4961 | On any finite graph with odd girth g , two distinct sets of binary edge- labelled rows with identical histograms on every cut must differ by at least 2g−1 removed and inserted rows each. Equality hold |
| `ST-R017-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 1509 | At k/√log₂ n → c in (0,√2) the achieved distance exponent is 1−c²/2. Ordinary binary CSS hypergraph products have optimum min(½,1−c²/2) for fixed intrinsic W ≥ 5. |
| `ST-R017-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 1449 | There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics. Machine verifica |
| `ST-R017-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 2265 | Nine-mode entropy loses 240 of 283 multiplier lists after both corrections. |
| `ST-R017-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Audit.txt` : 1064 | An obligation to act, invocation, acquisition and a record of occurrence require explicit premises. No mandatory action follows from a comparison. |
| `ST-R018-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 266 | On finite orbits the conditional law converges to uniform. On infinite orbits its largest atom tends to zero. In particular, convergence in total variation to a probability occurs exactly when the inf |
| `ST-R018-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 1050 | For two levels of equal size b, every minimum-width encoder costs at least b − 1 ANDs. An OR flag attains it. All b + 1 outputs may be chosen freely. |
| `ST-R018-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 810 | Every nonzero difference occurs. Any affine compression would lose one. Yet one OR is enough for an optimal three-bit code, |
| `ST-R018-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 1363 | P = NP exactly when some such record never merges a live prefix with a dead one at the same formula and depth. |
| `ST-R018-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Coverage.txt` : 47 | Screens do not attest to the truth of a theorem. Some inputs are historical copies. |
| `ST-R018-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 950 | Charge one unit per binary AND in a common straight-line encoder. XOR, constants and reuse are free. Require injectivity only on S . What happens off S is irrelevant. The decoder is unrestricted. |
| `ST-R018-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 1533 | No inference from this encoder bound to a lower bound for deciding SAT is valid without an additional reduction that preserves costs. |
| `ST-R018-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Foundations.txt` : 1449 | The HC₄ record still gives 9 to 14 ANDs. Exhausting filtered profiles leaves the implication from arbitrary circuits to those profiles to prove. |
| `ST-R019-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 2222 | every integer T ≥ 1 the optimal reversible dimension is DT (G, r) = min(χ, r) + 2T +1 τr . |
| `ST-R019-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 3125 | The key point is that pulling sharp generators to sharp effects makes the channel multiplicative on their algebra. |
| `ST-R019-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 3794 | RA×B (P ⊗ Q) = RA (P ) ⊗ RB (Q) ​ ​ ​ 2 =P holds if and only if A is closed and PAA AA . Two ​ ​ tests suffice. |
| `ST-R019-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 1228 | For every k ≥ 3 and integer D ≥ 4, the minimum length of a binary ordinary CSS HGP with full GL logical permutation action, intrinsic generator weight at most five and distance at least D satisfies |
| `ST-R019-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 4357 | Verdict. Conjecture 33 is false. The side-channel note passes as a written argument, including the critical scale. Below I derive a further fixed-error law at that scale for an identity main channel.  |
| `ST-R019-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 4936 | Verdict. The formula survives the proof audit for every integer n ≥ 2 and ∣λ∣ ≤ 1. The manuscript's upper bound on auxiliary size is sharp on the intermittent branch. |
| `ST-R019-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 388 | Two hypotheses remain outside Lean. The theorem Phantom.Product.b03a has explicit arguments pk : PK and hll : HLL. The axiom printout lists only the standard three axioms because both are hypotheses. |
| `ST-R019-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Proofs.txt` : 2008 | The optional-trace example is a countermodel to deriving execution from these static premises. Authored F22 explicitly leaves the stronger enactment claim open. |
| `ST-R020-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 3949 | A record fails to recover a target precisely when equal records hide unequal answers. In finite signed logic, derivability is constancy on fibres. Deleting an essential reading exposes such a collisio |
| `ST-R020-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 3708 | Let W be distinctions to detect against zero. Assume a finite cover exists and allowed binary tests are closed under XOR. If d is minimum width, the minimum number of different nonzero reports over al |
| `ST-R020-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 5297 | For equal sides of size b, minimum width b+1 costs exactly b−1 ANDs, with no prescribed output coordinates. At b = 5 the 63 states therefore cost four ANDs at six bits, versus two at seven bits and ze |
| `ST-R020-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 3843 | For a nonempty order, entropy is below two bits exactly for a chain. Fix optimal affine width d ≥ 1 and vary the number of points. The sharp bounds are 2 − 2^(1 − 2^(d−1)) ≤ H ≤ d. They also hold for  |
| `ST-R020-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 2845 | For a finite simple graph without isolates, release one of r≥2 symbols identifying an endpoint to a reader who knows the edge. Allow every vertex-wise incidence selector. At horizon T≥1 the minimum re |
| `ST-R020-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 3325 | In the calibrated rank-two resolvent model the normalized one-port and full-pair optima both equal 1+η² through η=2√2 in arbitrary finite dimension. With δ=η²−8↓0 their excesses begin at δ²/384 and δ² |
| `ST-R020-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 4011 | P ≠ NP iff some NP language has a sequence of opposite-label input pairs on which every fixed P test eventually agrees. For an NP-complete language, equality of the classes is equivalent to zero worst |
| `ST-R020-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 1439 | Withdraw this certificate. Both corrections fail in 240/283 cases |
| `ST-R021-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/studies.txt` : 9 | Suppose joining requests is commutative, associative and idempotent. Two requests have identical costs after every common future addition exactly when the same single additions are permanently free at |
| `ST-R021-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/studies.txt` : 11 | Add a command clearing the hidden orientation. The observable still has 32 future classes, yet the exact closed cost for h ≥ 3 is 30 F(h−1) + 16 F(h−2), with F(1)=F(2)=1. |
| `ST-R021-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 10495 | Claim Every bracketing succeeds exactly when all prefix checksums including the empty prefix are distinct. A repeated checksum cuts out a zero-total interval that can be bracketed first. |
| `ST-R021-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 11416 | For a nonempty finite input set, the minimal fixed tag size is the ceiling of the log₂ of the largest fibre. A tag for the final composite works throughout a known chain. |
| `ST-R021-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 10285 | Claim Differences of two ideals are exactly the order- convex subsets. Every binary difference occurs iff the poset has no three-element chain. |
| `ST-R021-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 12117 | Every positive C¹ path γ is realized by c=γ′/γ, and a homothetically expanded reference cone gives the corresponding scaffold. The result proves a prediction limit and isolates the need for additional |
| `ST-R021-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 11040 | Claim A quarter-turn spacing argument optimized odd orders separately. The observed sum includes cross terms, invalidating the original simultaneous guarantee. |
| `ST-R021-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/Register.txt` : 10662 | The premise by itself supplies neither its filters nor its entropy, precision, or dimension bounds. |
| `ST-R021-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 16 | For every shorter horizon take the componentwise maximum of multiplicities demanded by inclusion and each command. The final sum of block sizes times multiplicities is the optimum persistent dimension |
| `ST-R021-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 12 | At horizon T≥1 the minimum reversible dimension is min(χ,r)+2^(T+1)τᵣ. Here χ is the chromatic number and τᵣ the fewest vertex deletions needed for r-colorability. |
| `ST-R021-011` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 21 | Merge adjacent intervals whenever a cross pairing is nonzero. The final cuts and the restrictions inside final blocks exactly determine every future response. |
| `ST-R021-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 22 | For a finite Markov chain with almost sure positive return to a nonempty window, the joint first-return kernel factors for every independent recurrent partner exactly when the window is closed and its |
| `ST-R021-013` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 8 | For identity on d levels this is ⌈(1−e)dⁿ/kⁿ⌉. At d=k=2 the rate is zero although quantum capacity is one. |
| `ST-R021-014` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/additions.txt` : 26 | Subgroup multiplication is possible while a strong monoidal functor with that quotient label map is impossible. |
| `ST-R021-016` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/essay.txt` : 49 | All 1,010 original file checksums match. Eight library records fall back to saved catalogue descriptions because five original or companion paths were unavailable. This edition did not rebuild Lean or |
| `ST-R021-015` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/essay.txt` : 35 | The original premise that positivity exists and the instruction that the dualities emerge precede these models. Binary extension, admissible changes and the law choosing an actual change are additiona |
| `ST-R023-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/Results.md` : 120 | All 1,010 original file checksums match. Eight library records fall back to saved catalogue descriptions because five original or companion paths were unavailable. This edition did not rebuild Lean or |
| `ST-R023-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/Results.md` : 86 | The original premise that positivity exists and the instruction that the dualities emerge precede these models. Binary extension, admissible changes and the law choosing an actual change are additiona |
| `ST-R024-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 789 | The output dimension bounds the transmission rate by $\log_2d$, attained by fixing the discarded input. At $d=k=2$ one qubit is transmitted perfectly and $R=0$. This audit's derivation also gives a fi |
| `ST-R024-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1251 | In both regimes $\Delta/D_\alpha\to\infty$. In particular the inequality fails for **every** minimization permitting $M$, on the very same distribution for a given order. |
| `ST-R024-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1115 | Promising that **each** of K four-letter blocks closes yields a direct sum, so the exact cost is 3K, the cover size is 2^{3K}, and the unrestricted cost on 4K letters is 4K−1_{K≡1 mod 3}. This derivat |
| `ST-R024-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 985 | This covers arbitrary orthonormal bases in the four blocks. At \(\alpha=1/3\), \(Q_{*,1}^3=5/12\), \(Q_{*,2}^3=3/16\), gain \(27/25\), and the test vector in the same compression bounds the least part |
| `ST-R024-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1417 | Thus the exact unrestricted optimum is $4p(1-p)=16/25$. The diagonal square-root Kraus operators on the 128-dimensional even sector satisfy the instrument condition, and each pair reader can be the un |
| `ST-R024-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1488 | With three bits compare {x,y,z} and {x,y,z,x⊕y}. They tie through five. At six the larger menu reduces minimax risk by exactly p(1−2p)(1−p)⁴. At p=0.1 that is 5.2488 percentage points. |
| `ST-R024-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 13 | **The biggest reversal is M16**. The identically prepared pure-state classification is already [Haug's Theorem 1](https://arxiv.org/html/2609.27128v1). The literal manuscript uses a different distribu |
| `ST-R024-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 748 | No fresh Lean build or replay of old project fixtures was performed. Formal statements were compared to their claims selectively. No label here guarantees axiom closure, compilation or absence of vacu |
| `ST-R025-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1592 | A fixed accepted prefix applies an invertible binary slot transformation, so every subsequent guard is a linear form in the initial alternating Gram entries. The equivalence class of a table $s$ is $s |
| `ST-R025-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1582 | Let $E$ be the least equivalence preserved and reflected by each action. Finite permutation or finite-dimensional unitary implementation is feasible iff $E\subseteq F$, equivalently when $F$ itself in |
| `ST-R025-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1780 | Then $\lvert U\rvert\le 2(2^m-1)$, equality coincides with positive-pair coverage of every nonsingular label, and equality forces two complementary maximal totally singular subspaces. Exactly one glob |
| `ST-R025-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/07.md` : 5 | With three bits compare {x,y,z} and {x,y,z,x⊕y}. They tie through five. At six the larger menu reduces minimax risk by exactly p(1−2p)(1−p)⁴. At p=0.1 that is 5.2488 percentage points. |
| `ST-R025-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/02.md` : 7 | The manuscript's Theorem A or `M01.part-free.7` identifies the least central and signed tensor-Pauli dimensions with $2^{r/2}$, where $r$ is the least rank of an alternating form on the quotient of th |
| `ST-R025-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1594 | The Lean declarations prove local crossing identities and residual-language necessity and sufficiency. The growing family, decoder and complexity bounds are written arguments. The proposed block compr |
| `ST-R025-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1780 | The result assumes a reusable parent sign and a supplied split binary quadratic type. |
| `ST-R025-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/Audit.md` : 1917 | **Superseded in its principal claim.** Tobias Haug submitted *Efficient Learning of Clifford-Scrambled Product States* on 22 September 2026 at 22:39:55 UTC. Its Theorem 1 proves the exact pure-state c |
| `ST-R026-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Side.md` : 9 | The output dimension bounds the transmission rate by $\log_2d$, attained by fixing the discarded input. At $d=k=2$ one qubit is transmitted perfectly and $R=0$. This audit's derivation also gives a fi |
| `ST-R026-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/binary-lcs-dimension-gap/binary-lcs-dimension-gap.tex` : 43 | Comparing the minimal unitary operator dimension $d_{\mathrm{unit}}$, the minimal central-commutator dimension $d_{\mathrm{cent}}$, and the minimal signed-Pauli dimension $d_{\mathrm{Pauli}}$, we prov |
| `ST-R026-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/binary-lcs-dimension-gap/binary-lcs-dimension-gap.tex` : 106 | For every $k\ge0$ there is a binary linear constraint system $S_k$ with $1201k$ variables such that \[ \du(S_k)=64^k,\qquad d_{\mathrm{cent}}(S_k)=\dP(S_k)=128^k \] |
| `ST-R026-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Forks.md` : 41 | For $y=x+e_i+e_j$, the reader contraction and Cauchy–Schwarz over all private branches with report $g$ give an upper bound $\sum_g\sqrt{\Pr(g\|x)\Pr(g\|y)}$ on the pair contribution. The six untouched b |
| `ST-R026-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/NPT.md` : 3 | Within the sources screened, the unequal-rank tensor-square example that excludes the entire PPT cone remains a distinct result. |
| `ST-R026-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/CSS.md` : 3 | The construction works in the stricter self-dual CSS model. The neighboring impossibility theorem and the examples together settle **existence at these four parameters**. No optimal length, asymptotic |
| `ST-R026-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Rigidity.md` : 5 | **Superseded in its principal claim.** Tobias Haug submitted *Efficient Learning of Clifford-Scrambled Product States* on 22 September 2026 at 22:39:55 UTC. Its Theorem 1 proves the exact pure-state c |
| `ST-R026-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Scope.md` : 30 | No fresh Lean build or replay of old project fixtures was performed. Formal statements were compared to their claims selectively. No label here guarantees axiom closure, compilation or absence of vacu |
| `ST-R027-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/binary-lcs-dimension-gap/part-seven.tex` : 11 | Let $S$ be a binary linear constraint system with at most seven equations that has a finite-dimensional operator solution. Then \[ \du(S)=\dP(S)\le 256 . \] If $S$ has at most six equations, then $\du |
| `ST-R027-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/binary-lcs-dimension-gap/part-seven.tex` : 1576 | Then $\du(S_\ast)=\dP(S_\ast)=256$. The incidence matrix has rank $6$ over $\F$, its only dependency is the set of the first five equations, which is odd, and $S_\ast$ has no classical solution. |
| `ST-R027-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/c76-borromean-gauging/c76-borromean-gauging.tex` : 205 | The chain $C$ is closed, and its pairing with $\omega$ equals $-3/2$. Hence $\omega$ is not a coboundary on $G$, and $\exp(2\pi i\,\omega)$ represents a nontrivial class in $H^4(G,U(1))$. |
| `ST-R027-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/even-clifford-harper/even-clifford-harper.tex` : 77 | For every $X\in\Cl_{2n}^+$, \[ \\|T_{3^{-1/4}}X\\|_4\le\\|X\\|_2,\qquad \\|T_{2^{-1/4}}X\\|_3\le\\|X\\|_2,\qquad \\|T_{2^{-1/4}}X\\|_2\le\\|X\\|_{3/2}. \] Each multiplier is the largest nonnegative one possible,  |
| `ST-R027-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/hc4-walsh-complexity/part-hc4.tex` : 303 | No XOR-AND circuit in normal form with $8$ AND gates computes $\HC_4$; that is, there are no $R,C,d,p,b,e$ as in Definition~\ref{t-def:circuit} with $n=12$, $s=8$ and $p\cdot x+b\cdot y(x)+e=\HC_4(x)$ |
| `ST-R027-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/hc4-walsh-complexity/part-hc5.tex` : 358 | Resting on exhaustive computation: the valuation statement of Proposition~\ref{h-prop:spectrum5} (all $2^{20}$ coefficients), the data of Certificate~\ref{h-cert:digits} ($\beta=3$, $\dim\mathcal R=14 |
| `ST-R027-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/hc4-walsh-complexity/part-intro.tex` : 106 | For $F_m=\bigoplus_{i=1}^m a_ib_ic_i$ on $3m$ bits and $1\le w\le3m-2$, $\J_w(F_m)=2m-\lfloor2(w-1)/3\rfloor$; moreover $\J_{3m-1}(F_m)=1$ and $\J_{3m}(F_m)=0$. |
| `ST-R027-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/binary-lcs-dimension-gap/part-seven.tex` : 28 | Every branch is proved in this paper, by written arguments combined with computer-assisted certificates (Section~\ref{s-subsec:certs} and Certificates~\ref{s-cert:m6p}, \ref{s-cert:sevcover}--\ref{s-c |
| `ST-R028-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/holonomy-cut/holonomy-cut.tex` : 131 | A single-wire $Q_8$ program of any length has Klein coordinates of $\F_2$-degree at most $1$ and a central sign of degree at most $2$, so it computes neither $\AND_3$ nor $\AND_5$; Barrington's compil |
| `ST-R028-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/holonomy-cut/holonomy-cut.tex` : 619 | On $\mathcal{S}_N$, any $1$-cochain with $\mathrm{Hol}_G(\mathcal{S}_N, a, f) = e$ for all $f < 2N+3$ forces $\mathrm{Hol}_G(\mathcal{S}_N, a, 2N+3) = e$ |
| `ST-R028-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/hyperbolic-quadric-supersaturation/hyperbolic-quadric-supersaturation.tex` : 38 | For every $m\ge 2$ and every $1\le k\le q/4$, where $q=2^m$, that number is at least $kT_1-k(k-1)$, with $T_1=q(q+2)/8$ the number forced by a single insertion. The bound is sharp. |
| `ST-R028-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/parity-wyner/parity-wyner.tex` : 23 | For $n\ge 3$ the optimization over conditionally independent representations collapses to the lower convex envelope of one scalar entropy function. A tangent from the origin determines a unique transi |
| `ST-R028-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/Forks-pauli-shell-separation.tex` : 52 | Its weight-two shell has vector value at least $1/\sqrt{29}$ and operator value at most $(3/r)^{1/4}$, and the gap extends to every even weight. |
| `ST-R028-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/Forks-stabilizer-pair-shell-ceiling.tex` : 47 | Every instrument whose Kraus operators are flat on an affine support, and in particular every instrument with stabilizer Choi vectors, has average contrast at most $13148/78125$. The bound is attained |
| `ST-R028-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/holonomy-cut/holonomy-cut.tex` : 922 | The period-3 staircase and the Dickson synthesis of Remark~\ref{rem:staircase} are computations, not kernel theorems. |
| `ST-R028-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/work/branch/papers/hyperbolic-quadric-supersaturation/hyperbolic-quadric-supersaturation.tex` : 981 | Whether \eqref{eq:main} remains the minimum for $q/4<k\le q/2$, or other configurations compete, is open. |
| `ST-R029-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Freeze.md` : 3 | For each fixed $0<\eta<1$ there are positive CSS families on $n$ qubits with $k=\Theta_\eta(\sqrt{\log n})$, every logical linear reversible map realized by a physical permutation, check weight and to |
| `ST-R029-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/HLL.md` : 3 | **Claim.** There are binary CSS LDPC codes with exactly one logical qubit and $d=\Theta(N/\log N)$. |
| `ST-R029-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Audit.md` : 248 | Squared overlap with a maximally entangled vector of dimension $L$ is at most $d^n/L$ by Cauchy–Schwarz on the Schmidt coefficients. Thus $1-e_{\rm code}^2\le d^n/L$ proves $Q=\widehat Q=\log_2 d$. Al |
| `ST-R029-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Decisions.md` : 35 | Let $t=\|\lambda\|$. The exact auxiliary alphabet minimum is one at zero, $1+2^{n-1}$ on the open intermittent branch, and $2^{n-1}$ everywhere else. |
| `ST-R029-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Decisions.md` : 37 | On pure fixed-parity six-mode states the minimum is $23/128$. The much stronger editorial case is a direct sum-of-squares identity with a covariance remainder. |
| `ST-R029-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Integrity.md` : 24 | Independence here concerns derivation and source selection. The reviewers can share model errors. The mathematical arguments are written proofs except where a particular kernel or computation is ident |
| `ST-R029-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Freeze.md` : 5 | Use [Panteleev–Kalachev, Theorem 1](https://arxiv.org/pdf/2012.04068#page=2) and [Hsieh–Li–Lin v2, Theorem 5.1](https://arxiv.org/html/2510.09601v2#S5). For the first input only its parameters and CSS |
| `ST-R029-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Integrity.md` : 18 | At original lines 1168 and 1194 the masks in dot10_t10z3 and dot10_t10x2 are 368 and 804. The checks actually applied are 337 and 773. |
| `ST-R030-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/S1.md` : 21 | Thus $1-e_{\rm code}^2\le d^n/L$ proves $Q=\widehat Q=\log_2 d$. Already $d=k=2$ has $R=0$ and $Q=1$. |
| `ST-R030-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/S1.md` : 37 | Let $d,k\ge2$, $\sqrt n t_n\to c\in(0,\infty)$, and fix $0<e<1$. With $\Phi$ the standard Gaussian CDF write |
| `ST-R030-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md` : 3 | The formula survives the proof audit for every integer $n\ge2$ and $\|\lambda\|\le1$. The manuscript's upper bound on auxiliary size is sharp on the intermittent branch. |
| `ST-R030-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md` : 32 | Every optimizer induces **the same distribution of conditional mean vectors**. Its mass at zero is $1-\alpha$. |
| `ST-R030-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Quantum.md` : 7 | The minimum purity is $23/128$ and maximum magic entropy is $\ln(128/23)$. Modulo scalar phase there is one Spin(12) orbit in each parity, exchanged by a Majorana. |
| `ST-R030-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Quantum.md` : 49 | The two-copy result is **every unrestricted optimal joint reference is NPT** on the bit–qutrit example for $0<\alpha<1/2$. This does not assert that the same observable detects every basis choice. |
| `ST-R030-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Quantum.md` : 95 | Otherwise evaluation at zero gives $C_k=1+kr$. The flagged two-atom family attains it. |
| `ST-R030-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Quantum.md` : 3 | Written mathematical audit, exact finite algebra and targeted primary literature checks. No Lean replay, external submission or priority certification. |
| `ST-R031-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1185 | At trace-distance tolerance $0\le\varepsilon<1$, the worst-case minimum input rank for $n$ uses is exactly $\max\{1,\lceil(1-\varepsilon)d^n/k^n\rceil\}$. |
| `ST-R031-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1293 | For named adjacent positions holding x,y, output B(x,y). A zero leaves the frame fixed. A one replaces the pair by (x+y,x). For arbitrary finite sequences of such requests, the minimal predictive stat |
| `ST-R031-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1401 | On any finite graph with odd girth $g$, two distinct sets of binary edge-labelled rows with identical histograms on every cut must differ by at least $2^{g-1}$ removed and inserted rows each. |
| `ST-R031-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1141 | The strongest new result in this pass is a family of binary CSS phantom codes with **check weight and total qubit degree at most nine**, growing distance **$d=\Omega_\epsilon(n^{2/3-\epsilon})$**, and |
| `ST-R031-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1169 | In the phase-free binary stabilizer model with mixed Pauli checks allowed, Pauli weight counting a Y as one site, and a spanning generating set of weight at most $W$, the **minimum length is exactly $ |
| `ST-R031-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1243 | **Do not submit the nine-mode extension.** The first diagnosis counted 233 invalidated multiplier lists. Recomputing the auxiliary residuals after both required changes invalidates **240 out of 283**. |
| `ST-R031-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 24 | Verdicts are bounded by the sources examined. SOTA-NEW means a specific delta survived this search. AHEAD-OF-CURVE marks a substantial structural consequence or explicit open case with direct evidence |
| `ST-R031-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1525 | The current [foundations study](../obl-settlement-20261220/foundations/FOUNDATIONS.md) gives models in which a comparison leaves several continuations admissible. A transition is forced only when the  |
| `ST-R032-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2445 | The equivalence class of a table $s$ is $s+W(s)^\perp$, with $W(s)$ spanned by all guards reached from $s$, including refused requests. A family of size $2^{(n-2)(n-3)/2}$ has only the first position  |
| `ST-R032-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2435 | For total deterministic finite actions $f_a$ and an output question $h$, let $F$ be equality of answers under all suffixes, including the empty one. Let $E$ be the least equivalence preserved and refl |
| `ST-R032-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2341 | With three bits compare {x,y,z} and {x,y,z,x⊕y}. They tie through five. At six the larger menu reduces minimax risk by exactly p(1−2p)(1−p)⁴. |
| `ST-R032-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 1862 | For a normalized pure state of either fixed parity on six complex modes, form the first marginal after the balanced fermionic beam splitter on two identical copies. Its purity satisfies $\nu_2\ge23/12 |
| `ST-R032-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2753 | Equality of the real Gram kernels gives a real linear isometry between the spans, by mapping each finite linear combination to the corresponding combination. The weighted map is therefore √6 times the |
| `ST-R032-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2461 | These computations inherit the global unique-menu decision and a programmed starting graph. No spontaneous controller formation or hardware-cost bound follows. |
| `ST-R032-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Coverage.md` : 31 | The current [foundations study](../obl-settlement-20261220/foundations/FOUNDATIONS.md) gives models in which a comparison leaves several continuations admissible. A transition is forced only when the  |
| `ST-R032-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` : 2770 | **Superseded in its principal claim.** Tobias Haug submitted *Efficient Learning of Clifford-Scrambled Product States* on 22 September 2026 at 22:39:55 UTC. Its Theorem 1 proves the exact pure-state c |
| `ST-R033-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Guard.md` : 5 | For arbitrary finite sequences of such requests, the minimal predictive state is the following record. Begin with singleton intervals. Merge adjacent intervals if their cross pairing has any nonzero e |
| `ST-R033-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Emergence.md` : 17 | On any finite graph with odd girth $g$, two distinct sets of binary edge-labelled rows with identical histograms on every cut must differ by at least $2^{g-1}$ removed and inserted rows each. Equality |
| `ST-R033-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Problems.md` : 33 | In the phase-free binary stabilizer model with mixed Pauli checks allowed, Pauli weight counting a Y as one site, and a spanning generating set of weight at most $W$, the **minimum length is exactly $ |
| `ST-R033-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Priority.md` : 24 | For \(0\le e<1\), \(r_N(n,e)=\lceil(1-e)d^n/k^n\rceil\). At \(d=k=2\), the fixed discarded register permits noiseless one-qubit transmission while every output already has a pure exact preimage. This  |
| `ST-R033-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Integrity.md` : 5 | **Do not submit the nine-mode extension.** The first diagnosis counted 233 invalidated multiplier lists. Recomputing the auxiliary residuals after both required changes invalidates **240 out of 283**. |
| `ST-R033-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/notes/Delta.md` : 13 | The source computation for the undressed ansatz survives, with a missing positive spectator factor when embedded in additional modes. The audit establishes local refutation of the wider stationary cla |
| `ST-R034-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Report.md` : 3 | **Decision.** Lead with simultaneous near-linear distance and every in-block CNOT by permutation. |
| `ST-R034-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Converse.md` : 9 | In particular the logarithm in base two equals $\log D+\max\{\log D,k^2/2\}+O_W(k)$ uniformly. The lower bound does not require physical permutations to preserve a supplied presentation or to lift fro |
| `ST-R034-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Report.md` : 43 | **Two hypotheses remain outside Lean.** The theorem `Phantom.Product.b03a` has explicit arguments `pk : PK` and `hll : HLL`. The axiom printout lists only the standard three axioms because both are hy |
| `ST-R034-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Report.md` : 31 | Beating $7/8$ here would surpass the construction. An unrestricted multiplicative converse on the log scale would certify optimality. Neither follows from this audit. |
| `ST-R034-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Flags/ConverseReview.md` : 22 | At distance one, take \(A\) with one column and no rows, and \(B\) the weight-three parity presentation of the unreplicated binary simplex. The resulting Z-only code gives a counterexample to extendin |
| `ST-R034-006` | not stated |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/inputs/deep-research-report.md` : 144 | > for a Pauli/Clifford word projection that preserves a set \(S\) of words exactly and kills the rest, complete positivity forces \(S\) to be multiplicatively closed; in the full binary word algebra,  |
| `ST-R034-007` | not stated |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/inputs/deep-research-report.md` : 69 | is positive, unital, trace-preserving and idempotent but generally **not completely positive** for \(d\ge2\); one reference qubit detects the failure with negative mass \(1/4\). Thus “locally sufficie |
| `ST-R034-010` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/inputs/expanded-library.md` : 11 | The searchable reader contains **269 individually catalogued entries and 43,114 additional searchable evidence records**. |
| `ST-R034-008` | not stated |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/inputs/deep-research-report.md` : 140 | This result is marked in the thread as “paper-level, not Lean”; it must therefore be treated as a candidate theorem, not as kernel-checked Obelisk. |
| `ST-R034-009` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/inputs/expanded-library.md` : 240 | There were also deferred large archive streams, inaccessible or incomplete Git histories, corrupt containers, bounded conversation screening, and binary documents without general OCR. I documented the |
| `ST-R034-011` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/INDEX.md` : 3 | Eight standalone local LaTeX manuscript and reproducibility-bundle packages for the cold-audited `LOCAL-VERIFIED` results. Each bundle contains `main.tex`, `refs.bib`, `lean/`, `scripts/`, `VERIFY.sh` |
| `ST-R034-013` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/INDEX.md` : 18 | Each `VERIFY.sh` checks `shasum -a 256 -c SHA256SUMS`, runs the LaTeX syntax & integrity check, and executes the Python verification suite. Set `RUN_LEAN=1` when running `VERIFY.sh` to also cold-compi |
| `ST-R034-012` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/INDEX.md` : 17 | `pdflatex` is not installed on this host; all 8 `main.tex` + `refs.bib` files were verified via Python for balanced `{}` braces, balanced `\begin{...}`/`\end{...}` environments, valid `\cite{...}` and |
| `ST-R035-001` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1499 | For binary answers, the graph quantity is the odd-cycle transversal number. The theorem explains precisely when a finite release alphabet creates an exponentially growing reversible memory requirement |
| `ST-R035-003` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1526 | Allow every initial quantum state, a fixed initial compression channel, one fixed unitary per command and a final measurement. Assume the required measurements remain sharp when pulled back through th |
| `ST-R035-002` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Companion.md` : 356 | One qubit passes through perfectly. The discarded qubit supplies a purification of the desired output. A pure input can therefore simulate every required output while the channel retains one qubit of  |
| `ST-R035-004` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1427 | The arbitrary-\(\varepsilon\) Lean theorem is a fully checked implication with two explicit mathematical inputs, PK and HLL. The independent written route removes HLL from its argument, but that repla |
| `ST-R035-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1952 | **An arbitrarily large exact memory requirement can coexist with less than two bits of Shannon entropy.** |
| `ST-R035-006` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1723 | Comparison alone does not force intervention. The existence of a transformation does not force its occurrence. Predictive equivalence does not establish identity of physical realizations. A binary pai |
| `ST-R035-008` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 2335 | This supplies a precise lower-bound target. It does **not** establish \(P\ne NP\). The unresolved obligation is proving the existence of the required escaping sequence against every admissible record. |
| `ST-R035-007` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` : 1639 | **Failed certificate.** Both corrections invalidate 240 of 283 saved multiplier lists. The earlier count of 233 covered only the first correction. |
| `ST-R036-006` | 2026-12-21 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` : 1342 | The new universal results have not received complete Lean formalization or independent external peer review. |
| `ST-R036-005` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/branches/tensorlean.md` : 59 | The proofs assume deterministic responses and a declared interface. They do not infer an obligation to act. |
| `ST-R036-012` | 2026-12-20 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/later-versions/GrandRead/Language2.md` : 21 | The two possibilities are identity and the transvection $T_a$. Preservation of $B(a,x)$ alone constrains neither choice nor the function $f$. |
| `ST-R037-001` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 15 | From that pair, with positivity and one comparison against the state both dualities keep, comes a single remainder form $D = \rho - h\,\omega$. |
| `ST-R037-004` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 842 | Then every two ports anticommute and every port is balanced ($U_0 P_i U_0 = Q_i$). That is $n(n-1)/2 + 1$ equalities, with no angle or cone among the premises. |
| `ST-R037-005` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 1058 | A classical model with $n + 1$ states holds all $2n$ preparations exactly when a Hadamard matrix of order $n + 1$ exists |
| `ST-R037-006` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 1496 | A star of three cells is flat. Around any triangle of cells the holonomy has $H^2 = -1$ and $H \ne \pm 1$, whatever the ports: a quarter turn. |
| `ST-R037-003` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 1601 | C66 is NEW only given its two remaining certificates. C90 is NEW only in its sufficient direction; its necessity rests on certificates not formalised. The main theorem itself is a JOIN. |
| `ST-R037-007` | 2026-12-08 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/THEORY.md` : 143 | REMAINING GAP: the exact n-1-per-step growth of the JOINT pair-Krylov rank (*). Verified n=2..16 (two primes) and exactly over Q to n=8; no completed general-n proof yet. |
| `ST-R037-002` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/DRAFT.md` : 50 | A point $(r, \theta, h)$ of the invariants is read with a pair $(x, z)$ with $r^2 = x^2 + z^2$. *Stated choice (the normalisation and the chart).* |
| `ST-R037-008` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-target/general-theory/NOVELTY.md` : 34 | C49 part 1 (Benatti–Chruściński–Nichele 2024, Ex. 2); C63 Q₈ part (Yu 2022); |
| `ST-R038-001` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 217 | **Proved:** the four points form a harmonic quadruple (`harmonic_forced`); the only linear lifts of the two dualities are multiples of `Z` and `X` (`lift_fixing_pair_is_Z`, `lift_fixing_other_pair_is_ |
| `ST-R038-002` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 319 | (`pairingMirrors_closure_infinite`). So in this family the levels with a finite group of pairing mirrors are `n = 3` (one channel) and `n = 4` (the Ising line). |
| `ST-R038-003` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 1641 | One bit on both sectors of `U` forces `UV + VU = 0`, and conversely. With `Forms.ResponseSufficiency.quadratic_law` this gives `(Σ xᵢUᵢ)² = \|x\|²`, the round cone, from one-bit equalities alone. |
| `ST-R038-004` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 2551 | So for `0 < a, b ≤ 1` and `0 ≤ λ ≤ 1/2` a common three-state model holding the diamond exists exactly when `a⁻² + b⁻² ≥ 4` (`common_memory_iff`). |
| `ST-R038-005` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 2139 | **For `n ≥ 11` the theorem is conditional.** `SheetsDisjoint n` is proved in Lean at `n = 2..10` and checked exactly at `n = 3..25`. |
| `ST-R038-007` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 188 | Under that labelling the boundary is the diagonal and is not a Lagrangian subgroup (`Bridges.Exchange.diagonal_not_isotropic`). So "a Lagrangian subgroup is a way the two fields meet" is not a theorem |
| `ST-R038-006` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 2161 | *Supplied / collision:* at `n = 3`, rings `(1, a, b)` with `a ≈ 4.368125066122962672410741923268800161945`, `b ≈ 24.21758396152214904552342887008266695888` (`1 < a < b`, faces averaged), the sheets sh |
| `ST-R038-008` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 430 | **Next:** a law inside the derivation that makes those two-cell flows happen (without it, the relational coordinate is imported, as in the source document) |
| `ST-R039-001` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 3016 | every nonzero `ℚ/ℤ` class on `(ℤ/2)ⁿ` vanishing on every proper subgroup has degree `≥ 2ⁿ − 2` (`ladder_bound`, `ladder_bound_bock`), its Bockstein in degree `2ⁿ − 1` is the product `L` of all nonzero |
| `ST-R039-002` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 3439 | `ω₅ = (x ∪ x ∪ y)/2 ∪ t₈`, with `t₈` the carry of `ℤ/8`, is a 5-cocycle (`om5_cocycle`, cup of cocycles), nonzero (`om5_nonzero`: the Tor cycle `U × [g] + cyc4 × V` with `∂U = 8 cyc4`, closed piece by |
| `ST-R039-003` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 2911 | 67 self-dual codes (45 odd, 22 even); the annulus counts `\|C ∩ D\|` over the 2025 ordered odd pairs are 1, 2, 4, 8, 16 with multiplicities 432, 720, 612, 216, 45; the residual fusion `A(C) = K^⊥/K` (`K |
| `ST-R039-008` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 4303 | the `A₃` path vectors satisfy `⟨E_m(p), E_m(q)⟩ = δ^{loops(p,q)}` (`δ² = 2`) for every valid non-crossing pair on `2m` endpoints, making the real `√2` loop Gram matrix positive semidefinite of exact r |
| `ST-R039-006` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 3939 | A fusion rule among channels does not by itself force any state to be kept between uses: each use can run on a fresh resource that is then discarded, and every fusion identity still holds. |
| `ST-R039-007` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 4162 | No framework built from non-negative or order data yields indivisible memory, a time orientation or the `Q₈` class. A process whose steps are row-monomial (each row has at most one nonzero entry: mono |
| `ST-R039-004` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 4290 | - Contact at the boundary: sealed, or exchange (mass or amplitude); may the fields join at `A` alone; may an instrument compare across cells (joint port). - Zero-departure cells: weight zero, half or  |
| `ST-R039-005` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/OPEN.md` : 3499 | No law of time is chosen by the invariants (heat transport and unitary evolutions are carried only as declared readings in `Obelisk/Readings/` and `engine/`). |
| `ST-R040-001` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 164 | So every definition in the locked file (`Obelisk.apex`, `Obelisk.InInterior`, `Obelisk.OnLateralInterface`, `Obelisk.IsExteriorSite`, `Obelisk.InCone`, `Obelisk.IsCell`) is equivalent, under the chart |
| `ST-R040-004` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 1070 | That is $n(n-1)/2 + 1$ equalities, with no angle or cone among the premises. The key step is spreading: a balanced port with a finite corner turns one bit on the $+$ sector alone into one bit on both. |
| `ST-R040-005` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 310 | Linearity and the comparison with $\omega$ are both needed. Without the comparison with $\omega$ the boosts $(ar + bd,\; br + ad)$, $0 \le a < b$, qualify. Without mixtures $(d^2, r^2)/(r + d)$ rescal |
| `ST-R040-006` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 1491 | Let $n$ mutually anticommuting dualities be prepared at $\pm e_i$ (full contrast) and read by $n$ probes. A classical model with $n + 1$ states holds all $2n$ preparations exactly when a Hadamard matr |
| `ST-R040-007` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 630 | So a $1+1$-dimensional boundary with either symmetry has every abelian subgroup anomaly-free while the whole group is anomalous, and torus partition functions read nothing. |
| `ST-R040-008` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 2073 | Around any triangle of cells the holonomy has $H^2 = -1$ and $H \ne \pm 1$, whatever the ports: a quarter turn. |
| `ST-R040-002` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 46 | A state is compared with $\omega = \tfrac12 I$, the unique normalised form both dualities keep, through the remainder $D = \rho - h\omega$ with $0 \le h \le 1$. |
| `ST-R040-003` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/THEORY.md` : 191 | **Status: JOIN.** The geometry is classical: binary forms and $2\times 2$ Hermitian forms as Minkowski space (Gauss; Penrose–Rindler), and $h_{\max} = 2\lambda_{\min}$ as the largest weight of the max |
| `ST-R041-001` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1365 | In Lean, over any module V over ZMod 2 (any dimension) with a nondegenerate bilinear form B, a deterministic rule on finite lists that commutes with every transvection E_q(x)=x+B(x,q)q always outputs  |
| `ST-R041-002` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1365 | A two-input rule G constrained only on pairs with B(x,y)=1 can only return 0, x, y or x+y; if one such pair gives an answer different from 0 and both inputs, then G(x,y)=x+y on every positively paired |
| `ST-R041-003` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 741 | it proves that for any deterministic machine with three questions X, Z, Y and at most four states, if all four specified 8-bit adjacent-disagreement records occur on the fixed word XZYZYXYXZ, then the |
| `ST-R041-004` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1057 | No: with 'allowed' meaning E implies B=1 and E is invariant under every simultaneous transvection, both the empty relation and E = {B=1} are allowed on the same form, so no readout of B alone decides  |
| `ST-R041-005` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1594 | that these tests separate all distinct futures if and only if replay holds after every history (uu ww ~ u for all u, w), for a finite question list and, using classical choice, for an arbitrary questi |
| `ST-R041-008` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 15 | The summaries of each study were written by agents that read the study; they are a guide to the files, not a check of them. |
| `ST-R041-006` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1631 | It does NOT derive any of this from a bare otherness relation: the README itself says a symmetric irreflexive relation has no dynamics, cost or size bound, so the deterministic binary-answer instrumen |
| `ST-R041-007` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 817 | The falsification run (36 reports) concludes 'the unconditional reconstruction fails' and gives Lean countermodels (a direct detector with acceptance 721/1458, and a vacuum wave). It did not show that |
| `ST-R042-001` | 2026-12-13 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 2483 | a written proof classifies every deterministic response F_q on active targets that passes 'no new witness' and 'positive comparisons survive' as F_q(x) = x + e(q)B(x,q)q with one free bit e(q) per con |
| `ST-R042-003` | 2026-12-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1710 | any deterministic machine that reproduces the nine native records (ii gives 0, ijki gives 110) has at least four reachable states; any such machine in which two different observable futures can later  |
| `ST-R042-004` | not stated |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 1646 | For the nine three-name records (ii gives 0; ijki gives changes 1,1,0 for distinct i,j,k on Fin 3) no such greatest common identification exists: the four-state rule merges the empty history with XX,  |
| `ST-R042-005` | 2026-12-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 2876 | For any Algebra W (symmetric, zero-diagonal, separating Boolean test with XOR join law; no finiteness) and any x with B.test d x = true: there is a map f on the witnesses of d with f(f t) = t+d for al |
| `ST-R042-006` | 2026-12-11 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 3298 | In written proofs (switches.md, rounding.md, exclude.md, uniform.md, small.md), it claims that for all sufficiently large N the alphabet sizes where the winning parity record changes form exactly the  |
| `ST-R042-007` | 2026-12-12 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 2018 | the condition that a single Boolean decoder of the scanned T-gap reproduces the bit [1 <= scanned H-gap] for every event and every trial (three cyclic coordinate planes, both orientations, every boost |
| `ST-R042-008` | 2026-12-16 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 15 | The summaries of each study were written by agents that read the study; they are a guide to the files, not a check of them. |
| `ST-R042-002` | 2026-12-13 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/codex-studies/README.md` : 2487 | Everything is inside the completed binary model: a nondegenerate alternating bilinear form B over GF(2) on a nonzero space, reports added by XOR, identical profiles identified. The README states bare  |
| `ST-R043-001` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-frontier-referee.md` : 102 | `foundation/Probe.lean` (fresh `Probe.log`, `[propext, Quot.sound]` — **no `Classical.choice`**) proves `comp_iff : Composable f ↔ Uniform f` (L313), `triangle : Exact f ↔ Doubles f ∧ Return f ∧ Live  |
| `ST-R043-002` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-frontier-referee.md` : 104 | **no condition assumes a group, inverse, sign register, or state count.** `f : List Bool → X` is an arbitrary deterministic reading into any type `X`; `Doubles` ($pAA \sim pBB \sim pABAB$ for all $p$) |
| `ST-R043-003` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-pass2-referee.md` : 187 | `Probe.lean` (727 lines, 48 theorems, fresh `lean.log` `05:48:33`, **50 axiom lines, `bad = 0`**): proves the agreement law cannot be forced from static Obelisk primitives alone via explicit monotone  |
| `ST-R043-004` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-pass2-referee.md` : 132 | Proves on $P = \mathbb{Q} \cup \{\infty\}$ with harmonic exchange $s_{ab}(x)$ and frame group $G$ that two disjoint unlabelled port sets (6 ports vs. 7 ports) can each reconstruct the entire shared re |
| `ST-R043-005` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-frontier-referee.md` : 94 | **Headline vs. proved:** Matches ("seven participants are necessary and sufficient for indefinitely continuing handoffs; an exact global symmetry cannot be broken"; necessity is exhaustive through $n  |
| `ST-R043-006` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-pass2-referee.md` : 176 | showing that under symmetric alternating compatibility `B`, XOR exchange makes an actor's distinct-rival blocking capacity equal its own charge, with the explicit converse proved in Lean. |
| `ST-R043-007` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-overnight-four-upgrades-referee.md` : 29 | **`LastTick.lean` (`LastTick.exact`):** Not a combinatorial toy—for every $d = n+1 \ge 1$, `LastTick.model n` constructs a genuine finite-dimensional Hilbert-space `ClockDevice (EuclideanSpace ℂ (Fin  |
| `ST-R043-008` | 2026-12-18 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-week-rundown-2026-12-16/verification/dec18-pass2-referee.md` : 4 | Strictly read-only audit on frozen copies in `/tmp/dec18-pass2/` (**4,069 files**, 97.08 MB, `0` changed / `0` missing on final hash check; zero writes to `obelisk-v7`, `obelisk-v6-wt`, `obelisk-front |
| `ST-R043-009` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` : 56 | Individual wordwise 3-state realizability holds iff a b ≤ 1/√3, whereas common reusable 3-state realizability holds iff a⁻² \+ b⁻² ≥ 4 (otherwise 4). Throughout {a b ≤ 1/√3, a⁻² \+ b⁻² \< 4} (balanced |
| `ST-R043-012` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` : 104 | `(v1, none)` and `(v2, none)` agree on `[]` and on **every depth-1 action**, yet split under the **depth-2 replay** `approve; select(v1)`, forcing **6 classes** (⌈log₂ 6⌉ \= 3 bits) and rejecting 1-bi |
| `ST-R043-010` | 2026-12-11 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/obelisk-clifford-composition-theorems.md` : 188 | Thus no purely classical measurement record, however large, can mediate an unbiased transfer with nuclear norm greater than one on an arbitrary unknown quantum input. Sufficiency already follows from  |
| `ST-R043-013` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Von-19Dec/N12-global.md` : 9 | In the even sector the optimizers form a single $\mathrm{Spin}(12)$ orbit up to phase, represented by $(\|0^6\rangle+\|1^6\rangle)/\sqrt2$. The odd orbit is its image under one Majorana. |
| `ST-R043-014` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Von-19Dec/Side-channels.md` : 61 | After regularization, $I_{\rm cov}^{\infty}$ therefore transforms by the same positive-part subtraction as $R$. **If the proposed replacement equality holds for $N$, it holds after adjoining any such  |
| `ST-R043-015` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Von-19Dec/S2-averaged-faces-n3-counterexample/DRAFT_OPEN_ENTRY.md` : 10 | **Supplied.** Strict ring increase and face averaging are NOT enough at n = 3. Collision: rings (1, a, b), |
| `ST-R043-016` | 2026-12-19 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md` : 25 | Proves `SheetsDisjoint n` and the hypothesis-free `cone_blind_over_time_eq_zero` for n = 11, 12 only. |
| `ST-R043-011` | 2026-12-11 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/obelisk-clifford-composition-theorems.md` : 9 | This note adds the requirement of ordinary quantum composition with arbitrary reference systems. It does not derive that requirement from sovereignty, Markovianity, or affine reciprocal preparations. |
