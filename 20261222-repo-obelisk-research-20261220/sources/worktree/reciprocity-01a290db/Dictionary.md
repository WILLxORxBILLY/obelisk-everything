# Dictionary and resource concordance

Binary SHA-256 `70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f`

The [dictionary receipt](audit/dict.json) supplies the signatures, charges, descriptions and anchor names below. Examples point to actual parsed uses. Paths under fundamental are the five language conformance examples. An anchor is a reference supplied by the dictionary. The [run map](audit/run-map.json) reports two byte-identical runs of each source. This table establishes usage, not a theorem that two models share a carrier.

|Word|Signature and a use|Cost|Dictionary semantics|Lean anchor|
|---|---|---:|---|---|
|`model`|[`model(name, ports, cases, laws) -> ModelScope`](obl/BellChoice.obl#L3)|0|Binds isolated namespace (P, X, laws); zero cross-model coercion without explicit morphism.|`ObeliskDictionary.DictWord.model`|
|`port`|[`port(id) -> PortId  &#124;  port(u: Rat, v: Rat) -> Port<Rat>`](obl/Contact.obl#L4)|0|Tier-0 opaque boundary atom (DecidableEq, zero Euclidean metric); algebraic reading checks (u,v) != (0,0) on Gamma_0.|`Obelisk.ExteriorField.Port / ObeliskDictionary.PortId`|
|`line`|[`line(p: PortId, q: PortId) -> Result<LineVal, IdleCollapse>`](obl/Lines.obl#L7)|0|State exists iff active differential runs across >= 2 distinct ends (p != q, l2 = -l1 != 0, sq > 0); p == q returns Err(IdleCollapse).|`ObeliskUnified.state_exists_iff_active_two_ends / ObeliskDictionary.mkLine`|
|`case`|[`case([x_0, ..., x_{N-1}]) -> Domain<N>`](obl/BellChoice.obl#L4)|0|Fixes finite canonically ordered realization sequence X = [x_0..x_{N-1}] so all witnesses and collisions select least index.|`ObeliskDictionary.DictWord.case_`|
|`word`|[`word(tokens in {I,X,Z,J,Y,i}) -> SignedWord<n>`](obl/Signed.obl#L7)|0|Reduces string confluently to (x, z, p) = i^p X^x Z^z in F_2^n x F_2^n x Z_4 via (x,z,p)*(u,v,q) = (x^u, z^v, (p+q+2<z,u>) mod 4).|`ObeliskDictionary.SignedWord.mul`|
|`bit`|[`bit(b: Bool) -> Formula<k>`](obl/Signed.obl#L27)|0|eval(bit(b), rho) = b for every case valuation rho.|`ObeliskDictionary.Formula.bit`|
|`read`|[`read(i: Fin k) -> Formula<k>`](obl/BellChoice.obl#L6)|0|eval(read(i), rho) = rho[i] at the current aligned case snapshot.|`ObeliskDictionary.Formula.read`|
|`compare`|[`compare(u, v) -> BitVal`](obl/Contact.obl#L5)|0|Evaluates symmetric zero-diagonal D(u,v) on atoms and bilinear B(s,t) = m(s)^T D m(t) mod 2 on profiles.|`ObeliskFundamental.B`|
|`other`|[`other(a: Formula<k>, b: Formula<k>) -> Formula<k>`](obl/BellChoice.obl#L12)|0|eval(other(a,b), rho) = eval(a,rho) XOR eval(b,rho); unique associative self- erasing disagreement ([b,[b,x]] = x).|`ObeliskDictionary.Formula.other / Cut.Query.other`|
|`change`|[`change(a: Formula<k>, b: Formula<k>) -> Formula<k>`](obl/BellChoice.obl#L15)|1|eval(change(a,b), rho) = eval(a,rho) AND eval(b,rho); paid signed crossing = 4-mark meridian rewiring failure.|`ObeliskDictionary.Formula.change / ObeliskUnified.four_mark_rewiring_failure_iff_and`|
|`branch`|[`branch(r: Fin k, yes: Formula<k>, no: Formula<k>) -> Formula<k>`](obl/Signed.obl#L27)|1|Canonical folded other(no, change(read(r), other(yes, no))); folds identical branches (yes == no -> yes) deterministically.|`ObeliskDictionary.Formula.normBranch`|
|`turn`|[`turn(a: Profile, x: Profile) -> Profile`](obl/Contact.obl#L27)|0|T_a(x) = x XOR (B(a,x) * a); unique nonidentity B-automorphism fixing a^perp (order 2).|`ObeliskFundamental.turn`|
|`braid`|[`braid(a: Profile, x: Profile) -> (Profile, Profile)`](obl/Passage.obl#L14)|0|R(a, x) = (T_a(x), a); unique effect-preserving passage T_a T_x = T_y T_a (generates Q_8 on 3 ordered active places).|`ObeliskFundamental.crossing_preserves`|
|`produce`|[`produce(x: Profile, y: Profile) -> Profile`](obl/Substrate.obl#L41)|0|F(x, y) = if B(x,y) == 1 then x XOR y else 0; unique productive Sp(2m,F_2)-equivariant rule satisfying Jacobi cyclic cancellation.|`Gate.produce`|
|`witness`|[`witness(C: TL<R>, A: TL<R>, B: TL<R>) -> WitnessVal<R>`](obl/Lines.obl#L23)|0|Computes N = [A,B] and [C,N]; over any CommRing, sq([C,[el<p,q>,el<q,s>]]) = 64*[p,s]^2*form(C,q)^2 >= 0 (= 0 iff C attaches to shared port q).|`ObeliskUnified.commring_witness_shared_port_discriminant`|
|`compose`|[`compose(E_pq: LineVal, E_qr: LineVal) -> Result<LineVal, BorelOrPortErr>`](obl/Lines.obl#L11)|1|Eliminates shared port q to form E_pr (p != r) via quadratic compilation 2[p,r]*form(p,q)*form(q,r) = cross(p,q)(q,r)*form(p,r); rejects if p == r.|`ObeliskUnified.quadratic_port_compilation / borel_comm_preserves_port`|
|`compile`|[`compile(view: X -> Out, transforms: [X -> X]) -> QuotientMachine`](obl/Substrate.obl#L20)|0|Deterministic partition refinement to minimal Nerode congruence F (classes numbered 0..K-1 by first case index); zero archival Memory/Record.|`Cut.future_covers / ObeliskUnified.zero_record_reversible_iff`|
|`enact`|[`enact(word: SignedWord<n>, target: SignedWord<n> &#124; Dual) -> SignedWord<n>`](obl/Signed.obl#L9)|0|Applies L*W*R or swap dual(x,z,p) = (z,x,(p+2<x,z>) mod 4) deterministically across shared boundary ports.|`ObeliskDictionary.SignedWord.dual`|
|`covers`|[`covers(W: Fin N -> R, q: Fin N -> Z) -> CoversVal<N, R, Z>`](obl/Complete.obl#L33)|0|Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).|`ObeliskDictionary.evalCovers_sound_complete`|
|`force`|[`force(W: Fin N -> R, w: R, q: Fin N -> Bool) -> ForceVal`](obl/BellChoice.obl#L18)|0|Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible &#124; ForcedFalse(i_0) &#124; ForcedTrue(j_0) &#124; Free(i_0, j_0).|`ObeliskDictionary.evalForce_infeasible_iff`|
|`switch`|[`switch(n_vars: Nat, clauses_3cnf) -> ForceVal`](obl/Uniform.obl#L18)|0|Evaluates Extend(F, s) <-> (s == false &#124;&#124; SAT(F)); returns ForcedFalse(0) iff UNSAT(F), or Free(0, least_sat_mask) iff SAT(F).|`Inevitable.inevitable / ObeliskDictionary.evalSwitch`|
|`perp`|[`perp(S: [Fin N -> Bool]) -> Vec<(usize, usize)>`](obl/Substrate.obl#L46)|0|Computes hidden twin relation S^perp = {(i, j) : i < j and forall s in S, s(i) == s(j)} and bidual closure S^{perp perp}.|`Perp.hidden / Perp.double_perp`|
|`cancel`|[`cancel(W: [Fin N -> Bool]) -> Vec<u64>`](obl/Force.obl#L32)|0|Computes D(W) = {S subseteq X : &#124;S&#124; even >= 2, XOR_{s in S} q(s) == 0 forall q in W}; &#124;S&#124;=2 are collisions, &#124;S&#124;=4 induce chi; crossing filters B_S(p,q)==0.|`Foundations.D / ObeliskFundamental.four_case_charge_bridge`|
|`derive`|[`derive(reads: Fin N -> Fin k -> Bool, target: Fin N -> Bool) -> Result<Formula<k>, (usize, usize)>`](obl/Force.obl#L29)|0|Constructive proof_or_collision: synthesizes canonical constant-folded Formula<k> when covers(reads, target) holds, else returns least twin (i, j) in S^perp.|`ObeliskDictionary.deriveFormula_sound_complete`|
|`reuse`|[`reuse(W: X -> R, step: X x A -> Option<X>) -> CoversVal`](obl/Lines.obl#L36)|0|Reduces congruence + refusal visibility to Covers((W(x), a), map(W, step(x, a))) across all pairs.|`Cut.reuse_iff`|
|`reversible`|[`reversible(W: X -> R, view: X -> Out, transforms: [X -> X]) -> ReversibleVal`](obl/Substrate.obl#L26)|0|Verifies two-sided congruence E subseteq W subseteq F: Covers(W, view) and W(x)==W(y) <-> W(f(x))==W(f(y)) (refutes state-count-only shortcuts).|`ObeliskUnified.zero_record_reversible_iff`|
|`build`|[`build(bank_V: [TruthMask], targets_T: [TruthMask], budget_k: Nat) -> BuildVal`](obl/Distinctions.obl#L28)|0|Build(0,V,T) <-> T subseteq Aff(V); Build(k+1,V,T) <-> exists canonical (a,b) in Aff(V)^2 with Build(k, V U {a & b}, T) sharing wires across all outputs.|`Recursive.Build / PanelCost.cost`|
|`encode`|[`encode(bank_V: [TruthMask], target_f: TruthMask, width_w: Nat, budget_k: Nat) -> EncodeVal`](obl/Force.obl#L38)|0|Computes J_w(f) = min { k : exists Q of width <= w with Build(k,V,Q) and Covers(Q,f) }; J_1(f) = c_and(f) and E(s,w) == 1 <-> s < J_w(f).|`PanelCost.threshold / PanelCost.one`|
|`decide`|[`decide(L: Language, clock_t: Nat -> Nat) -> UniformSpec`](obl/Uniform.obl#L15)|0|Standard Cook-Karp uniform complexity: one deterministic algorithm decides x in L within t(&#124;x&#124;) steps (anchoring P, NP witness verifier V(x,w), coNP).|`Asymptotic.Exhausts`|
|`perp_inf`|[`perp_inf(q: Question, d: Nat -> (X, X)) -> EventualBlindness`](obl/Uniform.obl#L16)|0|q perp_inf d <-> exists N_q, forall n >= N_q, q(x_n) == q(y_n); countably exhaustible P satisfies P = P^{perp_inf perp_inf}, and P = NP <-> exists n, E_n == 0.|`Asymptotic.closure / PanelEntropy`|
|`prove`|[`prove(goal, cert) -> Verdict`](obl/BellChoice.obl#L18)|0|Emits standalone Lean 4.36.0 theorem importing ForceDictionary/UnifiedDots and checks exit 0 with zero sorryAx/custom axioms + SHA-256 receipt.|`ObeliskDictionary.DictWord.prove`|
|`refute`|[`refute(goal, cert) -> Verdict`](obl/BellChoice.obl#L21)|0|Certifies negation via canonical least collision, empty-fibre infeasibility, Borel trap, backward collision, or shared-lift rank obstruction.|`ObeliskDictionary.DictWord.refute`|

## Standard complexity catalog

Entries give the resource definitions from the installed dictionary. Only the finite results scoped in the report are applied. The parity machine is a conformance test. Class or asymptotic claims do not follow from replay.

|Entry|Resource model|Reference|
|---|---|---|
|DTM|Time T_M(x) = halting step count; Space S_M(x) = max distinct work-tape cell index visited.|ObeliskStandardComplexity.DTM / countable_DTM|
|DTIME(t(n))|Worst-case deterministic step count across all inputs of length n.|ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE|
|NTIME(t(n))|Worst-case nondeterministic branch length / witness verification steps.|ObeliskStandardComplexity.NTIME|
|DSPACE(s(n)) / NSPACE(s(n))|Peak work-tape cells visited prior to halting (Savitch: NSPACE(s) subseteq DSPACE(s^2) for s >= log n).|ObeliskStandardComplexity.DSPACE|
|L / NL|O(log n) mutable work-tape bits (constant number of O(log n)-bit pointers into read-only input).|ObeliskStandardComplexity.ClassL|
|P|Uniform deterministic polynomial time across all input lengths.|ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator|
|NP|Polynomial certificate length + uniform deterministic polynomial verification time.|ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq|
|coNP|Universal inevitability over all polynomial-length completions.|ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable|
|PSPACE|Polynomial mutable work-tape cells, unbounded polynomial/exponential step count (P subseteq NP U coNP subseteq PSPACE).|ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE|
|EXP (EXPTIME)|2^{n^{O(1)}} deterministic steps.|ObeliskStandardComplexity.ClassEXP|
|PH (Polynomial Hierarchy)|Constant number i of alternating bounded polynomial existential/universal witness quantifiers.|ObeliskStandardComplexity (alternating bounded verifier hierarchy)|
|FP, Karp (<=_m^p) & Cook (<=_T^p)|Uniform deterministic polynomial-time transformation / oracle query reduction.|ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP|
|NP-hard & NP-complete|Polynomial-time many-one universality for all NP witness-search decision problems.|ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero|
|BPP / RP / coRP / ZPP|Polynomial time + polynomial uniform random coin bits with constant >= 2/3 correctness margin.|ObeliskStandardComplexity.ClassBPP|
|#P|Exact witness cardinality over polynomial-length fibres.|ObeliskStandardComplexity.SharpP|
|BQP|Uniform polynomial quantum gate count (P subseteq BPP subseteq BQP subseteq PSPACE).|ObeliskV6 (Clifford / Kraus / C76 quantum channel models)|
|SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly|Per-length DAG gate count / depth (NC^i: poly size, O(log^i n) fan-in-2 depth; AC^0: poly size, O(1) unbounded-fan-in depth).|ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible|
|MC / c_and(f) (Multiplicative Complexity)|Non-affine F_2 multiplications (paid Obelisk change crossings) at fixed input dimension n.|PanelCost.andCost / PanelCost.one|
|D^->(f) & J_w(f) (Communication & Panel Formation)|Channel bit width w vs. shared paid change gates s required to form a sufficient w-bit panel (free final decoder).|PanelCost.J / PanelCost.threshold|
|Myhill-Nerode & Bennett Reversible State Complexity|Reachable future-equivalence classes F vs. two-sided reversible congruence E subseteq W subseteq F.|ObeliskUnified.zero_record_reversible_iff / Cut.future_covers|
