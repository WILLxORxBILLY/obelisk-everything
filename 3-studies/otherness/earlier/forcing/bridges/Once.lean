import Names

/-! A single occurrence of the label. No containment or invertibility
hypothesis on the endomorphism, only a scalar square (zero is allowed). -/
namespace Forcing.Reconstruction.Copies
noncomputable section

def Once {A : Type*} [AddCommGroup A] (T : A → A) (z : A) (w : A → ℝ) : Prop :=
  ∀ a b, w (a+b) + w (a-b) = w (z + T a) + w (T b)

section
variable {A : Type*} [AddCommGroup A] {T : A → A} {z : A} {w : A → ℝ}
   (addT : ∀ x y, T (x+y) = T x + T y)

include addT
private theorem zeroT : T 0 = 0 := by
  have r := addT 0 0
  rw [zero_add] at r
  exact add_left_cancel (r.symm.trans (add_zero _).symm)

private theorem negT (x : A) : T (-x) = -T x := by
  have r := addT (-x) x
  rw [neg_add_cancel,zeroT addT] at r
  exact eq_neg_of_add_eq_zero_left r.symm

theorem symmetry_image (h : Once T z w)
    (sufficesImage : (∀ v, w (T v) = w 0) ∨ (∃ m : ℤ, m ≠ 0 ∧ ∀ v, ∃ u, T u = m • v)) :
    ∀ v, w (-v) = w v := by
  have dark : w z = w 0 := by
    have u := h 0 0
    rw [zeroT addT,add_zero,sub_zero,add_zero] at u
    linarith
  have right (v : A) : w (T v) = w v + w (-v) - w 0 := by
    have u := h 0 v
    rw [zeroT addT,zero_add,zero_sub,add_zero,dark] at u
    linarith
  have left (v : A) : w (z + T v) = 2*w v - w 0 := by
    have u := h v 0
    rw [zeroT addT,add_zero,sub_zero] at u
    linarith
  have same (v : A) : w (-(T v)) = w (T v) := by
    rw [← negT addT,right,neg_neg,right]; ring
  let d (v : A) := w v - w (-v)
  have j (a b : A) : d (a+b) + d (a-b) = 2*d a := by
    have p := h a b
    have q := h (-a) (-b)
    rw [left] at p
    rw [left,negT addT,same,← neg_add,neg_sub_neg,← neg_sub] at q
    unfold d; linarith
  have line (a b : A) : d (a+b) = d a + d b := by
    have t := j b a
    rw [add_comm b a,← neg_sub] at t
    have odd : d (-(a-b)) = -d (a-b) := by simp only [d,neg_neg]; ring
    rw [odd] at t
    linarith only [t,j a b]
  rcases sufficesImage with zero | ⟨m,m0,sq⟩
  · have odd (v : A) : d v = 2*(w v - w 0) := by
      unfold d; linarith only [zero v,right v]
    intro v
    have t := line z (T v)
    rw [odd,odd,odd,dark,left,zero] at t
    linarith only [t,zero v,right v]
  · let f : A →+ ℝ := ⟨⟨d,by simp [d]⟩,line⟩
    intro v
    obtain ⟨u,e⟩ := sq v
    have t : (m:ℝ)*d v = d (T u) := by
      rw [e]
      change (m:ℝ) * f v = f (m • v)
      simpa only [zsmul_eq_mul] using (map_zsmul f m v).symm
    have r : d (T u) = 0 := sub_eq_zero.mpr (same u).symm
    exact (sub_eq_zero.mp ((mul_eq_zero.mp (t.trans r)).resolve_left (by exact_mod_cast m0))).symm

theorem iff_given_even (symm : Once T z w → ∀ v, w (-v) = w v) :
    Once T z w ↔ ∀ a b, w (a+b) + w (a-b) = w (z + T a) + w (z + T b) := by
  constructor
  · intro h a b
    have e := h 0 b
    have f := h b 0
    have d := h 0 0
    simp only [zeroT addT,add_zero,sub_zero,zero_add,zero_sub,symm h] at e f d
    linarith only [e,f,d,h a b]
  · intro h
    have d := h 0 0
    rw [zeroT addT,add_zero,sub_zero,add_zero] at d
    have g (v : A) : w (z+T v) = 2*w v - w 0 := by
      have p := h v 0
      rw [zeroT addT,add_zero,sub_zero,add_zero] at p
      linarith
    have ev (v : A) : w (-v) = w v := by
      have p := h 0 v
      rw [zero_add,zero_sub,g,g] at p
      linarith
    intro a b
    have t := h z (T b)
    rw [sub_eq_add_neg,← negT addT b,g,g,g,g,ev b] at t
    linarith only [d,t,h a b,g b]

theorem once_iff (squareT : ∃ m : ℤ, ∀ v, T (T v) = m • v) :
    Once T z w ↔ ∀ a b, w (a+b) + w (a-b) = w (z + T a) + w (z + T b) := by
  apply iff_given_even addT
  intro h
  apply symmetry_image addT h
  obtain ⟨m,t⟩ := squareT
  by_cases e : m = 0
  · left
    intro v
    have d := h 0 0
    have a := h 0 (T v)
    have b := h 0 v
    have c := h 0 (-v)
    rw [negT addT v] at c
    simp only [zeroT addT,zero_add,add_zero,zero_sub,t,e,zero_smul,neg_zero,neg_neg] at d a b c
    have n : w (-(T v)) = w (T v) := by linarith only [b,c]
    linarith only [a,n,d]
  · exact .inr ⟨m,e,fun v => ⟨T v,t v⟩⟩

end

theorem H_add (a b : Bag) : H (a+b) = H a + H b := by
  funext i; fin_cases i <;> simp [H] <;> ring

theorem one_label {z : Bag} {w : Bag → ℝ} : Once H z w ↔ Law z w := by
  refine once_iff H_add ⟨-2, fun v => ?_⟩
  rw [square,neg_smul, two_smul]

theorem reduced {z : Bag} (nz : z ≠ 0) {w : Bag → ℝ} :
    Once H z w ↔ ∃ c : ℝ, ∀ v, w v - w 0 = c * ‖amplitude (antipode (realize z)) v‖^2 :=
  one_label.trans (key nz)

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.once_iff
#print axioms Forcing.Reconstruction.Copies.reduced
