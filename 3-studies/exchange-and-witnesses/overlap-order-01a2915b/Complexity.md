# Complexity in the running dictionary

[20 grouped entries](dictionary.json) · [Lean source](../fundamental-9d56c052/lean/StandardComplexity.lean) · [Uniform proof](Machine.lean) · [Cost on actual gates](Cost.obl)

The indented text reports the evaluator. The unindented text records the scope of the present use. A grouped label need not correspond to a separate formal definition for each class.

## DTM

Explicit transition system. The uniform cut test uses the actual generated transition table in Machine.lean.

    ObeliskStandardComplexity.DTM / countable_DTM
    100% computable deterministic transition step; countable machine descriptions (Countable DTM) enable exhausting finite test panels.
    Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.
    Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

## DTIME(t(n))

One machine and a time bound with constants. A finite table is insufficient to establish it.

    ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE
    Implements decide(L, O(t(n))); satisfies DTIME(t) subseteq DSPACE(t).
    Worst-case deterministic step count across all inputs of length n.
    Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

## NTIME(t(n))

The local definition uses bounded witnesses checked by a deterministic verifier.

    ObeliskStandardComplexity.NTIME
    Existential completion semantics over bounded witness fibres.
    Worst-case nondeterministic branch length / witness verification steps.
    Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

## DSPACE(s(n)) / NSPACE(s(n))

DSPACE is defined here. The metadata groups NSPACE with it.

    ObeliskStandardComplexity.DSPACE
    Asymptotic uniform work-tape memory; distinct from finite interface Nerode quotient width ceil(log_2 K).
    Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).
    Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

## L / NL

ClassL is defined here. The mask scan uses zero work tapes. The NL label is broader than this declaration.

    ObeliskStandardComplexity.ClassL
    Uniform logarithmic work memory for pointer/graph reachability.
    O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).
    L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

## P

The all-input mask proof instantiates ClassP with exponent one and coefficient two.

    ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator
    Closed under bit, complement, other (XOR), change (AND), and Derives (Formula); countably exhaustible, proving P = P^{perp_inf perp_inf}.
    Uniform deterministic polynomial time across all input lengths.
    P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

## NP

A uniform bounded verifier and polynomial witness length. No result on P versus NP follows.

    ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq
    P subseteq NP; P = NP <-> P^{perp_inf} = NP^{perp_inf}; P != NP <-> exists L in NP and d in P^{perp_inf} separating L at every stage.
    Polynomial certificate length + uniform deterministic polynomial verification time.
    Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

## coNP

Complements of NP languages. Universal force on one explicit finite table supplies no hardness result.

    ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable
    P subseteq coNP; ForceSwitch inevitability (Extend(F,s) -> s=false, i.e. evalSwitch(F)=ForcedFalse) is coNP-complete.
    Universal inevitability over all polynomial-length completions.
    coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

## PSPACE

A union over polynomial work-space bounds.

    ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE
    Captures full quantified Boolean forcing (TQBF) and bounded-width multi-round game evaluation.
    Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).
    PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

## EXP (EXPTIME)

A union over deterministic exponential time bounds.

    ObeliskStandardComplexity.ClassEXP
    Contains uncapped brute-force 2^n truth-table / 3-CNF ForceSwitch assignment sweeps.
    2^{n^{O(1)}} deterministic steps.
    EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

## PH (Polynomial Hierarchy)

Metadata for a hierarchy. No PH declaration was found in this file.

    ObeliskStandardComplexity (alternating bounded verifier hierarchy)
    Karp-Lipton theorem: NP subseteq P/poly => PH collapses to Sigma_2^p.
    Constant number i of alternating bounded polynomial existential/universal witness quantifiers.
    Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

## FP, Karp (<=_m^p) & Cook (<=_T^p)

The implementation uses polynomial length and preservation of ClassP under pullback for InFP. KarpReduces uses that predicate. This alone is not a supplied uniform transducer or a Cook oracle model.

    ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP
    Transitive & reflexive; preserves ClassP under pullback (L_1 <=_m^p L_2 & L_2 in P => L_1 in P); transports P^{perp_inf} separating sequences.
    Uniform deterministic polynomial-time transformation / oracle query reduction.
    FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

## NP-hard & NP-complete

Read the local KarpReduces premise before transferring a hardness result.

    ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero
    For any NPComplete(L_0): L_0 in P <-> P = NP <-> exists m, E_m(L_0) = 0; Obelisk 6-test OneOther feasibility is NP-complete.
    Polynomial-time many-one universality for all NP witness-search decision problems.
    NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

