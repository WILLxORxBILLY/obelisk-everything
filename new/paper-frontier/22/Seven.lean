import Std
namespace Seven
set_option autoImplicit false
set_option maxHeartbeats 5000000
-- Six mod-two moments and the total determine all seven multiplicities.
theorem moments (a b c d e f g : Bool)
    (total : (a ^^ b ^^ c ^^ d ^^ e ^^ f ^^ g) = true)
    (i : (a ^^ c ^^ e ^^ g) = false)
    (j : (b ^^ c ^^ f ^^ g) = false)
    (k : (d ^^ e ^^ f ^^ g) = false)
    (ij : (c ^^ g) = false) (ik : (e ^^ g) = false) (jk : (f ^^ g) = false) :
    a ∧ b ∧ c ∧ d ∧ e ∧ f ∧ g := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp_all
-- rank two. anisotropic plane x,y plus charged radical r and optional silent c
-- t is the coefficient of r, z that of c. Exclude r itself.
theorem onlyCentral (x y z t : Bool)
    (charged : ((x || y) ^^ t) = true)
    (legal : (x || y || z || !t) = true) (has : t = true) :
    ¬ x ∧ ¬ y ∧ z := by
  revert x y z t
  decide +kernel
-- A column dual to r never leaves the diagonal (z,t) on this word.
abbrev Dir := Bool × Bool × Bool × Bool
def ok (a : Dir) :=
  let (x,y,z,t) := a
  (((x || y) ^^ t) && (x || y || z || !t))
def update (s a : Dir) : Dir :=
  let (u,v,w,b) := s
  let (x,y,z,t) := a
  if t ^^ (x && v) ^^ (y && u) then (u ^^ x,v ^^ y,w ^^ z,b ^^ t) else s
def diag (z : Bool) : Dir := (false,false,z,z)
theorem hold (a : Dir) (b : Bool) (h : ok a) :
    update (diag b) a = diag (b ^^ a.2.2.2) := by
  obtain ⟨x,y,z,t⟩ := a
  revert x y z t b
  decide +kernel
theorem rankTwo (l : List Dir) (good : ∀ a ∈ l, ok a) (b : Bool) :
    l.foldl update (diag b) ≠ (false,false,false,true) := by
  induction l generalizing b with
  | nil => cases b <;> decide
  | cons a l ih =>
    rw [List.foldl_cons,hold a b (good a (by simp))]
    exact ih (fun x hx => good x (by simp [hx])) _
-- Numerical implication of Sylvester, no parity lemma needed.
theorem budget (k t : Nat) (lower : 2*k ≤ t+1) (small : t ≤ 7)
    (nonzero : 0 < k) (flat : k ≤ 4 → 7 ≤ t ∧ 4 ≤ k) :
    t = 7 ∧ k = 4 := by omega
-- Normal form of the charge cocycle calculation. A=eta(a,x), C=eta(x,a)
-- B=eta(a,y), D=eta(y,a). Hits are A xor C and B xor D.
theorem turnLaw (A B C D : Bool) :
    let u := A ^^ C
    let v := B ^^ D
    (((u && A) ^^ (v && B)) ^^ ((u ^^ v) && (A ^^ B))) =
    ((u && B) ^^ (v && C) ^^ (u && v)) := by
  revert A B C D
  decide +kernel

variable {V : Type} (add : V → V → V) (eta : V → V → Bool)
structure Step (V : Type) where
  g : V → V
  s : V → Bool
def good (w : Step V) :=
  (∀ x y, w.g (add x y) = add (w.g x) (w.g y)) ∧
  ∀ x y, (w.s (add x y) ^^ eta x y) =
    (w.s x ^^ w.s y ^^ eta (w.g x) (w.g y))
def comp (a b : Step V) : Step V :=
  ⟨fun x => b.g (a.g x),fun x => a.s x ^^ b.s (a.g x)⟩
theorem closed (a b : Step V) (ha : good add eta a) (hb : good add eta b) :
    good add eta (comp a b) := by
  constructor
  · intro x y
    simp [comp,ha.1,hb.1]
  · intro x y
    have aux (i j k l m n p q r : Bool) (one : (i ^^ p) = (j ^^ k ^^ q))
        (two : (l ^^ q) = (m ^^ n ^^ r)) :
        (i ^^ l ^^ p) = ((j ^^ m) ^^ (k ^^ n) ^^ r) := by
      revert i j k l m n p q r
      decide +kernel
    simp only [comp,ha.1]
    exact aux _ _ _ _ _ _ _ _ _ (ha.2 x y) (hb.2 (a.g x) (a.g y))
theorem collapse (a : Step V) (h : good add eta a) (x y : V)
    (hx : a.g x = x) (hy : a.g y = y) :
    a.s (add x y) = (a.s x ^^ a.s y) := by
  have e := h.2 x y
  rw [hx,hy] at e
  cases he : eta x y <;> simp [he] at e <;> exact e
#print axioms moments
#print axioms onlyCentral
#print axioms rankTwo
#print axioms budget
#print axioms turnLaw
#print axioms closed
#print axioms collapse
end Seven
