# Source order and executable vocabulary

The first layer follows the author’s ordered statements. Each link points to the full source including its qualification. Runtime dictionary entries below are transcribed from this study’s pinned binary.

- [D1. One kind of expression: the query](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md)
- [D2. One recursive constructor: otherness](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md)
- [D3. The complete grammar](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md)
- [D4. One preservation rule (author's item 3)](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md)
- [D5. One additional operation for nonlinear computation (author's item 4)](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md)
- [D6. What gets removed (author's item 5)](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md)
- [D7. The resulting language (author's item 6)](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md)
- [F1. Existence](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F1/text.md)
- [F2. Otherness](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md)
- [F3. The query](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F3/text.md)
- [F4. Recursion](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md)
- [F5. The four distinctions](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F5/text.md)
- [F6. Neutrality](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F6/text.md)
- [F7. Fusion](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md)
- [F8. Comparison between generated queries](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md)
- [F9. The nonlinear operation: change](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md)
- [F10. Ordinary logic emerges](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F10/text.md)
- [F11. A program](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md)
- [F12. Formulation](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md)
- [F13. Derivation](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F13/text.md)
- [F14. Equivalence](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md)
- [F15. The preservation principle](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md)
- [F16. Force](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md)
- [F17. Derivability](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F17/text.md)
- [F18. The turn](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md)
- [F19. The crossing](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md)
- [F20. Trace](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md)
- [F21. Trace becomes a query](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md)
- [F22. State emerges](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md)

## Operational dictionary

### 1 · model

Isolate the Q₈ experiment, the six diagnostic cases and the comparison plane. Reusing an integer across them gives no identification.

**canonical value**  
    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }

**deterministic rule**  
    Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.

**lean anchor**  
    ObeliskDictionary.DictWord.model

**paid change cost**  
    0

**signature**  
    model(name, ports, cases, laws) -> ModelScope

### 2 · port

A and B are formal comparison anchors in Profile. A label on a sampled wire does not become an accessible port by naming it.

**canonical value**  
    PortId(Nat) | Port<Rat>(u, v)

**deterministic rule**  
    Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.

**lean anchor**  
    Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

**paid change cost**  
    0

**signature**  
    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>

### 3 · line

Two-end incidence is subject to the no-idle check. See the refusal test in the shipped fourth example. No claim identifies this line with an electric simple object.

**canonical value**  
    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0

**deterministic rule**  
    State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).

**lean anchor**  
    ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

**paid change cost**  
    0

**signature**  
    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>

### 4 · case

Preserve the order of histories and the case maps. Case 137 denotes (j,i,i) only in the 512-row indexing.

**canonical value**  
    Domain(Fin N)

**deterministic rule**  
    Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.

**lean anchor**  
    ObeliskDictionary.DictWord.case_

**paid change cost**  
    0

**signature**  
    case([x_0, ..., x_{N-1}]) -> Domain<N>

### 5 · word

Signed words retain a central phase. The quaternion tag law and the signs of the path sums are separately supplied. Never erase signs before summing paths.

**canonical value**  
    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }

**deterministic rule**  
    Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).

**lean anchor**  
    ObeliskDictionary.SignedWord.mul

**paid change cost**  
    0

**signature**  
    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>

### 6 · bit

The supplied unit allows complements. A fixed zero can be constructed as other(x,x).

**canonical value**  
    BitVal(false | true)

**deterministic rule**  
    eval(bit(b), rho) = b for every case valuation rho.

**lean anchor**  
    ObeliskDictionary.Formula.bit

**paid change cost**  
    0

**signature**  
    bit(b: Bool) -> Formula<k>

### 7 · read

Inputs of Shared and Selected are diagnostic. Only the instrument outcome is admitted in Events.

**canonical value**  
    Formula::Read(i)

**deterministic rule**  
    eval(read(i), rho) = rho[i] at the current aligned case snapshot.

**lean anchor**  
    ObeliskDictionary.Formula.read

**paid change cost**  
    0

**signature**  
    read(i: Fin k) -> Formula<k>

### 8 · compare

Profile supplies an alternating comparison on two anchors. This is an explicit model assumption absent from the numerical C76 table.

**canonical value**  
    BitVal (0 = silence, 1 = positive otherness)

**deterministic rule**  
    Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.

**lean anchor**  
    ObeliskFundamental.B

**paid change cost**  
    0

**signature**  
    compare(u, v) -> BitVal

### 9 · other

XOR combines affine flags. In Route the residual is the disagreement of the two possible successes.

**canonical value**  
    Formula::Other(a, b) / BitVal(a ^ b)

**deterministic rule**  
    eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).

**lean anchor**  
    ObeliskDictionary.Formula.other / Cut.Query.other

**paid change cost**  
    0

**signature**  
    other(a: Formula<k>, b: Formula<k>) -> Formula<k>

### 10 · change

AND prices a nonlinear intersection. Two cancelling amplitudes require arithmetic before this Boolean projection.

**canonical value**  
    Formula::Change(a, b) / BitVal(a & b)

**deterministic rule**  
    eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.

**lean anchor**  
    ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

**paid change cost**  
    1

**signature**  
    change(a: Formula<k>, b: Formula<k>) -> Formula<k>

### 11 · branch

A selector with alternatives u,v computes u XOR s·(u XOR v). The selector s is an input.

**canonical value**  
    Formula<k> evaluating to if rho[r] then yes else no

**deterministic rule**  
    Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.

**lean anchor**  
    ObeliskDictionary.Formula.normBranch

**paid change cost**  
    1

**signature**  
    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>

### 12 · turn

Profile permits specific transvections. A geometric cut that moves two wires has its own signed transition law.

**canonical value**  
    Profile(Bits)

**deterministic rule**  
    T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).

**lean anchor**  
    ObeliskFundamental.turn

**paid change cost**  
    0

**signature**  
    turn(a: Profile, x: Profile) -> Profile

### 13 · braid

F19 is ordered. A geometric strand exchange needs a separate representation preserving the required observations.

**canonical value**  
    (Profile, Profile)

**deterministic rule**  
    R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).

**lean anchor**  
    ObeliskFundamental.crossing_preserves

**paid change cost**  
    0

**signature**  
    braid(a: Profile, x: Profile) -> (Profile, Profile)

### 14 · produce

Profile tests a dissipative map. The reversible law for a turn cannot be inherited by this operation.

**canonical value**  
    Profile(Bits)

**deterministic rule**  
    F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.

**lean anchor**  
    Gate.produce

**paid change cost**  
    0

**signature**  
    produce(x: Profile, y: Profile) -> Profile

### 15 · witness

The bracket test concerns a shared port in the implementation. It supplies no common history in the two-strip enumeration.

**canonical value**  
    WitnessVal { omega: R, sq: R, on_shared_port: Bool }

**deterministic rule**  
    Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).

