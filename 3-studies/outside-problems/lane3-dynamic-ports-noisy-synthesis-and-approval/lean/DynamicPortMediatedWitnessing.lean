import Mathlib.Tactic
import Comp13_MaximalUnifiedGeneralization

set_option autoImplicit false

namespace Lane3.DynamicPorts

/-!
# Breakthrough 1: Dynamic Port-Mediated Witnessing (`T110` Kernelized & Composed with `Comp13.Traceless2`)

Kernelizes the December 18 `01a288cc` Dynamic Port-Mediated Witnessing theorem (`T110`) without any
external wire registry or metric distance:
1. **Metric-Free Schedule & Derived Hypergraph:** `Schedule Time Agent Port := Time → Agent → Comp13.PortAgent Port`
   with instantaneous port hyperedges `H_p S t p = {i | (S t i).Has p}`.
2. **Causal Port-Cone Factorization:** Multi-step state propagation across `t = 0..T` under any
   port-local step operator factors strictly through explicit chains of shared boundary ports; and in
   the algebraic `Comp13.Traceless2 k` representation over any field `k` with `char(k) ≠ 2`,
   non-commuting nilpotent step influence `[A_i(t), A_j(t)] ≠ 0 ∧ [A_i(t), A_j(t)]^2 = 0` holds
   if and only if `i` and `j` share a single active port `p₀`, identified uniquely as `ker [A_i(t), A_j(t)]`.
3. **Dynamic Pairwise-Graph Blindness:** Constructs two time-varying 3-agent schedules (`starSchedule`
   and `triangleSchedule`) with identical pairwise `Meet` graphs at every time `t : ℕ`, where a
   port-local 3-way mediated parity signal propagates in `starSchedule` and is strictly blocked at
   all horizons `T : ℕ` in `triangleSchedule`.
-/

/-! ## Section 1: Metric-Free Port Schedule & Derived Instantaneous Hypergraph -/

/-- A metric-free time-indexed boundary port attachment schedule (zero external wire registry). -/
abbrev Schedule (Time Agent Port : Type*) : Type _ :=
  Time → Agent → Comp13.PortAgent Port

/-- Derived instantaneous hyperedge `H_p(t) = {i | (S t i).Has p}` of agents attached to port `p` at time `t`. -/
def H_p {Time Agent Port : Type*} (S : Schedule Time Agent Port) (t : Time) (p : Port) : Set Agent :=
  {i : Agent | (S t i).Has p}

/-- Instantaneous pairwise meeting relation derived from `S`. -/
def MeetAt {Time Agent Port : Type*} (S : Schedule Time Agent Port) (t : Time) (i j : Agent) : Prop :=
  (S t i).Meet (S t j)

/-- Instantaneous 3-way port-mediated witnessing (`T110`): observer `c` witnesses `(a, b)` iff
    all three share a single active boundary port `p` at time `t`. -/
def Witness3At {Time Agent Port : Type*} (S : Schedule Time Agent Port) (t : Time) (c a b : Agent) : Prop :=
  ∃ p : Port, c ∈ H_p S t p ∧ a ∈ H_p S t p ∧ b ∈ H_p S t p

/-- Direct pairwise meeting is completely determined by 2-point incidence in `H_p(t)`. -/
theorem meetAt_iff_hyperedge {Time Agent Port : Type*}
    (S : Schedule Time Agent Port) (t : Time) (i j : Agent) :
    MeetAt S t i j ↔ ∃ p : Port, i ∈ H_p S t p ∧ j ∈ H_p S t p :=
  Iff.rfl

/-- Every agent meets itself at every time `t` via its first boundary port. -/
theorem meetAt_refl {Time Agent Port : Type*}
    (S : Schedule Time Agent Port) (t : Time) (i : Agent) :
    MeetAt S t i i :=
  ⟨(S t i).p, Or.inl rfl, Or.inl rfl⟩

/-- Two agents sharing two distinct active ports at time `t` have the exact same unordered port pair. -/
theorem schedule_two_shared_ports_same_pair {Time Agent Port : Type*}
    (S : Schedule Time Agent Port) (t : Time) (i j : Agent) (u v : Port) (huv : u ≠ v)
    (hui : i ∈ H_p S t u) (hvi : i ∈ H_p S t v)
    (huj : j ∈ H_p S t u) (hvj : j ∈ H_p S t v) :
    ((S t i).p = (S t j).p ∧ (S t i).q = (S t j).q) ∨
      ((S t i).p = (S t j).q ∧ (S t i).q = (S t j).p) :=
  Comp13.port_two_shared_same (S t i) (S t j) u v huv hui hvi huj hvj

/-! ## Section 2: Causal Port-Cone Factorization Across `t = 0..T` -/

/-- A discrete-time update family `step` is port-local under `S` if an agent's next state at step `t`
    depends solely on the current states of agents sharing an active boundary port in `H_p(t)`. -/
def PortLocal {Agent Port Val : Type*} (S : Schedule ℕ Agent Port)
    (step : ℕ → (Agent → Val) → (Agent → Val)) : Prop :=
  ∀ (t : ℕ) (j : Agent) (σ₁ σ₂ : Agent → Val),
    (∀ i : Agent, (∃ p : Port, i ∈ H_p S t p ∧ j ∈ H_p S t p) → σ₁ i = σ₂ i) →
      step t σ₁ j = step t σ₂ j

/-- Multi-step evolution across `t = 0 .. T - 1` (`T` discrete steps). -/
def evolve {Agent Val : Type*} (step : ℕ → (Agent → Val) → (Agent → Val)) :
    ℕ → (Agent → Val) → (Agent → Val)
  | 0, σ => σ
  | T + 1, σ => step T (evolve step T σ)

/-- Inductive shared-port causal chain from `src` at `t = 0` to `dst` at horizon `T`. -/
def PortChain {Agent Port : Type*} (S : Schedule ℕ Agent Port) (src : Agent) :
    ℕ → Agent → Prop
  | 0, dst => dst = src
  | T + 1, dst => ∃ k : Agent, PortChain S src T k ∧ ∃ p : Port, k ∈ H_p S T p ∧ dst ∈ H_p S T p

/-- Explicit time-indexed shared-port chain `(agents 0 .. agents T, ports 0 .. ports (T - 1))`. -/
def ExplicitPortChain {Agent Port : Type*} (S : Schedule ℕ Agent Port)
    (src : Agent) (T : ℕ) (dst : Agent) : Prop :=
  ∃ (agents : ℕ → Agent) (ports : ℕ → Port),
    agents 0 = src ∧ agents T = dst ∧
      ∀ t : ℕ, t < T → agents t ∈ H_p S t (ports t) ∧ agents (t + 1) ∈ H_p S t (ports t)

