# The 32 words of the tested Obelisk runtime

The exact source is the [native dictionary receipt](data/dictionary.json), schema v3-sovereign. Its SHA-256 is `6af882008bd06da608ddc9edfab709ff63df057b443816201c45699cb0991a53`. Verbatim rules retain the implementation authors’ broader mathematical claims. These are metadata, and each requires its own hypotheses. The paragraph above each rule gives the operational reading. Each example below was executed in this pass. The cost field is the dictionary’s local annotation. The zero cost of a judgment says nothing about the runtime of its solver.

## 1 · `model`

Declare a model and its named ports, cases and comparison laws. Moving between models requires a specified interpretation.

Runtime rule verbatim, including its stated scope claims

~~~text
Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.
~~~

Signature in metadata  `model(name, ports, cases, laws) -> ModelScope`

Local charge **0** · Declared anchor `ObeliskDictionary.DictWord.model` · [Executed example, line 2](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L2)

```text
model TwoItems {
```

## 2 · `port`

Name a boundary end. An opaque identifier has equality only. A coordinate port supplies an additional nonzero direction.

Runtime rule verbatim, including its stated scope claims

~~~text
Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.
~~~

Signature in metadata  `port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>`

Local charge **0** · Declared anchor `Obelisk.ExteriorField.Port / ObeliskDictionary.PortId` · [Executed example, line 3](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L3)

```text
port [a, b]
```

## 3 · `line`

Construct an active state between distinct ends. For coordinate ports the relevant determinant must be nonzero. A repeated end is refused.

Runtime rule verbatim, including its stated scope claims

~~~text
State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).
~~~

Signature in metadata  `line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>`

Local charge **0** · Declared anchor `ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine` · [Executed example, line 8](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L8)

```text
line span_ab = line(a, b)
```

## 4 · `case`

Declare an ordered finite domain of realizations. The order fixes canonical witnesses. It does not specify physical time.

Runtime rule verbatim, including its stated scope claims

~~~text
Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.
~~~

Signature in metadata  `case([x_0, ..., x_{N-1}]) -> Domain<N>`

Local charge **0** · Declared anchor `ObeliskDictionary.DictWord.case_` · [Executed example, line 4](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L4)

```text
case [id_run, p2_run]
```

## 5 · `word`

Normalize a signed operator string to binary X and Z masks and a phase modulo four. Multiplication includes the sign from commuting Z past X.

Runtime rule verbatim, including its stated scope claims

~~~text
Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).
~~~

Signature in metadata  `word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>`

Local charge **0** · Declared anchor `ObeliskDictionary.SignedWord.mul` · [Executed example, line 19](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L19)

```text
word w_j       = word("X", "Z")
```

## 6 · `bit`

Supply a constant Boolean formula leaf.

Runtime rule verbatim, including its stated scope claims

~~~text
eval(bit(b), rho) = b for every case valuation rho.
~~~

Signature in metadata  `bit(b: Bool) -> Formula<k>`

Local charge **0** · Declared anchor `ObeliskDictionary.Formula.bit` · [Executed example, line 30](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30)

```text
read which_item  = [bit(0), bit(1)]
```

## 7 · `read`

Name a case-indexed reading or select an indexed input of a formula evaluated at the current case.

Runtime rule verbatim, including its stated scope claims

~~~text
eval(read(i), rho) = rho[i] at the current aligned case snapshot.
~~~

Signature in metadata  `read(i: Fin k) -> Formula<k>`

Local charge **0** · Declared anchor `ObeliskDictionary.Formula.read` · [Executed example, line 28](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L28)

```text
read read_a      = a
```

## 8 · `compare`

Evaluate the declared symmetric zero-diagonal relation on atoms or its bilinear extension on generated profiles.

Runtime rule verbatim, including its stated scope claims

~~~text
Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.
~~~

Signature in metadata  `compare(u, v) -> BitVal`

