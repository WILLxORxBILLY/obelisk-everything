import Mixed

namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def rel (z : Bag) : Submodule ℤ Words :=
  Submodule.span ℤ {e | ∃ x y : Bag,
    e = atom (x+y) + atom (x-y) - (atom (z+H x) + atom (H y))}

theorem at_label (m : ℤ) : rel (label m) = one m := rfl

def lift (n : ℤ) : Words →ₗ[ℤ] Words :=
  Finsupp.linearCombination ℤ (fun v : Bag => atom (n • v))

def total : Words →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ fun _ => 1
def score (z : Bag) : Words →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ (count z)

theorem lift_atom (n : ℤ) (v : Bag) : lift n (atom v) = atom (n • v) := by
  simp [lift,atom,Finsupp.linearCombination_single]

theorem total_atom (v : Bag) : total (atom v) = 1 := by
  simp [total,atom,Finsupp.linearCombination_single]

theorem score_atom (z v : Bag) : score z (atom v) = count z v := by
  simp [score,atom,Finsupp.linearCombination_single]

end
end Forcing.Reconstruction.Copies.Cover
