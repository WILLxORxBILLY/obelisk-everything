# The 32 words: all three wordings side by side

Agent-written, 2026-12-23. Copied by script from three files. Nothing is reworded.

- **A** is `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, the column "Deterministic Operational Rule".
- **B** is `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs`, the field `deterministic_rule`.
- **C** is `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt` (question, then gloss).
- **Files** is how many of the 3,271 different loose `.obl` files in this repo use the word (`checks/obl_census.py`).
- **Anchor** is the Lean name the Rust file gives. It is a claim of that file. A name that ends in `DictWord.…` is only the word itself in a list, not a theorem.

## 1. `model`

- Group: I. Sovereign Model, Port & Active 2-End State. Paid cost: 0. Files: 3271. Anchor: `ObeliskDictionary.DictWord.model`
- Signature: `model(name, ports, cases, laws) -> ModelScope`
- **A.** Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts.
- **B.** Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.
- **C.** What world are we working in? Opens the scope where names, cases and comparisons have meaning. A model about eight preparations makes claims about those preparations. Opening the file grants no permission to act.

## 2. `port`

- Group: I. Sovereign Model, Port & Active 2-End State. Paid cost: 0. Files: 303. Anchor: `Obelisk.ExteriorField.Port / ObeliskDictionary.PortId`
- Signature: `port(id) -> PortId  |  port(u: Rat, v: Rat) -> Port<Rat>`
- **A.** Allocates metric-free boundary atom (`DecidableEq`) or ring direction `(u,v) ≠ (0,0)` on $\Gamma_0$.
- **B.** Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.
- **C.** Where can things meet? Names a boundary endpoint. Two owners may refer to the same junction without becoming one owner. A coordinate port also needs a valid nonzero direction.

## 3. `line`

- Group: I. Sovereign Model, Port & Active 2-End State. Paid cost: 0. Files: 26. Anchor: `ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine`
- Signature: `line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>`
- **A.** Checks `p ≠ q` (`[p,q] ≠ 0`, `sq > 0`, $\lambda_2 = -\lambda_1 \neq 0$); rejects 1-end idle collapse `p == q`.
- **B.** State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).
- **C.** Which two ends belong together? Connects distinct endpoints. Two differently written coordinates that specify the same direction may collapse the proposed line. It can be rejected.

## 4. `case`

- Group: I. Sovereign Model, Port & Active 2-End State. Paid cost: 0. Files: 3132. Anchor: `ObeliskDictionary.DictWord.case_`
- Signature: `case([x_0, ..., x_{N-1}]) -> Domain<N>`
- **A.** Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients.
- **B.** Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.
- **C.** Which possibilities must we cover? Labels and orders the alternatives against which every column is evaluated. Reordering a single column independently can turn a true claim into a false one.

## 5. `word`

- Group: I. Sovereign Model, Port & Active 2-End State. Paid cost: 0. Files: 11. Anchor: `ObeliskDictionary.SignedWord.mul`
- Signature: `word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>`
- **A.** Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`.
- **B.** Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).
- **C.** What ordered operation, including its sign, is being represented? Stores a signed algebraic word using binary X and Z coordinates and a phase modulo four. Reversing the multiplication order can change the phase while leaving the unsigned coordinates unchanged.

## 6. `bit`

- Group: II. Force-Logic Formula Constructors. Paid cost: 0. Files: 6. Anchor: `ObeliskDictionary.Formula.bit`
- Signature: `bit(b: Bool) -> Formula<k>`
- **A.** Constant leaf: `eval(bit(b), ρ) = b`.
- **B.** eval(bit(b), rho) = b for every case valuation rho.
- **C.** Which constant do we need? Supplies a literal Boolean formula. If the service forbids a constant one, using the token cannot make that resource available.

## 7. `read`

- Group: II. Force-Logic Formula Constructors. Paid cost: 0. Files: 3181. Anchor: `ObeliskDictionary.Formula.read`
- Signature: `read(i: Fin k) -> Formula<k>`
- **A.** Aligned snapshot read: `eval(read(i), ρ) = ρ[i]`.
- **B.** eval(read(i), rho) = rho[i] at the current aligned case snapshot.
- **C.** What can this expression see? Names a column or reads a formula input by position. In a real measurement, the receipt also needs to say who observed it and on what preparation.

