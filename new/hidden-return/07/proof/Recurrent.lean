import OneWait
namespace Recurrent
open OneWait

-- Dyadic obstruction, normalized with a denominator of 32 at j=0.
def num : Nat → Int
| 0 => 10
| 1 => 5
| j+2 => num (j+1) - 4*num j
def den : Nat → Int
| 0 => 32
| j+1 => 2*den j

theorem odd_num (i : Nat) : num (i+1) % 2 = 1 := by
  induction i with
  | zero => decide
  | succ i ih =>
    rw [num]
    omega

theorem divisible (j : Nat) : den j % 32 = 0 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [den]
    omega

theorem scaled (c : Nat → Rat) (start : c 0 = 5/16) (next : c 1 = 5/64)
    (row : ∀ j, 2*c j - c (j+1) + 2*c (j+2) = 0) (i : Nat) :
    (den i : Rat)*c i = (num i : Rat) := by
  suffices (den i : Rat)*c i = (num i : Rat) ∧
       (den (i+1) : Rat)*c (i+1) = (num (i+1) : Rat) from this.1
  induction i with
  | zero => simp only [den,num,Nat.zero_add,start,next]; grind
  | succ i ih =>
    refine ⟨ih.2,?_⟩
    obtain ⟨h,k⟩ := ih
    have a := row i
    rw [den] at k
    rw [den,den,num]
    grind

theorem no_return (c : Nat → Rat) (start : c 0 = 5/16) (next : c 1 = 5/64)
    (row : ∀ j, 2*c j - c (j+1) + 2*c (j+2) = 0) (P : Nat) (hp : 0<P) :
    c P ≠ c 0 := by
  intro eq
  have h := scaled c start next row P
  rw [eq,start] at h
  have a : ((5*den P : Int) : Rat) = ((16*num P : Int) : Rat) := by
    grind
  have b : 5*den P = 16*num P := by exact_mod_cast a
  have t := divisible P
  cases P with
  | zero => omega
  | succ i =>
    have := odd_num i
    omega

-- Row-averaged unit weights, finite or rationalized. Addition of correlations.
theorem sum_zero (w a b c s u v x : Nat → Rat)
    (law : ∀ i, 2*a i - b i + 2*c i = s i + u i + v i) (n : Nat)
    (hs : total w (fun i => x i*s i) n = 0) (hu : total w (fun i => x i*u i) n = 0)
    (hv : total w (fun i => x i*v i) n = 0) :
    2*total w (fun i => x i*a i) n - total w (fun i => x i*b i) n +
      2*total w (fun i => x i*c i) n = 0 := by
  have all : ∀ k, 2*total w (fun i => x i*a i) k - total w (fun i => x i*b i) k +
      2*total w (fun i => x i*c i) k =
      total w (fun i => x i*s i) k + total w (fun i => x i*u i) k +
      total w (fun i => x i*v i) k := by
    intro k
    induction k with
    | zero => simp only [total]; grind
    | succ k ih =>
      have hh := law k
      have h : v k = 2*a k-b k+2*c k-s k-u k := by grind
      simp only [total,h]
      grind
  rw [all,hs,hu,hv]
  grind

-- Actual same-point recoverability. A common inverse cannot restore two sources.
theorem separate {α β : Type} (back : α → β) (x y : α) (i k : β)
    (hx : back x = i) (hy : back y = k) (neq : i ≠ k) : x ≠ y := by
  intro eq; exact neq (hx.symm.trans ((congrArg back eq).trans hy))

-- A flat shift span propagates all linear tests. Span membership is encoded
-- inductively, so the coefficient field and the command clock stay separate.
inductive Generated {α : Type} (B : (α → Rat) → Prop) : (α → Rat) → Prop where
| base {f} : B f → Generated B f
| add {f g} : Generated B f → Generated B g → Generated B (fun x => f x + g x)
| mul {f} (c : Rat) : Generated B f → Generated B (fun x => c * f x)

theorem closes {α : Type} (B : (α → Rat) → Prop) (W : α → α)
    (step : ∀ f, B f → Generated B (fun x => f (W x)))
    (f) (h : Generated B f) : Generated B (fun x => f (W x)) := by
  induction h with
  | base h => exact step _ h
  | add _ _ a b => exact .add a b
  | mul c _ a => exact .mul c a

def walk {α : Type} (W : α → α) : Nat → α → α
| 0 => id
| n+1 => fun x => walk W n (W x)

theorem propagates {α : Type} (B : (α → Rat) → Prop) (W : α → α)
    (totalFunctional : (α → Rat) → Rat)
    (step : ∀ f, B f → Generated B (fun x => f (W x)))
    (vanish : ∀ f, Generated B f → totalFunctional f = (0:Rat))
    (f) (h : B f) (j : Nat) : totalFunctional (fun x => f (walk W j x)) = (0:Rat) := by
  apply vanish
  induction j with
  | zero => exact .base h
  | succ j ih => exact closes B W step _ ih

#print axioms odd_num
#print axioms divisible
#print axioms scaled
#print axioms no_return
#print axioms sum_zero
#print axioms separate
#print axioms closes
#print axioms propagates
-- The shifted shared sign uses both the incoming and outgoing edge sums.
theorem five_flux (base ih ik oh ok x y : Rat) (hi : ih = -ok)
    (hk : ik = oh + ok/2) :
    base + (x*ih + y*ik)/8 = base + (y*oh + (y/2-x)*ok)/8 := by
  subst ih ik
  grind

theorem five_no_return (b : Nat → Rat) (start : b 0 = 1/16)
    (next : b 1 = 1/64) (row : ∀ j, 2*b j - b (j+1) + 2*b (j+2) = 0)
    (P : Nat) (hp : 0 < P) : b P ≠ b 0 := by
  have bad := no_return (fun j => 5 * b j) (by grind) (by grind)
    (by intro j; have := row j; grind) P hp
  intro eq
  exact bad (congrArg (fun x => 5 * x) eq)

#print axioms five_flux
#print axioms five_no_return
end Recurrent
