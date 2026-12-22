import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Preservation
variable {Y : Type}
theorem concealed (read : Bool → Y) (eq : read true = read false) :
    ¬ ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro h
  have a : true = false := h true false eq
  cases a

theorem repair (read : Bool → Y) (sep : read true ≠ read false) :
    ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro a b same
  cases a <;> cases b <;> simp_all

theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (agree : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff irr s t).mpr agree
theorem budget (N D K : ℕ) (pos : 1 ≤ N) (need : N-1+3 ≤ K)
    (cap : K+D ≤ D*D+1) : N+1+D ≤ D*D := by omega

theorem half (u v d : ℕ) (sum : u+v=d) (u0 : d ≤ 2*u) (v0 : d ≤ 2*v) :
    u = v ∧ d = 2*u := by omega

theorem accounting (p q f x z : ℝ)
    (ledger : 1 + (x+z)/2 ≤ f) (inputs : -p ≤ x) (outputs : -q ≤ z) :
    1 - f ≤ (p+q)/2 := by linarith

theorem posterior (a c e : ℝ) (nonneg : 0 ≤ a) (likelihood : 0 ≤ c) :
    a*c / (1+a*c) ≤ e ↔ a*c*(1-e) ≤ e := by
  have pos : 0 < 1+a*c := by linarith [mul_nonneg nonneg likelihood]
  rw [div_le_iff₀ pos]
  constructor <;> intro h <;> linarith

theorem overlap (t z x y : ℝ) (hz : t ≤ z)
    (h : z ≤ x ∨ z ≤ y) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    t * min x y ≤ x*y := by
  have hn : 0 ≤ min x y := le_min hx hy
  rcases h with a | a
  · exact mul_le_mul (hz.trans a) (min_le_right _ _) hn hx
  · rw [mul_comm x y]
    exact mul_le_mul (hz.trans a) (min_le_left _ _) hn hy

theorem cone (g h l u v : ℝ) (hg : 0 < g) (one : g ≤ 1)
    (hh : 0 ≤ h) (hl : l ≤ g*h/4)
    (head : (g-2*(g*g/16))*h-l ≤ u)
    (tail : v ≤ g*g/16*(h+l)) :
    g*h/2 ≤ u ∧ v ≤ g*u/4 := by
  have x : g*g*h ≤ g*h := by
    have p := mul_le_mul_of_nonneg_right one (mul_nonneg hg.le hh)
    linarith
  have y : g*h/2 ≤ u := by linarith [mul_nonneg hg.le hh]
  have z : l ≤ h := by linarith [mul_le_mul_of_nonneg_right one hh]
  exact ⟨y, by linarith [mul_le_mul_of_nonneg_left z (mul_nonneg hg.le hg.le),
    mul_le_mul_of_nonneg_left y hg.le]⟩
end Preservation
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Preservation.concealed
#print axioms Preservation.repair
#print axioms Preservation.future
#print axioms Preservation.budget
#print axioms Preservation.half
#print axioms Preservation.accounting
#print axioms Preservation.posterior
#print axioms Preservation.overlap
#print axioms Preservation.cone
