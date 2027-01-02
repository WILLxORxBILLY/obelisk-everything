import Std
set_option autoImplicit false
namespace HiddenReturn
-- Row-wise identities on integer numerators of rational rows.
theorem centered (f c : Int) :
    (128*f+16*c = 0) ↔ (960*f+120*c = 0 ∧ 36*f-9*c=108*f) := by omega


theorem lift (f c mass : Int) (h : c = -8*f) (z : mass = 0) :
    832*f+64*mass-8*c=896*f := by omega

theorem projection (f c j : Int) :
    40*(36*f-9*c+4*j) = 3*(1440*f-960*f+64*j-120*c)-32*j := by omega

-- Sharp sign bound. M is the mass of either sign of an integral difference.
theorem mass_bound (M : Nat) (l : List Nat) (cap : ∀ a ∈ l, 8*a ≤ M) :
    8*l.sum ≤ l.length*M := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := cap x (by simp)
    have ht := ih (fun a ha => cap a (by simp [ha]))
    simp only [List.sum_cons,List.length_cons,Nat.succ_mul]
    omega
theorem support (M : Nat) (l : List Nat) (pos : 0 < M) (mass : l.sum = M)
    (cap : ∀ a ∈ l, 8*a ≤ M) : 8 ≤ l.length := by
  have h := mass_bound M l cap
  rw [mass] at h
  exact Nat.le_of_mul_le_mul_right h pos

-- Pull back a fixed tape. The local twist is the sign at cut zero.
variable {X : Type} {C : Type}
def tape (u : X → Int) (act : C → X → X) (x : X) : List (C × Bool) → Int
  | [] => 1
  | (i,a)::w => (if a then u x else 1) * tape u act (act i x) w
def back (one : X) (add : X → X → X) (act : C → X → X) (z : X) :
    List (C × Bool) → X
  | [] => z
  | (i,a)::w =>
    let v := act i (back one add act z w)
    if a then add one v else v

theorem pull (one z : X) (add : X → X → X) (act : C → X → X)
    (chi : X → X → Int) (zero : ∀ x, chi z x = 1)
    (mul : ∀ i j x, chi (add i j) x = chi i x * chi j x)
    (dual : ∀ i j x, chi (act i j) x = chi j (act i x))
    (w : List (C × Bool)) (x : X) :
    tape (chi one) act x w = chi (back one add act z w) x := by
  induction w generalizing x with
  | nil => simp [back,tape,zero]
  | cons a w ih =>
    obtain ⟨i,b⟩ := a
    cases b <;> simp [back,tape,ih,dual,mul]

theorem centered_means (a b c d : Int) (mass : a+b+c+d=0)
    (left : a+b-c-d=0) (right : a-b+c-d=0) :
    a-b-c+d=0 ↔ a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by omega

theorem plus_two (d : Nat) (h : 256 * 225^2 ≤ d*(225^2+255)) : 255 ≤ d := by omega
theorem plus_three (d : Nat) (h : 256 * 225^3 ≤ d*(225^3+255)) : 256 ≤ d := by omega
theorem four (d : Nat) (h : 14400 * 225^4 ≤ d*(225^4+14399)) : 14400 ≤ d := by omega
theorem phase (d a b : Nat) (h : 255 ≤ a) (g : 120 ≤ b) (e : a+b+1 ≤ d) :
    376 ≤ d := by omega

theorem no_orbit (A B : Nat) (h : 225*A ≤ 136*B) (g : 225*B ≤ 120*A+135*B) :
    A = 0 ∧ B = 0 := by omega
theorem mixed (a b c d : Int) (_ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1)
    (hc : c=1 ∨ c= -1) (hd : d=1 ∨ d= -1)
    (cap : -120 ≤ 2-70*c-64*d ∧ 2-70*c-64*d ≤ 120)
    (eq : 8*(2-63*a-56*b)=9*(2-70*c-64*d)) :
    a= -1 ∧ b=1 ∧ c= -1 ∧ d=1 := by omega
theorem calibration : 225*(400*7^2+256*50)=400*135^2 := by decide
theorem offset (actual virt h : Bool) (eq : actual = (virt ^^ h)) :
    (actual ^^ h) = virt := by cases h <;> cases virt <;> simp_all
end HiddenReturn
open HiddenReturn
#print axioms centered
#print axioms lift
#print axioms projection
#print axioms mass_bound
#print axioms support
#print axioms pull
#print axioms centered_means
#print axioms plus_two
#print axioms plus_three
#print axioms four
#print axioms phase
#print axioms no_orbit
#print axioms mixed
#print axioms calibration
#print axioms offset
