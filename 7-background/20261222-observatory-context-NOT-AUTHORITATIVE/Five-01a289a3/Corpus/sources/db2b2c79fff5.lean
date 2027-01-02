import DepthCount

/-! The exact cost of deciding every continuation and of returning to the seam with a fixed menu. No graph, cut, wiring, regularity or nonzero twist is a hypothesis. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


def SizeOfImage {B : Type} (f : Path → B) (n : Nat) := Wide f n ∧ FitsIn f n

theorem size_iff {B : Type} {f : Path → B} {n : Nat}
    (a : SizeOfImage f n) (j : Nat) : FitsIn f j ↔ n ≤ j := by
  refine ⟨fits_bound a.1,fun p => ?_⟩
  obtain ⟨d,e⟩ := a.2
  exact ⟨fun w => Fin.castLE p (d w),criterion.mpr (fun _ _ h =>
    criterion.mp e _ _ (Fin.ext (congrArg (Fin.val (n := j)) h)))⟩

theorem count_seam (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P)
    {n j : Nat} (l : SizeOfImage (left P) j) (pos : 0 < j) (count : n*j = 16) :
    SizeOfImage (completes P) n ∧ ∀ k, Repairs P k ↔ n ≤ k := by
  have upper : FitsIn (completes P) n := by
    apply sized
    intro h
    have a := residual_upper J tab d cl h l.1
    rw [Nat.succ_mul,count] at a; omega
  have lower : Wide (completes P) n := by
    cases n with
    | zero => simp at count
    | succ n =>
      apply Classical.byContradiction; intro a
      have b := repair_lower r p ((repair_iff J tab d cl n).mpr (sized n a)) l.2
      rw [Nat.succ_mul] at count; omega
  exact ⟨⟨lower,upper⟩,fun k => (repair_iff J tab d cl k).trans (size_iff ⟨lower,upper⟩ k)⟩

theorem depth_data (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (Rectangle P ∧ SizeOfImage (left P) 4 ∧ SizeOfImage (right P) 4) ∨
    (¬Rectangle P ∧ SizeOfImage (left P) 8 ∧ SizeOfImage (right P) 8) := by
  have feet := (feet_iff _).mp d
  have move {n} (l : Wide (left P) n) : Wide (right P) n :=
    projected l (fun w => (feet w).1)
  have back {n} (h : Wide (right P) n) : Wide (left P) n := by
    apply projected h
    intro w; obtain ⟨v,a,b⟩ := (feet w).2; exact ⟨v,b,a⟩
  obtain ⟨s,g⟩ := (realizations tab).1 c J.first
  obtain ⟨_,y⟩ := (realizations tab).1 e J.second
  by_cases a : Rectangle P
  · have n : ¬Wide (left P) 5 := fun z => five_gap J.state z (move z) a
    have l : Wide (left P) 4 := by
      apply Classical.byContradiction; intro no
      obtain ⟨d,b⟩ := sized 3 no
      obtain ⟨s,h⟩ := sized 3 (fun z => no (back z))
      apply (by decide : ¬16 ≤ 3*3)
      exact width (wide_faithful r p) (fun w => number (d w) (s w)) fun u v e =>
        (ext _ _ _).mpr ⟨criterion.mp b _ _ (number_inj _ _ _ _ e).1,
          criterion.mp h _ _ (number_inj _ _ _ _ e).2⟩
    exact .inl ⟨a,⟨l,sized 4 n⟩,move l,sized 4 (fun z => n (back z))⟩
  · obtain ⟨wide,_,_,_⟩ := separated_arms r J tab p d cl a
    exact .inr ⟨a,⟨wide,_,criterion.mpr (by_class g J.radial)⟩,
      move wide,_,criterion.mpr (by_class y J.vertical)⟩

#print axioms size_iff
#print axioms count_seam
#print axioms depth_data
end TwistStudy.Memory.React.Formation.Handoff.Meridian
