import Std
/- No primitive on pairs is supplied. A probe either separates two items
   or identifies them. Compare probes by whether this partition changes. -/
namespace Cuts
structure Table (X : Type) where
  D : X → X → Bool
  sym : ∀ x y, D x y = D y x
  alt : ∀ x, D x x = false

variable {X : Type} (T : Table X)
def split (p : X × X) (t : X) := T.D t p.1 != T.D t p.2
def rect (p q : X × X) := split T p q.1 != split T p q.2

theorem active {a b : X} (h : T.D a b = true) :
    T.D a a ≠ T.D a b := by rw [T.alt,h]; decide

theorem recover (p : X × X) (t : X) :
    (T.D t p.1 != split T p t) = T.D t p.2 := by
  unfold split
  cases T.D t p.1 <;> cases T.D t p.2 <;> rfl

theorem rectSym (p q : X × X) : rect T p q = rect T q p := by
  unfold rect split
  rw [T.sym q.1 p.1,T.sym q.1 p.2,T.sym q.2 p.1,T.sym q.2 p.2]
  cases T.D p.1 q.1 <;> cases T.D p.1 q.2 <;> cases T.D p.2 q.1 <;>
    cases T.D p.2 q.2 <;> rfl

theorem rectAlt (p : X × X) : rect T p p = false := by
  unfold rect split
  rw [T.alt,T.alt,T.sym p.1 p.2]
  cases T.D p.2 p.1 <;> rfl

def pairs : Table (X × X) where
  D := rect T
  sym := rectSym T
  alt := rectAlt T

theorem silent (a : X) (p : X × X) : rect T (a,a) p = false := by
  simp [rect,split]

theorem shared (p : X × X) (t : X) :
    rect T p (p.1,t) = (T.D p.1 p.2 != split T p t) := by
  unfold rect
  simp [split,T.alt]

theorem embedding (a : X) (h : ∀ x, T.D a x = false) (x y : X) :
    rect T (x,a) (y,a) = T.D x y := by
  unfold rect split
  simp [h,T.sym y a,T.sym y x]

theorem oneCut : (∀ p q, rect T p q = false) ↔
    (∀ a x y, T.D x y = (T.D a x != T.D a y)) := by
  constructor
  · intro h a x y
    have g := h (x,y) (x,a)
    rw [shared] at g
    simpa [split] using g
  · intro h p q
    have e (u : X) : split T p u = T.D p.1 p.2 := (h u p.1 p.2).symm
    simp [rect,e]

theorem positiveIff :
    (∃ p q, rect T p q = true) ↔
    (∃ x y t, T.D x y = true ∧ T.D t x = T.D t y) := by
  constructor
  · rintro ⟨p,q,k⟩
    have n : ¬ ∀ a x y, T.D x y = (T.D a x != T.D a y) := by
      intro h
      exact Bool.noConfusion (k.symm.trans ((oneCut T).mpr h p q))
    apply Classical.byContradiction
    intro h
    apply n
    intro a x y
    have e := T.sym x y
    have i := T.sym a x
    have j := T.sym a y
    have c (u v w : X) : T.D u v = true → T.D w u ≠ T.D w v :=
      fun b d => h ⟨u,v,w,b,d⟩
    have g := c x y a
    have l := c a y x
    have r := c a x y
    cases k₁ : T.D x y <;> cases k₂ : T.D a x <;> cases k₃ : T.D a y <;> grind
  · rintro ⟨x,y,t,e,h⟩
    refine ⟨(x,y),(x,t),?_⟩
    rw [shared]
    simp [split,e,h]

theorem switchIff (V : Table X) (a : X) :
    (∀ p q, rect T p q = rect V p q) ↔
    (∃ f : X → Bool, ∀ x y, V.D x y = ((T.D x y != f x) != f y)) := by
  constructor
  · intro h
    refine ⟨fun x => T.D a x != V.D a x, fun x y => ?_⟩
    have g := h (x,y) (x,a)
    rw [shared,shared] at g
    simp only [split] at g
    exact (show ∀ i j l u v w : Bool,
       (i != (j != l)) = (u != (v != w)) → u = ((i != (j != v)) != (l != w))
       by decide) _ _ _ _ _ _ g
  · rintro ⟨f,h⟩ p q
    have step (t : X) : split V p t = ((split T p t != f p.1) != f p.2) := by
      unfold split
      rw [h,h]
      exact (show ∀ i j a b c : Bool,
        (((i != a) != b) != ((j != a) != c)) = (((i != j) != b) != c)
        by decide) _ _ _ _ _
    unfold rect
    rw [step,step]
    exact (show ∀ i j a b : Bool, (i != j) = (((i != a) != b) != ((j != a) != b))
      by decide) _ _ _ _

end Cuts
#print axioms Cuts.active
#print axioms Cuts.recover
#print axioms Cuts.rectSym
#print axioms Cuts.rectAlt
#print axioms Cuts.silent
#print axioms Cuts.shared
#print axioms Cuts.embedding
#print axioms Cuts.oneCut
#print axioms Cuts.positiveIff
#print axioms Cuts.switchIff
