use serde_json::{json, Value};

// ============================================================================
// 1. THE CLOSED 32-WORD LEXICAL & SEMANTIC DICTIONARY (`THE CODE`)
// ============================================================================

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct DictEntry {
    pub index: usize,
    pub token: &'static str,
    pub division: &'static str,
    pub signature: &'static str,
    pub deterministic_rule: &'static str,
    pub canonical_value: &'static str,
    pub paid_change_cost: usize,
    pub lean_anchor: &'static str,
}

pub const DICT_ENTRIES: [DictEntry; 32] = [
    // I. Sovereign Model, Port & Active 2-End State Declarations (01–05)
    DictEntry {
        index: 1,
        token: "model",
        division: "I. Sovereign Model, Port & Active 2-End State",
        signature: "model(name, ports, cases, laws) -> ModelScope",
        deterministic_rule: "Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.",
        canonical_value: "ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.DictWord.model",
    },
    DictEntry {
        index: 2,
        token: "port",
        division: "I. Sovereign Model, Port & Active 2-End State",
        signature: "port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>",
        deterministic_rule: "Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.",
        canonical_value: "PortId(Nat) | Port<Rat>(u, v)",
        paid_change_cost: 0,
        lean_anchor: "Obelisk.ExteriorField.Port / ObeliskDictionary.PortId",
    },
    DictEntry {
        index: 3,
        token: "line",
        division: "I. Sovereign Model, Port & Active 2-End State",
        signature: "line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>",
        deterministic_rule: "State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).",
        canonical_value: "LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0",
        paid_change_cost: 0,
        lean_anchor: "ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine",
    },
    DictEntry {
        index: 4,
        token: "case",
        division: "I. Sovereign Model, Port & Active 2-End State",
        signature: "case([x_0, ..., x_{N-1}]) -> Domain<N>",
        deterministic_rule: "Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.",
        canonical_value: "Domain(Fin N)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.DictWord.case_",
    },
    DictEntry {
        index: 5,
        token: "word",
        division: "I. Sovereign Model, Port & Active 2-End State",
        signature: "word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>",
        deterministic_rule: "Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).",
        canonical_value: "SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.SignedWord.mul",
    },
    // II. Internal Question & Force-Logic Formula Constructors (06–11)
    DictEntry {
        index: 6,
        token: "bit",
        division: "II. Force-Logic Formula Constructors",
        signature: "bit(b: Bool) -> Formula<k>",
        deterministic_rule: "eval(bit(b), rho) = b for every case valuation rho.",
        canonical_value: "BitVal(false | true)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.Formula.bit",
    },
    DictEntry {
        index: 7,
        token: "read",
        division: "II. Force-Logic Formula Constructors",
        signature: "read(i: Fin k) -> Formula<k>",
        deterministic_rule: "eval(read(i), rho) = rho[i] at the current aligned case snapshot.",
        canonical_value: "Formula::Read(i)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.Formula.read",
    },
    DictEntry {
        index: 8,
        token: "compare",
        division: "II. Force-Logic Formula Constructors",
        signature: "compare(u, v) -> BitVal",
        deterministic_rule: "Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.",
        canonical_value: "BitVal (0 = silence, 1 = positive otherness)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskFundamental.B",
    },
    DictEntry {
        index: 9,
        token: "other",
        division: "II. Force-Logic Formula Constructors",
        signature: "other(a: Formula<k>, b: Formula<k>) -> Formula<k>",
        deterministic_rule: "eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).",
        canonical_value: "Formula::Other(a, b) / BitVal(a ^ b)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.Formula.other / Cut.Query.other",
    },
    DictEntry {
        index: 10,
        token: "change",
        division: "II. Force-Logic Formula Constructors",
        signature: "change(a: Formula<k>, b: Formula<k>) -> Formula<k>",
        deterministic_rule: "eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.",
        canonical_value: "Formula::Change(a, b) / BitVal(a & b)",
        paid_change_cost: 1,
        lean_anchor: "ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and",
    },
    DictEntry {
        index: 11,
        token: "branch",
        division: "II. Force-Logic Formula Constructors",
        signature: "branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>",
        deterministic_rule: "Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.",
        canonical_value: "Formula<k> evaluating to if rho[r] then yes else no",
        paid_change_cost: 1,
        lean_anchor: "ObeliskDictionary.Formula.normBranch",
    },
    // III. Endogenous Sovereign Multi-End Operators (12–18)
    DictEntry {
        index: 12,
        token: "turn",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "turn(a: Profile, x: Profile) -> Profile",
        deterministic_rule: "T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).",
        canonical_value: "Profile(Bits)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskFundamental.turn",
    },
    DictEntry {
        index: 13,
        token: "braid",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "braid(a: Profile, x: Profile) -> (Profile, Profile)",
        deterministic_rule: "R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).",
        canonical_value: "(Profile, Profile)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskFundamental.crossing_preserves",
    },
    DictEntry {
        index: 14,
        token: "produce",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "produce(x: Profile, y: Profile) -> Profile",
        deterministic_rule: "F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.",
        canonical_value: "Profile(Bits)",
        paid_change_cost: 0,
        lean_anchor: "Gate.produce",
    },
    DictEntry {
        index: 15,
        token: "witness",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>",
        deterministic_rule: "Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).",
        canonical_value: "WitnessVal { omega: R, sq: R, on_shared_port: Bool }",
        paid_change_cost: 0,
        lean_anchor: "ObeliskUnified.commring_witness_shared_port_discriminant",
    },
    DictEntry {
        index: 16,
        token: "compose",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>",
        deterministic_rule: "Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.",
        canonical_value: "LineVal { p, r } (p != r)",
        paid_change_cost: 1,
        lean_anchor: "ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port",
    },
    DictEntry {
        index: 17,
        token: "compile",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine",
        deterministic_rule: "Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.",
        canonical_value: "QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }",
        paid_change_cost: 0,
        lean_anchor: "Cut.future_covers / ObeliskUnified.zero_record_reversible_iff",
    },
    DictEntry {
        index: 18,
        token: "enact",
        division: "III. Endogenous Sovereign Multi-End Operators",
        signature: "enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>",
        deterministic_rule: "Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.",
        canonical_value: "SignedWord<n>",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.SignedWord.dual",
    },
    // IV. Force-Logic Semantic Operators & Preservation Judgments (19–26)
    DictEntry {
        index: 19,
        token: "covers",
        division: "IV. Force-Logic Judgments",
        signature: "covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>",
        deterministic_rule: "Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).",
        canonical_value: "Determined(Table) | Collision(i, j, r, y_i, y_j)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.evalCovers_sound_complete",
    },
    DictEntry {
        index: 20,
        token: "force",
        division: "IV. Force-Logic Judgments",
        signature: "force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal",
        deterministic_rule: "Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).",
        canonical_value: "ForceVal (4-valued forcing lattice with least witnesses)",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.evalForce_infeasible_iff",
    },
    DictEntry {
        index: 21,
        token: "switch",
        division: "IV. Force-Logic Judgments",
        signature: "switch(n_vars: Nat, clauses_3cnf) -> ForceVal",
        deterministic_rule: "Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).",
        canonical_value: "ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]",
        paid_change_cost: 0,
        lean_anchor: "Inevitable.inevitable / ObeliskDictionary.evalSwitch",
    },
    DictEntry {
        index: 22,
        token: "perp",
        division: "IV. Force-Logic Judgments",
        signature: "perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>",
        deterministic_rule: "Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.",
        canonical_value: "Sorted Vec<(usize, usize)>",
        paid_change_cost: 0,
        lean_anchor: "Perp.hidden / Perp.double_perp",
    },
    DictEntry {
        index: 23,
        token: "cancel",
        division: "IV. Force-Logic Judgments",
        signature: "cancel(W: [Fin N -> Bool]) -> Vec<u64>",
        deterministic_rule: "Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.",
        canonical_value: "Sorted nonempty subset bitmasks in D(W)",
        paid_change_cost: 0,
        lean_anchor: "Foundations.D / ObeliskFundamental.four_case_charge_bridge",
    },
    DictEntry {
        index: 24,
        token: "derive",
        division: "IV. Force-Logic Judgments",
        signature: "derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>",
        deterministic_rule: "Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.",
        canonical_value: "Ok(Formula<k>) | Err((i, j))",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.deriveFormula_sound_complete",
    },
    DictEntry {
        index: 25,
        token: "reuse",
        division: "IV. Force-Logic Judgments",
        signature: "reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal",
        deterministic_rule: "Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.",
        canonical_value: "Determined(TransitionTable) | Collision",
        paid_change_cost: 0,
        lean_anchor: "Cut.reuse_iff",
    },
    DictEntry {
        index: 26,
        token: "reversible",
        division: "IV. Force-Logic Judgments",
        signature: "reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal",
        deterministic_rule: "Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).",
        canonical_value: "BijectiveQuotient | BackwardCollision { act, i, j }",
        paid_change_cost: 0,
        lean_anchor: "ObeliskUnified.zero_record_reversible_iff",
    },
    // V. Shared Formation Cost & Standard Complexity Judgments (27–30)
    DictEntry {
        index: 27,
        token: "build",
        division: "V. Shared Formation Cost & Standard Complexity",
        signature: "build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal",
        deterministic_rule: "Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.",
        canonical_value: "Synthesized(GateDAG) | DualRefuted { min_cost }",
        paid_change_cost: 0,
        lean_anchor: "Recursive.Build / PanelCost.cost",
    },
    DictEntry {
        index: 28,
        token: "encode",
        division: "V. Shared Formation Cost & Standard Complexity",
        signature: "encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal",
        deterministic_rule: "Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).",
        canonical_value: "Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }",
        paid_change_cost: 0,
        lean_anchor: "PanelCost.threshold / PanelCost.one",
    },
    DictEntry {
        index: 29,
        token: "decide",
        division: "V. Shared Formation Cost & Standard Complexity",
        signature: "decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec",
        deterministic_rule: "Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).",
        canonical_value: "UniformSpec { class: P | NP | coNP, clock_poly }",
        paid_change_cost: 0,
        lean_anchor: "Asymptotic.Exhausts",
    },
    DictEntry {
        index: 30,
        token: "perp_inf",
        division: "V. Shared Formation Cost & Standard Complexity",
        signature: "perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness",
        deterministic_rule: "q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.",
        canonical_value: "EventualThreshold(N_q) | SeparatingSubsequence",
        paid_change_cost: 0,
        lean_anchor: "Asymptotic.closure / PanelEntropy",
    },
    // VI. Kernel Verification & Certificate Directives (31–32)
    DictEntry {
        index: 31,
        token: "prove",
        division: "VI. Kernel Verification & Certificate Directives",
        signature: "prove(goal, cert) -> Verdict",
        deterministic_rule: "Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.",
        canonical_value: "Verdict::Proved { cert_sha256 }",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.DictWord.prove",
    },
    DictEntry {
        index: 32,
        token: "refute",
        division: "VI. Kernel Verification & Certificate Directives",
        signature: "refute(goal, cert) -> Verdict",
        deterministic_rule: "Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.",
        canonical_value: "Verdict::Refuted | Verdict::Infeasible",
        paid_change_cost: 0,
        lean_anchor: "ObeliskDictionary.DictWord.refute",
    },
];

