import Passage
import ObeliskV6.Bridges.DistinctionGroup

/-!
A charge-valued counterexample for every label, using exactly the four
charges, the named v6 assignment and the v6 otherness table.  The readout
is a possible policy on brackets.  It is not stipulated by that table.
-/
namespace Forcing.Reconstruction.Copies.NamedCharge
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.DistinctionGroup
open Forcing.Reconstruction.Copies.Repeat

private def bit (k : ℤ) : Bool := decide (k % 2 = 1)

/-- Fuse the official charges of all records. In this group a charge is
its own inverse, so reversal leaves the fused charge unchanged. -/
def C (v : Bag) : G := (bit (v 0 + v 2), bit (v 1 + v 2))

theorem named : C isMark = toG .is ∧ C isntMark = toG .isNot ∧
    C bothMark = toG .both ∧ C neitherMark = toG .neither := by decide

private theorem bit_add (a b : ℤ) : bit (a+b) = (bit a ^^ bit b) := by
  by_cases ha : a % 2 = 1 <;> by_cases hb : b % 2 = 1 <;>
    simp [bit,ha,hb] <;> omega

theorem fuse (a b : Bag) : C (a+b) = ObeliskV6.Cocycles.Z2xZ2.add (C a) (C b) := by
  simp only [C, Pi.add_apply, ObeliskV6.Cocycles.Z2xZ2.add]
  rw [add_add_add_comm (a 0),add_add_add_comm (a 1),bit_add _ (b 0+b 2),bit_add _ (b 1+b 2)]

theorem reversal (a : Bag) : C (-a) = C a := by
  simp [C,bit]; omega

/-- XZ is characterized by H as the only possible nonneutral image. -/
theorem image (q : G) : (∃ v : Bag, C (H v) = q) ↔ q = zero ∨ q = gXZ := by
  constructor
  · rintro ⟨v,rfl⟩
    have e : bit (-v 2 - v 3 + (v 0 + v 1)) = bit (v 3 - v 2 + (v 0 + v 1)) := by
      simp [bit]; omega
    simp [C,H]
    rw [e]
    cases bit (v 3 - v 2 + (v 0 + v 1)) <;> decide
  · rintro (rfl|rfl)
    · exact ⟨0,by decide⟩
    · exact ⟨isMark,by decide⟩

/-- Keep a charge other than the H-image exactly when the label has
charge in that image. -/
def w (z v : Bag) : G :=
  if chiB (C v) gXZ && !(chiB (C z) gXZ) then C v else zero

private theorem blind (x : Bag) : chiB (C (H x)) gXZ = false := by
  rcases (image _).mp ⟨x,rfl⟩ with e|e <;> rw [e] <;> decide

theorem invisible (z x : Bag) : w z (z+H x) = zero := by
  have h : chiB (C (z+H x)) gXZ = chiB (C z) gXZ := by
    rw [fuse]
    rcases (image _).mp ⟨x,rfl⟩ with e|e <;> rw [e] <;>
      obtain ⟨_|_,_|_⟩ := C z <;> decide
  unfold w
  rw [h]
  cases chiB (C z) gXZ <;> rfl

theorem exchange (z x y : Bag) :
    ObeliskV6.Cocycles.Z2xZ2.add (w z (x+y)) (w z (x-y)) =
      ObeliskV6.Cocycles.Z2xZ2.add (w z (z+H x)) (w z (H y)) := by
  have h : w z (x-y) = w z (x+y) := by
    unfold w
    rw [sub_eq_add_neg,fuse,fuse,reversal]
  have two (q : G) : ObeliskV6.Cocycles.Z2xZ2.add q q = zero := by
    obtain ⟨_|_,_|_⟩ := q <;> decide
  rw [h,two,invisible,show w z (H y) = zero by simp [w,blind],two]

theorem separate :
    w bothMark isMark = gZ ∧ w bothMark (bothMark + isMark) = gX ∧
    chiB (w bothMark isMark) (w bothMark (bothMark + isMark)) = true ∧
    w bothMark isMark ≠ w bothMark (bothMark + isMark) := by decide

theorem doubled (z v : Bag) : w ((2:ℤ) • z) ((2:ℤ) • v) = zero := by
  have e : C ((2:ℤ) • v) = zero := by
    rw [two_smul,fuse]
    obtain ⟨_|_,_|_⟩ := C v <;> decide
  rw [w,e]
  rfl

theorem fails :
    ∃ z v : Bag, chiB (w z v) (w z (z+v)) = true ∧ w z v ≠ w z (z+v) ∧
      w ((2:ℤ) • z) ((2:ℤ) • v) = w ((2:ℤ) • z) ((2:ℤ) • (z+v)) :=
  ⟨bothMark,isMark,separate.2.2.1,separate.2.2.2,by rw [doubled,doubled]⟩

end Forcing.Reconstruction.Copies.NamedCharge
#print axioms Forcing.Reconstruction.Copies.NamedCharge.fuse
#print axioms Forcing.Reconstruction.Copies.NamedCharge.image
#print axioms Forcing.Reconstruction.Copies.NamedCharge.exchange
#print axioms Forcing.Reconstruction.Copies.NamedCharge.fails

