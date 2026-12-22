import CrossingStrings

/-! Switch feet arbitrarily often with one consistent choice of comparison
per foot. The comparison is a change of basis and cannot alter a closed
period. Independently choosing a different line at each step is separate. -/
namespace Cross
open Junction

def stepLine (p i j : Arrow) : Arrow := fun x y =>
  p x y - i x y + j (turn x) (turn y)

theorem onChange {F H K : Obj} {p i j : Arrow}
    (e : Exchanges F p) (a : Hom F H i) (b : Hom F K j) :
    Flip H K (stepLine p i j) := by
  have h := chain (backwards a) (chain (show Hom F (rotF F) p from e) (rotate b))
  have k : stepLine p i j = plus (neg i) (plus p (rotL j)) := by
    funext x y
    simp only [stepLine,plus,neg,rotL,restrictLine]
    omega
  rw [k]
  exact h

def journey (p : Arrow) (u : Nat → Arrow) (i : Nat) : Nat → Arrow
  | 0 => nil
  | n+1 => fun x y => journey p u i n x y +
      stepLine p (u (i+n)) (u (i+n+1)) (atRow n x) (atRow n y)

theorem telescopePath (p : Arrow) (u : Nat → Arrow) (i n : Nat) (x y : K4) :
    journey p u i n x y = repeats p n x y - u i x y + u (i+n) (atRow n x) (atRow n y) := by
  induction n with
  | zero => simp [journey,repeats,nil,atRow]; omega
  | succ n ih =>
    simp only [journey,ih,rightSum,rowSucc,Nat.add_assoc]
    simp only [stepLine]
    omega

theorem evenStable (p : Arrow) (h : Stable p) (m : Nat) (x y : K4) :
    Zero (p (atRow (2*m) x) (atRow (2*m) y) - p x y) := by
  induction m with
  | zero =>
    change (p x y - p x y) % 16 = 0
    omega
  | succ m ih =>
    have e : ∀ x, turn (turn x) = halfTurn x := by decide
    rw [show 2*(m+1)=2*m+1+1 by omega,rowSucc,rowSucc,rowSucc,rowSucc,e,e]
    have k := h (atRow (2*m) x) (atRow (2*m) y)
    unfold Zero at *
    omega

variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem anySchedule {p : Arrow} (e : Exchanges (route B s r) p) :
    ∃ gauge : Bool → Arrow,
    (∀ v, Hom (route B s r) (route B s v) (gauge v)) ∧
    (∀ u v, Flip (route B s u) (route B s v) (stepLine p (gauge u) (gauge v))) ∧
    ∀ (schedule : Nat → Bool) (i m : Nat), schedule (i+2*m) = schedule i →
      ∀ x y, Zero (journey p (fun k => gauge (schedule k)) i (2*m) x y -
        repeats p (2*m) x y) := by
  let g := fun v => Classical.choose (routeIso B s r v)
  have k (v) : Hom (route B s r) (route B s v) (g v) :=
    Classical.choose_spec (routeIso B s r v)
  refine ⟨g,k,fun u v => onChange e (k u) (k v),?_⟩
  intro w i m h x y
  rw [telescopePath]
  have q := evenStable _ (k (w i)).2 m x y
  simp only [Zero,h] at q ⊢
  omega

/-- For any fixed route the inverse lift exists in either bulk. It
belongs to the same class as the original lift only at zero. -/
theorem inverseTest {p : Arrow} (e : Exchanges (route B s r) p) :
    Exchanges (route B s r) (backLine p) ∧
    Same (closedLine p (backLine p)) nil ∧ (Same p (backLine p) ↔ t = 0) := by
  have a : Flip (route B s r) (route B s r) p := e
  have k := canUndo (fixedHalf B s r) a
  have h := undoRule B s r r (unit _) a
  have eq : plus nil (plus (backLine p) (rotL nil)) = backLine p := by
    funext x y
    simp [plus,nil,rotL,restrictLine]
  unfold reuse at h
  rw [eq] at h
  exact ⟨k.1,k.2.1,h⟩
end Cross
#print axioms Cross.onChange
#print axioms Cross.telescopePath
#print axioms Cross.evenStable
#print axioms Cross.anySchedule
#print axioms Cross.inverseTest
