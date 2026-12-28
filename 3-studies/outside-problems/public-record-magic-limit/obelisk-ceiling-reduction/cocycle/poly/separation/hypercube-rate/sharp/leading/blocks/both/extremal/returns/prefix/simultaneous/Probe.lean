import Obelisk
import Conditioning
import Star
open Prefix Finset
noncomputable section
namespace Joint

-- A measurement cost which sees rare, arbitrarily large posterior jumps.
def pot (x : ℝ) := x^2/(1+x)
def tangent (x : ℝ) := 1 - 1/(1+x)^2
theorem residual {x y : ℝ} (a : 0 ≤ x) (b : 0 ≤ y) :
    pot y - pot x - tangent x * (y-x) = (y-x)^2/((1+y)*(1+x)^2) := by
  unfold pot tangent
  have u : 0 < 1+x := by linarith
  have v : 0 < 1+y := by linarith
  field_simp
  ring

theorem potBound {x : ℝ} (h : 0 ≤ x) : 0 ≤ pot x ∧ pot x ≤ x := by
  unfold pot
  exact ⟨by positivity, (div_le_iff₀ (by positivity)).mpr (by nlinarith)⟩

theorem posterior {x y T t : ℝ} (a : 0 ≤ x) (b : 0 ≤ y)
    (h : x ≤ T) :
    2*t*|y-x| ≤ (1+T)^2*(pot y - pot x - tangent x*(y-x)) + t^2*(1+y) := by
  rw [residual a b]
  have u : (1+x)^2 ≤ (1+T)^2 := by nlinarith
  have w := mul_le_mul_of_nonneg_right u
    (show 0 ≤ (y-x)^2/((1+y)*(1+x)^2) by positivity)
  have d : (1+x)^2*((y-x)^2/((1+y)*(1+x)^2)) = (y-x)^2/(1+y) := by
    have hx : 0 < 1+x := by linarith
    have hy : 0 < 1+y := by linarith
    field_simp
  rw [d] at w
  refine le_trans ?_ (add_le_add_left w _)
  rw [← sub_le_iff_le_add, le_div_iff₀ (by positivity)]
  nlinarith [sq_nonneg (|y-x|-t*(1+y)),sq_abs (y-x)]

-- A shared sampled coordinate affects two branches at most. The diagonal
-- and all shared-coordinate covariance costs fit in a linear budget.
variable {J : Type} [Fintype J]
theorem overlapBudget (C : J → J → ℝ) (influence : J → J → ℝ)
    (B : ℝ) (row : ∀ i, ∑ j, influence i j ≤ B)
    (localBound : ∀ i j, 2*C i j ≤ influence i j + influence j i) :
    ∑ i, ∑ j, C i j ≤ Fintype.card J * B := by
  have h := sum_le_sum (s := univ) fun i _ =>
    sum_le_sum (s := univ) fun j _ => localBound i j
  simp only [← mul_sum,sum_add_distrib] at h
  rw [sum_comm (f := fun i j => influence j i)] at h
  have q := sum_le_sum (s := univ) fun i _ => row i
  rw [sum_const,card_univ,nsmul_eq_mul] at q
  linarith

theorem clipping {a b : ℝ} (h : |a| ≤ 1) :
    |max (-1) (min 1 b)-a| ≤ |b-a| := by
  obtain ⟨l,u⟩ := abs_le.mp h
  rcases le_total b (-1) with g|g
  · rw [min_eq_right (by linarith : b ≤ 1),max_eq_left g,abs_of_nonpos (by linarith),
      abs_of_nonpos (by linarith)]
    linarith
  rcases le_total b 1 with f|f
  · rw [min_eq_right f,max_eq_right g]
  rw [min_eq_left f, max_eq_right (by norm_num : (-1:ℝ) ≤ 1),
      abs_of_nonneg (by linarith),abs_of_nonneg (by linarith)]
  linarith

-- Bernoulli thinning law. Its inverse for one monomial is another power.
theorem thinning (n : ℕ) (p u : ℝ) :
    ∑ k ∈ range (n+1), u^k*(p^k*(1-p)^(n-k)*(n.choose k:ℝ)) =
      (1-p+p*u)^n := by
  rw [add_comm (1-p),add_pow]
  apply sum_congr rfl
  intro k _
  rw [mul_pow]
  ring

theorem replaceFactor (z p a b : ℝ) :
    a-(1+(z-1)*p)*b = (a-b)-(z-1)*p*b := by ring

