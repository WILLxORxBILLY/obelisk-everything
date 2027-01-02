import JunctionMaps

/-! Extend a stabilizer trivialization by a prism on the vertical action
groupoid. A separate change of section gives a comparison on lines and
2-cells. No inverse to division in the coefficient group is required. -/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 5000000

variable {X Y : Type}
abbrev Three (X : Type) := X → X → X → X → Int
def coc (T : Three X) (a b c d e : X) :=
  T b c d e - T a c d e + T a b d e - T a b c e + T a b c d

def prism (T : Three X) (f g : Y → X) : Face Y := fun a b c =>
  T (f a) (g a) (g b) (g c) - T (f a) (f b) (g b) (g c) + T (f a) (f b) (f c) (g c)
def df (F : Face X) (a b c d : X) :=
  F b c d - F a c d + F a b d - F a b c

theorem prismLaw (T : Three X) (h : ∀ a b c d e, coc T a b c d e % 8 = 0)
    (f g : Y → X) (a b c d : Y) :
    (df (prism T f g) a b c d - T (g a) (g b) (g c) (g d) +
        T (f a) (f b) (f c) (f d)) % 8 = 0 := by
  have h₀ := h (f a) (g a) (g b) (g c) (g d)
  have h₁ := h (f a) (f b) (g b) (g c) (g d)
  have h₂ := h (f a) (f b) (f c) (g c) (g d)
  have h₃ := h (f a) (f b) (f c) (f d) (g d)
  simp only [coc,df,prism] at *
  omega

def pull (F : Face X) (f : Y → X) : Face Y := fun a b c => F (f a) (f b) (f c)
def restrictLine (p : Line X) (f : Y → X) : Line Y := fun a b => p (f a) (f b)
def seam (F : Face X) (f g : Y → X) : Line Y := fun a b =>
  F (f a) (g a) (g b) - F (f a) (f b) (g b)

/-- Same outside columns, different internal representatives. -/
theorem changeSection (F : Face X) (f g : Y → X)
    (h : ∀ a b c, prism (df F) f g a b c % 8 = 0) :
    MapLaw (pull F f) (pull F g) (seam F f g) := by
  intro a b c
  have k := h a b c
  simp only [prism,df,pull,seam] at *
  omega

theorem sectionCell {F H : Face X} {p : Line X} (hp : MapLaw F H p) (f g : Y → X) :
    CellLaw (plus (seam F f g) (restrictLine p g))
      (plus (restrictLine p f) (seam H f g)) (fun a => -p (f a) (g a)) := by
  intro a b
  have h₁ := hp (f a) (f b) (g b)
  have h₂ := hp (f a) (g a) (g b)
  simp only [plus,seam,restrictLine]
  omega

def boundary (A : Col X) (l : Co3) (w : Co4) :=
  ∀ a b c d e, (d3 l (A a) (A b) (A c) (A d) (A e) -
    w (A a) (A b) (A c) (A d) (A e)) % 8 = 0

def defect (w : Co4) (A B : Col X) (l r : Co3) : Three X := fun a b c d =>
  S13 w (A a) (B a) (A b) (B b) (A c) (B c) (A d) (B d) +
    r (B a) (B b) (B c) (B d) - l (A a) (A b) (A c) (A d)

theorem defectClosed {w : Co4} {A B : Col X} {l r : Co3}
    (hw : Closed w) (hl : boundary A l w) (hr : boundary B r w) (a b c d e : X) :
    coc (defect w A B l r) a b c d e % 8 = 0 := by
  have u := hl a b c d e
  have v := hr a b c d e
  have h := edge w hw (A a) (B a) (A b) (B b) (A c) (B c) (A d) (B d) (A e) (B e)
  simp only [coc,defect,d3,S04] at *
  omega

def extend (T : Three X) (pin : X → X) (b : Face X) : Face X := fun x y z =>
  b x y z - prism T id pin x y z

theorem fromStabilizer {w : Co4} {A B : Col X} {l r : Co3}
    (hw : Closed w) (hl : boundary A l w) (hr : boundary B r w) (pin : X → X)
    (F : Face X) (h : ∀ a b c d,
      (df F a b c d - defect w A B l r (pin a) (pin b) (pin c) (pin d)) % 8 = 0) :
    ModuleLaw w A B l r (extend (defect w A B l r) pin F) := by
  intro a b c d
  have k := prismLaw _ (defectClosed hw hl hr) id pin a b c d
  have e := h a b c d
  simp only [df,id,extend,defect] at *
  omega

end Junction
#print axioms Junction.prismLaw
#print axioms Junction.changeSection
#print axioms Junction.sectionCell
#print axioms Junction.defectClosed
#print axioms Junction.fromStabilizer
