import Passage
import ChargeRefinements

/-! A detector may fuse *brackets* in the existing v6 charge table.
Integer cancellation of identical surroundings respects such readings. -/
namespace Forcing.Reconstruction.Copies.Copy
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

abbrev merge := ObeliskV6.Cocycles.Z2xZ2.add

def Reads (z : Bag) (w : Bag → G) : Prop :=
  ∀ x y, merge (w (x+y)) (w (x-y)) = merge (w (z + H x)) (w (H y))

private def digit (b : Bool) : ℤ := if b then 1 else 0

private theorem pair {a b c d : Bool} (eq : (a ^^ b) = (c ^^ d)) :
    2 ∣ digit a + digit b - (digit c + digit d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> first | decide | contradiction

private theorem bit_respects {z : Bag} {w : Bag → G} (ok : Reads z w)
    (p : G → Bool) (law : ∀ u v, p (merge u v) = (p u ^^ p v))
    {a b : Bag} (mem : atom a - atom b ∈ rel z) : p (w a) = p (w b) := by
  let r : Words →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ fun v => digit (p (w v))
  have ev (v : Bag) : r (atom v) = digit (p (w v)) := by
    simp [r,atom,Finsupp.linearCombination_single]
  have all (d : Words) (h : d ∈ rel z) : 2 ∣ r d := by
    unfold rel at h
    induction h using Submodule.span_induction with
    | mem t g =>
      obtain ⟨x,y,rfl⟩ := g
      have a := congrArg p (ok x y)
      rw [law,law] at a
      rw [map_sub,map_add,map_add,ev,ev,ev,ev]
      exact pair a
    | zero => simp
    | add u v _ _ i j => rw [map_add]; exact dvd_add i j
    | smul l v _ i => rw [map_smul,smul_eq_mul]; exact dvd_mul_of_dvd_right i _
  have m := all _ mem
  rw [map_sub,ev,ev] at m
  revert m
  cases p (w a) <;> cases p (w b) <;> decide

theorem respects {z : Bag} {w : Bag → G} (ok : Reads z w) {a b : Bag}
    (mem : atom a - atom b ∈ rel z) : w a = w b :=
  Prod.ext (bit_respects ok Prod.fst (fun _ _ => rfl) mem)
    (bit_respects ok Prod.snd (fun _ _ => rfl) mem)

theorem equality_iff (z x y : Bag) :
    atom x - atom y ∈ rel z ↔ val z x = val z y := by
  rw [← gone,map_sub,sub_eq_zero,val,val,sub_left_inj]

theorem h_twice (x : Bag) : H (-H x) = (2:ℤ) • x := by
  rw [reversed,square,neg_neg,two_smul]

theorem collapse (z v : Bag) :
    lift 2 (atom (z+v) - atom v) ∈ rel ((2:ℤ) • z) := by
  rw [map_sub,lift_atom,lift_atom,smul_add,equality_iff,← h_twice v]
  exact shifted _ _

/-- All v6-valued detectors have a finite characterization. -/
theorem reads_iff (z : Bag) (w : Bag → G) : Reads z w ↔
    (∀ v x : Bag, w (v + (2:ℤ) • x) = w v) ∧
    (∀ v, w (H v) = w 0) ∧ (∀ v, w (z + H v) = w 0) := by
  have self (a : G) : merge a a = zero := by
    obtain ⟨_|_,_|_⟩ := a <;> decide
  have eq (a b : G) : merge a b = zero ↔ a = b := by
    obtain ⟨_|_,_|_⟩ := a <;> obtain ⟨_|_,_|_⟩ := b <;> decide
  constructor
  · intro r
    have a (v : Bag) : w (z+H v) = w 0 := by
      have h := r v 0
      rw [add_zero,sub_zero,self,hz,eq_comm,eq] at h
      exact h
    have b (v : Bag) : w (H v) = w 0 :=
      (respects r ((equality_iff _ _ _).mpr (shifted z v))).symm.trans (a v)
    refine ⟨?_,b,a⟩
    intro v x
    have h := r (v+x) x
    rw [a,b,self,eq,add_sub_cancel_right,add_assoc,← two_smul ℤ] at h
    exact h
  · rintro ⟨p,b,a⟩ x y
    have d : w (x+y) = w (x-y) := by
      rw [← p (x-y) y,two_smul,show x-y+(y+y)=x+y by abel]
    rw [d,self,b,a,self]

end Forcing.Reconstruction.Copies.Copy

#print axioms Forcing.Reconstruction.Copies.Copy.respects
#print axioms Forcing.Reconstruction.Copies.Copy.collapse
#print axioms Forcing.Reconstruction.Copies.Copy.reads_iff
