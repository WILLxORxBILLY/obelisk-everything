# The executable 32

[Compiler dictionary](dict.json) · [Runs](Runs.tsv) · [Standard definitions and examples](../grounding-29199/definitions.md)

The indented lines are metadata from the hashed candidate. The prose gives usage conditions. Each link locates syntax inside a passing run. An occurrence does not certify a general rule.

## 1 model 

Declare a scope. State any map linking scopes. [Conjugate.obl · 1](Conjugate.obl#L1) 

    division = I. Sovereign Model, Port & Active 2-End State
    signature = model(name, ports, cases, laws) -> ModelScope
    deterministic_rule = Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.
    canonical_value = ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.DictWord.model

## 2 port 

Name a comparison end. A row may forget which end supplied it. [Partial.obl · 2](Partial.obl#L2) 

    division = I. Sovereign Model, Port & Active 2-End State
    signature = port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>
    deterministic_rule = Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.
    canonical_value = PortId(Nat) | Port<Rat>(u, v)
    paid_change_cost = 0
    lean_anchor = Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

## 3 line 

Check both endpoints and the conditions for an active line. [Partial.obl · 5](Partial.obl#L5) 

    division = I. Sovereign Model, Port & Active 2-End State
    signature = line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>
    deterministic_rule = State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).
    canonical_value = LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0
    paid_change_cost = 0
    lean_anchor = ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

## 4 case 

Fix worlds and their order before giving any truth column. [Conjugate.obl · 1](Conjugate.obl#L1) 

    division = I. Sovereign Model, Port & Active 2-End State
    signature = case([x_0, ..., x_{N-1}]) -> Domain<N>
    deterministic_rule = Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.
    canonical_value = Domain(Fin N)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.DictWord.case_

## 5 word 

Preserve phase and factor order when multiplying signed words. [02_three_slot_quaternion_sign.obl · 19](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L19) 

    division = I. Sovereign Model, Port & Active 2-End State
    signature = word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>
    deterministic_rule = Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).
    canonical_value = SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.SignedWord.mul

## 6 bit 

Supply a constant only where admitted. [01_otherness_and_charges.obl · 30](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30) 

    division = II. Force-Logic Formula Constructors
    signature = bit(b: Bool) -> Formula<k>
    deterministic_rule = eval(bit(b), rho) = b for every case valuation rho.
    canonical_value = BitVal(false | true)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.Formula.bit

## 7 read 

Identify a supplied column or formula input. Listing a target as input changes the problem. [Conjugate.obl · 2](Conjugate.obl#L2) 

    division = II. Force-Logic Formula Constructors
    signature = read(i: Fin k) -> Formula<k>
    deterministic_rule = eval(read(i), rho) = rho[i] at the current aligned case snapshot.
    canonical_value = Formula::Read(i)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.Formula.read

## 8 compare 

Name the pairing and both arguments. A value does not give permission to act. [Partial.obl · 3](Partial.obl#L3) 

    division = II. Force-Logic Formula Constructors
    signature = compare(u, v) -> BitVal
    deterministic_rule = Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.
    canonical_value = BitVal (0 = silence, 1 = positive otherness)
    paid_change_cost = 0
    lean_anchor = ObeliskFundamental.B

## 9 other 

On bits take XOR. On profiles add rows. Repeating an operand yields zero. [Conjugate.obl · 11](Conjugate.obl#L11) 

    division = II. Force-Logic Formula Constructors
    signature = other(a: Formula<k>, b: Formula<k>) -> Formula<k>
    deterministic_rule = eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).
    canonical_value = Formula::Other(a, b) / BitVal(a ^ b)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.Formula.other / Cut.Query.other

## 10 change 

On bits multiply. Count a shared result once in one ordered bank. [Conjugate.obl · 9](Conjugate.obl#L9) 

    division = II. Force-Logic Formula Constructors
    signature = change(a: Formula<k>, b: Formula<k>) -> Formula<k>
    deterministic_rule = eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.
    canonical_value = Formula::Change(a, b) / BitVal(a & b)
    paid_change_cost = 1
    lean_anchor = ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

## 11 branch 

Check the selector order. Boolean selection with yes y and no n is n XOR selector·(y XOR n). [04_operational_memory_and_permissions.obl · 48](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48) 

    division = II. Force-Logic Formula Constructors
    signature = branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>
    deterministic_rule = Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.
    canonical_value = Formula<k> evaluating to if rho[r] then yes else no
    paid_change_cost = 1
    lean_anchor = ObeliskDictionary.Formula.normBranch

## 12 turn 

Act by the declared transvection. An actor must be supplied or generated. [Policy.obl · 38](Policy.obl#L38) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = turn(a: Profile, x: Profile) -> Profile
    deterministic_rule = T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).
    canonical_value = Profile(Bits)
    paid_change_cost = 0
    lean_anchor = ObeliskFundamental.turn

## 13 braid 

Update the ordered pair and transport its actor. [02_three_slot_quaternion_sign.obl · 12](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L12) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = braid(a: Profile, x: Profile) -> (Profile, Profile)
    deterministic_rule = R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).
    canonical_value = (Profile, Profile)
    paid_change_cost = 0
    lean_anchor = ObeliskFundamental.crossing_preserves

## 14 produce 

Keep this transition distinct from the invertible turn. Test for backward collisions. [Joint.obl · 19](../compose-audit-3e80/Joint.obl#L19) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = produce(x: Profile, y: Profile) -> Profile
    deterministic_rule = F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.
    canonical_value = Profile(Bits)
    paid_change_cost = 0
    lean_anchor = Gate.produce

## 15 witness 

Retain the ordered triple and the declared common-port test. [03_participation_and_wiring.obl · 20](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L20) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>
    deterministic_rule = Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).
    canonical_value = WitnessVal { omega: R, sq: R, on_shared_port: Bool }
    paid_change_cost = 0
    lean_anchor = ObeliskUnified.commring_witness_shared_port_discriminant

## 16 compose 

Check direction, endpoint agreement and refusal of collapse. [Partial.obl · 13](Partial.obl#L13) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>
    deterministic_rule = Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.
    canonical_value = LineVal { p, r } (p != r)
    paid_change_cost = 1
    lean_anchor = ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

## 17 compile 

Take the future quotient for total admitted transformations and a specified view. [Policy.obl · 40](Policy.obl#L40) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine
    deterministic_rule = Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.
    canonical_value = QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }
    paid_change_cost = 0
    lean_anchor = Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

## 18 enact 

Retain action and signed target. Phase may be observable after combination. [02_three_slot_quaternion_sign.obl · 21](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21) 

    division = III. Endogenous Sovereign Multi-End Operators
    signature = enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>
    deterministic_rule = Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.
    canonical_value = SignedWord<n>
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.SignedWord.dual

## 19 covers 

Test constancy on each fibre. This permits recoding. [History.obl · 15](History.obl#L15) 

    division = IV. Force-Logic Judgments
    signature = covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>
    deterministic_rule = Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).
    canonical_value = Determined(Table) | Collision(i, j, r, y_i, y_j)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.evalCovers_sound_complete

## 20 force 

Collect possible Boolean answers with no probability attached. [Conjugate.obl · 45](Conjugate.obl#L45) 

    division = IV. Force-Logic Judgments
    signature = force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal
    deterministic_rule = Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).
    canonical_value = ForceVal (4-valued forcing lattice with least witnesses)
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.evalForce_infeasible_iff

## 21 switch 

Expose satisfiability as freedom of a switch under the supplied constraints. [Switch.obl · 10](Switch.obl#L10) 

    division = IV. Force-Logic Judgments
    signature = switch(n_vars: Nat, clauses_3cnf) -> ForceVal
    deterministic_rule = Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).
    canonical_value = ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]
    paid_change_cost = 0
    lean_anchor = Inevitable.inevitable / ObeliskDictionary.evalSwitch

## 22 perp 

Check whether any distinct cases agree on all given readings. [Orientation.obl · 25](Orientation.obl#L25) 

    division = IV. Force-Logic Judgments
    signature = perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>
    deterministic_rule = Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.
    canonical_value = Sorted Vec<(usize, usize)>
    paid_change_cost = 0
    lean_anchor = Perp.hidden / Perp.double_perp

## 23 cancel 

Check the supplied parity witness on all named columns. [Orientation.obl · 26](Orientation.obl#L26) 

    division = IV. Force-Logic Judgments
    signature = cancel(W: [Fin N -> Bool]) -> Vec<u64>
    deterministic_rule = Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.
    canonical_value = Sorted nonempty subset bitmasks in D(W)
    paid_change_cost = 0
    lean_anchor = Foundations.D / ObeliskFundamental.four_case_charge_bridge

## 24 derive 

Ask for a finite formula with the specified inputs and constants. [Orientation.obl · 28](Orientation.obl#L28) 

    division = IV. Force-Logic Judgments
    signature = derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>
    deterministic_rule = Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.
    canonical_value = Ok(Formula<k>) | Err((i, j))
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.deriveFormula_sound_complete

## 25 reuse 

Require the same enabledness and, when enabled, the same next record. [Partial.obl · 17](Partial.obl#L17) 

    division = IV. Force-Logic Judgments
    signature = reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal
    deterministic_rule = Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.
    canonical_value = Determined(TransitionTable) | Collision
    paid_change_cost = 0
    lean_anchor = Cut.reuse_iff

## 26 reversible 

Require view sufficiency and the stated invertibility conditions on the induced dynamics. [Policy.obl · 42](Policy.obl#L42) 

    division = IV. Force-Logic Judgments
    signature = reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal
    deterministic_rule = Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).
    canonical_value = BijectiveQuotient | BackwardCollision { act, i, j }
    paid_change_cost = 0
    lean_anchor = ObeliskUnified.zero_record_reversible_iff

## 27 build 

Ask for one ordered bank serving all targets within a shared budget. [Orientation.obl · 29](Orientation.obl#L29) 

    division = V. Shared Formation Cost & Standard Complexity
    signature = build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal
    deterministic_rule = Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.
    canonical_value = Synthesized(GateDAG) | DualRefuted { min_cost }
    paid_change_cost = 0
    lean_anchor = Recursive.Build / PanelCost.cost

## 28 encode 

Bound the transmitted width and formation budget together. Check which decoder is charged. [Orientation.obl · 31](Orientation.obl#L31) 

    division = V. Shared Formation Cost & Standard Complexity
    signature = encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal
    deterministic_rule = Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).
    canonical_value = Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }
    paid_change_cost = 0
    lean_anchor = PanelCost.threshold / PanelCost.one

## 29 decide 

Inspect the machine, clock and tested examples. The uniform theorem quantifies over every string. [05_shared_cost_and_cancellation.obl · 48](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L48) 

    division = V. Shared Formation Cost & Standard Complexity
    signature = decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec
    deterministic_rule = Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).
    canonical_value = UniformSpec { class: P | NP | coNP, clock_poly }
    paid_change_cost = 0
    lean_anchor = Asymptotic.Exhausts

## 30 perp_inf 

Require eventual agreement per question. A finite list of pairs only tests that list. [05_shared_cost_and_cancellation.obl · 49](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49) 

    division = V. Shared Formation Cost & Standard Complexity
    signature = perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness
    deterministic_rule = q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.
    canonical_value = EventualThreshold(N_q) | SeparatingSubsequence
    paid_change_cost = 0
    lean_anchor = Asymptotic.closure / PanelEntropy

## 31 prove 

Request the positive verdict. Inspect its exact proposition and proof path. [Conjugate.obl · 45](Conjugate.obl#L45) 

    division = VI. Kernel Verification & Certificate Directives
    signature = prove(goal, cert) -> Verdict
    deterministic_rule = Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.
    canonical_value = Verdict::Proved { cert_sha256 }
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.DictWord.prove

## 32 refute 

Request the negative verdict. Check the same parameters survived export. [History.obl · 19](History.obl#L19) 

    division = VI. Kernel Verification & Certificate Directives
    signature = refute(goal, cert) -> Verdict
    deterministic_rule = Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.
    canonical_value = Verdict::Refuted | Verdict::Infeasible
    paid_change_cost = 0
    lean_anchor = ObeliskDictionary.DictWord.refute