## BPP / RP / coRP / ZPP

ClassBPP has a local machine definition. The grouped one-sided and zero-error classes require their own conditions.

    ObeliskStandardComplexity.ClassBPP
    Separates randomized 1-bit delayed-pair advantage 1/2 + 1/(2(N-1)) from deterministic 34-bit / 7-letter exact messaging.
    Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.
    BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

## #P

The local counting definition enumerates witnesses at the specified length. Counting occupied fibres in this study is a different operation.

    ObeliskStandardComplexity.SharpP
    Realized on bounded instances by phase_fold tree-cut gluing and residual-sharing #SAT counts.
    Exact witness cardinality over polynomial-length fibres.
    Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

## BQP

A signed-word calculation does not give an arbitrary uniform quantum algorithm. The group is listed in metadata.

    ObeliskV6 (Clifford / Kraus / C76 quantum channel models)
    Connects Gaussian-rational Clifford/Kraus word evolution, 595 vs 59,500 delayed-probability rank, and C76 coherent wiring gap 1/33,800.
    Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).
    Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

## SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

ClassPpoly uses bounded advice by length. The named bounded-depth families are separate resource models.

    ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible
    CRITICAL BARRIER: even SIZE(0) subseteq P/poly has 2^{aleph_0} length-only predicates x -> a(|x|) (including undecidable unary languages) and constructively FAILS countable panel exhaustion!
    Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).
    Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

## MC / c_and(f) (Multiplicative Complexity)

Each shared two-input AND adds at most one independent direction modulo the previously generated span. Cost.obl attains its bound.

    PanelCost.andCost / PanelCost.one
    Exact Obelisk identity: c_and(f) = J_1(f) (PanelCost.one); 3-bit functions split 16 / 112 / 128 across 0 / 1 / 2 ANDs. Finite c_and bounds alone do not separate uniform P from NP.
    Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.
    Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

## D^->(f) & J_w(f) (Communication & Panel Formation)

J_w counts constructing a width-w panel with free decoding. Merely transmitting a discriminator is a different cost.

    PanelCost.J / PanelCost.threshold
    Exact threshold E(s, w) = 1 <-> s < J_w(f) (PanelCost.threshold); J_1(f) = c_and(f), while J_n(f) = 0 on n raw inputs.
    Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).
    One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

## Myhill-Nerode & Bennett Reversible State Complexity

Continuation equivalence and a reversible implementation impose different conditions. See Core.obl and Refusals.obl.

    ObeliskUnified.zero_record_reversible_iff / Cut.future_covers
    Exact Obelisk compile (Covers(W, futureView), 0 archival registers) and reversible (zero_record_reversible_iff; refutes 392/640 overwrite menus including (4,13) state-count tie).
    Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.
    DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.

## Declaration index

