import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Frequency

/-! One observable, one-sided tests. The terminal permutation is evaluated
    on a copy of the state at every tick. No probabilities on starts. -/
open Finset PacketFrequency
set_option autoImplicit false
namespace Terminal
variable {S J F W : Type} [Fintype S] [Fintype J]

theorem balance (U : J → Equiv.Perm S) (q : S → ℕ) (P : Equiv.Perm S)
    (gain : ∀ x, count U (q ∘ P) x ≤ count U q x) (x : S) :
    count U (q ∘ P) x = count U q x := by
  have e : ∑ z, count U (q ∘ P) z = ∑ z, count U q z := by
    rw [total,total,Fintype.sum_equiv P (q ∘ P) q (fun _ => rfl)]
  exact (sum_eq_sum_iff_of_le (fun z _ => gain z)).mp e x (mem_univ x)

theorem one (U : J → Equiv.Perm S) (q f g : S → ℕ) (P : Equiv.Perm S)
    (change : ∀ z, q (P z) + g z = q z + f z) :
    (∀ x, count U (q ∘ P) x ≤ count U q x) ↔ (∀ x, count U f x = count U g x) := by
  have e (x : S) : count U (q ∘ P) x + count U g x = count U q x + count U f x := by
    unfold count
    rw [← sum_add_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun _ _ => change _
  constructor
  · intro h x
    have b := balance U q P h x
    have t := e x
    omega
  · intro h x
    have b := h x
    have t := e x
    omega

/-- Bit q is one just on signed words other than the reference.
    A sign test changes the excluded atom. A flat test exchanges a
    flat class and a curved class not containing the exception. -/
theorem criterion {A : Type} [Fintype A] (U : J → Equiv.Perm S)
    (q : S → ℕ) (atom : W → S → ℕ) (flat : F → S → ℕ) (ref : W) (v : A → W)
    (p : W → Equiv.Perm S) (b : F → Equiv.Perm S)
    (move : ∀ w z, q (p w z) + atom w z = q z + atom ref z)
    (cross : ∀ i z, q (b i z) + (∑ a, atom (v a) z) = q z + flat i z) :
    ((∀ w x, count U (q ∘ p w) x ≤ count U q x) ∧
     (∀ i x, count U (q ∘ b i) x ≤ count U q x)) ↔
    ((∀ w x, count U (atom w) x = count U (atom ref) x) ∧
     (∀ i x, count U (flat i) x = Fintype.card A * count U (atom ref) x)) := by
  have sig (w : W) := one U q (atom ref) (atom w) (p w) (move w)
  have cmp (i : F) := one U q (flat i) (fun z => ∑ a, atom (v a) z) (b i) (cross i)
  have sub (h : ∀ w x, count U (atom w) x = count U (atom ref) x) (x : S) :
      count U (fun z => ∑ a, atom (v a) z) x = Fintype.card A * count U (atom ref) x := by
    unfold count
    rw [sum_comm]
    change (∑ a, count U (atom (v a)) x) = _
    simp [h]
    exact Or.inl rfl
  constructor
  · rintro ⟨h,k⟩
    have t : ∀ w x, count U (atom w) x = count U (atom ref) x :=
      fun w x => ((sig w).mp (h w) x).symm
    exact ⟨t,fun i x => ((cmp i).mp (k i) x).trans (sub t x)⟩
  · rintro ⟨h,k⟩
    exact ⟨fun w => (sig w).mpr (fun x => (h w x).symm),
      fun i => (cmp i).mpr (fun x => (k i x).trans (sub h x).symm)⟩

#print axioms balance
#print axioms one
#print axioms criterion
end Terminal