Local charge **0** · Declared anchor `ObeliskFundamental.B` · [Executed example, line 4](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L4)

```text
compare = [[0, 1], [1, 0]]
```

## 9 · `other`

Take Boolean disagreement by XOR. Two copies of the same input cancel.

Runtime rule verbatim, including its stated scope claims

~~~text
eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).
~~~

Signature in metadata  `other(a: Formula<k>, b: Formula<k>) -> Formula<k>`

Local charge **0** · Declared anchor `ObeliskDictionary.Formula.other / Cut.Query.other` · [Executed example, line 11](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L11)

```text
q_neutral   = other(a, a)
```

## 10 · `change`

Multiply Boolean readings by AND. This is a paid nonlinear gate.

Runtime rule verbatim, including its stated scope claims

~~~text
eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.
~~~

Signature in metadata  `change(a: Formula<k>, b: Formula<k>) -> Formula<k>`

Local charge **1** · Declared anchor `ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and` · [Executed example, line 15](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L15)

```text
read v_both = change(r_a, r_b)
```

## 11 · `branch`

Choose the yes or no reading according to a control bit. The folded form is no XOR (control AND (yes XOR no)). Equal branches fold away.

Runtime rule verbatim, including its stated scope claims

~~~text
Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.
~~~

Signature in metadata  `branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>`

Local charge **1** · Declared anchor `ObeliskDictionary.Formula.normBranch` · [Executed example, line 48](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48)

```text
f_folded = branch(0, read(1), bit(0))
```

## 12 · `turn`

Apply the comparison transvection T_a(x) = x XOR B(a,x)a. A fixed actor gives an involution. This does not choose the actor.

Runtime rule verbatim, including its stated scope claims

~~~text
T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).
~~~

Signature in metadata  `turn(a: Profile, x: Profile) -> Profile`

Local charge **0** · Declared anchor `ObeliskFundamental.turn` · [Executed example, line 25](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L25)

```text
order_ab = turn(b, turn(a, a))
```

## 13 · `braid`

Pass an ordered pair (a,x) to (T_a(x),a), or apply a specified sequence of adjacent passages. Admission and order are extra inputs.

Runtime rule verbatim, including its stated scope claims

~~~text
R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).
~~~

Signature in metadata  `braid(a: Profile, x: Profile) -> (Profile, Profile)`

Local charge **0** · Declared anchor `ObeliskFundamental.crossing_preserves` · [Executed example, line 12](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L12)

```text
reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])
```

## 14 · `produce`

Return x XOR y on positive comparison and the zero profile otherwise. This is generally lossy.

Runtime rule verbatim, including its stated scope claims

~~~text
F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.
~~~

Signature in metadata  `produce(x: Profile, y: Profile) -> Profile`

Local charge **0** · Declared anchor `Gate.produce` · [Executed example, line 16](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L16)

```text
q_prod      = produce(a, b)
```

## 15 · `witness`

Evaluate the stated shared-port commutator test. In the supported incidence setting a vanishing second witness detects attachment. The general converse needs nondegeneracy.

Runtime rule verbatim, including its stated scope claims

~~~text
Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).
~~~

Signature in metadata  `witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>`

Local charge **0** · Declared anchor `ObeliskUnified.commring_witness_shared_port_discriminant` · [Executed example, line 20](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L20)

```text
w_star = witness(e_cs, e_ac, e_cb)
```

## 16 · `compose`

Join compatible lines across a common end, eliminating that end. A mismatch or collapsed outer ends can refuse the operation.

Runtime rule verbatim, including its stated scope claims

~~~text
Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.
~~~

Signature in metadata  `compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>`

Local charge **1** · Declared anchor `ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port` · [Executed example, line 24](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L24)

```text
line e_ab = compose(e_ac, e_cb)
```

## 17 · `compile`

Refine cases into the coarsest reusable quotient that preserves the declared observation and permitted future actions including refusals.

