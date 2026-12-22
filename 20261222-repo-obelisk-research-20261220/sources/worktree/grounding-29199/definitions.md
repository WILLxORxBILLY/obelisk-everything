# Native vocabulary

The indented fields below reproduce compiler metadata. The source lines show actual uses in successfully evaluated programs. A source occurrence tests syntax in context. In particular run evaluates judgments and certify is a separate path. Descriptions of Lean emission, mathematical universality and costs in the dictionary are claims of the dictionary.

## 1 · model

Scope the permitted observations and actions. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 2

    model TwoItems {

    division = I. Sovereign Model, Port & Active 2-End State

    signature = model(name, ports, cases, laws) -> ModelScope

    deterministic_rule = Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

    canonical_value = ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.DictWord.model

## 2 · port

Name an endpoint in a supplied comparison system. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 3

    port [a, b]

    division = I. Sovereign Model, Port & Active 2-End State

    signature = port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>

    deterministic_rule = Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

    canonical_value = PortId(Nat) | Port<Rat>(u, v)

    paid_change_cost = 0

    lean_anchor = Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

## 3 · line

Keep distinct active endpoints and expose refused collapse. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 8

    line span_ab = line(a, b)

    division = I. Sovereign Model, Port & Active 2-End State

    signature = line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>

    deterministic_rule = State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

    canonical_value = LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0

    paid_change_cost = 0

    lean_anchor = ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

## 4 · case

Index possible realizations, including incompatible continuations. [02_three_slot_quaternion_sign.obl](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) line 4

    case [id_run, p2_run]

    division = I. Sovereign Model, Port & Active 2-End State

    signature = case([x_0, ..., x_{N-1}]) -> Domain<N>

    deterministic_rule = Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

    canonical_value = Domain(Fin N)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.DictWord.case_

## 5 · word

Retain phase and order through signed exchanges. [02_three_slot_quaternion_sign.obl](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) line 19

    word w_j       = word("X", "Z")

    division = I. Sovereign Model, Port & Active 2-End State

    signature = word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>

    deterministic_rule = Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

    canonical_value = SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.SignedWord.mul

## 6 · bit

Represent one specified yes or no. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 30

    read which_item  = [bit(0), bit(1)]

    division = II. Force-Logic Formula Constructors

    signature = bit(b: Bool) -> Formula<k>

    deterministic_rule = eval(bit(b), rho) = b for every case valuation rho.

    canonical_value = BitVal(false | true)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.Formula.bit

## 7 · read

Make an observable available on the cases. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 28

    read read_a      = a

    division = II. Force-Logic Formula Constructors

    signature = read(i: Fin k) -> Formula<k>

    deterministic_rule = eval(read(i), rho) = rho[i] at the current aligned case snapshot.

    canonical_value = Formula::Read(i)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.Formula.read

## 8 · compare

Test a relationship between endpoints or profiles. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 4

    compare = [[0, 1], [1, 0]]

    division = II. Force-Logic Formula Constructors

    signature = compare(u, v) -> BitVal

    deterministic_rule = Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

    canonical_value = BitVal (0 = silence, 1 = positive otherness)

    paid_change_cost = 0

    lean_anchor = ObeliskFundamental.B

## 9 · other

Take a difference mod two on bits. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 11

    q_neutral   = other(a, a)

    division = II. Force-Logic Formula Constructors

    signature = other(a: Formula<k>, b: Formula<k>) -> Formula<k>

    deterministic_rule = eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

    canonical_value = Formula::Other(a, b) / BitVal(a ^ b)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.Formula.other / Cut.Query.other

## 10 · change

Require both inputs and pay the nonlinear cost. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 15

    read v_both = change(r_a, r_b)

    division = II. Force-Logic Formula Constructors

    signature = change(a: Formula<k>, b: Formula<k>) -> Formula<k>

    deterministic_rule = eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

    canonical_value = Formula::Change(a, b) / BitVal(a & b)

    paid_change_cost = 1

    lean_anchor = ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

## 11 · branch

Condition a reply on a measured distinction. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 48

    f_folded = branch(0, read(1), bit(0))

    division = II. Force-Logic Formula Constructors

    signature = branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>

    deterministic_rule = Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

    canonical_value = Formula<k> evaluating to if rho[r] then yes else no

    paid_change_cost = 1

    lean_anchor = ObeliskDictionary.Formula.normBranch

## 12 · turn

Transform a profile at an active port. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 25

    order_ab = turn(b, turn(a, a))

    division = III. Endogenous Sovereign Multi-End Operators

    signature = turn(a: Profile, x: Profile) -> Profile

    deterministic_rule = T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

    canonical_value = Profile(Bits)

    paid_change_cost = 0

    lean_anchor = ObeliskFundamental.turn

## 13 · braid

Pass neighboring factors in a chosen order. [02_three_slot_quaternion_sign.obl](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) line 12

    reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])

    division = III. Endogenous Sovereign Multi-End Operators

    signature = braid(a: Profile, x: Profile) -> (Profile, Profile)

    deterministic_rule = R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

    canonical_value = (Profile, Profile)

    paid_change_cost = 0

    lean_anchor = ObeliskFundamental.crossing_preserves

