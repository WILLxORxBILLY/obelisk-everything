import Pivot
/- Deriving the numbers in the local comparison law. x is the active
pair exponent, r the vacuum/active ratio, u the potential divided by x. -/
set_option autoImplicit false
noncomputable section
namespace Indicial
variable {K : Type} [Field K] [CharZero K]

def p (x b c u : K) := x-1+b-c-u
def q (r x b c u : K) := r^2*x-r+r*b-r*c-u
def l (x c u : K) := x-1-2*c-2*u
def m (r x b c u : K) := r^2*x-r+(r-1)*b-2*r*c-2*u
def v (r b u : K) := -2*u-r*b

def defect (r : K) := r*(r-1)*(r-2)
omit [CharZero K] in
theorem elim (r x b c u : K) :
    2*r*(r^2+1)*p x b c u - 2*(3*r-1)*q r x b c u -
    r*(r^2+2*r+2)*l x c u + 5*r*m r x b c u + (r-1)*(2*r+1)*v r b u =
    -defect r := by
  unfold p q l m v defect
  ring

theorem force {r x b c u : K} (nz : r ≠ 0) (ne : r ≠ 1)
    (P : p x b c u = 0) (Q : q r x b c u = 0) (L : l x c u = 0)
    (M : m r x b c u = 0) (V : v r b u = 0) :
    r = 2 ∧ x = 1/5 ∧ b = 2/5 ∧ c = 0 ∧ u = -2/5 := by
  have e := elim r x b c u
  rw [P,Q,L,M,V] at e
  have f : defect r = 0 := by linear_combination e
  have eq := sub_eq_zero.mp ((mul_eq_zero.mp f).resolve_left
    (mul_ne_zero nz (sub_ne_zero.mpr ne)))
  subst r
  unfold p at P
  unfold q at Q
  unfold l at L
  unfold v at V
  unfold m at M
  refine ⟨rfl,?_,?_,?_,?_⟩ <;> grind


/-- At any nontrivial ratio the weighted relation is the *only*
restriction on the normalized quintuple, allowing x=0 algebraically. -/
theorem image (r P Q L M V : K) (nz : r ≠ 0) (ne : r ≠ 1) :
    (∃ x b c u : K, p x b c u = P ∧ q r x b c u = Q ∧ l x c u = L ∧
      m r x b c u = M ∧ v r b u = V) ↔
    2*r*(r^2+1)*P - 2*(3*r-1)*Q - r*(r^2+2*r+2)*L + 5*r*M +
      (r-1)*(2*r+1)*V = -defect r := by
  constructor
  · rintro ⟨x,b,c,u,rfl,rfl,rfl,rfl,rfl⟩
    exact elim _ _ _ _ _
  intro e
  let d := (2*Q-2*r^2*(1+L)+2*r-(3-r)*r*(P-L)+(r-1)*V)/(5*r*(r-1))
  let x := 1+L+2*d
  let b := P-L-d
  let u := (-V-r*b)/2
  let c := d-u
  have hp : p x b c u = P := by unfold p x b c; ring
  have hq : q r x b c u = Q := by
    have hn := sub_ne_zero.mpr ne
    unfold q x c u b d
    field_simp
    ring
  have hl : l x c u = L := by unfold l x c; ring
  have hv : v r b u = V := by unfold v u; ring
  refine ⟨x,b,c,u,hp,hq,hl,?_,hv⟩
  have h := elim r x b c u
  rw [hp,hq,hl,hv] at h
  apply mul_left_cancel₀ (show 5*r ≠ 0 by exact mul_ne_zero (by norm_num) nz)
  linear_combination h - e

#print axioms image

def mass (r : ℝ) := 3*r^3+4*r^2+14*r-3
theorem pos {r : ℝ} (h : 1 < r) : 0 < mass r := by
  unfold mass
  have hr : 0 < r := by linarith
  linarith [show 0 < r^3 by positivity,sq_nonneg r]

def Fits (r x b c u t : ℝ) : Prop :=
  |p x b c u| ≤ t ∧ |q r x b c u| ≤ t ∧ |l x c u| ≤ t ∧
  |m r x b c u| ≤ t ∧ |v r b u| ≤ t

theorem sharp {r x b c u t : ℝ} (h : 1 < r) (a : Fits r x b c u t) :
    |defect r| / mass r ≤ t := by
  rw [div_le_iff₀ (pos h)]
  obtain ⟨P,Q,L,M,V⟩ := a
  have hr : 0 < r := by linarith
  have hn : 0 < 3*r-1 := by linarith
  have hf : 0 < r-1 := by linarith
  have f := elim r x b c u
  rw [← abs_neg, ← f]
  calc
    _ ≤ |2*r*(r^2+1)*p x b c u| + |2*(3*r-1)*q r x b c u| +
        |r*(r^2+2*r+2)*l x c u| + |5*r*m r x b c u| + |(r-1)*(2*r+1)*v r b u| := by
      rw [sub_eq_add_neg,sub_eq_add_neg]
      refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
      refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
      refine (abs_add_le _ _).trans ?_
      simpa only [abs_neg] using add_le_add_left (abs_add_le (2*r*(r^2+1)*p x b c u)
        (-(2*(3*r-1)*q r x b c u))) |-(r*(r^2+2*r+2)*l x c u)|
    _ ≤ 2*r*(r^2+1)*t + 2*(3*r-1)*t + r*(r^2+2*r+2)*t + 5*r*t + (r-1)*(2*r+1)*t := by
      have k {a b : ℝ} (ha : 0 < a) (hb : |b| ≤ t) : |a*b| ≤ a*t := by
        rw [abs_mul,abs_of_pos ha]
        exact mul_le_mul_of_nonneg_left hb ha.le
      exact add_le_add (add_le_add (add_le_add (add_le_add (k (by positivity) P)
        (k (by positivity) Q)) (k (by positivity) L)) (k (by positivity) M)) (k (by positivity) V)
    _ = _ := by unfold mass; ring

theorem attain {r : ℝ} (h : 1 < r) :
    ∃ x b c u : ℝ, 0 < x ∧ Fits r x b c u (|defect r|/mass r) := by
  have w := pos h
  have z : 0 < 3*r^2+2*r-3 := by nlinarith
  refine ⟨(3*r^2+2*r-3)/mass r, r*(5*r+3)/mass r, 4*r*(r-2)/mass r,
    -r*(2*r^2+3*r-1)/mass r,div_pos z w,?_⟩
  unfold Fits p q l m v
  have f {y : ℝ} (e : y * mass r = defect r ∨ y * mass r = -defect r) :
      |y| ≤ |defect r|/mass r := by
    rw [le_div_iff₀ w, ← abs_of_pos w, ← abs_mul]
    rcases e with e|e <;> simp [e]
  refine ⟨f (.inr ?_),f (.inl ?_),f (.inl ?_),f (.inr ?_),f (.inr ?_)⟩ <;>
    field_simp <;> unfold defect <;> try unfold mass
  all_goals ring

#print axioms elim
#print axioms force
#print axioms sharp
#print axioms attain
end Indicial
