# Obelisk Computationally Deterministic Semantic Dictionary

> [!IMPORTANT]
> **Executable Kernel Backing (`0` `Classical.choice`, `0` `sorry`, `0` floats, `0` storage primitives):**
> Every value domain, normal form, Force-Logic operator, and reserved keyword in this dictionary is implemented as a **total, computable, deterministic pure function** and verified in both:
> - **Lean 4.36.0 Kernel:** [ForceDictionary.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean) (**zero `Classical.choice`** in [ForceDictionary.log](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.log)), [StandardComplexity.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/StandardComplexity.lean) (multi-tape Turing machines, `P`, `NP`, `coNP`, `PSPACE`, `EXP`, `BPP`, `#P`, `P/poly`, `FP`, Karp `≤ₘᵖ`, `NPComplete`, closing [minimum-recovery/asymptotic/README.md](file:///Users/will/Developer/obelisk-v6-wt/minimum-recovery/asymptotic/README.md#L35) inside the Lean kernel), and [UnifiedDots.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/UnifiedDots.lean) (20 metric-free & multi-end bridge theorems).
> - **Rust Reference Evaluator:** [dictionary.rs](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs) (`obelisk-lang dict` and `obelisk-lang force`, enforced by double-execution replay equality and SHA-256 receipts).

---

## 1. Why Semantics Is 100% Computationally Deterministic

Six structural invariants eliminate every source of semantic ambiguity, non-constructivity, and representation drift:

1. **Exact Ring & Field Arithmetic Only:** Every numerical calculation runs over $\mathbb{F}_2$, $\mathbb{Z}$, canonical reduced $\mathbb{Q}$ ($\gcd(|a|,b)=1, b>0$), $\mathbb{Q}(i)$, $\mathbb{Z}/4\mathbb{Z}$, or $\mathbb{Z}/9\mathbb{Z}$. IEEE floating-point numbers do not exist in the value algebra.
2. **Active 2-End State Invariant (No Idle State):** A state exists **if and only if** an active differential calculation ($\lambda_2 = -\lambda_1 \neq 0 \iff 0 < \mathrm{sq}(A)$) runs across **at least two distinct boundary ends** ($p \neq q$, `state_exists_iff_active_two_ends` in [UnifiedDots.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/UnifiedDots.lean#L316-L363)). A 1-end collapse ($p = q$) or zero differential ($\lambda_1 = \lambda_2$) evaluates deterministically to `Err(NoIdleState)`.
3. **Metric-Free Port Algebra:** At Tier 0, ports are opaque identifiers (`DecidableEq` only—zero Euclidean inner product, transpose, angle, or norm). Over any `CommRing α`, shared-port witnessing evaluates via exact integer-coefficient bracket polynomials (`commring_witness_shared_port_discriminant` in [UnifiedDots.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/UnifiedDots.lean#L90-L101)):
   $$\mathrm{tlSq}\bigl([\mathrm{el}\,C,\; [\mathrm{el}\langle p, q\rangle,\; \mathrm{el}\langle q, s\rangle]]\bigr) = 64\,[p, s]^2\,\bigl(\mathrm{form}(C, q)\bigr)^2.$$
4. **Confluent Word Normal Forms:** Every operator string over `{+, -, i, I, X, Z, J, Y}` reduces associatively and confluently to a unique canonical tuple `(x, z, p) ∈ 𝔽₂ⁿ × 𝔽₂ⁿ × (ℤ/4ℤ)` representing $i^p X^x Z^z$.
5. **Canonical First-Index Selection (Eliminating `Classical.choice`):** Every finite realization domain `case([x_0, ..., x_{N-1}])` carries a fixed linear index order `0 .. N-1`. Consequently:
   - Every collision refutation selects the **lexicographically least twin pair** $(i_0, j_0)$ ($0 \le i_0 < j_0 < N$).
   - Every local forcing split returns `Free(i_0, j_0)` where $i_0$ is the least `false` index and $j_0$ is the least `true` index in the fibre.
   - Every `Covers` decoder orders attained keys by first appearance in `0 .. N-1`.
   - Every synthesized `compile` Nerode quotient numbers equivalence classes `0 .. K-1` by first attained case index, fixing the quotient machine **up to literal equality** rather than mere isomorphism.
   - Every constructive `derive` synthesis folds branches in canonical read order `0 .. k-1` (`normBranch`), producing one unique `Formula<k>` AST.
6. **Total 4-Valued Epistemic Output:** Uninhabited fibres return `Infeasible`; budget-capped or open asymptotic queries return `Undetermined` rather than guessing or diverging silently.

---

## 2. `THE VALUES` — Canonical Value Domains & Normal Forms

| Value Type | Canonical Normal Form | Literal Syntax & Domain Size | Deterministic Reduction & Equality Law |
|---|---|---|---|
| **`BitVal`** | `b ∈ {0, 1}` (`Bool`) | `0` (`false`), `1` (`true`); size `2` | `other(a,b) = a ⊕ b`; `change(a,b) = a ∧ b`; `branch(c,y,n) = n ⊕ (c ∧ (y ⊕ n))`. |
| **`NumberVal`** | `Nat`, `Int`, `Rat(num, den)`, `GaussRat(re, im)`, `Phase(ℤ₄)`, `Return(ℤ₉, (α,β))` | `42`, `-3`, `5/24`, `(1/2, 1/2)i`, `p ∈ 0..3`, `(α,β) ∈ ℤ²` | `Rat(0, _) ↦ 0/1`; `den > 0, gcd(\|num\|,den) = 1`. Signed return count `2α² + β²` deterministically separates `s = (0,1) ↦ 1` from `bbs = (2,1) ↦ 9` (`16 × 9 = 144`). |
| **`PortVal`** | Tier 0: `PortId(Nat)`<br/>Ring: `Port<R>(u, v) ≠ (0,0)` | `p0, p1, ...` or `(u, v)` over `ℤ` / `ℚ` | Tier 0: structural `p == q`. Ring: projective direction equivalence `[p, q] = u₁v₂ - v₁u₂ == 0` (`Coincide`). |
| **`LineVal`** *(State)* | `Line { p, q }` with `p ≠ q`<br/>`TL<R>(a, b, c)` with `a² + bc > 0` | `line(p, q)` (`p ≠ q`); `el⟨p,q⟩ = (-(u₁v₂+u₂v₁), 2u₁u₂, -2v₁v₂)` | **Sole state value.** `p == q` or `a² + bc == 0` ($\lambda_1 = \lambda_2$) reduces to `Err(NoIdleState)`. Shared port detected by `[A,B] ≠ 0 ∧ sq([A,B]) == 0`. |
| **`ChargeVal`** | `(u₁, u₂) ∈ 𝔽₂²` | `neither` (`00`), `is` (`10`), `isNot` (`01`), `both` (`11`); size `4` | `fuse(u, v) = (u₁⊕v₁, u₂⊕v₂)`; alternating pairing `χ(u, v) = (u₁∧v₂) ⊕ (u₂∧v₁)`. Any 3 active charges force the 4th (`10 ⊕ 01 = 11`). |
| **`SignedWordVal<n>`** | `(x, z, p) ∈ 𝔽₂ⁿ × 𝔽₂ⁿ × ℤ₄` denoting $i^p X^x Z^z$ | Strings over `{+,-,i,I,X,Z,J,Y}` (`J = XZ`, `Y = iXZ`);<br/>Real 1-cell $D_8$: **8** words `{±I, ±Z, ±X, ±J}`;<br/>Quaternion $Q_8$: **8** words `{±1, ±i, ±j, ±k}`;<br/>Phase-4 $n$-cell: **$2 \cdot 4^n$** words (`16` at $n=1$) | Confluent associative product:<br/>`(x,z,p)·(u,v,q) = (x⊕u, z⊕v, (p + q + 2⟨z,u⟩) mod 4)`<br/>`sign(x,z,p) = ⌊p/2⌋ ∈ 𝔽₂`<br/>`dual(x,z,p) = (z, x, (p + 2⟨x,z⟩) mod 4)`<br/>`inv(x,z,p) = (x, z, (4 - p + 2⟨z,x⟩) mod 4)`. |
| **`OutcomeWordVal`** | Reply: `r ∈ {0, +A, -A, +B, -B}`<br/>Probe multiset: `(n₁..n₆) ∈ ℕ⁶` | 5-symbol signed reply (`64`-entry pair table);<br/>6-letter probe outcomes `{X+,X-,Y+,Y-,Z+,Z-}` | Fixed-setting length-$k$ strings (`6^k`) normalize to multiplicity 6-tuples $\sum_{i=1}^6 n_i = k$, yielding $\binom{k+5}{5}$ distinct likelihoods (`216 → 56` at $k=3$, `126` at $k=4$). |
| **`FormulaVal<k>`** | `Bit(b) \| Read(i) \| Other(φ,ψ) \| Change(φ,ψ)` | Canonical folded Force-Logic syntax tree over `k` reads | `normBranch(r, yes, yes) ↦ yes`; `normBranch(r, 1, 0) ↦ Read(r)`; `normBranch(r, 0, 1) ↦ Other(Bit(1), Read(r))`. |
| **`GateDAGVal`** | `(Aff(V), [(a₁,b₁), ..., (a_s,b_s)], outs)` | Shared circuit over $N$-case truth bitmasks (`u64` / `BitVec N`) | `Aff(V) = span_𝔽₂(V ∪ {1})` in reduced row-echelon pivot normal form; each paid step appends one nonlinear `a_m & b_m ∉ Aff`. |
| **`ForceVal`** | `Infeasible \| ForcedFalse(i₀) \| ForcedTrue(j₀) \| Free(i₀, j₀)` | 4-valued deterministic Force Lattice with least witness indices | Monotone scan `0 .. N-1` over fibre `W⁻¹(w)`: preserves minimum `false` index `i₀` and minimum `true` index `j₀`. |
| **`CoversVal` & `VerdictVal`** | `Determined(Table) \| Collision(i₀, j₀, r, y_i, y_j, m)`<br/>`Proved \| Refuted \| Infeasible \| Undetermined` | Machine-checkable witness + `.cert.lean` + SHA-256 digest | `Collision` guaranteed minimal (`(i₀, j₀) = min {(i,j) : i<j ∧ W(i)=W(j) ∧ q(i)≠q(j)}`); supplement repair width `⌈log₂ m⌉` bits (`0` iff `Determined`). |

---

## 3. `FORCE LOGIC` — Exact Operational Semantics, Synthesis & Complexity

### 3.1 Core Formula Calculus & Pointwise Evaluation ([ForceDictionary.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean#L202-L260))

Given `k` authorized Boolean reads $\rho : \mathrm{Fin}\,k \to \mathbb{F}_2$ on an admissible realization $x \in X$:

```text
Formula<k> ::= bit(b : Bool) | read(i : Fin k) | other(φ, ψ) | change(φ, ψ)

eval(bit(b),        ρ) = b                        -- cost 0
eval(read(i),       ρ) = ρ(i)                     -- cost 0
eval(other(φ, ψ),   ρ) = eval(φ, ρ) ⊕ eval(ψ, ρ)  -- cost 0  (free disagreement; [b,[b,x]] = x)
eval(change(φ, ψ),  ρ) = eval(φ, ρ) ∧ eval(ψ, ρ)  -- cost 1  (paid crossing = 4-mark rewiring failure)
eval(branch(i,y,n), ρ) = eval(other(n, change(read(i), other(y, n))), ρ)
                       = if ρ(i) then eval(y, ρ) else eval(n, ρ)
```

- **XOR-Only Affine Barrier (`Cut.no_product`):** Every `change`-free expression satisfies 4-point parity `f(00) ⊕ f(01) ⊕ f(10) ⊕ f(11) = 0`, whereas `x ∧ y` has parity `1`; hence `change` cannot be synthesized from `bit`, `read`, and `other`.

### 3.2 Deterministic 4-Valued Local Forcing & SAT Force-Switch ([ForceDictionary.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean#L262-L340), [ForceSwitch.lean](file:///Users/will/Developer/obelisk-v7/core/Obelisk/Readings/ForceSwitch.lean#L58-L92))

1. **Local Forcing `(W = w) ⊩ q`:** Fold `idx = 0 .. N-1` from `acc = Infeasible` via:
   $$\operatorname{step}(\mathrm{acc}, i, b) = \begin{cases} \mathrm{ForcedFalse}(i) & \mathrm{acc}=\mathrm{Infeasible}, b=0 \\ \mathrm{ForcedTrue}(i) & \mathrm{acc}=\mathrm{Infeasible}, b=1 \\ \mathrm{ForcedFalse}(i_0) & \mathrm{acc}=\mathrm{ForcedFalse}(i_0), b=0 \\ \mathrm{Free}(i_0, i) & \mathrm{acc}=\mathrm{ForcedFalse}(i_0), b=1 \\ \mathrm{ForcedTrue}(j_0) & \mathrm{acc}=\mathrm{ForcedTrue}(j_0), b=1 \\ \mathrm{Free}(i, j_0) & \mathrm{acc}=\mathrm{ForcedTrue}(j_0), b=0 \\ \mathrm{Free}(i_0, j_0) & \mathrm{acc}=\mathrm{Free}(i_0, j_0). \end{cases}$$
   `ForcedFalse(i₀)` / `ForcedTrue(j₀)` certify $(W = w) \Vdash (q = b)$; `Free(i₀, j₀)` exhibits the canonical twin pair admitting opposite Cohen extensions (`missing_is_cohen`).
2. **Totalized Force-Switch `switch(F)`:** For any 3-CNF $F$, $\operatorname{Extend}(F, s) \iff (s = 0 \lor \operatorname{SAT}(F))$. Fallback $s = 0$ is always consistent (`Infeasible` never occurs); `switch(F)` evaluates deterministically to **`ForcedFalse(0)` iff `UNSAT(F)`** and **`Free(0, least_sat_mask)` iff `SAT(F)`**.

### 3.3 Constructive Completeness (`derive`), Cancellation Dual `D(W)`, & Sovereign Quotients

1. **Constructive `proof_or_collision` (`deriveFormula_sound_complete`, zero `Classical.choice`):**
   - Hidden twin relation: $S^\perp = \{(i, j) : \forall r < k,\; s_r(x_i) = s_r(x_j)\}$; bidual closure: $S^{\perp\perp} = \{q : \forall (i,j) \in S^\perp,\; q(x_i) = q(x_j)\}$.
   - `derive(reads, q)` runs `evalCovers(reads, q)`: if a collision exists, it returns `Err((i₀, j₀))` (the least pair in $S^\perp$ with $q(x_{i_0}) \neq q(x_{j_0})$); otherwise `compileFrom` deterministically emits a constant-folded `Formula<k>` $\varphi$ with $\forall i,\; \varphi(\mathrm{reads}(x_i)) = q(x_i)$:
     $$S \vdash q \iff q \in S^{\perp\perp} \iff \operatorname{Covers}(S, q).$$
2. **Even-Weight Cancellation Dual (`cancel`):**
   $$D(W) = \Bigl\{S \subseteq X : |S| \in 2\mathbb{N}_{>0} \land \forall q \in W,\; \bigoplus_{s \in S} q(s) = 0\Bigr\}.$$
   - $|S| = 2$ sets are recovery collisions ($S^\perp$).
   - Minimal $|S| = 4$ sets are nonlinear formation obstructions inducing $\chi(u,v) = u_1 v_2 \oplus u_2 v_1$ (and 4-Majorana square sign $(-1)^{|A|/2} \implies Q_8$).
   - Paying `change(p, q)` filters $D' = \{S \in D(W) : B_S(p, q) = 0\}$, dropping dimension by `1` per productive crossing.
3. **Zero-Storage Relational Memory & Reversible `E ⊆ W ⊆ F` (`compile`, `reversible`):**
   - Live state $W$ needs **0 archival memory bits** for future observations iff $\operatorname{Covers}(W, F)$ where $F(h)(t) = \operatorname{view}(ht)$ ([Word.lean](file:///Users/will/Developer/obelisk-v6-wt/word-memory-01a288cc/Word.lean#L9-L25)).
   - Garbage-free reversible execution on $W$ holds iff $W$ satisfies two-sided congruence (`zero_record_reversible_iff` in [UnifiedDots.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/UnifiedDots.lean#L254-L279)):
     $$\operatorname{Covers}(W, \operatorname{view}) \;\land\; \forall a, x, y,\; \bigl(W(x) = W(y) \iff W(\delta(x, a)) = W(\delta(y, a))\bigr).$$

### 3.4 Shared Formation Cost (`build`, `encode`, `J_w`, `c_∧`) & Standard Uniform Complexity (`P`, `NP`, `coNP`, `⊥_∞`, `E_n`)

1. **Shared Formation Cost ([PanelCost.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L69-L128), [cost.md](file:///Users/will/Developer/obelisk-v6-wt/blueprint-01a288cc/cost.md)):**
   - $\operatorname{Build}(0, V, T) \iff T \subseteq \mathrm{Aff}(V)$; $\operatorname{Build}(k+1, V, T) \iff \exists a, b \in \mathrm{Aff}(V),\; \operatorname{Build}(k, V \cup \{a \wedge b\}, T)$. All outputs share one bank (`xy` and `xz` cost `1` each separately, `2` jointly).
   - Width-$w$ panel cost ($w \ge 1$): $J_w(f) = \min\{k : \exists Q,\; |Q| \le w \land \operatorname{Build}(k, V, Q) \land \operatorname{Covers}(Q, f)\}$, satisfying **$E(s, w) = 1 \iff s < J_w(f)$**, **$J_1(f) = c_\wedge(f)$** (multiplicative complexity), and $J_n(f) = 0$ on $n$ raw inputs.
2. **Standard Cook–Karp Uniform Complexity & Asymptotic Orthogonality ([Asymptotic.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/Asymptotic.lean#L18-L100), [PanelEntropy.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L31-L98)):**
   - **`decide(L, t)`:** One fixed uniform deterministic algorithm decides $x \in L \subseteq \{0,1\}^*$ across all input lengths within $t(|x|)$ total steps.
   - **`P`:** $\{L \subseteq \{0,1\}^* : \exists k \in \mathbb{N},\; \operatorname{decide}(L, O(n^k))\}$.
   - **`NP`:** $\{L \subseteq \{0,1\}^* : \exists \text{ polynomial } p \text{ and uniform poly-time } V,\; x \in L \iff \exists w \in \{0,1\}^{\le p(|x|)},\; V(x,w)=1\}$.
   - **`coNP`:** $\{\{0,1\}^* \setminus L : L \in \mathrm{NP}\}$.
   - **Eventual blindness (`perp_inf`):** $q \perp_\infty d \iff \exists N_q\;\forall n \ge N_q,\; q(x_n) = q(y_n)$ (separate threshold $N_q$ per fixed program $q$).
   - **Countable-Exhaustion Biduality & Entropy Equivalence:** Uniformly clocked `P` is countably exhaustible (unlike uncountable nonuniform `PolySignClass`, which has $2^{\aleph_0}$ zero-gate length predicates and violates `Exhausts`), giving the kernel-proved equivalences:
     $$\mathrm{P} = \mathrm{P}^{\perp_\infty\perp_\infty}, \qquad \mathrm{P} = \mathrm{NP} \iff \mathrm{P}^{\perp_\infty} = \mathrm{NP}^{\perp_\infty} \iff \exists m \in \mathbb{N},\; E_m = 0, \qquad \mathrm{P} \neq \mathrm{NP} \iff \forall m \in \mathbb{N},\; E_m = 1,$$
     where $E_m \in \{0, 1\}$ is the worst-case opposite-pair conditional entropy after the first $m$ enumerated polynomially clocked tests.

---

## 4. `THE CODE` — Closed 32-Word Lexical Dictionary

`ObeliskDictionary.dict_exact_32_unique_tokens` ([ForceDictionary.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean#L596-L598)) and `DICT_ENTRIES` ([dictionary.rs](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs#L17-L295)) lock the exact closed set of **32 reserved words** (`0` storage words, `0` hardcoded round numbers):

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

### Explicitly Excluded / Retired Tokens

- **No storage primitives (`Memory`, `Record`, `Register`, `keep`, `WireTable`):** Replaced completely by survival in the live multi-end state under `covers` and `compile` ([Word.lean](file:///Users/will/Developer/obelisk-v6-wt/word-memory-01a288cc/Word.lean)).
- **No untyped core ternary `S(a, b, x)`:** Isolated to an explicit `ProjectivePort` model import so finite models remain decidable (avoiding the `2 → 3 → ∞` $\mathbb{P}^1(\mathbb{Q})$ orbit jump of [Orbit.lean](file:///Users/will/Developer/obelisk-v6-wt/rust-lean-review-01a288cc/compare-dec12/Orbit.lean)).
- **No hardcoded round-number constants (`4`, `33`, `56`, `76`, `99`, `144`):** Every corpus integer emerges dynamically as a computed output of `word`, `cancel`, `compile`, `reversible`, `build`, or `encode`.

---

## 5. Standard Definitions of Computational Complexity & Exact Obelisk Bridges

All standard complexity classes and measures below follow their **exact textbook definitions** (Stephen Cook 2000 Clay Millennium specification; Arora & Barak 2009 Ch. 1–6; Hartmanis & Stearns 1965; Karp 1972; Valiant 1979; Karp & Lipton 1980; Boyar & Peralta 2000) and are formalized directly in [StandardComplexity.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/StandardComplexity.lean), [PanelCost.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean), and `STANDARD_COMPLEXITY_DEFS` in [dictionary.rs](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs#L326-L505).

### 5.1 Uniform Turing-Machine Time, Space, Reductions & Randomized/Quantum Classes

Over finite binary strings $\Sigma^* = \{0, 1\}^*$ (`BitString := List Bool`, input length $n = |x|$) and polynomial bound template $p_{c,k}(n) = c(n + 1)^k$:

| Standard Class / Concept | Exact Mathematical Definition | Resource Unit | Exact Obelisk Bridge & Lean 4.36.0 Anchor |
|---|---|---|---|
| **`DTM`** *(Multi-tape Deterministic TM)* | $M = (Q, \Gamma_{\mathrm{in}}=\{\vdash,0,1,\sqcup\}, \Gamma_{\mathrm{work}}, k, q_0, \mathrm{isAccept}, \delta)$ with read-only input tape, read-only witness/advice tape, and $k$ read-write work tapes; $\delta$ returns `none` to halt. | Halting steps $T_M(x)$; peak work-tape index $S_M(x)$ | 100% computable deterministic `DTM.step` & `DTM.runSteps`; `countable_DTM` proves machine descriptions are countable ([StandardComplexity.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/StandardComplexity.lean#L135-L210)). |
| **`DTIME(t(n))`** | $\{L \subseteq \{0,1\}^* : \exists \text{ DTM } M, c \in \mathbb{N},\; \forall x,\; M(x,[]) \text{ halts in } \le c\,t(|x|)+c \text{ steps with } M(x)=L(x)\}$. | Worst-case deterministic step count | Formalizes `decide(L, O(t(n)))`; `DTIME_subset_DSPACE` proves $\mathrm{DTIME}(t) \subseteq \mathrm{DSPACE}(t)$. |
| **`NTIME(t(n))`** | $\{L : \exists \text{ DTM } V, c \in \mathbb{N},\; x \in L \iff \exists |w| \le c\,t(|x|)+c,\; V(x,w)=1 \text{ in } \le c\,t(|x|)+c \text{ steps}\}$. | Nondeterministic branch / witness-check time | Existential completion semantics over bounded witness fibres (`NTIME`). |
| **`DSPACE(s(n))` & `NSPACE(s(n))`** | Languages decided while visiting $\le c\,s(|x|)+c$ mutable work-tape cells (read-only input excluded so sublinear $s(n)$ is exact). | Mutable work-tape cells (Savitch: $\mathrm{NSPACE}(s) \subseteq \mathrm{DSPACE}(s^2)$, $s \ge \log n$) | Uniform asymptotic work memory; distinct from finite interface Nerode quotient width $\lceil\log_2 K\rceil$. |
| **`L` & `NL`** | $\mathrm{L} = \mathrm{DSPACE}(\lfloor\log_2(n+1)\rfloor)$, $\mathrm{NL} = \mathrm{NSPACE}(\lfloor\log_2(n+1)\rfloor)$ ($\mathrm{L} \subseteq \mathrm{NL} \subseteq \mathrm{P}$, $\mathrm{NL} = \mathrm{coNL}$). | $O(\log n)$ mutable work bits | Logarithmic pointer/reachability work space (`ClassL`). |
| **`P`** | $\mathrm{P} = \bigcup_{k \ge 0} \mathrm{DTIME}(n^k) = \{L : \exists M, c, k,\; M \text{ decides } L \text{ in } \le c(|x|+1)^k \text{ steps}\}$. | Uniform deterministic polynomial time | Kernel-proved closed under `bit`, `¬`, `other` ($\oplus$), `change` ($\wedge$), and `Derives` (`derives_closed_ClassP`), plus **$\mathrm{P} = \mathrm{P}^{\perp_\infty\perp_\infty}$** (`ClassP_eq_double_annihilator`). |
| **`NP`** | $\{L : \exists \text{ DTM } V, c_t, k_t, c_w, k_w,\; V(x,w) \text{ halts in } \le p_{c_t,k_t}(|x|+|w|) \text{ steps and } x \in L \iff \exists |w| \le p_{c_w,k_w}(|x|),\; V(x,w)=1\}$. | Poly witness length + uniform deterministic poly verifier time | Kernel-proved $\mathrm{P} \subseteq \mathrm{NP}$ (`ClassP_subset_ClassNP`), **$\mathrm{P}=\mathrm{NP} \iff \mathrm{P}^{\perp_\infty}=\mathrm{NP}^{\perp_\infty}$** (`ClassP_eq_ClassNP_iff_annihilators_eq`), and opposite-sequence characterization (`ClassP_ne_ClassNP_iff_orthogonal_sequence`). |
| **`coNP`** | $\mathrm{coNP} = \{\overline{L} : L \in \mathrm{NP}\} = \{L : x \in L \iff \forall |w| \le p(|x|),\; V(x,w)=1\}$. | Universal inevitability over poly witnesses | Kernel-proved $\mathrm{P} \subseteq \mathrm{coNP}$ (`ClassP_subset_ClassCoNP`); 3-CNF `ForceSwitch` forced falsehood ($\forall s, \operatorname{Extend}(F,s) \implies s=0$) is `coNP`-complete ([ForceSwitch.lean](file:///Users/will/Developer/obelisk-v7/core/Obelisk/Readings/ForceSwitch.lean#L84)). |
| **`PSPACE`** | $\mathrm{PSPACE} = \bigcup_{k \ge 0} \mathrm{DSPACE}(n^k) = \mathrm{NPSPACE}$. | Polynomial mutable work-tape cells | Kernel-proved $\mathrm{P} \subseteq \mathrm{PSPACE}$ (`ClassP_subset_ClassPSPACE`); captures quantified Boolean forcing (`TQBF`). |
| **`EXP` (`EXPTIME`)** | $\mathrm{EXP} = \bigcup_{k \ge 0} \mathrm{DTIME}(2^{(n+1)^k})$ (Time Hierarchy: $\mathrm{P} \subsetneq \mathrm{EXP}$). | $2^{n^{O(1)}}$ deterministic steps | Contains uncapped $2^n$ truth-table and `evalSwitch` exhaustive sweeps (`ClassEXP`). |
| **`PH`** *(Polynomial Hierarchy)* | $\Sigma_0^p = \Pi_0^p = \mathrm{P}$; $\Sigma_{i+1}^p = \mathrm{NP}^{\Sigma_i^p}$; $\Pi_i^p = \mathrm{co}\Sigma_i^p$; $\mathrm{PH} = \bigcup_{i \ge 0} \Sigma_i^p \subseteq \mathrm{PSPACE}$. | $i$ alternating bounded poly witness quantifiers | Karp–Lipton collapse barrier ($\mathrm{NP} \subseteq \mathrm{P/poly} \implies \mathrm{PH} = \Sigma_2^p$). |
| **`FP`, Karp `≤ₘᵖ` & Cook `≤_T^p`** | `FP`: poly-time functions $f : \{0,1\}^* \to \{0,1\}^*$. **Karp:** $L_1 \le_m^p L_2 \iff \exists f \in \mathrm{FP},\; L_1(x) = L_2(f(x))$. **Cook:** $L_1 \le_T^p L_2 \iff L_1 \in \mathrm{P}^{L_2}$. | Uniform deterministic poly-time transformation / oracle calls | Kernel-proved reflexive, transitive, and `P`-preserving (`karp_closed_ClassP`: $L_1 \le_m^p L_2 \land L_2 \in \mathrm{P} \implies L_1 \in \mathrm{P}$). |
| **`NP-hard` & `NP-complete`** | $\mathrm{NPHard}(L) \iff \forall A \in \mathrm{NP},\; A \le_m^p L$; $\mathrm{NPComplete}(L) \iff L \in \mathrm{NP} \land \mathrm{NPHard}(L)$ (`SAT`, `3SAT`). | Poly-time many-one universality for `NP` | Kernel-proved `np_complete_in_P_iff_P_eq_NP` ($L_0 \in \mathrm{P} \iff \mathrm{P}=\mathrm{NP}$) and **`ClassP_eq_ClassNP_iff_panel_entropy_zero`** ($\mathrm{P}=\mathrm{NP} \iff \exists m,\; E_m(L_0)=0$); Obelisk 6-test `OneOther` feasibility is `NP`-complete. |
| **`BPP`, `RP`, `coRP`, `ZPP`** | `BPP`: $\Pr_{r \leftarrow \{0,1\}^{p(|x|)}}[V(x,r) = L(x)] \ge 2/3$ ($V \in \mathrm{P}$); `RP`/`coRP` 1-sided; $\mathrm{ZPP} = \mathrm{RP} \cap \mathrm{coRP}$. | Poly time + poly uniform random coin bits | Separates 1-bit randomized delayed-pair advantage $\frac12 + \frac{1}{2(N-1)}$ from deterministic 34-bit / 7-letter exact identification (`ClassBPP`). |
| **`#P`** | $f(x) = |\{w \in \{0,1\}^{\le p(|x|)} : V(x,w)=1\}|$ for $V \in \mathrm{P}$ (Valiant 1979; Toda: $\mathrm{PH} \subseteq \mathrm{P}^{\#\mathrm{P}}$). | Exact accepting witness count | Computed exactly on bounded CNFs/graphs by `phase_fold` tree-cut gluing and residual sharing (`SharpP`). |
| **`BQP`** | Languages decided with probability $\ge 2/3$ by a `P`-uniform family $\{Q_n\}$ of $\mathrm{poly}(n)$-gate quantum circuits. | Uniform polynomial quantum gate count ($\mathrm{P} \subseteq \mathrm{BPP} \subseteq \mathrm{BQP} \subseteq \mathrm{PSPACE}$) | Connects Gaussian-rational Clifford/Kraus channels, `595` vs `59,500` delayed-probability rank, and `C76` coherent gap `1/33,800`. |

### 5.2 Circuit, Multiplicative, Communication & State Complexity (and the Nonuniform Barrier)

| Standard Complexity Measure | Exact Mathematical Definition | Exact Obelisk Identity & Non-Conflation Rule |
|---|---|---|
| **`SIZE(s(n))`, `DEPTH(d(n))`, `AC⁰`, `NCⁱ`, `P/poly`** | Nonuniform DAG circuit families $\{C_n\}_{n \ge 0}$ of size $\le s(n)$ / depth $\le d(n)$; $\mathrm{P/poly} = \bigcup_k \mathrm{SIZE}(n^k) = \mathrm{P}$ with length-only advice $a_n \in \{0,1\}^{\le p(n)}$. | Kernel-proved $\mathrm{P} \subseteq \mathrm{P/poly}$ (`ClassP_subset_ClassPpoly`), **AND** `ClassPpoly_not_exhaustible` proves constructively by Cantor diagonalization that even `SIZE(0) ⊆ P/poly` ($q_a(x) = a(|x|)$) escapes **every** countable panel schedule! Never substitute nonuniform `P/poly` for uniform `P` in `Exhausts`. |
| **Multiplicative Complexity $c_\wedge(f)$ (`MC`)** | Minimum number of $\mathbb{F}_2$-multiplication (`AND`) gates in a shared $(\oplus, \wedge, 1)$ DAG computing $f : \mathbb{F}_2^n \to \mathbb{F}_2^m$ with free $\oplus$, constants, and fan-out. | Exact Obelisk identity ([PanelCost.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L128)): **$c_\wedge(f) = J_1(f)$** (`build` / `andCost`). 3-bit Boolean targets split `16 / 112 / 128 = 256` across `0 / 1 / 2` `change` gates. A finite $c_\wedge$ bound at fixed $n$ does not establish a uniform `P ≠ NP` separation. |
| **One-Way Communication $D^\to(f)$ & Width-$w$ Formation $J_w(f)$** | $D^\to(f) = \lceil\log_2 \mathrm{rank}_{\mathrm{row}}(M_f)\rceil$ bits (unpriced encoder); $J_w(f) = \min\{c_\wedge(Q) : \mathrm{width}(Q) \le w \land \operatorname{Covers}(Q, f)\}$ (priced shared encoder, free decoder). | Exact threshold ([PanelCost.lean](file:///Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L107)): **$E(s, w) = 1 \iff s < J_w(f)$** ($w \ge 1$). For $f(x,y) = x \wedge y$: $J_1(f) = 1$ while $J_2(f) = 0$ (forwarding raw bits shifts nonlinearity into the free decoder). |
| **Myhill–Nerode DFA State Complexity & Bennett Reversible Complexity** | Minimum deterministic automaton states $K = |[\Sigma^* : \equiv_L]|$ ($\lceil\log_2 K\rceil$ bits) where $u \equiv_L v \iff \forall w,\; L(uw)=L(vw)$; Bennett garbage-free reversible realization requires bijective transitions on quotient states. | Exact Obelisk `compile` ($\operatorname{Covers}(W, \mathrm{futureView})$, **0** archival memory registers) and `reversible` ($E \subseteq W \subseteq F$, `zero_record_reversible_iff`, refuting `392 / 640` overwrite menus including the `(4, 13)` state-count tie). |

---

## 6. Map-Free Endogenous Discipline, Algebraic Lean Kernel Reduction & Hardware Lowering

1. **Zero Map Literals & Zero Batch Transition Arrays:** Untyped `{ ... }` record literals are rejected at parse time, passive integer `case` domains (`case dom = [0, 1, 2, 3]`) are rejected at typecheck time, and `compile`, `reuse`, and `reversible` accept only endogenous 32-word operators (`turn(p)`, `produce(p)`, `braid(steps)`, `compose(line)`, `enact(...)`) over active multi-end configurations. Refusal visibility (`permission_mismatch`) emerges endogenously from `PortMismatch` and `NoIdleState` Borel 1-end collapse (`compose`).
2. **Algebraic Lean 4.36.0 Translation Validation (Zero Snapshot Gap):** [lean_cert.rs](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/lean_cert.rs) emits actual Lean algebraic operator terms (`turnProfile`, `produceProfile`, `braidWord`, `pairD`, `SignedWord.mul`/`dual`/`inv`/`signBit`), computable case-domain transition & Nerode quotient terms (`findProfileIdx`, `composeLineIdx`, `compileNerodeClasses`, `countDistinctNat`, `compareProfileCases`, `compareLinePortCases`, `packJointReadings`, `profileToNatList` — zero pre-evaluated `tr_*`/`en_*`/`rtr_*` tables), and universal $\forall n \ge N_0$ complexity theorems (`parityDTM_decides_evenOnes`, `evenOnes_orth_padEvenPairs`) into standalone `.cert.lean` files so Lean's kernel reduces the algebra directly (`81` theorems verified across `examples/01..05.obl` with `0` `sorry`, `0` `native_decide`, and `0` `Classical.choice` in [ForceDictionary.lean](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean)).
3. **Unified Qubit & Spatial-Lattice Hardware Codegen ([codegen.rs](file:///Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/codegen.rs)):**
   - `obelisk-lang emit quantum <file.obl> [out_prefix]`: lowers free Clifford/symplectic `SignedWord`/`turn`/`braid`/`enact` (`cost = 0`, balanced `H W H^\dagger` `WordDual` conjugation with exact `gphase(...)`, and `B(a, x) == 1` gated braid `cx`), paid `change` crossings (`ccx` Toffoli with clean scratch-ancilla uncomputation), and `reversible`/`compile` quotients into **OpenQASM 3.0** (`.qasm`) and **Stim** stabilizer/Pauli-frame schedules (`.stim`, disjoint global `stim_base` allocation, output-pin `M` & `DETECTOR` strictly on pure Clifford `paid_ccx = 0` blocks), verified by exact $2 \times 2$ unitary word checks, $2^n$ QASM basis simulation, and whole-file Aaronson–Gottesman stabilizer tableau simulation (`verify_stim_whole_file`).
   - `obelisk-lang emit lattice <file.obl> [out_prefix]`: lowers active `LineVal` channels, `compile` quotients, and `build`/`encode` ($J_w(f)$) `GateStep` DAGs into **Bristol Fashion** minimum-`AND` netlists (`.bristol`) and **clockless QDI dual-rail Production Rule Sets** (`.prs`, block-namespaced `{tag}_w{i}.{t,f}` rails, `(0,0)` spacer, `(1,0)/(0,1)` 2-end differential rails, weak-conditioned Muller C-element `change` joins, zero Bristol output-copy `w0.t & w0.f` tautology guards), verified by $2^n$ Bristol simulation and whole-file QDI spacer $\to$ token $\to$ return-to-zero spacer simulation (`verify_prs_whole_file`).

### 6.1 Companion Cycle-5, Cycle-6, Cycle-7 & `v8` Disposition Bridges

- **Cycle 5 ([ObeliskNativeAlgorithms.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle5/ObeliskNativeAlgorithms.lean), `24/24` PASS, `5/5` choice-free `ForceDictionary`):** Exact multi-output width curve `PanelCost.J_w = 2D - min(w, 2D)`, `V8` congruence-simplicity (`4^D` compulsory classes), `SinkTwo.Dag` all-frequency Walsh rigidity, and Dead-Route C3 (`mixedRect` cut-incidence reuse certification).
- **Cycle 6 ([REPORT.md](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/REPORT.md), `SharedLiftDimensionAndReuse.lean`, `8/8` PASS):** Common-kernel isotropy on `ker(Xᵀ) × ker(Xᵀ)`, `D.rank ≤ 2 * X.rank` across arbitrary subset XOR sums `∑ D_t` (`Delta_S5_xor_FP_M80`: pair-XOR rank `76 > 74` sharpens `rank(X) ≥ 38`), isotropic-codimension lower bound `codim ≤ X.rank`, Dead-Route C3 `width ≤ 1` lift collapse (`bcastPolarMat k`) vs. `D ≤ B.rank ∧ D ≤ X.rank` on `polAnchorMat D`.
- **Cycle 7 ([REPORT.md](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/REPORT.md), `30` theorems PASS):** Super-symplectic `8r + 1 ≤ J_1(HC_4^{⊕r}) = (2/3)n + 1`, super-`n` census bounds (`n + 1`, `n + 7`, `n + 27`), directional-disperser bounds (`3q ≤ 2J_1(g) + 2d`, `5n/4 - d - O(1)`), all-`k` spectral precision collision + 1-bit `Obelisk.Recovery` repair, `# governor` shared-tag collision coloring & 6-charge merger recurrence `M(0..8) = [1, 2, 3, 5, 9, 15, 26, 43, 73]`, and Dead-Routes C1–C6.
- **`v8` Disposition ([DISPOSITION_LEDGER.md](file:///Users/will/Developer/obelisk-v6-wt/vigilant-disposition-2026-12-19-v8/DISPOSITION_LEDGER.md), `Comp19`, `21` promoted units):** Sweeps post-`v7` `obelisk-v6-wt`, `obelisk-v7`, `obelisk-v7-wt`, and `/Users/will/open-probs` (`54` non-hidden `.lean` files / `2,008` theorems, `0` `sorry`). Uniform `P ≠ NP` remains strictly conditional on `ω(poly(M))` lower bounds for `PanelCost.J 1`.
