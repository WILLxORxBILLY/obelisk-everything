import Star
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

lemma bloch (v : Spin) (hv : ip v v = 1) :
    ‖ip v (xx v)‖ ^ 2 + ‖ip (zz v) (xx v)‖ ^ 2 ≤ 1 := by
  let a := Complex.normSq (v false)
  let b := Complex.normSq (v true)
  have e : a+b=1 := by
    have t := congrArg Complex.re hv
    simp [ip] at t
    unfold a b
    simp only [Complex.normSq_apply]
    linarith
  have d : ‖ip v (xx v)‖ ^ 2 + ‖ip (zz v) (xx v)‖ ^ 2 = 4*a*b := by
    simp [Complex.sq_norm,Complex.normSq_apply,ip,xx,zz,signZ,a,b]
    ring
  rw [d]
  nlinarith [sq_nonneg (a-b),congrArg (fun z : ℝ => z^2) e]

lemma tensorL (f : X D → Spin) (x : X D) : P (false,x) (tens f) =
    tens (fun k => if x = k then zz (f k) else f k) := by
  ext z
  simp only [P,PiLp.toLp_apply,tens,Bool.false_eq_true,ite_false]
  have e (k : X D) : (if x = k then zz (f k) else f k) (z k) =
      (if x = k then signZ (z k) else 1) * f k (z k) := by
    split <;> simp [zz]
  simp only [e,prod_mul_distrib,Fintype.prod_ite_eq]

lemma tensorR (f : X D → Spin) (y : X D) : P (true,y) (tens f) =
    tens (fun k => if k ∈ hood y then xx (f k) else f k) := by
  ext z
  simp only [P,PiLp.toLp_apply,tens,ite_true]
  exact prod_congr rfl fun k _ => by by_cases h : k ∈ hood y <;> simp [xx,shift,h]

lemma tensorEdge (f : X D → Spin) (hf : ∀ x, ip (f x) (f x) = 1)
    (x y : X D) (h : x ∈ hood y) :
    corr (tens f) (false,x) (true,y) = ‖ip (zz (f x)) (xx (f x))‖ *
     ∏ k ∈ (hood y).erase x, ‖ip (f k) (xx (f k))‖ := by
  unfold corr
  rw [tensorL,tensorR,tensorDot,norm_prod,← mul_prod_erase _ _ (mem_univ x)]
  simp only [ite_true,ite_eq_left h]
  refine congrArg (fun z : ℝ => ‖ip (zz (f x)) (xx (f x))‖ * z) ?_
  have e : (univ.erase x ∩ hood y) = (hood y).erase x := by ext i; simp
  rw [← e,← filter_mem_eq_inter,prod_filter]
  refine prod_congr rfl fun i hi => ?_
  by_cases b : i ∈ hood y <;> simp [b,Ne.symm (mem_erase.mp hi).1,hf]

lemma profileByStar (u : Ket D) :
    ∑ k, profile u k = ∑ y : X D, ∑ x ∈ hood y, corr u (false,x) (true,y) := by
  have e (k : D) : profile u k = ∑ y, corr u (false,flip y k) (true,y) := by
    let a : X D ≃ X D := ⟨fun x => flip x k,fun x => flip x k,
      fun x => twice x k,fun x => twice x k⟩
    refine Fintype.sum_equiv a _ _ fun x => ?_
    simp [a]
  simp_rw [e]
  rw [sum_comm]
  refine sum_congr rfl fun y _ => ?_
  rw [hood,sum_image (inj y).injOn]