pub fn dictionary_json() -> Value {
    let entries: Vec<Value> = DICT_ENTRIES
        .iter()
        .map(|e| {
            json!({
                "index": e.index,
                "token": e.token,
                "division": e.division,
                "signature": e.signature,
                "deterministic_rule": e.deterministic_rule,
                "canonical_value": e.canonical_value,
                "paid_change_cost": e.paid_change_cost,
                "lean_anchor": e.lean_anchor,
            })
        })
        .collect();
    json!({
        "word_count": DICT_ENTRIES.len(),
        "determinism_invariants": [
            "exact_arithmetic_only (F_2, Z, reduced Q, Q(i), Z_4, Z_9; zero floats)",
            "no_idle_state (2-end line requires p != q and l2 = -l1 != 0, sq > 0)",
            "metric_free_ports (zero Euclidean inner product, transpose, or norm)",
            "confluent_word_reduction (i^p X^x Z^z normal form)",
            "canonical_least_witnesses (all collisions/splits/decoders/quotients indexed by first appearance)",
            "zero_classical_choice (100% computable Lean 4.36.0 ForceDictionary kernel)"
        ],
        "entries": entries,
        "standard_complexity": standard_complexity_json(),
    })
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ComplexityDefEntry {
    pub id: &'static str,
    pub standard_definition: &'static str,
    pub resource_model: &'static str,
    pub obelisk_bridge_and_scope: &'static str,
    pub lean_anchor: &'static str,
}

pub const STANDARD_COMPLEXITY_DEFS: [ComplexityDefEntry; 20] = [
    ComplexityDefEntry {
        id: "DTM",
        standard_definition: "Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).",
        resource_model: "Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.",
        obelisk_bridge_and_scope: "100% computable deterministic transition step; countable machine descriptions (Countable DTM) enable exhausting finite test panels.",
        lean_anchor: "ObeliskStandardComplexity.DTM / countable_DTM",
    },
    ComplexityDefEntry {
        id: "DTIME(t(n))",
        standard_definition: "Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).",
        resource_model: "Worst-case deterministic step count across all inputs of length n.",
        obelisk_bridge_and_scope: "Implements decide(L, O(t(n))); satisfies DTIME(t) subseteq DSPACE(t).",
        lean_anchor: "ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE",
    },
    ComplexityDefEntry {
        id: "NTIME(t(n))",
        standard_definition: "Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).",
        resource_model: "Worst-case nondeterministic branch length / witness verification steps.",
        obelisk_bridge_and_scope: "Existential completion semantics over bounded witness fibres.",
        lean_anchor: "ObeliskStandardComplexity.NTIME",
    },
    ComplexityDefEntry {
        id: "DSPACE(s(n)) / NSPACE(s(n))",
        standard_definition: "Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).",
        resource_model: "Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).",
        obelisk_bridge_and_scope: "Asymptotic uniform work-tape memory; distinct from finite interface Nerode quotient width ceil(log_2 K).",
        lean_anchor: "ObeliskStandardComplexity.DSPACE",
    },
    ComplexityDefEntry {
        id: "L / NL",
        standard_definition: "L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).",
        resource_model: "O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).",
        obelisk_bridge_and_scope: "Uniform logarithmic work memory for pointer/graph reachability.",
        lean_anchor: "ObeliskStandardComplexity.ClassL",
    },
    ComplexityDefEntry {
        id: "P",
        standard_definition: "P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).",
        resource_model: "Uniform deterministic polynomial time across all input lengths.",
        obelisk_bridge_and_scope: "Closed under bit, complement, other (XOR), change (AND), and Derives (Formula); countably exhaustible, proving P = P^{perp_inf perp_inf}.",
        lean_anchor: "ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator",
    },
    ComplexityDefEntry {
        id: "NP",
        standard_definition: "Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).",
        resource_model: "Polynomial certificate length + uniform deterministic polynomial verification time.",
        obelisk_bridge_and_scope: "P subseteq NP; P = NP <-> P^{perp_inf} = NP^{perp_inf}; P != NP <-> exists L in NP and d in P^{perp_inf} separating L at every stage.",
        lean_anchor: "ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq",
    },
    ComplexityDefEntry {
        id: "coNP",
        standard_definition: "coNP = { {0,1}* \\ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.",
        resource_model: "Universal inevitability over all polynomial-length completions.",
        obelisk_bridge_and_scope: "P subseteq coNP; ForceSwitch inevitability (Extend(F,s) -> s=false, i.e. evalSwitch(F)=ForcedFalse) is coNP-complete.",
        lean_anchor: "ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable",
    },
    ComplexityDefEntry {
        id: "PSPACE",
        standard_definition: "PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.",
        resource_model: "Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).",
        obelisk_bridge_and_scope: "Captures full quantified Boolean forcing (TQBF) and bounded-width multi-round game evaluation.",
        lean_anchor: "ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE",
    },
    ComplexityDefEntry {
        id: "EXP (EXPTIME)",
        standard_definition: "EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).",
        resource_model: "2^{n^{O(1)}} deterministic steps.",
        obelisk_bridge_and_scope: "Contains uncapped brute-force 2^n truth-table / 3-CNF ForceSwitch assignment sweeps.",
        lean_anchor: "ObeliskStandardComplexity.ClassEXP",
    },
    ComplexityDefEntry {
        id: "PH (Polynomial Hierarchy)",
        standard_definition: "Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).",
        resource_model: "Constant number i of alternating bounded polynomial existential/universal witness quantifiers.",
        obelisk_bridge_and_scope: "Karp-Lipton theorem: NP subseteq P/poly => PH collapses to Sigma_2^p.",
        lean_anchor: "ObeliskStandardComplexity (alternating bounded verifier hierarchy)",
    },
    ComplexityDefEntry {
        id: "FP, Karp (<=_m^p) & Cook (<=_T^p)",
        standard_definition: "FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.",
        resource_model: "Uniform deterministic polynomial-time transformation / oracle query reduction.",
        obelisk_bridge_and_scope: "Transitive & reflexive; preserves ClassP under pullback (L_1 <=_m^p L_2 & L_2 in P => L_1 in P); transports P^{perp_inf} separating sequences.",
        lean_anchor: "ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP",
    },
    ComplexityDefEntry {
        id: "NP-hard & NP-complete",
        standard_definition: "NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).",
        resource_model: "Polynomial-time many-one universality for all NP witness-search decision problems.",
        obelisk_bridge_and_scope: "For any NPComplete(L_0): L_0 in P <-> P = NP <-> exists m, E_m(L_0) = 0; Obelisk 6-test OneOther feasibility is NP-complete.",
        lean_anchor: "ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero",
    },
    ComplexityDefEntry {
        id: "BPP / RP / coRP / ZPP",
        standard_definition: "BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).",
        resource_model: "Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.",
        obelisk_bridge_and_scope: "Separates randomized 1-bit delayed-pair advantage 1/2 + 1/(2(N-1)) from deterministic 34-bit / 7-letter exact messaging.",
        lean_anchor: "ObeliskStandardComplexity.ClassBPP",
    },
    ComplexityDefEntry {
        id: "#P",
        standard_definition: "Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).",
        resource_model: "Exact witness cardinality over polynomial-length fibres.",
        obelisk_bridge_and_scope: "Realized on bounded instances by phase_fold tree-cut gluing and residual-sharing #SAT counts.",
        lean_anchor: "ObeliskStandardComplexity.SharpP",
    },
    ComplexityDefEntry {
        id: "BQP",
        standard_definition: "Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).",
        resource_model: "Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).",
        obelisk_bridge_and_scope: "Connects Gaussian-rational Clifford/Kraus word evolution, 595 vs 59,500 delayed-probability rank, and C76 coherent wiring gap 1/33,800.",
        lean_anchor: "ObeliskV6 (Clifford / Kraus / C76 quantum channel models)",
    },
    ComplexityDefEntry {
        id: "SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly",
        standard_definition: "Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).",
        resource_model: "Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).",
        obelisk_bridge_and_scope: "CRITICAL BARRIER: even SIZE(0) subseteq P/poly has 2^{aleph_0} length-only predicates x -> a(|x|) (including undecidable unary languages) and constructively FAILS countable panel exhaustion!",
        lean_anchor: "ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible",
    },
    ComplexityDefEntry {
        id: "MC / c_and(f) (Multiplicative Complexity)",
        standard_definition: "Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).",
        resource_model: "Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.",
        obelisk_bridge_and_scope: "Exact Obelisk identity: c_and(f) = J_1(f) (PanelCost.one); 3-bit functions split 16 / 112 / 128 across 0 / 1 / 2 ANDs. Finite c_and bounds alone do not separate uniform P from NP.",
        lean_anchor: "PanelCost.andCost / PanelCost.one",
    },
    ComplexityDefEntry {
        id: "D^->(f) & J_w(f) (Communication & Panel Formation)",
        standard_definition: "One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.",
        resource_model: "Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).",
        obelisk_bridge_and_scope: "Exact threshold E(s, w) = 1 <-> s < J_w(f) (PanelCost.threshold); J_1(f) = c_and(f), while J_n(f) = 0 on n raw inputs.",
        lean_anchor: "PanelCost.J / PanelCost.threshold",
    },
    ComplexityDefEntry {
        id: "Myhill-Nerode & Bennett Reversible State Complexity",
        standard_definition: "DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.",
        resource_model: "Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.",
        obelisk_bridge_and_scope: "Exact Obelisk compile (Covers(W, futureView), 0 archival registers) and reversible (zero_record_reversible_iff; refutes 392/640 overwrite menus including (4,13) state-count tie).",
        lean_anchor: "ObeliskUnified.zero_record_reversible_iff / Cut.future_covers",
    },
];

pub fn standard_complexity_json() -> Value {
    let items: Vec<Value> = STANDARD_COMPLEXITY_DEFS
        .iter()
        .map(|c| {
            json!({
                "id": c.id,
                "standard_definition": c.standard_definition,
                "resource_model": c.resource_model,
                "obelisk_bridge_and_scope": c.obelisk_bridge_and_scope,
                "lean_anchor": c.lean_anchor,
            })
        })
        .collect();
    json!({
        "count": STANDARD_COMPLEXITY_DEFS.len(),
        "entries": items,
    })
}

// ============================================================================
// 2. CANONICAL VALUE DOMAINS (`THE VALUES`)
// ============================================================================

fn gcd_i128(mut a: i128, mut b: i128) -> i128 {
    a = a.abs();
    b = b.abs();
    while b != 0 {
        let r = a % b;
        a = b;
        b = r;
    }
    if a == 0 {
        1
    } else {
        a
    }
}

/// Exact canonical reduced rational `num / den` (`den > 0`, `gcd(|num|, den) == 1`).
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct RatVal {
    pub num: i128,
    pub den: i128,
}

impl RatVal {
    pub fn new(num: i128, den: i128) -> Result<Self, String> {
        if den == 0 {
            return Err("division by zero in RatVal".into());
        }
        let sign = if den < 0 { -1 } else { 1 };
        let n = num * sign;
        let d = den.abs();
        if n == 0 {
            return Ok(Self { num: 0, den: 1 });
        }
        let g = gcd_i128(n, d);
        Ok(Self {
            num: n / g,
            den: d / g,
        })
    }

    pub fn from_int(n: i128) -> Self {
        Self { num: n, den: 1 }
    }

    pub fn add(self, rhs: Self) -> Self {
        Self::new(self.num * rhs.den + rhs.num * self.den, self.den * rhs.den).unwrap()
    }

    pub fn sub(self, rhs: Self) -> Self {
        Self::new(self.num * rhs.den - rhs.num * self.den, self.den * rhs.den).unwrap()
    }

    pub fn mul(self, rhs: Self) -> Self {
        Self::new(self.num * rhs.num, self.den * rhs.den).unwrap()
    }

    pub fn neg(self) -> Self {
        Self {
            num: -self.num,
            den: self.den,
        }
    }

    pub fn is_zero(self) -> bool {
        self.num == 0
    }

    pub fn is_pos(self) -> bool {
        self.num > 0
    }

    pub fn canonical_text(self) -> String {
        if self.den == 1 {
            format!("{}", self.num)
        } else {
            format!("{}/{}", self.num, self.den)
        }
    }
}

/// Exact Gaussian rational `re + i * im` in `Q(i)`.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub struct GaussRatVal {
    pub re: RatVal,
    pub im: RatVal,
}

