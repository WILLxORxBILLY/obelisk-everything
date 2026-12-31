import OneWait
namespace Return14

theorem gap (l c : Int) (r : -2 ≤ l ∧ l ≤ 2) (s : c=1 ∨ c= -1) :
    0 ≤ l*l-l*c ∧ l*l-l*c ≤ 6 ∧ (l*l=l*c ↔ l=0 ∨ l=c) := by
  have u : l= -2 ∨ l= -1 ∨ l=0 ∨ l=1 ∨ l=2 := by omega
  rcases u with h|h|h|h|h <;> rcases s with a|a <;> subst l <;> subst c <;> decide

-- Row sums x,y over columns + and - dominate the two parts u,v of the diagonal.
theorem charge (u v x y m n : Int)
    (h : 0 ≤ u ∧ u ≤ 6*m ∧ u ≤ x)
    (g : 0 ≤ v ∧ v ≤ 6*n ∧ v ≤ y) :
    (u+v)^2 ≤ 12*(m*x+n*y) := by
  have a := Int.mul_le_mul_of_nonneg_right h.2.1 h.1
  have b := Int.mul_le_mul_of_nonneg_right g.2.1 g.1
  have c := Int.mul_le_mul_of_nonneg_left h.2.2 (show 0≤m by omega)
  have d := Int.mul_le_mul_of_nonneg_left g.2.2 (show 0≤n by omega)
  have e : 0≤(u-v)*(u-v) := by
    by_cases z : u≤v
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem drift (k a d f j w v h : Rat)
    (eq : 2*h=(2+a-d+f-j)-(2*k+v-w)) :
    h=(1+(a-d+f-j)/2-k)+(w-v)/2 := by grind

def diff (w : Int → Rat) (d : Rat) (i : Int) := d+(w i-w (i-1))/2
def total (x : Int → Rat) (b : Int) : Nat → Rat
  | 0 => 0
  | n+1 => total x b n+x (b+n)
theorem telescope (w : Int → Rat) (d : Rat) (b : Int) (n : Nat) :
    total (diff w d) b n = n*d+(w (b+n-1)-w (b-1))/2 := by
  induction n with
  | zero => simp [total]; grind
  | succ n ih =>
    rw [total, ih, diff]
    rw [Int.natCast_succ, show b+(n+1:Int)-1=b+n by omega]
    grind

theorem seam (t u p : Rat) (blend : (1-p)*u=p*(2*t*t)) :
    p*(4*t*(1-t))+(1-p)*(2*u)=4*p*t := by grind

theorem joint (h i j k : Rat)
    (aa : h+2*i+j=0) (cc : h+2*k+j=0) (z : h≥0) (p : j≥0)
    (v : i+k=0) : h=0 ∧ j=0 := by grind

theorem line (a b c d x y : Rat) (n : a*d≠b*c)
    (r : a*x+b*y=0) (s : c*x+d*y=0) : x=0 ∧ y=0 := by
  have f : (a*d-b*c)*x=0 := by grind
  have g : (a*d-b*c)*y=0 := by grind
  grind

-- Clear a shared suffix from two receipt streams, even with public clock.
def run {X Y : Type} (f : Nat → X → Y → Y) (t : Nat) (x : Y) : List X → Y
  | [] => x
  | a::w => run f (t+1) (f t a x) w
theorem cancel {X Y : Type} (f : Nat → X → Y → Y)
    (inj : ∀ t a x y, f t a x=f t a y → x=y) (w : List X) (t : Nat) (x y : Y)
    (h : run f t x w=run f t y w) : x=y := by
  induction w generalizing t x y with
  | nil => exact h
  | cons a w ih =>
    apply inj t a
    exact ih (t+1) _ _ h

theorem polar (s t x y u v : Rat) :
    (s+t)*(s*x*u+t*y*v)-(s*x+t*y)*(s*u+t*v)=s*t*(x-y)*(u-v) := by grind

#print axioms gap
#print axioms charge
#print axioms drift
#print axioms telescope
#print axioms seam
#print axioms joint
#print axioms line
#print axioms cancel
#print axioms polar
end Return14
