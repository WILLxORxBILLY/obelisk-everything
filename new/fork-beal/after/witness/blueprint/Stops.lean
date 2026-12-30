import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/- Labelled stops, the parity word at all thresholds and its exact product mass.
   No assumptions on processes, sampling or nonzero weights are needed. -/
namespace Passage.Blueprint.Stops
open Finset
set_option autoImplicit false
variable {n : ℕ}

abbrev Draw (n : ℕ) := Fin n → Fin (n+1)

def above (t : Draw n) (j : ℕ) : ℕ := #{i | j < (t i).val}

def Hit (t : Draw n) : Prop :=
  ∀ j : Fin n, above t j.val % 2 = (n - j.val) % 2

instance : DecidablePred (@Hit n) := by
  intro t
  unfold Hit
  infer_instance

def stops (p : Equiv.Perm (Fin n)) : Draw n := fun i => (p i).succ

theorem end_zero (t : Draw n) : above t n = 0 := by
  unfold above
  rw [filter_eq_empty_iff.mpr (by intro i _; omega), card_empty]

/-- If adjacent tails have opposite parity, their separating stop must occur. -/
theorem occurs (t : Draw n) (h : Hit t) (j : Fin n) : ∃ i, t i = j.succ := by
  have next : above t (j.val+1) % 2 = (n - (j.val+1)) % 2 := by
    by_cases l : j.val + 1 < n
    · exact h ⟨_, l⟩
    · rw [show j.val + 1 = n by omega, end_zero, Nat.sub_self]
  by_contra missing
  have tails : above t j.val = above t (j.val+1) := by
    unfold above
    apply congrArg Finset.card
    ext i
    have ne : (t i).val ≠ j.val+1 := fun e => missing ⟨i, Fin.ext e⟩
    simp only [mem_filter, mem_univ, true_and]
    omega
  have now := h j
  omega

/-- Each positive stop occurs at least once and there are only n labelled draws. -/
theorem permutation (t : Draw n) (h : Hit t) : ∃ p, stops p = t := by
  choose f hf using occurs t h
  have inj : Function.Injective f := by
    intro a b e
    exact Fin.succ_inj.mp ((hf a).symm.trans ((congrArg t e).trans (hf b)))
  let e := Equiv.ofBijective f inj.bijective_of_finite
  refine ⟨e.symm, funext fun i => ?_⟩
  have eq : t (e (e.symm i)) = (e.symm i).succ := hf _
  rw [e.apply_symm_apply] at eq
  exact eq.symm

theorem exact_tail (p : Equiv.Perm (Fin n)) (j : Fin n) :
    above (stops p) j.val = n - j.val := by
  rw [← Fin.card_Ici j]
  refine Finset.card_bij (fun i _ => p i) ?_ ?_ ?_
  · intro i hi
    exact mem_Ici.mpr (Nat.le_of_lt_succ (mem_filter.mp hi).2)
  · exact fun _ _ _ _ e => p.injective e
  · intro k hk
    refine ⟨p.symm k, mem_filter.mpr ⟨mem_univ _, ?_⟩, p.apply_symm_apply k⟩
    unfold stops
    rw [p.apply_symm_apply]
    exact Nat.lt_succ_of_le (show j ≤ k from mem_Ici.mp hk)

theorem hit_iff (t : Draw n) : Hit t ↔ ∃ p, stops p = t := by
  refine ⟨permutation t, ?_⟩
  rintro ⟨p,rfl⟩ j
  rw [exact_tail]

noncomputable def labelEquiv (n : ℕ) : Equiv.Perm (Fin n) ≃ {t : Draw n // Hit t} :=
  Equiv.ofBijective (fun p => ⟨stops p,(hit_iff _).mpr ⟨p,rfl⟩⟩) (by
    constructor
    · intro p q e
      have h : stops p = stops q := congrArg Subtype.val e
      exact Equiv.ext (fun i => Fin.succ_inj.mp (congrFun h i))
    · intro t
      obtain ⟨p,h⟩ := permutation t.1 t.2
      exact ⟨p,Subtype.ext h⟩)

theorem exact_count (n : ℕ) :
    Fintype.card {t : Draw n // Hit t} = Nat.factorial n := by
  rw [← Fintype.card_congr (labelEquiv n), Fintype.card_perm, Fintype.card_fin]

/-- Weighted full-word mass is the permanent on the n positive columns.
    Weights may vanish. Row normalization is unnecessary for this identity. -/
theorem exact_mass {R : Type*} [CommSemiring R] (w : Fin n → Fin (n+1) → R) :
    (∑ t : {t : Draw n // Hit t}, ∏ i, w i (t.val i)) =
      ∑ p : Equiv.Perm (Fin n), ∏ i, w i (p i).succ :=
  ((labelEquiv n).sum_comp (fun t => ∏ i, w i (t.val i))).symm

/-- For natural weights, the exact mass is nonzero precisely when
    all entries along some permutation of the positive columns are nonzero. -/
theorem support_iff (w : Fin n → Fin (n+1) → ℕ) :
    (∑ t : {t : Draw n // Hit t}, ∏ i, w i (t.val i)) ≠ 0 ↔
      ∃ p : Equiv.Perm (Fin n), ∀ i, w i (p i).succ ≠ 0 := by
  rw [exact_mass, ne_eq, sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)]
  simp only [mem_univ, forall_const, not_forall, ← ne_eq, prod_ne_zero_iff]

#print axioms end_zero
#print axioms occurs
#print axioms permutation
#print axioms exact_tail
#print axioms hit_iff
#print axioms exact_count
#print axioms exact_mass
#print axioms support_iff
end Passage.Blueprint.Stops