impl GaussRatVal {
    pub fn mul(self, rhs: Self) -> Self {
        Self {
            re: self.re.mul(rhs.re).sub(self.im.mul(rhs.im)),
            im: self.re.mul(rhs.im).add(self.im.mul(rhs.re)),
        }
    }

    pub fn norm_sq(self) -> RatVal {
        self.re.mul(self.re).add(self.im.mul(self.im))
    }
}

/// Active 2-end line state (`p != q`); 1-end idle collapse (`p == q`) is rejected.
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct LineVal {
    pub p: usize,
    pub q: usize,
}

impl LineVal {
    pub fn new(p: usize, q: usize) -> Result<Self, String> {
        if p == q {
            return Err(format!(
                "NoIdleState: 1-end collapse ({p} == {q}) cannot form a state"
            ));
        }
        Ok(Self { p, q })
    }

    pub fn compose(self, rhs: Self) -> Result<Self, String> {
        if self.q != rhs.p {
            return Err(format!(
                "PortMismatch: {} != {} at composition junction",
                self.q, rhs.p
            ));
        }
        Self::new(self.p, rhs.q)
    }
}

/// Metric-free port `(u, v)` over exact integers (`CommRing Z`) for polynomial bracket/commutator witnessing.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct IntPort {
    pub u: i128,
    pub v: i128,
}

