import Cover
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
abbrev Act (D : Type) := Equiv.Perm D × X D
omit [Fintype D] [DecidableEq D] in
def trans (b : X D) : Equiv.Perm (X D) where
  toFun x i := x i ^^ b i
  invFun x i := x i ^^ b i
  left_inv x := by funext i; simp
  right_inv x := by funext i; simp

def actX (a : Act D) := (a.1.arrowCongr (Equiv.refl Bool)).trans (trans a.2)
def actS (a : Act D) (i : Site D) : Site D := (i.1,actX a i.2)
def pull (a : Act D) : Equiv.Perm (Bits D) :=
  (actX a).arrowCongr (Equiv.refl Bool)
def rotate (a : Act D) (u : Ket D) : Ket D := WithLp.toLp 2 fun z => u (pull a z)

omit [Fintype D] in
lemma flipAct (a : Act D) (x : X D) (i : D) :
    actX a (flip x i) = flip (actX a x) (a.1 i) := by
  funext k
  change (flip x i (a.1.symm k) ^^ a.2 k) =
    if a.1 i = k then !(x (a.1.symm k) ^^ a.2 k) else (x (a.1.symm k) ^^ a.2 k)
  by_cases h : a.1 i = k
  · subst k; simp [flip]
  · simp [flip,h,show i ≠ a.1.symm k from fun e => h (a.1.eq_symm_apply.mp e)]

lemma shiftAct (a : Act D) (x : X D) (z : Bits D) :
    pull a (shift x z) = shift (actX a x) (pull a z) := by
  funext k
  obtain ⟨y,rfl⟩ := (actX a).surjective k
  have e : actX a y ∈ hood (actX a x) ↔ y ∈ hood x := by
    rw [near,near]
    constructor
    · rintro ⟨i,h⟩
      obtain ⟨j,rfl⟩ := a.1.surjective i
      exact ⟨j,(actX a).injective ((flipAct a y j).trans h)⟩
    · rintro ⟨i,rfl⟩
      exact ⟨_,(flipAct a y i).symm⟩
  change shift x z ((actX a).symm (actX a y)) = _
  rw [Equiv.symm_apply_apply]
  simp only [shift,e]
  have k : pull a z (actX a y) = z y := congrArg z ((actX a).symm_apply_apply y)
  rw [k]

lemma rotP (a : Act D) (i : Site D) (u : Ket D) :
    P i (rotate a u) = rotate a (P (actS a i) u) := by
  ext z
  have k : pull a z (actX a i.2) = z i.2 := congrArg z ((actX a).symm_apply_apply _)
  simp only [P,rotate,actS,PiLp.toLp_apply,shiftAct,k]

lemma rotInner (a : Act D) (u v : Ket D) :
    ⟪rotate a u,rotate a v⟫_ℂ = ⟪u,v⟫_ℂ := by
  rw [dot,dot]
  exact Equiv.sum_comp (pull a) (fun z => v z * conj (u z))

lemma rotUnit (u : Ket D) (hu : ‖u‖ = 1) (a : Act D) : ‖rotate a u‖ = 1 := by
  have h := rotInner a u u
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K,hu] at h
  have e := congrArg (fun z : ℂ => ‖z‖) h
  have k : ‖rotate a u‖^2 = 1 := by simpa [norm_pow,abs_of_nonneg] using e
  nlinarith [norm_nonneg (rotate a u)]

lemma rotCorr (u : Ket D) (i j : Site D) (a : Act D) :
    corr (rotate a u) i j = corr u (actS a i) (actS a j) := by
  rw [corr,rotP,rotP,rotInner]; rfl

def profile (u : Ket D) (k : D) :=
  ∑ x : X D, corr u (false,x) (true,flip x k)

lemma orbit (u : Ket D) (x : X D) (k : D) :
    ∑ a : Act D, corr (rotate a u) (false,x) (true,flip x k) =
    ∑ p : Equiv.Perm D, profile u (p k) := by
  rw [Fintype.sum_prod_type]
  refine sum_congr rfl fun p _ => ?_
  let b := fun i => x (p.symm i)
  let F := fun y => corr u (false,y) (true,flip y (p k))
  have e (z : X D) : actX (p,z) x = trans b z := by
    funext i
    exact Bool.xor_comm _ _
  simp only [rotCorr,actS,flipAct,e]
  exact Equiv.sum_comp (trans b) F

lemma equalDirection (F : D → ℝ) (i : D) :
    (Fintype.card D:ℝ) * ∑ p : Equiv.Perm D, F (p i) =
      Fintype.card (Equiv.Perm D) * ∑ k, F k := by
  have e (k : D) : ∑ p : Equiv.Perm D, F (p k) = ∑ p : Equiv.Perm D, F (p i) := by
    simpa using Equiv.sum_comp (Equiv.mulRight (Equiv.swap i k : Equiv.Perm D)) (fun p => F (p i))
  have h := sum_congr (s₁ := univ) rfl (fun k _ => e k)
  rw [sum_comm] at h
  simp only [Equiv.sum_comp,sum_const,card_univ,nsmul_eq_mul] at h
  exact h.symm

