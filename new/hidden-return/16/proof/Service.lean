import OneWait
namespace Return16

theorem slack (s k c g t LC : Rat) (eq : 2*LC=2*k+g-c) :
    (1-2*t)*(s-k)-t*(c-g)+2*t*t=(1-2*t)*s-k+2*t*LC+2*t*t := by
  have h := congrArg (fun z : Rat => t*z) eq
  grind

theorem residual (L D k c i t e x : Rat) (a : 2*L=2*k+c-i)
    (b : 2*D=1-2*x-e) :
    2*k+c-i-1+2*t+e=2*(L-D)+2*(t-x) := by grind

theorem incompatible (k c i t e : Rat) (a : 2*k+c-i-1+2*t+e=0)
    (b : 2*k+c-(i-t*t)-1+2*t+e=0) (h : 0<t*t) : False := by grind

-- No nonconstant additive splitting of a binary CRT grid.
theorem grid (a b c d : Int) (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1)
    (hc : c=1 ∨ c= -1) (hd : d=1 ∨ d= -1)
    (h : a+d=b+c) (i : a≠b) : a=c := by omega

theorem charge (x t : Rat) (a : t/2 ≤ x) (b : x ≤ 3*t/2) (c : t≤1/5) :
    t ≤ 2*x ∧ t ≤ 4*t-2*x ∧ t ≤ 2+2*x-8*t ∧ t ≤ 2-2*x-4*t := by
  grind

def prices (d : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => prices d n + d n

theorem mark (d b : Nat → Nat) (h : ∀ i, b (i+1) ≥ b i + d i)
    (n : Nat) : b n ≥ prices d n := by
  induction n with
  | zero => simp [prices]
  | succ n ih =>
    rw [prices]
    have a := h n
    omega

theorem age {X : Type} (stop : X → Bool) (run : X → Nat → X)
    (x y : X) (i j : Nat)
    (a : ∀ n, n ≤ i → (stop (run x n) = true ↔ n=i))
    (b : ∀ n, n ≤ j → (stop (run y n) = true ↔ n=j))
    (eq : x=y) : i=j := by
  subst y
  by_cases h : i ≤ j
  · exact (b i h).mp ((a i (by omega)).mpr rfl)
  · exact ((a j (by omega)).mp ((b j (by omega)).mpr rfl)).symm

theorem pump {X : Type} (f : X → X) (inj : ∀ a b, f a=f b → a=b)
    (x : Nat → X) (step : ∀ i, x (i+1)=f (x i)) (n d : Nat)
    (eq : x (d+n) = x n) : x d=x 0 := by
  induction n with
  | zero => exact eq
  | succ n ih =>
    rw [← Nat.add_assoc,step,step] at eq
    exact ih (inj _ _ eq)

#print axioms slack
#print axioms residual
#print axioms incompatible
#print axioms grid
#print axioms charge
#print axioms mark
#print axioms age
#print axioms pump
end Return16
