import Std

/-! Probe columns may distinguish equal old profiles.
Execution order is rightmost first. -/
set_option autoImplicit false
namespace TwoProbes

structure Table (V : Type) where
  o : V
  add : V → V → V
  z : ∀ x, add o x = x
  inv : ∀ x, add x x = o
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  B : V → V → Bool
  symm : ∀ a b, B a b = B b a
  bil : ∀ a b c, B a (add b c) = (B a b ^^ B a c)
  alt : ∀ a, B a a = false
  q : V → Bool
  q0 : q o = false
  quad : ∀ a b, q (add a b) = (q a ^^ q b ^^ B a b)

variable {V : Type} (P : Table V)
local infixl:65 " +ₚ " => P.add

def column (f : V → Bool) : Prop :=
  ∀ x y, f (x +ₚ y) = (f x ^^ f y)

def kick (a : V) (b : Bool) : V := if b then a else P.o

def response : List V → (V → Bool) → V
  | [], _ => P.o
  | a::w, f =>
    let x := response w f
    kick P a (f a ^^ P.B a x) +ₚ x

theorem zeroR (a : V) : a +ₚ P.o = a := by rw [P.comm,P.z]

theorem interchange (a b c d : V) :
    (a +ₚ b) +ₚ (c +ₚ d) = (a +ₚ c) +ₚ (b +ₚ d) := by
  rw [P.assoc, ← P.assoc b, P.comm b c, P.assoc c, P.assoc]

theorem linear (w : List V) (f g : V → Bool) :
    response P w (fun x => f x ^^ g x) = response P w f +ₚ response P w g := by
  induction w with
  | nil => exact (P.z P.o).symm
  | cons a w ih =>
    simp only [response,ih,P.bil]
    rw [interchange P (kick P a (f a ^^ _)) _ (kick P a (g a ^^ _))]
    congr 1
    generalize P.B a (response P w f) = u
    generalize P.B a (response P w g) = v
    cases f a <;> cases g a <;> cases u <;> cases v <;>
      simp [kick,P.inv,P.z,zeroR]

theorem append (u w : List V) (f : V → Bool) :
    response P (u ++ w) f =
    response P u (fun a => f a ^^ P.B a (response P w f)) +ₚ response P w f := by
  induction u with
  | nil => simp [response,P.z]
  | cons a u ih =>
    simp only [List.cons_append,response,ih,P.bil,P.assoc]
    congr 2
    cases f a <;> cases P.B a (response P w f) <;>
      cases P.B a (response P u (fun b => f b ^^ P.B b (response P w f))) <;> rfl

theorem charge (w : List V) (f : V → Bool) (hc : column P f)
    (units : ∀ a ∈ w, P.q a = true) :
    P.q (response P w f) = f (response P w f) := by
  induction w with
  | nil =>
    have e := hc P.o P.o
    rw [P.z] at e
    simpa [response,P.q0] using e.symm
  | cons a w ih =>
    have h := ih (fun x hx => units x (List.mem_cons_of_mem _ hx))
    have ha := units a (List.mem_cons_self ..)
    simp only [response]
    cases e : (f a ^^ P.B a (response P w f))
    · simpa [kick,P.z] using h
    · simp only [kick,ite_true,P.quad,hc _ _,ha,h]
      cases e1 : f a <;> cases e2 : P.B a (response P w f) <;>
        cases e3 : f (response P w f) <;> simp_all

def invisible (w : List V) : Prop :=
  ∀ f, column P f → f (response P w f) = false ∧ ∀ a, P.B a (response P w f) = false

theorem silent_zero_charge (w : List V) (h : invisible P w)
    (u : ∀ a ∈ w, P.q a = true) (f : V → Bool) (hf : column P f) :
    P.q (response P w f) = false ∧ ∀ a, P.B a (response P w f) = false :=
  ⟨(charge P w f hf u).trans (h f hf).1,(h f hf).2⟩

theorem transpose (w : List V) (h : invisible P w)
    (f g : V → Bool) (hf : column P f) (hg : column P g) :
    g (response P w f) = f (response P w g) := by
  have both : column P (fun a => f a ^^ g a) := by
    intro x y
    simp only [hf x y,hg x y]
    cases f x <;> cases f y <;> cases g x <;> cases g y <;> rfl
  have eq := (h _ both).1
  rw [linear,hf _ _,hg _ _,(h _ hf).1,(h _ hg).1] at eq
  cases e : g (response P w f) <;> cases e' : f (response P w g) <;> simp_all

theorem tomography (u w : List V) (separate : ∀ x y : V,
    (∀ g, column P g → g x = g y) → x = y) :
    (∀ f g, column P f → column P g → g (response P u f) = g (response P w f)) ↔
    ∀ f, column P f → response P u f = response P w f := by
  constructor
  · exact fun h f hf => separate _ _ fun g hg => h f g hf hg
  · intro h f g hf _
    rw [h f hf]

#print axioms linear
#print axioms append
#print axioms charge
#print axioms silent_zero_charge
#print axioms transpose
#print axioms tomography
end TwoProbes