impl IntPort {
    pub fn bracket(self, rhs: Self) -> i128 {
        self.u * rhs.v - self.v * rhs.u
    }
}

/// Metric-free traceless element `TL<Z>` (`Triangle.lean` / `UnifiedDots.lean`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct IntTL {
    pub a: i128,
    pub b: i128,
    pub c: i128,
}

impl IntTL {
    pub fn from_ports(p: IntPort, q: IntPort) -> Result<Self, String> {
        if p.bracket(q) == 0 {
            return Err("NoIdleState: coincident port directions produce zero line".into());
        }
        Ok(Self {
            a: -(p.u * q.v + q.u * p.v),
            b: 2 * p.u * q.u,
            c: -(2 * p.v * q.v),
        })
    }

    pub fn sq(self) -> i128 {
        self.a * self.a + self.b * self.c
    }

    pub fn comm(self, rhs: Self) -> Self {
        Self {
            a: self.b * rhs.c - self.c * rhs.b,
            b: 2 * (self.a * rhs.b - self.b * rhs.a),
            c: 2 * (self.c * rhs.a - self.a * rhs.c),
        }
    }

    pub fn tr_mul(self, rhs: Self) -> i128 {
        2 * self.a * rhs.a + self.b * rhs.c + self.c * rhs.b
    }

    pub fn witness_junction(c_agent: Self, a_agent: Self, b_agent: Self) -> (i128, i128, bool) {
        let n = a_agent.comm(b_agent);
        let omega = c_agent.tr_mul(n);
        let cn_sq = c_agent.comm(n).sq();
        (omega, cn_sq, cn_sq == 0)
    }
}

/// Emergent 4-charge value (`F_2^2`).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum ChargeVal {
    Neither, // 00
    Is,      // 10
    IsNot,   // 01
    Both,    // 11
}

impl ChargeVal {
    pub fn to_bits(self) -> (bool, bool) {
        match self {
            Self::Neither => (false, false),
            Self::Is => (true, false),
            Self::IsNot => (false, true),
            Self::Both => (true, true),
        }
    }

    pub fn of_bits(b0: bool, b1: bool) -> Self {
        match (b0, b1) {
            (false, false) => Self::Neither,
            (true, false) => Self::Is,
            (false, true) => Self::IsNot,
            (true, true) => Self::Both,
        }
    }

    pub fn fuse(self, rhs: Self) -> Self {
        let (a0, a1) = self.to_bits();
        let (b0, b1) = rhs.to_bits();
        Self::of_bits(a0 ^ b0, a1 ^ b1)
    }

    pub fn chi(self, rhs: Self) -> bool {
        let (a0, a1) = self.to_bits();
        let (b0, b1) = rhs.to_bits();
        (a0 & b1) ^ (a1 & b0)
    }
}

/// Canonical `n`-cell signed operator word `(x, z, phase) = i^phase X^x Z^z`.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct SignedWordVal {
    pub x: Vec<bool>,
    pub z: Vec<bool>,
    pub phase: u8, // 0..=3
}

impl SignedWordVal {
    pub fn parse_sites(s: &str) -> Result<Self, String> {
        let mut phase_acc: usize = 0;
        let mut x = Vec::new();
        let mut z = Vec::new();
        let mut chars = s.chars().peekable();
        if let Some(&'+') = chars.peek() {
            chars.next();
        } else if let Some(&'-') = chars.peek() {
            chars.next();
            phase_acc += 2;
        }
        while let Some(&'i') = chars.peek() {
            chars.next();
            phase_acc += 1;
        }
        for ch in chars {
            match ch {
                'I' => {
                    x.push(false);
                    z.push(false);
                }
                'X' => {
                    x.push(true);
                    z.push(false);
                }
                'Z' => {
                    x.push(false);
                    z.push(true);
                }
                'J' => {
                    x.push(true);
                    z.push(true);
                }
                'Y' => {
                    x.push(true);
                    z.push(true);
                    phase_acc += 1;
                }
                _ => return Err(format!("invalid signed word token '{ch}'")),
            }
        }
        if x.is_empty() {
            return Err("signed word must contain at least 1 cell in {I,X,Z,J,Y}".into());
        }
        Ok(Self {
            x,
            z,
            phase: (phase_acc % 4) as u8,
        })
    }

