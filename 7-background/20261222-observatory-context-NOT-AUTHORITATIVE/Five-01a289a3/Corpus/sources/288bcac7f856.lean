import BoundaryResult

/-! The registered phase groups need not be finite. The supplied
Scale separates half-turns. A stable exchange in that group may have
arbitrary extra scalar phases. They cancel in the paired readout. -/
namespace Halfway
open Junction Cross Cross.Phases Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M)

def stableM (v : LineM M) := ∀ x y, v (halfTurn x) (halfTurn y) = v x y
def roundM (v : LineM M) (x y : I) := v x y + v (turn x) (turn y)

theorem centralDifference (d : LineM M) (c : ∀ x y z, d y z - d x z + d x y = 0)
    (a : stableM d) (x y : I) (h : linked x y) : roundM d x y = 0 := by
  have q (u v : I) : d u (halfTurn u) = d v (halfTurn v) := by
    have m := c u v (halfTurn v)
    have n := c u (halfTurn u) (halfTurn v)
    have w := a u v
    grind
  unfold roundM
  rcases (alternatives x y).mp h with w|w
  · subst y
    have j := c x x x
    have k := c (turn x) (turn x) (turn x)
    grind
  · subst y
    have t : turn (halfTurn x) = halfTurn (turn x) :=
      (by decide : ∀ i : I, turn (halfTurn i) = halfTurn (turn i)) x
    rw [t,← q (halfTurn x) (turn x),(changes x).2]
    have j := c x x x
    have k := c x (halfTurn x) x
    grind

variable {t : Fin 2} (B : Box t) (s r : Bool)
theorem universal {v : LineM M} (a : law S (route B s r) v) (b : stableM v)
    (x y : I) (h : linked x y) :
    roundM v x y = if x = y then 0 else S.f (8*(t.val : Int)) := by
  obtain ⟨p,e⟩ := (square B s r).1
  let d := fun u w => v u w - S.f (p u w)
  have b' : stableM d := by
    intro u w
    have g := eqMap S _ _ (e.2 u w)
    simp only [d,b u w,g]
  have a' (u w i) : d w i - d u i + d u w = 0 := by
    have l := castLaw S e u w i
    have m := a u w i
    simp only [d] at *
    grind
  have u := centralDifference d a' b' x y h
  have l : roundM v x y = S.f (closedLine p p x y) := by
    simp only [d,roundM,closedLine,plus,rotL,restrictLine,S.add] at u ⊢
    grind
  have g := equalSites (repeated B s r e).1 x y h
  have z : Cross.measure (closedLine p p) = 8*(t.val : Int) := (square B s r).2 p e
  rw [z] at g
  rw [l]
  split at g <;> rename_i eq
  · simp only [eq,ite_true]
    exact S.turns _ (by simpa [eq,Cross.Zero] using g : Cross.Zero _)
  · simp only [eq,ite_false]
    apply eqMap
    unfold Cross.Zero
    omega

def translation : Phase M where
  op n v x := v (x + S.f n)
  unit v := by
    have u := S.turns 0 rfl
    funext x
    apply congrArg v
    grind
  comp i j v := by
    funext x
    apply congrArg v
    rw [S.add]
    grind
  period i v := by
    have z := eqMap S i (i%16) (by unfold Cross.Zero; omega)
    funext x
    simp only [z]
  sub _ _ _ _ := rfl
  scale _ _ _ _ := rfl

theorem available : activePhase (translation S) := by
  classical
  refine ⟨fun x => if x = 0 then 1 else 0,fun g => ?_⟩
  have h := congrFun g 0
  have z : (0 : M) + S.f 8 ≠ 0 := by have := S.half; grind
  simp only [translation,z,ite_true,ite_false] at h
  exact (by decide : (0 : Rat) ≠ 1) h

theorem faithfulResponse {p : Arrow} (e : Exchanges (route B s r) p) :
    (senses (translation S) p ↔ t = 1) ∧
    ∃ v : Signal M, (∃ i, v i ≠ 0) ∧ ∀ w x y i,
      couple (translation S) p w v x y i = fringe (closedLine p p) w x y * v i := by
  obtain ⟨v,k,m⟩ := (signSector _).mp (available S)
  rw [precise _ B s r e,and_iff_left (available S)]
  exact ⟨Iff.rfl,v,m,fun w => recovered _ B s r e w k⟩
end Halfway
#print axioms Halfway.centralDifference
#print axioms Halfway.universal
#print axioms Halfway.available
#print axioms Halfway.faithfulResponse
