import Split
open Finset Cube.Both
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Walk
variable {n : ℕ}
def diagonalQ (s : HalfSigns n) (f : Cfg n → ℂ) :=
  ∑ a, halfOp s f a * conj (f a)
def size (f : Cfg n → ℂ) := ∑ x, ‖f x‖^2
def holds (n : ℕ) (C : ℝ) : Prop :=
  ∀ s : HalfSigns n, (∀ i j, ‖s i j‖=1) → (∀ i j, conj (s i j) = -s i j) →
    ∀ f : Cfg n → ℂ, ‖diagonalQ s f‖ ≤ C*size f

lemma splitBound (C : ℝ) (h : holds n C) (b : Edge (Dim n) → ℂ)
    (hb : ∀ e, ‖b e‖=1) (hr : ∀ e, conj (b e) = -b e)
    (z : ℂ) (v : Cfg (n+1) → ℂ) (nz : ∃ x, v x ≠ 0)
    (eq : ∀ x, z*v x = ∑ y, weight b y x * v (flip x y)) : ‖z‖ ≤ 2*C := by
  let p := fun y x => v (join x y)
  let q := fun x y => v (join x y)
  let m := ∑ y, size (p y)
  have mass : ∑ x, size (q x) = m := by unfold m size; rw [sum_comm]
  have pos : 0 < m := by
    obtain ⟨t,ht⟩ := nz
    have u : p (t ∘ site true) (t ∘ site false) ≠ 0 := by simpa [p,joinBack] 
    refine sum_pos' (fun y _ => by unfold size; positivity) ⟨t ∘ site true,mem_univ _,?_⟩
    exact sum_pos' (fun _ _ => by positivity) ⟨t ∘ site false,mem_univ _,pow_pos (norm_pos_iff.mpr u) 2⟩
  have use (d : Bool) (f : Cfg n → Cfg n → ℂ) :
      ‖∑ t, diagonalQ (restricted b d) (f t)‖ ≤ C * ∑ t, size (f t) := by
    rw [mul_sum]
    exact (norm_sum_le ..).trans (sum_le_sum fun i _ =>
      h _ (fun _ _ => hb _) (fun _ _ => hr _) _)
  have k : z*(m:ℂ) = (∑ y, diagonalQ (restricted b false) (p y)) +
      ∑ x, diagonalQ (restricted b true) (q x) := by
    unfold diagonalQ
    rw [sum_comm (f := fun x y => halfOp (restricted b true) (q x) y * conj (q x y)),
      ← sum_add_distrib]
    unfold m size
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun y _ => ?_
    rw [mul_sum,← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    change z * (↑‖v (join x y)‖ ^ 2) = _ 
    rw [← Complex.mul_conj',← mul_assoc,splitEquation b z v eq,add_mul]
  have l := (norm_add_le _ _).trans (add_le_add (use false p) (use true q))
  rw [← k,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos pos,mass] at l
  apply le_of_mul_le_mul_right _ pos
  change _ ≤ C*m+C*m at l
  linarith

theorem oneHalfUpper (o : Odd (Fintype.card (Dim n))) (C : ℝ) (h : holds n C) :
    count (Dim n)*uniform n ≤ 2*C := by
  obtain ⟨b,z,f,hb,hr,e,nz,t⟩ := extremalEquation n o
  rw [← e]
  exact splitBound C h b hb hr z f nz t
end Cube.Walk
open Finset Cube.Both
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Walk
variable {n : ℕ}

def joinEquiv (n : ℕ) : Cfg n × Cfg n ≃ Cfg (n+1) where
  toFun x := join x.1 x.2
  invFun v := (v ∘ site false,v ∘ site true)
  left_inv := by
    rintro ⟨a,b⟩
    exact Prod.ext (by funext x; simp [joinSite]) (by funext x; simp [joinSite])
  right_inv := joinBack

def reindex (o : Odd (Fintype.card (Dim n))) : Cfg (n+1) ≃ Cfg (n+1) :=
  Equiv.ofBijective mask ⟨maskInjective o,Finite.surjective_of_injective (maskInjective o)⟩

lemma transformDot (o : Odd (Fintype.card (Dim n))) (v u : Ket (Dim n)) :
    ⟪v,u⟫_ℂ = ∑ a : Cfg n, ∑ b : Cfg n, wave u (join a b)*conj (wave v (join a b)) := by
  rw [dot,← Equiv.sum_comp (reindex o),← Equiv.sum_comp (joinEquiv n),Fintype.sum_prod_type]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  change u (mask (join a b))*conj (v (mask (join a b))) = _
  rw [wave,wave,map_mul]
  have k := Complex.mul_conj' (twist (join a b))
  rw [twistUnit] at k
  simp only [Complex.ofReal_one,one_pow] at k
  linear_combination -u (mask (join a b))*conj (v (mask (join a b)))*k

lemma realize (o : Odd (Fintype.card (Dim n))) (f : Cfg n → ℂ) :
    ∃ v : Ket (Dim n), ∀ a b, wave v (join a b) = f a*f b := by
  let w := fun x => f ((joinEquiv n).symm x).1*f ((joinEquiv n).symm x).2
  let v : Ket (Dim n) := WithLp.toLp 2 fun t =>
    w ((reindex o).symm t) / twist ((reindex o).symm t)
  refine ⟨v,fun a b => ?_⟩
  change twist (join a b) * (w ((reindex o).symm (reindex o (join a b))) /
    twist ((reindex o).symm (reindex o (join a b)))) = _
  rw [Equiv.symm_apply_apply,mul_div_cancel₀ _ (norm_ne_zero_iff.mp (by rw [twistUnit];norm_num))]
  change w (joinEquiv n (a,b)) = _
  simp [w]

def copySigns (s : HalfSigns n) (e : Edge (Dim n)) := s (cut e.1) e.2
lemma copied (s : HalfSigns n) (p : Bool) : restricted (copySigns s) p = s := by
  funext i j
  simp [restricted,copySigns,site,cutIns]

lemma acted (s : HalfSigns n) (v : Ket (Dim n)) (f : Cfg n → ℂ)
    (vdef : ∀ a b, wave v (join a b) = f a*f b) (a b : Cfg n) :
    wave (H (copySigns s) v) (join a b) =
      halfOp s f a * f b + halfOp s f b * f a := by
  rw [recurrence,← Equiv.sum_comp (sitesEquiv n),Fintype.sum_prod_type,Fintype.sum_bool,add_comm]
  simp only [sitesEquiv,Equiv.coe_fn_mk,separateWeight,halfOp,Bool.false_eq_true,ite_true,ite_false,
    fun i => (packFlip a b i).1,fun i => (packFlip a b i).2,copied,vdef,sum_mul]
  congr 1 <;> exact sum_congr rfl fun i _ => by ring

lemma sizeComplex (f : Cfg n → ℂ) : (size f : ℂ) = ∑ a, f a * conj (f a) := by
  unfold size
  simp only [Complex.mul_conj',Complex.ofReal_sum,Complex.ofReal_pow]

lemma lifted (o : Odd (Fintype.card (Dim n))) (s : HalfSigns n)
    (v : Ket (Dim n)) (f : Cfg n → ℂ) (vdef : ∀ a b, wave v (join a b) = f a*f b) :
    ‖v‖^2 = size f ^ 2 ∧
    ⟪v,H (copySigns s) v⟫_ℂ = 2 * diagonalQ s f * size f := by
  constructor
  · apply Complex.ofReal_injective
    have vv : ⟪v,v⟫_ℂ = (‖v‖ : ℂ)^2 := inner_self_eq_norm_sq_to_K v
    rw [Complex.ofReal_pow,← vv,transformDot o,Complex.ofReal_pow,sizeComplex,sq,sum_mul]
    refine sum_congr rfl fun a _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [vdef,map_mul];ring
  · let g := fun a b => halfOp s f a * conj (f a) * (f b * conj (f b))
    have z : diagonalQ s f * (size f : ℂ) = ∑ a, ∑ b, g a b := by
      rw [diagonalQ,sizeComplex,sum_mul]
      exact sum_congr rfl fun a _ => by rw [mul_sum]
    have alt : diagonalQ s f * (size f : ℂ) = ∑ a, ∑ b, g b a := z.trans sum_comm
    rw [transformDot o,two_mul,add_mul]
    refine Eq.trans ?_ (congrArg₂ (· + ·) z.symm alt.symm)
    rw [← sum_add_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [← sum_add_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [acted s v f vdef,vdef,map_mul];unfold g;ring

theorem oneHalfLower (o : Odd (Fintype.card (Dim n))) (C : ℝ)
    (limit : count (Dim n)*uniform n ≤ 2*C) : holds n C := by
  intro s h _ f
  obtain ⟨v,vdef⟩ := realize o f
  obtain ⟨norm,dual⟩ := lifted o s v f vdef
  have p : 0 ≤ size f := by unfold size; positivity
  rcases p.eq_or_lt with z|pos
  · have t (x) : f x = 0 := by
      have m : ‖f x‖^2 ≤ size f := single_le_sum (f := fun x => ‖f x‖^2)
        (fun _ _ => by positivity) (mem_univ x)
      exact norm_eq_zero.mp (by nlinarith [norm_nonneg (f x)])
    simp [diagonalQ,t,← z]
  have b := signedBound (copySigns s) (fun i => h _ _) v
  rw [dual,norm_mul,norm_mul,Complex.norm_ofNat,Complex.norm_real,Real.norm_eq_abs,
    abs_of_pos pos,total] at b
  have a := normalized (edges (Dim n)) v
  rw [norm] at a
  change _ ≤ _ * uniform n at a
  have d := mul_le_mul_of_nonneg_left a (show 0 ≤ count (Dim n) by unfold count; positivity)
  apply le_of_mul_le_mul_right _ pos
  linarith only [b,d,mul_le_mul_of_nonneg_left limit (sq_nonneg (size f))]

theorem exactHalf (o : Odd (Fintype.card (Dim n))) (C : ℝ) :
    holds n C ↔ count (Dim n)*uniform n ≤ 2*C :=
  ⟨oneHalfUpper o C,oneHalfLower o C⟩
end Cube.Walk