## 14 · produce

Generate a profile under the declared product. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 16

    q_prod      = produce(a, b)

    division = III. Endogenous Sovereign Multi-End Operators

    signature = produce(x: Profile, y: Profile) -> Profile

    deterministic_rule = F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

    canonical_value = Profile(Bits)

    paid_change_cost = 0

    lean_anchor = Gate.produce

## 15 · witness

Expose incidence through a shared port. [03_participation_and_wiring.obl](../fundamental-9d56c052/examples/03_participation_and_wiring.obl) line 20

    w_star = witness(e_cs, e_ac, e_cb)

    division = III. Endogenous Sovereign Multi-End Operators

    signature = witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>

    deterministic_rule = Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

    canonical_value = WitnessVal { omega: R, sq: R, on_shared_port: Bool }

    paid_change_cost = 0

    lean_anchor = ObeliskUnified.commring_witness_shared_port_discriminant

## 16 · compose

Remove a compatible intermediate port. [03_participation_and_wiring.obl](../fundamental-9d56c052/examples/03_participation_and_wiring.obl) line 24

    line e_ab = compose(e_ac, e_cb)

    division = III. Endogenous Sovereign Multi-End Operators

    signature = compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>

    deterministic_rule = Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

    canonical_value = LineVal { p, r } (p != r)

    paid_change_cost = 1

    lean_anchor = ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

## 17 · compile

Refine a view until futures agree. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 18

    q_turn_a = compile(profiles, v_both, [turn(A)])

    division = III. Endogenous Sovereign Multi-End Operators

    signature = compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine

    deterministic_rule = Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

    canonical_value = QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }

    paid_change_cost = 0

    lean_anchor = Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

## 18 · enact

Apply a permitted signed word operation. [02_three_slot_quaternion_sign.obl](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) line 21

    word w_j2      = enact(w_j, w_j)

    division = III. Endogenous Sovereign Multi-End Operators

    signature = enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>

    deterministic_rule = Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

    canonical_value = SignedWord<n>

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.SignedWord.dual

## 19 · covers

Test whether a record determines a target. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 32

    prove covers(read_a, which_item)

    division = IV. Force-Logic Judgments

    signature = covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>

    deterministic_rule = Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

    canonical_value = Determined(Table) | Collision(i, j, r, y_i, y_j)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.evalCovers_sound_complete

## 20 · force

Classify the possible replies within one fibre. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 34

    prove force(read_a, 1, which_item, 1)

    division = IV. Force-Logic Judgments

    signature = force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal

    deterministic_rule = Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

    canonical_value = ForceVal (4-valued forcing lattice with least witnesses)

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.evalForce_infeasible_iff

## 21 · switch

