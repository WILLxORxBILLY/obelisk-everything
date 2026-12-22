# The 20 catalog groups

Indented lines quote the local compiler metadata. Following paragraphs give scope checks against [StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean). A listed anchor is a claim of the catalog.

## 1 DTM 

    ObeliskStandardComplexity.DTM / countable_DTM
    100% computable deterministic transition step; countable machine descriptions (Countable DTM) enable exhausting finite test panels.
    Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.
    Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

Deterministic machine with input, witness and work tapes.

## 2 DTIME(t(n)) 

    ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE
    Implements decide(L, O(t(n))); satisfies DTIME(t) subseteq DSPACE(t).
    Worst-case deterministic step count across all inputs of length n.
    Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

One uniform time bound on all inputs.

## 3 NTIME(t(n)) 

    ObeliskStandardComplexity.NTIME
    Existential completion semantics over bounded witness fibres.
    Worst-case nondeterministic branch length / witness verification steps.
    Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

Witness time here uses the local verifier convention.

## 4 DSPACE(s(n)) / NSPACE(s(n)) 

    ObeliskStandardComplexity.DSPACE
    Asymptotic uniform work-tape memory; distinct from finite interface Nerode quotient width ceil(log_2 K).
    Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).
    Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

DSPACE is declared. No matching NSPACE declaration located in this file.

## 5 L / NL 

    ObeliskStandardComplexity.ClassL
    Uniform logarithmic work memory for pointer/graph reachability.
    O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).
    L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

ClassL is declared. NL needs a nondeterministic model.

## 6 P 

    ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator
    Closed under bit, complement, other (XOR), change (AND), and Derives (Formula); countably exhaustible, proving P = P^{perp_inf perp_inf}.
    Uniform deterministic polynomial time across all input lengths.
    P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

ClassP quantifies one machine before all inputs.

## 7 NP 

    ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq
    P subseteq NP; P = NP <-> P^{perp_inf} = NP^{perp_inf}; P != NP <-> exists L in NP and d in P^{perp_inf} separating L at every stage.
    Polynomial certificate length + uniform deterministic polynomial verification time.
    Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

ClassNP bounds the witness length and verifier time.

## 8 coNP 

    ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable
    P subseteq coNP; ForceSwitch inevitability (Extend(F,s) -> s=false, i.e. evalSwitch(F)=ForcedFalse) is coNP-complete.
    Universal inevitability over all polynomial-length completions.
    coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

Complements of NP languages.

## 9 PSPACE 

    ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE
    Captures full quantified Boolean forcing (TQBF) and bounded-width multi-round game evaluation.
    Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).
    PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

Uniform deterministic polynomial work space.

## 10 EXP (EXPTIME) 

    ObeliskStandardComplexity.ClassEXP
    Contains uncapped brute-force 2^n truth-table / 3-CNF ForceSwitch assignment sweeps.
    2^{n^{O(1)}} deterministic steps.
    EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

Deterministic exponential time.

## 11 PH (Polynomial Hierarchy) 

    ObeliskStandardComplexity (alternating bounded verifier hierarchy)
    Karp-Lipton theorem: NP subseteq P/poly => PH collapses to Sigma_2^p.
    Constant number i of alternating bounded polynomial existential/universal witness quantifiers.
    Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

The catalog description alone is not an implementation of alternating verifiers.

## 12 FP, Karp (<=_m^p) & Cook (<=_T^p) 

    ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP
    Transitive & reflexive; preserves ClassP under pullback (L_1 <=_m^p L_2 & L_2 in P => L_1 in P); transports P^{perp_inf} separating sequences.
    Uniform deterministic polynomial-time transformation / oracle query reduction.
    FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

InFP uses a polynomial length bound and preservation of P by pullback. It supplies no output machine by definition. A reduction using this predicate needs a bridge to standard FP.

## 13 NP-hard & NP-complete 

    ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero
    For any NPComplete(L_0): L_0 in P <-> P = NP <-> exists m, E_m(L_0) = 0; Obelisk 6-test OneOther feasibility is NP-complete.
    Polynomial-time many-one universality for all NP witness-search decision problems.
    NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

The definitions depend on the local KarpReduces predicate.

## 14 BPP / RP / coRP / ZPP 

    ObeliskStandardComplexity.ClassBPP
    Separates randomized 1-bit delayed-pair advantage 1/2 + 1/(2(N-1)) from deterministic 34-bit / 7-letter exact messaging.
    Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.
    BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

ClassBPP counts good fixed-length coin strings. This alone does not implement the other three classes.

## 15 #P 

    ObeliskStandardComplexity.SharpP
    Realized on bounded instances by phase_fold tree-cut gluing and residual-sharing #SAT counts.
    Exact witness cardinality over polynomial-length fibres.
    Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

SharpP counts accepted witnesses, not their existence alone.

## 16 BQP 

    ObeliskV6 (Clifford / Kraus / C76 quantum channel models)
    Connects Gaussian-rational Clifford/Kraus word evolution, 595 vs 59,500 delayed-probability rank, and C76 coherent wiring gap 1/33,800.
    Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).
    Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

A finite circuit simulation does not supply a uniform quantum circuit family.

## 17 SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly 

    ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible
    CRITICAL BARRIER: even SIZE(0) subseteq P/poly has 2^{aleph_0} length-only predicates x -> a(|x|) (including undecidable unary languages) and constructively FAILS countable panel exhaustion!
    Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).
    Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

ClassPpoly uses advice by length. Size, depth and uniformity are separate requirements.

## 18 MC / c_and(f) (Multiplicative Complexity) 

    PanelCost.andCost / PanelCost.one
    Exact Obelisk identity: c_and(f) = J_1(f) (PanelCost.one); 3-bit functions split 16 / 112 / 128 across 0 / 1 / 2 ANDs. Finite c_and bounds alone do not separate uniform P from NP.
    Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.
    Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

Count shared products over the affine bank. Distinguish a tree from a DAG.

## 19 D^->(f) & J_w(f) (Communication & Panel Formation) 

    PanelCost.J / PanelCost.threshold
    Exact threshold E(s, w) = 1 <-> s < J_w(f) (PanelCost.threshold); J_1(f) = c_and(f), while J_n(f) = 0 on n raw inputs.
    Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).
    One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

Panel formation permits free decoding. A communication model must also state who knows what.

## 20 Myhill-Nerode & Bennett Reversible State Complexity 

    ObeliskUnified.zero_record_reversible_iff / Cut.future_covers
    Exact Obelisk compile (Covers(W, futureView), 0 archival registers) and reversible (zero_record_reversible_iff; refutes 392/640 overwrite menus including (4,13) state-count tie).
    Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.
    DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.

Future minimization and the cost of a reversible implementation require different evidence.

