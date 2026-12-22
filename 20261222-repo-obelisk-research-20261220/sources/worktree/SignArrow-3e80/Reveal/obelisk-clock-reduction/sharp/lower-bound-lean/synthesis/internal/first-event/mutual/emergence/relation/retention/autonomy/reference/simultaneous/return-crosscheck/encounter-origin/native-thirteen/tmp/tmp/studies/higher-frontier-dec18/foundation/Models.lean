import Obelisk
open Obelisk.One

namespace BoundaryModels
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

def plain (H : Op P) (a b e : P) (t : P × P × P) : P × P × P :=
  (t.1, s H e (s H a b e) t.2.1, s H a t.2.1 t.2.2)
def flat (t : Bits) : Bits := (t.1,!t.2.1,t.2.2 ^^ t.2.1)

theorem otherWiring (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) (t : Bits) :
    plain H a b e (enc H a b e t) = enc H a b e (flat t) := by
  have f := parity h ab ae be false t.2.1 t.2.2
  simp only [Bool.xor_false] at f
  simp only [plain, enc, flat, swap h ab ae be]
  exact congrArg (fun u => (pick a b t.1,pick a b (!t.2.1),u)) f

theorem counter (t : Bits) : flat (A t) = A (flat t) ∧ flat (flat t) = Z t ∧
    (flat t).1 = (B t).1 ∧ (flat t).2.1 = (B t).2.1 ∧
    flat (A (flat (A t))) = t ∧ B (A (B (A t))) = Z t := by
  rcases t with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> decide

theorem rawCollision (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) (t : Bits) :
    let l := left H a b e
    let c := plain H a b e
    let n := right H a b e
    let u := enc H a b e t
    c (l (c (l u))) = u ∧ (n (l (n (l u)))).2.2 ≠ u.2.2 := by
  have l (x : Bits) := (implements h ab ae be x).1
  have r (x : Bits) := (implements h ab ae be x).2
  simp only [l,r,otherWiring h ab ae be,(counter t).2.2.2.2.1,(counter t).2.2.2.2.2]
  exact ⟨True.intro,separates h ab ae be t⟩

def flip (u : Bool → Bool) := u false ^^ u true
def field (u v : Bool → Bool) (t : Bits) : Bits :=
  (t.1,t.2.1,t.2.2 ^^ (u false && t.1) ^^ (v false && t.2.1) ^^ (flip u && t.1 && t.2.1))
def liftA (u : Bool → Bool) (t : Bits) : Bits := (!t.1,t.2.1,t.2.2 ^^ t.1 ^^ u t.2.1)
def liftB (v : Bool → Bool) (t : Bits) : Bits := (t.1,!t.2.1,t.2.2 ^^ t.2.1 ^^ v t.1)
def kappa (u v : Bool → Bool) := flip u ^^ flip v

theorem allFirst (T : Bits → Bits)
    (pv : ∀ x y z, (T (x,y,z)).1 = !x ∧ (T (x,y,z)).2.1 = y)
    (sq : ∀ t, T (T t) = Z t) :
    T = liftA (fun y => (T (false,y,false)).2.2) := by
  funext t
  rcases t with ⟨x,y,z⟩
  have comm (p) : T (Z p) = Z (T p) := (congrArg T (sq p)).symm.trans (sq (T p))
  let u := (T (false,y,false)).2.2
  have a : T (false,y,false) = (true,y,u) :=
    Prod.ext (pv _ _ _).1 (Prod.ext (pv _ _ _).2 rfl)
  have b := comm (false,y,false)
  rw [a] at b
  have c := sq (false,y,false)
  rw [a] at c
  have d := sq (false,y,true)
  rw [show T (false,y,true) = (true,y,!u) from b] at d
  change T (x,y,z) = (!x,y,z ^^ x ^^ u)
  cases x <;> cases z <;> cases e : u <;> simp only [e] at a b c d <;>
    first | exact a | exact b | exact c | exact d

def swapXY (p : Bits) : Bits := (p.2.1,p.1,p.2.2)
theorem allSecond (T : Bits → Bits)
    (pv : ∀ x y z, (T (x,y,z)).1 = x ∧ (T (x,y,z)).2.1 = !y)
    (sq : ∀ t, T (T t) = Z t) :
    T = liftB (fun x => (T (x,false,false)).2.2) := by
  have h := allFirst (fun t => swapXY (T (swapXY t)))
    (fun x y z => ⟨(pv y x z).2,(pv y x z).1⟩)
    (fun t => congrArg swapXY (sq (swapXY t)))
  funext t
  exact congrArg swapXY (congrFun h (swapXY t))

theorem classify (u v : Bool → Bool) (t : Bits) :
    field u v (field u v t) = t ∧
    field u v (liftA u t) = A (field u v t) ∧
    field u v (liftB v t) = (if kappa u v then B else flat) (field u v t) ∧
    liftB v (liftA u (liftB v (liftA u t))) = (if kappa u v then Z else id) t ∧
    (liftA u (liftB v t) = liftB v (liftA u t) ↔ kappa u v = false) := by
  let fun2 (a b t : Bool) := if t then b else a
  have ext (r : Bool → Bool) : r = fun2 (r false) (r true) := by
    funext x
    cases x <;> rfl
  rw [ext u,ext v]
  generalize u false = a
  generalize u true = b
  generalize v false = c
  generalize v true = d
  rcases t with ⟨x,y,z⟩
  revert a b c d x y z
  decide +kernel

end
end BoundaryModels

#print axioms Obelisk.One.Axiom.fourth
#print axioms BoundaryModels.two
#print axioms BoundaryModels.swap
#print axioms BoundaryModels.parity
#print axioms BoundaryModels.conjunction
#print axioms BoundaryModels.implements
#print axioms BoundaryModels.quaternion
#print axioms BoundaryModels.separates
#print axioms BoundaryModels.otherWiring
#print axioms BoundaryModels.counter
#print axioms BoundaryModels.rawCollision
#print axioms BoundaryModels.allFirst
#print axioms BoundaryModels.allSecond
#print axioms BoundaryModels.classify
