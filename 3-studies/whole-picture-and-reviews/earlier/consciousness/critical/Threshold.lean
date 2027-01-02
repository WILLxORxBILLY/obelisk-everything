import Mathlib.Algebra.Group.Even
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Card

/-! The exact thresholds once the admitted charges are a binary
weight ball. The reduction by parity exchange is in the companion note. -/
namespace Threshold
open scoped symmDiff
open Finset
variable {ι : Type} [DecidableEq ι]

def possible (k : ℕ) (s : Finset ι) :=
  ∃ a b : Finset ι, a.card ≤ k ∧ b.card ≤ k ∧ a ∆ b = s

theorem differences (k : ℕ) (s : Finset ι) :
    possible k s ↔ s.card ≤ 2*k := by
  constructor
  · rintro ⟨a,b,ha,hb,rfl⟩
    have sub : (a ∆ b).card ≤ (a ∪ b).card := card_le_card symmDiff_subset_union
    have bd := card_union_le a b
    omega
  · intro h
    obtain ⟨a,ha,sz⟩ := exists_subset_card_eq (min_le_right k s.card)
    have z := card_sdiff_add_card_eq_card ha
    refine ⟨a,s \ a,by omega,by omega,?_⟩
    have disj : Disjoint a (s \ a) :=
      disjoint_left.mpr (fun _ he hn => (mem_sdiff.mp hn).2 he)
    rw [(Finset.symmDiff_eq_union_iff _ _).mpr disj,union_sdiff_of_subset ha]

variable [Fintype ι]
theorem all_differences (k : ℕ) :
    (∀ s : Finset ι, possible k s) ↔ Fintype.card ι ≤ 2*k := by
  constructor
  · intro h
    simpa only [card_univ] using (differences k (univ : Finset ι)).mp (h _)
  · exact fun h s => (differences k s).mpr (le_trans (card_le_univ s) h)

def ball (ι : Type) [Fintype ι] (k : ℕ) : Finset (Finset ι) :=
  univ.filter (fun s => s.card ≤ k)

theorem more_than_half (even : Even (Fintype.card ι)) (k : ℕ) :
    2 ^ Fintype.card ι < 2*(ball ι k).card ↔ Fintype.card ι ≤ 2*k := by
  classical
  let A := ball ι k
  have tot : Aᶜ.card + A.card = 2 ^ Fintype.card ι := by
    rw [card_compl,Fintype.card_finset]
    have le := card_le_univ A
    rw [Fintype.card_finset] at le
    omega
  have yes (s : Finset ι) : s ∈ A ↔ s.card ≤ k := by simp [A,ball]
  have no (s : Finset ι) : s ∈ Aᶜ ↔ k < s.card := by rw [mem_compl,yes,not_le]
  have inj : Function.Injective (fun s : Finset ι => sᶜ) :=
    fun _ _ h => by simpa using congrArg (fun t : Finset ι => tᶜ) h
  change 2 ^ Fintype.card ι < 2*A.card ↔ _
  constructor
  · intro big
    by_contra! small
    have sub : A.image (fun s => sᶜ) ⊆ Aᶜ := by
      intro s hs
      obtain ⟨t,ht,rfl⟩ := mem_image.mp hs
      rw [no,card_compl]
      have := (yes _).mp ht
      omega
    have le := card_le_card sub
    rw [card_image_of_injective _ inj] at le
    omega
  · intro bound
    have sub : Aᶜ.image (fun s => sᶜ) ⊂ A := by
      constructor
      · intro s hs
        obtain ⟨t,ht,rfl⟩ := mem_image.mp hs
        rw [yes,card_compl]
        have := (no _).mp ht
        omega
      · intro back
        obtain ⟨r,hr⟩ := even
        obtain ⟨u,_,hu⟩ := exists_subset_card_eq
          (show r ≤ (univ : Finset ι).card by rw [card_univ]; omega)
        obtain ⟨t,ht,h⟩ := mem_image.mp (back ((yes u).mpr (by omega)))
        have eq := congrArg Finset.card h
        rw [card_compl] at eq
        have := (no _).mp ht
        have := card_le_univ t
        omega
    have lt := card_lt_card sub
    rw [card_image_of_injective _ inj] at lt
    omega

theorem critical (even : Even (Fintype.card ι)) (b : ℕ) :
    (2 ^ Fintype.card ι < 2*(ball ι (2*b+2)).card ↔
      (Fintype.card ι + 3)/4 - 1 ≤ b) ∧
    ((∀ s : Finset ι, possible (2*b+2) s) ↔ (Fintype.card ι + 3)/4 - 1 ≤ b) := by
  rw [more_than_half even,all_differences]
  omega

#print axioms differences
#print axioms all_differences
#print axioms more_than_half
#print axioms critical
end Threshold
