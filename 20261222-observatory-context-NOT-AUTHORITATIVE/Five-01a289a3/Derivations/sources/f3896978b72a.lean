import ExchangeOrbit
import PathLift

/-! Join choice: index the earlier four scalar rows by the actual
four successive returns. Coefficient programs are on the coded orbit.
Phase lines are the separate registered scalar compatibility data. -/
namespace Erasure.Access
open Resolve Junction Cross Med TwistStudy
open Obelisk.Readings.MixedWrites.Persistent (S State)
variable {a b : Fin 4} (h : State) (Q : (S → Bool) → Prop)
variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem actualRows (k : active a b) (i : K4) :
    lap (orbit a b h i) = orbit a b h (turn i) ∧
    obs (orbit a b h i) = fieldTest a b opposite h i := by
  refine ⟨rotates k h i,funext (future _ _ ?_)⟩
  have u : view (orbit a b h i) =
      view (board a b (opposite i).1 (opposite i).2 h) := by
    rw [swappedView k]
    by_cases e : i.val%2 = 1 <;> simp [opposite,Resolve.bit,e,board,orient,view,load]
  exact congrArg code u

theorem composeUnits (i j m n : I) (v : Vec) :
    unitAt i j (unitAt m n v) = if j = m then unitAt i n v else fun _ => 0 := by
  funext x
  unfold unitAt
  by_cases e : j = m <;> simp [e]

theorem insert (i l : I) (v : Vec) (x : I) :
    Resolve.sum (fun j => weight (act id ()) i j * unitAt i j (unitAt j l v) x) =
      unitAt i l v x := by
  simp only [composeUnits,ite_true]
  rw [← sumMul,normalized]
  grind

theorem unlabelled (k : active a b) :
    implements a b h (fun _ => False) mean ∧ ¬ full (visible a b h) ∧
    (∀ i j, implements a b h (fun p => p = firstHigh) (unitAt i j)) :=
  ⟨liftOperator h _ k (averageAvailable _),visibleFails h k,implementUnits h k⟩

def equipped (a b : Fin 4) :=
  (∀ i j, Can (inputs a b h Q) (unitAt i j) ∧ implements a b h Q (unitAt i j)) ∧
  (∃ F p, Splits id () (route B s r) F p) ∧ Separable (act id ())

theorem exactFold (k : active a b) (g : Bulk) (bl : Blind g)
    (m : Matches g (Contact.repr t)) :
    equipped h Q B s r a b ↔ displaces a b h Q ∧ Matches g zero := by
  have z : Fourth (id : Unit → Unit) := fun _ => rfl
  have c := (distinction B s r g bl m).2.2.1
  constructor
  · rintro ⟨w,⟨F,p,e⟩,_⟩
    have v := (classify B s r id () z).mp ⟨⟨_,e.units⟩,e.separable⟩
    exact ⟨(testRule h Q k).mp (fun i j => (w i j).1),
      c.mp ((criterion B s r id () z).mpr v)⟩
  · rintro ⟨u,y⟩
    have w := (testRule h Q k).mpr u
    obtain ⟨F,_,_,⟨p,e⟩,_⟩ := c.mpr y
    exact ⟨fun i j => ⟨w i j,liftOperator h Q k (w i j)⟩,⟨F,p,e⟩,e.separable⟩

theorem highCriterion (k : active a b) (g : Bulk) (bl : Blind g)
    (m : Matches g (Contact.repr t)) :
    (equipped h (fun p => p = firstHigh) B s r a b ↔ Matches g zero) ∧
    (¬ equipped h (fun p => p = firstHigh) B s r a b ↔ Matches g twist) := by
  have d : displaces a b h (fun p => p = firstHigh) := by
    refine ⟨_,rfl,0,?_⟩
    exact (by decide : ∀ x : Fin 4, decide (2 ≤ x.val) ≠
      decide (2 ≤ (Obelisk.Readings.MixedWrites.Persistent.xor 2 x).val)) _
  have v := (Contact.normal g bl).2 t m
  rw [exactFold h _ B s r k g bl m,and_iff_right d,← v.2,← v.1]
  exact ⟨Iff.rfl,by omega⟩
end Erasure.Access
#print axioms Erasure.Access.actualRows
#print axioms Erasure.Access.composeUnits
#print axioms Erasure.Access.insert
#print axioms Erasure.Access.unlabelled
#print axioms Erasure.Access.exactFold
#print axioms Erasure.Access.highCriterion
