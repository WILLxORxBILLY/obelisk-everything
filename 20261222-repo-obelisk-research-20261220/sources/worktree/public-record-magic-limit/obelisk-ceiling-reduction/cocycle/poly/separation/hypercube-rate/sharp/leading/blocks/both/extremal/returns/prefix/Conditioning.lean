import Reduction
noncomputable section
open Finset
namespace Prefix
variable {I : Type} [Fintype I] [Nonempty I]

def av (f : I → ℝ) := (∑ i, f i) / Fintype.card I

theorem mono {f g : I → ℝ} (h : ∀ i, f i ≤ g i) : av f ≤ av g :=
  div_le_div_of_nonneg_right (sum_le_sum fun i _ => h i) (by positivity)

@[simp] theorem const (b : ℝ) : av (fun _ : I => b) = b := by
  simp [av,show (Fintype.card I:ℝ) ≠ 0 by positivity,mul_div_cancel_left₀]

omit [Nonempty I] in
theorem plus (f g : I → ℝ) : av (fun i => f i + g i) = av f + av g := by
  simp only [av,sum_add_distrib,add_div]

omit [Nonempty I] in
theorem minus (f g : I → ℝ) : av (fun i => f i - g i) = av f - av g := by
  simp only [av,sum_sub_distrib,sub_div]

omit [Nonempty I] in
theorem left (a : ℝ) (f : I → ℝ) : av (fun i => a*f i) = a*av f := by
  simp only [av,← mul_sum,mul_div_assoc]

omit [Nonempty I] in
theorem right (a : ℝ) (f : I → ℝ) : av (fun i => f i*a) = av f*a := by
  simp only [av,← sum_mul,div_mul_eq_mul_div]

theorem meanSq (f : I → ℝ) : av f ^ 2 ≤ av (fun i => f i ^ 2) := by
  have h := mono (fun i => show 2*av f*f i - av f ^ 2 ≤ f i ^ 2 by
    nlinarith [sq_nonneg (f i-av f)])
  rw [minus,left,const] at h
  linarith

-- Each state has two successor states per measurement. A zero-probability
-- successor may be filled by any state. Bad pairs pay a unit disturbance.
structure Menu (I S : Type) where
  m : S → I → ℝ
  c : S → I → I → ℝ
  bad : I → I → ℝ
  p : S → I → ℝ
  hi : S → I → S
  lo : S → I → S
  pos : ∀ s i, 0 ≤ p s i
  sub : ∀ s i, p s i ≤ 1
  marg : ∀ s i, m s i = 2*p s i-1
  bound : ∀ s i j, |c s i j| ≤ 1
  err : ∀ i j, 0 ≤ bad i j
  update : ∀ s i j, bad i j ≥ 1 ∨
    (p s i * m (hi s i) j + (1-p s i)*m (lo s i) j = m s j ∧
     p s i * m (hi s i) j - (1-p s i)*m (lo s i) j = c s i j)
  keep : ∀ s i j l, |c s j l| - bad i j - bad i l ≤
    p s i * |c (hi s i) j l| + (1-p s i)*|c (lo s i) j l|

variable {S : Type} (A : Menu I S)
def energy (s : S) := av (fun i => (A.m s i)^2)
def mass (s : S) := av (fun i => av (fun j => |A.c s i j|))
def dev (s : S) (i j : I) := |A.c s i j - A.m s i * A.m s j|
def variance (s : S) := av (fun i => av (fun j => (dev A s i j)^2))
def defect := av (fun i => av (A.bad i))
def post (s : S) (i : I) (f : S → ℝ) :=
  A.p s i * f (A.hi s i) + (1-A.p s i) * f (A.lo s i)

omit [Fintype I] [Nonempty I] in
theorem unit (s : S) (i : I) : |A.m s i| ≤ 1 := by
  rw [A.marg,abs_le]
  constructor <;> linarith [A.pos s i,A.sub s i]

theorem cap (s : S) : energy A s ≤ 1 := by
  calc
    _ ≤ av (fun _ : I => (1:ℝ)) := mono fun i => by
      have h := abs_le.mp (unit A s i)
      nlinarith [h.1,h.2]
    _ = _ := const _

theorem binary (p u v : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1) :
    (p*u+(1-p)*v)^2 + (p*u-(1-p)*v-(2*p-1)*(p*u+(1-p)*v))^2 ≤
    p*u^2+(1-p)*v^2 := by
  have z : 0 ≤ p*(1-p)*(2*p-1)^2*(u-v)^2 :=
    mul_nonneg (mul_nonneg (mul_nonneg hp (by linarith)) (sq_nonneg _)) (sq_nonneg _)
  linear_combination z