Turn formula extension into an availability question. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 35

    prove switch(1, [[1, 1, 1], [-1, -1, -1]])

    division = IV. Force-Logic Judgments

    signature = switch(n_vars: Nat, clauses_3cnf) -> ForceVal

    deterministic_rule = Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

    canonical_value = ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]

    paid_change_cost = 0

    lean_anchor = Inevitable.inevitable / ObeliskDictionary.evalSwitch

## 22 · perp

Look for indistinguishable cases. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 50

    prove perp([r_a, r_b])

    division = IV. Force-Logic Judgments

    signature = perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>

    deterministic_rule = Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

    canonical_value = Sorted Vec<(usize, usize)>

    paid_change_cost = 0

    lean_anchor = Perp.hidden / Perp.double_perp

## 23 · cancel

Test an even parity obstruction to affine recovery. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 11

    prove cancel([x2, y2], [0, 1, 2, 3])

    division = IV. Force-Logic Judgments

    signature = cancel(W: [Fin N -> Bool]) -> Vec<u64>

    deterministic_rule = Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

    canonical_value = Sorted nonempty subset bitmasks in D(W)

    paid_change_cost = 0

    lean_anchor = Foundations.D / ObeliskFundamental.four_case_charge_bridge

## 24 · derive

Construct a Boolean expression or exhibit a collision. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 52

    prove derive([r_a, r_b], v_both)

    division = IV. Force-Logic Judgments

    signature = derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>

    deterministic_rule = Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

    canonical_value = Ok(Formula<k>) | Err((i, j))

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.deriveFormula_sound_complete

## 25 · reuse

Ask if the record survives one allowed action including refusal. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 23

    refute reuse(profiles, v_both, [turn(A)])

    division = IV. Force-Logic Judgments

    signature = reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal

    deterministic_rule = Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

    canonical_value = Determined(TransitionTable) | Collision

    paid_change_cost = 0

    lean_anchor = Cut.reuse_iff

## 26 · reversible

Test backwards as well as forwards identification. [04_operational_memory_and_permissions.obl](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) line 27

    refute reversible(profiles, q_prod_a, r_b, [produce(A)])

    division = IV. Force-Logic Judgments

    signature = reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal

    deterministic_rule = Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

    canonical_value = BijectiveQuotient | BackwardCollision { act, i, j }

    paid_change_cost = 0

    lean_anchor = ObeliskUnified.zero_record_reversible_iff

## 27 · build

Bound shared formation cost. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 13

    refute build([x2, y2], [xy2], 0)

    division = V. Shared Formation Cost & Standard Complexity

    signature = build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal

    deterministic_rule = Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

    canonical_value = Synthesized(GateDAG) | DualRefuted { min_cost }

    paid_change_cost = 0

    lean_anchor = Recursive.Build / PanelCost.cost

## 28 · encode

Bound formation cost with a limited output width. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 30

    prove encode([bx, by_w, bz], xyz, 3, 0)

    division = V. Shared Formation Cost & Standard Complexity

    signature = encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal

    deterministic_rule = Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

    canonical_value = Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }

    paid_change_cost = 0

    lean_anchor = PanelCost.threshold / PanelCost.one

## 29 · decide

Evaluate a specified machine on supplied inputs. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 48

    prove decide(3, [0, 1, 0], parity_rules, [2, 1], [["", 1], ["1", 0], ["11", 1], ["101", 1], ["111", 0]])

    division = V. Shared Formation Cost & Standard Complexity

    signature = decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec

    deterministic_rule = Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

    canonical_value = UniformSpec { class: P | NP | coNP, clock_poly }

    paid_change_cost = 0

    lean_anchor = Asymptotic.Exhausts

## 30 · perp_inf

Test an indicated finite prefix or special obstruction. [05_shared_cost_and_cancellation.obl](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) line 49

    prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)

    division = V. Shared Formation Cost & Standard Complexity

    signature = perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness

    deterministic_rule = q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

    canonical_value = EventualThreshold(N_q) | SeparatingSubsequence

    paid_change_cost = 0

    lean_anchor = Asymptotic.closure / PanelEntropy

