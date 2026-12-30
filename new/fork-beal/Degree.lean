import Dual

namespace Passage
open Finset
set_option autoImplicit false
variable {I Y : Type} [DecidableEq I] [Fintype I] [DecidableEq Y] [Fintype Y]

/-- Boolean ANF coefficient, with a raw input represented by its support. -/
def coeff (p : Finset I → K) (a : Finset I) := ∑ x ∈ a.powerset, p x

abbrev Layer (I : Type) [Fintype I] (d : Nat) :=
  {a : Finset I // Fintype.card I ≤ a.card + d}

def face (d : Nat) (a : Layer I d) (x : Finset I) : K :=
  if x ⊆ a.val then 1 else 0

theorem face_pair (d : Nat) (a : Layer I d) (g p : Finset I → K) :
    (∑ x, face d a x * g x * p x) = coeff (fun x => g x * p x) a.val := by
  unfold coeff face
  rw [← Fintype.sum_extend_by_zero a.val.powerset]
  simp only [ite_mul,one_mul,zero_mul,mem_powerset]

/-- A mixture of faces of codimension at most d is exactly a
    multilinear polynomial of degree at most d in complemented bits. -/
def Certified (g : Finset I → K) (f : Finset I → Y) (d : Nat) :=
  ∃ c, parity g f (mix (face d) c) = fun _ => 1

theorem cutoff (g : Finset I → K) (f : Finset I → Y) (d : Nat) :
    Certified g f d ↔
    ∀ h : Y → K, (∑ y, h y) ≠ 0 →
      ∃ a : Layer I d, coeff (fun x => g x * h (f x)) a.val ≠ 0 := by
  unfold Certified
  rw [oppositeTests]
  simp only [face_pair]

omit [Fintype Y] in
theorem support {g : Finset I → K} {f : Finset I → Y} {d : Nat} (ok : Certified g f d)
    (y : Y) : ∃ x, g x = 1 ∧ f x = y := by
  obtain ⟨_,p⟩ := ok
  obtain ⟨x,e,m,_⟩ := everyWord p y
  exact ⟨x,e,m⟩

omit [Fintype I] in
theorem constant_of_zero (p : Finset I → K)
    (zero : ∀ s : Finset I, s.Nonempty → coeff p s = 0) (s : Finset I) :
    p s = p ∅ := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with h|h
    · rw [h]
    have e := zero s h
    have total : (∑ _x ∈ s.powerset, p ∅) = 0 := by
      rw [sum_const, card_powerset, nsmul_eq_mul, Nat.cast_pow]
      have : (2 : K) = 0 := by decide
      rw [Nat.cast_ofNat,this,zero_pow (ne_of_gt (card_pos.mpr h)),zero_mul]
    have same : ∑ x ∈ s.powerset.erase s, p x = ∑ _x ∈ s.powerset.erase s, p ∅ := by
      apply sum_congr rfl
      intro x hx
      obtain ⟨ne,sub⟩ := mem_erase.mp hx
      exact ih x (Finset.ssubset_iff_subset_ne.mpr ⟨mem_powerset.mp sub,ne⟩)
    unfold coeff at e
    have mem : s ∈ s.powerset := mem_powerset.mpr (Subset.refl _)
    rw [← add_sum_erase _ _ mem, same] at e
    rw [← add_sum_erase _ _ mem] at total
    exact add_right_cancel (e.trans total.symm)

theorem full_iff (g : Finset I → K) (f : Finset I → Y)
    (even : (∑ _y : Y, (1 : K)) = 0) :
    (∀ y, ∃ x, g x = 1 ∧ f x = y) ↔ Certified g f (Fintype.card I - 1) := by
  refine ⟨?_,fun cert => support cert⟩
  rw [cutoff]
  intro full h odd
  by_contra! miss
  let p := fun x => g x * h (f x)
  have z (s : Finset I) (ne : s.Nonempty) : coeff p s = 0 := by
    have := card_pos.mpr ne
    exact miss ⟨s,by omega⟩
  have a (y : Y) : h y = p ∅ := by
    obtain ⟨x,hx,rfl⟩ := full y
    have e := constant_of_zero p z x
    unfold p at *
    rwa [hx,one_mul] at e
  apply odd
  calc
    _ = ∑ _y : Y, (1 : K) * p ∅ := sum_congr rfl fun y _ => by rw [a y,one_mul]
    _ = 0 := by rw [← sum_mul,even,zero_mul]

#print axioms face_pair
#print axioms cutoff
#print axioms support
#print axioms constant_of_zero
#print axioms full_iff
end Passage
