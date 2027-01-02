import Std
set_option autoImplicit false
namespace Comparison
variable {A : Type} (op : A → A → A) (B : A → A → Bool)

def LeftLaw := ∀ x y z, B (op x y) z = (B x z ^^ B y z)
def RightLaw := ∀ x y z, B z (op x y) = (B z x ^^ B z y)
def Reciprocal := ∀ x y, B x y = B y x
def Silent := ∀ x, B x x = false

theorem otherSlot (l : LeftLaw op B) (r : Reciprocal B) :
    RightLaw op B := by
  intro a b c
  rw [r c,l,r a,r b]

theorem reciprocity (l : LeftLaw op B) (r : RightLaw op B)
    (d : Silent B) : Reciprocal B := by
  intro a b
  have k := d (op a b)
  rw [l,r,r,d,d] at k
  cases u : B a b <;> cases v : B b a <;> simp_all

-- A single product of a positive pair cannot have an ordinary reciprocal argument.
theorem noProduct (l : LeftLaw op B) (r : Reciprocal B) (d : Silent B)
    (a b : A) (ab : B a b = true) :
    ¬ ∃ c, ∀ x, B c x = (B a x && B b x) := by
  rintro ⟨c,hc⟩
  have R := otherSlot op B l r
  have w := hc (op a b)
  rw [R,hc,hc,R,R,d,d,ab,r b a,ab] at w
  contradiction

-- The stronger law without diagonal silence. Every 2 x 2 minor vanishes.
theorem minor (l : LeftLaw op B) (r : Reciprocal B)
    (prod : ∀ a b, ∃ c, ∀ x, B c x = (B a x && B b x))
    (a b x y : A) : (B a x && B b y) = (B a y && B b x) := by
  obtain ⟨c,hc⟩ := prod a b
  have R := otherSlot op B l r
  have w := hc (op x y)
  rw [R,hc,hc,R,R] at w
  revert w
  cases B a x <;> cases B a y <;> cases B b x <;> cases B b y <;> decide

theorem atMostOne (l : LeftLaw op B) (r : Reciprocal B)
    (prod : ∀ a b, ∃ c, ∀ x, B c x = (B a x && B b x))
    (p q : A) (hit : B p q = true) :
    ∀ a b, B a b = (B p a && B p b) := by
  intro a b
  have h := minor op B l r prod p q p q
  rw [hit,r q p,hit] at h
  have pp : B p p = true := by
    cases hx : B p p <;> simp_all
  have k := minor op B l r prod p a p b
  rw [pp,r a p] at k
  simpa [Bool.and_comm] using k

-- The same four names, two law tables. Finitely many grade bits are used
-- to build an explicit pair of perfect forms. t toggles the middle edge.
structure V where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  deriving DecidableEq
def e1 : V := ⟨true,false,false,false⟩
def e2 : V := ⟨false,true,false,false⟩
def e3 : V := ⟨false,false,true,false⟩
def e4 : V := ⟨false,false,false,true⟩
def add (x y : V) : V := ⟨x.a ^^ y.a,x.b ^^ y.b,x.c ^^ y.c,x.d ^^ y.d⟩
def law (t : Bool) (x y : V) : Bool :=
  (x.a && y.b) ^^ (x.b && y.a) ^^ (x.c && y.d) ^^ (x.d && y.c) ^^
    (t && ((x.b && y.c) ^^ (x.c && y.b)))
def decode (t : Bool) (w : V) : V :=
  ⟨w.b ^^ (t && w.d), w.a, w.d, w.c ^^ (t && w.a)⟩
def row (t : Bool) (x : V) : V :=
  ⟨law t x e1,law t x e2,law t x e3,law t x e4⟩

theorem perfect (t : Bool) (x : V) : decode t (row t x) = x ∧ row t (decode t x) = x := by
  rcases x with ⟨a,b,c,d⟩
  cases t <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem silentBoth (t : Bool) : Silent (law t) := by
  rintro ⟨a,b,c,d⟩
  cases t <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem splitLeft (x y z : Bool) : ((x ^^ y) && z) = ((x && z) ^^ (y && z)) := by
  cases x <;> cases y <;> cases z <;> rfl
theorem splitRight (x y z : Bool) : (x && (y ^^ z)) = ((x && y) ^^ (x && z)) := by
  cases x <;> cases y <;> cases z <;> rfl
theorem symBoth (t : Bool) : Reciprocal (law t) := by
  rintro ⟨a,b,c,d⟩ ⟨i,j,k,m⟩
  simp only [law,Bool.and_comm,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]
theorem joins (t : Bool) : LeftLaw add (law t) := by
  rintro ⟨a,b,c,d⟩ ⟨i,j,k,m⟩ ⟨s,u,v,w⟩
  simp only [law,add]
  simp only [splitRight,Bool.and_comm,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]
theorem sameAxis (x : V) : law false e1 x = law true e1 x := by
  simp [law,e1]
theorem opposite : law false e2 e3 = false ∧ law true e2 e3 = true := by decide

#print axioms reciprocity
#print axioms noProduct
#print axioms minor
#print axioms atMostOne
#print axioms perfect
#print axioms silentBoth
#print axioms symBoth
#print axioms joins
#print axioms sameAxis
#print axioms opposite
end Comparison