## 8. `compare`

- Group: II. Force-Logic Formula Constructors. Paid cost: 0. Files: 303. Anchor: `ObeliskFundamental.B`
- Signature: `compare(u, v) -> BitVal`
- **A.** Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles.
- **B.** Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.
- **C.** How do these two items relate? Declares the original comparison or evaluates the appropriate pairing. A zero can mean two distinct items are silent to each other. It never identifies their source histories.

## 9. `other`

- Group: II. Force-Logic Formula Constructors. Paid cost: 0. Files: 2471. Anchor: `ObeliskDictionary.Formula.other / Cut.Query.other`
- Signature: `other(a: Formula<k>, b: Formula<k>) -> Formula<k>`
- **A.** Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling (`[b,[b,x]] = x`).
- **B.** eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).
- **C.** Do these readings disagree? XOR gives one precisely when the two bits differ. Repeating an input cancels its value. Both source occurrences still belong in the record.

## 10. `change`

- Group: II. Force-Logic Formula Constructors. Paid cost: 1. Files: 2248. Anchor: `ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and`
- Signature: `change(a: Formula<k>, b: Formula<k>) -> Formula<k>`
- **A.** Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)` (= 4-mark meridian rewiring failure `x && z`).
- **B.** eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.
- **C.** Are both readings positive? Multiplies the bits and charges one product. This is the first operation needed to express the carry in the adder below.

## 11. `branch`

- Group: II. Force-Logic Formula Constructors. Paid cost: 1. Files: 16. Anchor: `ObeliskDictionary.Formula.normBranch`
- Signature: `branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>`
- **A.** Constant-folded `other(no, change(read(r), other(yes, no)))` (`yes == no ↦ yes`).
- **B.** Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.
- **C.** Which value should be returned? Uses a selector bit to choose a yes or no formula. Equal branches can fold away. In a live program the unselected arm cannot secretly spend a grant or perform a measurement.

## 12. `turn`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 182. Anchor: `ObeliskFundamental.turn`
- Signature: `turn(a: Profile, x: Profile) -> Profile`
- **A.** Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$).
- **B.** T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).
- **C.** How does the actor change a target? If their comparison is one, add the actor to the target. Otherwise keep the target. Repeating a turn with the same actor restores the target.

## 13. `braid`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 91. Anchor: `ObeliskFundamental.crossing_preserves`
- Signature: `braid(a: Profile, x: Profile) -> (Profile, Profile)`
- **A.** Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places).
- **B.** R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).
- **C.** How can two factors trade positions while preserving their total action? The mathematical crossing moves the actor behind the transformed target. Some calls transform an entire register. In the pilot, a silent guarded request leaves both original positions untouched.

## 14. `produce`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 36. Anchor: `Gate.produce`
- Signature: `produce(x: Profile, y: Profile) -> Profile`
- **A.** Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`).
- **B.** F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.
- **C.** What contribution does the pair generate? Return their sum on a positive pairing and the zero profile otherwise. Several inputs may produce that same zero, so undoing this result generally needs more evidence.

## 15. `witness`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 10. Anchor: `ObeliskUnified.commring_witness_shared_port_discriminant`
- Signature: `witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>`
- **A.** Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$).
- **B.** Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).
- **C.** What does this triple of lines certify? Computes a specific algebraic test involving three lines. A zero commutator alone cannot establish the claimed junction. Check endpoint incidence independently. A generic proof witness is a broader idea.

## 16. `compose`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 1. Files: 23. Anchor: `ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port`
- Signature: `compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>`
- **A.** Eliminates shared port $q$ via quadratic compilation (`p ≠ r`; escapes single-port Borel trap $\mathfrak{b}_q$).
- **B.** Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.
- **C.** Can these two lines give a new connection? Try to connect the external ends through a shared junction. Record refusal if the junction or resulting line is invalid. This operator has its own historical cost annotation.

