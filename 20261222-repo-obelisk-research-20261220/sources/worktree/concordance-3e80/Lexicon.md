# The 32 words in execution

[Overview](Report.md) · [Binary dictionary](dictionary.json) · [Native runs](Native.tsv) · [Parser](../fundamental-9d56c052/rust/src/parser.rs) · [Evaluator](../fundamental-9d56c052/rust/src/engine.rs)

Dictionary fields below are quoted verbatim from this binary. They describe its intended contract. The linked invocation is evidence for a specific use. A declaration of cost zero does not imply zero execution time or memory. Counts cover programs containing the token outside comments.

## 01 · model

[Seven.obl line 1](../gamma-witness-01a2913b/Seven.obl#L1) · 135 programs · dictionary change cost 0

    model All {

    model(name, ports, cases, laws) -> ModelScope

    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }

> Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

Declared anchor `ObeliskDictionary.DictWord.model`

## 02 · port

[Profile.obl line 2](../concord-29159/Profile.obl#L2) · 56 programs · dictionary change cost 0

    port [A,B]

    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>

    PortId(Nat) | Port<Rat>(u, v)

> Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

Declared anchor `Obelisk.ExteriorField.Port / ObeliskDictionary.PortId`

## 03 · line

[Incidence.obl line 6](../overlap-order-01a2915b/Incidence.obl#L6) · 7 programs · dictionary change cost 0

    line ab = line(A,B)

    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>

    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0

> State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

Declared anchor `ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine`

## 04 · case

[Checked.obl line 2](../concord-29078/Checked.obl#L2) · 115 programs · dictionary change cost 0

    case [zz,zo,oz,oo]

    case([x_0, ..., x_{N-1}]) -> Domain<N>

    Domain(Fin N)

> Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

Declared anchor `ObeliskDictionary.DictWord.case_`

## 05 · word

[03_participation_and_wiring.obl line 37](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L37) · 2 programs · dictionary change cost 0

    word w_left    = word("XI")

    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>

    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }

> Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

Declared anchor `ObeliskDictionary.SignedWord.mul`

## 06 · bit

[01_otherness_and_charges.obl line 30](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30) · 2 programs · dictionary change cost 0

    read which_item  = [bit(0), bit(1)]

    bit(b: Bool) -> Formula<k>

    BitVal(false | true)

> eval(bit(b), rho) = b for every case valuation rho.

Declared anchor `ObeliskDictionary.Formula.bit`

## 07 · read

[Constants.obl line 4](../compose-audit-3e80/Constants.obl#L4) · 131 programs · dictionary change cost 0

    read a = [0,0,1,1]

    read(i: Fin k) -> Formula<k>

    Formula::Read(i)

> eval(read(i), rho) = rho[i] at the current aligned case snapshot.

Declared anchor `ObeliskDictionary.Formula.read`

## 08 · compare

[Joint.obl line 4](../compose-audit-3e80/Joint.obl#L4) · 56 programs · dictionary change cost 0

    compare([[A, B]])

    compare(u, v) -> BitVal

    BitVal (0 = silence, 1 = positive otherness)

> Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

Declared anchor `ObeliskFundamental.B`

## 09 · other

[Contacts.obl line 5](../gamma-compose-01a2913b/Contacts.obl#L5) · 99 programs · dictionary change cost 0

    c = other(a,b)

    other(a: Formula<k>, b: Formula<k>) -> Formula<k>

    Formula::Other(a, b) / BitVal(a ^ b)

> eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

Declared anchor `ObeliskDictionary.Formula.other / Cut.Query.other`

## 10 · change

[Supports.obl line 8](../concord-29078/Supports.obl#L8) · 78 programs · dictionary change cost 1

    read q3 = change(x,y)

    change(a: Formula<k>, b: Formula<k>) -> Formula<k>

    Formula::Change(a, b) / BitVal(a & b)

> eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

Declared anchor `ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and`

## 11 · branch

[04_operational_memory_and_permissions.obl line 48](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48) · 1 programs · dictionary change cost 1

    f_folded = branch(0, read(1), bit(0))

    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>

    Formula<k> evaluating to if rho[r] then yes else no

> Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

Declared anchor `ObeliskDictionary.Formula.normBranch`

## 12 · turn

[Plane.obl line 8](../standing-cross-3e80/Plane.obl#L8) · 37 programs · dictionary change cost 0

    c = turn(b,a)

    turn(a: Profile, x: Profile) -> Profile

    Profile(Bits)

> T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

Declared anchor `ObeliskFundamental.turn`

## 13 · braid

[Sample.obl line 290](../gamma-joint-01a2913b/Sample.obl#L290) · 7 programs · dictionary change cost 0

    t = braid(z0,[0])

    braid(a: Profile, x: Profile) -> (Profile, Profile)

    (Profile, Profile)

> R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

Declared anchor `ObeliskFundamental.crossing_preserves`

## 14 · produce

[Path.obl line 7](../enactment-3e80/Path.obl#L7) · 6 programs · dictionary change cost 0

    v0 = produce(A,A)

    produce(x: Profile, y: Profile) -> Profile

    Profile(Bits)

> F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

Declared anchor `Gate.produce`

## 15 · witness

[Incidence.obl line 10](../overlap-order-01a2915b/Incidence.obl#L10) · 3 programs · dictionary change cost 0

    prove witness(bq,ab,bc)

    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>

    WitnessVal { omega: R, sq: R, on_shared_port: Bool }

> Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

Declared anchor `ObeliskUnified.commring_witness_shared_port_discriminant`

## 16 · compose

[Incidence.obl line 13](../overlap-order-01a2915b/Incidence.obl#L13) · 6 programs · dictionary change cost 1

    prove compose(ab,bc)

    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>

    LineVal { p, r } (p != r)

> Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

Declared anchor `ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port`

## 17 · compile

[Profile.obl line 20](../concord-29159/Profile.obl#L20) · 16 programs · dictionary change cost 0

    future = compile(points,joint,[turn(A)])

    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine

    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }

> Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

Declared anchor `Cut.future_covers / ObeliskUnified.zero_record_reversible_iff`

## 18 · enact

[02_three_slot_quaternion_sign.obl line 21](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21) · 2 programs · dictionary change cost 0

    word w_j2      = enact(w_j, w_j)

    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>

    SignedWord<n>

> Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

Declared anchor `ObeliskDictionary.SignedWord.dual`

## 19 · covers

[Table.obl line 41](../standing-cross-3e80/Table.obl#L41) · 67 programs · dictionary change cost 0

    prove covers(z,z)

    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>

    Determined(Table) | Collision(i, j, r, y_i, y_j)

> Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

Declared anchor `ObeliskDictionary.evalCovers_sound_complete`

## 20 · force

[Incoming.obl line 13](../gamma-witness-01a2913b/Incoming.obl#L13) · 69 programs · dictionary change cost 0

    prove force(at0,1,r3,1)

    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal

    ForceVal (4-valued forcing lattice with least witnesses)

> Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

Declared anchor `ObeliskDictionary.evalForce_infeasible_iff`

## 21 · switch

[Switch.obl line 10](../concord-29159/Switch.obl#L10) · 2 programs · dictionary change cost 0

    prove switch(1,[[1,1,1],[-1,-1,-1]])

    switch(n_vars: Nat, clauses_3cnf) -> ForceVal

    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]

> Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

Declared anchor `Inevitable.inevitable / ObeliskDictionary.evalSwitch`

## 22 · perp

[Orientation.obl line 25](../concord-29159/Orientation.obl#L25) · 2 programs · dictionary change cost 0

    prove perp([x,gap])

    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>

    Sorted Vec<(usize, usize)>

> Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

Declared anchor `Perp.hidden / Perp.double_perp`

## 23 · cancel

[ContactPairs.obl line 19](../grounding-29199/ContactPairs.obl#L19) · 9 programs · dictionary change cost 0

    prove cancel([x,y],[0,1,2,3])

    cancel(W: [Fin N -> Bool]) -> Vec<u64>

    Sorted nonempty subset bitmasks in D(W)

> Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

Declared anchor `Foundations.D / ObeliskFundamental.four_case_charge_bridge`

## 24 · derive

[Checked.obl line 21](../concord-29078/Checked.obl#L21) · 18 programs · dictionary change cost 0

    refute derive([x],joint)

    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>

    Ok(Formula<k>) | Err((i, j))

> Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

Declared anchor `ObeliskDictionary.deriveFormula_sound_complete`

## 25 · reuse

[Profile.obl line 19](../concord-29159/Profile.obl#L19) · 19 programs · dictionary change cost 0

    refute reuse(points,joint,[turn(A)])

    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal

    Determined(TransitionTable) | Collision

> Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

Declared anchor `Cut.reuse_iff`

## 26 · reversible

[Profile.obl line 22](../concord-29159/Profile.obl#L22) · 7 programs · dictionary change cost 0

    prove reversible(points,future,joint,[turn(A)])

    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal

    BijectiveQuotient | BackwardCollision { act, i, j }

> Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

Declared anchor `ObeliskUnified.zero_record_reversible_iff`

## 27 · build

[Constants.obl line 7](../compose-audit-3e80/Constants.obl#L7) · 22 programs · dictionary change cost 0

    prove build([a,b], [ones], 0)

    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal

    Synthesized(GateDAG) | DualRefuted { min_cost }

> Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

Declared anchor `Recursive.Build / PanelCost.cost`

## 28 · encode

[Checked.obl line 25](../concord-29078/Checked.obl#L25) · 6 programs · dictionary change cost 0

    prove encode([x,y],joint,2,0)

    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal

    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }

> Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

Declared anchor `PanelCost.threshold / PanelCost.one`

## 29 · decide

[Masks.obl line 19](../overlap-order-01a2915b/Masks.obl#L19) · 2 programs · dictionary change cost 0

    prove decide(4,[0,1,1,0],rules,[2,1],[["", 1], ["00", 1], ["01", 1], ["10", 0], ["11", 1]])

    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec

    UniformSpec { class: P | NP | coNP, clock_poly }

> Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

Declared anchor `Asymptotic.Exhausts`

## 30 · perp_inf

[05_shared_cost_and_cancellation.obl line 49](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49) · 1 programs · dictionary change cost 0

    prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)

    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness

    EventualThreshold(N_q) | SeparatingSubsequence

> q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

Declared anchor `Asymptotic.closure / PanelEntropy`

## 31 · prove

[Reduced.obl line 16](../gamma-support-01a2913b/Reduced.obl#L16) · 121 programs · dictionary change cost 0

    prove covers(z,z)

    prove(goal, cert) -> Verdict

    Verdict::Proved { cert_sha256 }

> Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

Declared anchor `ObeliskDictionary.DictWord.prove`

## 32 · refute

[Orientation.obl line 20](../concord-29159/Orientation.obl#L20) · 85 programs · dictionary change cost 0

    refute covers(gap,x)

    refute(goal, cert) -> Verdict

    Verdict::Refuted | Verdict::Infeasible

> Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

Declared anchor `ObeliskDictionary.DictWord.refute`

# Twenty complexity entries

[Local formal source](../fundamental-9d56c052/lean/StandardComplexity.lean) · [Finite machine and panel examples](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl)

These are dictionary definitions and declared anchors. The declaration index below identifies the local formal scope. A grouping may include concepts absent from that file. A finite check of machine outputs is evidence only for the specified inputs.

## 1 · DTM

> Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

> Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.

Declared anchor `ObeliskStandardComplexity.DTM / countable_DTM`

## 2 · DTIME(t(n))

> Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

> Worst-case deterministic step count across all inputs of length n.

Declared anchor `ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE`

## 3 · NTIME(t(n))

> Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

> Worst-case nondeterministic branch length / witness verification steps.

Declared anchor `ObeliskStandardComplexity.NTIME`

## 4 · DSPACE(s(n)) / NSPACE(s(n))

> Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

> Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).

Declared anchor `ObeliskStandardComplexity.DSPACE`

## 5 · L / NL

> L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

> O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).

Declared anchor `ObeliskStandardComplexity.ClassL`

## 6 · P

> P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

> Uniform deterministic polynomial time across all input lengths.

Declared anchor `ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator`

## 7 · NP

> Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

> Polynomial certificate length + uniform deterministic polynomial verification time.

Declared anchor `ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq`

## 8 · coNP

> coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

> Universal inevitability over all polynomial-length completions.

Declared anchor `ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable`

## 9 · PSPACE

> PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

> Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).

Declared anchor `ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE`

## 10 · EXP (EXPTIME)

> EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

> 2^{n^{O(1)}} deterministic steps.

Declared anchor `ObeliskStandardComplexity.ClassEXP`

## 11 · PH (Polynomial Hierarchy)

> Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

> Constant number i of alternating bounded polynomial existential/universal witness quantifiers.

Declared anchor `ObeliskStandardComplexity (alternating bounded verifier hierarchy)`

## 12 · FP, Karp (<=_m^p) & Cook (<=_T^p)

> FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

> Uniform deterministic polynomial-time transformation / oracle query reduction.

Declared anchor `ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP`

## 13 · NP-hard & NP-complete

> NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

> Polynomial-time many-one universality for all NP witness-search decision problems.

Declared anchor `ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero`

## 14 · BPP / RP / coRP / ZPP

> BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

> Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.

Declared anchor `ObeliskStandardComplexity.ClassBPP`

## 15 · #P

> Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

> Exact witness cardinality over polynomial-length fibres.

Declared anchor `ObeliskStandardComplexity.SharpP`

## 16 · BQP

> Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

> Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).

Declared anchor `ObeliskV6 (Clifford / Kraus / C76 quantum channel models)`

## 17 · SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

> Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

> Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).

Declared anchor `ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible`

## 18 · MC / c_and(f) (Multiplicative Complexity)

> Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

> Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.

Declared anchor `PanelCost.andCost / PanelCost.one`

## 19 · D^->(f) & J_w(f) (Communication & Panel Formation)

> One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

> Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).

Declared anchor `PanelCost.J / PanelCost.threshold`

## 20 · Myhill-Nerode & Bennett Reversible State Complexity

> DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.

> Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.

Declared anchor `ObeliskUnified.zero_record_reversible_iff / Cut.future_covers`

## Actual declarations in StandardComplexity.lean

[53](../fundamental-9d56c052/lean/StandardComplexity.lean#L53) `abbrev BitString := List Bool`  

[57](../fundamental-9d56c052/lean/StandardComplexity.lean#L57) `def polyBound (c k n : Nat) : Nat :=`  

[60](../fundamental-9d56c052/lean/StandardComplexity.lean#L60) `theorem polyBound_mono {c k m n : Nat} (h : m ≤ n) :`  

[65](../fundamental-9d56c052/lean/StandardComplexity.lean#L65) `theorem polyBound_zero_left (k n : Nat) : polyBound 0 k n = 0 := by`  

[71](../fundamental-9d56c052/lean/StandardComplexity.lean#L71) `inductive InSym where`  

[83](../fundamental-9d56c052/lean/StandardComplexity.lean#L83) `inductive Move where`  

[94](../fundamental-9d56c052/lean/StandardComplexity.lean#L94) `def Move.apply (pos : Nat) : Move → Nat`  

[99](../fundamental-9d56c052/lean/StandardComplexity.lean#L99) `theorem Move.apply_le_succ (pos : Nat) (m : Move) : m.apply pos ≤ pos + 1 := by`  

[103](../fundamental-9d56c052/lean/StandardComplexity.lean#L103) `def readInput (y : BitString) : Nat → InSym`  

[111](../fundamental-9d56c052/lean/StandardComplexity.lean#L111) `theorem readInput_eq_startMarker_iff (y : BitString) (pos : Nat) :`  

[126](../fundamental-9d56c052/lean/StandardComplexity.lean#L126) `structure DTM where`  

[139](../fundamental-9d56c052/lean/StandardComplexity.lean#L139) `structure Config (M : DTM) where`  

[148](../fundamental-9d56c052/lean/StandardComplexity.lean#L148) `def initConfig (M : DTM) : Config M :=`  

[157](../fundamental-9d56c052/lean/StandardComplexity.lean#L157) `def isHalted (M : DTM) (x w : BitString) (cfg : Config M) : Bool :=`  

[162](../fundamental-9d56c052/lean/StandardComplexity.lean#L162) `def step (M : DTM) (x w : BitString) (cfg : Config M) : Config M :=`  

[179](../fundamental-9d56c052/lean/StandardComplexity.lean#L179) `def runFrom (M : DTM) (x w : BitString) : Nat → Config M → Config M`  

[184](../fundamental-9d56c052/lean/StandardComplexity.lean#L184) `def runSteps (M : DTM) (x w : BitString) (steps : Nat) : Config M :=`  

[187](../fundamental-9d56c052/lean/StandardComplexity.lean#L187) `theorem runFrom_add (M : DTM) (x w : BitString) (a b : Nat) (cfg : Config M) :`  

[196](../fundamental-9d56c052/lean/StandardComplexity.lean#L196) `theorem step_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}`  

[205](../fundamental-9d56c052/lean/StandardComplexity.lean#L205) `theorem runFrom_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}`  

[212](../fundamental-9d56c052/lean/StandardComplexity.lean#L212) `theorem halted_mono {M : DTM} {x w : BitString} {t₁ t₂ : Nat} (hle : t₁ ≤ t₂)`  

[223](../fundamental-9d56c052/lean/StandardComplexity.lean#L223) `def acceptsAt (M : DTM) (x w : BitString) (steps : Nat) : Bool :=`  

[228](../fundamental-9d56c052/lean/StandardComplexity.lean#L228) `def decidesInTime (M : DTM) (t : Nat → Nat) (L : Question BitString) : Prop :=`  

[234](../fundamental-9d56c052/lean/StandardComplexity.lean#L234) `def decidesInSpace (M : DTM) (s : Nat → Nat) (L : Question BitString) : Prop :=`  

[241](../fundamental-9d56c052/lean/StandardComplexity.lean#L241) `theorem decidesInTime_mono {M : DTM} {t₁ t₂ : Nat → Nat} {L : Question BitString}`  

[309](../fundamental-9d56c052/lean/StandardComplexity.lean#L309) `theorem runSteps_maxWorkPos_le (M : DTM) (x w : BitString) (steps : Nat) :`  

[324](../fundamental-9d56c052/lean/StandardComplexity.lean#L324) `def DTIME (t : Nat → Nat) : Set (Question BitString) :=`  

[328](../fundamental-9d56c052/lean/StandardComplexity.lean#L328) `def NTIME (t : Nat → Nat) : Set (Question BitString) :=`  

[338](../fundamental-9d56c052/lean/StandardComplexity.lean#L338) `def DSPACE (s : Nat → Nat) : Set (Question BitString) :=`  

[342](../fundamental-9d56c052/lean/StandardComplexity.lean#L342) `def ClassL : Set (Question BitString) :=`  

[346](../fundamental-9d56c052/lean/StandardComplexity.lean#L346) `def ClassP : Set (Question BitString) :=`  

[353](../fundamental-9d56c052/lean/StandardComplexity.lean#L353) `def ClassNP : Set (Question BitString) :=`  

[365](../fundamental-9d56c052/lean/StandardComplexity.lean#L365) `def ClassCoNP : Set (Question BitString) :=`  

[369](../fundamental-9d56c052/lean/StandardComplexity.lean#L369) `def ClassPSPACE : Set (Question BitString) :=`  

[373](../fundamental-9d56c052/lean/StandardComplexity.lean#L373) `def ClassEXP : Set (Question BitString) :=`  

[378](../fundamental-9d56c052/lean/StandardComplexity.lean#L378) `def ClassBPP : Set (Question BitString) :=`  

[393](../fundamental-9d56c052/lean/StandardComplexity.lean#L393) `def SharpP : Set (BitString → Nat) :=`  

[408](../fundamental-9d56c052/lean/StandardComplexity.lean#L408) `def ClassPpoly : Set (Question BitString) :=`  

[418](../fundamental-9d56c052/lean/StandardComplexity.lean#L418) `theorem DTIME_subset_DSPACE (t : Nat → Nat) : DTIME t ⊆ DSPACE t := by`  

[425](../fundamental-9d56c052/lean/StandardComplexity.lean#L425) `theorem ClassP_subset_ClassPSPACE : ClassP ⊆ ClassPSPACE := by`  

[431](../fundamental-9d56c052/lean/StandardComplexity.lean#L431) `theorem ClassP_subset_ClassPpoly : ClassP ⊆ ClassPpoly := by`  

[438](../fundamental-9d56c052/lean/StandardComplexity.lean#L438) `theorem ClassP_subset_ClassNP : ClassP ⊆ ClassNP := by`  

[460](../fundamental-9d56c052/lean/StandardComplexity.lean#L460) `def complDTM (M : DTM) : DTM :=`  

[488](../fundamental-9d56c052/lean/StandardComplexity.lean#L488) `theorem compl_mem_ClassP {L : Question BitString} (hL : L ∈ ClassP) :`  

[505](../fundamental-9d56c052/lean/StandardComplexity.lean#L505) `theorem ClassP_subset_ClassCoNP : ClassP ⊆ ClassCoNP := by`  

[510](../fundamental-9d56c052/lean/StandardComplexity.lean#L510) `def constDTM (b : Bool) : DTM :=`  

[517](../fundamental-9d56c052/lean/StandardComplexity.lean#L517) `theorem const_mem_ClassP (b : Bool) : (fun (_ : BitString) => b) ∈ ClassP := by`  

[525](../fundamental-9d56c052/lean/StandardComplexity.lean#L525) `inductive CombPhase (S₁ S₂ : Nat) where`  

[532](../fundamental-9d56c052/lean/StandardComplexity.lean#L532) `abbrev combNumStates (S₁ S₂ : Nat) : Nat :=`  

[703](../fundamental-9d56c052/lean/StandardComplexity.lean#L703) `abbrev combineDTM (op : Bool → Bool → Bool) (M₁ M₂ : DTM) : DTM :=`  

[1074](../fundamental-9d56c052/lean/StandardComplexity.lean#L1074) `theorem combineDTM_decides (op : Bool → Bool → Bool) {M₁ M₂ : DTM}`  

[1223](../fundamental-9d56c052/lean/StandardComplexity.lean#L1223) `theorem binary_closed_ClassP (op : Bool → Bool → Bool)`  

[1250](../fundamental-9d56c052/lean/StandardComplexity.lean#L1250) `theorem other_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :`  

[1254](../fundamental-9d56c052/lean/StandardComplexity.lean#L1254) `theorem change_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :`  

[1260](../fundamental-9d56c052/lean/StandardComplexity.lean#L1260) `theorem derives_closed_ClassP (b : Question BitString) (h : LogicOfSigns.Derives ClassP b) :`  

[1278](../fundamental-9d56c052/lean/StandardComplexity.lean#L1278) `def InFP (f : BitString → BitString) : Prop :=`  

[1283](../fundamental-9d56c052/lean/StandardComplexity.lean#L1283) `def KarpReduces (L₁ L₂ : Question BitString) : Prop :=`  

[1286](../fundamental-9d56c052/lean/StandardComplexity.lean#L1286) `theorem karp_refl (L : Question BitString) : KarpReduces L L :=`  

[1289](../fundamental-9d56c052/lean/StandardComplexity.lean#L1289) `theorem karp_trans {L₁ L₂ L₃ : Question BitString}`  

[1323](../fundamental-9d56c052/lean/StandardComplexity.lean#L1323) `theorem karp_closed_ClassP {L₁ L₂ : Question BitString}`  

[1331](../fundamental-9d56c052/lean/StandardComplexity.lean#L1331) `def NPHard (L : Question BitString) : Prop :=`  

[1334](../fundamental-9d56c052/lean/StandardComplexity.lean#L1334) `def NPComplete (L : Question BitString) : Prop :=`  

[1339](../fundamental-9d56c052/lean/StandardComplexity.lean#L1339) `theorem np_complete_in_P_iff_P_eq_NP {L₀ : Question BitString} (hNPC : NPComplete L₀) :`  

[1384](../fundamental-9d56c052/lean/StandardComplexity.lean#L1384) `theorem countable_ClassP : Countable ↥ClassP := by`  

[1406](../fundamental-9d56c052/lean/StandardComplexity.lean#L1406) `theorem exists_exhausting_P_panel :`  

[1415](../fundamental-9d56c052/lean/StandardComplexity.lean#L1415) `theorem ClassP_eq_double_annihilator :`  

[1427](../fundamental-9d56c052/lean/StandardComplexity.lean#L1427) `theorem ClassP_eq_ClassNP_iff_annihilators_eq :`  

[1436](../fundamental-9d56c052/lean/StandardComplexity.lean#L1436) `theorem ClassP_ne_ClassNP_iff_orthogonal_sequence :`  

[1456](../fundamental-9d56c052/lean/StandardComplexity.lean#L1456) `theorem ClassP_eq_ClassNP_iff_panel_entropy_zero`  

[1465](../fundamental-9d56c052/lean/StandardComplexity.lean#L1465) `def NonuniformZeroGate : Set (Question BitString) :=`  

[1468](../fundamental-9d56c052/lean/StandardComplexity.lean#L1468) `theorem NonuniformZeroGate_subset_ClassPpoly : NonuniformZeroGate ⊆ ClassPpoly := by`  

[1492](../fundamental-9d56c052/lean/StandardComplexity.lean#L1492) `theorem nonuniform_zero_gate_not_exhaustible :`  

[1518](../fundamental-9d56c052/lean/StandardComplexity.lean#L1518) `theorem ClassPpoly_not_exhaustible :`  

[1539](../fundamental-9d56c052/lean/StandardComplexity.lean#L1539) `def evenOnes (x : BitString) : Bool :=`  

[1543](../fundamental-9d56c052/lean/StandardComplexity.lean#L1543) `def parityDTM : DTM where`  

[1603](../fundamental-9d56c052/lean/StandardComplexity.lean#L1603) `theorem parityDTM_decides_evenOnes :`  

[1629](../fundamental-9d56c052/lean/StandardComplexity.lean#L1629) `theorem evenOnes_in_ClassP : evenOnes ∈ ClassP :=`  

[1632](../fundamental-9d56c052/lean/StandardComplexity.lean#L1632) `theorem evenOnes_replicate_two_mul (n : Nat) (b : Bool) :`  

[1649](../fundamental-9d56c052/lean/StandardComplexity.lean#L1649) `def padEvenPairs (pref : List (BitString × BitString)) (n : Nat) : BitString × BitString :=`  

[1658](../fundamental-9d56c052/lean/StandardComplexity.lean#L1658) `theorem evenOnes_orth_padEvenPairs (pref : List (BitString × BitString)) (N0 : Nat)`  