import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace Process
open Finset
set_option autoImplicit false

/-- Distinct edges may have the same endpoints. An edge can encode a state and a legal action. -/
structure Graph (V E : Type*) where
  src : E → V
  dst : E → V

variable {V E : Type*} (G : Graph V E)

inductive Walk : V → V → Type _ where
  | nil (x : V) : Walk x x
  | cons (e : E) {z : V} (p : Walk (G.dst e) z) : Walk (G.src e) z

def Strong : Prop := ∀ x y : V, Nonempty (Walk G x y)

def Potential (r : E → ℝ) (P : V → ℝ) : Prop :=
  ∀ e, r e = P (G.dst e) - P (G.src e)

variable {G} {x y z : V}

def Walk.cost {x y : V} (r : E → ℝ) : Walk G x y → ℝ
  | .nil _ => 0
  | .cons e p => r e + p.cost r

def Walk.join {x y z : V} (p : Walk G x y) (q : Walk G y z) : Walk G x z :=
  match p with
  | .nil _ => q
  | .cons e s => .cons e (s.join q)

theorem Walk.cost_join (p : Walk G x y) (q : Walk G y z) (r : E → ℝ) :
    (p.join q).cost r = p.cost r + q.cost r := by
  induction p with
  | nil => simp [join, cost]
  | cons e s ih => simp [join, cost, ih, add_assoc]

def Walk.laps (p : Walk G x x) : ℕ → Walk G x x
  | 0 => .nil x
  | n+1 => p.join (p.laps n)

theorem Walk.cost_laps (p : Walk G x x) (n : ℕ) (r : E → ℝ) :
    (p.laps n).cost r = n * p.cost r := by
  induction n with
  | zero => simp [laps, cost]
  | succ k ih => rw [laps, cost_join, ih, Nat.cast_succ]; ring

theorem Walk.telescope (p : Walk G x y) {r : E → ℝ} {P : V → ℝ} (hp : Potential G r P) :
    p.cost r = P y - P x := by
  induction p with
  | nil => simp [cost]
  | cons e q ih => rw [cost, hp, ih]; ring

variable (G) (r : E → ℝ)

def Closed : Prop := ∀ x (p : Walk G x x), p.cost r = 0
def UniformBound : Prop := ∃ K : ℝ, ∀ x y (p : Walk G x y), |p.cost r| ≤ K

/-- One pair of paths per vertex suffices. The tests use only |V| + |E| loops. -/
theorem root_tests (o : V) (outward : ∀ x, Walk G o x) (back : ∀ x, Walk G x o) :
    ((∀ x, ((outward x).join (back x)).cost r = 0) ∧
      (∀ e, ((outward (G.src e)).join (.cons e (back (G.dst e)))).cost r = 0)) ↔
    Potential G r (fun x => (outward x).cost r) := by
  constructor
  · rintro ⟨h, k⟩ e
    have h₁ := h (G.dst e)
    have h₂ := k e
    rw [Walk.cost_join] at h₁
    rw [Walk.cost_join, Walk.cost] at h₂
    linarith
  · intro h
    constructor
    · intro x
      rw [Walk.telescope _ h, sub_self]
    · intro e
      rw [Walk.telescope _ h, sub_self]

theorem closed_iff [Nonempty V] (sc : Strong G) :
    Closed G r ↔ ∃ P, Potential G r P := by
  constructor
  · intro h
    let o : V := Classical.arbitrary V
    let paths (x y : V) := Classical.choice (sc x y)
    exact ⟨_, (root_tests G r o (paths o) (fun x => paths x o)).mp
      ⟨fun _ => h o _, fun _ => h o _⟩⟩
  · rintro ⟨P, hp⟩ x p
    rw [Walk.telescope _ hp, sub_self]

/-- The attained bound is the range of any potential. -/
theorem sharp [Fintype V] [Nonempty V] (sc : Strong G)
    (P : V → ℝ) (hp : Potential G r P) :
    ∃ (u v : V) (q : Walk G u v), q.cost r = P v - P u ∧
      ∀ x y (p : Walk G x y), |p.cost r| ≤ q.cost r := by
  obtain ⟨u, _, hmin⟩ := univ.exists_min_image P univ_nonempty
  obtain ⟨v, _, hmax⟩ := univ.exists_max_image P univ_nonempty
  obtain ⟨q⟩ := sc u v
  refine ⟨u, v, q, q.telescope hp, ?_⟩
  intro x y p
  rw [p.telescope hp, q.telescope hp, abs_le]
  constructor
  · linarith [hmin y (mem_univ _), hmax x (mem_univ _)]
  · exact sub_le_sub (hmax y (mem_univ _)) (hmin x (mem_univ _))

