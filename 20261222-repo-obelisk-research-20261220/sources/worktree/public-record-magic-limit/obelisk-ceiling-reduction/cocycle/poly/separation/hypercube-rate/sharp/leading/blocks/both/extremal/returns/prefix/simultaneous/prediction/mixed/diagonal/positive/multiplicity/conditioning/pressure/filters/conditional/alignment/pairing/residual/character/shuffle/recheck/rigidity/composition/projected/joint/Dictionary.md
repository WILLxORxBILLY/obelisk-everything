# The 32 executable dictionary entries

The entries below reproduce the installed binary’s [dictionary](dict.json) in order. Signatures and rule text are dictionary claims. The last sentence in each entry gives this study’s use. For actual syntax see the [.obl conformance runs](bridge.txt). As one example, run checks a judgment and certify has a separate Lean step. The two commands carry different evidence. The 32 entries are an implementation vocabulary extending D7.

## 01 · model

    model(name, ports, cases, laws) -> ModelScope
    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }
    Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.
    ObeliskDictionary.DictWord.model

Isolate the signed cube from the statistical comparison channel.

## 02 · port

    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>
    PortId(Nat) | Port<Rat>(u, v)
    Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.
    Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

A boundary label carries no probability law by itself.

## 03 · line

    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>
    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0
    State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).
    ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

An active pair is distinct from a diagonal return. See example 03.

## 04 · case

    case([x_0, ..., x_{N-1}]) -> Domain<N>
    Domain(Fin N)
    Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.
    ObeliskDictionary.DictWord.case_

Use all eight adder valuations and all 4096 column valuations.

## 05 · word

    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>
    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }
    Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).
    ObeliskDictionary.SignedWord.mul

Reduce Pauli products including the central sign. See Words and Inversions.

## 06 · bit

    bit(b: Bool) -> Formula<k>
    BitVal(false | true)
    eval(bit(b), rho) = b for every case valuation rho.
    ObeliskDictionary.Formula.bit

Constants are supplied. Their availability is a formulation choice.

## 07 · read

    read(i: Fin k) -> Formula<k>
    Formula::Read(i)
    eval(read(i), rho) = rho[i] at the current aligned case snapshot.
    ObeliskDictionary.Formula.read

Expose aligned sign bits, parity masks, carries and target columns.

## 08 · compare

    compare(u, v) -> BitVal
    BitVal (0 = silence, 1 = positive otherness)
    Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.
    ObeliskFundamental.B

The binary conflict matrix controls swap signs. Probe incidence is a separate comparison.

## 09 · other

    other(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Other(a, b) / BitVal(a ^ b)
    eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).
    ObeliskDictionary.Formula.other / Cut.Query.other

XOR toggles a parity mask and composes central signs.

## 10 · change

    change(a: Formula<k>, b: Formula<k>) -> Formula<k>
    Formula::Change(a, b) / BitVal(a & b)
    eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.
    ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

AND produces carry and the bilinear crossing contribution.

## 11 · branch

    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>
    Formula<k> evaluating to if rho[r] then yes else no
    Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.
    ObeliskDictionary.Formula.normBranch

Select a successor bit after checking an action. Identical branches fold.

## 12 · turn

    turn(a: Profile, x: Profile) -> Profile
    Profile(Bits)
    T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).
    ObeliskFundamental.turn

A profile transvection is a supplied reversible action in example 04.

## 13 · braid

    braid(a: Profile, x: Profile) -> (Profile, Profile)
    (Profile, Profile)
    R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).
    ObeliskFundamental.crossing_preserves

Adjacent factor passage preserves a turn product in example 02. It does not measure an amplitude.

## 14 · produce

    produce(x: Profile, y: Profile) -> Profile
    Profile(Bits)
    F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.
    Gate.produce

The productive comparison may erase distinctions in example 04.

## 15 · witness

    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>
    WitnessVal { omega: R, sq: R, on_shared_port: Bool }
    Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).
    ObeliskUnified.commring_witness_shared_port_discriminant

A geometric commutator test belongs to example 03. It is distinct from a statistical witness.

## 16 · compose

    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>
    LineVal { p, r } (p != r)
    Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.
    ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

Example 03 checks both a valid elimination and collapsed endpoints.

## 17 · compile

    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine
    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }
    Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.
    Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

Future refines the empty-mask view to four classes and the positive return to eight.

## 18 · enact

    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>
    SignedWord<n>
    Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.
    ObeliskDictionary.SignedWord.dual

Words evaluates four-letter commutators. Future uses right multiplication.

## 19 · covers

    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>
    Determined(Table) | Collision(i, j, r, y_i, y_j)
    Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).
    ObeliskDictionary.evalCovers_sound_complete

Future loses the positive return when it retains only parity.

## 20 · force

    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal
    ForceVal (4-valued forcing lattice with least witnesses)
    Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).
    ObeliskDictionary.evalForce_infeasible_iff

Weights has both answers feasible under each reported value. Cell checks the empty fibre.