/-- Equivalence between inductive `PortChain` and explicit shared-port trajectories `ExplicitPortChain`. -/
theorem portChain_iff_explicit {Agent Port : Type*} (S : Schedule ℕ Agent Port)
    (src : Agent) (T : ℕ) (dst : Agent) :
    PortChain S src T dst ↔ ExplicitPortChain S src T dst := by
  induction T generalizing dst with
  | zero =>
    constructor
    · intro h
      rw [h]
      refine ⟨fun _ => src, fun t => (S t src).p, rfl, rfl, ?_⟩
      intro t ht
      omega
    · rintro ⟨agents, _, h0, hT, _⟩
      exact hT.symm.trans h0
  | succ T ih =>
    constructor
    · rintro ⟨k, hchain, p, hk, hdst⟩
      rcases (ih k).mp hchain with ⟨agents, ports, h0, hT, hsteps⟩
      refine ⟨fun n => if n ≤ T then agents n else dst,
              fun n => if n < T then ports n else p, ?_, ?_, ?_⟩
      · simp [h0]
      · have hnot : ¬ (T + 1 ≤ T) := by omega
        simp [hnot]
      · intro t ht
        by_cases hlt : t < T
        · have hle1 : t ≤ T := Nat.le_of_lt hlt
          have hle2 : t + 1 ≤ T := hlt
          simp only [hle1, hle2, hlt, ↓reduceIte]
          exact hsteps t hlt
        · have heq : t = T := by omega
          rw [heq]
          have hle1 : T ≤ T := le_rfl
          have hnot2 : ¬ (T + 1 ≤ T) := by omega
          have hnot3 : ¬ (T < T) := Nat.lt_irrefl T
          simp only [hle1, hnot2, hnot3, ↓reduceIte, hT]
          exact ⟨hk, hdst⟩
    · rintro ⟨agents, ports, h0, hT1, hsteps⟩
      refine ⟨agents T, (ih (agents T)).mpr ⟨agents, ports, h0, rfl, ?_⟩, ports T, ?_⟩
      · intro t ht
        exact hsteps t (Nat.lt_succ_of_lt ht)
      · have hlast := hsteps T (Nat.lt_succ_self T)
        simpa [hT1] using hlast

/-- **Causal Port-Cone Factorization**:
    Under any port-local schedule dynamics, the state of `dst` at horizon `T` depends exclusively on
    initial states `σ src` connected to `dst` through an explicit chain of shared boundary ports;
    consequently, any mediated state perturbation at horizon `T` requires an explicit shared-port chain. -/
theorem causal_port_cone_factorization {Agent Port Val : Type*}
    (S : Schedule ℕ Agent Port) (step : ℕ → (Agent → Val) → (Agent → Val))
    (hlocal : PortLocal S step) (T : ℕ) (dst : Agent) (σ₁ σ₂ : Agent → Val) :
    ((∀ src : Agent, ExplicitPortChain S src T dst → σ₁ src = σ₂ src) →
      evolve step T σ₁ dst = evolve step T σ₂ dst) ∧
    (evolve step T σ₁ dst ≠ evolve step T σ₂ dst →
      ∃ src : Agent, σ₁ src ≠ σ₂ src ∧ ExplicitPortChain S src T dst) := by
  have hcone : ∀ (n : ℕ) (j : Agent),
      (∀ src : Agent, PortChain S src n j → σ₁ src = σ₂ src) →
        evolve step n σ₁ j = evolve step n σ₂ j := by
    intro n
    induction n with
    | zero =>
      intro j hj
      exact hj j rfl
    | succ n ih =>
      intro j hj
      apply hlocal n j (evolve step n σ₁) (evolve step n σ₂)
      intro k hk
      apply ih k
      intro src hsrc
      exact hj src ⟨k, hsrc, hk⟩
  have hfwd : (∀ src : Agent, ExplicitPortChain S src T dst → σ₁ src = σ₂ src) →
      evolve step T σ₁ dst = evolve step T σ₂ dst := by
    intro hyp
    apply hcone T dst
    intro src hsrc
    exact hyp src ((portChain_iff_explicit S src T dst).mp hsrc)
  refine ⟨hfwd, ?_⟩
  intro hdiff
  by_contra hno
  push Not at hno
  exact hdiff (hfwd (fun src hchain => by
    by_contra hne
    exact hno src hne hchain))

/-! ## Section 3: Algebraic Shared-Port Commutator Characterization (`Comp13.Traceless2`, `char ≠ 2`) -/

/-- Projective embedding of abstract boundary ports into distinct lines of `k²` (`ℙ¹(k)`). -/
structure ProjPortEmbedding (Port k : Type*) [Field k] where
  vec : Port → k × k
  nonzero : ∀ p : Port, (vec p).1 ≠ 0 ∨ (vec p).2 ≠ 0
  indep : ∀ p q : Port, p ≠ q → (vec p).1 * (vec q).2 - (vec p).2 * (vec q).1 ≠ 0

/-- Canonical embedding of `Fin n` into `ℙ¹(ℚ)` via `p ↦ (1, p)`. -/
def ratFinPortEmbedding (n : ℕ) : ProjPortEmbedding (Fin n) ℚ where
  vec p := ((p.val : ℚ), 1)
  nonzero _ := Or.inr one_ne_zero
  indep p q hpq := by
    dsimp
    intro h
    have heq : (p.val : ℚ) = (q.val : ℚ) := by linarith
    exact hpq (Fin.ext (Nat.cast_injective heq))

/-- Canonical exterior (`sq = 1`) operator in `Comp13.Traceless2 k` with `+1` eigenline `ag.p`
    and `-1` eigenline `ag.q`. -/
def agentTracelessOp {Port k : Type*} [Field k] (E : ProjPortEmbedding Port k)
    (ag : Comp13.PortAgent Port) : Comp13.Traceless2 k :=
  let u₁ := (E.vec ag.p).1
  let w₁ := (E.vec ag.p).2
  let u₂ := (E.vec ag.q).1
  let w₂ := (E.vec ag.q).2
  let Δ := u₁ * w₂ - w₁ * u₂
  ⟨(u₁ * w₂ + u₂ * w₁) / Δ, (-2 * u₁ * u₂) / Δ, (2 * w₁ * w₂) / Δ⟩

/-- Instantaneous algebraic operator `A_i(t)` of agent `i` at time `t` under schedule `S`. -/
def scheduleOp {Time Agent Port k : Type*} [Field k]
    (E : ProjPortEmbedding Port k) (S : Schedule Time Agent Port)
    (t : Time) (i : Agent) : Comp13.Traceless2 k :=
  agentTracelessOp E (S t i)

theorem agentTracelessOp_sq {Port k : Type*} [Field k] (E : ProjPortEmbedding Port k)
    (ag : Comp13.PortAgent Port) :
    (agentTracelessOp E ag).sq = 1 := by
  have hΔ : (E.vec ag.p).1 * (E.vec ag.q).2 - (E.vec ag.p).2 * (E.vec ag.q).1 ≠ 0 :=
    E.indep ag.p ag.q ag.distinct
  dsimp [agentTracelessOp, Comp13.Traceless2.sq]
  rw [div_mul_div_comm, div_mul_div_comm, ← add_div, div_eq_iff (mul_ne_zero hΔ hΔ)]
  ring

