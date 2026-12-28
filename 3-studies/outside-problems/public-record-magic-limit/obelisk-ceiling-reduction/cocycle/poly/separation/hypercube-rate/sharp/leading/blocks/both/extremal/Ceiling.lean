import Walk
open Finset Filter Topology
open scoped InnerProductSpace
noncomputable section
namespace Cube.Walk
variable {D : Type} [DecidableEq D] [Fintype D]

theorem rotationBound (u : Ket D) (hu : ‖u‖ = 1) (c t : ℝ) (h : c^2+t^2=1) :
    c^(Fintype.card D-1)*t * (∑ i, profile u i) ≤ Fintype.card (X D) := by
  let L := fun x => T (false,x) u
  let R := fun x => T (true,x) u
  let w := fun i x => if 0 ≤ ⟪L x,R (flip x i)⟫_ℝ then t else -t
  have supp (x y : X D) (ne : ¬inc x y) : ⟪L x,R y⟫_ℝ = 0 :=
    abs_eq_zero.mp (by rw [show |⟪L x,R y⟫_ℝ| = _ from cross x y u,ite_eq_right ne])
  have w1 (i : D) (x : X D) : c^2+(w i x)^2=1 := by
    unfold w; split <;> simpa using h
  obtain ⟨A,B,n,_,_,q⟩ := sweep L R supp c w w1 univ
  have wn (i : D) (x : X D) :
      w i x * ⟪L x,R (flip x i)⟫_ℝ = t*corr u (false,x) (true,flip x i) := by
    have ne : inc x (flip x i) := ⟨i,rfl⟩
    have k : |⟪L x,R (flip x i)⟫_ℝ| = _ := cross x (flip x i) u
    rw [ite_eq_left ne] at k
    rw [← k]
    unfold w
    split_ifs with z
    · rw [abs_of_nonneg z]
    · rw [abs_of_neg (not_le.mp z),neg_mul,mul_neg]
  have y : ∑ x, ⟪L x,A x⟫_ℝ = c^(Fintype.card D-1)*t * (∑ i, profile u i) := by
    simp_rw [q,card_univ,wn,← mul_sum]
    rw [sum_comm]
    simp [profile,mul_assoc]
  have l : ∑ x, ‖L x‖^2 = (Fintype.card (X D) : ℝ) := by simp [L,normT,hu]
  have r : ∑ x, ‖R x‖^2 = (Fintype.card (X D) : ℝ) := by simp [R,normT,hu]
  have p : 0 ≤ ∑ x, ‖L x-A x‖^2 := by positivity
  simp only [norm_sub_sq_real,sum_sub_distrib,sum_add_distrib,← mul_sum] at p
  rw [sum_add_distrib] at n
  have b : 0 ≤ ∑ x, ‖B x‖^2 := by positivity
  linarith only [y,l,r,n,p,b]

theorem uniformWalk (n : ℕ) : productValue n * (root n * uniform n) ≤ 1 := by
  have hr : 0 < root n := by unfold root; positivity
  have hp : 0 < productValue n := by
    cases n with
    | zero => simp [productValue]
    | succ n =>
      unfold productValue
      have z : 0 < 1-1/((↑(n+1:ℕ):ℝ)+1) := by
        rw [sub_pos,div_lt_iff₀ (by positivity)]
        push_cast
        linarith
      positivity
  rw [← le_div_iff₀' hp,← le_div_iff₀' hr]
  obtain ⟨u,_,hu,_⟩ := axes (D := Dim n)
  refine csSup_le ⟨_,u,hu,rfl⟩ ?_
  rintro _ ⟨v,hv,rfl⟩
  have a : 0 ≤ 1-1/((n:ℝ)+1) := sub_nonneg.mpr ((div_le_iff₀ (by positivity)).mpr (by linarith))
  have b : root n ^ 2 = (n:ℝ)+1 := by rw [root,Real.sq_sqrt (by positivity)]; simp [Dim]
  have h : Real.sqrt (1-1/((n:ℝ)+1)) ^ 2 + (1/root n)^2 = 1 := by
    rw [Real.sq_sqrt a,div_pow,b,one_pow];ring
  have p := rotationBound v hv _ _ h
  have c : (Fintype.card (Dim n):ℝ) = root n ^ 2 := by rw [b];simp [Dim]
  have d : Fintype.card (Dim n) - 1 = n := by simp [Dim]
  rw [d] at p
  change productValue n * (1/root n) * (∑ i, profile v i) ≤ _ at p
  rw [payoffEdges,c]
  field_simp at p ⊢
  linarith only [p]

theorem optimizedWalk (n : ℕ) : productValue n * (root n * signedG (Dim n)) ≤ 1 := by
  rw [signedTransfer]
  have a : 0 ≤ productValue n := by unfold productValue; positivity
  exact le_trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (finiteComparison n).2.1 (by unfold root; positivity)) a)
    (uniformWalk n)

theorem eventualWalk (a : ℝ) (ha : benchmark⁻¹ < a) :
    ∀ᶠ n in atTop, root n * signedG (Dim n) < a := by
  have p : 0 < benchmark := by unfold benchmark; positivity
  have h : Tendsto productValue atTop (𝓝 benchmark) := productLimit
  filter_upwards [(h.inv₀ p.ne').eventually (gt_mem_nhds ha),
    h.eventually (lt_mem_nhds p)] with n l pos
  exact lt_of_le_of_lt (by rw [← one_div,le_div_iff₀' pos]; exact optimizedWalk n) l
end Cube.Walk