## 21 · switch

    switch(n_vars: Nat, clauses_3cnf) -> ForceVal
    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]
    Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).
    Inevitable.inevitable / ObeliskDictionary.evalSwitch

Example 05 exercises SAT and UNSAT cases. This is a separate problem from counting signed words.

## 22 · perp

    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>
    Sorted Vec<(usize, usize)>
    Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.
    Perp.hidden / Perp.double_perp

Example 04 tests which readings separate the four profiles.

## 23 · cancel

    cancel(W: [Fin N -> Bool]) -> Vec<u64>
    Sorted nonempty subset bitmasks in D(W)
    Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.
    Foundations.D / ObeliskFundamental.four_case_charge_bridge

Cell has a four-point obstruction before adjoining the carry bit.

## 24 · derive

    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>
    Ok(Formula<k>) | Err((i, j))
    Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.
    ObeliskDictionary.deriveFormula_sound_complete

Channel reconstructs the hidden parity from report and error.

## 25 · reuse

    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal
    Determined(TransitionTable) | Collision
    Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.
    Cut.reuse_iff

Future refutes updating just the positive-return indicator.

## 26 · reversible

    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal
    BijectiveQuotient | BackwardCollision { act, i, j }
    Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).
    ObeliskUnified.zero_record_reversible_iff

The full signed states in Future retain both directions of both letter actions.

## 27 · build

    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal
    Synthesized(GateDAG) | DualRefuted { min_cost }
    Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.
    Recursive.Build / PanelCost.cost

Cell tests budgets zero and one jointly for the sum and carry.

## 28 · encode

    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal
    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }
    Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).
    PanelCost.threshold / PanelCost.one

Example 05 changes width while holding a target fixed.

## 29 · decide

    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec
    UniformSpec { class: P | NP | coNP, clock_poly }
    Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).
    Asymptotic.Exhausts

The example 05 parity machine runs finite sample strings. The general machine claim needs a uniform argument.

## 30 · perp_inf

    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness
    EventualThreshold(N_q) | SeparatingSubsequence
    q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.
    Asymptotic.closure / PanelEntropy

The ideal definition quantifies over an infinite tail. Finite sequences in example 05 are bounded checks.

## 31 · prove

    prove(goal, cert) -> Verdict
    Verdict::Proved { cert_sha256 }
    Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.
    ObeliskDictionary.DictWord.prove

A positive interpreter verdict is recorded in the JSON. Kernel verification is indicated separately.

## 32 · refute

    refute(goal, cert) -> Verdict
    Verdict::Refuted | Verdict::Infeasible
    Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.
    ObeliskDictionary.DictWord.refute

Negative tests must succeed by a collision or a checked negative judgment. A timeout stays unknown.

# Twenty resource entries

Each heading is taken from the candidate runtime. The short definitions state the conventional resource and its relevance. The runtime metadata lists more topics than the imported Lean declarations establish.

### DTM

A fixed deterministic transition table acts on finite input and work tapes.

### DTIME(t(n))

A time bound applies to all inputs of each length on one deterministic machine.

### NTIME(t(n))

Nondeterministic time bounds every branch and accepts by existence.

### DSPACE(s(n)) / NSPACE(s(n))

Space counts the largest work-tape use, separately for deterministic and nondeterministic computation.

### L / NL

Logarithmic work space on deterministic or nondeterministic machines.

### P

Polynomial deterministic time. Verifying an explicit polynomial-length word is in P.

### NP

Polynomial witness length with uniform polynomial-time verification.

### coNP

Complements of NP languages. The universal quantifier over finite assignments needs an input-length bound.

### PSPACE

Polynomial deterministic work space. Enumerating all polynomial-length words with exact counters fits here.

### EXP (EXPTIME)

Deterministic time bounded by two to a polynomial in input length.

### PH (Polynomial Hierarchy)

Bounded alternations of polynomially long certificates with a polynomial verifier, union over fixed depths.

### FP, Karp (<=_m^p) & Cook (<=_T^p)

FP is polynomial-time function computation. Many-one maps output one instance. Turing reductions allow adaptive queries.

### NP-hard & NP-complete

Hardness requires a specified reduction from every NP language. Completeness also requires membership.

### BPP / RP / coRP / ZPP

Randomized polynomial time with bounded two-sided error, one-sided errors in either direction, or zero error in expected polynomial time.

### #P

Counts accepting witnesses for a polynomial-time predicate. Subtracting two such counts yields a GapP function.

### BQP

Uniform polynomial-size quantum circuits with bounded error. Supplying a state is an additional resource.

### SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

Gate count, depth and nonuniform advice are different. NC uses polylogarithmic depth and bounded fan-in. AC0 uses constant depth with unbounded AND and OR.

### MC / c_and(f) (Multiplicative Complexity)

Count shared binary products with affine wires free. The inversion cost is floor(n/2).

### D^->(f) & J_w(f) (Communication & Panel Formation)

One-way communication measures bits sent. Panel formation counts products subject to an authorized width.

### Myhill-Nerode & Bennett Reversible State Complexity

Future classes count distinguishable residual queries. Reversible update also preserves distinctions backwards.
