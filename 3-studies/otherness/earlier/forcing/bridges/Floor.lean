import Minimum

/-! Sensitivity to the single extra assumption that the empty response
is a global lower bound. This is a hypothesis on a reading. -/
namespace Forcing.Reconstruction.Copies.Floor
noncomputable section
open General

def Test (T : Bag → Bag) : Prop :=
  ∃ w : Bag → ℝ, Once T Local.label w ∧ (∀ v, w 0 ≤ w v) ∧ w Local.probe ≠ w 0

variable {T : Bag → Bag} {z v : Bag} {w : Bag → ℝ}

private theorem zero {T : Bag → Bag} (h : Equivariant T) : T 0 = 0 := by
  have g := h.add 0 0
  rw [zero_add] at g
  exact add_left_cancel (g.symm.trans (add_zero _).symm)

private theorem negT (h : Equivariant T) (a : Bag) : T (-a) = -T a := by
  have g := h.add (-a) a
  rw [neg_add_cancel,zero h] at g
  exact eq_neg_of_add_eq_zero_left g.symm

private theorem dark (h : Equivariant T) (g : Local.Fits T z w) : w z = w 0 := by
  have d := g 0 0
  rw [zero h,add_zero,sub_zero,add_zero] at d
  linarith only [d]

private theorem shift (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) :
    w (z+T v) = 2*w v - w 0 := by
  have d := g v 0
  rw [zero h,add_zero,sub_zero,add_zero,dark h g] at d
  linarith

private theorem pool (h : Equivariant T) (g : Local.Fits T z w) (a b : Bag) :
    w (a+b) + w (a-b) = 2*w a + 2*w b - 2*w 0 := by
  rw [g,shift h g,shift h g]; ring

private theorem even (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) : w (-v) = w v := by
  have e := pool h g 0 v
  rw [zero_add,zero_sub] at e
  linarith

private theorem double (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) :
    w (T v) - w 0 = 2*(w v - w 0) := by
  have d := pool h g z (T v)
  rw [sub_eq_add_neg,← negT h v,shift h g,shift h g,even h g,dark h g] at d
  linarith

private theorem quadratic (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) (m : ℤ) :
    w (m • v) - w 0 = (m:ℝ)^2 * (w v - w 0) := by
  have balance (x y) : w (x+y)+w (x-y) = w (T x) + w (T y) := by
    linarith only [pool h g x y,double h g x,double h g y]
  let B (a b : Bag) := w (a+b)-w a-w b+w 0
  have symm (a b : Bag) : B a b = B b a := by
    unfold B; rw [add_comm a b]; ring
  have linear (a b : Bag) : B (m • a) b = (m:ℝ)*B a b := by
    let F : Bag →+ ℝ := ⟨⟨fun x => B x b,by simp [B]⟩,
      fun x y => balance_bilinear (zero h) balance x y b⟩
    change F (m • a) = (m:ℝ)*F a
    simpa only [zsmul_eq_mul] using map_zsmul F m a
  have diagonal (a : Bag) : B a a = 2*(w a - w 0) := by
    have k := pool h g a a
    rw [sub_self] at k
    unfold B; linarith only [k]
  have q := diagonal (m • v)
  rw [linear,symm v,linear,diagonal] at q
  linarith only [q]


/-- Any visible probe must be sent outside its own integer multiples. -/
theorem diagonal_value (h : Equivariant T) (g : Local.Fits T z w)
    (live : w v ≠ w 0) (m : ℤ) : w (T v) ≠ w (m • v) := by
  intro e
  have u := double h g v
  rw [e,quadratic h g] at u
  have sq : (m:ℝ)^2 = 2 := mul_right_cancel₀ (sub_ne_zero.mpr live) u
  have odd : m^2 = 2 := by exact_mod_cast sq
  have b : m = 0 ∨ m = 1 ∨ m = -1 := by
    have l : -2 < m := by by_contra! j; nlinarith
    have r : m < 2 := by by_contra! j; nlinarith
    omega
  rcases b with rfl | rfl | rfl <;> norm_num at odd

private theorem low (h : Equivariant T) (g : Local.Fits T z w)
    (fl : ∀ x, w 0 ≤ w x) (n : w v = w 0) (x : Bag) : w x ≤ w (x+v) := by
  have line (m : ℕ) :
      w (x+m • v) = w x + (m : ℝ) * (w (x+v) - w x) := by
    have pair (r : ℕ) :
        w (x+r • v) = w x + (r:ℝ) * (w (x+v) - w x) ∧
        w (x+(r+1) • v) = w x + ((r:ℝ)+1) * (w (x+v) - w x) := by
      induction r with
      | zero => simp
      | succ r ih =>
        have p := pool h g (x+(r+1) • v) v
        rw [show x+(r+1) • v-v = x+r • v by rw [succ_nsmul,← add_assoc,add_sub_cancel_right]] at p
        constructor
        · simpa using ih.2
        · rw [succ_nsmul,← add_assoc]
          push_cast
          linarith only [p,n,ih.1,ih.2]
    exact (pair m).1
  by_contra! dec
  obtain ⟨m,gt⟩ := exists_nat_gt ((w x - w 0)/(w x - w (x+v)))
  have b := (div_lt_iff₀ (sub_pos.mpr dec)).mp gt
  linarith only [line m,fl (x+m • v),b]