**lean anchor**  
    ObeliskUnified.commring_witness_shared_port_discriminant

**paid change cost**  
    0

**signature**  
    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>

### 16 · compose

Composition checks matching endpoints and refusal. Multiplication of amplitude matrices remains an external operation here.

**canonical value**  
    LineVal { p, r } (p != r)

**deterministic rule**  
    Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.

**lean anchor**  
    ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

**paid change cost**  
    1

**signature**  
    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>

### 17 · compile

Profile runs actual partition refinement. Residual uses direct covers checks plus Lean on a different action alphabet.

**canonical value**  
    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }

**deterministic rule**  
    Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.

**lean anchor**  
    Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

**paid change cost**  
    0

**signature**  
    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine

### 18 · enact

A built program still needs an admitted action. The hardware examples simulate a supplied Boolean layout.

**canonical value**  
    SignedWord<n>

**deterministic rule**  
    Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.

**lean anchor**  
    ObeliskDictionary.SignedWord.dual

**paid change cost**  
    0

**signature**  
    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>

### 19 · covers

All 206 table presentations are tested by equality of fibres. Neither an orbit assumption nor a least-cost synthesis follows.

**canonical value**  
    Determined(Table) | Collision(i, j, r, y_i, y_j)

**deterministic rule**  
    Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).

**lean anchor**  
    ObeliskDictionary.evalCovers_sound_complete

**paid change cost**  
    0

**signature**  
    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>

### 20 · force

Events uses forced zero for the click, free for a miss, and an empty impossible report. The target is the twist bit.

**canonical value**  
    ForceVal (4-valued forcing lattice with least witnesses)

**deterministic rule**  
    Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).

**lean anchor**  
    ObeliskDictionary.evalForce_infeasible_iff

**paid change cost**  
    0

**signature**  
    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal

### 21 · switch

The switch example embeds finite satisfiability. Existence of a circuit in a specified grammar is a separate quantified statement.

