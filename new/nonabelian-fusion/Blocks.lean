import Mathlib.LinearAlgebra.Eigenspace.Basic
set_option autoImplicit false
namespace NineBlocks
-- Masks in binary order. Columns are 111, 011, 101, 110, 000.
abbrev Mask := Fin 8
abbrev Col := Fin 5

def upper (a : Mask) (q : Col) : Bool :=
  match q.val with
  | 0 => true
  | 1 => a.val.testBit 0
  | 2 => a.val.testBit 1
  | 3 => a.val.testBit 2
  | _ => a == 7

def single (a : Mask) : Bool := a == 1 || a == 2 || a == 4
def live (a : Mask) (q : Col) : Bool := upper a q && !single a

set_option maxHeartbeats 2000000 in
theorem distinguish : ∀ (a b : Mask) (q : Col),
    upper a q → upper b q → (∀ k, live a k = live b k) →
    a = b ∨ (single a ∧ single b ∧ q = 0) := by decide

theorem masks :
    (List.finRange 8).map (fun a => (List.finRange 5).countP (upper a)) =
      [1,2,2,3,2,3,3,5] := by decide

-- In joint column coordinates X a b q is the entry from (b,q) to
-- (a,q), with zeros in absent slots. Commutation with column
-- projectors eliminates all entries between different q beforehand.
variable {K : Type*} [Field K]
def Compatible (R : Mask → Col → Col → K) (X : Mask → Mask → Col → K) :=
  (∀ a b q, X a b q ≠ 0 → upper a q ∧ upper b q) ∧
  (∀ a b q k, R a q k * X a b k = X a b q * R b q k)

def Pattern (X : Mask → Mask → Col → K) :=
  (∀ a b q, X a b q ≠ 0 →
    (a = b ∧ upper a q) ∨ (single a ∧ single b ∧ q = 0)) ∧
  (∀ a q k, live a q → live a k → X a a q = X a a k)

-- Includes all support edges, especially the entry recovered in N §2.
theorem commutant (R : Mask → Col → Col → K)
    (support : ∀ a q k, R a q k ≠ 0 ↔ live a q ∧ live a k)
    (X : Mask → Mask → Col → K) : Compatible R X ↔ Pattern X := by
  constructor
  · rintro ⟨slots,eq⟩
    constructor
    · intro a b q hx
      obtain ⟨ha,hb⟩ := slots a b q hx
      have same (k : Col) : live a k = live b k := by
        apply Bool.eq_iff_iff.mpr
        constructor
        · intro hk
          have hq : live a q := by simp_all [live]
          have h := mul_ne_zero ((support a k q).mpr ⟨hk,hq⟩) hx
          rw [eq] at h
          exact ((support b k q).mp (right_ne_zero_of_mul h)).1
        · intro hk
          have hq : live b q := by simp_all [live]
          have h := mul_ne_zero hx ((support b q k).mpr ⟨hq,hk⟩)
          rw [← eq] at h
          exact ((support a q k).mp (left_ne_zero_of_mul h)).2
      exact (distinguish a b q ha hb same).imp_left (fun e => ⟨e,ha⟩)
    · intro a q k hq hk
      apply mul_left_cancel₀ ((support a q k).mpr ⟨hq,hk⟩)
      rw [eq a a q k, mul_comm]
  · rintro ⟨slots,diag⟩
    have absent (a : Mask) (q k : Col) (bad : ¬ (live a q ∧ live a k)) :
        R a q k = 0 := by
      by_contra h
      exact bad ((support a q k).mp h)
    constructor
    · intro a b q hx
      rcases slots a b q hx with ⟨rfl,h⟩|⟨_,_,rfl⟩
      · exact ⟨h,h⟩
      · exact ⟨rfl,rfl⟩
    · intro a b q k
      by_cases e : a = b
      · subst b
        by_cases h : live a q ∧ live a k
        · rw [diag a q k h.1 h.2, mul_comm]
        · rw [absent a q k h,zero_mul,mul_zero]
      · have kill (j : Col) : R a q k * X a b j = 0 ∧ X a b j * R b q k = 0 := by
          by_cases h : X a b j = 0
          · simp [h]
          obtain ⟨ha,hb,_⟩ := (slots a b j h).resolve_left (fun t => e t.1)
          rw [absent a q k (by simp [live,ha]), absent b q k (by simp [live,hb])]
          simp
        exact (kill k).1.trans (kill q).2.symm

#print axioms distinguish
#print axioms masks
#print axioms commutant
end NineBlocks
