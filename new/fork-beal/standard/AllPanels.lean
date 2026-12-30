import StandardReplay

/-! New consequence for arbitrary finite panels. No fixed schedule is needed. -/
namespace ForkBealReplay
open Perp LogicOfSigns ObeliskStandardComplexity

theorem not_in_P_iff_all_panels (b : Question BitString) :
    b ∉ ClassP ↔ ∀ L : List ↥ClassP, Asymptotic.Collision L b := by
  constructor
  · intro outside L
    by_contra no
    have zero : Asymptotic.E L b = 0 := by simp [Asymptotic.E, no]
    have det := (Asymptotic.zero_iff_determines L b).mp zero
    exact outside (derives_closed_ClassP b ((finite_support b).mpr ⟨L, det⟩))
  · intro all inside
    let q : ↥ClassP := ⟨b, inside⟩
    obtain ⟨x, y, same, different⟩ := all [q]
    exact different ((Asymptotic.row_eq [q] x y).mp same q (by simp))

theorem separation_iff_opposite_pair {b : Question BitString} (h : NPComplete b) :
    ClassP ≠ ClassNP ↔ ∀ L : List ↥ClassP, ∃ x y : BitString,
      Asymptotic.row L x = Asymptotic.row L y ∧ b x ≠ b y := by
  exact (not_congr (np_complete_in_P_iff_P_eq_NP h).symm).trans
    (not_in_P_iff_all_panels b)

#print axioms not_in_P_iff_all_panels
#print axioms separation_iff_opposite_pair
end ForkBealReplay