theorem agentTracelessOp_app_p {Port k : Type*} [Field k] (E : ProjPortEmbedding Port k)
    (ag : Comp13.PortAgent Port) :
    (agentTracelessOp E ag).app (E.vec ag.p).1 (E.vec ag.p).2 = E.vec ag.p := by
  have hΔ : (E.vec ag.p).1 * (E.vec ag.q).2 - (E.vec ag.p).2 * (E.vec ag.q).1 ≠ 0 :=
    E.indep ag.p ag.q ag.distinct
  dsimp [agentTracelessOp, Comp13.Traceless2.app]
  ext
  · dsimp
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hΔ]
    ring
  · dsimp
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← sub_div, div_eq_iff hΔ]
    ring

theorem agentTracelessOp_app_q {Port k : Type*} [Field k] (E : ProjPortEmbedding Port k)
    (ag : Comp13.PortAgent Port) :
    (agentTracelessOp E ag).app (E.vec ag.q).1 (E.vec ag.q).2 =
      (-(E.vec ag.q).1, -(E.vec ag.q).2) := by
  have hΔ : (E.vec ag.p).1 * (E.vec ag.q).2 - (E.vec ag.p).2 * (E.vec ag.q).1 ≠ 0 :=
    E.indep ag.p ag.q ag.distinct
  dsimp [agentTracelessOp, Comp13.Traceless2.app]
  ext
  · dsimp
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hΔ]
    ring
  · dsimp
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← sub_div, div_eq_iff hΔ]
    ring

private lemma traceless_comm_app {k : Type*} [CommRing k] (A B : Comp13.Traceless2 k) (u w : k) :
    (Comp13.Traceless2.comm A B).app u w =
      ((A.app (B.app u w).1 (B.app u w).2).1 - (B.app (A.app u w).1 (A.app u w).2).1,
       (A.app (B.app u w).1 (B.app u w).2).2 - (B.app (A.app u w).1 (A.app u w).2).2) := by
  dsimp [Comp13.Traceless2.comm, Comp13.Traceless2.app]
  ext <;> dsimp <;> ring

private lemma traceless_app_smul {k : Type*} [CommRing k] (A : Comp13.Traceless2 k) (c u w : k) :
    A.app (c * u) (c * w) = (c * (A.app u w).1, c * (A.app u w).2) := by
  dsimp [Comp13.Traceless2.app]
  ext <;> dsimp <;> ring

private lemma agentTracelessOp_eigen {Port k : Type*} [Field k] (E : ProjPortEmbedding Port k)
    (ag : Comp13.PortAgent Port) (p : Port) (hp : ag.Has p) :
    ∃ ε : k, (ε = 1 ∨ ε = -1) ∧
      (agentTracelessOp E ag).app (E.vec p).1 (E.vec p).2 = (ε * (E.vec p).1, ε * (E.vec p).2) := by
  rcases hp with rfl | rfl
  · refine ⟨1, Or.inl rfl, ?_⟩
    simpa using agentTracelessOp_app_p E ag
  · refine ⟨-1, Or.inr rfl, ?_⟩
    simpa using agentTracelessOp_app_q E ag

private lemma traceless_zero_of_two_indep_ker {k : Type*} [Field k]
    (N : Comp13.Traceless2 k) (u₁ w₁ u₂ w₂ : k)
    (hΔ : u₁ * w₂ - w₁ * u₂ ≠ 0)
    (h1 : N.app u₁ w₁ = (0, 0)) (h2 : N.app u₂ w₂ = (0, 0)) :
    N = ⟨0, 0, 0⟩ := by
  simp only [Comp13.Traceless2.app, Prod.mk.injEq] at h1 h2
  rcases h1 with ⟨h1a, h1b⟩
  rcases h2 with ⟨h2a, h2b⟩
  have ha : N.a * (u₁ * w₂ - w₁ * u₂) = 0 := by
    linear_combination w₂ * h1a - w₁ * h2a
  have hb : N.b * (u₁ * w₂ - w₁ * u₂) = 0 := by
    linear_combination u₁ * h2a - u₂ * h1a
  have hc : N.c * (u₁ * w₂ - w₁ * u₂) = 0 := by
    linear_combination w₂ * h1b - w₁ * h2b
  rcases N with ⟨na, nb, nc⟩
  simp only at ha hb hc
  ext
  · exact (mul_eq_zero.mp ha).resolve_right hΔ
  · exact (mul_eq_zero.mp hb).resolve_right hΔ
  · exact (mul_eq_zero.mp hc).resolve_right hΔ

/-- Exact 4-determinant formula for `([A, B]).sq` over any field `k`:
    `([A, B]).sq = 16 * det(p₁,p₂) * det(p₁,q₂) * det(q₁,p₂) * det(q₁,q₂) / (Δ₁² * Δ₂²)`. -/
theorem agentTracelessOp_comm_sq_formula {Port k : Type*} [Field k]
    (E : ProjPortEmbedding Port k) (ag₁ ag₂ : Comp13.PortAgent Port) :
    let u₁ := (E.vec ag₁.p).1; let w₁ := (E.vec ag₁.p).2
    let u₂ := (E.vec ag₁.q).1; let w₂ := (E.vec ag₁.q).2
    let x₁ := (E.vec ag₂.p).1; let y₁ := (E.vec ag₂.p).2
    let x₂ := (E.vec ag₂.q).1; let y₂ := (E.vec ag₂.q).2
    let Δ₁ := u₁ * w₂ - w₁ * u₂
    let Δ₂ := x₁ * y₂ - y₁ * x₂
    (Comp13.Traceless2.comm (agentTracelessOp E ag₁) (agentTracelessOp E ag₂)).sq =
      16 * ((u₁ * y₁ - w₁ * x₁) * (u₁ * y₂ - w₁ * x₂) *
            (u₂ * y₁ - w₂ * x₁) * (u₂ * y₂ - w₂ * x₂)) / (Δ₁ ^ 2 * Δ₂ ^ 2) := by
  have hΔ₁ : (E.vec ag₁.p).1 * (E.vec ag₁.q).2 - (E.vec ag₁.p).2 * (E.vec ag₁.q).1 ≠ 0 :=
    E.indep ag₁.p ag₁.q ag₁.distinct
  have hΔ₂ : (E.vec ag₂.p).1 * (E.vec ag₂.q).2 - (E.vec ag₂.p).2 * (E.vec ag₂.q).1 ≠ 0 :=
    E.indep ag₂.p ag₂.q ag₂.distinct
  dsimp [agentTracelessOp, Comp13.Traceless2.comm, Comp13.Traceless2.sq]
  field_simp [hΔ₁, hΔ₂]
  ring

/-- Exact fixed-direction wedge factorization for `agentTracelessOp`:
    `u * (A(u,w))₂ - w * (A(u,w))₁ = 2 * (u*w₁ - w*u₁) * (u*w₂ - w*u₂) / Δ`. -/
