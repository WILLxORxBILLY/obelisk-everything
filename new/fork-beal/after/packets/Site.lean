import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators

/- Independent finite-set specialization of the projection proof in
   ../../Cube.lean and ../../Fano.lean, for two sparse receipt sets. -/
namespace SiteReceipt
open Finset
set_option autoImplicit false
abbrev K := ZMod 2
variable {I : Type} [Fintype I] [DecidableEq I]

theorem bit (x : K) : x = 0 ∨ x = 1 := by decide +revert
theorem testEq (x b : K) : x + (1+b) = if x = b then 1 else 0 := by decide +revert

def moment (A : Finset (I → K)) (s : Finset I) := ∑ x ∈ A, ∏ i ∈ s, x i

def word (A : Finset (I → K)) (s : Finset I) (b : I → K) :=
  ∑ x ∈ A, ∏ i ∈ s, (x i + (1+b i))

variable (A B : Finset (I → K))

omit [Fintype I] in
theorem expand (s : Finset I) (b : I → K) :
    word A s b = ∑ t ∈ s.powerset, moment A t * ∏ i ∈ s \ t, (1+b i) := by
  simp only [word, moment, prod_add _ _ s, sum_mul]
  rw [sum_comm]

omit [DecidableEq I] in
theorem full (b : I → K) : word A univ b = if b ∈ A then 1 else 0 := by
  unfold word
  have z (x : I → K) (_ : x ∈ A) (hx : x ≠ b) : (∏ i, (x i + (1+b i))) = 0 := by
    obtain ⟨i,ne⟩ := Function.ne_iff.mp hx
    exact prod_eq_zero (mem_univ i) (by rw [testEq,ite_eq_right ne])
  by_cases h : b ∈ A
  · rw [sum_eq_single_of_mem b h z, ite_eq_left h]
    simp [testEq]
  · rw [ite_eq_right h]
    exact sum_eq_zero (fun x hx => z x hx (fun e => h (e ▸ hx)))

omit [Fintype I] [DecidableEq I] in
theorem absent (s : Finset I) (b : I → K)
    (bad : ∀ x ∈ A, ∃ i ∈ s, x i ≠ b i) : word A s b = 0 := by
  apply sum_eq_zero
  intro x hx
  obtain ⟨i,hi,ne⟩ := bad x hx
  exact prod_eq_zero hi (by rw [testEq,ite_eq_right ne])

theorem sparsePair (r : ℕ) (same : ∀ t : Finset I, t.card ≤ r → moment A t = moment B t)
    (small : A.card + B.card < 2^(r+1)) : A = B := by
  classical
  let U := univ.powerset.filter (fun t : Finset I => moment A t ≠ moment B t)
  by_cases h : U.Nonempty
  · obtain ⟨s,hs,minim⟩ := exists_min_image U Finset.card h
    have diff := (mem_filter.mp hs).2
    have lo : r+1 ≤ s.card := Nat.lt_of_not_ge (fun h => diff (same s h))
    have allWords (b : I → K) : word A s b ≠ word B s b := by
      rw [expand,expand,← sum_erase_add _ _ (mem_powerset_self s),
        ← sum_erase_add _ (fun t => moment B t * _) (mem_powerset_self s)]
      have e : (∑ t ∈ s.powerset.erase s, moment A t * ∏ i ∈ s \ t, (1+b i)) =
          ∑ t ∈ s.powerset.erase s, moment B t * ∏ i ∈ s \ t, (1+b i) := by
        apply sum_congr rfl
        intro t ht
        have eq : moment A t = moment B t := by
          by_contra ne
          have sub := mem_powerset.mp (mem_erase.mp ht).2
          have lt := card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨sub,(mem_erase.mp ht).1⟩)
          exact lt.not_ge (minim t (mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),ne⟩))
        rw [eq]
      rw [e]
      intro h
      exact diff (by simpa using add_left_cancel h)
    have cover : Function.Surjective (fun x : ↥(A ∪ B) => fun i : s => x.val i) := by
      intro b
      let a : I → K := fun i => if hi : i ∈ s then b ⟨i,hi⟩ else 0
      by_contra! miss
      have bad : ∀ x ∈ A ∪ B, ∃ i ∈ s, x i ≠ a i := by
        intro x hx
        obtain ⟨i,ne⟩ := Function.ne_iff.mp (miss ⟨x,hx⟩)
        exact ⟨i,i.property,by simpa [a] using ne⟩
      exact allWords a ((absent A s a (fun x hx => bad x (mem_union_left _ hx))).trans
        (absent B s a (fun x hx => bad x (mem_union_right _ hx))).symm)
    have card := Fintype.card_le_of_surjective _ cover
    rw [Fintype.card_fun,Fintype.card_coe,Fintype.card_coe,ZMod.card] at card
    exact False.elim (small.not_ge ((Nat.pow_le_pow_right (n:=2) (by decide) lo).trans
      (card.trans (card_union_le A B))))
  · ext b
    have eq : word A univ b = word B univ b := by
      rw [expand,expand]
      apply sum_congr rfl
      intro t ht
      have e : moment A t = moment B t := by
        by_contra ne
        exact h ⟨t, mem_filter.mpr ⟨ht,ne⟩⟩
      rw [e]
    rw [full,full] at eq
    split_ifs at eq <;> simp_all

theorem duplicate (x y : K) : y + x + x = y := by decide +revert

theorem obstruction {X Y : Type} (tap : X → Y) (actual : X → Bool)
    (p q : X) (same : tap p = tap q) (diff : actual p ≠ actual q) :
    ¬ ∃ decode : Y → Bool, ∀ x, decode (tap x) = actual x := by
  rintro ⟨decode,ok⟩
  exact diff (((ok p).symm.trans (congrArg decode same)).trans (ok q))

#print axioms sparsePair
#print axioms duplicate
#print axioms obstruction
end SiteReceipt