lemma flipSum (u : Ket D) (k : D) :
    (∑ i : Site D, corr u i (move i k)) = 2 * profile u k := by
  have e : (∑ x : X D, corr u (true,x) (false,flip x k)) = profile u k := by
    let a : X D ≃ X D := ⟨fun x => flip x k,fun x => flip x k,
      fun x => twice x k,fun x => twice x k⟩
    refine Fintype.sum_equiv a _ _ fun x => ?_
    simp [a,corrSym u (true,x)]
  rw [Fintype.sum_prod_type,Fintype.sum_bool]
  change (∑ x : X D, corr u (true,x) (false,flip x k)) + profile u k = _
  rw [e,two_mul]

variable [Nonempty D]
lemma payoffEdges (u : Ket D) :
    payoff (edges D) u = (∑ k, profile u k) / ((Fintype.card (X D):ℝ)*Fintype.card D) := by
  have val (i : Site D) : (∑ j ∈ nb i, corr u i j) = ∑ k, corr u i (move i k) := by
    unfold nb
    rw [sum_image]
    intro k _ l _ e
    exact inj i.2 (congrArg Prod.snd e)
  simp only [payoff,edges,ite_mul,zero_mul,← sum_filter,filter_mem_eq_inter,univ_inter,← mul_sum,val]
  rw [sum_comm]
  simp only [flipSum,← mul_sum,Site,Fintype.card_prod,Fintype.card_bool,Nat.cast_mul,Nat.cast_ofNat]
  field_simp

lemma uniformEdge (u : Ket D) (i j : Site D) (e : j ∈ nb i) :
    (∑ a : Act D, corr (rotate a u) i j) =
      Fintype.card (Act D) * payoff (edges D) u := by
  have aux (x : X D) (k : D) :
      (∑ a : Act D, corr (rotate a u) (false,x) (true,flip x k)) =
      Fintype.card (Act D) * payoff (edges D) u := by
    rw [orbit,payoffEdges]
    simp only [Act,Fintype.card_prod,Nat.cast_mul]
    have t := equalDirection (profile u) k
    field_simp
    linarith
  obtain ⟨k,_,rfl⟩ := mem_image.mp e
  obtain ⟨s,x⟩ := i
  cases s
  · exact aux x k
  · change (∑ a : Act D, corr (rotate a u) (true,x) (false,flip x k)) = _
    simp_rw [corrSym _ (true,x)]
    simpa using aux (flip x k) k

lemma edgeBound (w : Law D) : edgeMass w * g (edges D) ≤ g w := by
  have h (u : Ket D) (hu : ‖u‖ = 1) : edgeMass w * payoff (edges D) u ≤ g w := by
    have e := integrate w (fun a => rotate a u) (rotUnit u hu)
    apply le_of_mul_le_mul_left _ (show (0:ℝ) < Fintype.card (Act D) by positivity)
    refine le_trans ?_ e
    unfold edgeMass
    rw [← mul_assoc]
    conv_lhs => simp only [mul_sum,sum_mul]
    refine sum_le_sum fun i _ => ?_
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (subset_univ (nb i))
      (fun j _ _ => mul_nonneg (w.nn i j) (sum_nonneg fun _ _ => norm_nonneg _)))
    exact sum_le_sum fun j hj => by rw [uniformEdge u i j hj]; exact le_of_eq (by ring)
  have nn : 0 ≤ edgeMass w := sum_nonneg fun i _ => sum_nonneg fun j _ => w.nn i j
  rcases nn.eq_or_lt with a|a
  · rw [← a,zero_mul]
    exact le_trans (by positivity) (everyLaw w)
  rw [mul_comm,← le_div_iff₀ a]
  obtain ⟨u,_,hu,_⟩ := axes (D := D)
  refine csSup_le (s := values (edges D)) ⟨_,u,hu,rfl⟩ ?_
  rintro _ ⟨v,hv,rfl⟩
  rw [le_div_iff₀ a,mul_comm]
  exact h v hv
end Cube
#print axioms Cube.flipAct
#print axioms Cube.shiftAct
#print axioms Cube.rotP
#print axioms Cube.rotInner
#print axioms Cube.rotUnit
#print axioms Cube.rotCorr
#print axioms Cube.orbit
#print axioms Cube.equalDirection
#print axioms Cube.flipSum
#print axioms Cube.payoffEdges
#print axioms Cube.uniformEdge
#print axioms Cube.edgeBound
