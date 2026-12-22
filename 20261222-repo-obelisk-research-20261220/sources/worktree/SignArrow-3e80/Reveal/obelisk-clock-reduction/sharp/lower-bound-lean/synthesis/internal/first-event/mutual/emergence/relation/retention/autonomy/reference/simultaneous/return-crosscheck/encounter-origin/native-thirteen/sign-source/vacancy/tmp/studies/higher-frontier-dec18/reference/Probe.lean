import Obelisk
open Obelisk.One

namespace BoundaryRef
noncomputable section
variable {P : Type} {H : Op P} {a b e : P}

def pick (u v : P) (x : Bool) : P := if x then v else u

theorem two (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
    (x y z : Bool) :
    s H (pick a b x) (pick a b y) (pick a b z) = pick a b z := by
  have l := (axiom_iff H).mp h
  have m := of_triple ab ae be
  have u := l.fixed m a b ab
  have v := l.fixed m b a ab.symm
  cases x <;> cases y <;> cases z <;> simp [pick, u, v]

theorem swap (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
    (x : Bool) :
    s H e (s H a b e) (pick a b x) = pick a b (!x) := by
  obtain ⟨_,_,_,_,f,g,_⟩ := h.fourth a b e ab ae be
  cases x <;> simp [pick, f, g]

theorem parity (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
    (x y z : Bool) :
    s H (pick a b x) (pick a b y) (pick e (s H a b e) z) =
      pick e (s H a b e) (z ^^ x ^^ y) := by
  have t := (axiom_iff H).mp h
  obtain ⟨_,_,_,f,_,_,_⟩ := h.fourth a b e ab ae be
  cases x <;> cases y <;> cases z <;> simp [pick, t.sym b a, f]

def meet (H : Op P) (a b e x y : P) :=
  s H (s H x (s H a e y) a) (s H a b e) a

theorem conjunction (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
    (x y : Bool) :
    meet H a b e (pick a b x) (pick a b y) = pick a b (x && y) := by
  have l := (axiom_iff H).mp h
  have m := of_triple ab ae be
  obtain ⟨da,_,_,_,f,_,_⟩ := h.fourth a b e ab ae be
  obtain ⟨ca,_,_,_,g,_,_⟩ := h.fourth a e b ae ab be.symm
  have fa := (l.fixed m b a ab.symm a).mpr (.inr rfl)
  cases x <;> cases y <;> simp only [pick, Bool.false_eq_true, ite_false,
    ite_true, Bool.and_false, Bool.and_true, meet, l.anchor m a e ae,
    l.anchor m a _ ca.symm, l.anchor m a _ da.symm, fa, diag, id_eq, g, f]

abbrev Bits := Bool × Bool × Bool
def A (t : Bits) : Bits := (!t.1,t.2.1,t.2.2 ^^ t.1)
def B (t : Bits) : Bits := (t.1,!t.2.1,t.2.2 ^^ t.1 ^^ t.2.1)
def Z (t : Bits) : Bits := (t.1,t.2.1,!t.2.2)
def enc (H : Op P) (a b e : P) (t : Bits) : P × P × P :=
  (pick a b t.1, pick a b t.2.1, pick e (s H a b e) t.2.2)
def left (H : Op P) (a b e : P) (t : P × P × P) : P × P × P :=
  (s H e (s H a b e) t.1, t.2.1, s H a t.1 t.2.2)
def right (H : Op P) (a b e : P) (t : P × P × P) : P × P × P :=
  (t.1, s H e (s H a b e) t.2.1, s H t.1 t.2.1 t.2.2)

theorem implements (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) (t : Bits) :
    left H a b e (enc H a b e t) = enc H a b e (A t) ∧
    right H a b e (enc H a b e t) = enc H a b e (B t) := by
  have f := parity h ab ae be false t.1 t.2.2
  simp only [Bool.xor_false] at f
  constructor
  · simp only [left, enc, A, swap h ab ae be]
    exact congrArg (fun u => (pick a b (!t.1), pick a b t.2.1, u)) f
  · simp only [right, enc, B, swap h ab ae be, parity h ab ae be]

theorem quaternion : ∀ t : Bits, A (A t) = Z t ∧ B (B t) = Z t ∧
    A (B t) = Z (B (A t)) ∧ Z (Z t) = t ∧ (Z t).2.2 ≠ t.2.2 := by
  rintro ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> decide

theorem separates (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) (t : Bits) :
    (enc H a b e (Z t)).2.2 ≠ (enc H a b e t).2.2 := by
  have de := (h.fourth a b e ab ae be).2.2.1
  simp only [enc,Z]
  cases t.2.2 <;> simp [pick,de,Ne.symm de]

def Recover {X Y T : Type} (r : X → Y) (f : X → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x,x,rfl⟩ = f x

theorem exactRepair {X Y : Type} (probe : X × Bool → Y) :
    Recover (fun x => (x.1, probe x)) (fun x => x.2) ↔
    ∀ g, probe (g,false) ≠ probe (g,true) := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h g e
    have f : false = true := h (g,false) (g,true) (Prod.ext rfl e)
    contradiction
  · rintro h ⟨g,u⟩ ⟨k,v⟩ e
    simp only [Prod.mk.injEq] at e
    obtain ⟨rfl,eq⟩ := e
    cases u <;> cases v
    · rfl
    · exact (h _ eq).elim
    · exact (h _ eq.symm).elim
    · rfl

end
end BoundaryRef

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms BoundaryRef.two
#print axioms BoundaryRef.swap
#print axioms BoundaryRef.parity
#print axioms BoundaryRef.conjunction
#print axioms BoundaryRef.implements
#print axioms BoundaryRef.quaternion
#print axioms BoundaryRef.separates
#print axioms BoundaryRef.exactRepair