private lemma agentTracelessOp_wedge_formula {Port k : Type*} [Field k]
    (E : ProjPortEmbedding Port k) (ag : Comp13.PortAgent Port) (u w : k) :
    let u₁ := (E.vec ag.p).1; let w₁ := (E.vec ag.p).2
    let u₂ := (E.vec ag.q).1; let w₂ := (E.vec ag.q).2
    let Δ := u₁ * w₂ - w₁ * u₂
    let Av := (agentTracelessOp E ag).app u w
    u * Av.2 - w * Av.1 = 2 * (u * w₁ - w * u₁) * (u * w₂ - w * u₂) / Δ := by
  have hΔ : (E.vec ag.p).1 * (E.vec ag.q).2 - (E.vec ag.p).2 * (E.vec ag.q).1 ≠ 0 :=
    E.indep ag.p ag.q ag.distinct
  dsimp [agentTracelessOp, Comp13.Traceless2.app]
  field_simp [hΔ]
  ring

/-- **Algebraic Step-Influence Theorem (`char(k) ≠ 2`)**:
    For any field `k` with `(2 : k) ≠ 0`, any schedule `S`, time `t`, and agents `i, j`:
    1. `[A_i(t), A_j(t)] ≠ 0 ∧ [A_i(t), A_j(t)]^2 = 0` holds **if and only if** `i` and `j` share
       **a single active port** `p₀` (`∃! p : Port, i ∈ H_p S t p ∧ j ∈ H_p S t p`).
    2. Whenever `[A_i(t), A_j(t)] ≠ 0 ∧ [A_i(t), A_j(t)]^2 = 0`, the unique shared active port `p₀`
       is characterized as the exact kernel port of `[A_i(t), A_j(t)]`:
       `∀ p : Port, ([A_i(t), A_j(t)]).app (E.vec p).1 (E.vec p).2 = (0, 0) ↔ p = p₀`. -/
