import Theorem
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem correctionInEighths (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k + 2^m ≤ 8*triples (T.space.Full T.H) ∧
    (8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k + 2^m ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) := by
  obtain ⟨lo,t,_⟩ := T.correction m k hq big rank c out
  have d : 2*(threshold ((2:ℤ)^m) k + 2^m) = ((2:ℤ)^m)^3-2*2^m := by
    unfold threshold
    rw [mul_add,←mul_assoc,big,show 8*((k:ℤ)-1) = 4*2^m by omega]
    ring
  rw [←d] at lo t
  rw [←t]
  constructor <;> omega
end QB.Table
