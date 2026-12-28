import ChargeTests
import ThirdCharge
import NamedCharge

/-! The auxiliary charge below classifies signed collections modulo H.
It is distinct from the historical assignment of names in NamedCharge. -/
namespace Forcing.Reconstruction.Copies.Copy
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

open Forcing.Copy

def oddBit (x : ℤ) := decide (x % 2 = 1)
def residual (v : Bag) : G := (oddBit (v 0+v 1),oddBit (v 2+v 3))

private theorem bit_add (a b : ℤ) : oddBit (a+b) = (oddBit a ^^ oddBit b) := by
  by_cases ha : a % 2 = 1 <;> by_cases hb : b % 2 = 1 <;>
    simp [oddBit,ha,hb] <;> omega

theorem combined (a b : Bag) : residual (a+b) = merge (residual a) (residual b) := by
  simp only [residual, Pi.add_apply, merge, ObeliskV6.Cocycles.Z2xZ2.add]
  rw [add_add_add_comm (a 0),add_add_add_comm (a 2),bit_add _ (b 0+b 1),bit_add _ (b 2+b 3)]

theorem hit (x : Bag) : residual (H x) = zero := by
  simp [residual,oddBit,H,zero]
  omega

theorem onto (q : G) : ∃ v, residual v = q := by
  obtain ⟨_|_,_|_⟩ := q
  · exact ⟨0,by decide⟩
  · exact ⟨bothMark,by decide⟩
  · exact ⟨isMark,by decide⟩
  · exact ⟨isMark+bothMark,by decide⟩

theorem kernel (v : Bag) : residual v = zero ↔ ∃ x, H x = v := by
  constructor
  · intro eq
    simp [residual,oddBit,zero] at eq
    refine ⟨![(v 2+v 3)/2,(v 2-v 3)/2,-((v 0+v 1)/2),(v 1-v 0)/2],?_⟩
    funext i
    fin_cases i <;> simp [H] <;> omega
  · rintro ⟨x,rfl⟩
    exact hit x

theorem same (v z : Bag) : residual v = residual z ↔ ∃ x, v = z + H x := by
  constructor
  · intro e
    have a : residual (v-z) = zero := by
      have b : residual (-z) = residual z := by simp [residual,oddBit]; omega
      rw [sub_eq_add_neg,combined,b,e]
      obtain ⟨_|_,_|_⟩ := residual z <;> decide
    obtain ⟨x,h⟩ := (kernel _).mp a
    exact ⟨x,by rw [h]; abel⟩
  · rintro ⟨x,rfl⟩
    rw [combined,hit]
    obtain ⟨_|_,_|_⟩ := residual z <;> decide

/-- All symmetric operations on the quotient that give neutral on
neutral and on identical inputs obey the bracket law. -/
def reading (z v : Bag) : G := third (residual z) (residual v)

theorem law (z : Bag) : Reads z (reading z) := by
  have o : residual 0 = zero := by decide
  have right (q : G) : merge q zero = q := by obtain ⟨_|_,_|_⟩ := q <;> decide
  apply (reads_iff _ _).mpr
  refine ⟨?_,?_,?_⟩
  · intro v x
    rw [reading,reading,combined,← h_twice,hit,right]
  · intro x
    rw [reading,reading,hit,o]
  · intro x
    rw [reading,reading,combined,hit,right,o,third_admissible.equal,
      third_admissible.symm,third_admissible.neutral]

theorem reciprocal (z v : Bag) : reading z v = reading v z :=
  third_admissible.symm _ _

theorem other (z v : Bag) :
    chiB (reading z (z+v)) (reading z v) = chiB (residual z) (residual v) := by
  rw [reading,reading,combined]
  exact third_other _ _

theorem separates {z v : Bag} (h : chiB (residual z) (residual v) = true) :
    atom (z+v) - atom v ∉ rel z := by
  intro mem
  have e := respects (law z) mem
  rw [reading,reading,combined] at e
  exact (third_ne _ _).mpr h e

theorem exact_shift {z : Bag} (nz : residual z ≠ zero) (v : Bag) :
    atom (z+v) - atom v ∉ rel z ↔ chiB (residual z) (residual v) = true := by
  refine ⟨?_,separates⟩
  intro ne
  rw [ChargeReduction.otherness]
  refine ⟨nz,?_,?_⟩
  · intro h
    obtain ⟨x,rfl⟩ := (kernel _).mp h
    exact ne ((equality_iff _ _ _).mpr (shifted z x))
  · intro h
    obtain ⟨x,rfl⟩ := (same _ _).mp h.symm
    apply ne
    rw [equality_iff,shifted,← add_assoc z z,add_comm (z+z),← two_smul ℤ]
    have p := pool z (z+H x) z
    rw [show z+H x+z=H x + (2:ℤ) • z by rw [two_smul]; abel,
      show z+H x-z=H x by abel,dark,shifted,zero_add,add_zero] at p
    exact add_right_cancel p

theorem named_counterexample :
    atom (bothMark+isMark) - atom isMark ∉ rel bothMark ∧
    lift 2 (atom (bothMark+isMark) - atom isMark) ∈ rel ((2:ℤ) • bothMark) := by
  refine ⟨fun h => NamedCharge.separate.2.2.2 (respects
    (show Reads bothMark (NamedCharge.w bothMark) from NamedCharge.exchange _) h).symm,
    collapse _ _⟩

end Forcing.Reconstruction.Copies.Copy

#print axioms Forcing.Reconstruction.Copies.Copy.exact_shift
#print axioms Forcing.Reconstruction.Copies.Copy.named_counterexample
#print axioms Forcing.Reconstruction.Copies.Copy.law
#print axioms Forcing.Reconstruction.Copies.Copy.other