**canonical value**  
    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]

**deterministic rule**  
    Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).

**lean anchor**  
    Inevitable.inevitable / ObeliskDictionary.evalSwitch

**paid change cost**  
    0

**signature**  
    switch(n_vars: Nat, clauses_3cnf) -> ForceVal

### 22 · perp

Indistinguishable case pairs encode missing information. In Rivals the ring leaves two pairs.

**canonical value**  
    Sorted Vec<(usize, usize)>

**deterministic rule**  
    Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.

**lean anchor**  
    Perp.hidden / Perp.double_perp

**paid change cost**  
    0

**signature**  
    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>

### 23 · cancel

Four-row even parity obstructs every affine coding of the minimal partition. This is distinct from signed physical cancellation.

**canonical value**  
    Sorted nonempty subset bitmasks in D(W)

**deterministic rule**  
    Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.

**lean anchor**  
    Foundations.D / ObeliskFundamental.four_case_charge_bridge

**paid change cost**  
    0

**signature**  
    cancel(W: [Fin N -> Bool]) -> Vec<u64>

### 24 · derive

Constructing a Boolean decoder from supplied bits does not produce the physical reads.

**canonical value**  
    Ok(Formula<k>) | Err((i, j))

**deterministic rule**  
    Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.

**lean anchor**  
    ObeliskDictionary.deriveFormula_sound_complete

**paid change cost**  
    0

**signature**  
    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>

### 25 · reuse

Equal answers today can separate after an operation. Price and Residual track exactly this distinction.

**canonical value**  
    Determined(TransitionTable) | Collision

**deterministic rule**  
    Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.

**lean anchor**  
    Cut.reuse_iff

**paid change cost**  
    0

**signature**  
    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal

### 26 · reversible

A reusable quotient can still merge predecessors. Profile tests both directions. The QASM file preserves inputs and restores the scratch bits.

**canonical value**  
    BijectiveQuotient | BackwardCollision { act, i, j }

**deterministic rule**  
    Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).

**lean anchor**  
    ObeliskUnified.zero_record_reversible_iff

**paid change cost**  
    0

**signature**  
    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal

### 27 · build

Cells and Price test shared changes in a DAG. The nonlinear bank can be reused.

**canonical value**  
    Synthesized(GateDAG) | DualRefuted { min_cost }

**deterministic rule**  
    Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.

**lean anchor**  
    Recursive.Build / PanelCost.cost

**paid change cost**  
    0

**signature**  
    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal

### 28 · encode

Encoding a target through an arbitrary finer panel is cheaper than emitting its exact quotient. The negative width certificate needs a parameter audit.

**canonical value**  
    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }

**deterministic rule**  
    Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).

**lean anchor**  
    PanelCost.threshold / PanelCost.one

**paid change cost**  
    0

**signature**  
    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal

### 29 · decide

A finite list of machine examples is a bounded evaluation. See the supplied fifth example for the explicit transition table.

**canonical value**  
    UniformSpec { class: P | NP | coNP, clock_poly }

**deterministic rule**  
    Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).

**lean anchor**  
    Asymptotic.Exhausts

**paid change cost**  
    0

**signature**  
    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec

### 30 · perp_inf

An infinite family needs a common machine and separated pairs. The finite bank does not establish a uniform lower bound.

**canonical value**  
    EventualThreshold(N_q) | SeparatingSubsequence

**deterministic rule**  
    q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.

**lean anchor**  
    Asymptotic.closure / PanelEntropy

**paid change cost**  
    0

**signature**  
    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness

### 31 · prove

Positive judgments name a specific predicate and resource bound. The result columns keep the interpreter receipt.

**canonical value**  
    Verdict::Proved { cert_sha256 }

**deterministic rule**  
    Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.

**lean anchor**  
    ObeliskDictionary.DictWord.prove

**paid change cost**  
    0

**signature**  
    prove(goal, cert) -> Verdict

### 32 · refute

A negative judgment checks failure of that precise predicate. A missing search result is not its refutation.

**canonical value**  
    Verdict::Refuted | Verdict::Infeasible

**deterministic rule**  
    Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.

**lean anchor**  
    ObeliskDictionary.DictWord.refute

**paid change cost**  
    0

**signature**  
    refute(goal, cert) -> Verdict


## Complexity catalogue

### 1 · DTM

