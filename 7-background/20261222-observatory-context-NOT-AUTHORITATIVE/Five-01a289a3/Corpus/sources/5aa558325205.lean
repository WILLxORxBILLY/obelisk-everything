import Threshold

namespace Duality
open Halfway Cross TwistStudy
open Junction
variable {t : Fin 2} (B : Box t) (s r : Bool) {p : Arrow}

theorem distinct : coincide ≠ signed := by
  intro h
  have d := congrFun (congrFun (congrFun h uniform) 0) 2
  simp [coincide,signed,parity,Fin.ofNat,uniform] at d <;> grind

theorem result (e : Exchanges (route B s r) p) (f : Bulk) (bl : Blind f)
    (m : Matches f (Contact.repr t)) (C X : Prop) :
    let d := closedLine p p
    (∃ c, registered (route B s r) (eighths d) c) ∧
    (∀ c, registered (route B s r) (eighths d) c →
      (fringe (normalize (unpack c)) = signed ↔ Matches f twist)) ∧
    (Pure d C X ↔ Matches f twist ∨ C) ∧
    (Checked d C X ↔ Matches f twist ∨ (C ∧ X)) ∧
    (Complete d C X ↔ Matches f twist ∨ (C ∧ X)) ∧
    (Full d C X ↔ Matches f twist ∨ (C ∧ X)) ∧
    (Resolve.Generated B s r id () ↔ Matches f zero) ∧
    (∀ v : Rat, 0 ≤ v → v ≤ 1 →
      (Fits d X v ↔ Matches f twist ∨ X ∨ v ≤ 1/3) ∧
      (Reproduces d X v ↔ Matches f twist ∨ X ∨ v ≤ 1/3)) ∧
    ¬ Can d C X (fun v x y => if y = 0 then v x y else 0) := by
  obtain ⟨l,n,_⟩ := repeated B s r e
  have w := n.trans ((Contact.normal f bl).2 t m).1
  have q := (exactClosure (C:=C) (X:=X) l).trans (or_congr w Iff.rfl)
  refine ⟨(everyCell B s r e).1,?_,(pureLaw l).trans (or_congr w Iff.rfl),
    (oneWitness l).trans q,(sufficient l).trans q,q,
    (Resolve.distinction B s r f bl m).2.2.1,?_,noReference l⟩
  · intro c u
    rw [((everyCell B s r e).2 c u).1,← w]
    refine ⟨?_,bridge l⟩
    intro h
    apply Classical.byContradiction
    intro z
    exact distinct ((Halfway.null l z).symm.trans h)
  · intro v a b
    have u := threshold (X:=X) l a b
    rw [w] at u
    exact u

theorem control (w : Contact.Window) :
    Coherent (exampleBox 0) w ∧ Resolve.Generated (exampleBox 0) s r id () ∧
    ∃ p, Exchanges (route (exampleBox 0) s r) p ∧
    let d := closedLine p p
    fringe d = coincide ∧ Can d True False shadow ∧ agrees shadow ∧
    witness shadow = -2 ∧ ¬ Checked d True False ∧ Complete d True True ∧
    Reproduces d False (1/3) ∧ ¬ Fits d False 1 := by
  obtain ⟨p,e⟩ := (square (exampleBox 0) s r).1
  obtain ⟨l,n,_⟩ := repeated (exampleBox 0) s r e
  have z := mt n.mp (by decide : (0 : Fin 2) ≠ 1)
  have a : Can (closedLine p p) True False shadow := imitation trivial
  refine ⟨Cross.all _ w,(Resolve.criterion _ _ _ id () (fun _ => rfl)).mpr (.inl rfl),
    p,e,Halfway.null l z,a,realStates,(negative l z a realStates).1,?_,?_,?_,?_⟩
  · rw [oneWitness l,exactClosure l]; simp [z]
  · rw [sufficient l,exactClosure l]; simp
  · exact (threshold l (by grind : (0 : Rat) ≤ 1/3) (by grind)).2.mpr
      (.inr (.inr (by grind)))
  · rw [(threshold l (by grind : (0 : Rat) ≤ 1) (by grind)).1]
    exact fun h => h.elim z (fun b => b.elim id (by grind : ¬ (1 : Rat) ≤ 1/3))

end Duality
#print axioms Duality.distinct
#print axioms Duality.result
#print axioms Duality.control