- [`BitString`](../fundamental-9d56c052/lean/StandardComplexity.lean#L53)
- [`polyBound`](../fundamental-9d56c052/lean/StandardComplexity.lean#L57)
- [`polyBound_mono`](../fundamental-9d56c052/lean/StandardComplexity.lean#L60)
- [`polyBound_zero_left`](../fundamental-9d56c052/lean/StandardComplexity.lean#L65)
- [`InSym`](../fundamental-9d56c052/lean/StandardComplexity.lean#L71)
- [`Move`](../fundamental-9d56c052/lean/StandardComplexity.lean#L83)
- [`Move.apply`](../fundamental-9d56c052/lean/StandardComplexity.lean#L94)
- [`Move.apply_le_succ`](../fundamental-9d56c052/lean/StandardComplexity.lean#L99)
- [`readInput`](../fundamental-9d56c052/lean/StandardComplexity.lean#L103)
- [`readInput_eq_startMarker_iff`](../fundamental-9d56c052/lean/StandardComplexity.lean#L111)
- [`DTM`](../fundamental-9d56c052/lean/StandardComplexity.lean#L126)
- [`Config`](../fundamental-9d56c052/lean/StandardComplexity.lean#L139)
- [`initConfig`](../fundamental-9d56c052/lean/StandardComplexity.lean#L148)
- [`isHalted`](../fundamental-9d56c052/lean/StandardComplexity.lean#L157)
- [`step`](../fundamental-9d56c052/lean/StandardComplexity.lean#L162)
- [`runFrom`](../fundamental-9d56c052/lean/StandardComplexity.lean#L179)
- [`runSteps`](../fundamental-9d56c052/lean/StandardComplexity.lean#L184)
- [`runFrom_add`](../fundamental-9d56c052/lean/StandardComplexity.lean#L187)
- [`step_of_isHalted`](../fundamental-9d56c052/lean/StandardComplexity.lean#L196)
- [`runFrom_of_isHalted`](../fundamental-9d56c052/lean/StandardComplexity.lean#L205)
- [`halted_mono`](../fundamental-9d56c052/lean/StandardComplexity.lean#L212)
- [`acceptsAt`](../fundamental-9d56c052/lean/StandardComplexity.lean#L223)
- [`decidesInTime`](../fundamental-9d56c052/lean/StandardComplexity.lean#L228)
- [`decidesInSpace`](../fundamental-9d56c052/lean/StandardComplexity.lean#L234)
- [`decidesInTime_mono`](../fundamental-9d56c052/lean/StandardComplexity.lean#L241)
- [`runSteps_maxWorkPos_le`](../fundamental-9d56c052/lean/StandardComplexity.lean#L309)
- [`DTIME`](../fundamental-9d56c052/lean/StandardComplexity.lean#L324)
- [`NTIME`](../fundamental-9d56c052/lean/StandardComplexity.lean#L328)
- [`DSPACE`](../fundamental-9d56c052/lean/StandardComplexity.lean#L338)
- [`ClassL`](../fundamental-9d56c052/lean/StandardComplexity.lean#L342)
- [`ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L346)
- [`ClassNP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L353)
- [`ClassCoNP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L365)
- [`ClassPSPACE`](../fundamental-9d56c052/lean/StandardComplexity.lean#L369)
- [`ClassEXP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L373)
- [`ClassBPP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L378)
- [`SharpP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L393)
- [`ClassPpoly`](../fundamental-9d56c052/lean/StandardComplexity.lean#L408)
- [`DTIME_subset_DSPACE`](../fundamental-9d56c052/lean/StandardComplexity.lean#L418)
- [`ClassP_subset_ClassPSPACE`](../fundamental-9d56c052/lean/StandardComplexity.lean#L425)
- [`ClassP_subset_ClassPpoly`](../fundamental-9d56c052/lean/StandardComplexity.lean#L431)
- [`ClassP_subset_ClassNP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L438)
- [`complDTM`](../fundamental-9d56c052/lean/StandardComplexity.lean#L460)
- [`compl_mem_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L488)
- [`ClassP_subset_ClassCoNP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L505)
- [`constDTM`](../fundamental-9d56c052/lean/StandardComplexity.lean#L510)
- [`const_mem_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L517)
- [`CombPhase`](../fundamental-9d56c052/lean/StandardComplexity.lean#L525)
- [`combNumStates`](../fundamental-9d56c052/lean/StandardComplexity.lean#L532)
- [`combineDTM`](../fundamental-9d56c052/lean/StandardComplexity.lean#L703)
- [`combineDTM_decides`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1074)
- [`binary_closed_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1223)
- [`other_mem_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1250)
- [`change_mem_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1254)
- [`derives_closed_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1260)
- [`InFP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1278)
- [`KarpReduces`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1283)
- [`karp_refl`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1286)
- [`karp_trans`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1289)
- [`karp_closed_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1323)
- [`NPHard`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1331)
- [`NPComplete`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1334)
- [`np_complete_in_P_iff_P_eq_NP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1339)
- [`countable_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1384)
- [`exists_exhausting_P_panel`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1406)
- [`ClassP_eq_double_annihilator`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1415)
- [`ClassP_eq_ClassNP_iff_annihilators_eq`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1427)
- [`ClassP_ne_ClassNP_iff_orthogonal_sequence`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1436)
- [`ClassP_eq_ClassNP_iff_panel_entropy_zero`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1456)
- [`NonuniformZeroGate`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1465)
- [`NonuniformZeroGate_subset_ClassPpoly`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1468)
- [`nonuniform_zero_gate_not_exhaustible`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1492)
- [`ClassPpoly_not_exhaustible`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1518)
- [`evenOnes`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1539)
- [`parityDTM`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1543)
- [`parityDTM_decides_evenOnes`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1603)
- [`evenOnes_in_ClassP`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1629)
- [`evenOnes_replicate_two_mul`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1632)
- [`padEvenPairs`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1649)
- [`evenOnes_orth_padEvenPairs`](../fundamental-9d56c052/lean/StandardComplexity.lean#L1658)