The index, checker, compiler and diagram enumeration are different algorithms. A deterministic receipt is evidence about a run. It supplies no time bound.

**lean anchor**  
    ObeliskStandardComplexity.DTM / countable_DTM

**obelisk bridge and scope**  
    100% computable deterministic transition step; countable machine descriptions (Countable DTM) enable exhausting finite test panels.

**resource model**  
    Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.

**standard definition**  
    Multi-tape Deterministic Turing Machine M = (Q, Gamma_in={|-,0,1,_}, Gamma_work, k, q_0, isAccept, delta) with read-only input tape, read-only witness/advice tape, and k read-write work tapes (Arora-Barak Def. 1.2; Cook 2000 Sec. 1).

### 2 · DTIME(t(n))

Single input lengths here give instance counts only. The 40-cut sweep is finite.

**lean anchor**  
    ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE

**obelisk bridge and scope**  
    Implements decide(L, O(t(n))); satisfies DTIME(t) subseteq DSPACE(t).

**resource model**  
    Worst-case deterministic step count across all inputs of length n.

**standard definition**  
    Languages L subseteq {0,1}* decided by a uniform DTM halting within c * t(|x|) + c steps on every x (Hartmanis-Stearns 1965).

### 3 · NTIME(t(n))

A witness needs both an encoding and a verifier with a bound. A supplied coefficient list is a witness in the weighted extension.

**lean anchor**  
    ObeliskStandardComplexity.NTIME

**obelisk bridge and scope**  
    Existential completion semantics over bounded witness fibres.

**resource model**  
    Worst-case nondeterministic branch length / witness verification steps.

**standard definition**  
    Languages accepted in O(t(n)) steps by a nondeterministic TM (equivalently verified deterministically in O(t(|x|)) over witnesses |w| <= O(t(|x|))).

### 4 · DSPACE(s(n)) / NSPACE(s(n))

Counts of distinguishable records do not include work tapes, intermediate amplitude precision or enumeration storage.

**lean anchor**  
    ObeliskStandardComplexity.DSPACE

**obelisk bridge and scope**  
    Asymptotic uniform work-tape memory; distinct from finite interface Nerode quotient width ceil(log_2 K).

**resource model**  
    Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).

**standard definition**  
    Languages decided by a uniform TM visiting at most O(s(|x|)) read-write work-tape cells (read-only input excluded so sublinear s(n) is well-defined).

### 5 · L / NL

Logarithmic workspace is a uniform machine property. A one-bit setting has a different meaning.

**lean anchor**  
    ObeliskStandardComplexity.ClassL

**obelisk bridge and scope**  
    Uniform logarithmic work memory for pointer/graph reachability.

**resource model**  
    O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).

**standard definition**  
    L = DSPACE(log_2(n+1)); NL = NSPACE(log_2(n+1)) (Immersion: L subseteq NL subseteq P; Immerman-Szelepcsenyi: NL = coNL).

### 6 · P

No polynomial-time classification follows from a fixed finite domain.

**lean anchor**  
    ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator

**obelisk bridge and scope**  
    Closed under bit, complement, other (XOR), change (AND), and Derives (Formula); countably exhaustible, proving P = P^{perp_inf perp_inf}.

**resource model**  
    Uniform deterministic polynomial time across all input lengths.

**standard definition**  
    P = U_{k>=0} DTIME(n^k): languages decided by one uniform DTM within c*(|x|+1)^k steps for all x in {0,1}* (Cook 2000 Sec. 1).

### 7 · NP

Checking the two supplied sparse vectors establishes those finite instances. An arbitrary strip synthesis family would need a witness-size bound.

**lean anchor**  
    ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq

**obelisk bridge and scope**  
    P subseteq NP; P = NP <-> P^{perp_inf} = NP^{perp_inf}; P != NP <-> exists L in NP and d in P^{perp_inf} separating L at every stage.

**resource model**  
    Polynomial certificate length + uniform deterministic polynomial verification time.

**standard definition**  
    Languages L with a uniform deterministic poly-time verifier V and poly bound p(n) such that x in L <-> exists w in {0,1}^{<= p(|x|)}, V(x,w) = 1 (Cook 2000 Sec. 1).

### 8 · coNP

The common-history proof has universal quantification over finite representatives. It supplies no asymptotic coNP classification.

**lean anchor**  
    ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable

