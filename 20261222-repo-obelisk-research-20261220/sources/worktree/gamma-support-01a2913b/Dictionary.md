# The 32 executable words

[Binary dictionary dump](dict.json) · [Official author register](../../../ArkenOS/qntm-oblsk/obelisk/spec/README.md) · [Parser](../fundamental-9d56c052/rust/src/parser.rs) · [Evaluator](../fundamental-9d56c052/rust/src/engine.rs) · [Proof emitter](../fundamental-9d56c052/rust/src/lean_cert.rs) · [20 complexity entries](Complexity.md)

The exact local signatures and cost fields below come from the pinned compiler. Its dictionary matches the parallel substrate export byte for byte. The author register separates the candidate dictionary from D1–D7 and F1–F22. The example links point to sources run here. The dictionary records intended contracts. In particular, run and certify are distinct commands, and the base compile rejects partial transformations. A 0 in the dictionary names no extra change charged by that constructor. It places no bound on the time needed to run a solver.

|#|Word|Meaning|Running example|
|---:|---|---|---|
|1|`model`|Declares a scope for ports, cases and laws. Crossing scopes needs a map.|[Relay.obl · 3](Relay.obl#L3)|
|2|`port`|Names a boundary endpoint. The optional direction reading requires a nonzero pair.|[State.obl · 3](State.obl#L3)|
|3|`line`|Forms an active line with distinct ends. Coincident ends give an idle collapse.|[01_otherness_and_charges.obl · 8](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L8)|
|4|`case`|Orders realizations so certificates can identify the first witnessing cases.|[Relay.obl · 4](Relay.obl#L4)|
|5|`word`|Normalizes a signed operator string into two binary masks and a phase modulo four.|[02_three_slot_quaternion_sign.obl · 19](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L19)|
|6|`bit`|Supplies a constant Boolean value.|[01_otherness_and_charges.obl · 30](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30)|
|7|`read`|Selects an aligned observation at the current case or names a column of observations.|[Relay.obl · 6](Relay.obl#L6)|
|8|`compare`|Evaluates the raw relation or the bilinear comparison of generated profiles.|[State.obl · 4](State.obl#L4)|
|9|`other`|Returns the pointwise disagreement of two inputs.|[Relay.obl · 11](Relay.obl#L11)|
|10|`change`|Returns their Boolean product. A named shared product costs one in F11.|[Relay.obl · 16](Relay.obl#L16)|
|11|`branch`|Selects yes or no by the condition bit, using XOR and product. Equal branches can fold.|[04_operational_memory_and_permissions.obl · 48](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48)|
|12|`turn`|Updates x to x plus B(a,x) times a. The graph overload updates the recipient and reciprocal comparisons.|[State.obl · 25](State.obl#L25)|
|13|`braid`|Applies ordered adjacent crossings, each replacing (a,x) by (turn(a,x),a).|[Return11.obl · 39](Return11.obl#L39)|
|14|`produce`|Sums a positive pair and returns zero on a silent one. A silent turn instead keeps x.|[01_otherness_and_charges.obl · 16](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L16)|
|15|`witness`|Evaluates the nested commutator attachment witness in the algebraic line realization under its domain assumptions.|[03_participation_and_wiring.obl · 20](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L20)|
|16|`compose`|Eliminates a compatible shared end and rejects an outer-end collapse.|[03_participation_and_wiring.obl · 24](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L24)|
|17|`compile`|Refines observations into the coarsest classes stable under the named total transformations in the pinned interpreter.|[State.obl · 25](State.obl#L25)|
|18|`enact`|Applies the specified signed-word operation, including left and right multiplication or duality.|[02_three_slot_quaternion_sign.obl · 21](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21)|
|19|`covers`|Tests equal record implies equal target and returns a decoder or a least collision.|[Relay.obl · 28](Relay.obl#L28)|
|20|`force`|Returns the set of possible binary answers at one retained value, with witnesses.|[Relay.obl · 30](Relay.obl#L30)|
|21|`switch`|Tests a switch whose zero branch is allowed and whose one branch requires a satisfying assignment.|[05_shared_cost_and_cancellation.obl · 35](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L35)|
|22|`perp`|Computes pairs indistinguishable by every supplied test and their associated closure.|[04_operational_memory_and_permissions.obl · 50](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L50)|
|23|`cancel`|Detects even sets on which the XOR of every available reading vanishes.|[05_shared_cost_and_cancellation.obl · 11](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L11)|
|24|`derive`|Constructs a folded Boolean formula from the supplied readings or exposes indistinguishable inputs.|[Concordance.obl · 21](Concordance.obl#L21)|
|25|`reuse`|Tests whether a record determines permissions and successor records, including refusal.|[State.obl · 26](State.obl#L26)|
|26|`reversible`|Checks that the record covers the view and that the actions preserve and reflect record equivalence.|[State.obl · 29](State.obl#L29)|
|27|`build`|Tests whether the target bank is achievable by affine combinations and at most k shared products.|[Substrate.obl · 13](Substrate.obl#L13)|
|28|`encode`|Minimizes paid products for a bounded-width panel determining the target through an unrestricted final decoder.|[05_shared_cost_and_cancellation.obl · 30](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L30)|
|29|`decide`|Evaluates a supplied machine on stated inputs and checks its bound. Uniform complexity quantifies over all lengths.|[05_shared_cost_and_cancellation.obl · 48](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L48)|
|30|`perp_inf`|Tests eventual agreement on paired sequences. The executable checks the supplied instances or finite prefix.|[05_shared_cost_and_cancellation.obl · 49](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49)|
|31|`prove`|Requests an affirmative judgment. Kernel checking requires a separate supported certificate run.|[Relay.obl · 29](Relay.obl#L29)|
|32|`refute`|Requests a negative judgment against the stated claim with the relevant obstruction.|[Relay.obl · 28](Relay.obl#L28)|

## 1 model 

    model(name, ports, cases, laws) -> ModelScope

    ModelScope { name, ports: Vec<PortId>, cases: Vec<CaseId> }

Dictionary cost 0 · ObeliskDictionary.DictWord.model

## 2 port 

    port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>

    PortId(Nat) | Port<Rat>(u, v)

Dictionary cost 0 · Obelisk.ExteriorField.Port / ObeliskDictionary.PortId

## 3 line 

    line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>

    LineVal { p, q } (p != q) | Traceless(a,b,c) with a^2+bc > 0

Dictionary cost 0 · ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine

## 4 case 

    case([x_0, ..., x_{N-1}]) -> Domain<N>

    Domain(Fin N)

Dictionary cost 0 · ObeliskDictionary.DictWord.case_

## 5 word 

    word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>

    SignedWord { x: Bits(n), z: Bits(n), phase: 0..3 }

Dictionary cost 0 · ObeliskDictionary.SignedWord.mul

## 6 bit 

    bit(b: Bool) -> Formula<k>

    BitVal(false | true)

Dictionary cost 0 · ObeliskDictionary.Formula.bit

## 7 read 

    read(i: Fin k) -> Formula<k>

    Formula::Read(i)

Dictionary cost 0 · ObeliskDictionary.Formula.read

## 8 compare 

    compare(u, v) -> BitVal

    BitVal (0 = silence, 1 = positive otherness)

Dictionary cost 0 · ObeliskFundamental.B

## 9 other 

    other(a: Formula<k>, b: Formula<k>) -> Formula<k>

    Formula::Other(a, b) / BitVal(a ^ b)

Dictionary cost 0 · ObeliskDictionary.Formula.other / Cut.Query.other

## 10 change 

    change(a: Formula<k>, b: Formula<k>) -> Formula<k>

    Formula::Change(a, b) / BitVal(a & b)

Dictionary cost 1 · ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and

## 11 branch 

    branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>

    Formula<k> evaluating to if rho[r] then yes else no

Dictionary cost 1 · ObeliskDictionary.Formula.normBranch

## 12 turn 

    turn(a: Profile, x: Profile) -> Profile

    Profile(Bits)

Dictionary cost 0 · ObeliskFundamental.turn

## 13 braid 

    braid(a: Profile, x: Profile) -> (Profile, Profile)

    (Profile, Profile)

Dictionary cost 0 · ObeliskFundamental.crossing_preserves

## 14 produce 

    produce(x: Profile, y: Profile) -> Profile

    Profile(Bits)

Dictionary cost 0 · Gate.produce

## 15 witness 

    witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>

    WitnessVal { omega: R, sq: R, on_shared_port: Bool }

Dictionary cost 0 · ObeliskUnified.commring_witness_shared_port_discriminant

## 16 compose 

    compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>

    LineVal { p, r } (p != r)

Dictionary cost 1 · ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port

## 17 compile 

    compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine

    QuotientMachine { num_classes: K, class_of: Vec<usize>, transitions }

Dictionary cost 0 · Cut.future_covers / ObeliskUnified.zero_record_reversible_iff

## 18 enact 

    enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>

    SignedWord<n>

Dictionary cost 0 · ObeliskDictionary.SignedWord.dual

## 19 covers 

    covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>

    Determined(Table) | Collision(i, j, r, y_i, y_j)

Dictionary cost 0 · ObeliskDictionary.evalCovers_sound_complete

## 20 force 

    force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal

    ForceVal (4-valued forcing lattice with least witnesses)

Dictionary cost 0 · ObeliskDictionary.evalForce_infeasible_iff

## 21 switch 

    switch(n_vars: Nat, clauses_3cnf) -> ForceVal

    ForcedFalse(0) [UNSAT] | Free(0, mask) [SAT]

Dictionary cost 0 · Inevitable.inevitable / ObeliskDictionary.evalSwitch

## 22 perp 

    perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>

    Sorted Vec<(usize, usize)>

Dictionary cost 0 · Perp.hidden / Perp.double_perp

## 23 cancel 

    cancel(W: [Fin N -> Bool]) -> Vec<u64>

    Sorted nonempty subset bitmasks in D(W)

Dictionary cost 0 · Foundations.D / ObeliskFundamental.four_case_charge_bridge

## 24 derive 

    derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>

    Ok(Formula<k>) | Err((i, j))

Dictionary cost 0 · ObeliskDictionary.deriveFormula_sound_complete

## 25 reuse 

    reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal

    Determined(TransitionTable) | Collision

Dictionary cost 0 · Cut.reuse_iff

## 26 reversible 

    reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal

    BijectiveQuotient | BackwardCollision { act, i, j }

Dictionary cost 0 · ObeliskUnified.zero_record_reversible_iff

## 27 build 

    build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal

    Synthesized(GateDAG) | DualRefuted { min_cost }

Dictionary cost 0 · Recursive.Build / PanelCost.cost

## 28 encode 

    encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal

    Encoded { j_w, encoder_masks, decoder } | BudgetTooLow { j_w }

Dictionary cost 0 · PanelCost.threshold / PanelCost.one

## 29 decide 

    decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec

    UniformSpec { class: P | NP | coNP, clock_poly }

Dictionary cost 0 · Asymptotic.Exhausts

## 30 perp_inf 

    perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness

    EventualThreshold(N_q) | SeparatingSubsequence

Dictionary cost 0 · Asymptotic.closure / PanelEntropy

## 31 prove 

    prove(goal, cert) -> Verdict

    Verdict::Proved { cert_sha256 }

Dictionary cost 0 · ObeliskDictionary.DictWord.prove

## 32 refute 

    refute(goal, cert) -> Verdict

    Verdict::Refuted | Verdict::Infeasible

Dictionary cost 0 · ObeliskDictionary.DictWord.refute