    pub fn identity(width: usize) -> Self {
        Self {
            x: vec![false; width],
            z: vec![false; width],
            phase: 0,
        }
    }

    fn dot(a: &[bool], b: &[bool]) -> bool {
        a.iter()
            .zip(b.iter())
            .fold(false, |acc, (&u, &v)| acc ^ (u & v))
    }

    pub fn mul(&self, rhs: &Self) -> Result<Self, String> {
        if self.x.len() != rhs.x.len() {
            return Err("SignedWordVal width mismatch".into());
        }
        let cross = if Self::dot(&self.z, &rhs.x) { 2 } else { 0 };
        Ok(Self {
            x: self
                .x
                .iter()
                .zip(rhs.x.iter())
                .map(|(&a, &b)| a ^ b)
                .collect(),
            z: self
                .z
                .iter()
                .zip(rhs.z.iter())
                .map(|(&a, &b)| a ^ b)
                .collect(),
            phase: (self.phase + rhs.phase + cross) % 4,
        })
    }

    pub fn dual(&self) -> Self {
        let self_dot = if Self::dot(&self.x, &self.z) { 2 } else { 0 };
        Self {
            x: self.z.clone(),
            z: self.x.clone(),
            phase: (self.phase + self_dot) % 4,
        }
    }

    pub fn inverse(&self) -> Self {
        let self_dot = if Self::dot(&self.z, &self.x) { 2 } else { 0 };
        Self {
            x: self.x.clone(),
            z: self.z.clone(),
            phase: (4 - self.phase + self_dot) % 4,
        }
    }

    pub fn sign_bit(&self) -> bool {
        self.phase >= 2
    }
}

pub fn signed_return_count(alpha: i64, beta: i64) -> i64 {
    2 * alpha * alpha + beta * beta
}

// ============================================================================
// 3. DETERMINISTIC FORCE LOGIC ENGINE (`FORCE LOGIC`)
// ============================================================================

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum FormulaVal {
    Bit(bool),
    Read(usize),
    Other(Box<FormulaVal>, Box<FormulaVal>),
    Change(Box<FormulaVal>, Box<FormulaVal>),
}

impl FormulaVal {
    pub fn eval(&self, rho: &[bool]) -> bool {
        match self {
            Self::Bit(b) => *b,
            Self::Read(i) => rho[*i],
            Self::Other(a, b) => a.eval(rho) ^ b.eval(rho),
            Self::Change(a, b) => a.eval(rho) & b.eval(rho),
        }
    }

    pub fn tree_change_cost(&self) -> usize {
        match self {
            Self::Bit(_) | Self::Read(_) => 0,
            Self::Other(a, b) => a.tree_change_cost() + b.tree_change_cost(),
            Self::Change(a, b) => 1 + a.tree_change_cost() + b.tree_change_cost(),
        }
    }

    pub fn norm_branch(r: usize, yes: Self, no: Self) -> Self {
        if yes == no {
            return yes;
        }
        match (&yes, &no) {
            (Self::Bit(true), Self::Bit(false)) => Self::Read(r),
            (Self::Bit(false), Self::Bit(true)) => {
                Self::Other(Box::new(Self::Bit(true)), Box::new(Self::Read(r)))
            }
            _ => Self::Other(
                Box::new(no.clone()),
                Box::new(Self::Change(
                    Box::new(Self::Read(r)),
                    Box::new(Self::Other(Box::new(yes), Box::new(no))),
                )),
            ),
        }
    }

    pub fn to_expr_string(&self) -> String {
        match self {
            Self::Bit(b) => format!("bit({})", if *b { 1 } else { 0 }),
            Self::Read(i) => format!("read({i})"),
            Self::Other(a, b) => format!("other({}, {})", a.to_expr_string(), b.to_expr_string()),
            Self::Change(a, b) => {
                format!("change({}, {})", a.to_expr_string(), b.to_expr_string())
            }
        }
    }
}

/// 4-Valued Deterministic Force Lattice (`ObeliskDictionary.ForceVal`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ForceVal {
    Infeasible,
    ForcedFalse {
        least_false: usize,
    },
    ForcedTrue {
        least_true: usize,
    },
    Free {
        least_false: usize,
        least_true: usize,
    },
}

impl ForceVal {
    pub fn observe(self, idx: usize, ans: bool) -> Self {
        match (self, ans) {
            (Self::Infeasible, false) => Self::ForcedFalse { least_false: idx },
            (Self::Infeasible, true) => Self::ForcedTrue { least_true: idx },
            (Self::ForcedFalse { least_false }, false) => Self::ForcedFalse { least_false },
            (Self::ForcedFalse { least_false }, true) => Self::Free {
                least_false,
                least_true: idx,
            },
            (Self::ForcedTrue { least_true }, true) => Self::ForcedTrue { least_true },
            (Self::ForcedTrue { least_true }, false) => Self::Free {
                least_false: idx,
                least_true,
            },
            (Self::Free { .. }, _) => self,
        }
    }

    pub fn to_json(self) -> Value {
        match self {
            Self::Infeasible => json!({ "status": "infeasible" }),
            Self::ForcedFalse { least_false } => {
                json!({ "status": "forced", "value": false, "least_witness": least_false })
            }
            Self::ForcedTrue { least_true } => {
                json!({ "status": "forced", "value": true, "least_witness": least_true })
            }
            Self::Free {
                least_false,
                least_true,
            } => json!({
                "status": "free",
                "least_false": least_false,
                "least_true": least_true
            }),
        }
    }
}

