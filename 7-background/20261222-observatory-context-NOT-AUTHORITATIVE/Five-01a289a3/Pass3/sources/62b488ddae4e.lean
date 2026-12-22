import BulkSelection

/-! The two fields may interact before accepting an output. The observer
is granted its whole local directed input and its own proposed depth.
The sender sees the other local input and proposed depth. No state crosses
from one trial to the next. -/
namespace Contact
open Obelisk Leg TwistStudy

structure Trial (p : Patch) (t : Fin 2) (w : Window) where
  e : Leg
  full : edge p t e
  u : Rat
  v : Rat
  left : ends (X w e) u
  right : ends (Y w e) v

variable {p : Patch} {t : Fin 2} {w : Window}

theorem range (x : Trial p t w) :
    (x.u = w.a ∨ x.u = w.b) ∧ (x.v = w.a ∨ x.v = w.b) := by
  have l := x.left
  have r := x.right
  obtain ⟨a,b,c,d,f,g⟩ := read w
  cases i : x.e <;> simp only [i,a,b,c,d,f,g,ends] at l r <;> grind

def result (x : Trial p t w) := IsCell (ofPair x.u x.v ())
def record {M : Type} (send : Input → Rat → M) (x : Trial p t w) :=
  (Y w x.e,x.v,send (X w x.e) x.u)

def Decodes (p : Patch) (t : Fin 2) (w : Window) {M : Type} (send : Input → Rat → M) :=
  ∃ d : {y // ∃ x : Trial p t w, record send x = y} → Prop,
    ∀ x : Trial p t w, d ⟨record send x,x,rfl⟩ = result x

theorem collision (h : Covers p t) (ht : t = 0) :
    ∃ x y : Trial p t w, x.e = direct ∧ y.e = direct ∧ x.u = w.a ∧ y.u = w.b ∧
    x.v = w.a ∧ y.v = w.a ∧ result x ∧ ¬ result y := by
  have ok := (shortcut p t h).mpr ht
  obtain ⟨_,b,c,_,f,g⟩ := read w
  have l : ends (X w direct) w.a := by simp [ends,f,c]
  have k : ends (X w direct) w.b := by simp [ends,f,c]
  have r : ends (Y w direct) w.a := by simp [ends,g,b]
  exact ⟨⟨direct,ok,_,_,l,r⟩,⟨direct,ok,_,_,k,r⟩,rfl,rfl,rfl,rfl,rfl,rfl,
    (sites w).2.1,(sites w).2.2.2.2.2.2⟩

/-- Even if the sender can look at its own contact, this one distinction
is necessary and sufficient. -/
theorem message {M : Type} (h : Covers p t) (send : Input → Rat → M) :
    Decodes p t w send ↔
    t = 1 ∨ (send (w.a,w.b) w.a ≠ send (w.a,w.b) w.b ∧
      send (w.a,w.a) w.a ≠ send (w.a,w.b) w.b) := by
  rw [Decodes,recovery_iff_constant_on_fibres]
  obtain ⟨a,b,c,d,f,g⟩ := read w
  have gap := w.gap
  constructor
  · intro same
    by_cases ht : t = 1
    · exact Or.inl ht
    right
    obtain ⟨x,y,i,j,u,v,r,s,ok,bad⟩ := collision (w:=w) h (by omega)
    constructor
    · intro z
      have m := same x y (by simp only [record,i,j,u,v,r,s,f,c,z])
      exact bad (m ▸ ok)
    · intro z
      let other : Trial p t w := ⟨lower,h.1,w.a,w.a,(available w).1.1,(available w).1.2⟩
      have m := same other y (by simp only [other,record,j,v,s,f,g,c,a,z])
      apply bad
      rw [← m]
      exact (sites w).2.1
  · intro m x y eq
    simp only [record,Prod.mk.injEq] at eq
    have hx := (corners w x.e _ _ x.left x.right)
    have hy := (corners w y.e _ _ y.left y.right)
    have ax := range x
    have ay := range y
    have jx := x.full
    have jy := y.full
    have sh := shortcut p t h
    have lx := x.left
    have ly := y.left
    have rx := x.right
    have ry := y.right
    apply propext
    unfold result
    rw [hx,hy]
    cases i : x.e <;> cases j : y.e <;>
      simp only [i,j,a,b,c,d,f,g,ends] at lx ly rx ry eq jx jy ⊢ <;> grind

/-- Ignore the sender's contact. One current comparison suffices. -/
def flag (w : Window) (_ : Input) (u : Rat) := decide (u = w.b)
theorem repair (h : Covers p t) :
    Decodes p t w (flag w) ∧
    (Decodes p t w (fun _ _ => ()) ↔ Local p t w) := by
  rw [message h,message h,select p t w h]
  simp [flag,show w.a ≠ w.b by have := w.gap; grind]

/-- Total alternative. Keep legal proposals fixed, swap the others. This
uses only this trial's two depths. It stores no extra bit. -/
def settle (u v : Rat) := if u ≤ v then ofPair u v () else ofPair v u ()

theorem noRegister (x : Trial p t w) :
    IsCell (settle x.u x.v) ∧ (result x → settle x.u x.v = ofPair x.u x.v ()) ∧
    (¬ result x → settle x.u x.v = cell w) := by
  have k := corners w x.e _ _ x.left x.right
  have m := range x
  have a := w.pos
  have b := w.last
  have c := w.gap
  unfold result settle cell
  split <;> simp only [isCell_ofPair_iff] at * <;> grind

theorem counterexample (w : Window) :
    (Covers (demo 0) 0 ∧ Covers (demo 1) 1) ∧
    (∀ t, ∀ x : Trial (demo t) t w, IsCell (settle x.u x.v)) ∧
    (∀ t, Decodes (demo t) t w (flag w)) ∧
    (∀ s r n, run untwisted s r n = run twisted s r n) ∧
    ¬ Admits w zero ∧ Admits w twist :=
  ⟨⟨both 0,both 1⟩,fun _ x => (noRegister x).1,
    fun t => (repair (both t)).1,countermodel.2.2,(instantiated w).2.2⟩

end Contact
#print axioms Contact.range
#print axioms Contact.collision
#print axioms Contact.message
#print axioms Contact.repair
#print axioms Contact.noRegister
#print axioms Contact.counterexample
