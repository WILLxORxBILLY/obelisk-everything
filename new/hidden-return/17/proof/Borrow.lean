import OneWait
namespace Borrow

-- The charge for the live levels after the first m entries are allowed to be reread.
def widths (m : Nat) : Nat → Nat
  | 0 => 1
  | t+1 => widths m t + 2^(max (t+1-m) 1)

theorem low (m t : Nat) (h : t ≤ m+1) : widths m t = 1+2*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [widths,ih (by omega),show max (t+1-m) 1=1 by omega]
    omega

theorem price (m j : Nat) : widths m (m+1+j)+1=2^(j+2)+2*m := by
  induction j with
  | zero =>
    rw [Nat.add_zero,low _ _ (by omega)]
    omega
  | succ j ih =>
    rw [← Nat.add_assoc,widths,show max (m+1+j+1-m) 1=j+2 by omega,
        show j+1+2=j+2+1 by omega, Nat.pow_succ 2 (j+2)]
    omega

theorem pair (a b : Bool) : ((a ^^ b) ^^ b) = a := by cases a <;> cases b <;> rfl

-- Undo requires both the actual point and the operand.
theorem unwind {X Y : Type} (f : Y → X → X) (undo : Y → X → X)
    (h : ∀ a x, undo a (f a x)=x) (a : Y) (x y : X)
    (eq : f a x=f a y) : x=y := by
  rw [← h a x,← h a y,eq]

-- Each common-action subtree has an obstruction whenever every possible question
-- still has a failing child. Under restriction a working answer remains a working answer.
theorem hereditary {X A : Type} (works : A → X → Prop) (S T : X → Prop)
    (sub : ∀ x, T x → S x) (plan : ∃ a, ∀ x, S x → works a x) :
    ∃ a, ∀ x, T x → works a x := by
  obtain ⟨a,ha⟩ := plan
  exact ⟨a,fun x hx => ha x (sub x hx)⟩

-- Two response branches can be aligned without recording a future outcome.
theorem align (x y u v : Rat) :
    (x*x+y*y)*(u*u+v*v)-(x*u+y*v)*(x*u+y*v)=(x*v-y*u)*(x*v-y*u) := by grind

theorem split (u v w : Rat) :
    2*(u*u+v*v+w*w)-(u+v+w)^2=(u-v)^2-2*w*(u+v)+w*w := by grind

theorem threshold (a b c s : Rat) (h : 2*a*b+2*a*c+2*b*c=s)
    (p : a*a+b*b+c*c=1) : (a+b+c)^2=1+s := by grind

-- Real two-dimensional Gram constraint after the phase of each ray has been chosen.
theorem gram (a b c : Rat) (h : (c+a*b)^2=(1-a*a)*(1-b*b)) :
    a*a+b*b+c*c+2*a*b*c=1 := by grind

theorem small (c z : Rat) (lo : -1 ≤ z) (hi : z ≤ 0) (a : 0 ≤ c) :
    c*z ≤ 0 ∧ -c*z ≤ c := by
  have H := Rat.mul_le_mul_of_nonneg_left lo a
  have I := Rat.mul_le_mul_of_nonneg_left hi a
  grind

theorem triangle (x y : Rat) (h : x*x+y*y≤1) (p : 0 ≤ (x-y)*(x-y)) :
    (x+y)^2 ≤ 2 := by grind

theorem cube (a b c : Bool) : (((a ^^ b) ^^ c) ^^ (a ^^ (b ^^ c))) = false := by
  cases a <;> cases b <;> cases c <;> rfl

#print axioms low
#print axioms price
#print axioms pair
#print axioms unwind
#print axioms hereditary
#print axioms align
#print axioms split
#print axioms threshold
#print axioms gram
#print axioms small
#print axioms triangle
#print axioms cube
end Borrow