pub fn eval_force<R: PartialEq>(records: &[R], fibre_val: &R, target: &[bool]) -> ForceVal {
    let mut acc = ForceVal::Infeasible;
    for (idx, r) in records.iter().enumerate() {
        if r == fibre_val {
            acc = acc.observe(idx, target[idx]);
        }
    }
    acc
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CoversVal<R, Z> {
    Determined {
        decoder: Vec<(R, Z)>,
    },
    Collision {
        i: usize,
        j: usize,
        shared_record: R,
        ans_i: Z,
        ans_j: Z,
        supplement_labels: usize,
    },
}

pub fn eval_covers<R: Clone + PartialEq, Z: Clone + PartialEq>(
    records: &[R],
    target: &[Z],
) -> CoversVal<R, Z> {
    let n = records.len();
    for i in 0..n {
        for j in (i + 1)..n {
            if records[i] == records[j] && target[i] != target[j] {
                let mut max_distinct = 1usize;
                for a in 0..n {
                    let mut distinct: Vec<&Z> = Vec::new();
                    for b in 0..n {
                        if records[b] == records[a] && !distinct.contains(&&target[b]) {
                            distinct.push(&target[b]);
                        }
                    }
                    if distinct.len() > max_distinct {
                        max_distinct = distinct.len();
                    }
                }
                return CoversVal::Collision {
                    i,
                    j,
                    shared_record: records[i].clone(),
                    ans_i: target[i].clone(),
                    ans_j: target[j].clone(),
                    supplement_labels: max_distinct,
                };
            }
        }
    }
    let mut decoder: Vec<(R, Z)> = Vec::new();
    for idx in 0..n {
        if !decoder.iter().any(|(r, _)| r == &records[idx]) {
            decoder.push((records[idx].clone(), target[idx].clone()));
        }
    }
    CoversVal::Determined { decoder }
}

fn compile_from(
    reads: &[Vec<bool>],
    target: &[bool],
    k: usize,
    step: usize,
    active: &[bool],
) -> FormulaVal {
    if step == 0 {
        for (i, &is_act) in active.iter().enumerate() {
            if is_act {
                return FormulaVal::Bit(target[i]);
            }
        }
        return FormulaVal::Bit(false);
    }
    let r = k - step;
    let yes_act: Vec<bool> = active
        .iter()
        .enumerate()
        .map(|(i, &a)| a && reads[i][r])
        .collect();
    let no_act: Vec<bool> = active
        .iter()
        .enumerate()
        .map(|(i, &a)| a && !reads[i][r])
        .collect();
    let yes = compile_from(reads, target, k, step - 1, &yes_act);
    let no = compile_from(reads, target, k, step - 1, &no_act);
    FormulaVal::norm_branch(r, yes, no)
}

/// Constructive deterministic `derive` (`ObeliskDictionary.deriveFormula`).
pub fn derive_formula(reads: &[Vec<bool>], target: &[bool]) -> Result<FormulaVal, (usize, usize)> {
    match eval_covers(reads, target) {
        CoversVal::Collision { i, j, .. } => Err((i, j)),
        CoversVal::Determined { .. } => {
            let k = reads.first().map(|r| r.len()).unwrap_or(0);
            let active = vec![true; reads.len()];
            Ok(compile_from(reads, target, k, k, &active))
        }
    }
}

/// Deterministic 3-CNF Force-Switch (`ObeliskDictionary.evalSwitch`).
/// Signed 1-based literals `[l1, l2, l3]` per clause (`+v` -> var `v-1` true, `-v` -> var `v-1` false).
pub fn eval_switch(n_vars: usize, clauses: &[[i32; 3]]) -> ForceVal {
    let total = 1usize << n_vars;
    for mask in 0..total {
        let sat = clauses.iter().all(|c| {
            c.iter().any(|&lit| {
                let var = (lit.unsigned_abs() as usize) - 1;
                let bit = ((mask >> var) & 1) == 1;
                if lit > 0 {
                    bit
                } else {
                    !bit
                }
            })
        });
        if sat {
            return ForceVal::Free {
                least_false: 0,
                least_true: mask,
            };
        }
    }
    ForceVal::ForcedFalse { least_false: 0 }
}

/// Nonempty even-weight cancellation dual `D(W)` over `N <= 20` cases.
pub fn cancellation_dual(n_cases: usize, questions: &[u64]) -> Vec<u64> {
    let mut out = Vec::new();
    let total = 1u64 << n_cases;
    for mask in 1..total {
        let wt = mask.count_ones();
        if wt >= 2 && wt % 2 == 0 {
            let cancels_all = questions
                .iter()
                .all(|&q| ((q & mask).count_ones() % 2) == 0);
            if cancels_all {
                out.push(mask);
            }
        }
    }
    out
}

/// Canonical Nerode quotient `F` + reversible backward-cancellation test `E subseteq F`.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct QuotientSynthesis {
    pub num_classes: usize,
    pub class_of: Vec<usize>,
    pub transitions: Vec<Vec<usize>>,
    pub is_reversible: bool,
    pub backward_collision: Option<(usize, usize, usize)>, // (action_idx, case_i, case_j)
}

pub fn compile_reversible_quotient<Out: PartialEq>(
    view: &[Out],
    transforms: &[Vec<usize>],
) -> QuotientSynthesis {
    let n = view.len();
    let mut class_of = vec![0usize; n];
    // Initial partition by `view` using canonical first-appearance numbering.
    let mut next_id = 0usize;
    let mut assigned = vec![false; n];
    for i in 0..n {
        if !assigned[i] {
            class_of[i] = next_id;
            assigned[i] = true;
            for j in (i + 1)..n {
                if !assigned[j] && view[i] == view[j] {
                    class_of[j] = next_id;
                    assigned[j] = true;
                }
            }
            next_id += 1;
        }
    }
    // Deterministic partition refinement until stable.
    loop {
        let mut sigs: Vec<Vec<usize>> = Vec::with_capacity(n);
        for i in 0..n {
            let mut s = Vec::with_capacity(1 + transforms.len());
            s.push(class_of[i]);
            for act in transforms {
                s.push(class_of[act[i]]);
            }
            sigs.push(s);
        }
        let mut new_class = vec![0usize; n];
        let mut new_id = 0usize;
        let mut seen = vec![false; n];
        for i in 0..n {
            if !seen[i] {
                new_class[i] = new_id;
                seen[i] = true;
                for j in (i + 1)..n {
                    if !seen[j] && sigs[i] == sigs[j] {
                        new_class[j] = new_id;
                        seen[j] = true;
                    }
                }
                new_id += 1;
            }
        }
        if new_id == next_id && new_class == class_of {
            break;
        }
        class_of = new_class;
        next_id = new_id;
    }

    let mut transitions = vec![vec![0usize; next_id]; transforms.len()];
    for (a_idx, act) in transforms.iter().enumerate() {
        for i in 0..n {
            transitions[a_idx][class_of[i]] = class_of[act[i]];
        }
    }

    let mut backward_collision = None;
    'outer: for (a_idx, act) in transforms.iter().enumerate() {
        for i in 0..n {
            for j in (i + 1)..n {
                if class_of[i] != class_of[j] && class_of[act[i]] == class_of[act[j]] {
                    backward_collision = Some((a_idx, i, j));
                    break 'outer;
                }
            }
        }
    }

    QuotientSynthesis {
        num_classes: next_id,
        class_of,
        transitions,
        is_reversible: backward_collision.is_none(),
        backward_collision,
    }
}

/// Deterministic affine span `Aff(V)` over `N`-case truth bitmasks (`N <= 64`).
pub fn affine_span(n_cases: usize, generators: &[u64]) -> Vec<u64> {
    let all_ones = if n_cases == 64 {
        u64::MAX
    } else {
        (1u64 << n_cases) - 1
    };
    let mut basis: Vec<u64> = Vec::new();
    for &g in std::iter::once(&all_ones).chain(generators.iter()) {
        let mut v = g & all_ones;
        for &b in &basis {
            let pivot = 63 - b.leading_zeros();
            if ((v >> pivot) & 1) == 1 {
                v ^= b;
            }
        }
        if v != 0 {
            basis.push(v);
            basis.sort_by(|a, b| a.leading_zeros().cmp(&b.leading_zeros()));
        }
    }
    let mut span = vec![0u64];
    for &b in &basis {
        let cur_len = span.len();
        for idx in 0..cur_len {
            span.push(span[idx] ^ b);
        }
    }
    span.sort_unstable();
    span
}

/// Exact deterministic shared-bank `Build(budget, V, T)` solver returning canonical product sequence.
pub fn eval_shared_build(
    n_cases: usize,
    bank_v: &[u64],
    targets_t: &[u64],
    budget_k: usize,
) -> Option<Vec<(u64, u64, u64)>> {
    let aff = affine_span(n_cases, bank_v);
    if targets_t.iter().all(|t| aff.binary_search(t).is_ok()) {
        return Some(Vec::new());
    }
    if budget_k == 0 {
        return None;
    }
    for (i, &a) in aff.iter().enumerate() {
        for &b in &aff[i..] {
            let prod = a & b;
            if aff.binary_search(&prod).is_err() {
                let mut next_bank = bank_v.to_vec();
                next_bank.push(prod);
                if let Some(mut rest) =
                    eval_shared_build(n_cases, &next_bank, targets_t, budget_k - 1)
                {
                    let mut out = vec![(a, b, prod)];
                    out.append(&mut rest);
                    return Some(out);
                }
            }
        }
    }
    None
}

