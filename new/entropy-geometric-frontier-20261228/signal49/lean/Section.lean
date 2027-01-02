import Mathlib.Tactic
namespace R49
noncomputable section
-- Six constraints, including wraparound
theorem gauge (a b c d e f : ℝ) :
 (a+c=b ∧ b+d=c ∧ c+e=d ∧ d+f=e ∧ e+a=f ∧ f+b=a) ↔
 (c=b-a ∧ d= -a ∧ e= -b ∧ f=a-b) := by
 constructor
 · rintro ⟨h,i,j,k,_,_⟩
   exact ⟨by linarith, by linarith, by linarith, by linarith⟩
 · rintro ⟨rfl,rfl,rfl,rfl⟩
   constructor
   · ring
   repeat' first | constructor | ring
theorem latticeLift (w x : ℝ) (n : ℤ) (hw : 0 < w)
    (hx : x = w * n) (h : |x| < w) : x = 0 := by
 by_cases hn : n = 0
 · simp [hx,hn]
 have hi : 1 ≤ |n| := by rw [le_abs]; omega
 have hi' : (1:ℝ) ≤ |(n:ℝ)| := by exact_mod_cast hi
 rw [hx,abs_mul,abs_of_pos hw] at h
 nlinarith
theorem expandGrid (x g w t h : ℝ) (n : ℤ) (a : x=g+w*n) :
 t*x+(1-t)*h = (t*g+(1-t)*h)+(t*w)*n := by rw [a];ring
theorem protect (t x : ℝ) : t*x+(1-t)*x=x := by ring
theorem shadowBound (x y t C E : ℝ) (e : 0 < E) (c : 0 ≤ C)
 (hx : |x| ≤ C) (hy : |y| ≤ 2*(C+E/4)) (ht : (t-1)*(16*(C+E))=E) :
 |(t*x+(1-t)*y)-x| < E/4 := by
 have hp : 0 < t-1 := pos_of_mul_pos_left (show 0 < (t-1)*(16*(C+E)) by linarith) (by linarith)
 rw [show t*x+(1-t)*y-x=(t-1)*(x-y) by ring,abs_mul,abs_of_pos hp]
 have hle := mul_le_mul_of_nonneg_left (abs_sub x y) hp.le
 nlinarith [mul_le_mul_of_nonneg_left hx hp.le, mul_le_mul_of_nonneg_left hy hp.le]
theorem align (x y a b E : ℝ) (h : |a-x| ≤ E/4) (k : |b-y| ≤ E/4) :
 |a+b-(x+y)| ≤ E/2 := by
 rw [show a+b-(x+y)=(a-x)+(b-y) by ring]
 exact (abs_add_le _ _).trans (by linarith)
theorem drift (x y E : ℝ) (h : -E/4 ≤ y) : x+3*E/4 ≤ x+y+E := by linarith
theorem depth (x : ℕ → ℝ) (E : ℝ) (h : ∀ i, x i+3*E/4 ≤ x (i+1))
 (n : ℕ) : x 0 + (n:ℝ)*(3*E/4) ≤ x n := by
 induction n with
 | zero => simp
 | succ i ih => push_cast; linarith [h i]
theorem fall (u r s a b : ℝ) (h : 0 < u) (ha : a*u>1)
 (hb : b*u≤1) (hr : r*a < b) (hs : 0 ≤ r) (he : s=b*u) : r<s ∧ s≤1 := by
 constructor
 · nlinarith [mul_lt_mul_of_pos_right hr h,mul_le_mul_of_nonneg_left ha.le hs]
 · linarith
theorem exposure (s m i n : ℝ) (a : i ≤ n*s+m) (b : 0 ≤ n) (g : ℝ) (c : s ≤ g) :
 i - n*g ≤ m := by nlinarith
theorem agreement (t miss : ℝ) (h : 0 ≤ t) :
 (1-miss)*(1+t) ≤ 1+4*t/7 ↔ 3*t/(7*(1+t)) ≤ miss := by
 rw [div_le_iff₀ (by positivity)]
 constructor <;> intro <;> linarith
theorem cheapest (p r t a b A B : ℝ) (h : p*t ≤ r) (k : 0 ≤ p)
 (ha : A+B*t ≥ a+b*t) (hb : b ≤ B) : a*p+b*r ≤ A*p+B*r := by
 nlinarith [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr h),mul_le_mul_of_nonneg_right ha k]
theorem firstBranch (a b L t : ℝ) (p : 0<t)
 (aa : a≤1) (ab : L≤a+b*t) : (L-1)/t ≤ b := by
 rw [div_le_iff₀ p];linarith
theorem plane (v : ℝ) :
 (1+35*v^2) - ((1+70*v)^2+35*(2+5*v)^2)/225 = (28-280*v+700*v^2)/75 := by ring
theorem copies (n : ℕ) :
 ((132731/210015:ℚ)+n*(11296321/1764252009))/(n+1) ≤ 1/100 ↔ 173≤n := by
 rw [div_le_iff₀ (by positivity)]
 constructor
 · intro h
   by_contra! hn
   have w : (n:ℚ) ≤ 172 := by exact_mod_cast (show n ≤ 172 by omega)
   linarith
 · intro h
   have w : (173:ℚ) ≤ n := by exact_mod_cast h
   linarith
theorem exclusive : (1:ℚ)/225+256/255*(19/20)^2/(120*(1+1/14000))>1/100 := by norm_num
theorem blind : (1:ℚ)/225+28/45=47/75 := by norm_num
theorem price : (1 - ((1:ℚ)/100-(1+2/20)^2/(225*(1+1/14000)))/
  ((5/7)*(14+1/20)^2/(225*(1+1/14000))))/14001=2612617/36851098700 := by norm_num
end
end R49
#print axioms R49.gauge
#print axioms R49.latticeLift
#print axioms R49.expandGrid
#print axioms R49.protect
#print axioms R49.shadowBound
#print axioms R49.align
#print axioms R49.drift
#print axioms R49.depth
#print axioms R49.fall
#print axioms R49.exposure
#print axioms R49.agreement
#print axioms R49.cheapest
#print axioms R49.firstBranch
#print axioms R49.plane
#print axioms R49.copies
#print axioms R49.exclusive
#print axioms R49.blind
#print axioms R49.price

namespace R49
-- The same argument works on any charge graph, independent of the atlas.
theorem separate {X Y I : Type} (tag : X → Y) (T : I → X → X)
 (B : I → X → Prop) (safe : ∀ i x, B i x → tag (T i x) ≠ tag x)
 (miss : ∀ i x, ¬B i x → T i x = x)
 (ident : ∀ x y, (∀ i, B i x ↔ B i y) → x=y)
 (x y : X) (old : tag x = tag y)
 (next : ∀ i, tag (T i x) = tag (T i y)) : x=y := by
 apply ident
 intro i
 constructor
 · intro hx
   by_contra hy
   exact safe i x hx ((next i).trans ((congrArg tag (miss i y hy)).trans old.symm))
 · intro hy
   by_contra hx
   exact safe i y hy ((next i).symm.trans ((congrArg tag (miss i x hx)).trans old))
theorem redrawTail :
 (3:ℚ)/5+16/500 < 13/20 ∧
 ((16:ℚ)/500^2)/(3/5-(13/20)^2) < 9/5000 := by norm_num
theorem budget (m : ℕ) (h : 100 ≤ 12*m) : 9 ≤ m := by omega
end R49
#print axioms R49.separate
#print axioms R49.redrawTail
#print axioms R49.budget
