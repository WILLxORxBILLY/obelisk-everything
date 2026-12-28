import Cone
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Pi

namespace Census
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {p : V → ℝ}

/-- Most rows admit a finite classification at each accuracy. A test silent
on all those rows as probes has little chance of a response. -/
def Approx (B : LinearMap.BilinForm F V) (p : V → ℝ) : Prop :=
  ∀ a : ℝ, 0 < a → ∃ (n : ℕ) (G : Set V) (code : V → Fin n),
    (∀ x ∈ G, ∀ y ∈ G, code x = code y → p (x+y) < a) ∧
    (∀ z, (∀ t ∈ G, B z t = 0) → p z < a)

theorem panel {G : Set V} [Finite G]
    (sees : ∀ z, (∀ t ∈ G, B z t = 0) → z = 0) : Finite V := by
  let f : V → (G → F) := fun z t => B z t.val
  apply Finite.of_injective f
  intro x y e
  apply sum_zero.mp
  apply sees
  intro t ht
  have eq : B x t = B y t := congrFun e ⟨t,ht⟩
  rw [map_add,LinearMap.add_apply,eq,double]

theorem reciprocal (ap : Approx B p) {d : ℝ} (pos : 0 < d)
    (floorBound : ∀ x, x ≠ 0 → d ≤ p x) : Finite V := by
  obtain ⟨n,G,code,agree,tail⟩ := ap d pos
  have small (z : V) (h : p z < d) : z = 0 := by
    by_contra nz
    exact (floorBound z nz).not_gt h
  have : Finite G := by
    apply Finite.of_injective (fun x : G => code x)
    intro x y h
    exact Subtype.ext (sum_zero.mp (small _ (agree x x.property y y.property h)))
  exact panel (B := B) (G := G) (fun z h => small z (tail z h))

theorem rare [Infinite V] (ap : Approx B p) {d : ℝ} (pos : 0 < d) :
    ∃ x, x ≠ 0 ∧ p x < d := by
  by_contra! h
  have : Finite V := reciprocal ap pos h
  exact not_finite V

theorem boundedGain (alt : B.IsAlt) (nd : B.Nondegenerate) (ap : Approx B p)
    {K : ℝ} (kp : 0 < K) (gain : ∀ q x, p (turn B q x) ≤ K * p x)
    {y : V} (hy : y ≠ 0) (py : 0 < p y) : Finite V := by
  apply reciprocal ap (div_pos py (mul_pos kp kp))
  intro x hx
  obtain ⟨u,v,e⟩ := Separation.transitive alt nd hx hy
  rw [div_le_iff₀ (mul_pos kp kp),mul_comm (p x),mul_assoc,← e]
  exact (gain v _).trans (mul_le_mul_of_nonneg_left (gain u x) kp.le)

/-- The analytic neighbor estimate is a hypothesis, proved in the text. -/
theorem halfSwing (alt : B.IsAlt) (ap : Approx B p)
    (neighbors : ∀ x, x ≠ 0 → ∀ r : ℝ, r < 1/2 → ∃ y, B x y = 1 ∧ r < p y)
    {A : ℝ} (bound : A < 1/2) (swing : ∀ q x, p (turn B q x) ≤ p x + A) :
    Finite V := by
  apply reciprocal ap (sub_pos.mpr bound)
  intro x hx
  by_contra! low
  obtain ⟨y,h,e⟩ := neighbors x hx (p x + A) (by linarith)
  have g := swing (x+y) x
  rw [Separation.swapEdge alt h] at g
  exact g.not_gt e

#print axioms panel
#print axioms reciprocal
#print axioms rare
#print axioms boundedGain
#print axioms halfSwing
end
end Census