## 17. `compile`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 110. Anchor: `Cut.future_covers / ObeliskUnified.zero_record_reversible_iff`
- Signature: `compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine`
- **A.** Deterministic partition refinement to first-appearance minimal Nerode machine $F$ (`0` archival registers).
- **B.** Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.
- **C.** What is the smallest behavioral machine for this view? Start by grouping equal observations. Separate groups whenever allowed future actions can tell their members apart. This particular operation computes a state quotient. The Rust compiler also performs many other tasks.

## 18. `enact`

- Group: III. Endogenous Sovereign Multi-End Operators. Paid cost: 0. Files: 11. Anchor: `ObeliskDictionary.SignedWord.dual`
- Signature: `enact(word: SignedWord<n>, target: SignedWord<n> | Dual) -> SignedWord<n>`
- **A.** Evaluates $L W R$ or swap `dual(x,z,p) = (z, x, (p+2⟨x,z⟩) mod 4)` across shared boundary ports.
- **B.** Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.
- **C.** How does the declared signed operation combine with its operand? Evaluates a signed word operation, including supported inverse or sign behavior. That calculation supplies no authority to contact another owner or operate a device.

## 19. `covers`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 2538. Anchor: `ObeliskDictionary.evalCovers_sound_complete`
- Signature: `covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>`
- **A.** Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$.
- **B.** Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).
- **C.** Is the retained information enough? Group equal records and look for disagreeing answers. A successful check gives a decoder. A failure gives two cases that would need different answers from the same record.

## 20. `force`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 1579. Anchor: `ObeliskDictionary.evalForce_infeasible_iff`
- Signature: `force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal`
- **A.** Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses.
- **B.** Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).
- **C.** Given this reading, what has to be true? Restrict attention to matching rows. The target may be fixed at zero, fixed at one, free, or have no matching case. The fourth argument in a judgment requests a particular bit.

