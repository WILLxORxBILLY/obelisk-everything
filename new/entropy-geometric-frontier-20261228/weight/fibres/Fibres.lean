import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Nonnegative stationary traffic through whole raw fibres. No assumption
of deterministic scheduling, detailed balance or equal record masses. -/
set_option autoImplicit false
noncomputable section
namespace PacketFibres
open Finset

variable {I : Type} [Fintype I] {w : I → I → ℝ}

structure Flow (w : I → I → ℝ) : Prop where
  nn : ∀ i j, 0 ≤ w i j
  balance : ∀ i, ∑ j, w i j = ∑ j, w j i

theorem stationary (h : Flow w) (n : I → ℕ)
    (up : ∀ i j, 0 < w i j → n i ≤ n j) :
    ∀ i j, 0 < w i j → n i = n j := by
  have le (i j : I) : w i j * (n i : ℝ) ≤ w i j * (n j : ℝ) := by
    rcases (h.nn i j).eq_or_lt with e | e
    · rw [← e, zero_mul, zero_mul]
    · exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (up i j e)) e.le
  have eq : ∑ i, ∑ j, w i j * (n i : ℝ) = ∑ i, ∑ j, w i j * (n j : ℝ) := by
    calc
      _ = ∑ i, ∑ j, w j i * (n i : ℝ) := by
        apply sum_congr rfl
        intro i _
        rw [← sum_mul, ← sum_mul, h.balance i]
      _ = _ := sum_comm
  have each := (sum_eq_sum_iff_of_le
    (fun i _ => sum_le_sum (fun j _ => le i j))).mp eq
  intro i j pos
  have e := (sum_eq_sum_iff_of_le (fun t _ => le i t)).mp
    (each i (mem_univ _)) j (mem_univ _)
  exact Nat.cast_inj.mp (mul_left_cancel₀ pos.ne' e)

variable (X : I → Type) [∀ i, Fintype (X i)]

theorem injective_edges (h : Flow w)
    (supported : ∀ i j, 0 < w i j → ∃ f : X i → X j, Function.Injective f) :
    ∀ i j, 0 < w i j → Fintype.card (X i) = Fintype.card (X j) := by
  apply stationary h
  intro i j pos
  obtain ⟨f,hf⟩ := supported i j pos
  exact Fintype.card_le_of_injective f hf

theorem surjective_edges (h : Flow w)
    (supported : ∀ i j, 0 < w i j → ∃ f : X i → X j, Function.Surjective f) :
    ∀ i j, 0 < w i j → Fintype.card (X i) = Fintype.card (X j) := by
  have rev : Flow (fun i j => w j i) := ⟨fun i j => h.nn j i, fun i => (h.balance i).symm⟩
  have down (i j : I) (pos : 0 < w j i) : Fintype.card (X i) ≤ Fintype.card (X j) := by
    obtain ⟨f,hf⟩ := supported j i pos
    exact Fintype.card_le_of_surjective f hf
  intro i j pos
  exact (stationary rev (fun t => Fintype.card (X t)) down j i pos).symm

/-- Multiply traffic inside each size class without changing routing. -/
theorem reweight (h : Flow w) (n : I → ℕ)
    (fixed : ∀ i j, 0 < w i j → n i = n j) (a : ℕ → ℝ) (ha : ∀ m, 0 ≤ a m) :
    Flow (fun i j => a (n i) * w i j) := by
  refine ⟨fun i j => mul_nonneg (ha _) (h.nn i j), ?_⟩
  intro i
  rw [← mul_sum, h.balance i, mul_sum]
  apply sum_congr rfl
  intro j _
  rcases (h.nn j i).eq_or_lt with e | e
  · rw [← e, mul_zero, mul_zero]
  · rw [fixed j i e]

variable {A B : Type} [Fintype A] [Fintype B]

/-- Conditional uniformity, in counting form after clearing denominators. -/
def Uniform [DecidableEq B] (f : A → B) : Prop :=
  ∀ y, (univ.filter (fun x => f x = y)).card * Fintype.card B = Fintype.card A

theorem onto [Nonempty A] [DecidableEq B] {f : A → B} (h : Uniform f) :
    Function.Surjective f := by
  intro y
  have e := h y
  have pos : 0 < (univ.filter (fun x => f x = y)).card := by
    apply Nat.pos_of_ne_zero
    intro he
    rw [he, zero_mul] at e
    exact (Fintype.card_pos (α := A)).ne e
  obtain ⟨x,hx⟩ := card_pos.mp pos
  exact ⟨x,(mem_filter.mp hx).2⟩

theorem uniform_edges [∀ i, Nonempty (X i)] [∀ i, DecidableEq (X i)] (h : Flow w)
    (supported : ∀ i j, 0 < w i j → ∃ f : X i → X j, Uniform f) :
    ∀ i j, 0 < w i j → Fintype.card (X i) = Fintype.card (X j) := by
  apply surjective_edges X h
  intro i j pos
  obtain ⟨f,hf⟩ := supported i j pos
  exact ⟨f,onto hf⟩

/-- Each fresh b-bit seed has at most 2^b outcomes. -/
theorem capacity {b : ℕ} (f : A × Fin (2^b) → B) (hf : Function.Surjective f) :
    Fintype.card B ≤ Fintype.card A * 2^b := by
  simpa only [Fintype.card_prod, Fintype.card_fin] using Fintype.card_le_of_surjective f hf

theorem nine {b : ℕ} (ha : Fintype.card A = 1) (hb : Fintype.card B = 512)
    (f : A × Fin (2^b) → B) (hf : Function.Surjective f) : 9 ≤ b := by
  have le := capacity f hf
  rw [ha, hb, one_mul] at le
  exact (Nat.pow_le_pow_iff_right (a:=2) (by decide)).mp le

/-- Sharp at a fixed flat-to-profile transfer. -/
theorem sharp : Uniform (fun a : Fin 1 × Fin 512 => (a.2 : Fin 512)) := by
  intro y
  have e : (univ.filter (fun a : Fin 1 × Fin 512 => (a.2 : Fin 512) = y)) = {(0,y)} := by
    ext a
    simp [Prod.ext_iff, Subsingleton.elim a.1 0]
  dsimp
  rw [e, card_singleton, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin]

theorem erase : Uniform (fun _ : Fin 512 => (0 : Fin 1)) := by
  intro y
  simp [Subsingleton.elim y 0]

#print axioms sharp
#print axioms erase
#print axioms stationary
#print axioms injective_edges
#print axioms surjective_edges
#print axioms reweight
#print axioms onto
#print axioms uniform_edges
#print axioms capacity
#print axioms nine

end PacketFibres
end