-- Leave heavy sites as spectators. The other factors enter the exact
-- one-star theorem with the Bessel inequality at each site.
theorem star {I : Type} [DecidableEq I] (s : Finset I) (n : ℕ) (hn : s.card = n+1)
    (x y : I → ℝ) (bloch : ∀ i, x i ^ 2 + y i ^ 2 ≤ 1)
    (pos : ∀ i, 0 ≤ x i) (cap : ∀ i, x i ≤ 1) :
    ((∑ i ∈ s, |y i|) * ∏ j ∈ s, x j)^2 ≤
      ((n:ℝ)+1) * (1-1/((n:ℝ)+1))^n := by
  have h := Star.envelope s n hn x (fun i => |y i|) (by simpa only [sq_abs] using bloch)
  refine le_trans (pow_le_pow_left₀ (mul_nonneg (sum_nonneg fun i _ => abs_nonneg _) (prod_nonneg fun j _ => pos j)) ?_ 2) h
  rw [sum_mul]
  refine sum_le_sum fun i hi => mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  conv => lhs; rw [← mul_prod_erase s x hi]
  exact mul_le_of_le_one_left (prod_nonneg fun j _ => pos j) (cap i)

variable {I S : Type} [Fintype I] [Nonempty I]
def tilted (A : Menu I S) (d : S → ℝ) (t a : ℝ) (s : S) :=
  mass A s + t * energy A s - a * d s

theorem sparseVariance (A : Menu I S) (d : S → ℝ) (s : S) (t a c : ℝ)
    (ha : 0 ≤ a) (ht : 0 ≤ t)
    (rise : av (fun i => post A s i d) ≤ d s + c)
    (opt : ∀ u, tilted A d t a u ≤ tilted A d t a s) :
    t * variance A s ≤ (2 + 5*t)*defect A + a*c := by
  have h : av (fun i => post A s i (mass A) + t * post A s i (energy A)
      - a * post A s i d) ≤ av (fun _ : I => tilted A d t a s) := by
    apply mono
    intro i
    have x := mul_le_mul_of_nonneg_left (opt (A.hi s i)) (A.pos s i)
    have y := mul_le_mul_of_nonneg_left (opt (A.lo s i)) (sub_nonneg.mpr (A.sub s i))
    unfold tilted post at *
    linarith only [x,y]
  rw [minus,plus,left,left,const] at h
  unfold tilted at h
  linarith only [h,retain A s,mul_le_mul_of_nonneg_left (gainAll A s) ht,
    mul_le_mul_of_nonneg_left rise ha]

theorem sparsePairs (A : Menu I S) (d : S → ℝ) (s u : S) (t a c b : ℝ)
    (ha : 0 ≤ a) (ht : 0 < t)
    (rise : av (fun i => post A s i d) ≤ d s + c)
    (opt : ∀ v, tilted A d t a v ≤ tilted A d t a s)
    (ds : 0 ≤ d s) (small : (2+5*t)*defect A+a*c ≤ t*t^2)
    (single : av (fun i => |A.m s i|) ≤ b) :
    mass A u ≤ b^2 + 2*t + a*d u := by
  have hv := le_of_mul_le_mul_left ((sparseVariance A d s t a c ha ht.le rise opt).trans small) ht
  have g := massCap A s b single
  have w := opt u
  unfold tilted at w
  have e : 0 ≤ energy A u := (const (I := I) 0).symm.le.trans (mono fun i => sq_nonneg _)
  linarith only [g,w,mul_nonneg ha ds, mul_nonneg ht.le e,
    mul_le_mul_of_nonneg_left (cap A s) ht.le, (Real.sqrt_le_iff).mpr ⟨ht.le,hv⟩]

