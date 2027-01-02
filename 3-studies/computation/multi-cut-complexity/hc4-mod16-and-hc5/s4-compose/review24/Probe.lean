import Obelisk
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
open Obelisk Finset
namespace Compose
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem paid (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms paid
theorem noRecovery {X R Y : Type} (read : X → R) (target : X → Y)
    (a b : X) (same : read a = read b) (diff : target a ≠ target b) :
    ¬ ∃ d : {r // ∃ x, read x = r} → Y, ∀ x, d ⟨read x,x,rfl⟩ = target x :=
  fun hd => diff ((recovery_iff_constant_on_fibres read target).mp hd a b same)
#print axioms noRecovery
theorem small (d : ℕ) (h : 2^d - 1 ≤ 7) : d ≤ 3 := by
  by_contra! hh
  have v : (2:ℕ)^4 ≤ 2^d := Nat.pow_le_pow_right (by decide) (by omega)
  omega
#print axioms small
theorem cuts (d : ℕ) (h : 2 ≤ d) (ht : d ≤ 15) (low : 12 ≤ 2*d-2)
    (a : 2*d-2 ≤ 20 → d ≤ 3) (b : 32-d ≤ 20 → 34-2*d ≤ 3) : False := by
  omega
#print axioms cuts
end Compose