lemma starProduct (n : ℕ) (f : X (Dim n) → Spin) (hf : ∀ x, ip (f x) (f x) = 1)
    (y : X (Dim n)) :
    (∑ x ∈ hood y, corr (tens f) (false,x) (true,y)) ≤ root n * productValue n := by
  let s := fun i => ‖ip (f i) (xx (f i))‖
  let t := fun i => ‖ip (zz (f i)) (xx (f i))‖
  have h : (hood y).card = n+1 := by rw [deg]; simp [Dim]
  have v := Star.envelope _ n h s t (fun i => bloch _ (hf i))
  have e : (∑ x ∈ hood y, corr (tens f) (false,x) (true,y)) =
      ∑ x ∈ hood y, t x * ∏ k ∈ (hood y).erase x, s k :=
    sum_congr rfl (fun x hx => tensorEdge f hf x y hx)
  have z : 0 ≤ 1-1/((n:ℝ)+1) :=
    sub_nonneg.mpr ((div_le_iff₀ (by positivity)).mpr (by simp))
  have q : (root n * productValue n)^2 = ((n:ℝ)+1) * (1-1/((n:ℝ)+1))^n := by
    rw [mul_pow,root,productValue,Real.sq_sqrt (by positivity),← pow_mul,mul_comm n 2,pow_mul,
      Real.sq_sqrt z]
    simp [Dim]
  rw [e]
  have nn : 0 ≤ root n * productValue n := by unfold root productValue; positivity
  nlinarith

theorem productUpper (n : ℕ) (f : X (Dim n) → Spin) (hf : ∀ x, ip (f x) (f x) = 1) :
    root n * payoff (edges (Dim n)) (tens f) ≤ productValue n := by
  rw [payoffEdges,profileByStar,← mul_div_assoc,div_le_iff₀ (by positivity)]
  have e := sum_le_sum (s := univ) fun y _ => starProduct n f hf y
  rw [sum_const,card_univ,nsmul_eq_mul] at e
  refine (mul_le_mul_of_nonneg_left e (show 0 ≤ root n by unfold root; positivity)).trans ?_
  have k : (Fintype.card (Dim n):ℝ) = (root n)^2 := (Real.sq_sqrt (by positivity)).symm
  rw [k]
  exact le_of_eq (by ring)

def productRange (n : ℕ) := {w : ℝ | ∃ f : X (Dim n) → Spin, (∀ x, ip (f x) (f x) = 1) ∧
    root n * payoff (edges (Dim n)) (tens f) = w}

theorem productSharp (n : ℕ) : IsGreatest (productRange n) (productValue n) := by
  refine ⟨?_,?_⟩
  · let r := (n:ℝ)+1
    have h : 0 < r := by unfold r; positivity
    have z : 0 ≤ 1-1/r := sub_nonneg.mpr ((div_le_iff₀ h).mpr (by unfold r; linarith))
    let s := Real.sqrt (1-1/r)
    let t := 1/Real.sqrt r
    have e : s^2+t^2 = 1 := by
      unfold s t
      rw [Real.sq_sqrt z,div_pow,Real.sq_sqrt h.le]
      ring
    obtain ⟨v,hv,a,b⟩ := edgeSpin s t (Real.sqrt_nonneg _) (by unfold t; positivity) e
    refine ⟨fun _ => v,fun _ => hv,?_⟩
    have p (k : Dim n) : profile (tens (fun _ => v)) k =
        (Fintype.card (X (Dim n)):ℝ) * (t*s^n) := by
      have u (x : X (Dim n)) := edgeFactor v hv x (flip x k) ⟨k,rfl⟩
      simp only [profile,u,a,b,sum_const,card_univ,nsmul_eq_mul,Dim,Fintype.card_fin,Nat.add_sub_cancel]
    rw [payoffEdges]
    simp only [p,sum_const,card_univ,nsmul_eq_mul]
    rw [show root n = Real.sqrt r by simp [root,r,Dim]]
    change _ = s^n
    unfold t
    field_simp
  · rintro _ ⟨f,hf,rfl⟩
    exact productUpper n f hf

#print axioms bloch
#print axioms tensorL
#print axioms tensorR
#print axioms tensorEdge
#print axioms profileByStar
#print axioms starProduct
#print axioms productUpper
#print axioms productSharp
end Cube
