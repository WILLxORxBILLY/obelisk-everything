# Candidate dictionary · exact source table

[Source](../fundamental-9d56c052/DICTIONARY.md#L111) · [Rust](../fundamental-9d56c052/rust/src/dictionary.rs) · [Lean](../fundamental-9d56c052/lean/ForceDictionary.lean)

These signatures describe the candidate dictionary. They are not a parser grammar. Use the linked runs for surface syntax. In particular the dictionary gives turn zero cost as a profile operation. A Boolean implementation with a variable guard can incur change cost.

| # | Token | Static Type Signature | Deterministic Operational Rule | Canonical Output / Error Value | Paid `change` Cost |
|---:|---|---|---|---|---:|
| **01** | `model` | `model(name, P, X, laws) → ModelScope` | Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts. | `ModelScope` | `0` |
| **02** | `port` | `port(id) → PortId` \| `port(u,v) → Port<R>` | Allocates metric-free boundary atom (`DecidableEq`) or ring direction `(u,v) ≠ (0,0)` on $\Gamma_0$. | `PortId(Nat)` \| `Port<R>` | `0` |
| **03** | `line` | `line(p, q) → Result<LineVal, NoIdleState>` | Checks `p ≠ q` (`[p,q] ≠ 0`, `sq > 0`, $\lambda_2 = -\lambda_1 \neq 0$); rejects 1-end idle collapse `p == q`. | `LineVal { p, q }` \| `Err(NoIdleState)` | `0` |
| **04** | `case` | `case([x_0, ..., x_{N-1}]) → Domain<N>` | Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients. | `Domain(Fin N)` | `0` |
| **05** | `word` | `word(str) → SignedWordVal<n>` | Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`. | `SignedWordVal<n>` | `0` |
| **06** | `bit` | `bit(b : Bool) → Formula<k>` | Constant leaf: `eval(bit(b), ρ) = b`. | `Formula::Bit(b)` | `0` |
| **07** | `read` | `read(i : Fin k) → Formula<k>` | Aligned snapshot read: `eval(read(i), ρ) = ρ[i]`. | `Formula::Read(i)` | `0` |
| **08** | `compare` | `compare(u, v) → BitVal` | Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles. | `BitVal` (`0` silent, `1` active) | `0` |
| **09** | `other` | `other(φ, ψ) → Formula<k>` | Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling (`[b,[b,x]] = x`). | `Formula::Other` / `BitVal` | `0` |
| **10** | `change` | `change(φ, ψ) → Formula<k>` | Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)` (= 4-mark meridian rewiring failure `x && z`). | `Formula::Change` / `BitVal` | `1` |
| **11** | `branch` | `branch(r, yes, no) → Formula<k>` | Constant-folded `other(no, change(read(r), other(yes, no)))` (`yes == no ↦ yes`). | `Formula<k>` | `1` |
| **12** | `turn` | `turn(a, x) → Profile` | Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$). | `Profile` | `0` |
| **13** | `braid` | `braid(a, x) → (Profile, Profile)` | Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places). | `(Profile, Profile)` | `0` |
| **14** | `produce` | `produce(x, y) → Profile` | Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`). | `Profile` | `0` |
| **15** | `witness` | `witness(C, A, B) → WitnessVal<R>` | Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$). | `WitnessVal { omega, sq, on_port }` | `0` |
| **16** | `compose` | `compose(E_pq, E_qr) → Result<LineVal, Err>` | Eliminates shared port $q$ via quadratic compilation (`p ≠ r`; escapes single-port Borel trap $\mathfrak{b}_q$). | `LineVal { p, r }` \| `Err` | `1` |
| **17** | `compile` | `compile(view, transforms) → QuotientVal` | Deterministic partition refinement to first-appearance minimal Nerode machine $F$ (`0` archival registers). | `QuotientVal` | `0` |
| **18** | `enact` | `enact(L, W, R \| Dual) → SignedWordVal<n>` | Evaluates $L W R$ or swap `dual(x,z,p) = (z, x, (p+2⟨x,z⟩) mod 4)` across shared boundary ports. | `SignedWordVal<n>` | `0` |
| **19** | `covers` | `covers(W, q) → CoversVal` | Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$. | `Determined` \| `Collision(i₀, j₀)` | `0` |
| **20** | `force` | `force(W, w, q) → ForceVal` | Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses. | `Infeasible \| Forced0 \| Forced1 \| Free` | `0` |
| **21** | `switch` | `switch(n_vars, clauses) → ForceVal` | 3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`. | `ForcedFalse(0)` \| `Free(0, mask)` | `0` |
| **22** | `perp` | `perp(S) → Vec<(usize, usize)>` | Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$. | Sorted twin pairs `S⊥` | `0` |
| **23** | `cancel` | `cancel(W) → Vec<Mask>` | Enumerates even-weight subsets $D(W)$ (`\|S\|=2` collisions, `\|S\|=4` $\chi$); filters $B_S(p,q)=0$ per crossing. | Sorted subset masks `D(W)` | `0` |
| **24** | `derive` | `derive(reads, q) → Result<Formula<k>, Pair>` | Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$. | `Ok(Formula<k>)` \| `Err((i₀, j₀))` | `0` |
| **25** | `reuse` | `reuse(W, step_opt) → CoversVal` | Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$. | `Determined` \| `Collision` | `0` |
| **26** | `reversible` | `reversible(W, view, transforms) → RevVal` | Verifies two-sided congruence $E \subseteq W \subseteq F$: $W(x)=W(y) \iff W(f_a(x))=W(f_a(y))$. | `BijectiveQuotient` \| `BackwardCollision` | `0` |
| **27** | `build` | `build(V, T, k) → Option<GateDAGVal>` | Shared affine-bank recursion $\operatorname{Build}(k, V, T)$ charging `1` per new product $a \wedge b$ across all outputs. | `Some(GateDAGVal)` \| `None` | `0` |
| **28** | `encode` | `encode(V, f, w, k) → Option<(usize, Panel)>` | Computes exact width-$w$ cost $J_w(f)$ ($J_1(f) = c_\wedge(f)$, $E(s,w)=1 \iff s < J_w(f)$) with free final decoder. | `Some((J_w, Panel))` \| `None` | `0` |
| **29** | `decide` | `decide(L, t) → UniformSpec` | Uniform deterministic Turing/circuit decision within $t(\|x\|)$ across all lengths (`P`, `NP` verifier, `coNP`). | `UniformSpec` | `0` |
| **30** | `perp_inf` | `perp_inf(q, d) → EventualBlindness` | Asymptotic eventual blindness $\exists N_q\;\forall n \ge N_q,\; q(x_n)=q(y_n)$ ($P = P^{\perp_\infty\perp_\infty}$, $P=NP \iff \exists m, E_m=0$). | `Threshold(N_q)` \| `Separating` | `0` |
| **31** | `prove` | `prove(goal, cert) → VerdictVal` | Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt. | `Verdict::Proved` | `0` |
| **32** | `refute` | `refute(goal, cert) → VerdictVal` | Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness. | `Verdict::Refuted \| Infeasible` | `0` |
