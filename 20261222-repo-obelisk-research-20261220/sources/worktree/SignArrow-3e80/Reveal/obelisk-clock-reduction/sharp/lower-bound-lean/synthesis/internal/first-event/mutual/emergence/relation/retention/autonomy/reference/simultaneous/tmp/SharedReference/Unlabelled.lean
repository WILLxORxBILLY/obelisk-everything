namespace Unlabelled
open RationalPorts RefFrame Obelisk.One
def turn (a b x : Pt) : Pt :=
  if a=b then x else
  match a,b,x with
  | none,some y,some z => some (2*y-z)
  | some y,none,some z => some (2*y-z)
  | some p,some q,none => some ((p+q)/2)
  | some p,some q,some z =>
    if 2*z-p-q=0 then none else some (((p+q)*z-2*p*q)/(2*z-p-q))
  | _,_,_ => none
theorem arithmetic (a b x : Pt) : s op a b x = turn a b x := by
  by_cases w : a=b
  · subst b;simp [turn]
  unfold turn;rw [ite_eq_right w]
  rcases a with _|p <;> rcases b with _|q <;> rcases x with _|z
  · contradiction
  · contradiction
  · exact RationalPorts.pole _
  · exact affine _ _
  · rw [symmetry];exact RationalPorts.pole _
  · rw [symmetry];exact affine _ _
  · rw [harmonic w];simp only [form,det];ring
  · rw [harmonic w]
    by_cases j : 2*z-p-q=0
    · simp only [ite_eq_left j,form,det];linarith
    · simp only [ite_eq_right j,form,det];linear_combination div_mul_cancel₀ ((p+q)*z-2*p*q) j

def shape (U : Set Pt) (a b c : Pt) : Prop :=
  a ∈ U ∧ b ∈ U ∧ c ∈ U ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    s op a b c ∈ U ∧ s op a c (s op b c a) ∈ U

def LA : List Pt := [none,some 0,some 1,some (-1),some (3/2),some 11,some 12]
def RA : List Pt := [some 2,some 3,some 4,some (8/3),some 6,some 13,some 17,some 19]
def certificate (l : List Pt) (p q r : Pt) : Bool := l.all fun a =>
  l.all fun b => l.all fun c =>
    if a=b ∨ a=c ∨ b=c then true else
    if turn a b c ∈ l then
      if turn a c (turn b c a) ∈ l then decide (a=p ∧ b=q ∧ c=r) else true
    else true
set_option maxHeartbeats 3200000 in
theorem first : certificate LA none (some 0) (some 1) = true := by decide +kernel
set_option maxHeartbeats 3200000 in
theorem second : certificate RA (some 2) (some 3) (some 4) = true := by decide +kernel

theorem recognizes {l : List Pt} {p q r a b c : Pt} (h : certificate l p q r = true)
    {U : Set Pt} (k : ∀ x ∈ U, x ∈ l) (e : shape U a b c) : a=p ∧ b=q ∧ c=r := by
  obtain ⟨u,v,w,d,f,g,m,n⟩ := e
  have t := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h a (k _ u)) b (k _ v)) c (k _ w)
  simp only [arithmetic] at m n
  simpa [d,f,g,k _ m,k _ n] using t

theorem transport (g : Aut op) {U V : Set Pt} (h : ∀ x ∈ U, g.val x ∈ V) {a b c}
    (t : shape U a b c) : shape V (g.val a) (g.val b) (g.val c) := by
  obtain ⟨u,v,w,d,f,k,m,n⟩ := t
  refine ⟨h a u,h b v,h c w,g.val.injective.ne d,g.val.injective.ne f,g.val.injective.ne k,?_,?_⟩
  · rw [← g.property];exact h _ m
  · rw [← g.property b c a,← g.property];exact h _ n
end Unlabelled