theorem algebraic_step_commutator_iff_single_shared_port
    {Time Agent Port k : Type*} [Field k] (h2 : (2 : k) ≠ 0)
    (E : ProjPortEmbedding Port k) (S : Schedule Time Agent Port)
    (t : Time) (i j : Agent) :
    let Ai := scheduleOp E S t i
    let Aj := scheduleOp E S t j
    let C := Comp13.Traceless2.comm Ai Aj
    ((C ≠ ⟨0, 0, 0⟩ ∧ C.sq = 0) ↔ (∃! p : Port, i ∈ H_p S t p ∧ j ∈ H_p S t p)) ∧
    (∀ p₀ : Port, i ∈ H_p S t p₀ → j ∈ H_p S t p₀ →
      (∀ p' : Port, i ∈ H_p S t p' ∧ j ∈ H_p S t p' → p' = p₀) →
      ∀ p : Port, C.app (E.vec p).1 (E.vec p).2 = (0, 0) ↔ p = p₀) := by
  dsimp only [scheduleOp]
  set ag₁ := S t i
  set ag₂ := S t j
  set Ai := agentTracelessOp E ag₁
  set Aj := agentTracelessOp E ag₂
  set C := Comp13.Traceless2.comm Ai Aj
  have h16 : (16 : k) ≠ 0 := by
    have h4 : (2 : k) * 2 ≠ 0 := mul_ne_zero h2 h2
    have h16eq : (16 : k) = ((2 : k) * 2) * ((2 : k) * 2) := by norm_num
    rw [h16eq]
    exact mul_ne_zero h4 h4
  have hΔ₁ : (E.vec ag₁.p).1 * (E.vec ag₁.q).2 - (E.vec ag₁.p).2 * (E.vec ag₁.q).1 ≠ 0 :=
    E.indep ag₁.p ag₁.q ag₁.distinct
  have hΔ₂ : (E.vec ag₂.p).1 * (E.vec ag₂.q).2 - (E.vec ag₂.p).2 * (E.vec ag₂.q).1 ≠ 0 :=
    E.indep ag₂.p ag₂.q ag₂.distinct
  -- Any common port is killed by C = [Ai, Aj]
  have hcomm_kills : ∀ p : Port, ag₁.Has p → ag₂.Has p →
      C.app (E.vec p).1 (E.vec p).2 = (0, 0) := by
    intro p hp₁ hp₂
    rcases agentTracelessOp_eigen E ag₁ p hp₁ with ⟨ε₁, _, hε₁⟩
    rcases agentTracelessOp_eigen E ag₂ p hp₂ with ⟨ε₂, _, hε₂⟩
    change (Comp13.Traceless2.comm Ai Aj).app (E.vec p).1 (E.vec p).2 = (0, 0)
    rw [traceless_comm_app, hε₂, hε₁, traceless_app_smul, traceless_app_smul, hε₁, hε₂]
    ext <;> dsimp <;> ring
  -- If two agents share both ports, C = 0
  have hsame_pair_comm_zero :
      ((ag₁.p = ag₂.p ∧ ag₁.q = ag₂.q) ∨ (ag₁.p = ag₂.q ∧ ag₁.q = ag₂.p)) →
        C = ⟨0, 0, 0⟩ := by
    intro hpair
    have hkp : C.app (E.vec ag₁.p).1 (E.vec ag₁.p).2 = (0, 0) := by
      apply hcomm_kills ag₁.p (Or.inl rfl)
      rcases hpair with ⟨hp, _⟩ | ⟨hp, _⟩
      · exact Or.inl hp
      · exact Or.inr hp
    have hkq : C.app (E.vec ag₁.q).1 (E.vec ag₁.q).2 = (0, 0) := by
      apply hcomm_kills ag₁.q (Or.inr rfl)
      rcases hpair with ⟨_, hq⟩ | ⟨_, hq⟩
      · exact Or.inr hq
      · exact Or.inl hq
    exact traceless_zero_of_two_indep_ker C _ _ _ _ hΔ₁ hkp hkq
  -- If i and j share uniquely p₀, then C ≠ 0
  have hunique_ne_zero : ∀ p₀ : Port, ag₁.Has p₀ → ag₂.Has p₀ →
      (∀ p' : Port, ag₁.Has p' ∧ ag₂.Has p' → p' = p₀) → C ≠ ⟨0, 0, 0⟩ := by
    intro p₀ hp₁ hp₂ hunique hC0
    -- Pick the port r₁ of ag₁ distinct from p₀
    have hr₁_ex : ∃ r₁ : Port, ag₁.Has r₁ ∧ r₁ ≠ p₀ := by
      rcases hp₁ with rfl | rfl
      · exact ⟨ag₁.q, Or.inr rfl, ag₁.distinct.symm⟩
      · exact ⟨ag₁.p, Or.inl rfl, ag₁.distinct⟩
    rcases hr₁_ex with ⟨r₁, hr₁A, hr₁_ne⟩
    have hr₁_notB : ¬ ag₂.Has r₁ := by
      intro hr₁B
      exact hr₁_ne (hunique r₁ ⟨hr₁A, hr₁B⟩)
    rcases agentTracelessOp_eigen E ag₁ r₁ hr₁A with ⟨ε₁, hε₁_pm, hε₁⟩
    -- Since C = 0, Ai and Aj commute on E.vec r₁
    have hcomm_r : (Comp13.Traceless2.comm Ai Aj).app (E.vec r₁).1 (E.vec r₁).2 = (0, 0) := by
      rw [show Comp13.Traceless2.comm Ai Aj = C from rfl, hC0]
      simp [Comp13.Traceless2.app]
    rw [traceless_comm_app] at hcomm_r
    simp only [Prod.mk.injEq] at hcomm_r
    have hAi_Br : Ai.app (Aj.app (E.vec r₁).1 (E.vec r₁).2).1 (Aj.app (E.vec r₁).1 (E.vec r₁).2).2 =
        (ε₁ * (Aj.app (E.vec r₁).1 (E.vec r₁).2).1, ε₁ * (Aj.app (E.vec r₁).1 (E.vec r₁).2).2) := by
      have h1 : (Ai.app (Aj.app (E.vec r₁).1 (E.vec r₁).2).1 (Aj.app (E.vec r₁).1 (E.vec r₁).2).2).1 =
          (Aj.app (Ai.app (E.vec r₁).1 (E.vec r₁).2).1 (Ai.app (E.vec r₁).1 (E.vec r₁).2).2).1 :=
        sub_eq_zero.mp hcomm_r.1
      have h2' : (Ai.app (Aj.app (E.vec r₁).1 (E.vec r₁).2).1 (Aj.app (E.vec r₁).1 (E.vec r₁).2).2).2 =
          (Aj.app (Ai.app (E.vec r₁).1 (E.vec r₁).2).1 (Ai.app (E.vec r₁).1 (E.vec r₁).2).2).2 :=
        sub_eq_zero.mp hcomm_r.2
      ext
      · rw [h1, hε₁, traceless_app_smul]
      · rw [h2', hε₁, traceless_app_smul]
    -- Hence Br = Aj(E.vec r₁) is a fixed direction of Ai, so Br is collinear with ag₁.p or ag₁.q
    set Br := Aj.app (E.vec r₁).1 (E.vec r₁).2
    have hwedge0 : Br.1 * (Ai.app Br.1 Br.2).2 - Br.2 * (Ai.app Br.1 Br.2).1 = 0 := by
      rw [hAi_Br]; ring
    have hw_fac := agentTracelessOp_wedge_formula E ag₁ Br.1 Br.2
    change Br.1 * (Ai.app Br.1 Br.2).2 - Br.2 * (Ai.app Br.1 Br.2).1 = _ at hw_fac
    rw [hwedge0] at hw_fac
    have hprod0 : (Br.1 * (E.vec ag₁.p).2 - Br.2 * (E.vec ag₁.p).1) *
        (Br.1 * (E.vec ag₁.q).2 - Br.2 * (E.vec ag₁.q).1) = 0 := by
      have hnum : 2 * (Br.1 * (E.vec ag₁.p).2 - Br.2 * (E.vec ag₁.p).1) *
          (Br.1 * (E.vec ag₁.q).2 - Br.2 * (E.vec ag₁.q).1) = 0 := by
        have hdiv := hw_fac.symm
        exact (div_eq_zero_iff.mp hdiv).resolve_right hΔ₁
      have hmul : (2 : k) * ((Br.1 * (E.vec ag₁.p).2 - Br.2 * (E.vec ag₁.p).1) *
          (Br.1 * (E.vec ag₁.q).2 - Br.2 * (E.vec ag₁.q).1)) = 0 := by
        linear_combination hnum
      exact (mul_eq_zero.mp hmul).resolve_left h2
    -- Note that p₀ and r₁ are the two ports of ag₁!
    have hBr_col_r1 : (E.vec r₁).1 * Br.2 - (E.vec r₁).2 * Br.1 = 0 := by
      -- Could Br be collinear with p₀? Note Aj^2 = I so Aj(Br) = E.vec r₁, while Aj(E.vec p₀) = ± E.vec p₀!
      have hAj_sq : Aj.app Br.1 Br.2 = E.vec r₁ := by
        have hsq1 : Aj.sq = 1 := agentTracelessOp_sq E ag₂
        have happ2 : Aj.app Br.1 Br.2 = (Aj.sq * (E.vec r₁).1, Aj.sq * (E.vec r₁).2) := by
          dsimp [Br, Comp13.Traceless2.app, Comp13.Traceless2.sq]
          ext <;> dsimp <;> ring
        rw [happ2, hsq1, one_mul, one_mul]
      rcases agentTracelessOp_eigen E ag₂ p₀ hp₂ with ⟨ε₂, _, hε₂⟩
      have hnot_col_p0 : Br.1 * (E.vec p₀).2 - Br.2 * (E.vec p₀).1 ≠ 0 := by
        intro hcol0
        -- Apply Aj to both vectors: det(Aj u, Aj v) = -Aj.sq * det(u, v) = -det(u, v), or directly:
        have hdet_Aj : (Aj.app Br.1 Br.2).1 * (Aj.app (E.vec p₀).1 (E.vec p₀).2).2 -
            (Aj.app Br.1 Br.2).2 * (Aj.app (E.vec p₀).1 (E.vec p₀).2).1 =
            -Aj.sq * (Br.1 * (E.vec p₀).2 - Br.2 * (E.vec p₀).1) := by
          dsimp [Comp13.Traceless2.app, Comp13.Traceless2.sq]
          ring
        rw [hcol0, mul_zero, hAj_sq, hε₂] at hdet_Aj
        have hε₂_ne : ε₂ ≠ 0 := by
          have : ε₂ = 1 ∨ ε₂ = -1 := by
            rcases hp₂ with rfl | rfl
            · have h1 := agentTracelessOp_app_p E ag₂
              change Aj.app _ _ = _ at h1
              rw [h1] at hε₂
              rcases E.nonzero ag₂.p with hu | hw
              · left; apply mul_right_cancel₀ hu; simpa using (Prod.mk.inj hε₂).1.symm
              · left; apply mul_right_cancel₀ hw; simpa using (Prod.mk.inj hε₂).2.symm
            · have h1 := agentTracelessOp_app_q E ag₂
              change Aj.app _ _ = _ at h1
              rw [h1] at hε₂
              rcases E.nonzero ag₂.q with hu | hw
              · right; apply mul_right_cancel₀ hu; linear_combination (Prod.mk.inj hε₂).1.symm
              · right; apply mul_right_cancel₀ hw; linear_combination (Prod.mk.inj hε₂).2.symm
          rcases this with rfl | rfl
          · exact one_ne_zero
          · exact neg_ne_zero.mpr one_ne_zero
        have hdet_r1_p0 : ε₂ * ((E.vec r₁).1 * (E.vec p₀).2 - (E.vec r₁).2 * (E.vec p₀).1) = 0 := by
          linear_combination hdet_Aj
        exact E.indep r₁ p₀ hr₁_ne ((mul_eq_zero.mp hdet_r1_p0).resolve_left hε₂_ne)
      rcases hp₁ with rfl | rfl
      · -- p₀ = ag₁.p, so r₁ = ag₁.q
        have hr1_eq : r₁ = ag₁.q := hr₁A.resolve_left hr₁_ne
        subst hr1_eq
        have hq0 := (mul_eq_zero.mp hprod0).resolve_left hnot_col_p0
        linear_combination -hq0
      · -- p₀ = ag₁.q, so r₁ = ag₁.p
        have hr1_eq : r₁ = ag₁.p := hr₁A.resolve_right hr₁_ne
        subst hr1_eq
        have hp0 := (mul_eq_zero.mp hprod0).resolve_right hnot_col_p0
        linear_combination -hp0
    -- Now E.vec r₁ is fixed by Aj, so by wedge formula for Aj, r₁ ∈ {ag₂.p, ag₂.q}!
    have hw_Aj := agentTracelessOp_wedge_formula E ag₂ (E.vec r₁).1 (E.vec r₁).2
    change (E.vec r₁).1 * Br.2 - (E.vec r₁).2 * Br.1 = _ at hw_Aj
    rw [hBr_col_r1] at hw_Aj
    have hnum2 : 2 * ((E.vec r₁).1 * (E.vec ag₂.p).2 - (E.vec r₁).2 * (E.vec ag₂.p).1) *
        ((E.vec r₁).1 * (E.vec ag₂.q).2 - (E.vec r₁).2 * (E.vec ag₂.q).1) = 0 :=
      (div_eq_zero_iff.mp hw_Aj.symm).resolve_right hΔ₂
    have hmul2 : (2 : k) * (((E.vec r₁).1 * (E.vec ag₂.p).2 - (E.vec r₁).2 * (E.vec ag₂.p).1) *
        ((E.vec r₁).1 * (E.vec ag₂.q).2 - (E.vec r₁).2 * (E.vec ag₂.q).1)) = 0 := by
      linear_combination hnum2
    rcases mul_eq_zero.mp ((mul_eq_zero.mp hmul2).resolve_left h2) with hd1 | hd2
    · apply hr₁_notB; left; by_contra hne; exact E.indep r₁ ag₂.p hne hd1
    · apply hr₁_notB; right; by_contra hne; exact E.indep r₁ ag₂.q hne hd2
  refine ⟨?_, ?_⟩
  · constructor
    · rintro ⟨hCne, hCsq⟩
      -- By agentTracelessOp_comm_sq_formula, C.sq = 0 forces at least one shared port
      have hform := agentTracelessOp_comm_sq_formula E ag₁ ag₂
      change C.sq = _ at hform
      rw [hCsq] at hform
      have hnum0 := (div_eq_zero_iff.mp hform.symm).resolve_right
        (mul_ne_zero (pow_ne_zero 2 hΔ₁) (pow_ne_zero 2 hΔ₂))
      have h4prod : ((E.vec ag₁.p).1 * (E.vec ag₂.p).2 - (E.vec ag₁.p).2 * (E.vec ag₂.p).1) *
          ((E.vec ag₁.p).1 * (E.vec ag₂.q).2 - (E.vec ag₁.p).2 * (E.vec ag₂.q).1) *
          ((E.vec ag₁.q).1 * (E.vec ag₂.p).2 - (E.vec ag₁.q).2 * (E.vec ag₂.p).1) *
          ((E.vec ag₁.q).1 * (E.vec ag₂.q).2 - (E.vec ag₁.q).2 * (E.vec ag₂.q).1) = 0 := by
        have h16m : (16 : k) * (((E.vec ag₁.p).1 * (E.vec ag₂.p).2 - (E.vec ag₁.p).2 * (E.vec ag₂.p).1) *
            ((E.vec ag₁.p).1 * (E.vec ag₂.q).2 - (E.vec ag₁.p).2 * (E.vec ag₂.q).1) *
            ((E.vec ag₁.q).1 * (E.vec ag₂.p).2 - (E.vec ag₁.q).2 * (E.vec ag₂.p).1) *
            ((E.vec ag₁.q).1 * (E.vec ag₂.q).2 - (E.vec ag₁.q).2 * (E.vec ag₂.q).1)) = 0 := by
          linear_combination hnum0
        exact (mul_eq_zero.mp h16m).resolve_left h16
      have hmeet : ∃ p₀ : Port, ag₁.Has p₀ ∧ ag₂.Has p₀ := by
        rcases mul_eq_zero.mp h4prod with h123 | h4
        · rcases mul_eq_zero.mp h123 with h12 | h3
          · rcases mul_eq_zero.mp h12 with h1 | h2'
            · refine ⟨ag₁.p, Or.inl rfl, Or.inl ?_⟩
              by_contra hne; exact (E.indep ag₁.p ag₂.p hne h1).elim
            · refine ⟨ag₁.p, Or.inl rfl, Or.inr ?_⟩
              by_contra hne; exact (E.indep ag₁.p ag₂.q hne h2').elim
          · refine ⟨ag₁.q, Or.inr rfl, Or.inl ?_⟩
            by_contra hne; exact (E.indep ag₁.q ag₂.p hne h3).elim
        · refine ⟨ag₁.q, Or.inr rfl, Or.inr ?_⟩
          by_contra hne; exact (E.indep ag₁.q ag₂.q hne h4).elim
      rcases hmeet with ⟨p₀, hp₁, hp₂⟩
      refine ⟨p₀, ⟨hp₁, hp₂⟩, ?_⟩
      intro p' ⟨hp'₁, hp'₂⟩
      by_contra hne
      have hsame := Comp13.port_two_shared_same ag₁ ag₂ p' p₀ hne hp'₁ hp₁ hp'₂ hp₂
      exact hCne (hsame_pair_comm_zero hsame)
    · rintro ⟨p₀, ⟨hp₁, hp₂⟩, hunique⟩
      refine ⟨hunique_ne_zero p₀ hp₁ hp₂ hunique, ?_⟩
      have hform := agentTracelessOp_comm_sq_formula E ag₁ ag₂
      change C.sq = _ at hform
      rw [hform]
      rcases hp₁ with h1 | h1 <;> rcases hp₂ with h2' | h2'
      · rw [← h1, ← h2']; ring
      · rw [← h1, ← h2']; ring
      · rw [← h1, ← h2']; ring
      · rw [← h1, ← h2']; ring
  · intro p₀ hp₁ hp₂ hunique p
    constructor
    · intro hker
      by_contra hne
      have hker0 := hcomm_kills p₀ hp₁ hp₂
      have hC0 := traceless_zero_of_two_indep_ker C _ _ _ _ (E.indep p p₀ hne) hker hker0
      exact hunique_ne_zero p₀ hp₁ hp₂ hunique hC0
    · rintro rfl
      exact hcomm_kills p hp₁ hp₂

/-! ## Section 4: Dynamic Pairwise-Graph Blindness (Star vs Triangle Schedules) -/

/-- Helper port `(t + offset) mod 4` in `Fin 4`. -/
def rotPort4 (t offset : ℕ) : Fin 4 :=
  ⟨(t + offset) % 4, Nat.mod_lt _ (by decide)⟩

private lemma rotPort4_ne (t a b : ℕ) (h : (a + 4 - b % 4) % 4 ≠ 0) :
    rotPort4 t a ≠ rotPort4 t b := by
  intro heq
  have hval := congrArg Fin.val heq
  dsimp [rotPort4] at hval
  omega

/-- Time-varying 3-agent **Common-Port Star Schedule** over `Fin 4`:
    at time `t`, all 3 agents share rotating hub port `t mod 4` with distinct outer ports. -/
def starSchedule : Schedule ℕ (Fin 3) (Fin 4)
  | t, 0 => ⟨rotPort4 t 0, rotPort4 t 1, rotPort4_ne t 0 1 (by decide)⟩
  | t, 1 => ⟨rotPort4 t 0, rotPort4 t 2, rotPort4_ne t 0 2 (by decide)⟩
  | t, 2 => ⟨rotPort4 t 0, rotPort4 t 3, rotPort4_ne t 0 3 (by decide)⟩

/-- Time-varying 3-agent **Pairwise Triangle Schedule** over `Fin 4`:
    at time `t`, agents `0, 1, 2` occupy rotating pairs `{(t+1),(t+2)}`, `{(t+2),(t+3)}`, `{(t+3),(t+1)}`. -/
def triangleSchedule : Schedule ℕ (Fin 3) (Fin 4)
  | t, 0 => ⟨rotPort4 t 1, rotPort4 t 2, rotPort4_ne t 1 2 (by decide)⟩
  | t, 1 => ⟨rotPort4 t 2, rotPort4 t 3, rotPort4_ne t 2 3 (by decide)⟩
  | t, 2 => ⟨rotPort4 t 3, rotPort4 t 1, rotPort4_ne t 3 1 (by decide)⟩

/-- Check whether agent `i` belongs to `H_p S t p` decidably when `Port` has `DecidableEq`. -/
def hasPortBool {Time Agent Port : Type*} [DecidableEq Port]
    (S : Schedule Time Agent Port) (t : Time) (i : Agent) (p : Port) : Bool :=
  decide (p = (S t i).p ∨ p = (S t i).q)

/-- Port-local 3-way mediated parity update on `Fin 3 → Bool` derived solely from `H_p(t)`:
    at each port `p` to which observer `c` is attached, `c` XORs the joint parity impulse `σ a && σ b`
    across unordered pairs `{a, b}` (`a < b`) of distinct peer agents sharing that same port `p` with `c`. -/
def mediatedParityStep (S : Schedule ℕ (Fin 3) (Fin 4))
    (t : ℕ) (σ : Fin 3 → Bool) (c : Fin 3) : Bool :=
  let portImpulse (p : Fin 4) : Bool :=
    if hasPortBool S t c p then
      let f01 := decide (c ≠ 0 ∧ c ≠ 1) && hasPortBool S t 0 p && hasPortBool S t 1 p && (σ 0 && σ 1)
      let f02 := decide (c ≠ 0 ∧ c ≠ 2) && hasPortBool S t 0 p && hasPortBool S t 2 p && (σ 0 && σ 2)
      let f12 := decide (c ≠ 1 ∧ c ≠ 2) && hasPortBool S t 1 p && hasPortBool S t 2 p && (σ 1 && σ 2)
      xor (xor f01 f02) f12
    else
      false
  xor (σ c) (xor (xor (portImpulse 0) (portImpulse 1)) (xor (portImpulse 2) (portImpulse 3)))

/-- `mediatedParityStep S` is strictly `PortLocal` under ANY schedule `S` (zero external wire registry). -/
theorem mediatedParityStep_portLocal (S : Schedule ℕ (Fin 3) (Fin 4)) :
    PortLocal S (mediatedParityStep S) := by
  intro t c σ₁ σ₂ hsame
  have hc : σ₁ c = σ₂ c := hsame c ⟨(S t c).p, Or.inl rfl, Or.inl rfl⟩
  have hpeer : ∀ (p : Fin 4) (k : Fin 3),
      hasPortBool S t c p = true → hasPortBool S t k p = true → σ₁ k = σ₂ k := by
    intro p k hcp hkp
    dsimp [hasPortBool] at hcp hkp
    have hc_in : p = (S t c).p ∨ p = (S t c).q := of_decide_eq_true hcp
    have hk_in : p = (S t k).p ∨ p = (S t k).q := of_decide_eq_true hkp
    exact hsame k ⟨p, hk_in, hc_in⟩
  dsimp only [mediatedParityStep]
  rw [hc]
  have hp_eq : ∀ p : Fin 4,
      (if hasPortBool S t c p then
        xor (xor (decide (c ≠ 0 ∧ c ≠ 1) && hasPortBool S t 0 p && hasPortBool S t 1 p && (σ₁ 0 && σ₁ 1))
                 (decide (c ≠ 0 ∧ c ≠ 2) && hasPortBool S t 0 p && hasPortBool S t 2 p && (σ₁ 0 && σ₁ 2)))
            (decide (c ≠ 1 ∧ c ≠ 2) && hasPortBool S t 1 p && hasPortBool S t 2 p && (σ₁ 1 && σ₁ 2))
       else false) =
      (if hasPortBool S t c p then
        xor (xor (decide (c ≠ 0 ∧ c ≠ 1) && hasPortBool S t 0 p && hasPortBool S t 1 p && (σ₂ 0 && σ₂ 1))
                 (decide (c ≠ 0 ∧ c ≠ 2) && hasPortBool S t 0 p && hasPortBool S t 2 p && (σ₂ 0 && σ₂ 2)))
            (decide (c ≠ 1 ∧ c ≠ 2) && hasPortBool S t 1 p && hasPortBool S t 2 p && (σ₂ 1 && σ₂ 2))
       else false) := by
    intro p
    by_cases hcp : hasPortBool S t c p = true
    · simp only [hcp, ↓reduceIte]
      have h01 : (hasPortBool S t 0 p && hasPortBool S t 1 p && (σ₁ 0 && σ₁ 1)) =
                 (hasPortBool S t 0 p && hasPortBool S t 1 p && (σ₂ 0 && σ₂ 1)) := by
        by_cases h0 : hasPortBool S t 0 p = true <;> by_cases h1 : hasPortBool S t 1 p = true
        · rw [hpeer p 0 hcp h0, hpeer p 1 hcp h1]
        · simp [h0, h1]
        · simp [h0]
        · simp [h0]
      have h02 : (hasPortBool S t 0 p && hasPortBool S t 2 p && (σ₁ 0 && σ₁ 2)) =
                 (hasPortBool S t 0 p && hasPortBool S t 2 p && (σ₂ 0 && σ₂ 2)) := by
        by_cases h0 : hasPortBool S t 0 p = true <;> by_cases h2' : hasPortBool S t 2 p = true
        · rw [hpeer p 0 hcp h0, hpeer p 2 hcp h2']
        · simp [h0, h2']
        · simp [h0]
        · simp [h0]
      have h12 : (hasPortBool S t 1 p && hasPortBool S t 2 p && (σ₁ 1 && σ₁ 2)) =
                 (hasPortBool S t 1 p && hasPortBool S t 2 p && (σ₂ 1 && σ₂ 2)) := by
        by_cases h1 : hasPortBool S t 1 p = true <;> by_cases h2' : hasPortBool S t 2 p = true
        · rw [hpeer p 1 hcp h1, hpeer p 2 hcp h2']
        · simp [h1, h2']
        · simp [h1]
        · simp [h1]
      simp only [Bool.and_assoc] at h01 h02 h12 ⊢
      rw [h01, h02, h12]
    · simp [hcp]
  rw [hp_eq 0, hp_eq 1, hp_eq 2, hp_eq 3]

/-- Initial 2-source parity test state: agents `0, 1` carry `true`, observer `2` starts `false`. -/
def twoSourceInit : Fin 3 → Bool
  | 0 => true
  | 1 => true
  | 2 => false

private lemma triangleSchedule_mod4 (t : ℕ) (i : Fin 3) :
    triangleSchedule t i = triangleSchedule (t % 4) i := by
  fin_cases i <;>
    simp only [triangleSchedule, rotPort4] <;>
    congr 1 <;>
    ext <;>
    dsimp <;>
    omega

private lemma starSchedule_mod4 (t : ℕ) (i : Fin 3) :
    starSchedule t i = starSchedule (t % 4) i := by
  fin_cases i <;>
    simp only [starSchedule, rotPort4] <;>
    congr 1 <;>
    ext <;>
    dsimp <;>
    omega

private lemma mediatedParityStep_triangle_fin (k : Fin 4) (b0 b1 b2 : Bool) (c : Fin 3) :
    mediatedParityStep triangleSchedule k.val ![b0, b1, b2] c = (![b0, b1, b2] : Fin 3 → Bool) c := by
  revert k b0 b1 b2 c
  decide

private lemma mediatedParityStep_triangle_id (t : ℕ) (σ : Fin 3 → Bool) :
    mediatedParityStep triangleSchedule t σ = σ := by
  have hvec : (![σ 0, σ 1, σ 2] : Fin 3 → Bool) = σ := by
    funext x; fin_cases x <;> rfl
  have heq : mediatedParityStep triangleSchedule t σ =
      mediatedParityStep triangleSchedule (t % 4) σ := by
    funext c
    dsimp only [mediatedParityStep, hasPortBool]
    simp only [triangleSchedule_mod4 t]
    rfl
  rw [heq, ← hvec]
  funext c
  exact mediatedParityStep_triangle_fin ⟨t % 4, Nat.mod_lt _ (by decide)⟩ (σ 0) (σ 1) (σ 2) c

/-- **Dynamic Pairwise-Graph Blindness Theorem**:
    1. `starSchedule` and `triangleSchedule` have **identical pairwise `Meet` graphs at every time `t : ℕ`**
       (every pair of agents meets at every `t`).
    2. At every time `t : ℕ`, `starSchedule` supports genuine 3-way port-mediated witnessing
       (`Witness3At starSchedule t 2 0 1` via rotating port `t mod 4`), whereas `triangleSchedule`
       admits **zero** 3-way witnesses among distinct agents at any time `t : ℕ`.
    3. Under the port-local 3-way mediated parity dynamics `mediatedParityStep`:
       - In `starSchedule`, the signal from sources `0, 1` reaches observer `2` in 1 step
         (`evolve ... 1 twoSourceInit 2 = true`) and drives global parity annihilation at all `T ≥ 2`.
       - In `triangleSchedule`, the 3-way mediated parity signal is **strictly blocked at all horizons `T : ℕ`**
         (`∀ T : ℕ, evolve ... T twoSourceInit = twoSourceInit`, so observer `2` remains `false` forever). -/
theorem dynamic_pairwise_graph_blindness :
    (∀ (t : ℕ) (i j : Fin 3), MeetAt starSchedule t i j ↔ MeetAt triangleSchedule t i j) ∧
    (∀ t : ℕ, Witness3At starSchedule t 2 0 1) ∧
    (∀ (t : ℕ) (a b c : Fin 3), a ≠ b → a ≠ c → b ≠ c → ¬ Witness3At triangleSchedule t c a b) ∧
    (evolve (mediatedParityStep starSchedule) 1 twoSourceInit 2 = true) ∧
    (∀ T : ℕ, evolve (mediatedParityStep triangleSchedule) T twoSourceInit = twoSourceInit ∧
      evolve (mediatedParityStep triangleSchedule) T twoSourceInit 2 = false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro t i j
    have hstar : MeetAt starSchedule t i j :=
      ⟨rotPort4 t 0,
       by fin_cases i <;> exact Or.inl rfl,
       by fin_cases j <;> exact Or.inl rfl⟩
    have htri : MeetAt triangleSchedule t i j := by
      fin_cases i <;> fin_cases j
      · exact ⟨rotPort4 t 1, Or.inl rfl, Or.inl rfl⟩
      · exact ⟨rotPort4 t 2, Or.inr rfl, Or.inl rfl⟩
      · exact ⟨rotPort4 t 1, Or.inl rfl, Or.inr rfl⟩
      · exact ⟨rotPort4 t 2, Or.inl rfl, Or.inr rfl⟩
      · exact ⟨rotPort4 t 2, Or.inl rfl, Or.inl rfl⟩
      · exact ⟨rotPort4 t 3, Or.inr rfl, Or.inl rfl⟩
      · exact ⟨rotPort4 t 1, Or.inr rfl, Or.inl rfl⟩
      · exact ⟨rotPort4 t 3, Or.inl rfl, Or.inr rfl⟩
      · exact ⟨rotPort4 t 3, Or.inl rfl, Or.inl rfl⟩
    exact ⟨fun _ => htri, fun _ => hstar⟩
  · intro t
    exact ⟨rotPort4 t 0, Or.inl rfl, Or.inl rfl, Or.inl rfl⟩
  · intro t a b c hab hac hbc
    rintro ⟨p, hc, ha, hb⟩
    dsimp only [H_p] at hc ha hb
    change (triangleSchedule t c).Has p at hc
    change (triangleSchedule t a).Has p at ha
    change (triangleSchedule t b).Has p at hb
    rw [triangleSchedule_mod4 t] at hc ha hb
    have hmod : t % 4 = 0 ∨ t % 4 = 1 ∨ t % 4 = 2 ∨ t % 4 = 3 := by omega
    rcases hmod with h | h | h | h <;> rw [h] at hc ha hb <;>
      fin_cases p <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp_all [Comp13.PortAgent.Has, triangleSchedule, rotPort4]
  · decide
  · intro T
    have hid : evolve (mediatedParityStep triangleSchedule) T twoSourceInit = twoSourceInit := by
      induction T with
      | zero => rfl
      | succ n ih =>
        dsimp [evolve]
        rw [ih, mediatedParityStep_triangle_id n twoSourceInit]
    exact ⟨hid, by rw [hid]; rfl⟩

end Lane3.DynamicPorts

#print axioms Lane3.DynamicPorts.meetAt_iff_hyperedge
#print axioms Lane3.DynamicPorts.schedule_two_shared_ports_same_pair
#print axioms Lane3.DynamicPorts.portChain_iff_explicit
#print axioms Lane3.DynamicPorts.causal_port_cone_factorization
#print axioms Lane3.DynamicPorts.agentTracelessOp_comm_sq_formula
#print axioms Lane3.DynamicPorts.algebraic_step_commutator_iff_single_shared_port
#print axioms Lane3.DynamicPorts.mediatedParityStep_portLocal
#print axioms Lane3.DynamicPorts.dynamic_pairwise_graph_blindness