theorem invisible (h : Equivariant T) (g : Local.Fits T z w)
    (fl : ∀ x, w 0 ≤ w x) (n : w v = w 0) (x : Bag) : w (x+v) = w x := by
  have r := low h g fl ((even h g v).trans n) (x+v)
  rw [add_neg_cancel_right] at r
  exact le_antisymm r (low h g fl n x)

private theorem singular (h : Equivariant T) {p q e f : ℤ}
    (a : T isMark = ![p,0,f,f]) (b : T isntMark = ![0,p,f,-f])
    (c : T bothMark = ![e,e,q,0]) (d : T neitherMark = ![e,-e,0,q])
    (ef : e*f = 0) (x : Bag) : T (T x - q • x) = p • (T x - q • x) := by
  let F : Bag →+ Bag := AddMonoidHom.mk' T h.add
  have row (v : Bag) : F v =
      ![p*v 0+e*(v 2+v 3),p*v 1+e*(v 2-v 3),q*v 2+f*(v 0+v 1),q*v 3+f*(v 0-v 1)] := by
    have dec : v = v 0 • isMark + v 1 • isntMark + v 2 • bothMark + v 3 • neitherMark := by
      funext i; fin_cases i <;> simp [isMark,isntMark,bothMark,neitherMark]
    conv_lhs => rw [dec,map_add,map_add,map_add,map_zsmul,map_zsmul,map_zsmul,map_zsmul]
    change v 0 • T isMark + v 1 • T isntMark + v 2 • T bothMark + v 3 • T neitherMark = _
    rw [a,b,c,d]
    funext i; fin_cases i <;> simp <;> ring
  change F (F x - q • x) = p • (F x - q • x)
  rw [map_sub,map_zsmul,row (F x),row x]
  funext i
  simp only [Pi.sub_apply,Pi.smul_apply]
  fin_cases i <;> simp
  · linear_combination 2*x 0*ef
  · linear_combination 2*x 1*ef
  · linear_combination 2*x 2*ef
  · linear_combination 2*x 3*ef

theorem support (h : Equivariant T) (test : Test T) : SupportLE H T := by
  obtain ⟨p,q,e,f,u,v',r,s⟩ := columns h
  obtain ⟨w,law,fl,live⟩ := test
  have g := (transfer h).mp law
  have both : e*f ≠ 0 := by
    intro k
    have eigen := singular h u v' r s k Local.probe
    have n : w (T Local.probe - q • Local.probe) = w 0 := by
      by_contra ne
      exact diagonal h g ne p eigen
    have t := invisible h g fl n (q • Local.probe)
    rw [add_sub_cancel] at t
    exact diagonal_value h g live q t
  have ne := left_ne_zero_of_mul both
  have nf := right_ne_zero_of_mul both
  intro d named i
  rcases named with rfl | rfl | rfl | rfl
  · rw [u]; fin_cases i <;> simp [H,isMark,nf]
  · rw [v']; fin_cases i <;> simp [H,isntMark,nf]
  · rw [r]; fin_cases i <;> simp [H,bothMark,ne]
  · rw [s]; fin_cases i <;> simp [H,neitherMark,ne]

theorem sign_test (s : T = H ∨ T = -H) : Test T := by
  let w (v : Bag) := (count Local.label v : ℝ)
  have g : Law Local.label w := by
    intro a b
    simp only [w,← Int.cast_add,count_law]
  refine ⟨w,(only_readings (minimum.mpr s)).mpr g,?_,?_⟩
  · intro a
    simp only [w,count_zero,Int.cast_zero]
    exact_mod_cast count_nonneg Local.label a
  · exact fun e => (show count Local.label Local.probe ≠ count Local.label 0 by decide)
      (Int.cast_injective (α := ℝ) e)

theorem least_one :
    (Equivariant T ∧ Test T ∧ ∀ U, Equivariant U → Test U → SupportLE T U) ↔
      T = H ∨ T = -H := by
  constructor
  · rintro ⟨h,⟨w,g,_,n⟩,least⟩
    have le := least H (signs_work (.inl rfl)).1 (sign_test (.inl rfl))
    exact (Local.select_rule (local_of_le h le)).mp ⟨w,(transfer h).mp g,n⟩
  · intro s
    exact ⟨(signs_work s).1,sign_test s,fun _ g t d n i v' =>
      support g t d n i (signs_le s d n i v')⟩

end
end Forcing.Reconstruction.Copies.Floor
#print axioms Forcing.Reconstruction.Copies.Floor.invisible
#print axioms Forcing.Reconstruction.Copies.Floor.support
#print axioms Forcing.Reconstruction.Copies.Floor.least_one