**obelisk bridge and scope**  
    P subseteq coNP; ForceSwitch inevitability (Extend(F,s) -> s=false, i.e. evalSwitch(F)=ForcedFalse) is coNP-complete.

**resource model**  
    Universal inevitability over all polynomial-length completions.

**standard definition**  
    coNP = { {0,1}* \ L : L in NP }: universal polynomial witness condition x in L <-> forall |w| <= p(|x|), V(x,w) = 1.

### 9 · PSPACE

Six future states count semantic behaviours. They do not bound the workspace for computing the quotient of a variable-size system.

**lean anchor**  
    ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE

**obelisk bridge and scope**  
    Captures full quantified Boolean forcing (TQBF) and bounded-width multi-round game evaluation.

**resource model**  
    Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).

**standard definition**  
    PSPACE = U_{k>=0} DSPACE(n^k) = NPSPACE: languages decided in deterministic polynomial work-tape space.

### 10 · EXP (EXPTIME)

The earlier panel recurrence counts explicit histories. Its exponential growth need not be the running time of an implicit test.

**lean anchor**  
    ObeliskStandardComplexity.ClassEXP

**obelisk bridge and scope**  
    Contains uncapped brute-force 2^n truth-table / 3-CNF ForceSwitch assignment sweeps.

**resource model**  
    2^{n^{O(1)}} deterministic steps.

**standard definition**  
    EXP = U_{k>=0} DTIME(2^{(n+1)^k}): deterministic exponential time (Time Hierarchy Theorem: P subsetneq EXP).

### 11 · PH (Polynomial Hierarchy)

Quantifier order distinguishes a fixed setting for all starts from pointwise solutions. There is no hierarchy separation here.

**lean anchor**  
    ObeliskStandardComplexity (alternating bounded verifier hierarchy)

**obelisk bridge and scope**  
    Karp-Lipton theorem: NP subseteq P/poly => PH collapses to Sigma_2^p.

**resource model**  
    Constant number i of alternating bounded polynomial existential/universal witness quantifiers.

**standard definition**  
    Sigma_0^p = Pi_0^p = P; Sigma_{i+1}^p = NP^{Sigma_i^p}; Pi_i^p = coSigma_i^p; PH = U_{i>=0} Sigma_i^p subseteq PSPACE (Stockmeyer 1976).

### 12 · FP, Karp (<=_m^p) & Cook (<=_T^p)

The old-to-new table translation preserves equality and explicit finite order. It is not a claimed polynomial-time hardness reduction.

**lean anchor**  
    ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP

**obelisk bridge and scope**  
    Transitive & reflexive; preserves ClassP under pullback (L_1 <=_m^p L_2 & L_2 in P => L_1 in P); transports P^{perp_inf} separating sequences.

**resource model**  
    Uniform deterministic polynomial-time transformation / oracle query reduction.

**standard definition**  
    FP: poly-time computable f : {0,1}* -> {0,1}*. Karp: L_1 <=_m^p L_2 iff exists f in FP, x in L_1 <-> f(x) in L_2. Cook: L_1 <=_T^p L_2 iff L_1 in P^{L_2}.

### 13 · NP-hard & NP-complete

No completeness inference is licensed by the presence of a compiler switch or a finite search.

**lean anchor**  
    ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero

**obelisk bridge and scope**  
    For any NPComplete(L_0): L_0 in P <-> P = NP <-> exists m, E_m(L_0) = 0; Obelisk 6-test OneOther feasibility is NP-complete.

**resource model**  
    Polynomial-time many-one universality for all NP witness-search decision problems.

**standard definition**  
    NPHard(L): forall A in NP, A <=_m^p L. NPComplete(L): L in NP and NPHard(L) (Cook-Levin 1971/1973: SAT, 3SAT; Karp 1972).

### 14 · BPP / RP / coRP / ZPP

Outcomes can be inconclusive. A one-sided event at fixed parameters supplies neither a uniform probability gap nor a polynomial stopping bound for input families.

**lean anchor**  
    ObeliskStandardComplexity.ClassBPP

**obelisk bridge and scope**  
    Separates randomized 1-bit delayed-pair advantage 1/2 + 1/(2(N-1)) from deterministic 34-bit / 7-letter exact messaging.

**resource model**  
    Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.

**standard definition**  
    BPP: Pr_{r <- {0,1}^{p(|x|)}}[V(x,r) = L(x)] >= 2/3 for V in P (RP: 1-sided on yes; coRP: 1-sided on no; ZPP = RP cap coRP).