## 21. `switch`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 7. Anchor: `Inevitable.inevitable / ObeliskDictionary.evalSwitch`
- Signature: `switch(n_vars: Nat, clauses_3cnf) -> ForceVal`
- **A.** 3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`.
- **B.** Evaluates Extend(F, s) <-> (s == false || SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).
- **C.** Could this Boolean constraint system ever turn the switch on? The specialized test admits off unconditionally. On requires a satisfying assignment for the supplied three-literal clauses. Enumeration distinguishes forced off from free.

## 22. `perp`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 28. Anchor: `Perp.hidden / Perp.double_perp`
- Signature: `perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>`
- **A.** Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$.
- **B.** Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.
- **C.** Where is every available probe blind? Find pairs of different rows that agree on all supplied readings. Each pair gives a test that any proposed recoverable answer has to pass.

## 23. `cancel`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 34. Anchor: `Foundations.D / ObeliskFundamental.four_case_charge_bridge`
- Signature: `cancel(W: [Fin N -> Bool]) -> Vec<u64>`
- **A.** Enumerates even-weight subsets $D(W)$ (`\|S\|=2` collisions, `\|S\|=4` $\chi$); filters $B_S(p,q)=0$ per crossing.
- **B.** Computes D(W) = {S subseteq X : |S| even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; |S|=2 are collisions, |S|=4 induce chi; crossing filters B_S(p,q)==0.
- **C.** Can many rows expose a linear obstruction together? Find an even set of rows on which every supplied reading has even parity. A target with odd parity on those rows cannot come from XOR and constants alone. A nonlinear construction may still work.

## 24. `derive`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 214. Anchor: `ObeliskDictionary.deriveFormula_sound_complete`
- Signature: `derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>`
- **A.** Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$.
- **B.** Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.
- **C.** Can we actually write a formula for the answer? Construct a decoder for the target from the supplied readings or show a separating collision. This finite construction can use the candidate’s declared constants. The cheapest circuit is a separate question.

## 25. `reuse`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 48. Anchor: `Cut.reuse_iff`
- Signature: `reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal`
- **A.** Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$.
- **B.** Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.
- **C.** Will the record still work after the next action? Equal current records must agree about permission and lead to equal next records on an admitted action. Otherwise today’s compression destroys tomorrow’s update.

## 26. `reversible`

- Group: IV. Force-Logic Judgments. Paid cost: 0. Files: 24. Anchor: `ObeliskUnified.zero_record_reversible_iff`
- Signature: `reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal`
- **A.** Verifies two-sided congruence $E \subseteq W \subseteq F$: $W(x)=W(y) \iff W(f_a(x))=W(f_a(y))$.
- **B.** Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).
- **C.** Does the retained machine preserve distinctions both ways? Check the required view and test that agreement before each named transition is equivalent to agreement afterward. A count of states alone cannot establish this.

## 27. `build`

- Group: V. Shared Formation Cost & Standard Complexity. Paid cost: 0. Files: 102. Anchor: `Recursive.Build / PanelCost.cost`
- Signature: `build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal`
- **A.** Shared affine-bank recursion $\operatorname{Build}(k, V, T)$ charging `1` per new product $a \wedge b$ across all outputs.
- **B.** Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.
- **C.** Can all requested outputs be constructed within the product budget? Search for a shared circuit. One paid intermediate can feed several outputs. An exact failed search at a fixed budget rules out that budget in the declared model.

## 28. `encode`

- Group: V. Shared Formation Cost & Standard Complexity. Paid cost: 0. Files: 14. Anchor: `PanelCost.threshold / PanelCost.one`
- Signature: `encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal`
- **A.** Computes exact width-$w$ cost $J_w(f)$ ($J_1(f) = c_\wedge(f)$, $E(s,w)=1 \iff s < J_w(f)$) with free final decoder.
- **B.** Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).
- **C.** Can a narrow enough record still answer the target within budget? Constrain the number of retained columns as well as the allowed products. A known historical exporter problem can change those parameters. Bind the actual width and budget before accepting a certificate.

## 29. `decide`

- Group: V. Shared Formation Cost & Standard Complexity. Paid cost: 0. Files: 6. Anchor: `Asymptotic.Exhausts`
- Signature: `decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec`
- **A.** Uniform deterministic Turing/circuit decision within $t(\|x\|)$ across all lengths (`P`, `NP` verifier, `coNP`).
- **B.** Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(|x|) steps (anchoring P, NP witness verifier V(x,w), coNP).
- **C.** What does this clocked machine answer on these inputs? Run the supplied machine under its clock on the test words. A dedicated recognized parity path has its own scope. A passing sample gives no universal decision theorem.

## 30. `perp_inf`

- Group: V. Shared Formation Cost & Standard Complexity. Paid cost: 0. Files: 4. Anchor: `Asymptotic.closure / PanelEntropy`
- Signature: `perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness`
- **A.** Asymptotic eventual blindness $\exists N_q\;\forall n \ge N_q,\; q(x_n)=q(y_n)$ ($P = P^{\perp_\infty\perp_\infty}$, $P=NP \iff \exists m, E_m=0$).
- **B.** q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.
- **C.** Does blindness persist farther along a sequence? The candidate can inspect a finite tail of supplied pairs or construct a designated prefix. An infinite claim still requires a proof covering every remaining index.

## 31. `prove`

- Group: VI. Kernel Verification & Certificate Directives. Paid cost: 0. Files: 2855. Anchor: `ObeliskDictionary.DictWord.prove`
- Signature: `prove(goal, cert) -> Verdict`
- **A.** Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt.
- **B.** Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.
- **C.** Should this proposition hold? Declare that the checker is expected to establish the positive judgment. A successful native evaluation and a separately kernel-checked theorem have different evidence records.

## 32. `refute`

- Group: VI. Kernel Verification & Certificate Directives. Paid cost: 0. Files: 1662. Anchor: `ObeliskDictionary.DictWord.refute`
- Signature: `refute(goal, cert) -> Verdict`
- **A.** Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness.
- **B.** Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.
- **C.** Should this proposition fail? Request the negative judgment. A successful refutation is a positive research result. Preserve the exact counterexample or obstruction. Running out of time proves neither side.
