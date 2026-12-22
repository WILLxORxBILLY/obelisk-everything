import Moment
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

abbrev Edge (D : Type) := X D × D
def tip (e : Edge D) := flip e.1 e.2
def l (e : Edge D) : Site D := (false,tip e)
def r (e : Edge D) : Site D := (true,e.1)
def touch (e : Edge D) := hood e.1
lemma inside (e : Edge D) : tip e ∈ touch e :=
  mem_image.mpr ⟨_,mem_univ _,rfl⟩
def close (e : Edge D) := (twoStep e.1) ×ˢ (univ : Finset D)
lemma adjacent (e f : Edge D) (x : X D) (a : x ∈ touch e) (b : x ∈ touch f) : e ∈ close f :=
  mem_product.mpr ⟨mem_biUnion.mpr ⟨x,b,revH a⟩,mem_univ _⟩
lemma degClose (e : Edge D) : (close e).card ≤ Fintype.card D ^ 3 := by
  rw [close,card_product,card_univ,pow_succ,sq]
  apply Nat.mul_le_mul_right
  exact card_biUnion_le.trans (by simp [deg])

def gate (b : Edge D → ℂ) (e : Edge D) : Op (Ket D) where
  toFun u := b e • P (l e) (P (r e) u)
  map_add' u v := by rw [pAdd,pAdd,smul_add]
  map_smul' t u := by simp only [RingHom.id_apply,pScale,smul_comm (b e) t]

def spinAct (e : Edge D) (x : X D) (v : Spin) : Spin :=
  if tip e = x then zz (xx v) else if x ∈ touch e then xx v else v

lemma off (e : Edge D) (x : X D) (a : x ∉ touch e) (v : Spin) : spinAct e x v = v := by
  have n : tip e ≠ x := by rintro rfl; exact a (inside e)
  simp [spinAct,n,a]

lemma unitSpin (e : Edge D) (x : X D) (v : Spin) :
    ip (spinAct e x v) (spinAct e x v) = ip v v := by
  unfold spinAct
  split
  · simp [ip,zz,xx,signZ,add_comm]
  · split
    · simp [ip,xx,add_comm]
    · rfl

lemma spinCS (v w : Spin) (hv : ip v v = 1) (hw : ip w w = 1) : ‖ip v w‖ ≤ 1 := by
  let a (v : Spin) : EuclideanSpace ℂ Bool := WithLp.toLp 2 v
  have e (u t : Spin) : ⟪a u,a t⟫_ℂ = ip u t := by rw [EuclideanSpace.inner_eq_star_dotProduct]; rfl
  have p (u : Spin) (h : ip u u = 1) : ‖a u‖ = 1 := by
    rw [← e,inner_self_eq_norm_sq_to_K] at h
    have q : ‖a u‖^2 = 1 := by
      apply Complex.ofReal_injective
      simpa only [Complex.ofReal_pow,Complex.ofReal_one] using! h
    nlinarith [norm_nonneg (a u)]
  simpa only [e,p v hv,p w hw,one_mul] using norm_inner_le_norm (𝕜 := ℂ) (a v) (a w)

lemma gateTens (b : Edge D → ℂ) (e : Edge D) (f : X D → Spin) :
    gate b e (tens f) = b e • tens (fun x => spinAct e x (f x)) := by
  change b e • P (false,tip e) (P (true,e.1) (tens f)) = _
  rw [tensorR,tensorL]
  congr 2
  funext x
  by_cases p : tip e = x
  · subst x
    simp [spinAct,show tip e ∈ hood e.1 from inside e]
  · by_cases h : x ∈ hood e.1 <;> simp [spinAct,p,touch,h]

