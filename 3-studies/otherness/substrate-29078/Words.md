# The 32 dictionary entries

Exact metadata from [dict.json](dict.json). The rule and anchor fields reproduce implementation claims, including their qualifications or omissions. The example line shows actual surface syntax. A passing evaluator example is not a proof of a general identity. See [interpretation and discrepancies](Read.md).

## 1 model 

    model(name, ports, cases, laws) -> ModelScope
    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }

Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

Intrinsic change cost 0 · [dictionary.rs L23](../fundamental-9d56c052/rust/src/dictionary.rs#L23) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L2)

    model TwoItems {

## 2 port 

    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>
    PortId(Nat) | Port<Rat>(u, v)

Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

Intrinsic change cost 0 · [dictionary.rs L33](../fundamental-9d56c052/rust/src/dictionary.rs#L33) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L3)

    port [a, b]

## 3 line 

    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>
    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0

State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

Intrinsic change cost 0 · [dictionary.rs L43](../fundamental-9d56c052/rust/src/dictionary.rs#L43) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L8)

    line span_ab = line(a, b)

## 4 case 

    case([x_0, ..., x_{N-1}]) -> Domain<N>
    Domain(Fin N)

Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

Intrinsic change cost 0 · [dictionary.rs L53](../fundamental-9d56c052/rust/src/dictionary.rs#L53) · [Executed syntax](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L4)

    case [id_run, p2_run]

## 5 word 

    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>
    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }

Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

Intrinsic change cost 0 · [dictionary.rs L63](../fundamental-9d56c052/rust/src/dictionary.rs#L63) · [Executed syntax](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L19)

    word w_j       = word("X", "Z")

## 6 bit 

    bit(b: Bool) -> Formula<k>
    BitVal(false | true)

eval(bit(b), rho) = b for every case valuation rho.

Intrinsic change cost 0 · [dictionary.rs L74](../fundamental-9d56c052/rust/src/dictionary.rs#L74) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30)

    read which_item  = [bit(0), bit(1)]

## 7 read 

    read(i: Fin k) -> Formula<k>
    Formula::Read(i)

eval(read(i), rho) = rho[i] at the current aligned case snapshot.

Intrinsic change cost 0 · [dictionary.rs L84](../fundamental-9d56c052/rust/src/dictionary.rs#L84) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L28)

    read read_a      = a

## 8 compare 

    compare(u, v) -> BitVal
    BitVal (0 = silence, 1 = positive otherness)

Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

Intrinsic change cost 0 · [dictionary.rs L94](../fundamental-9d56c052/rust/src/dictionary.rs#L94) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L4)

    compare = [[0, 1], [1, 0]]

## 9 other 

    other(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Other(a, b) / BitVal(a ^ b)

eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

Intrinsic change cost 0 · [dictionary.rs L104](../fundamental-9d56c052/rust/src/dictionary.rs#L104) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L11)

    q_neutral   = other(a, a)

## 10 change 

    change(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Change(a, b) / BitVal(a & b)

eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

Intrinsic change cost 1 · [dictionary.rs L114](../fundamental-9d56c052/rust/src/dictionary.rs#L114) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L15)

    read v_both = change(r_a, r_b)

## 11 branch 

    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>
    Formula<k> evaluating to if rho[r] then yes else no

Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

Intrinsic change cost 1 · [dictionary.rs L124](../fundamental-9d56c052/rust/src/dictionary.rs#L124) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48)

    f_folded = branch(0, read(1), bit(0))

## 12 turn 

    turn(a: Profile, x: Profile) -> Profile
    Profile(Bits)

T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

Intrinsic change cost 0 · [dictionary.rs L135](../fundamental-9d56c052/rust/src/dictionary.rs#L135) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L25)

    order_ab = turn(b, turn(a, a))

## 13 braid 

    braid(a: Profile, x: Profile) -> (Profile, Profile)
    (Profile, Profile)

R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

Intrinsic change cost 0 · [dictionary.rs L145](../fundamental-9d56c052/rust/src/dictionary.rs#L145) · [Executed syntax](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L12)

    reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])

## 14 produce 

    produce(x: Profile, y: Profile) -> Profile
    Profile(Bits)

F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

Intrinsic change cost 0 · [dictionary.rs L155](../fundamental-9d56c052/rust/src/dictionary.rs#L155) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L16)

    q_prod      = produce(a, b)

## 15 witness 

    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>
    WitnessVal { omega: R, sq: R, on_shared_port: Bool }

Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

Intrinsic change cost 0 · [dictionary.rs L165](../fundamental-9d56c052/rust/src/dictionary.rs#L165) · [Executed syntax](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L20)

    w_star = witness(e_cs, e_ac, e_cb)

## 16 compose 

    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>
    LineVal { p, r } (p != r)

Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

Intrinsic change cost 1 · [dictionary.rs L175](../fundamental-9d56c052/rust/src/dictionary.rs#L175) · [Executed syntax](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L24)

    line e_ab = compose(e_ac, e_cb)

## 17 compile 

    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine
    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }

Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

Intrinsic change cost 0 · [dictionary.rs L185](../fundamental-9d56c052/rust/src/dictionary.rs#L185) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L18)

    q_turn_a = compile(profiles, v_both, [turn(A)])

## 18 enact 

    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>
    SignedWord<n>

Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

Intrinsic change cost 0 · [dictionary.rs L195](../fundamental-9d56c052/rust/src/dictionary.rs#L195) · [Executed syntax](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21)

    word w_j2      = enact(w_j, w_j)

## 19 covers 

    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>
    Determined(Table) | Collision(i, j, r, y_i, y_j)

Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

Intrinsic change cost 0 · [dictionary.rs L206](../fundamental-9d56c052/rust/src/dictionary.rs#L206) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32)

    prove covers(read_a, which_item)

## 20 force 

    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal
    ForceVal (4-valued forcing lattice with least witnesses)

Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

Intrinsic change cost 0 · [dictionary.rs L216](../fundamental-9d56c052/rust/src/dictionary.rs#L216) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L34)

    prove force(read_a, 1, which_item, 1)

## 21 switch 

    switch(n_vars: Nat, clauses_3cnf) -> ForceVal
    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]

Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

Intrinsic change cost 0 · [dictionary.rs L226](../fundamental-9d56c052/rust/src/dictionary.rs#L226) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L35)

    prove switch(1, [[1, 1, 1], [-1, -1, -1]])

## 22 perp 

    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>
    Sorted Vec<(usize, usize)>

Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

Intrinsic change cost 0 · [dictionary.rs L236](../fundamental-9d56c052/rust/src/dictionary.rs#L236) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L50)

    prove perp([r_a, r_b])

## 23 cancel 

    cancel(W: [Fin N -> Bool]) -> Vec<u64>
    Sorted nonempty subset bitmasks in D(W)

Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

Intrinsic change cost 0 · [dictionary.rs L246](../fundamental-9d56c052/rust/src/dictionary.rs#L246) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L11)

    prove cancel([x2, y2], [0, 1, 2, 3])

## 24 derive 

    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>
    Ok(Formula<k>) | Err((i, j))

Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

Intrinsic change cost 0 · [dictionary.rs L256](../fundamental-9d56c052/rust/src/dictionary.rs#L256) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L52)

    prove derive([r_a, r_b], v_both)

## 25 reuse 

    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal
    Determined(TransitionTable) | Collision

Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

Intrinsic change cost 0 · [dictionary.rs L266](../fundamental-9d56c052/rust/src/dictionary.rs#L266) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L23)

    refute reuse(profiles, v_both, [turn(A)])

## 26 reversible 

    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal
    BijectiveQuotient | BackwardCollision { act, i, j }

Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

Intrinsic change cost 0 · [dictionary.rs L276](../fundamental-9d56c052/rust/src/dictionary.rs#L276) · [Executed syntax](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L27)

    refute reversible(profiles, q_prod_a, r_b, [produce(A)])

## 27 build 

    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal
    Synthesized(GateDAG) | DualRefuted { min_cost }

Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

Intrinsic change cost 0 · [dictionary.rs L287](../fundamental-9d56c052/rust/src/dictionary.rs#L287) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L13)

    refute build([x2, y2], [xy2], 0)

## 28 encode 

    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal
    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }

Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

Intrinsic change cost 0 · [dictionary.rs L297](../fundamental-9d56c052/rust/src/dictionary.rs#L297) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L30)

    prove encode([bx, by_w, bz], xyz, 3, 0)

## 29 decide 

    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec
    UniformSpec { class: P | NP | coNP, clock_poly }

Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

Intrinsic change cost 0 · [dictionary.rs L307](../fundamental-9d56c052/rust/src/dictionary.rs#L307) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L48)

    prove decide(3, [0, 1, 0], parity_rules, [2, 1], [["", 1], ["1", 0], ["11", 1], ["101", 1], ["111", 0]])

## 30 perp_inf 

    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness
    EventualThreshold(N_q) | SeparatingSubsequence

q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

Intrinsic change cost 0 · [dictionary.rs L317](../fundamental-9d56c052/rust/src/dictionary.rs#L317) · [Executed syntax](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49)

    prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)

## 31 prove 

    prove(goal, cert) -> Verdict
    Verdict::Proved { cert_sha256 }

Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

Intrinsic change cost 0 · [dictionary.rs L328](../fundamental-9d56c052/rust/src/dictionary.rs#L328) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32)

    prove covers(read_a, which_item)

## 32 refute 

    refute(goal, cert) -> Verdict
    Verdict::Refuted | Verdict::Infeasible

Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

Intrinsic change cost 0 · [dictionary.rs L338](../fundamental-9d56c052/rust/src/dictionary.rs#L338) · [Executed syntax](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L33)

    refute covers(silent_read, which_item)

