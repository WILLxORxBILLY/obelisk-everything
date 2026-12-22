import Obelisk
import ObeliskV6
import TwoSides
import Overlap

/-! Seven negative binders outside the matched leading lambda prefix.
Each test keeps the other inputs and falsifies the proposed stronger result. -/
namespace Walk.Witnesses
set_option maxHeartbeats 1000000

open ObeliskPairing.Majorana.Majorana in
theorem same_generator :
    ¬ (∀ i j : Fin 6,
      (cross 6 (2 ^ i.val) (2 ^ j.val) ^^ cross 6 (2 ^ j.val) (2 ^ i.val)) = true) := by
  intro h
  exact (by decide : (cross 6 (2 ^ (0:Fin 6).val) (2 ^ (0:Fin 6).val) ^^
    cross 6 (2 ^ (0:Fin 6).val) (2 ^ (0:Fin 6).val)) ≠ true) (h 0 0)

open ObeliskV6.Bridges.QuaternionSandwich in
theorem full_group : isSub full = true ∧ isAb full = false := by decide

open ObeliskV6.Bridges.SharedPortMemory ObeliskV6.Forms.Traceless
  ObeliskV6.Forms.Traceless.Traceless ObeliskV6.Forms.SharedPort in
theorem same_iteration :
    ∃ (A B : Traceless) (u w : Rat), A.sq = 1 ∧ B.sq = 1 ∧ SharesOne A B ∧
      (u ≠ 0 ∨ w ≠ 0) ∧ ¬ (Port A u w ∧ Port B u w) ∧
      ¬ (∀ n m : Nat, iter (sq2 A B) n (u,w) ≠ iter (sq2 A B) m (u,w)) := by
  refine ⟨⟨1,0,0⟩,⟨1,1,0⟩,0,1,by decide +kernel,by decide +kernel,?_,by decide +kernel,?_,fun h => h 0 0 rfl⟩
  · refine ⟨⟨1,0,?_⟩,⟨0,1,?_⟩⟩ <;> unfold Port <;> decide +kernel
  · unfold Port
    decide +kernel

open ObeliskV6.Bridges.SwapExtension ObeliskV6.Bridges.QuaternionFourClass in
theorem excluded_element : gmul m1 m1 = 0 ∧ K3 m1 = false := by decide

open ObeliskV6.Analysis.Memory.MemoryKinds in
theorem same_state : ¬ (∀ s t : Fin 2 × Fin 3,
    ∃ w ∈ tests, approval.out (approval.run s w) ≠ approval.out (approval.run t w)) := by
  intro h
  obtain ⟨_,_,ne⟩ := h (0,0) (0,0)
  exact ne rfl

open Endpoint in
theorem all_false_marks : ¬ (∀ a b c x y z : Bool, once false true a b c →
    once false true ((!a) && x) ((!b) && y) ((!c) && z)) := by
  intro h
  exact (by unfold once; decide : ¬ once false true false false false)
    (h true false false false false false (by unfold once; decide))

theorem different_colours : ¬ (∀ _ _ i j : Inevitable.C, i = j) := by
  intro h
  exact (by decide : (0:Inevitable.C) ≠ 1) (h 0 0 0 1)

end Walk.Witnesses
#print axioms Walk.Witnesses.same_generator
#print axioms Walk.Witnesses.full_group
#print axioms Walk.Witnesses.same_iteration
#print axioms Walk.Witnesses.excluded_element
#print axioms Walk.Witnesses.same_state
#print axioms Walk.Witnesses.all_false_marks
#print axioms Walk.Witnesses.different_colours