Runtime rule verbatim, including its stated scope claims

~~~text
Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.
~~~

Signature in metadata  `compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine`

Local charge **0** · Declared anchor `Cut.future_covers / ObeliskUnified.zero_record_reversible_iff` · [Executed example, line 18](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L18)

```text
q_turn_a = compile(profiles, v_both, [turn(A)])
```

## 18 · `enact`

Apply the specified signed-word multiplication, dual, inverse or sign extraction. Extract a relative sign only after dividing out the chosen representative.

Runtime rule verbatim, including its stated scope claims

~~~text
Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.
~~~

Signature in metadata  `enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>`

Local charge **0** · Declared anchor `ObeliskDictionary.SignedWord.dual` · [Executed example, line 21](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21)

```text
word w_j2      = enact(w_j, w_j)
```

## 19 · `covers`

Test whether equal supplied readings imply equal target answers. A collision refutes it. A decoder exists on attained records if it passes.

Runtime rule verbatim, including its stated scope claims

~~~text
Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).
~~~

Signature in metadata  `covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>`

Local charge **0** · Declared anchor `ObeliskDictionary.evalCovers_sound_complete` · [Executed example, line 32](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32)

```text
prove covers(read_a, which_item)
```

## 20 · `force`

Inspect all cases with a given record. Return infeasible, forced false, forced true or free with witnesses. A resource limit is a separate status.

Runtime rule verbatim, including its stated scope claims

~~~text
Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).
~~~

Signature in metadata  `force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal`

Local charge **0** · Declared anchor `ObeliskDictionary.evalForce_infeasible_iff` · [Executed example, line 34](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L34)

```text
prove force(read_a, 1, which_item, 1)
```

## 21 · `switch`

Permit the off branch unconditionally and the on branch only for a satisfying assignment. Unsatisfiability forces the switch off.

Runtime rule verbatim, including its stated scope claims

~~~text
Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).
~~~

Signature in metadata  `switch(n_vars: Nat, clauses_3cnf) -> ForceVal`

Local charge **0** · Declared anchor `Inevitable.inevitable / ObeliskDictionary.evalSwitch` · [Executed example, line 35](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L35)

```text
prove switch(1, [[1, 1, 1], [-1, -1, -1]])
```

## 22 · `perp`

Form the relation of case pairs indistinguishable by all listed reads. The finite proof goal asks whether that relation has no distinct pair.

Runtime rule verbatim, including its stated scope claims

~~~text
Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.
~~~

Signature in metadata  `perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>`

Local charge **0** · Declared anchor `Perp.hidden / Perp.double_perp` · [Executed example, line 50](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L50)

```text
prove perp([r_a, r_b])
```

## 23 · `cancel`

Check a nonempty even set of cases on which every supplied read has zero XOR. Odd target parity there obstructs free affine synthesis.

Runtime rule verbatim, including its stated scope claims

~~~text
Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.
~~~

Signature in metadata  `cancel(W: [Fin N -> Bool]) -> Vec<u64>`

Local charge **0** · Declared anchor `Foundations.D / ObeliskFundamental.four_case_charge_bridge` · [Executed example, line 11](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L11)

```text
prove cancel([x2, y2], [0, 1, 2, 3])
```

## 24 · `derive`

Synthesize a folded Boolean formula for a target from supplied reads, or exhibit an indistinguishable pair with different targets.

Runtime rule verbatim, including its stated scope claims

~~~text
Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.
~~~

Signature in metadata  `derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>`

Local charge **0** · Declared anchor `ObeliskDictionary.deriveFormula_sound_complete` · [Executed example, line 52](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L52)

```text
prove derive([r_a, r_b], v_both)
```

## 25 · `reuse`

Test whether the current record determines permission and the next record for each admitted action, including consistent refusal.

Runtime rule verbatim, including its stated scope claims

~~~text
Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.
~~~

