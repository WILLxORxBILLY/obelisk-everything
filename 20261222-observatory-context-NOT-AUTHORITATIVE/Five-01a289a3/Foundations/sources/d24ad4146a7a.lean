import ValueReadout

/-! Loss of a field distinction from a fixed blank bit. The lost
coherence cannot be restored by choosing phases on the basis lift.
The entrywise argument permits arbitrary weights, including a separate
weight for every joint matrix entry. -/
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

-- Two opposite relative signs on the same arms.
def pairState (y z : X) (minus : Bool) : Matrix X := fun i j =>
  if (i = y ∨ i = z) ∧ (j = y ∨ j = z) then
    if minus && i != j then -1/2 else 1/2
  else 0

theorem orthogonal_test (y z : X) (ne : y ≠ z) :
    plus (pairState y z false) y z = 1 ∧ plus (pairState y z true) y z = 0 := by
  simp [plus,pairState,ne,Ne.symm ne]; decide +kernel

-- A multiplier on each matrix entry, applied after the permutation.
-- Linear combination of real and imaginary parts can equivalently
-- be treated component by component for real input matrices.
def weighted (m : Machine) (d : Update) (w : Path) (r : Bool) (K : JointState X) (Y : Matrix X) :=
  let ρ := pull m d w (product Y (basis r))
  reduce (fun i j a b => K i j a b * ρ i j a b)

theorem diagonal_loss (m : Machine) (form : Toggles d) (y : X) (w : Path)
    (hitW : splitAt m d y w = true) (r : Bool) (i j : X) (a : Bool) :
    pull m d w (product (pairState y (Joint.actual m y w) false) (basis r)) i j a a =
    pull m d w (product (pairState y (Joint.actual m y w) true) (basis r)) i j a a := by
  have ne : toggleAt m d w y ≠ toggleAt m d w (Joint.actual m y w) := by
    intro h; unfold splitAt at hitW; rw [h] at hitW; simp at hitW
  have aux (u v : X) :
      pairState y (Joint.actual m y w) false u v *
        basis r (a ^^ toggleAt m d w u) (a ^^ toggleAt m d w v) =
      pairState y (Joint.actual m y w) true u v *
        basis r (a ^^ toggleAt m d w u) (a ^^ toggleAt m d w v) := by
    by_cases eq : u = v
    · subst v; simp [pairState]
    by_cases onArms : (u = y ∨ u = Joint.actual m y w) ∧ (v = y ∨ v = Joint.actual m y w)
    · have diff : toggleAt m d w u ≠ toggleAt m d w v := by grind
      have n : ¬ ((a ^^ toggleAt m d w u) = r ∧ (a ^^ toggleAt m d w v) = r) :=
        (by decide : ∀ a k l r : Bool, k ≠ l → ¬ ((a ^^ k) = r ∧ (a ^^ l) = r)) _ _ _ _ diff
      simp only [basis,ite_eq_right n,Rat.mul_zero]
    · simp [pairState,onArms]
  simp only [pull,toggle_word m form,product,scale]
  exact aux _ _

theorem loss (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, let z := Joint.actual m y w
      plus (pairState y z false) y z = 1 ∧ plus (pairState y z true) y z = 0 ∧
      ∀ r K, weighted m d w r K (pairState y z false) =
        weighted m d w r K (pairState y z true) := by
  obtain ⟨w,h,e⟩ := hit p a bad ok res y
  have o := orthogonal_test _ _ (distinct _ _ _ _ e)
  refine ⟨w,h,o.1,o.2,fun r K => ?_⟩
  funext i j
  simp only [weighted,reduce,trace,diagonal_loss m (must_read p a bad ok d b res).2.1 y w e]

-- For the unphased model the pair test loses its distinction exactly
-- when the stored values on the two paths differ.
def channel (m : Machine) (d : Update) (w : Path) (r : Bool) (Y : Matrix X) :=
  reduce (pull m d w (product Y (basis r)))

theorem retain (ok : m.Test) (form : Toggles d) (y : X) (w : Path) (r : Bool)
    (e : splitAt m d y w = false) :
    let z := Joint.actual m y w
    y ≠ z → channel m d w r (pairState y z false) ≠ channel m d w r (pairState y z true) := by
  intro z ne eq
  have same : toggleAt m d w y = toggleAt m d w z :=
    (by decide : ∀ i j : Bool, (i ^^ j) = false → i = j) _ _ e
  have k := congrFun (congrFun eq (Joint.actual m y w)) (Joint.actual m z w)
  simp only [channel,reduce,pull_block ok form,controlled,tr_shift,same,ite_true,product,
    (scaled _ _).1,show trace (basis r) = 1 by cases r <;> decide +kernel] at k
  simp [pairState,ne] at k
  grind

theorem sample_distinct (m : Machine) (ok : m.Test) (y : X) (w : Path) (h : w ∈ sample) :
    y ≠ Joint.actual m y w := by
  intro e
  have zero := (same m ok y [] w).mp e
  have k := sample_return w h
  rw [← zero,home] at k
  exact (by decide : ObeliskV6.Bridges.QuaternionFourClass.gmul 0 0 ≠ z) k

def Keeps (m : Machine) (d : Update) (y : X) (ws : List Path) :=
  ∀ w ∈ ws, let z := Joint.actual m y w
    y ≠ z → channel m d w false (pairState y z false) ≠
      channel m d w false (pairState y z true)

theorem criterion (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x y : X) :
    (∃ d, Resolved m x c (feed m x d false) ∧ Keeps m d y sample) ↔ SameLaw c := by
  constructor
  · rintro ⟨d,res,k⟩
    apply Classical.byContradiction; intro bad
    obtain ⟨w,h,e⟩ := hit p a bad ok res y
    apply k w h (sample_distinct _ ok _ _ h)
    funext i j
    simp only [channel,reduce,trace,diagonal_loss m (must_read p a bad ok d false res).2.1 y w e]
  · intro law
    let d : Update := fun _ _ r => r
    have form : Toggles d := by intro i j r; simp [d]
    have blank (w : Path) (z : X) : toggleAt m d w z = false := by
      unfold toggleAt
      induction w with
      | nil => rfl
      | cons i w ih => exact ih
    refine ⟨d,fun u v h _ => (sufficient_iff p a ok x).mpr law u v h,fun w _ => ?_⟩
    exact retain ok form _ _ _ (by simp [splitAt,blank])

#print axioms orthogonal_test
#print axioms diagonal_loss
#print axioms loss
#print axioms retain
#print axioms sample_distinct
#print axioms criterion
end TwistStudy.Memory.Auxiliary.Back
