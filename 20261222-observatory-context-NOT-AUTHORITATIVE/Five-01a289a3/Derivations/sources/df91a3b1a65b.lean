import CrossingSquare

/-! Equivariant intertwiners on the two sites. Faces use eighths;
lines and modifications use sixteenths. A change of basis has to
descend through the same central action as the line. -/
namespace Cross
open Junction
set_option maxHeartbeats 1000000

def Stable (p : Arrow) :=
  ∀ x y, (p (halfTurn x) (halfTurn y) - p x y) % 16 = 0
def Hom (F H : Obj) (p : Arrow) := ArrowLaw F H p ∧ Stable p
def Zero (x : Int) := x % 16 = 0
def Same (p q : Arrow) := ∃ u : Cell K4,
  (∀ x, Zero (u (halfTurn x) - u x)) ∧
  ∀ x y, Zero (u y - u x - q x y + p x y)
def nil : Arrow := fun _ _ => 0
def neg (p : Arrow) : Arrow := fun a b => -p a b
def rotL (p : Arrow) : Arrow := restrictLine p turn
def rotF (F : Obj) : Obj := pull F turn
def measure (p : Arrow) := p 0 2 % 16

variable {F H K : Obj} {p q : Arrow}

theorem chain (a : Hom F H p) (b : Hom H K q) : Hom F K (plus p q) := by
  constructor
  · intro x y z
    have i := a.1 x y z
    have j := b.1 x y z
    unfold plus
    omega
  · intro x y
    have i := a.2 x y
    have j := b.2 x y
    unfold plus
    omega

theorem backwards (a : Hom F H p) : Hom H F (neg p) := by
  constructor
  · intro x y z
    have i := a.1 x y z
    unfold neg
    omega
  · intro x y
    have i := a.2 x y
    unfold neg
    omega

theorem unit (F : Obj) : Hom F F nil := by
  constructor
  · intro a b c; unfold nil; omega
  · intro a b; rfl

theorem rotate (a : Hom F H p) : Hom (rotF F) (rotF H) (rotL p) := by
  refine ⟨fun x y z => a.1 (turn x) (turn y) (turn z),?_⟩
  intro x y
  have u : ∀ i, turn (halfTurn i) = halfTurn (turn i) := by decide
  simp only [rotL,restrictLine,u]
  exact a.2 _ _

theorem twice (h : invariant F halfTurn) : rotF (rotF F) = F := by
  funext a b c
  have u : ∀ x, turn (turn x) = halfTurn x := by decide
  simp only [rotF,pull,u,h _ _ _]

theorem compare (h : ∀ a b c d, (df H a b c d - df F a b c d) % 8 = 0)
    (a : invariant F halfTurn) (b : invariant H halfTurn) : ∃ p, Hom F H p := by
  have k : invariant (diff F H) halfTurn := by
    intro x y z
    simp only [diff,a _ _ _,b _ _ _]
  exact linePossible h k (by decide) (flag:=fun x => decide (x.val ≥ 2)) (by decide) 0

/-- Closed lines have the same central period at every row. -/
theorem central (a : Hom F F p) (x : K4) :
    Zero (p x (halfTurn x) - p 0 2) := by
  have u := a.1 0 x (halfTurn x)
  have v := a.1 0 2 (halfTurn x)
  have w := a.2 0 x
  rw [show halfTurn 0 = 2 by rfl] at w
  unfold Zero
  omega

theorem binary (a : Hom F F p) :
    measure p = 0 ∨ measure p = 8 := by
  have u := a.1 0 2 0
  have v := a.1 0 0 0
  have w := a.2 0 2
  change (p 2 0 - p 0 2) % 16 = 0 at w
  unfold measure
  omega

/-- A phase comparison can be filled by an equivariant 2-cell precisely
when the values on the central loop agree. -/
theorem cell_iff (a : Hom F H p) (b : Hom F H q) :
    Same p q ↔ measure p = measure q := by
  constructor
  · rintro ⟨u,i,j⟩
    have k := i 0
    have m := j 0 2
    change (u 2 - u 0) % 16 = 0 at k
    unfold Zero at m
    unfold measure
    omega
  · intro h
    have z := chain b (backwards a)
    refine ⟨fun x => q 0 x - p 0 x,?_,?_⟩
    · intro x
      have k := central z x
      have m := z.1 0 x (halfTurn x)
      unfold measure at h
      simp only [Zero,plus,neg] at k m ⊢
      omega
    · intro x y
      have k := a.1 0 x y
      have m := b.1 0 x y
      simp only [Zero]
      omega

def sheet (x : K4) : Int := if x.val < 2 then 0 else 8
def sign : Arrow := fun x y => sheet y - sheet x

theorem signClass (F : Obj) : Hom F F sign ∧ measure sign = 8 := by
  refine ⟨⟨?_,by unfold Stable; decide⟩,rfl⟩
  intro x y z
  unfold sign
  omega

theorem twoClasses (a : Hom F H p) :
    Hom F H (plus p sign) ∧ ¬ Same p (plus p sign) ∧
    ∀ q, Hom F H q → (Same p q ∨ Same (plus p sign) q) := by
  have r := chain a (signClass H).1
  have v : sign 0 2 = 8 := rfl
  refine ⟨r,?_,?_⟩
  · rw [cell_iff a r]
    unfold measure plus
    rw [v]
    omega
  · intro q b
    have k := binary (chain b (backwards a))
    rw [cell_iff a b,cell_iff r b]
    simp only [measure,plus,neg,v] at k ⊢
    omega

theorem erase (a : Hom F F p) : Same p nil ↔ measure p = 0 :=
  cell_iff a (unit F)

end Cross
#print axioms Cross.chain
#print axioms Cross.backwards
#print axioms Cross.unit
#print axioms Cross.rotate
#print axioms Cross.twice
#print axioms Cross.compare
#print axioms Cross.central
#print axioms Cross.binary
#print axioms Cross.cell_iff
#print axioms Cross.signClass
#print axioms Cross.twoClasses
#print axioms Cross.erase