## 31 · prove

Request the positive judgment. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 32

    prove covers(read_a, which_item)

    division = VI. Kernel Verification & Certificate Directives

    signature = prove(goal, cert) -> Verdict

    deterministic_rule = Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

    canonical_value = Verdict::Proved { cert_sha256 }

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.DictWord.prove

## 32 · refute

Request the negative judgment. [01_otherness_and_charges.obl](../fundamental-9d56c052/examples/01_otherness_and_charges.obl) line 33

    refute covers(silent_read, which_item)

    division = VI. Kernel Verification & Certificate Directives

    signature = refute(goal, cert) -> Verdict

    deterministic_rule = Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

    canonical_value = Verdict::Refuted | Verdict::Infeasible

    paid_change_cost = 0

    lean_anchor = ObeliskDictionary.DictWord.refute

# Complexity groups

Read these compiler entries with the scope corrections in [the analysis](README.md). Local anchors are reproduced verbatim.

## 1 · DTM

    lean_anchor = ObeliskStandardComplexity.DTM / countable_DTM

    obelisk_bridge_and_scope = 100% computable deterministic transition step; countable machine descriptions (Countable DTM) enable exhausting finite test panels.

    resource_model = Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.

    standard_definition = Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

## 2 · DTIME(t(n))

    lean_anchor = ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE

    obelisk_bridge_and_scope = Implements decide(L, O(t(n))); satisfies DTIME(t) subseteq DSPACE(t).

    resource_model = Worst-case deterministic step count across all inputs of length n.

    standard_definition = Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

## 3 · NTIME(t(n))

    lean_anchor = ObeliskStandardComplexity.NTIME

    obelisk_bridge_and_scope = Existential completion semantics over bounded witness fibres.

    resource_model = Worst-case nondeterministic branch length / witness verification steps.

    standard_definition = Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

## 4 · DSPACE(s(n)) / NSPACE(s(n))

    lean_anchor = ObeliskStandardComplexity.DSPACE

    obelisk_bridge_and_scope = Asymptotic uniform work-tape memory; distinct from finite interface Nerode quotient width ceil(log_2 K).

    resource_model = Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).

    standard_definition = Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

## 5 · L / NL

    lean_anchor = ObeliskStandardComplexity.ClassL

    obelisk_bridge_and_scope = Uniform logarithmic work memory for pointer/graph reachability.

    resource_model = O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).

    standard_definition = L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

## 6 · P

    lean_anchor = ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator

    obelisk_bridge_and_scope = Closed under bit, complement, other (XOR), change (AND), and Derives (Formula); countably exhaustible, proving P = P^{perp_inf perp_inf}.

    resource_model = Uniform deterministic polynomial time across all input lengths.

    standard_definition = P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

## 7 · NP

    lean_anchor = ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq

    obelisk_bridge_and_scope = P subseteq NP; P = NP <-> P^{perp_inf} = NP^{perp_inf}; P != NP <-> exists L in NP and d in P^{perp_inf} separating L at every stage.

    resource_model = Polynomial certificate length + uniform deterministic polynomial verification time.

    standard_definition = Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

## 8 · coNP

    lean_anchor = ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable

    obelisk_bridge_and_scope = P subseteq coNP; ForceSwitch inevitability (Extend(F,s) -> s=false, i.e. evalSwitch(F)=ForcedFalse) is coNP-complete.

    resource_model = Universal inevitability over all polynomial-length completions.

    standard_definition = coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

## 9 · PSPACE

    lean_anchor = ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE

    obelisk_bridge_and_scope = Captures full quantified Boolean forcing (TQBF) and bounded-width multi-round game evaluation.

    resource_model = Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).

    standard_definition = PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

## 10 · EXP (EXPTIME)

    lean_anchor = ObeliskStandardComplexity.ClassEXP

    obelisk_bridge_and_scope = Contains uncapped brute-force 2^n truth-table / 3-CNF ForceSwitch assignment sweeps.

    resource_model = 2^{n^{O(1)}} deterministic steps.

    standard_definition = EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

