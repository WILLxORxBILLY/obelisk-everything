import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.EquivFin

/-! A timing report private for a signed word must have the same
    histogram on every occurrence block. For a residue clock even equal
    supports on two blocks force equal starting residues if the clock
    modulus exceeds block length. -/
set_option autoImplicit false
namespace SweepClock
open Function

theorem capacity {W D L : Type} [Fintype D] [Fintype L] (query : W → D → L) (w : W)
    (present : ∀ l, ∃ x i, query x i = l)
    (common : ∀ x y l, (∃ i, query x i = l) → ∃ i, query y i = l) :
    Fintype.card L ≤ Fintype.card D := by
  apply Fintype.card_le_of_surjective (query w)
  intro l
  obtain ⟨x, i, e⟩ := present l
  exact common x w l ⟨i,e⟩

theorem full {W D L : Type} [Fintype D] [Fintype L] (query : W → D → L) (w : W)
    (present : ∀ l, ∃ x i, query x i = l)
    (common : ∀ x y l, (∃ i, query x i = l) → ∃ i, query y i = l)
    (eq : Fintype.card L = Fintype.card D) : Bijective (query w) := by
  apply (Fintype.bijective_iff_surjective_and_card _).mpr
  refine ⟨?_,eq.symm⟩
  intro l
  obtain ⟨x,i,e⟩ := present l
  exact common x w l ⟨i,e⟩

def window (p k s l : ℕ) := ∃ i < k, (s+i)%p = l

/-- The unique phase in a short window whose predecessor is absent is the start. -/
theorem first {k p a b : ℕ} (nonzero : 0 < k) (short : k < p)
    (eq : ∀ l, window p k a l ↔ window p k b l) : a%p=b%p := by
  obtain ⟨i,hi,e⟩ := (eq (a%p)).mp ⟨0,nonzero,rfl⟩
  cases i with
  | zero => exact e.symm
  | succ i =>
    obtain ⟨j,hj,f⟩ := (eq ((b+i)%p)).mpr ⟨i,by omega,rfl⟩
    have bad : (a+(j+1))%p = (a+0)%p := by
      rw [← Nat.add_assoc, ← Nat.mod_add_mod, f, Nat.mod_add_mod, Nat.add_assoc, e, Nat.add_zero]
    have he : Nat.ModEq p (j+1) 0 := Nat.ModEq.add_left_cancel' a bad
    change (j+1)%p = 0%p at he
    rw [Nat.mod_eq_of_lt (by omega), Nat.zero_mod] at he
    omega

#print axioms capacity
#print axioms full
#print axioms first
end SweepClock
