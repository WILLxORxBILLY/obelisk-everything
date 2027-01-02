import Obelisk.Readings.PortAxiom
import Obelisk.Recovery

namespace Encounter
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ f : {v // ∃ x, r x = v} → Z, ∀ x, f ⟨r x,x,rfl⟩ = t x

theorem ends (h : Axiom H) (m : Room P) (a b : P) :
    s H a b a = a ∧ s H a b b = b := by
  have L := (axiom_iff H).mp h
  by_cases eq : a = b
  · simp [eq]
  exact ⟨L.anchor m a b eq,(L.fixed m a b eq b).mpr (.inr rfl)⟩

-- Three simultaneous answers suffice to generate the input triple again.
abbrev Tri (P : Type) := P × P × P
def triangle (H : Op P) : Tri P → Tri P
  | (a,b,c) => (s H b c a,s H a c b,s H a b c)

theorem first (h : Axiom H) (m : Room P) (a b c : P) :
    s H (s H a c b) (s H a b c) (s H b c a) = a := by
  have L := (axiom_iff H).mp h
  by_cases ab : a = b
  · subst b
    simp [(ends h m a c).1]
  by_cases ac : a = c
  · subst c
    simp [(ends h m b a).2,(ends h m a b).1]
  by_cases bc : b = c
  · subst c
    simp
  let d := s H a b c
  let e := s H a c b
  let g := s H b c a
  obtain ⟨da,_,_,_,_,_,de⟩ := h.fourth a b c ab ac bc
  obtain ⟨_,_,ga,_,u,v,_⟩ := h.fourth b c a bc (Ne.symm ab) (Ne.symm ac)
  have swap : s H a g d = e := by
    unfold d g
    rw [L.carry,(ends h m _ _).1,u,v]
  have r : s H d e a = g := (L.exchange m).reciprocal ga.symm de swap
  change s H e d g = a
  rw [L.sym e d,← r,L.twice]

theorem three (h : Axiom H) (m : Room P) (r : Tri P) :
    triangle H (triangle H r) = r := by
  obtain ⟨a,b,c⟩ := r
  have L := (axiom_iff H).mp h
  apply Prod.ext
  · exact first h m a b c
  apply Prod.ext
  · simpa only [triangle,L.sym b a] using first h m b a c
  · simpa only [triangle,L.sym c a,L.sym c b] using first h m c a b

abbrev Quad (P : Type) := P × P × P × P
def square (H : Op P) : Quad P → Quad P
  | (x,y,z,w) => (s H y w x, s H x z y, s H y w z, s H x z w)
def paired (p q : P) : Quad P := (p,p,q,q)
def active (r : Quad P) : Prop :=
  let (x,y,z,w) := r
  x ≠ y ∧ x ≠ z ∧ x ≠ w ∧ y ≠ z ∧ y ≠ w ∧ z ≠ w
def make (H : Op P) (p q x : P) : Quad P :=
  let y := s H p q x
  (x,y,s H p y x,s H x p y)

theorem fixed (h : Axiom H) (m : Room P) (p q : P) :
    square H (paired p q) = paired p q := by
  simp [square,paired,(ends h m p q).1,(ends h m p q).2]

theorem fresh (h : Axiom H) (p q x : P) (pq : p ≠ q) (px : p ≠ x) (qx : q ≠ x) :
    active (make H p q x) := by
  obtain ⟨yp,_,yx,_⟩ := h.fourth p q x pq px qx
  obtain ⟨_,zy,zx,_,_,_,zw⟩ := h.fourth p _ x yp.symm px yx
  obtain ⟨wx,_,wy,_⟩ := h.fourth x p _ px.symm yx.symm yp.symm
  rw [((axiom_iff H).mp h).sym p x] at zw
  exact ⟨yx.symm,zx.symm,wx.symm,zy.symm,wy.symm,zw⟩

theorem forward (h : Axiom H) (p q x : P) (pq : p ≠ q) (px : p ≠ x) (qx : q ≠ x) :
    square H (make H p q x) = paired p q := by
  let y := s H p q x
  let z := s H p y x
  let w := s H x p y
  have L := (axiom_iff H).mp h
  have m := of_triple pq px qx
  obtain ⟨yp,_,yx,_,xy,_⟩ := h.fourth p q x pq px qx
  obtain ⟨_,_,_,_,xz1,xz2,_⟩ := h.fourth p y x yp.symm px yx
  obtain ⟨_,_,_,_,yw1,yw2,_⟩ := h.fourth x p y px.symm yx.symm yp.symm
  change (s H y w x,s H x z y,s H y w z,s H x z w) = (p,p,q,q)
  refine Prod.ext yw1 (Prod.ext xz2 (Prod.ext ?_ ?_))
  · change s H y w z = q
    unfold z
    rw [L.carry,(ends h m y w).1]
    have a : s H y w x = p := yw1
    have b : s H y w p = x := yw2
    rw [a,b]
    exact xy
  · change s H x z w = q
    unfold w
    rw [L.carry,(ends h m x z).1]
    have a : s H x z p = y := xz1
    have b : s H x z y = p := xz2
    rw [a,b]
    exact xy

-- A single adjacent equality of answers in an active square already
-- determines the opposite adjacent equality. No choice of second answer.
theorem forced (h : Axiom H) (x y z w p : P) (a : active (x,y,z,w))
    (f : s H y w x = p) (g : s H x z y = p) :
    let q := s H x y p
    p ≠ q ∧ p ≠ x ∧ q ≠ x ∧ (x,y,z,w) = make H p q x ∧
    square H (x,y,z,w) = paired p q := by
  obtain ⟨xy,xz,xw,yz,yw,_⟩ := a
  have L := (axiom_iff H).mp h
  have m := of_triple xy xz yz
  let X := L.exchange m
  have F := h.fourth y w x yw xy.symm xw.symm
  rw [f] at F
  obtain ⟨py,_,px,_⟩ := F
  let q := s H x y p
  obtain ⟨qx,_,qp,_,u,_⟩ := h.fourth x y p xy px.symm py.symm
  have w' : s H x p y = w := X.reciprocal yw px.symm f
  have z' : s H p y x = z := by
    rw [L.sym p y]
    exact X.reciprocal xz py.symm g
  have idn : (x,y,z,w) = make H p q x := by
    change (x,y,z,w) = (x,s H p (s H x y p) x,s H p (s H p (s H x y p) x) x,s H x p (s H p (s H x y p) x))
    rw [u,z',w']
  refine ⟨qp.symm,px,qx,idn,?_⟩
  change square H (x,y,z,w) = paired p q
  rw [idn,forward h _ _ _ qp.symm px qx]

#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ends
#print axioms first
#print axioms three
#print axioms fixed
#print axioms fresh
#print axioms forward
#print axioms forced
end
end Encounter
