import Std
set_option autoImplicit false
namespace Present
class Bank (V : Type) extends Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x
  assoc : ∀ x y z : V, (x+y)+z=x+(y+z)
open Bank
variable {V : Type} [Bank V]
def turn (a b : V) := if B a b then b+a else b
def active (a : V) := ∃ z, B a z = true
theorem right (a b c : V) : B a (b+c) = (B a b ^^ B a c) := by
  rw [recp,lin,recp b,recp c]
theorem same (a x : V) : B a (turn a x) = B a x := by
  unfold turn
  split
  · simp [right,silent]
  · rfl
theorem back (a x : V) : turn a (turn a x) = x := by
  unfold turn
  cases h : B a x <;> simp [right,h,silent,cancel]
theorem possible (a y : V) : ∃ x, turn a x = y := ⟨turn a y,back a y⟩
theorem fibre (a y : V) :
    (∃ x, B a x = true ∧ turn a x = y) ↔ B a y = true := by
  constructor
  · rintro ⟨x,h,rfl⟩
    rw [same,h]
  · intro h
    exact ⟨turn a y, by rw [same,h], back a y⟩
theorem uniqueOld (a x y : V) (h : B a x = true) (e : turn a x = y) :
    x = y+a := by
  subst y
  simp [turn,h,cancel]
theorem exchange (a x : V) (h : B a x = true) :
    turn (turn a x) a = x ∧ turn (turn a x) x = a := by
  have p : B x a = true := by rw [recp,h]
  have r : a+(x+a) = x := by rw [comm a (x+a),cancel]
  have s : x+(x+a) = a := by rw [comm x a,comm x (a+x),cancel]
  simp [turn,h,lin,silent,p,r,s]
theorem comparison (a x p : V) (h : B a x = true) :
    B (turn a x) p = (B x p ^^ B a p) := by
  simp [turn,h,lin]
theorem common (a b : V) (ha : active a) (hb : active b) :
    ∃ y, B a y = true ∧ B b y = true := by
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hb
  cases h : B b u with
  | true => exact ⟨u,hu,h⟩
  | false =>
    cases k : B a v with
    | true => exact ⟨v,k,hv⟩
    | false => exact ⟨u+v,by rw [right,hu,k];rfl,by rw [right,h,hv];rfl⟩
theorem onlyConstant {A : Type} (q read : V → A)
    (dec : ∀ a x, B a x = true → read (turn a x) = q a)
    (a b : V) (ha : active a) (hb : active b) : q a = q b := by
  obtain ⟨y,u,v⟩ := common a b ha hb
  obtain ⟨x,p,h⟩ := (fibre a y).mpr u
  obtain ⟨z,r,k⟩ := (fibre b y).mpr v
  rw [← dec a x p,← dec b z r,h,k]
theorem twoHits (a y : V) (ha : active a) (hy : active y) :
    ∃ x b, B a x = true ∧ B b (turn a x) = true ∧ turn b (turn a x) = y := by
  obtain ⟨u,h,k⟩ := common a y ha hy
  obtain ⟨x,p,e⟩ := (fibre a u).mpr h
  have s : B (y+u) u = true := by rw [lin,k,silent];rfl
  exact ⟨x,y+u,p,by rw [e,s],by rw [e,turn,ite_eq_left s,comm u (y+u),cancel]⟩
theorem fork (h a x : V) (p : B h a = true) (q : B h x = true)
    (r : B a x = false) :
    B (turn h a) x = true ∧ B a (turn h x) = true ∧
    turn (turn h a) x = turn a (turn h x) ∧ turn h a ≠ a := by
  have t : B a h = true := by rw [recp,p]
  have j : B (turn h a) x = true := by rw [turn,ite_eq_left p,lin,r,q];rfl
  have k : B a (turn h x) = true := by rw [turn,ite_eq_left q,right,r,t];rfl
  refine ⟨j,k,?_,?_⟩
  · simp only [turn,p,q,r,lin,right,t,ite_true,Bool.false_xor]
    rw [assoc,comm a h]
  · intro e
    rw [e,r] at j
    cases j
#print axioms possible
#print axioms fibre
#print axioms uniqueOld
#print axioms exchange
#print axioms comparison
#print axioms common
#print axioms onlyConstant
#print axioms twoHits
#print axioms fork
end Present
