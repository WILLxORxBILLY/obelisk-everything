import CrossingDescent

/-! Typed products of whole crossings, including both starts and arbitrary
repetitions. All rows are on one common pullback. The intermediate graph
is chosen by the actual foot. -/
namespace Cross
open Junction
variable {t : Fin 2} (B : Box t) {X : Type}

structure Port (B : Box t) (X : Type) where
  side : Bool
  col : Col X
  fixed : Fixed (B.side side) col

def decorAt (P : Port B X) := decor (B.side P.side) t (B.a P.side)
def Valid (P Q : Port B X) (f : Face X) :=
  ModuleLaw (bulk t) P.col Q.col (decorAt B P) (decorAt B Q) f

def elementary (P Q : Port B X) (r : Bool) (C : Col X) :=
  fuse (bulk t) P.col C Q.col
    (leaf (B.side P.side) (B.base r) t (B.a P.side) (B.b r) P.col C)
    (leaf (B.base r) (B.side Q.side) t (B.b r) (B.a Q.side) C Q.col)

inductive StringOf (B : Box t) {X : Type} :
    Port B X → Port B X → List Bool → Face X → Prop where
  | one (P Q : Port B X) (r : Bool) (C : Col X)
      (swap : Q.side = !P.side) (foot : Fixed (B.base r) C) :
      StringOf B P Q [r] (elementary B P Q r C)
  | join {P Q R : Port B X} {u v : List Bool} {f g : Face X}
      (l : StringOf B P Q u f) (r : StringOf B Q R v g) :
      StringOf B P R (u ++ v) (fuse (bulk t) P.col Q.col R.col f g)

theorem evaluate {P Q : Port B X} {u : List Bool} {f : Face X}
    (z : StringOf B P Q u f) : Q.side = walk P.side u ∧ Valid B P Q f := by
  induction z with
  | one P Q r C h k =>
    exact ⟨h,balanced (closedBulk t)
      (fullJunction (B.distinct P.side r) (B.leg P.side r) P.fixed k)
      (fullJunction (B.distinct Q.side r).symm (back B Q.side r) k Q.fixed)⟩
  | @join P Q R u v f g _ _ a b =>
    exact ⟨by rw [(bare _ u v).1,← a.1,b.1],balanced (closedBulk t) a.2 b.2⟩

def origin (s : Bool) : Port B X := ⟨s,fun _ => 0,fun _ _ => rfl⟩

theorem allWords (P : Port B X) (r : Bool) (rs : List Bool) :
    ∃ Q f, StringOf B P Q (r::rs) f := by
  induction rs generalizing P r with
  | nil => exact ⟨origin B (!P.side),_,.one _ _ _ (fun _ => 0) rfl (fun _ _ => rfl)⟩
  | cons h tail ih =>
    obtain ⟨Q,f,e⟩ := ih (origin B (!P.side)) h
    exact ⟨Q,_,.join (.one _ _ r (fun _ => 0) rfl (fun _ _ => rfl)) e⟩

theorem fourStrings {P Q R S T : Port B X} {a b c d : List Bool}
    {f g h k : Face X} (i : StringOf B P Q a f) (j : StringOf B Q R b g)
    (l : StringOf B R S c h) (m : StringOf B S T d k) :
    Valid B P T (leftTree (bulk t) P.col Q.col R.col S.col T.col f g h k) ∧
    Valid B P T (rightTree (bulk t) P.col Q.col R.col S.col T.col f g h k) ∧
    Diagram (bulk t) P.col Q.col R.col S.col T.col f g h k :=
  ⟨(evaluate B (.join (.join (.join i j) l) m)).2,
    (evaluate B (.join i (.join j (.join l m)))).2,
    pentagon (closedBulk t) _ _ _ _ _ _ _ _ _⟩

theorem fiveInputs (A C D E J K : Port B X) (x : X) :
    let pi (U V W Y Z : Port B X) := piCell (bulk t) U.col V.col W.col Y.col Z.col x
    Zero (2 * (pi C D E J K + pi A C E J K + pi A C D E K -
      (pi A D E J K + pi A C D J K + pi A C D E J))) := by
  have h := five (closedBulk t) A.col C.col D.col E.col J.col K.col x
  simp only [Zero]
  omega

/-- The identity-grade orbit used in the order theorem is itself a
valid instance of the elementary crossing constructor. -/
theorem onOrbit (s r : Bool) : ∃ P Q : Port B K4, P.side = s ∧ Q.side = (!s) ∧
    StringOf B P Q [r] (route B s r) := by
  have o := orbitSites _ _ _ (B.distinct s r) (B.distinct (!s) r).symm (B.sides s)
  let A := outside (B.side s) (B.side (!s))
  let C := inside (B.side s) (B.base r) (B.side (!s))
  let P : Port B K4 := ⟨s,A,fun x y => (o x).1.trans (o y).1.symm⟩
  let Q : Port B K4 := ⟨!s,A,fun x y => (o x).2.1.trans (o y).2.1.symm⟩
  exact ⟨P,Q,rfl,rfl,.one P Q r C rfl (fun x y => (o x).2.2.1.trans (o y).2.2.1.symm)⟩

end Cross
#print axioms Cross.evaluate
#print axioms Cross.allWords
#print axioms Cross.fourStrings
#print axioms Cross.fiveInputs
#print axioms Cross.onOrbit
