import Cup

/-! The trace-and-return diagram, the tensor interchange and the
simultaneous half-turn. We first work on all coefficient arrays. -/
namespace Duality
open Halfway Cross
open Junction (Obj Arrow halfTurn)
def shadow (v : PairVec) : PairVec := fun x y => contract v x y - coincide (Duality.central v) x y
def signed (v : PairVec) : PairVec := fun x y =>
  if parity x = parity y then (if y = x then v x y else -v x y) else 0
def Sym (v : PairVec) := ∀ x y, v x y = v y x

theorem duplicate (x : I) : parity (halfTurn x) = parity x :=
  ((alternatives _ _).mpr (.inr rfl) : parity x = parity (halfTurn x)).symm

theorem crossed (v : PairVec) : shadow v = signed (swap v) := by
  funext x y
  by_cases l : parity x = parity y
  · rcases (alternatives _ _).mp l with w|w
    · subst y
      simp only [shadow,signed,swap,contract,coincide,Duality.central,shift,halfTurn,ite_true]
      grind
    · subst y
      have e := (changes x).1
      change contract v x (halfTurn x) - coincide (Duality.central v) x (halfTurn x) = _
      simp only [coincide,l,ite_true,Duality.central,shift,contract,Ne.symm e,ite_false]
      change 0 - v (halfTurn x) (halfTurn (halfTurn x)) = _
      simp only [signed,l,e,swap,(changes x).2,ite_true,ite_false]
      grind
  · have u : x ≠ y := fun h => l (congrArg parity h)
    simp [shadow,contract,coincide,signed,u,l] <;> grind

theorem symmetric (v : PairVec) (e : Sym v) : shadow v = signed v := by
  have q : swap v = v := funext fun i => funext fun j => e j i
  rw [crossed,q]

theorem realStates (v : Erasure.Access.Vec) : shadow (outer v) = signed (outer v) := by
  apply symmetric
  intro x y
  unfold outer
  grind

theorem bridge {F : Obj} {p : Arrow} (e : Hom F F p) (o : odd p) : fringe p = signed := by
  funext v x y
  by_cases h : parity x = parity y
  · have q := equalSites e x y h
    unfold odd at o
    rw [o] at q
    by_cases d : x = y
    · subst y
      simp at q
      simp [fringe,signed,q]
    · simp [fringe,signed,q,h,d,Ne.symm d]
  · simp [fringe,signed,h]

theorem recoverSigned (v : PairVec) (x y : I) :
    signed v x y = shadow v x y + coincide (swap v) x y - coincide v x y := by
  rw [crossed]
  by_cases h : y = x
  · subst y
    simp [signed,coincide,swap] <;> grind
  · simp only [signed,coincide,swap,h,ite_false]
    split <;> grind

theorem projector (v : PairVec) (x y : I) :
    diag v x y = (1/2 : Rat) * (shadow v x y + coincide (swap v) x y) := by
  have r := recoverSigned v x y
  by_cases h : y = x
  · subst y
    simp [diag,signed,coincide,swap] at r ⊢
    grind
  · simp only [diag,h,signed,coincide,ite_false] at r ⊢
    split <;> grind

theorem exchangeFormula (v : PairVec) (x y : I) :
    swap v x y = rel 0 0 v x y + rel 1 3 (shift 1 1 v) x y +
      rel 2 2 (shift 2 2 v) x y + rel 3 1 (shift 3 3 v) x y := by
  rcases cases4 x with a|a|a|a <;> rcases cases4 y with b|b|b|b <;>
    subst x <;> subst y <;> simp [swap,rel,shift] <;> grind
end Duality
#print axioms Duality.duplicate
#print axioms Duality.crossed
#print axioms Duality.symmetric
#print axioms Duality.realStates
#print axioms Duality.bridge
#print axioms Duality.recoverSigned
#print axioms Duality.projector
#print axioms Duality.exchangeFormula