lemma track (b : Edge D → ℂ) (hb : ∀ e, ‖b e‖ = 1) (f : X D → Spin)
    (hf : ∀ x, ip (f x) (f x) = 1) (k : ℕ) (w : Fin k → Edge D) :
    ∃ (c : ℂ) (g : X D → Spin), ‖c‖ = 1 ∧ (∀ x, ip (g x) (g x) = 1) ∧
      chain (gate b) w (tens f) = c • tens g ∧
      (∀ x, (∀ i, x ∉ touch (w i)) → g x = f x) ∧
      (∀ x i, (∀ j, j ≠ i → x ∉ touch (w j)) → g x = spinAct (w i) x (f x)) := by
  induction k with
  | zero => exact ⟨1,f,norm_one,hf,by simp [chain],fun _ _ => rfl,fun _ i => Fin.elim0 i⟩
  | succ k ih =>
    obtain ⟨c,g,nc,hg,u,v,p⟩ := ih (fun i => w i.succ)
    refine ⟨c*b (w 0),fun x => spinAct (w 0) x (g x),by rw [norm_mul,nc,hb,one_mul],
      fun x => (unitSpin _ _ _).trans (hg x),?_,?_,?_⟩
    · rw [consChain,mul_apply_eq_comp,u,map_smul,gateTens,smul_smul]
    · intro x hx
      dsimp only
      rw [off _ _ (hx 0),v x (fun i => hx _)]
    · intro x i hx
      dsimp only
      cases i using Fin.cases with
      | zero => rw [v x (fun j => hx _ (Fin.succ_ne_zero j))]
      | succ i =>
        rw [off _ _ (hx 0 (Ne.symm (Fin.succ_ne_zero i)))]
        exact p x i fun j hj => hx _ (by simpa using hj)

open scoped Classical
lemma independent (b : Edge D → ℂ) (hb : ∀ e, ‖b e‖ = 1) (f : X D → Spin)
    (hf : ∀ x, ip (f x) (f x) = 1) :
    certificate (gate b) (tens f) close (fun e => corr (tens f) (l e) (r e)) := by
  refine ⟨fun _ => norm_nonneg _,?_⟩
  intro k w
  obtain ⟨c,g,nc,hg,u,_,p⟩ := track b hb f hf k w
  have eq (e : Edge D) : corr (tens f) (l e) (r e) =
      ∏ x, ‖ip (f x) (spinAct e x (f x))‖ := by
    have z := congrArg (fun v => ‖⟪tens f,v⟫_ℂ‖) (gateTens b e f)
    change ‖⟪_, b e • P (l e) (P (r e) (tens f))⟫_ℂ‖ = _ at z
    simpa only [inner_smul_right,norm_mul,hb,one_mul,tensorDot,norm_prod,corr,moveP] using z
  rw [u,inner_smul_right,norm_mul,nc,one_mul,tensorDot,norm_prod,weight]
  let val := fun i x => if lonely close w i then ‖ip (f x) (spinAct (w i) x (f x))‖ else 1
  have e (i) : (if lonely close w i then corr (tens f) (l (w i)) (r (w i)) else 1) =
      ∏ x, val i x := by
    by_cases h : lonely close w i <;> simp [val,h,eq]
  simp_rw [e]
  rw [prod_comm]
  refine prod_le_prod₀ (fun _ _ => norm_nonneg _) ?_
  intro x _
  by_cases h : ∃ i, lonely close w i ∧ x ∈ touch (w i)
  · obtain ⟨i,hi,hx⟩ := h
    have a (j) (n : j ≠ i) : x ∉ touch (w j) := fun m => hi j n (adjacent _ _ _ hx m)
    rw [prod_eq_single i,p x i a]
    · simp [val,hi]
    · intro j _ ne
      simp [val,off _ _ (a j ne),hf]
    · simp
  · push Not at h
    have t (j) : val j x = 1 := by
      by_cases y : lonely close w j
      · simp [val,off _ _ (h j y),hf]
      · simp [val,y]
    simpa only [t,prod_const_one] using (show ‖ip (f x) (g x)‖ ≤ ∏ j, val j x by
      simp only [t,prod_const_one]; exact spinCS _ _ (hf x) (hg x))
end Cube.Both