/// Exact deterministic width-`w` shared formation cost `J_w(f)` (`PanelCost.lean`).
pub fn eval_panel_cost_jw(
    n_cases: usize,
    bank_v: &[u64],
    target_f: u64,
    width_w: usize,
    max_budget: usize,
) -> Option<(usize, Vec<u64>)> {
    fn covers_mask(n_cases: usize, panel: &[u64], target_f: u64) -> bool {
        for i in 0..n_cases {
            for j in (i + 1)..n_cases {
                let same_panel = panel.iter().all(|&q| ((q >> i) & 1) == ((q >> j) & 1));
                if same_panel && (((target_f >> i) & 1) != ((target_f >> j) & 1)) {
                    return false;
                }
            }
        }
        true
    }

    fn search_bank(
        n_cases: usize,
        bank_v: &[u64],
        target_f: u64,
        width_w: usize,
        rem_budget: usize,
    ) -> Option<Vec<u64>> {
        let aff = affine_span(n_cases, bank_v);
        // Check subsets of `aff` of size `<= width_w` in canonical order.
        fn choose_panel(
            n_cases: usize,
            aff: &[u64],
            target_f: u64,
            rem_w: usize,
            start: usize,
            cur: &mut Vec<u64>,
        ) -> Option<Vec<u64>> {
            if covers_mask(n_cases, cur, target_f) {
                return Some(cur.clone());
            }
            if rem_w == 0 {
                return None;
            }
            for idx in start..aff.len() {
                cur.push(aff[idx]);
                if let Some(found) = choose_panel(n_cases, aff, target_f, rem_w - 1, idx + 1, cur) {
                    return Some(found);
                }
                cur.pop();
            }
            None
        }

        if rem_budget == 0 {
            let mut cur = Vec::new();
            return choose_panel(n_cases, &aff, target_f, width_w, 0, &mut cur);
        }
        for (i, &a) in aff.iter().enumerate() {
            for &b in &aff[i..] {
                let prod = a & b;
                if aff.binary_search(&prod).is_err() {
                    let mut next_bank = bank_v.to_vec();
                    next_bank.push(prod);
                    if let Some(panel) =
                        search_bank(n_cases, &next_bank, target_f, width_w, rem_budget - 1)
                    {
                        return Some(panel);
                    }
                }
            }
        }
        None
    }

    for cost in 0..=max_budget {
        if let Some(panel) = search_bank(n_cases, bank_v, target_f, width_w, cost) {
            return Some((cost, panel));
        }
    }
    None
}