Signature in metadata  `reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal`

Local charge **0** · Declared anchor `Cut.reuse_iff` · [Executed example, line 23](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L23)

```text
refute reuse(profiles, v_both, [turn(A)])
```

## 26 · `reversible`

Check preservation of the view and forward and backward consistency of the quotient under the specified actions. Counting classes alone is insufficient.

Runtime rule verbatim, including its stated scope claims

~~~text
Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).
~~~

Signature in metadata  `reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal`

Local charge **0** · Declared anchor `ObeliskUnified.zero_record_reversible_iff` · [Executed example, line 27](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L27)

```text
refute reversible(profiles, q_prod_a, r_b, [produce(A)])
```

## 27 · `build`

Test whether all target readings can be built together with at most the stated number of shared AND gates over an affine bank.

Runtime rule verbatim, including its stated scope claims

~~~text
Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.
~~~

Signature in metadata  `build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal`

Local charge **0** · Declared anchor `Recursive.Build / PanelCost.cost` · [Executed example, line 13](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L13)

```text
refute build([x2, y2], [xy2], 0)
```

## 28 · `encode`

Test whether a panel of bounded width and formation cost suffices to recover a target with an uncharged final decoder.

Runtime rule verbatim, including its stated scope claims

~~~text
Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).
~~~

Signature in metadata  `encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal`

Local charge **0** · Declared anchor `PanelCost.threshold / PanelCost.one` · [Executed example, line 30](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L30)

```text
prove encode([bx, by_w, bz], xyz, 3, 0)
```

## 29 · `decide`

Run a specified deterministic machine under the declared bound on supplied tests. An all-input claim requires a separate uniform proof.

Runtime rule verbatim, including its stated scope claims

~~~text
Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).
~~~

Signature in metadata  `decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec`

Local charge **0** · Declared anchor `Asymptotic.Exhausts` · [Executed example, line 48](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L48)

```text
prove decide(3, [0, 1, 0], parity_rules, [2, 1], [["", 1], ["1", 0], ["11", 1], ["101", 1], ["111", 0]])
```

## 30 · `perp_inf`

Express eventual agreement on a sequence of opposed pairs. The executable handles specific presentations and diagonal controls, not arbitrary infinity.

Runtime rule verbatim, including its stated scope claims

~~~text
q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.
~~~

Signature in metadata  `perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness`

Local charge **0** · Declared anchor `Asymptotic.closure / PanelEntropy` · [Executed example, line 49](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49)

```text
prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)
```

## 31 · `prove`

Request the positive judgment. Interpreter success and a verified Lean certificate are separate evidence.

Runtime rule verbatim, including its stated scope claims

~~~text
Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.
~~~

Signature in metadata  `prove(goal, cert) -> Verdict`

Local charge **0** · Declared anchor `ObeliskDictionary.DictWord.prove` · [Executed example, line 32](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32)

```text
prove covers(read_a, which_item)
```

## 32 · `refute`

Request the negative judgment. Losing a search budget does not establish a negative judgment.

Runtime rule verbatim, including its stated scope claims

~~~text
Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.
~~~

Signature in metadata  `refute(goal, cert) -> Verdict`

Local charge **0** · Declared anchor `ObeliskDictionary.DictWord.refute` · [Executed example, line 33](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L33)

```text
refute covers(silent_read, which_item)
```

# Standard complexity · 20 catalog groups

The [Lean implementation](../fundamental-9d56c052/lean/StandardComplexity.lean) and the dictionary have different scopes. These are definitions and use limits. Catalog entries do not confer a proof on this experiment.

## 1 · DTM

A uniform deterministic transition machine with finite description, input, witness and work tapes.

Catalog anchor  `ObeliskStandardComplexity.DTM / countable_DTM`

## 2 · DTIME(t(n))

DTIME bounds deterministic steps as a function of input length for one machine on all inputs.

Catalog anchor  `ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE`