theorem bounded_closed (h : UniformBound G r) : Closed G r := by
  obtain ⟨K, hk⟩ := h
  intro x p
  by_contra hn
  have hp := abs_pos.mpr hn
  obtain ⟨n, hn⟩ := exists_nat_gt (K / |p.cost r|)
  have hm := hk x x (p.laps n)
  rw [Walk.cost_laps, abs_mul, Nat.abs_cast] at hm
  exact (not_lt_of_ge hm) ((div_lt_iff₀ hp).mp hn)

theorem bounded_iff [Fintype V] [Nonempty V] (sc : Strong G) :
    UniformBound G r ↔ Closed G r := by
  refine ⟨bounded_closed G r, fun h => ?_⟩
  obtain ⟨P, hp⟩ := (closed_iff G r sc).mp h
  obtain ⟨_, _, q, _, hq⟩ := sharp G r sc P hp
  exact ⟨q.cost r, hq⟩

section Laws
variable [Fintype E]

/-- A circulation of mass one. Testing all vertex functions includes every singleton indicator. -/
def Stationary (μ : E → ℝ) : Prop :=
  (∀ e, 0 ≤ μ e) ∧ (∑ e, μ e) = 1 ∧
    ∀ P : V → ℝ, ∑ e, μ e * (P (G.dst e) - P (G.src e)) = 0

theorem local_balance [Fintype V] [DecidableEq V] (μ : E → ℝ) :
    (∀ P : V → ℝ, ∑ e, μ e * (P (G.dst e) - P (G.src e)) = 0) ↔
    ∀ x, (∑ e, if G.dst e = x then μ e else 0) =
      (∑ e, if G.src e = x then μ e else 0) := by
  constructor
  · intro h x
    have hi := h (fun y => if y = x then 1 else 0)
    simp only [mul_sub, sum_sub_distrib, sub_eq_zero, mul_ite, mul_one, mul_zero] at hi
    exact hi
  · intro h P
    have group (f : E → V) :
        (∑ e, μ e * P (f e)) = ∑ x, (∑ e, if f e = x then μ e else 0) * P x := by
      simp only [sum_mul]
      rw [sum_comm]
      simp
    simp only [mul_sub, sum_sub_distrib, group, h, sub_self]

variable {G} [DecidableEq E]

def Walk.count (p : Walk G x y) (e : E) : ℝ :=
  p.cost (fun a => if a = e then 1 else 0)

omit [Fintype E] in
theorem Walk.count_nonneg (p : Walk G x y) (e : E) : 0 ≤ p.count e := by
  unfold count
  induction p with
  | nil => exact le_rfl
  | cons _ _ ih => rw [cost]; exact add_nonneg (by split <;> simp) ih

theorem Walk.empirical (p : Walk G x y) :
    (∑ e, p.count e * r e) = p.cost r := by
  unfold count
  induction p with
  | nil => simp [cost]
  | cons a p ih =>
    simp only [cost, add_mul, sum_add_distrib, ih]
    simp

variable (G)

omit [DecidableEq E] in
/-- Universal testing by stationary laws is exact. The reverse direction tests only
the normalized edge counts of a single closed walk at a time. -/
theorem stationary_iff [Nonempty V] (sc : Strong G) :
    (∀ μ, Stationary G μ → ∑ e, μ e * r e = 0) ↔ Closed G r := by
  constructor
  · intro h x p
    classical
    let N := ∑ e, p.count e
    have nn := p.count_nonneg
    by_cases hz : N = 0
    · have empty : ∀ e, p.count e = 0 := by
        simpa only [mem_univ, forall_const] using
          (sum_eq_zero_iff_of_nonneg (s := univ) (fun e _ => nn e)).mp hz
      rw [← p.empirical r]
      simp [empty]
    let μ (e : E) := p.count e / N
    have eq (f : E → ℝ) : (∑ e, μ e * f e) = p.cost f / N := by
      simp only [μ, div_mul_eq_mul_div, ← sum_div, p.empirical]
    have hm : Stationary G μ := by
      refine ⟨fun e => div_nonneg (nn e) (sum_nonneg (fun a _ => nn a)), ?_, ?_⟩
      · simp only [μ, ← sum_div]
        exact div_self hz
      · intro P
        rw [eq, Walk.telescope _ (P := P) (fun _ => rfl), sub_self, zero_div]
    have he := h μ hm
    rw [eq, div_eq_zero_iff] at he
    exact he.resolve_right hz
  · intro h μ hm
    obtain ⟨P, hp⟩ := (closed_iff G r sc).mp h
    unfold Potential at hp
    simp only [hp]
    exact hm.2.2 P
end Laws

#print axioms Walk.cost_join
#print axioms Walk.cost_laps
#print axioms Walk.telescope
#print axioms root_tests
#print axioms closed_iff
#print axioms sharp
#print axioms bounded_closed
#print axioms bounded_iff
#print axioms local_balance
#print axioms Walk.count_nonneg
#print axioms Walk.empirical
#print axioms stationary_iff
end Process
