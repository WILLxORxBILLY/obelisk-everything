import Columns
import Observed
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

structure Corrected (q : ℤ) (e : V) : Prop where
  base : A.Base g q
  added : 2*(∑ x, A.ins h g x) = q+2
  removed : 2*(∑ x, del h g x) = q
  noRepeat : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
    ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1)
  noInternal : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
    ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1)
  inserted : A.ins h g e = 1
  misses : 4*(∑ y, del h g y * (1+A.b e y)) = q
  alone : ∀ x y, A.ins h g x = 1 → del h g y = 1 → A.b x y = 1 → x = e

theorem allMisses (e : V) (pe : A.ins h g e = 1)
    (other : ∀ x y, A.ins h g x = 1 → del h g y = 1 → A.b x y = 1 → x = e) :
    tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) =
      ∑ y, del h g y * (1+A.b e y) := by
  unfold tot
  rw [sum_eq_single e]
  · simp [pe]
  · intro x _ ne
    apply sum_eq_zero
    intro y _
    by_cases i : A.ins h g x = 1
    · by_cases j : del h g y = 1
      · have v := (A.unit x y).resolve_left (fun a => ne (other x y i j a))
        simp [v]
      · have l : del h g y = 0 := by unfold del at j ⊢; split_ifs at * <;> omega
        simp [l]
    · have l : A.ins h g x = 0 := by unfold ins at i ⊢; split_ifs at * <;> omega
      simp [l]
  · simp

theorem patternCost (q : ℤ) (e : V) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (c : A.Corrected h g q e) : 16*triples (A.Full h) = q^3-2*q := by
  apply A.sharpCount h g q size c.base hu c.added c.removed _ c.noRepeat c.noInternal
  rw [A.allMisses h g e c.inserted c.alone,c.misses]

theorem enforce (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (bg : A.Base g q) (hu : UnitS h)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q)
    (few : 16*triples (A.Full h) ≤ q^3-2*q) :
    ∃ e, A.Corrected h g q e := by
  have pu (x : V) : A.ins h g x = 0 ∨ A.ins h g x = 1 := by unfold ins; split <;> simp
  have ru (x : V) : del h g x = 0 ∨ del h g x = 1 := by unfold del; split <;> simp
  have non : 0 ≤ tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) := by
    refine sum_nonneg fun x _ => sum_nonneg fun y _ => ?_
    dsimp only
    rcases pu x with i|i <;> rcases ru y with j|j <;> rcases A.unit x y with l|l <;>
      rw [i,j,l] <;> decide
  have cost := A.exactScore h g q size bg pc rc
  have cl := (A.quadData g q bg).1
  have o := A.overCost h g hu bg.2.1 cl
  obtain ⟨b,t⟩ := A.balanceEdits h g hu bg.2.1 cl
  have cap := A.denseLoss h g m q eq size bg (by omega) (by omega)
  obtain ⟨miss,e,pe,other⟩ := A.readColumns (A.ins h g) (del h g) q hq size pu ru pc rc cap (by omega)
  obtain ⟨ov,it⟩ := t.mp (by omega)
  rw [A.allMisses h g e pe other] at miss
  exact ⟨e,bg,pc,rc,ov,it,pe,miss,other⟩

theorem exceptional (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (e : V) (c : A.Corrected h g q e) :
    0 < deg (A.Full h) e ∧ ∀ y, y ≠ e → deg (A.Full h) y < deg (A.Full h) e := by
  have t := (A.insertionFromDegree h g q hq size hu c.base c.added c.removed c.noRepeat
    c.noInternal e).mp c.inserted
  exact ⟨by omega,A.recognizeExceptional h g q hq size hu c.base c.added c.removed
    c.noRepeat c.noInternal e c.inserted c.misses c.alone⟩
end QB.Space