### 15 · #P

Summing signed paths before taking a square is not the operation of counting accepting paths.

**lean anchor**  
    ObeliskStandardComplexity.SharpP

**obelisk bridge and scope**  
    Realized on bounded instances by phase_fold tree-cut gluing and residual-sharing #SAT counts.

**resource model**  
    Exact witness cardinality over polynomial-length fibres.

**standard definition**  
    Functions f(x) = |{w in {0,1}^{<= p(|x|)} : V(x,w) = 1}| counting accepting witnesses of a poly-time verifier V (Valiant 1979; Toda: PH subseteq P^{#P}).

### 16 · BQP

The reversible lifting implements a Boolean truth oracle. No resource-bounded quantum decision family or native C76 preparation follows.

**lean anchor**  
    ObeliskV6 (Clifford / Kraus / C76 quantum channel models)

**obelisk bridge and scope**  
    Connects Gaussian-rational Clifford/Kraus word evolution, 595 vs 59,500 delayed-probability rank, and C76 coherent wiring gap 1/33,800.

**resource model**  
    Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).

**standard definition**  
    Languages decided with probability >= 2/3 by a P-uniform family {Q_n} of poly(n)-gate quantum circuits followed by 1-qubit measurement (Bernstein-Vazirani 1997).

### 17 · SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

The two emitted layouts have explicit gate counts at fixed widths. Sharing and ancilla cleanup are counted separately.

**lean anchor**  
    ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible

**obelisk bridge and scope**  
    CRITICAL BARRIER: even SIZE(0) subseteq P/poly has 2^{aleph_0} length-only predicates x -> a(|x|) (including undecidable unary languages) and constructively FAILS countable panel exhaustion!

**resource model**  
    Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).

**standard definition**  
    Nonuniform Boolean circuit families {C_n} of size <= s(n) / depth <= d(n); P/poly = U_k SIZE(n^k) = P with poly-length length-only advice a_n (Karp-Lipton 1980).

### 18 · MC / c_and(f) (Multiplicative Complexity)

With affine operations free and a shared bank, the two diagnostic flags together cost five changes. The selected world-dependent predicate costs seven.

**lean anchor**  
    PanelCost.andCost / PanelCost.one

**obelisk bridge and scope**  
    Exact Obelisk identity: c_and(f) = J_1(f) (PanelCost.one); 3-bit functions split 16 / 112 / 128 across 0 / 1 / 2 ANDs. Finite c_and bounds alone do not separate uniform P from NP.

**resource model**  
    Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.

**standard definition**  
    Minimum number c_and(f) of AND gates in a shared (XOR, AND, 1) DAG computing f : F_2^n -> F_2^m with free XOR, constants, and fan-out (Schnorr 1988; Boyar-Peralta 2000).

### 19 · D^->(f) & J_w(f) (Communication & Panel Formation)

Encoder width is different from cost. Two affine bits suffice for the current outcome with an arbitrary decoder. Its exact partition costs one change.

**lean anchor**  
    PanelCost.J / PanelCost.threshold

**obelisk bridge and scope**  
    Exact threshold E(s, w) = 1 <-> s < J_w(f) (PanelCost.threshold); J_1(f) = c_and(f), while J_n(f) = 0 on n raw inputs.

**resource model**  
    Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).

**standard definition**  
    One-way deterministic communication D^->(f) = ceil(log_2 rank_row(M_f)) (Yao 1979); width-w formation cost J_w(f) = min { c_and(Q) : width(Q) <= w & Covers(Q, f) }.

### 20 · Myhill-Nerode & Bennett Reversible State Complexity

Future equivalence gives 2, 3, 5 and 6 classes for four declared alphabets. The reversible lifting preserves inputs and uncomputes intermediates, which has a gate cost.

**lean anchor**  
    ObeliskUnified.zero_record_reversible_iff / Cut.future_covers

**obelisk bridge and scope**  
    Exact Obelisk compile (Covers(W, futureView), 0 archival registers) and reversible (zero_record_reversible_iff; refutes 392/640 overwrite menus including (4,13) state-count tie).

**resource model**  
    Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.

**standard definition**  
    DFA state complexity K = |[Sigma* : ===_L]| (ceil(log_2 K) bits); Bennett (1973) garbage-free reversible state complexity requires bijective transitions on states.