## 11 · PH (Polynomial Hierarchy)

    lean_anchor = ObeliskStandardComplexity (alternating bounded verifier hierarchy)

    obelisk_bridge_and_scope = Karp-Lipton theorem: NP subseteq P/poly => PH collapses to Sigma_2^p.

    resource_model = Constant number i of alternating bounded polynomial existential/universal witness quantifiers.

    standard_definition = Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

## 12 · FP, Karp (<=_m^p) & Cook (<=_T^p)

    lean_anchor = ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP

    obelisk_bridge_and_scope = Transitive & reflexive; preserves ClassP under pullback (L_1 <=_m^p L_2 & L_2 in P => L_1 in P); transports P^{perp_inf} separating sequences.

    resource_model = Uniform deterministic polynomial-time transformation / oracle query reduction.

    standard_definition = FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

## 13 · NP-hard & NP-complete

    lean_anchor = ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero

    obelisk_bridge_and_scope = For any NPComplete(L_0): L_0 in P <-> P = NP <-> exists m, E_m(L_0) = 0; Obelisk 6-test OneOther feasibility is NP-complete.

    resource_model = Polynomial-time many-one universality for all NP witness-search decision problems.

    standard_definition = NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

## 14 · BPP / RP / coRP / ZPP

    lean_anchor = ObeliskStandardComplexity.ClassBPP

    obelisk_bridge_and_scope = Separates randomized 1-bit delayed-pair advantage 1/2 + 1/(2(N-1)) from deterministic 34-bit / 7-letter exact messaging.

    resource_model = Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.

    standard_definition = BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

## 15 · #P

    lean_anchor = ObeliskStandardComplexity.SharpP

    obelisk_bridge_and_scope = Realized on bounded instances by phase_fold tree-cut gluing and residual-sharing #SAT counts.

    resource_model = Exact witness cardinality over polynomial-length fibres.

    standard_definition = Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

## 16 · BQP

    lean_anchor = ObeliskV6 (Clifford / Kraus / C76 quantum channel models)

    obelisk_bridge_and_scope = Connects Gaussian-rational Clifford/Kraus word evolution, 595 vs 59,500 delayed-probability rank, and C76 coherent wiring gap 1/33,800.

    resource_model = Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).

    standard_definition = Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

## 17 · SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

    lean_anchor = ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible

    obelisk_bridge_and_scope = CRITICAL BARRIER: even SIZE(0) subseteq P/poly has 2^{aleph_0} length-only predicates x -> a(|x|) (including undecidable unary languages) and constructively FAILS countable panel exhaustion!

    resource_model = Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).

    standard_definition = Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

## 18 · MC / c_and(f) (Multiplicative Complexity)

    lean_anchor = PanelCost.andCost / PanelCost.one

    obelisk_bridge_and_scope = Exact Obelisk identity: c_and(f) = J_1(f) (PanelCost.one); 3-bit functions split 16 / 112 / 128 across 0 / 1 / 2 ANDs. Finite c_and bounds alone do not separate uniform P from NP.

    resource_model = Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.

    standard_definition = Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

## 19 · D^->(f) & J_w(f) (Communication & Panel Formation)

    lean_anchor = PanelCost.J / PanelCost.threshold

    obelisk_bridge_and_scope = Exact threshold E(s, w) = 1 <-> s < J_w(f) (PanelCost.threshold); J_1(f) = c_and(f), while J_n(f) = 0 on n raw inputs.

    resource_model = Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).

    standard_definition = One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

## 20 · Myhill-Nerode & Bennett Reversible State Complexity

    lean_anchor = ObeliskUnified.zero_record_reversible_iff / Cut.future_covers

    obelisk_bridge_and_scope = Exact Obelisk compile (Covers(W, futureView), 0 archival registers) and reversible (zero_record_reversible_iff; refutes 392/640 overwrite menus including (4,13) state-count tie).

    resource_model = Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.

    standard_definition = DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.