theorem dampedBloch {x p l : ℝ} (h : x^2 ≤ 4*p*(1-p)) (a : 0 ≤ l) (b : l ≤ 2) :
    (1-l*p)^2+(Real.sqrt (l/2)*x)^2 ≤ 1 := by
  rw [mul_pow (Real.sqrt _),Real.sq_sqrt (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left h a,
    mul_nonneg (mul_nonneg a (show 0 ≤ 2-l by linarith)) (sq_nonneg p)]

-- Replacement with a different test on every branch.
theorem telescope (f g e : ℕ → ℝ) (n : ℕ) (endpt : |f 0| ≤ 1)
    (good : ∀ k, 0 ≤ g k ∧ g k ≤ 1)
    (err : ∀ k, |f (k+1)-g k * f k| ≤ e k) :
    |f n| ≤ (∏ k ∈ range n, g k) + ∑ k ∈ range n, e k := by
  induction n with
  | zero => simpa using endpt
  | succ n ih =>
    have h := abs_add_le (f (n+1)-g n*f n) (g n*f n)
    rw [sub_add_cancel,abs_mul,abs_of_nonneg (good n).1] at h
    have u : 0 ≤ ∑ k ∈ range n, e k :=
      sum_nonneg fun k _ => le_trans (abs_nonneg _) (err k)
    rw [prod_range_succ,sum_range_succ]
    nlinarith [err n,mul_le_mul_of_nonneg_left ih (good n).1,
      mul_le_of_le_one_left u (good n).2]

-- Track a convex reward under Bernoulli pinning, with budget charged in the objective.
theorem pinning {a b c x y z d p : ℝ} (base : x ≤ b)
    (reward : y + z ≤ 5*d)
    (opt : (1-p)*x-a*d+a/10*(y+c+(1-p)*z) ≤ x-a*d+a/10*(y+z))
    (ha : 0 ≤ a) (hp : 0 ≤ p) (hy : 0 ≤ y) :
    a*c ≤ 10*p*b + 5*a*p*d := by
  have h := mul_le_mul_of_nonneg_left (show z ≤ 5*d by linarith) (mul_nonneg ha hp)
  nlinarith [mul_le_mul_of_nonneg_left base hp]

-- The same observation of diagonal data cannot recover a product response.
def diagRead (_ : Bool) : ℕ := 0
def query (b : Bool) : ℕ := if b then 1 else 0
theorem need {Y : Type} (q : Bool → Y)
    (works : ∃ decode : {y // ∃ x, q x = y} → ℕ,
      ∀ x, decode ⟨q x, x, rfl⟩ = query x) : q true ≠ q false := by
  intro h
  have v := (Obelisk.recovery_iff_constant_on_fibres q query).mp works true false h
  simp [query] at v
theorem oneBit :
    ∃ decode : {y // ∃ x, (diagRead x, x) = y} → ℕ,
      ∀ x, decode ⟨(diagRead x,x), x, rfl⟩ = query x := by
  exact ⟨fun v => query v.val.2,fun _ => rfl⟩
theorem path {n : ℕ} (a b c : Obelisk.BinarySign.Word n)
    (x : Obelisk.BinarySign.Mask n) (p : Fin 4) :
    (a.mul (b.mul c)).act x p =
    a.act (b.act (c.act x p).1 (c.act x p).2).1
      (b.act (c.act x p).1 (c.act x p).2).2 := by
  rw [Obelisk.BinarySign.compiled_action,Obelisk.BinarySign.compiled_action]


-- Real measurement of a Pauli on its two eigenstates.
def testMenu : Menu Unit Bool where
  m b _ := if b then 1 else -1
  c _ _ _ := 1
  bad _ _ := 0
  hi _ _ := true
  lo _ _ := false
  p b _ := if b then 1 else 0
  pos b _ := by cases b <;> norm_num
  sub b _ := by cases b <;> norm_num
  marg b _ := by cases b <;> norm_num
  bound _ _ _ := by norm_num
  err _ _ := by norm_num
  update b _ _ := by cases b <;> norm_num
  keep b _ _ _ := by cases b <;> norm_num

theorem inhabitedPair (u : Bool) (t : ℝ) (ht : 0 < t) :
    mass testMenu u ≤ 1^2 + 2*t + 0*0 := by
  have val : ∀ b, tilted testMenu (fun _ => 0) t 0 b = 1+t := by
    intro b
    cases b <;> simp [tilted,mass,energy,testMenu]
  refine sparsePairs testMenu (fun _ => 0) true u t 0 0 1 le_rfl ht ?_ ?_ le_rfl ?_ ?_
  · simp [post]
  · intro b
    rw [val,val]
  · simp [defect,testMenu]
    positivity
  · simp [testMenu]

-- Products of two centered branch estimators sharing one Bernoulli read.
theorem shared (p a b c d : ℝ) :
    p*a*c + (1-p)*b*d - (p*a+(1-p)*b)*(p*c+(1-p)*d) =
      p*(1-p)*(a-b)*(c-d) := by ring

theorem orthogonalBudget {Ω : Type} [Fintype Ω] [Nonempty Ω]
    (f : Ω → ℝ) (g : J → Ω → ℝ)
    (proj : ∀ i, av (fun w => f w*g i w) = av (fun w => (g i w)^2))
    (orth : ∀ i j, i ≠ j → av (fun w => g i w*g j w) = 0) :
    ∑ i, av (fun w => (g i w)^2) ≤ av (fun w => f w^2) := by
  classical
  have swap (a : J → Ω → ℝ) :
      av (fun w => ∑ i, a i w) = ∑ i, av (a i) := by
    unfold av
    rw [sum_comm,sum_div]
  let G := fun w => ∑ i, g i w
  have h : av (fun w => f w*G w) = ∑ i, av (fun w => (g i w)^2) := by
    simp only [G,mul_sum,swap (fun i w => f w*g i w),proj]
  have e (i : J) : av (fun w => g i w*G w) = av (fun w => (g i w)^2) := by
    simp only [G,mul_sum,swap (fun j w => g i w*g j w)]
    rw [sum_eq_single i]
    · simp [sq]
    · exact fun j _ ne => orth i j ne.symm
    · simp
  have d : av (fun w => G w*G w) = ∑ i, av (fun w => (g i w)^2) := by
    calc
      _ = av (fun w => ∑ i, g i w*G w) := by simp only [← sum_mul]; rfl
      _ = _ := by rw [swap (fun i w => g i w*G w)]; simp_rw [e]
  have q := mono (fun w => show 2*(f w*G w)-G w*G w ≤ f w^2 by
    nlinarith [sq_nonneg (f w-G w)])
  rw [minus,left,h,d] at q
  linarith

theorem gap {p s : ℝ} (hp : 0 < p) (hu : p ≤ 1/2) (hs : 0 ≤ s) (hl : s ≤ 1) :
    p*(1-s)/4 ≤ p/(1-p+s)-p/(2-p) := by
  have a : 0 < 1-p+s := by linarith
  have b : 0 < 2-p := by linarith
  have t : (1-p+s)*(2-p) ≤ 4 :=
    (mul_le_mul (by linarith : 1-p+s ≤ 2) (by linarith : 2-p ≤ 2) b.le
      (by norm_num)).trans (by norm_num)
  have v := mul_le_mul_of_nonneg_left t (sub_nonneg.mpr hl)
  field_simp
  linarith

theorem heavy {a t : ℝ} (ht : 0 < t) (h : t ≤ a) :
    Real.sqrt a ≤ a/Real.sqrt t := by
  have ha := ht.trans_le h
  rw [le_div_iff₀ (by positivity)]
  exact (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt h) (by positivity)).trans
    (by rw [← sq,Real.sq_sqrt ha.le])

theorem escape {W b g d q u : ℝ} (hW : W ≤ 5) (hb : 0 ≤ b)
    (h : (1-2*b)*W ≤ g+u+5*q) (large : g+d ≤ W) (small : b ≤ d/20) :
    d/10-u/5 ≤ q := by
  nlinarith [mul_le_mul_of_nonneg_left hW hb]
-- One projected eigenvector row has amplitude controlled by the next
-- larger projection. The same recursion works for an arbitrary union of balls.
theorem confinement (massNorm : ℕ → ℝ) (start k : ℕ) (a b : ℝ)
    (ha : 0 ≤ a) (hb : 0 < b)
    (step : ∀ j, j < k → b*massNorm (start+j) ≤ a*massNorm (start+(j+1)))
    (cap : massNorm (start+k) ≤ 1) :
    massNorm start ≤ (a/b)^k := by
  induction k generalizing start with
  | zero => simpa using cap
  | succ k ih =>
    have h := ih (start+1) (by
      intro j hj
      simpa only [Nat.add_assoc,Nat.add_comm 1] using step (j+1) (by omega))
      (by simpa only [Nat.add_assoc,Nat.add_comm 1] using cap)
    have z := step 0 (by omega)
    rw [Nat.add_zero] at z
    rw [pow_succ, ← mul_div_assoc,le_div_iff₀ hb]
    linarith [mul_le_mul_of_nonneg_left h ha]

theorem walkBound (a : ℝ) (ha : 0 ≤ a) (v : ℕ → ℝ) (k : ℕ)
    (u : v 0 ≤ 1) (step : ∀ j, j < k → v (j+1) ≤ a*v j) :
    v k ≤ a^k := by
  induction k with
  | zero => simpa using u
  | succ k ih =>
    rw [pow_succ']
    exact (step k (by omega)).trans (mul_le_mul_of_nonneg_left (ih
      (fun j hj => step j (by omega))) ha)
end Joint
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Joint.residual
#print axioms Joint.potBound
#print axioms Joint.posterior
#print axioms Joint.overlapBudget
#print axioms Joint.clipping
#print axioms Joint.thinning
#print axioms Joint.replaceFactor
#print axioms Joint.star
#print axioms Joint.sparseVariance
#print axioms Joint.sparsePairs
#print axioms Joint.dampedBloch
#print axioms Joint.telescope
#print axioms Joint.pinning
#print axioms Joint.need
#print axioms Joint.oneBit
#print axioms Joint.path
#print axioms Joint.inhabitedPair
#print axioms Joint.shared
#print axioms Joint.orthogonalBudget
#print axioms Joint.gap
#print axioms Joint.heavy
#print axioms Joint.escape
#print axioms Joint.confinement
#print axioms Joint.walkBound
