import BalancedCell

/-! Comparison of two endomorphisms of one pulled-back module.
Both use the same outside columns. No change-of-section assumption
on the defect is made. Convert the actual square from sixteenths
to eighths only after proving its values are even. -/
namespace Halfway
open Junction Cross
abbrev Twin := I × I
def lhs (p : Arrow) : Line Twin := restrictLine p Prod.fst
def rhs (p : Arrow) : Line Twin := restrictLine p Prod.snd
def eighths (p : Arrow) : Arrow := fun x y => p x y / 2
def even (p : Arrow) := ∀ x y, 2 * eighths p x y = p x y

variable {t : Fin 2} (B : Box t) (s r : Bool) {p : Arrow}
theorem squareEven (e : Exchanges (route B s r) p) : even (closedLine p p) := by
  let u := closedLine p p
  have c : Hom (route B s r) (route B s r) u := (repeated B s r e).1
  have a : u 0 1 % 2 = 0 := by
    have d := residue B s r e
    change u 0 1 % 16 = _ ∨ u 0 1 % 16 = _ at d
    omega
  have b : (u 1 2 - u 0 1) % 16 = 0 := pairStable e.2 0 1
  have d : (u 2 3 - u 0 1) % 16 = 0 := c.2 0 1
  have base (x : I) : u 0 x % 2 = 0 := by
    have h := c.1 0 0 0
    have j := c.1 0 1 2
    have k := c.1 0 2 3
    rcases (by decide : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3) x with l|l|l|l <;>
      subst x <;> omega
  intro x y
  have g := c.1 0 x y
  have l := base x
  have m := base y
  change 2 * (u x y / 2) = u x y
  omega

theorem pullTyped :
    let col := fun z : Twin => outside (B.side s) (B.side (!s)) z.1
    ModuleLaw (bulk t) col col (decor (B.side s) t (B.a s))
      (decor (B.side (!s)) t (B.a (!s))) (pull (route B s r) Prod.fst) :=
  fun x y z w => typed B s r x.1 y.1 z.1 w.1

def registered (R : Obj) (q : Arrow) (c : Cell Twin) :=
  let H := pull R (Prod.fst : Twin → I)
  MapLaw H H (lhs q) ∧ MapLaw H H (rhs q) ∧ CellLaw (lhs q) (rhs q) c ∧
    ∀ x y, (c (halfTurn x,halfTurn y) - c (x,y))%8 = 0

theorem cell {R : Obj} (a : Hom R R p) (b : even p) :
    registered R (eighths p) (fun z => eighths p z.1 z.2) := by
  have q (x y z) : (eighths p y z - eighths p x z + eighths p x y)%8 = 0 := by
    have h := a.1 x y z
    rw [← b y z,← b x z,← b x y] at h
    omega
  let H := pull R (Prod.fst : Twin → I)
  have m (f : Twin → I) : MapLaw H H (restrictLine (eighths p) f) := by
    intro x y z
    have w := q (f x) (f y) (f z)
    simp only [restrictLine]
    omega
  refine ⟨m Prod.fst,m Prod.snd,?_,?_⟩
  · intro x y
    have v := (canonical a).1.2 x.1 x.2 y.1 y.2
    rw [← b y.1 y.2,← b x.1 x.2,← b x.1 y.1,← b x.2 y.2] at v
    simp only [lhs,rhs,restrictLine]
    omega
  · intro x y
    have h := a.2 x y
    rw [← b (halfTurn x) (halfTurn y),← b x y] at h
    change (eighths p (halfTurn x) (halfTurn y) - eighths p x y) % 8 = 0
    omega

def unpack (c : Cell Twin) : Arrow := fun x y => 2 * c (x,y)
theorem forcedCell {R : Obj} (b : even p) {c : Cell Twin}
    (q : registered R (eighths p) c) : Halfway.balanced p (unpack c) := by
  constructor
  · intro x y
    have h := q.2.2.2 x y
    unfold unpack
    omega
  · intro x y z w
    have h := q.2.2.1 (x,y) (z,w)
    simp only [lhs,rhs,restrictLine] at h
    unfold unpack
    rw [← b x z,← b y w]
    omega

theorem everyCell (e : Exchanges (route B s r) p) :
    let d := closedLine p p
    (∃ c, registered (route B s r) (eighths d) c) ∧
    ∀ c, registered (route B s r) (eighths d) c →
      fringe (normalize (unpack c)) = fringe d ∧
      ∀ x, (c (x,halfTurn x) - c (x,x))%8 = 4 * (t.val : Int) := by
  have a := (repeated B s r e).1
  have b := squareEven B s r e
  refine ⟨⟨_,cell a b⟩,fun c q => ⟨sameResponse a (forcedCell b q),?_⟩⟩
  intro x
  have h := relativeLaw a (forcedCell b q) x
  have w : Cross.measure (closedLine p p) = 8*(t.val : Int) := (square B s r).2 p e
  unfold unpack at h
  omega
end Halfway
#print axioms Halfway.squareEven
#print axioms Halfway.pullTyped
#print axioms Halfway.cell
#print axioms Halfway.forcedCell
#print axioms Halfway.everyCell
