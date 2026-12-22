# The 32 words, in executable order

[Evaluator dictionary](dictionary.json) · [All 32 in a single program](Core.obl) · [Execution](Core.json) · [Typed kernel](../fundamental-9d56c052/lean/ForceDictionary.lean) · [Interpreter](../fundamental-9d56c052/rust/src/engine.rs)

The explanations below distinguish the running syntax from claims made in the dictionary. Select a word for its actual use. A dictionary price is local to the indicated operation. Its inputs, enabling conditions, search, observation and physical enactment may have other costs.

| # | Word | Definition | Dictionary change cost |
|---:|---|---|---:|
| 1 | [`model`](Core.obl#L2) | Declare the scope in which cases, ports and laws can be interpreted. | 0 |
| 2 | [`port`](Core.obl#L3) | Identify a boundary end. At tier zero only equality is supplied. An algebraic representation requires a nonzero direction. | 0 |
| 3 | [`line`](Core.obl#L37) | Form a two-ended active line. Coincident ends are refused. | 0 |
| 4 | [`case`](Core.obl#L8) | Fix an ordered finite domain of possible arguments. Its order fixes witness tie breaks. | 0 |
| 5 | [`word`](Core.obl#L49) | Multiply signed operators with normal form i^p X^x Z^z. Moving Z past X contributes twice the overlap to phase modulo four. | 0 |
| 6 | [`bit`](Core.obl#L12) | Supply a Boolean constant. | 0 |
| 7 | [`read`](Core.obl#L9) | Read an allowed argument of a formula or name an aligned column in the executable syntax. | 0 |
| 8 | [`compare`](Core.obl#L4) | Evaluate the typed comparison. For generated profiles use the bilinear extension of the symmetric self-silent table. | 0 |
| 9 | [`other`](Core.obl#L6) | Compute disagreement, XOR. On profiles this is F7 fusion. | 0 |
| 10 | [`change`](Core.obl#L11) | Compute AND, with one paid nonlinear node. | 1 |
| 11 | [`branch`](Core.obl#L12) | Select yes or no by no XOR (control AND (yes XOR no)). Equal branches can fold away. | 1 |
| 12 | [`turn`](Core.obl#L29) | Turn a target x by a. Return x XOR B(a,x)a. The actor is a fixed argument to the operation. | 0 |
| 13 | [`braid`](Core.obl#L48) | Cross (a,x) to (Tₐx,a). The executable applies successive adjacent crossings to a tuple in listed order. | 0 |
| 14 | [`produce`](Core.obl#L30) | Return a XOR x on positive comparison, zero otherwise. This can erase information. | 0 |
| 15 | [`witness`](Core.obl#L42) | Test a junction using a third line. On the nondegenerate shared configuration the iterated bracket detects attachment to the shared end. | 0 |
| 16 | [`compose`](Core.obl#L44) | Eliminate a compatible middle endpoint. Require the ordered attachment and distinct outside endpoints. | 1 |
| 17 | [`compile`](Core.obl#L29) | Refine a supplied view under the specified total transformations to its smallest stable refinement on the declared cases. | 0 |
| 18 | [`enact`](Core.obl#L50) | Act on a signed word. The executable supports multiplication, inverse, dual and extraction of sign. | 0 |
| 19 | [`covers`](Core.obl#L15) | Test W(x)=W(y) implies q(x)=q(y) on all cases. Return an attained-code decoder or a collision. | 0 |
| 20 | [`force`](Core.obl#L17) | Classify one fibre by which of false and true occur. Neither means infeasible, one means forced and both mean free. | 0 |
| 21 | [`switch`](Core.obl#L62) | Allow the false branch always and the true branch exactly when a satisfying assignment exists. | 0 |
| 22 | [`perp`](Core.obl#L13) | Form the pairs unseen by a family of reads. The positive test in Core requires no unseen distinct pair. | 0 |
| 23 | [`cancel`](Core.obl#L23) | Test an even nonempty subset for zero XOR of every supplied reading. A four-case witness tests an affine obstruction. | 0 |
| 24 | [`derive`](Core.obl#L21) | Construct a formula on the given reads or exhibit two cases on which that is impossible. | 0 |
| 25 | [`reuse`](Core.obl#L32) | Check that equal current readings give matching refusal or equal successor readings for every permitted action. | 0 |
| 26 | [`reversible`](Core.obl#L34) | Require recovery of the view and preservation of the chosen equivalence both forwards and backwards through the tested maps. | 0 |
| 27 | [`build`](Core.obl#L25) | Test production of all targets using one shared budget of AND gates, with affine combinations free. | 0 |
| 28 | [`encode`](Core.obl#L27) | Find a panel of bounded width and formation cost from which the target can be decoded. Decoding is free in this problem. | 0 |
| 29 | [`decide`](Core.obl#L66) | Run the displayed machine and bound on the supplied examples. The general all-input proof is a separate obligation. | 0 |
| 30 | [`perp_inf`](Core.obl#L67) | For an infinite pair sequence ask whether the question eventually agrees. Inspect the actual tail argument before extending a finite test. | 0 |
| 31 | [`prove`](Core.obl#L13) | Request the positive verdict on a judgment. A separate certify command emits and checks a Lean statement. | 0 |
| 32 | [`refute`](Core.obl#L14) | Request a negative verdict on the stated obligation. Match the precise negated statement, including its budget. | 0 |

## Signatures and supplied rule descriptions

These are local evaluator metadata. General claims inside a description require their own hypotheses. In particular a nonzero positive square over an ordered field is different from a polynomial identity in an arbitrary ring. The program below uses explicit integer representatives. A verdict and a theorem about the emitter are different targets.

### 1. model

    model(name, ports, cases, laws) -> ModelScope
    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }
    ObeliskDictionary.DictWord.model

    Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

[Core.obl line 2](Core.obl#L2)

    model Concord {

### 2. port

    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>
    PortId(Nat) | Port<Rat>(u, v)
    Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

    Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

[Core.obl line 3](Core.obl#L3)

     port [A = [1,0], B = [0,1], C = [1,1], S = [1,-1]]

### 3. line

    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>
    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0
    ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

    State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

[Core.obl line 37](Core.obl#L37)

    line ac = line(A,C)

### 4. case

    case([x_0, ..., x_{N-1}]) -> Domain<N>
    Domain(Fin N)
    ObeliskDictionary.DictWord.case_

    Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

[Core.obl line 8](Core.obl#L8)

    case profiles = [neutral,A,B,bothAB]

### 5. word

    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>
    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }
    ObeliskDictionary.SignedWord.mul

    Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

[Core.obl line 49](Core.obl#L49)

    word j = word("X","Z")

### 6. bit

    bit(b: Bool) -> Formula<k>
    BitVal(false | true)
    ObeliskDictionary.Formula.bit

    eval(bit(b), rho) = b for every case valuation rho.

[Core.obl line 12](Core.obl#L12)

    choice = branch(0,read(1),bit(0))

### 7. read

    read(i: Fin k) -> Formula<k>
    Formula::Read(i)
    ObeliskDictionary.Formula.read

    eval(read(i), rho) = rho[i] at the current aligned case snapshot.

[Core.obl line 9](Core.obl#L9)

    read x = compare(A,profiles)

### 8. compare

    compare(u, v) -> BitVal
    BitVal (0 = silence, 1 = positive otherness)
    ObeliskFundamental.B

    Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

[Core.obl line 4](Core.obl#L4)

     compare([[A,B]])

### 9. other

    other(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Other(a, b) / BitVal(a ^ b)
    ObeliskDictionary.Formula.other / Cut.Query.other

    eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

[Core.obl line 6](Core.obl#L6)

    neutral = other(A,A)

### 10. change

    change(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Change(a, b) / BitVal(a & b)
    ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

    eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

[Core.obl line 11](Core.obl#L11)

    read hit = change(x,y)

### 11. branch

    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>
    Formula<k> evaluating to if rho[r] then yes else no
    ObeliskDictionary.Formula.normBranch

    Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

[Core.obl line 12](Core.obl#L12)

    choice = branch(0,read(1),bit(0))

### 12. turn

    turn(a: Profile, x: Profile) -> Profile
    Profile(Bits)
    ObeliskFundamental.turn

    T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

[Core.obl line 29](Core.obl#L29)

    fwd = compile(profiles,hit,[turn(A)])

### 13. braid

    braid(a: Profile, x: Profile) -> (Profile, Profile)
    (Profile, Profile)
    ObeliskFundamental.crossing_preserves

    R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

[Core.obl line 48](Core.obl#L48)

    after = braid(before,[0,1,1,0,1,1])

### 14. produce

    produce(x: Profile, y: Profile) -> Profile
    Profile(Bits)
    Gate.produce

    F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

[Core.obl line 30](Core.obl#L30)

    backtest = compile(profiles,y,[produce(A)])

### 15. witness

    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>
    WitnessVal { omega: R, sq: R, on_shared_port: Bool }
    ObeliskUnified.commring_witness_shared_port_discriminant

    Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

[Core.obl line 42](Core.obl#L42)

    prove witness(cs,ac,cb)

### 16. compose

    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>
    LineVal { p, r } (p != r)
    ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

    Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

[Core.obl line 44](Core.obl#L44)

    prove compose(ac,cb)

### 17. compile

    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine
    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }
    Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

    Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

[Core.obl line 29](Core.obl#L29)

    fwd = compile(profiles,hit,[turn(A)])

### 18. enact

    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>
    SignedWord<n>
    ObeliskDictionary.SignedWord.dual

    Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

[Core.obl line 50](Core.obl#L50)

    word twice = enact(j,j)

### 19. covers

    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>
    Determined(Table) | Collision(i, j, r, y_i, y_j)
    ObeliskDictionary.evalCovers_sound_complete

    Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

[Core.obl line 15](Core.obl#L15)

    refute covers(x,hit)

### 20. force

    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal
    ForceVal (4-valued forcing lattice with least witnesses)
    ObeliskDictionary.evalForce_infeasible_iff

    Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

[Core.obl line 17](Core.obl#L17)

    prove force(x,0,hit,0)

### 21. switch

    switch(n_vars: Nat, clauses_3cnf) -> ForceVal
    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]
    Inevitable.inevitable / ObeliskDictionary.evalSwitch

    Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

[Core.obl line 62](Core.obl#L62)

    prove switch(1,[[1,1,1],[-1,-1,-1]])

### 22. perp

    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>
    Sorted Vec<(usize, usize)>
    Perp.hidden / Perp.double_perp

    Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

[Core.obl line 13](Core.obl#L13)

    prove perp([x,y])

### 23. cancel

    cancel(W: [Fin N -> Bool]) -> Vec<u64>
    Sorted nonempty subset bitmasks in D(W)
    Foundations.D / ObeliskFundamental.four_case_charge_bridge

    Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

[Core.obl line 23](Core.obl#L23)

    prove cancel([x,y],[0,1,2,3])

### 24. derive

    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>
    Ok(Formula<k>) | Err((i, j))
    ObeliskDictionary.deriveFormula_sound_complete

    Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

[Core.obl line 21](Core.obl#L21)

    refute derive([x],hit)

### 25. reuse

    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal
    Determined(TransitionTable) | Collision
    Cut.reuse_iff

    Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

[Core.obl line 32](Core.obl#L32)

    refute reuse(profiles,hit,[turn(A)])

### 26. reversible

    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal
    BijectiveQuotient | BackwardCollision { act, i, j }
    ObeliskUnified.zero_record_reversible_iff

    Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

[Core.obl line 34](Core.obl#L34)

    prove reversible(profiles,fwd,hit,[turn(A)])

### 27. build

    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal
    Synthesized(GateDAG) | DualRefuted { min_cost }
    Recursive.Build / PanelCost.cost

    Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

[Core.obl line 25](Core.obl#L25)

    refute build([x,y],[hit],0)

### 28. encode

    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal
    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }
    PanelCost.threshold / PanelCost.one

    Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

[Core.obl line 27](Core.obl#L27)

    prove encode([x,y],hit,1,1)

### 29. decide

    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec
    UniformSpec { class: P | NP | coNP, clock_poly }
    Asymptotic.Exhausts

    Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

[Core.obl line 66](Core.obl#L66)

    prove decide(4,[0,1,1,0],rules,[2,1],[["01",1],["10",0]])

### 30. perp_inf

    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness
    EventualThreshold(N_q) | SeparatingSubsequence
    Asymptotic.closure / PanelEntropy

    q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

[Core.obl line 67](Core.obl#L67)

    refute perp_inf(4,[0,1,1,0],rules,[2,1],[["01","10"],["001","010"]],1)

### 31. prove

    prove(goal, cert) -> Verdict
    Verdict::Proved { cert_sha256 }
    ObeliskDictionary.DictWord.prove

    Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

[Core.obl line 13](Core.obl#L13)

    prove perp([x,y])

### 32. refute

    refute(goal, cert) -> Verdict
    Verdict::Refuted | Verdict::Infeasible
    ObeliskDictionary.DictWord.refute

    Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

[Core.obl line 14](Core.obl#L14)

    refute perp([x])
