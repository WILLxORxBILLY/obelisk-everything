import SevenEditBoundary
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem decodeTen (size : (Fintype.card V : ℤ) = 256)
    (zero : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = 18)
    (few : triples (A.Full h) ≤ 160) :
    ∃ g, g A.z = 1 ∧ UnitS g ∧ A.Clean g ∧ dist h g ≤ 10 := by
  have u := A.upper h hu zero 16 (by norm_num) (by norm_num; exact size) (by norm_num; exact mass)
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  have c : reserve 10 10 (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size]
    norm_num
    omega
  exact A.decodeRadius h 10 10 (by decide) (by rw [size]; norm_num)
    ⟨128, by rw [size]; norm_num⟩ zero hu c
end QB.Space
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.decodeTen