/// Deterministic JSON evaluation endpoint for Force Logic & Dictionary values.
pub fn evaluate_force_request(req: &Value) -> Result<Value, String> {
    let op = req
        .get("op")
        .and_then(|v| v.as_str())
        .ok_or_else(|| "missing string field 'op'".to_string())?;
    match op {
        "word" => {
            let factors = req
                .get("factors")
                .and_then(|v| v.as_array())
                .ok_or("word expects 'factors' array")?;
            if factors.is_empty() {
                return Err("factors must be nonempty".into());
            }
            let first =
                SignedWordVal::parse_sites(factors[0].as_str().ok_or("factor must be string")?)?;
            let mut acc = SignedWordVal::identity(first.x.len());
            for f in factors {
                let w = SignedWordVal::parse_sites(f.as_str().ok_or("factor must be string")?)?;
                acc = acc.mul(&w)?;
            }
            let dual = acc.dual();
            let x_str: String = acc.x.iter().map(|&b| if b { '1' } else { '0' }).collect();
            let z_str: String = acc.z.iter().map(|&b| if b { '1' } else { '0' }).collect();
            Ok(json!({
                "x": x_str,
                "z": z_str,
                "phase": acc.phase,
                "sign": acc.sign_bit(),
                "dual_phase": dual.phase,
            }))
        }
        "force" => {
            let records: Vec<i64> = req
                .get("records")
                .and_then(|v| v.as_array())
                .ok_or("force expects 'records'")?
                .iter()
                .map(|v| v.as_i64().ok_or("record must be int"))
                .collect::<Result<_, _>>()?;
            let fibre = req
                .get("fibre")
                .and_then(|v| v.as_i64())
                .ok_or("force expects int 'fibre'")?;
            let target: Vec<bool> = req
                .get("target")
                .and_then(|v| v.as_array())
                .ok_or("force expects 'target'")?
                .iter()
                .map(|v| v.as_bool().ok_or("target entry must be bool"))
                .collect::<Result<_, _>>()?;
            if records.len() != target.len() {
                return Err("records and target length mismatch".into());
            }
            Ok(eval_force(&records, &fibre, &target).to_json())
        }
        "derive" => {
            let reads: Vec<Vec<bool>> = req
                .get("reads")
                .and_then(|v| v.as_array())
                .ok_or("derive expects 'reads'")?
                .iter()
                .map(|row| {
                    row.as_array()
                        .ok_or("read row must be array")?
                        .iter()
                        .map(|b| b.as_bool().ok_or("read entry must be bool"))
                        .collect::<Result<Vec<bool>, _>>()
                })
                .collect::<Result<_, _>>()?;
            let target: Vec<bool> = req
                .get("target")
                .and_then(|v| v.as_array())
                .ok_or("derive expects 'target'")?
                .iter()
                .map(|v| v.as_bool().ok_or("target entry must be bool"))
                .collect::<Result<_, _>>()?;
            if reads.len() != target.len() {
                return Err("reads and target length mismatch".into());
            }
            match derive_formula(&reads, &target) {
                Ok(f) => Ok(json!({
                    "status": "derived",
                    "formula": f.to_expr_string(),
                    "tree_change_cost": f.tree_change_cost(),
                })),
                Err((i, j)) => Ok(json!({
                    "status": "collision",
                    "least_pair": [i, j],
                })),
            }
        }
        "switch" => {
            let n_vars = req
                .get("variables")
                .and_then(|v| v.as_u64())
                .ok_or("switch expects 'variables'")? as usize;
            let clauses: Vec<[i32; 3]> = req
                .get("clauses")
                .and_then(|v| v.as_array())
                .ok_or("switch expects 'clauses'")?
                .iter()
                .map(|c| {
                    let arr = c.as_array().ok_or("clause must be 3-array")?;
                    if arr.len() != 3 {
                        return Err("clause must have 3 literals");
                    }
                    Ok([
                        arr[0].as_i64().ok_or("lit int")? as i32,
                        arr[1].as_i64().ok_or("lit int")? as i32,
                        arr[2].as_i64().ok_or("lit int")? as i32,
                    ])
                })
                .collect::<Result<_, _>>()?;
            Ok(eval_switch(n_vars, &clauses).to_json())
        }
        other => Err(format!("unknown force op '{other}'")),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeSet;

    #[test]
    fn dictionary_has_32_unique_deterministic_entries() {
        assert_eq!(DICT_ENTRIES.len(), 32);
        let mut tokens = BTreeSet::new();
        for (idx, e) in DICT_ENTRIES.iter().enumerate() {
            assert_eq!(e.index, idx + 1);
            assert!(tokens.insert(e.token), "duplicate token {}", e.token);
        }
        assert_eq!(STANDARD_COMPLEXITY_DEFS.len(), 20);
        let mut c_ids = BTreeSet::new();
        for c in &STANDARD_COMPLEXITY_DEFS {
            assert!(c_ids.insert(c.id), "duplicate complexity entry {}", c.id);
        }
    }

    #[test]
    fn no_idle_state_and_metric_free_port_witnessing() {
        assert!(LineVal::new(3, 3).is_err());
        let l1 = LineVal::new(1, 2).unwrap();
        let l2 = LineVal::new(2, 4).unwrap();
        assert_eq!(l1.compose(l2).unwrap(), LineVal { p: 1, q: 4 });
        // Collapse back to 1-end on composition 1->2 o 2->1 -> 1==1 is rejected!
        let l_back = LineVal::new(2, 1).unwrap();
        assert!(l1.compose(l_back).is_err());

        // Metric-free CommRing Z shared-port witnessing (`64 * [p,s]^2 * form(C,q)^2`):
        let p = IntPort { u: 1, v: 0 };
        let q = IntPort { u: 0, v: 1 };
        let s = IntPort { u: 1, v: 1 };
        let r = IntPort { u: 2, v: 1 };
        let a = IntTL::from_ports(p, q).unwrap();
        let b = IntTL::from_ports(q, s).unwrap();
        // 3-star witness C_star = <q, r> attaches to shared port q -> omega == 0 and sq == 0!
        let c_star = IntTL::from_ports(q, r).unwrap();
        let (omega_star, sq_star, on_port) = IntTL::witness_junction(c_star, a, b);
        assert_eq!(omega_star, 0);
        assert_eq!(sq_star, 0);
        assert!(on_port);
        // 3-triangle witness C_tri = <s, p> bridges off q -> omega != 0 and sq == omega^2 > 0!
        let c_tri = IntTL::from_ports(s, p).unwrap();
        let (omega_tri, sq_tri, on_port_tri) = IntTL::witness_junction(c_tri, a, b);
        assert_ne!(omega_tri, 0);
        assert_eq!(sq_tri, omega_tri * omega_tri);
        assert!(!on_port_tri);
    }

    #[test]
    fn canonical_words_charges_and_signed_returns() {
        assert_eq!(ChargeVal::Is.fuse(ChargeVal::IsNot), ChargeVal::Both);
        assert!(ChargeVal::Is.chi(ChargeVal::IsNot));
        assert!(!ChargeVal::Neither.chi(ChargeVal::Both));

        let wx = SignedWordVal::parse_sites("X").unwrap();
        let wz = SignedWordVal::parse_sites("Z").unwrap();
        let wj = SignedWordVal::parse_sites("J").unwrap();
        let wy = SignedWordVal::parse_sites("Y").unwrap();
        assert_eq!(wx.mul(&wz).unwrap(), wj);
        let zx = wz.mul(&wx).unwrap();
        assert_eq!(zx.phase, 2);
        assert!(zx.sign_bit());
        assert_eq!(wj.dual().dual(), wj);
        assert_eq!(wy.mul(&wy.inverse()).unwrap(), SignedWordVal::identity(1));

        // s = (0,1) -> 1 vs bbs = (2,1) -> 9
        assert_eq!(signed_return_count(0, 1), 1);
        assert_eq!(signed_return_count(2, 1), 9);
    }

    #[test]
    fn deterministic_force_logic_and_constructive_derive() {
        // Cases xy = 00, 01, 10, 11; record R = x; target q = x & y
        let records = vec![0, 0, 1, 1];
        let target = vec![false, false, false, true];
        assert_eq!(
            eval_force(&records, &0, &target),
            ForceVal::ForcedFalse { least_false: 0 }
        );
        assert_eq!(
            eval_force(&records, &1, &target),
            ForceVal::Free {
                least_false: 2,
                least_true: 3
            }
        );
        assert_eq!(eval_force(&records, &99, &target), ForceVal::Infeasible);

        // Covers(x, x & y) fails with canonical least collision (2, 3)
        match eval_covers(&records, &target) {
            CoversVal::Collision {
                i,
                j,
                supplement_labels,
                ..
            } => {
                assert_eq!((i, j), (2, 3));
                assert_eq!(supplement_labels, 2);
            }
            _ => panic!("expected collision"),
        }

        // Constructive derive((x, y), x & y) synthesizes exact Formula evaluating to x & y
        let reads = vec![
            vec![false, false],
            vec![false, true],
            vec![true, false],
            vec![true, true],
        ];
        let f = derive_formula(&reads, &target).expect("determined by (x, y)");
        for (idx, r) in reads.iter().enumerate() {
            assert_eq!(f.eval(r), target[idx]);
        }

        // Force-Switch 3-CNF: SAT vs UNSAT
        let sat_clauses = [[1, 2, 3], [-1, -2, -3]];
        assert_eq!(
            eval_switch(3, &sat_clauses),
            ForceVal::Free {
                least_false: 0,
                least_true: 1
            }
        );
        let unsat_clauses = [[1, 1, 1], [-1, -1, -1]];
        assert_eq!(
            eval_switch(1, &unsat_clauses),
            ForceVal::ForcedFalse { least_false: 0 }
        );
    }

    #[test]
    fn cancellation_dual_reversible_quotient_and_shared_panel_cost() {
        // 4 cases 00, 01, 10, 11: reads x = 0b1100, y = 0b1010 -> D({x,y}) = {0b1111} (4-case obstruction!)
        let d = cancellation_dual(4, &[0b1100, 0b1010]);
        assert_eq!(d, vec![0b1111]);

        // Reversible check: non-injective collapse 0->2, 1->0, 2->2, 3->2 on 4-position blueprint machine
        let view = vec![0, 0, 1, 1];
        let advance = vec![2, 0, 2, 2];
        let q = compile_reversible_quotient(&view, &[advance]);
        assert_eq!(q.num_classes, 3);
        assert!(!q.is_reversible);
        assert!(q.backward_collision.is_some());

        // Shared circuit cost: on 3 bits (8 cases), xy and xz cost 1 each alone, 2 jointly!
        let x: u64 = 0b1111_0000;
        let y: u64 = 0b1100_1100;
        let z: u64 = 0b1010_1010;
        let xy = x & y;
        let xz = x & z;
        assert!(eval_shared_build(8, &[x, y, z], &[xy], 1).is_some());
        assert!(eval_shared_build(8, &[x, y, z], &[xz], 1).is_some());
        assert!(eval_shared_build(8, &[x, y, z], &[xy, xz], 1).is_none());
        assert!(eval_shared_build(8, &[x, y, z], &[xy, xz], 2).is_some());

        // PanelCost J_w(x & y) on 4 cases: J_1 = 1, J_2 = 0!
        let x2: u64 = 0b1100;
        let y2: u64 = 0b1010;
        let xy2 = x2 & y2;
        assert_eq!(eval_panel_cost_jw(4, &[x2, y2], xy2, 1, 2).unwrap().0, 1);
        assert_eq!(eval_panel_cost_jw(4, &[x2, y2], xy2, 2, 2).unwrap().0, 0);
    }
}