omit [Fintype I] [Nonempty I] in
theorem gain (s : S) (i j : I) :
    (A.m s j)^2 + (dev A s i j)^2 - 5*A.bad i j ≤
    post A s i (fun u => (A.m u j)^2) := by
  unfold dev post
  rw [sq_abs]
  rcases A.update s i j with b | ⟨e,f⟩
  · have n := mul_nonneg (A.pos s i) (sq_nonneg (A.m (A.hi s i) j))
    have m := mul_nonneg (sub_nonneg.mpr (A.sub s i)) (sq_nonneg (A.m (A.lo s i) j))
    have t := abs_le.mp (unit A s j)
    have u : |A.m s i*A.m s j| ≤ 1 := by
      rw [abs_mul]
      exact (mul_le_mul_of_nonneg_right (unit A s i) (abs_nonneg _)).trans (by simpa using unit A s j)
    have w : |A.c s i j-A.m s i*A.m s j| ≤ 2 :=
      (abs_sub _ _).trans (by linarith [A.bound s i j])
    have r := abs_le.mp w
    nlinarith [t.1,t.2,r.1,r.2]
  · have h := binary (A.p s i) (A.m (A.hi s i) j) (A.m (A.lo s i) j)
      (A.pos s i) (A.sub s i)
    rw [e,f,← A.marg] at h
    linarith [A.err i j]

theorem gainAll (s : S) :
    energy A s + variance A s - 5*defect A ≤ av (fun i => post A s i (energy A)) := by
  have h := mono (fun i => mono (fun j => gain A s i j))
  simp only [post,minus,plus,left,const] at h
  simp only [post,plus]
  exact h

theorem retain (s : S) :
    mass A s - 2*defect A ≤ av (fun i => post A s i (mass A)) := by
  have h := mono (fun i => mono (fun j => mono (fun l => A.keep s i j l)))
  simp only [minus,plus,left,const] at h
  simp only [mass,defect,post,plus]
  linarith

theorem massCap (s : S) (b : ℝ) (ub : av (fun i => |A.m s i|) ≤ b) :
    mass A s ≤ b^2 + Real.sqrt (variance A s) := by
  let a := fun i j => dev A s i j
  have h := mono (fun i => mono (fun j =>
    show |A.c s i j| ≤ |A.m s i| * |A.m s j| + a i j by
      unfold a dev
      rw [← abs_mul,add_comm]
      simpa using abs_add_le (A.c s i j-A.m s i*A.m s j) (A.m s i*A.m s j)))
  simp only [plus,left,right] at h
  have z : (av (fun i => av (a i)))^2 ≤ variance A s :=
    (meanSq (fun i => av (a i))).trans (mono fun i => meanSq (a i))
  have p : 0 ≤ av (fun i => |A.m s i|) :=
    (const (I := I) 0).symm.le.trans (mono fun i => abs_nonneg _)
  exact h.trans (add_le_add (by nlinarith) (Real.le_sqrt_of_sq_le z))


def score (t : ℝ) (s : S) := mass A s + t * energy A s

theorem decorrelate (s : S) (t : ℝ) (ht : 0 < t)
    (h : ∀ u, score A t u ≤ score A t s) :
    t * variance A s ≤ (2+5*t)*defect A := by
  have p : av (fun i => post A s i (mass A) + t * post A s i (energy A)) ≤
      av (fun _ : I => score A t s) := by
    apply mono
    intro i
    have a := mul_le_mul_of_nonneg_left (h (A.hi s i)) (A.pos s i)
    have b := mul_le_mul_of_nonneg_left (h (A.lo s i)) (sub_nonneg.mpr (A.sub s i))
    unfold post score at *
    linarith only [a,b]
  rw [plus,left,const] at p
  unfold score at p
  linarith only [p,retain A s,mul_le_mul_of_nonneg_left (gainAll A s) ht.le]

theorem absolutePairs (b t : ℝ) (ht : 0 < t)
    (small : (2+5*t)*defect A ≤ t*t^2)
    (ub : ∀ u, av (fun i => |A.m u i|) ≤ b)
    (attain : ∃ s, ∀ u, score A t u ≤ score A t s) (u : S) :
    mass A u ≤ b^2 + 2*t := by
  obtain ⟨s,h⟩ := attain
  have h1 := le_of_mul_le_mul_left ((decorrelate A s t ht h).trans small) ht
  have h2 := (Real.sqrt_le_iff).mpr ⟨ht.le,h1⟩
  have e : 0 ≤ energy A u := (const (I := I) 0).symm.le.trans (mono fun i => sq_nonneg _)
  have m := h u
  unfold score at m
  linarith only [m, massCap A s b (ub s), h2,mul_nonneg ht.le e,
    mul_le_mul_of_nonneg_left (cap A s) ht.le]

def signed (s : S) := av (fun i => av (A.c s i))
def negative (s : S) := av (fun i => av (fun j => max 0 (-A.c s i j)))

omit [Nonempty I] in
theorem splitMass (s : S) : 2*negative A s = mass A s - signed A s := by
  have e (x : ℝ) : 2*max 0 (-x) = |x| - x := by
    rcases le_total 0 x with p|p
    · rw [abs_of_nonneg p,max_eq_left (by linarith)]; ring
    · rw [abs_of_nonpos p,max_eq_right (by linarith)]; ring
  unfold negative mass signed
  simp only [← left,e,minus]

theorem noCancellation (b t d : ℝ) (ht : 0 < t)
    (small : (2+5*t)*defect A ≤ t*t^2)
    (ub : ∀ u, av (fun i => |A.m u i|) ≤ b)
    (attain : ∃ s, ∀ u, score A t u ≤ score A t s)
    (u : S) (peak : b^2-d ≤ signed A u) :
    negative A u ≤ t+d/2 := by
  linarith only [peak,splitMass A u,absolutePairs A b t ht small ub attain u]

end Prefix