## 3 · NTIME(t(n))

NTIME permits nondeterminism. The local file uses a witness-verification formulation.

Catalog anchor  `ObeliskStandardComplexity.NTIME`

## 4 · DSPACE(s(n)) / NSPACE(s(n))

DSPACE bounds work cells. NSPACE is the nondeterministic version. Only DSPACE was found as a named declaration here.

Catalog anchor  `ObeliskStandardComplexity.DSPACE`

## 5 · L / NL

L and NL use logarithmic work space with deterministic and nondeterministic control respectively. Only ClassL was found here.

Catalog anchor  `ObeliskStandardComplexity.ClassL`

## 6 · P

One deterministic machine and one polynomial bound apply to all inputs of the language.

Catalog anchor  `ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator`

## 7 · NP

A polynomial-time verifier accepts some polynomially bounded witness exactly on yes instances. The local halting quantifier restricts to bounded witnesses.

Catalog anchor  `ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq`

## 8 · coNP

Complements of NP languages.

Catalog anchor  `ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable`

## 9 · PSPACE

Deterministic polynomial work space.

Catalog anchor  `ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE`

## 10 · EXP (EXPTIME)

Deterministic time bounded by two to a polynomial in input length.

Catalog anchor  `ObeliskStandardComplexity.ClassEXP`

## 11 · PH (Polynomial Hierarchy)

The union of levels with a fixed number of alternating blocks of polynomially bounded quantifiers and a polynomial-time predicate. Catalog mention is not a Lean implementation.

Catalog anchor  `ObeliskStandardComplexity (alternating bounded verifier hierarchy)`

## 12 · FP, Karp (<=_m^p) & Cook (<=_T^p)

FP requires an algorithm computing an output in polynomial time. Karp uses a single membership-preserving map. Cook allows polynomial-time oracle queries. Local InFP states a length bound and P pullback property. It does not directly present an output machine.

Catalog anchor  `ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP`

## 13 · NP-hard & NP-complete

Hardness quantifies over reductions from every NP language. Completeness adds membership. State the reduction model.

Catalog anchor  `ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero`

## 14 · BPP / RP / coRP / ZPP

Randomized polynomial time with two-sided bounded error, one-sided errors of opposite types, or zero error with expected polynomial time. Local ClassBPP alone does not define all four.

Catalog anchor  `ObeliskStandardComplexity.ClassBPP`

## 15 · #P

Count accepting witnesses or computation paths under an explicit convention. Counting sampled rules here is a finite enumeration.

Catalog anchor  `ObeliskStandardComplexity.SharpP`

## 16 · BQP

Bounded-error uniform quantum polynomial time. A QASM file or a finite operator identity does not establish it.

Catalog anchor  `ObeliskV6 (Clifford / Kraus / C76 quantum channel models)`

## 17 · SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly

Size and depth concern circuit families. NC uses polylogarithmic depth and bounded fan-in, AC0 constant depth and unbounded Boolean fan-in. P/poly permits polynomial advice by length.

Catalog anchor  `ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible`

## 18 · MC / c_and(f) (Multiplicative Complexity)

Multiplicative complexity counts shared binary AND gates over an affine bank with constants. It depends on encoding and domain. A formula tree can overpay.

Catalog anchor  `PanelCost.andCost / PanelCost.one`

## 19 · D^->(f) & J_w(f) (Communication & Panel Formation)

One-way zero-error communication fixes who sees what and counts message bits. J_w charges Boolean panel formation at width w with free decoding. They need not agree.

Catalog anchor  `PanelCost.J / PanelCost.threshold`

## 20 · Myhill-Nerode & Bennett Reversible State Complexity

Nerode equivalence identifies identical permitted futures. Reversible implementation additionally requires recoverable predecessor classes or other resources.

Catalog anchor  `ObeliskUnified.zero_record_reversible_iff / Cut.future_covers`

