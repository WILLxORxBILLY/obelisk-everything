module

public import Mathlib.Tactic.FinCases
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Analysis.InnerProductSpace.Continuous

/-! Transition mass for two orthonormal frames and a Clifford family. -/

@[expose] public section

/- Spin -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
structure Letters (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] (l : ℕ) where
  g : Fin l → H →L[ℂ] H
  adj : ∀ i x y, ⟪g i x,y⟫_ℂ = ⟪x,g i y⟫_ℂ
  car : ∀ i j x, g i (g j x) + g j (g i x) = if i = j then (2:ℂ) • x else 0

def Frame (E : Fin r → H) := ∀ a c, ⟪E a,E c⟫_ℂ = if a = c then 1 else 0

lemma Frame.unit {E : Fin r → H} (he : Frame E) (a) : ‖E a‖ = 1 := by
  have h := congrArg Complex.re (he a a)
  simp [inner_self_eq_norm_sq_to_K, sq] at h
  nlinarith [norm_nonneg (E a)]

namespace Letters
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)
def X (x y : H) (i : Fin l) := ⟪x,G.g i y⟫_ℂ
def T (x y : H) : ℝ := ∑ i, Complex.normSq (G.X x y i)
def row (F : Fin s → H) (x : H) := ∑ b, G.T x (F b)
def S := ∑ a, G.row F (E a)
def act (F : Fin s → H) (x : H) := ∑ b, ∑ i, conj (G.X x (F b) i) • G.g i (F b)
def spin (z : Fin l → ℂ) (x : H) := ∑ i, conj (z i) • G.g i x

lemma flip (x y : H) (i) : G.X y x i = conj (G.X x y i) := by
  rw [X,X, inner_conj_symm,G.adj]
lemma sym (x y : H) : G.T y x = G.T x y := by
  unfold T
  refine sum_congr rfl fun i _ => ?_
  rw [G.flip x y, Complex.normSq_conj]
lemma swap : G.S F E = G.S E F := by
  unfold S row
  rw [sum_comm]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => G.sym _ _
lemma weak (i j) (x y : H) :
    ⟪G.g i x,G.g j y⟫_ℂ + ⟪G.g j x,G.g i y⟫_ℂ =
    if i = j then 2 * ⟪x,y⟫_ℂ else 0 := by
  rw [G.adj,G.adj,← inner_add_right,G.car]
  split <;> simp [inner_smul_right]

lemma spin_eq (z : Fin l → ℂ) (x : H) :
    (↑(‖G.spin z x‖ ^ 2) : ℂ) =
      ∑ i, ∑ j, z i * conj (z j) * ⟪G.g i x,G.g j x⟫_ℂ := by
  trans ⟪G.spin z x,G.spin z x⟫_ℂ
  · rw [Complex.ofReal_pow]
    exact (inner_self_eq_norm_sq_to_K (𝕜 := ℂ) (G.spin z x)).symm
  simp only [spin,sum_inner,inner_sum,inner_smul_left,inner_smul_right,starRingEnd_self_apply,
    mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

lemma spin_le (z : Fin l → ℂ) (x : H) (hx : ‖x‖ = 1) :
    ‖G.spin z x‖^2 ≤ 2 * ∑ i, Complex.normSq (z i) := by
  have h : (↑(‖G.spin z x‖^2 + ‖G.spin (fun i => conj (z i)) x‖^2) : ℂ) =
      ↑(2 * ∑ i, Complex.normSq (z i) : ℝ) := by
    rw [Complex.ofReal_add,G.spin_eq,G.spin_eq, sum_comm (f := fun i j =>
      conj (z i) * conj (conj (z j)) * ⟪G.g i x,G.g j x⟫_ℂ), ← sum_add_distrib]
    simp only [Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.ofReal_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_add_distrib]
    have k (j) : z i * conj (z j) * ⟪G.g i x,G.g j x⟫_ℂ +
        conj (z j) * conj (conj (z i)) * ⟪G.g j x,G.g i x⟫_ℂ =
        if i = j then 2 * (Complex.normSq (z i) : ℂ) else 0 := by
      rw [starRingEnd_self_apply,mul_comm (conj (z j)) (z i), ← mul_add,G.weak]
      split
      · subst j
        rw [Complex.mul_conj, inner_self_eq_norm_sq_to_K,hx]
        simp [mul_comm]
      · simp
    simp_rw [k]
    simp
  linarith [Complex.ofReal_injective h, sq_nonneg ‖G.spin (fun i => conj (z i)) x‖]

lemma entry (x y : H) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    0 ≤ G.T x y ∧ G.T x y ≤ 2 := by
  have h : ⟪x,G.spin (G.X x y) y⟫_ℂ = ↑(G.T x y) := by
    simp only [spin,inner_sum,inner_smul_right,T,Complex.ofReal_sum]
    exact sum_congr rfl fun i _ => by rw [mul_comm]; exact Complex.mul_conj _
  have h1 := norm_inner_le_norm (𝕜 := ℂ) x (G.spin (G.X x y) y)
  rw [hx,one_mul,h,Complex.norm_real,Real.norm_eq_abs] at h1
  have h2 : 0 ≤ G.T x y := sum_nonneg fun _ _ => Complex.normSq_nonneg _
  rw [abs_of_nonneg h2] at h1
  have h3 : ‖G.spin (G.X x y) y‖^2 ≤ 2 * G.T x y := G.spin_le _ _ hy
  exact ⟨h2,by nlinarith⟩

lemma easy (he : Frame E) (hf : Frame F) : G.S E F ≤ 2 * r * s := by
  calc
    _ ≤ ∑ _a : Fin r, ∑ _b : Fin s, (2:ℝ) :=
      sum_le_sum fun a _ => sum_le_sum fun b _ => (G.entry _ _ (he.unit a) (hf.unit b)).2
    _ = _ := by simp; ring

end Letters
end RH
end

/- Scalar -/
open Finset
namespace RH
noncomputable section
variable {r s : ℕ}
def var (m : Fin r → ℝ) (a : ℝ) := ∑ i, (m i - a)^2
def moment (m : Fin r → ℝ) := ∑ i, (m i)^2
def cubic (T : Fin r → Fin s → ℝ) (m : Fin r → ℝ) (n : Fin s → ℝ) :=
  ∑ i, ∑ j, m i * T i j * n j
lemma variance (m : Fin r → ℝ) {a S : ℝ} (h : ∑ i, m i = S) (u : a * r = S) :
    moment m = var m a + a * S := by
  unfold var moment
  simp only [sub_sq,sum_sub_distrib,sum_add_distrib,← sum_mul,← mul_sum,h,
    sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  linear_combination -a * u

lemma scalar (T : Fin r → Fin s → ℝ) (m : Fin r → ℝ) (n : Fin s → ℝ) (a b S : ℝ)
    (hT : ∀ i j, 0 ≤ T i j ∧ T i j ≤ 2)
    (hm : ∀ i, ∑ j, T i j = m i) (hn : ∀ j, ∑ i, T i j = n j)
    (mx : ∑ i, m i = S) (ny : ∑ j, n j = S)
    (hr : 0 < (r:ℝ)) (hs : 0 < (s:ℝ)) (u : a * r = S) (v : b * s = S)
    (h : 0 ≤ 2*S^2 + 2*moment m + 2*moment n - 2*cubic T m n + r*var m a + s*var n b) :
    S ≤ (r:ℝ)*s + r + s := by
  have point (i j) :
      2*b*(m i*T i j) + 2*a*(n j*T i j) - 2*a*b*T i j +
      2 * (m i - a) * (n j - b) - r/s * (m i-a)^2 - s/r * (n j-b)^2
      ≤ 2 * (m i * T i j * n j) := by
    obtain ⟨p,q⟩ := hT i j
    field_simp
    linarith only [mul_nonneg p (sq_nonneg ((r:ℝ)*(m i-a)+s*(n j-b))),
      mul_nonneg (sub_nonneg.mpr q) (sq_nonneg ((r:ℝ)*(m i-a)-s*(n j-b)))]
  have center : ∑ j, (n j-b) = 0 := by
    rw [sum_sub_distrib,ny,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,← v,mul_comm,sub_self]
  have z := sum_le_sum (s := univ) fun i _ => sum_le_sum (s := univ) fun j _ => point i j
  have pm : (∑ i, ∑ j, m i * T i j) = moment m := by simp only [← mul_sum,hm,sq,moment]
  have pn : (∑ i, ∑ j, n j * T i j) = moment n := by
    rw [sum_comm]
    simp only [← mul_sum,hn,sq,moment]
  have row2 : (∑ i, ∑ j, m i * T i j * n j) = cubic T m n := rfl
  have cen : (∑ i, ∑ j, 2 * (m i - a) * (n j-b)) = 0 := by simp [← mul_sum, center]
  simp only [sum_sub_distrib,sum_add_distrib] at z
  rw [cen] at z
  have simp1 (c : ℝ) (f : Fin r → Fin s → ℝ) :
      (∑ i, ∑ j, c*f i j) = c*(∑ i, ∑ j, f i j) := by simp only [mul_sum]
  simp only [simp1] at z
  have dx : (∑ i, ∑ _j : Fin s, (m i - a)^2) = s * var m a := by
    simp [var,mul_sum]
  have dy : (∑ _i : Fin r, ∑ j, (n j - b)^2) = r * var n b := by
    simp [var]
  have total : ∑ i, ∑ j, T i j = S := by simp only [hm,mx]
  rw [pm,pn,total,dx,dy,← mul_assoc,div_mul_cancel₀ _ hs.ne',
    ← mul_assoc,div_mul_cancel₀ _ hr.ne',row2] at z
  rw [variance m mx u,variance n ny v] at z h
  by_contra! he
  have hS : 0 < S := by nlinarith
  have ha : (s:ℝ) + 1 < a := lt_of_mul_lt_mul_right (by linarith : ((s:ℝ)+1)*r < a*r) hr.le
  have hb : (r:ℝ) + 1 < b := lt_of_mul_lt_mul_right (by linarith : ((r:ℝ)+1)*s < b*s) hs.le
  have neg : S+a+b < a*b := by
    apply lt_of_mul_lt_mul_right _ (mul_pos hr hs).le
    have eq : (a*b - (S+a+b)) * (r*s) = S*(S-(r*s+r+s)) := by
      linear_combination (b*s-s)*u + (S-r)*v
    nlinarith only [eq,mul_pos hS (sub_pos.mpr he)]
  have vx : 0 ≤ var m a := sum_nonneg fun _ _ => sq_nonneg _
  have vy : 0 ≤ var n b := sum_nonneg fun _ _ => sq_nonneg _
  linarith only [z,h,mul_lt_mul_of_pos_right neg hS, mul_le_mul_of_nonneg_right ha.le vy,
    mul_le_mul_of_nonneg_right hb.le vx]
end
end RH

/- Skew -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

def Eigen := ∀ a, G.act F (E a) = (G.row F (E a) : ℂ) • E a
def B (x : H) := ∑ c, ∑ b, ‖G.spin (G.X (E c) (F b)) x‖^2
def V (i j : Fin l) := ∑ a, ∑ b, G.X (E a) (F b) i * conj (G.X (E a) (F b) j)
def U (i j : Fin l) := ∑ a, (G.row F (E a) : ℂ) * ⟪G.g i (E a),G.g j (E a)⟫_ℂ

lemma comm (i j k) (x y : H) :
    ⟪G.g i x,G.g j (G.g k y)⟫_ℂ - ⟪G.g i (G.g k x),G.g j y⟫_ℂ =
    (if j=k then 2*G.X x y i else 0) - (if i=k then 2*G.X x y j else 0) := by
  have e := G.weak j k (G.g i x) y
  have f := G.weak i k x (G.g j y)
  unfold X
  simp only [G.adj]
  simp only [G.adj] at e f
  linear_combination e - f

lemma skew (h : G.Eigen E F) (k : G.Eigen F E) (i j) :
    G.U E F i j - G.U F E i j = 2 * (G.V E F i j - conj (G.V E F i j)) := by
  have left : G.U E F i j = ∑ a, ⟪G.g i (E a),G.g j (G.act F (E a))⟫_ℂ := by
    simp only [U,h _,map_smul,inner_smul_right]
  have right : G.U F E i j = ∑ b, ⟪G.g i (G.act E (F b)),G.g j (F b)⟫_ℂ := by
    simp only [U,k _,map_smul,inner_smul_left,Complex.conj_ofReal]
  rw [left,right]
  simp only [act,map_sum,map_smul,sum_inner,inner_sum,inner_smul_left,inner_smul_right,
    starRingEnd_self_apply]
  conv_lhs => rhs; rw [sum_comm]
  simp only [V,map_sum,mul_sum,← sum_sub_distrib]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  have step (p) := congrArg (fun z => conj (G.X (E a) (F b) p)*z) (G.comm i j p (E a) (F b))
  simp only [mul_sub, mul_ite, mul_zero] at step
  simp_rw [G.flip (E a) (F b), step]
  rw [sum_sub_distrib]
  simp [mul_sub]
  ring

lemma Bexp (x : H) : (G.B E F x : ℂ) =
    ∑ i, ∑ j, G.V E F i j * ⟪G.g i x,G.g j x⟫_ℂ := by
  simp only [B,Complex.ofReal_sum,G.spin_eq,V,sum_mul]
  conv_lhs =>
    arg 2; ext a; rw [sum_comm]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  conv_lhs =>
    arg 2; ext a; rw [sum_comm]
  rw [sum_comm]

lemma weighted : (↑(∑ a, G.row F (E a) * G.B E F (E a)) : ℂ) =
    ∑ i, ∑ j, G.V E F i j * G.U E F i j := by
  simp only [Complex.ofReal_sum,Complex.ofReal_mul,G.Bexp,U,mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_left_comm _ _ _

lemma both (h : G.Eigen E F) (k : G.Eigen F E) (hf : Frame F) :
    (∑ a, G.row F (E a) * G.B E F (E a)) +
    (∑ b, G.row E (F b) * G.B F E (F b)) ≤ 2 * G.S E F ^ 2 := by
  have flipV (i j) : G.V F E i j = conj (G.V E F i j) := by
    unfold V
    rw [sum_comm]
    simp only [map_sum,map_mul,starRingEnd_self_apply]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by
      rw [G.flip (E a) (F b),G.flip (E a) (F b),starRingEnd_self_apply]
  have diag : (∑ i, G.V E F i i) = (G.S E F : ℂ) := by
    unfold V S row T
    rw [sum_comm]
    simp only [Complex.mul_conj,Complex.ofReal_sum]
    exact sum_congr rfl fun _ _ => sum_comm
  have u (i j) : (G.U F E i j).re = if i=j then G.S E F else 0 := by
    by_cases hij : i=j
    · subst j
      have t (x : H) : ⟪G.g i x,G.g i x⟫_ℂ = ⟪x,x⟫_ℂ := by
        have w := G.weak i i x x
        rw [ite_eq_left rfl] at w
        linear_combination w / 2
      have one (b) : ⟪F b,F b⟫_ℂ = 1 := by rw [hf,ite_eq_left rfl]
      rw [ite_eq_left rfl]
      simp only [U,t,one,mul_one,Complex.re_sum,Complex.ofReal_re]
      exact G.swap E F
    · rw [ite_eq_right hij,U,Complex.re_sum]
      refine sum_eq_zero fun b _ => ?_
      have w := G.weak i j (F b) (F b)
      rw [ite_eq_right hij,← inner_conj_symm (G.g j (F b)) (G.g i (F b))] at w
      have y := congrArg Complex.re w
      simp only [Complex.add_re,Complex.conj_re,Complex.zero_re] at y
      simp [show (⟪G.g i (F b),G.g j (F b)⟫_ℂ).re = 0 by linarith]
  have est (i j) :
      (G.V E F i j * G.U E F i j + G.V F E i j * G.U F E i j).re ≤
      if i=j then 2 * G.S E F * (G.V E F i i).re else 0 := by
    rw [flipV,sub_eq_iff_eq_add.mp (G.skew E F h k i j)]
    simp only [Complex.add_re,Complex.mul_re,Complex.mul_im,Complex.add_im,Complex.sub_re,
      Complex.sub_im,Complex.conj_re,Complex.conj_im,Complex.re_ofNat,Complex.im_ofNat,u]
    split
    · subst j; nlinarith [sq_nonneg (G.V E F i i).im]
    · nlinarith [sq_nonneg (G.V E F i j).im]
  have z := sum_le_sum (s := univ) fun i _ => sum_le_sum (s := univ) fun j _ => est i j
  simp only [Complex.add_re,sum_add_distrib,← Complex.re_sum,← G.weighted,Complex.ofReal_re] at z
  simp only [sum_ite_eq,mem_univ,ite_true,← mul_sum,← Complex.re_sum,diag,Complex.ofReal_re] at z
  linarith
end RH.Letters
end

/- Square -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

def P (a c : Fin r) (b : Fin s) := G.spin (G.X (E a) (F b)) (E c)
lemma cross (he : Frame E) (k : G.Eigen F E) (a : Fin r) (b : Fin s) :
    (∑ c, ⟪G.P E F a c b,G.P E F c a b⟫_ℂ) =
    (↑(2 * G.T (E a) (F b) - G.T (E a) (F b) * G.row E (F b)) : ℂ) := by
  let x := fun c i => G.X (E c) (F b) i
  have red (i) :
      (∑ c, ∑ j, conj (x c j) * ⟪G.g i (E c),G.g j (E a)⟫_ℂ) =
      2 * conj (x a i) - ↑(G.row E (F b)) * conj (x a i) := by
    have u (c j) : conj (x c j) * ⟪G.g i (E c),G.g j (E a)⟫_ℂ =
        (if i=j then 2 * conj (x c j) * (if c=a then 1 else 0) else 0) -
        conj (x c j) * ⟪G.g j (E c),G.g i (E a)⟫_ℂ := by
      rw [eq_sub_iff_add_eq,← mul_add,G.weak,he]
      split <;> ring
    simp_rw [u]
    simp only [sum_sub_distrib,sum_ite_eq,mem_univ,ite_true,mul_ite,mul_one,mul_zero,sum_ite_eq']
    congr 1
    have w := congrArg (fun y => ⟪y,G.g i (E a)⟫_ℂ) (k b)
    simp only [act,sum_inner,inner_smul_left,starRingEnd_self_apply,Complex.conj_ofReal] at w
    simp_rw [G.flip (E _) (F b)] at w
    rw [show ⟪F b,G.g i (E a)⟫_ℂ = conj (x a i) from G.flip _ _ _] at w
    exact w
  unfold P spin
  simp_rw [sum_inner,inner_smul_left,starRingEnd_self_apply,inner_sum,inner_smul_right]
  rw [sum_comm]
  simp only [← mul_sum]
  change ∑ i, x a i * (∑ c, ∑ j, conj (x c j) * ⟪G.g i (E c),G.g j (E a)⟫_ℂ) = _
  simp_rw [red]
  simp only [T,Complex.ofReal_sub,Complex.ofReal_mul,Complex.ofReal_ofNat,Complex.ofReal_sum,
    sum_mul,mul_sum,← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [← Complex.mul_conj]
  unfold x
  ring

lemma pos (x y : H) (a m : ℝ) :
    0 ≤ a^2 * ‖x‖^2 + m^2 * ‖y‖^2 + 2*a*m*(⟪x,y⟫_ℂ).re := by
  have w := sq_nonneg ‖(a:ℂ) • x + (m:ℂ) • y‖
  rw [norm_add_sq (𝕜 := ℂ),inner_smul_left,inner_smul_right,Complex.conj_ofReal] at w
  change 0 ≤ _ + 2 * (↑a * (↑m * ⟪x,y⟫_ℂ) : ℂ).re + _ at w
  simp only [norm_smul,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs,
    Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im] at w
  linarith

lemma side (he : Frame E) (k : G.Eigen F E) (d : ℝ) (hd : 0 < d)
    (hs : d*r = G.S E F) :
    0 ≤ (∑ a, G.row F (E a) * G.B E F (E a)) + 2*moment (fun a => G.row F (E a)) -
    cubic (fun a b => G.T (E a) (F b)) (fun a => G.row F (E a)) (fun b => G.row E (F b)) +
    r * var (fun a => G.row F (E a)) d := by
  let m := fun a => G.row F (E a)
  let n := fun b => G.row E (F b)
  let A := fun a => ∑ c, ∑ b, ‖G.P E F a c b‖^2
  let D := fun a => G.B E F (E a)
  have same : ∑ a, A a = ∑ a, D a := sum_comm
  have pt (a) : 0 ≤ d^2 * (A a - D a) + 2*d*(m a * D a + 2 * m a^2 -
      (∑ b, m a * G.T (E a) (F b) * n b) + r * (m a-d)^2) := by
    have ub : D a ≤ 2 * G.S E F := by
      unfold D B S row
      simp only [mul_sum]
      exact sum_le_sum fun c _ => sum_le_sum fun b _ => G.spin_le _ _ (he.unit a)
    have w := sum_nonneg (s := univ) fun c _ => sum_nonneg (s := univ) fun b _ =>
      pos (G.P E F a c b) (G.P E F c a b) d (m a)
    simp only [sum_add_distrib,← mul_sum] at w
    have cross' : (∑ c, ∑ b, (⟪G.P E F a c b,G.P E F c a b⟫_ℂ).re) =
        2 * m a - ∑ b, G.T (E a) (F b) * n b := by
      rw [sum_comm]
      simp only [← Complex.re_sum,G.cross E F he k,
        Complex.ofReal_re,sum_sub_distrib,← mul_sum]
      rfl
    rw [cross'] at w
    change 0 ≤ d^2 * A a + m a ^ 2 * D a + _ at w
    simp_rw [mul_assoc (m a) (G.T _ _), ← mul_sum]
    rw [← hs] at ub
    linarith only [w, mul_le_mul_of_nonneg_right ub (sq_nonneg (m a - d))]
  have w := sum_nonneg (s := univ) fun a _ => pt a
  simp only [sum_add_distrib,sum_sub_distrib,← mul_sum,same,sub_self,mul_zero,zero_add] at w
  exact nonneg_of_mul_nonneg_right w (by positivity : 0 < 2*d)

theorem stationary (he : Frame E) (hf : Frame F) (h : G.Eigen E F) (k : G.Eigen F E) :
    G.S E F ≤ (r:ℝ)*s+r+s := by
  by_contra! z
  have w := G.easy E F he hf
  have hr : 0 < (r:ℝ) := by nlinarith [Nat.cast_nonneg (α := ℝ) s, Nat.cast_nonneg (α := ℝ) r]
  have hs : 0 < (s:ℝ) := by nlinarith [Nat.cast_nonneg (α := ℝ) s]
  have hp : 0 < G.S E F := by nlinarith
  let a := G.S E F / r
  let b := G.S E F / s
  have u : a*r = G.S E F := div_mul_cancel₀ _ hr.ne'
  have v : b*s = G.S E F := div_mul_cancel₀ _ hs.ne'
  have q := G.side E F he k a (div_pos hp hr) u
  have p := G.side F E hf h b (div_pos hp hs) (v.trans (G.swap E F).symm)
  have eq :
      cubic (fun j i => G.T (F j) (E i)) (fun j => G.row E (F j)) (fun i => G.row F (E i)) =
      cubic (fun i j => G.T (E i) (F j)) (fun i => G.row F (E i)) (fun j => G.row E (F j)) := by
    unfold cubic
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by dsimp only; rw [G.sym (E i) (F j)]; ring
  rw [eq] at p
  apply z.not_ge
  apply scalar (fun i j => G.T (E i) (F j)) (fun i => G.row F (E i)) (fun j => G.row E (F j))
    a b (G.S E F) (fun i j => G.entry _ _ (he.unit i) (hf.unit j)) (fun _ => rfl)
    (fun j => sum_congr rfl fun i _ => G.sym (F j) (E i)) rfl (G.swap E F) hr hs u v
  linarith only [q,p,G.both E F h k hf]

end RH.Letters
end

/- Tweak -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)
def w (z : ℂ) := (Real.sqrt (1 + Complex.normSq z))⁻¹
def rot (x y : H) (z : ℂ) := (w z : ℂ) • (x + z • y)
lemma wp (z : ℂ) : 0 < w z := by
  unfold w
  have := Complex.normSq_nonneg z
  positivity
lemma rot_one (z : ℂ) : w z ^ 2 * (1 + Complex.normSq z) = 1 := by
  have h := Complex.normSq_nonneg z
  rw [w,inv_pow,Real.sq_sqrt (by linarith), inv_mul_cancel₀ (by linarith)]
lemma rot_unit (x y : H) (z : ℂ) (hx : ⟪x,x⟫_ℂ = 1) (hy : ⟪y,y⟫_ℂ = 1) (ho : ⟪x,y⟫_ℂ = 0) :
    ⟪rot x y z,rot x y z⟫_ℂ = 1 := by
  have oh : ⟪y,x⟫_ℂ = 0 := by rw [← inner_conj_symm,ho,map_zero]
  simp only [rot,inner_smul_left,inner_smul_right,Complex.conj_ofReal,inner_add_left,inner_add_right,
    hx,hy,ho,oh,mul_zero,zero_add,add_zero,mul_one]
  have t := congrArg Complex.ofReal (rot_one z)
  simp only [Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_add,
    Complex.ofReal_one,← Complex.mul_conj] at t
  linear_combination t
lemma rot_orth (x y : H) (z : ℂ) (hx : ⟪x,x⟫_ℂ = 1) (hy : ⟪y,y⟫_ℂ = 1) (ho : ⟪x,y⟫_ℂ = 0) :
    ⟪rot x y z,rot y x (-conj z)⟫_ℂ = 0 := by
  have oh : ⟪y,x⟫_ℂ = 0 := by rw [← inner_conj_symm,ho,map_zero]
  simp only [rot,inner_smul_left,inner_smul_right,inner_add_left,inner_add_right,hx,hy,ho,oh]
  ring

lemma ker (x y : H) : ⟪y,G.act F x⟫_ℂ =
    ∑ b, ∑ i, conj (G.X x (F b) i) * G.X y (F b) i := by
  simp only [act,inner_sum,inner_smul_right,X]
lemma adjK (x y : H) : ⟪y,G.act F x⟫_ℂ = conj ⟪x,G.act F y⟫_ℂ := by
  simp only [ker,map_sum,map_mul,starRingEnd_self_apply]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_comm _ _
lemma selfK (x : H) : ⟪x,G.act F x⟫_ℂ = (G.row F x : ℂ) := by
  simp only [ker,row,T,Complex.ofReal_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by rw [mul_comm,Complex.mul_conj]
lemma rotate (x y : H) (z : ℂ) :
    G.row F (rot x y z) = w z ^ 2 * (G.row F x + Complex.normSq z * G.row F y +
      2 * (conj z * ⟪y,G.act F x⟫_ℂ).re) := by
  have lin : G.act F (rot x y z) = (w z : ℂ) • (G.act F x + z • G.act F y) := by
    simp only [act,rot,X,inner_smul_left,inner_add_left,map_mul,map_add,starRingEnd_self_apply,
      add_smul,mul_smul,smul_add,smul_sum,sum_add_distrib]
  apply Complex.ofReal_injective
  rw [← G.selfK,lin]
  simp only [rot,inner_smul_left,inner_add_left,inner_add_right,inner_smul_right,Complex.conj_ofReal,
    G.selfK,Complex.ofReal_mul,Complex.ofReal_add,Complex.ofReal_pow,Complex.ofReal_ofNat]
  have cc := Complex.add_conj (conj z * ⟪y,G.act F x⟫_ℂ)
  rw [Complex.ofReal_mul,Complex.ofReal_ofNat] at cc
  rw [G.adjK F y x,← Complex.mul_conj,← cc]
  simp only [map_mul,starRingEnd_self_apply]
  ring

lemma rotate_T (x y f : H) (z : ℂ) :
    G.T (rot x y z) f + G.T (rot y x (-conj z)) f = G.T x f + G.T y f := by
  let A := fun _ : Fin 1 => f
  have eq (u) : G.T u f = G.row A u := by simp [row,A]
  rw [eq,eq,eq,eq,G.rotate,G.rotate,G.adjK A y x]
  have wr : w (-conj z) = w z := by simp [w]
  rw [wr]
  simp only [Complex.normSq_neg,Complex.normSq_conj,map_neg,starRingEnd_self_apply,
    Complex.mul_re,Complex.conj_re,Complex.conj_im,Complex.neg_re,Complex.neg_im]
  linear_combination (G.row A x + G.row A y) * rot_one z

lemma orth_of_max (x y : H) (h : ∀ z, G.row F (rot x y z) ≤ G.row F x) :
    ⟪y,G.act F x⟫_ℂ = 0 := by
  let q := ⟪y,G.act F x⟫_ℂ
  let d := 1 + G.row F x
  have hm : 0 ≤ G.row F x := sum_nonneg fun _ _ => sum_nonneg fun _ _ => Complex.normSq_nonneg _
  have hn : 0 ≤ G.row F y := sum_nonneg fun _ _ => sum_nonneg fun _ _ => Complex.normSq_nonneg _
  have hd : 0 < d := by unfold d; linarith
  let z := q/(d:ℂ)
  have eq : q = z * d := (div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr hd.ne')).symm
  have t := h z
  rw [G.rotate] at t
  have id : (conj z * ⟪y,G.act F x⟫_ℂ).re = Complex.normSq z * d := by
    change (conj z * q).re = _
    rw [eq,← mul_assoc,mul_comm (conj z) z,Complex.mul_conj,← Complex.ofReal_mul,Complex.ofReal_re]
  rw [id] at t
  have eq' := congrArg (fun u => u * G.row F x) (rot_one z)
  have he := le_of_mul_le_mul_left (t.trans_eq (show G.row F x =
      w z ^ 2 * ((1+Complex.normSq z)*G.row F x) by linarith)) (pow_pos (wp z) 2)
  by_cases hz : z = 0
  · exact eq.trans (by rw [hz,zero_mul])
  have nn := Complex.normSq_pos.mpr hz
  unfold d at he
  nlinarith

end RH.Letters
end

/- Maximal -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

def score := moment (fun i => G.row F (E i)) + moment (fun j => G.row E (F j))
def Best := ∀ (A : Fin r → H), Frame A → G.S A F ≤ G.S E F ∧
    (G.S A F = G.S E F → G.score A F ≤ G.score E F)
def change2 (a c : Fin r) (x y : H) (i : Fin r) := if i=a then x else if i=c then y else E i
lemma one (he : Frame E) (a) : ⟪E a,E a⟫_ℂ = 1 := by rw [he,ite_eq_left rfl]
lemma change_frame (he : Frame E) (a c : Fin r) (x y : H)
    (hx : ⟪x,x⟫_ℂ = 1) (hy : ⟪y,y⟫_ℂ = 1)
    (hz : a ≠ c → ⟪x,y⟫_ℂ = 0)
    (ht : ∀ i, i ≠ a → i ≠ c → ⟪x,E i⟫_ℂ = 0 ∧ ⟪y,E i⟫_ℂ = 0) :
    Frame (change2 E a c x y) := by
  intro i j
  have rev (u v : H) (h : ⟪u,v⟫_ℂ = 0) : ⟪v,u⟫_ℂ = 0 := by rw [← inner_conj_symm,h,map_zero]
  unfold change2
  split
  · subst i
    split
    · rw [hx]
      simp_all only [eq_comm,ite_eq_left]
    · split
      · subst j
        rw [hz (Ne.symm ‹c ≠ a›),ite_eq_right (Ne.symm ‹c ≠ a›)]
      · rw [(ht _ ‹j ≠ a› ‹j ≠ c›).1,ite_eq_right (Ne.symm ‹j ≠ a›)]
  · split
    · subst i
      split
      · subst j
        rw [rev _ _ (hz (Ne.symm ‹c ≠ a›)),ite_eq_right ‹c ≠ a›]
      · split
        · subst j; rw [hy,ite_eq_left rfl]
        · rw [(ht _ ‹j ≠ a› ‹j ≠ c›).2,ite_eq_right (Ne.symm ‹j ≠ c›)]
    · split
      · subst j; rw [rev _ _ (ht _ ‹i ≠ a› ‹i ≠ c›).1,ite_eq_right ‹i ≠ a›]
      · split
        · subst j; rw [rev _ _ (ht _ ‹i ≠ a› ‹i ≠ c›).2,ite_eq_right ‹i ≠ c›]
        · exact he _ _

omit [NormedAddCommGroup H] [InnerProductSpace ℂ H] in
lemma exchange (a c : Fin r) (h : a ≠ c) (x y : H) (f : H → ℝ) :
    (∑ i, f (change2 E a c x y i)) = (∑ i, f (E i)) + f x + f y - f (E a) - f (E c) := by
  have pt (i) : f (change2 E a c x y i) = f (E i) +
      (if i=a then f x - f (E a) else 0) + (if i=c then f y - f (E c) else 0) := by
    by_cases hi : i=a
    · subst i; simp [change2,h]
    by_cases hj : i=c
    · subst i; simp [change2,hi]
    simp [change2,hi,hj]
  simp_rw [pt]
  simp only [sum_add_distrib,sum_ite_eq',mem_univ,ite_true]
  ring

lemma internal (he : Frame E) (h : G.Best E F) (a c : Fin r) (hac : a ≠ c)
    (hord : G.row F (E c) ≤ G.row F (E a)) : ⟪E c,G.act F (E a)⟫_ℂ = 0 := by
  apply G.orth_of_max
  intro z
  let x := rot (E a) (E c) z
  let y := rot (E c) (E a) (-conj z)
  let A := change2 E a c x y
  have ha := one E he a
  have hc := one E he c
  have ho : ⟪E a,E c⟫_ℂ = 0 := by rw [he,ite_eq_right hac]
  have oh : ⟪E c,E a⟫_ℂ = 0 := by rw [he,ite_eq_right hac.symm]
  have fr : Frame A := by
    apply change_frame E he a c x y (rot_unit _ _ _ ha hc ho) (rot_unit _ _ _ hc ha oh)
      (fun _ => rot_orth _ _ _ ha hc ho)
    intro i hi hj
    simp only [x,y,rot,inner_smul_left,inner_add_left,he a i,he c i,ite_eq_right (Ne.symm hi),
      ite_eq_right (Ne.symm hj),mul_zero,zero_add,and_self]
  have ids (f : H) : G.row A f = G.row E f := by
    unfold row A
    rw [exchange E a c hac x y (G.T f)]
    have w := G.rotate_T (E a) (E c) f z
    change G.T x f + G.T y f = _ at w
    rw [G.sym f x,G.sym f y,G.sym f (E a),G.sym f (E c)] at w
    linarith
  have same : G.S A F = G.S E F := by
    rw [← G.swap A F,← G.swap E F]
    simp only [S,ids]
  have tie := (h A fr).2 same
  simp only [score,moment,ids,add_le_add_iff_right] at tie
  rw [show (∑ i, G.row F (A i)^2) = _ from exchange E a c hac x y (fun v => G.row F v ^ 2)] at tie
  unfold S at same
  rw [exchange E a c hac x y (G.row F)] at same
  change G.row F x ≤ _
  by_contra! bad
  have e : G.row F y = G.row F (E a) + G.row F (E c) - G.row F x := by linarith
  rw [e] at tie
  nlinarith [mul_pos (sub_pos.mpr bad) (sub_pos.mpr (lt_of_le_of_lt hord bad))]

lemma external (he : Frame E) (h : G.Best E F) (a : Fin r) (y : H)
    (hy : ⟪y,y⟫_ℂ = 1) (ho : ∀ i, ⟪y,E i⟫_ℂ = 0) : ⟪y,G.act F (E a)⟫_ℂ = 0 := by
  apply G.orth_of_max
  intro z
  let x := rot (E a) y z
  have hx : ⟪x,x⟫_ℂ = 1 := rot_unit _ _ _ (one E he a) hy (by rw [← inner_conj_symm,ho,map_zero])
  have hfr : Frame (change2 E a a x x) := by
    apply change_frame E he a a x x hx hx (by simp)
    intro i hi _
    simp only [x,rot,inner_smul_left,inner_add_left,he a i,ite_eq_right (Ne.symm hi),ho,
      mul_zero,zero_add,and_self]
  have m := (h _ hfr).1
  have pt (i) : G.row F (change2 E a a x x i) = G.row F (E i) +
      (if i=a then G.row F x - G.row F (E a) else 0) := by
    by_cases hi : i=a
    · subst i; simp [change2]
    simp [change2,hi]
  simp only [S,pt,sum_add_distrib,sum_ite_eq',mem_univ,ite_true] at m
  change G.row F x ≤ _
  linarith

lemma eigen (he : Frame E) (h : G.Best E F) : G.Eigen E F := by
  intro a
  let u := G.act F (E a) - (G.row F (E a) : ℂ) • E a
  have w (i) : ⟪E i,u⟫_ℂ = 0 := by
    unfold u; rw [inner_sub_right,inner_smul_right]
    by_cases hi : a=i
    · subst i; rw [G.selfK,one E he,mul_one,sub_self]
    rw [he,ite_eq_right (Ne.symm hi),mul_zero,sub_zero]
    rcases le_total (G.row F (E i)) (G.row F (E a)) with ht|ht
    · exact G.internal E F he h a i hi ht
    rw [G.adjK,G.internal E F he h i a (Ne.symm hi) ht,map_zero]
  apply sub_eq_zero.mp
  change u = 0
  by_contra hu
  let y := (‖u‖ : ℂ)⁻¹ • u
  have hn : (‖u‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hu)
  have hy : ⟪y,y⟫_ℂ = 1 := by
    have hh : ⟪u,u⟫_ℂ = (‖u‖ : ℂ)^2 := inner_self_eq_norm_sq_to_K _
    unfold y; rw [inner_smul_left,inner_smul_right,hh,map_inv₀,Complex.conj_ofReal]
    field_simp
  have ho (i) : ⟪y,E i⟫_ℂ = 0 := by
    unfold y; rw [← inner_conj_symm,inner_smul_right,w,mul_zero,map_zero]
  have zz : ⟪y,u⟫_ℂ = 0 := by
    unfold u
    rw [inner_sub_right,G.external E F he h a y hy ho,inner_smul_right,ho,mul_zero,sub_zero]
  unfold y at zz
  rw [inner_smul_left,map_inv₀,Complex.conj_ofReal] at zz
  exact hu (inner_self_eq_zero.mp ((mul_eq_zero.mp zz).resolve_left (inv_ne_zero hn)))

end RH.Letters
end

/- RectangularHarper -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)
variable [FiniteDimensional ℂ H]

lemma compact_frame : IsCompact {u : Fin r → H | Frame u} := by
  let := FiniteDimensional.proper ℂ H
  have c := isCompact_pi_infinite (ι := Fin r) (fun _ => isCompact_sphere (0:H) 1)
  apply c.of_isClosed_subset
  · simp only [Frame,Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun j =>
      isClosed_eq ((continuous_apply i).inner (continuous_apply j)) continuous_const
  · intro u hu i
    change Frame u at hu
    simpa using hu.unit i

omit [FiniteDimensional ℂ H] in
lemma cont_row {A : Type} [TopologicalSpace A] {f : A → Fin s → H} {x : A → H}
    (hf : Continuous f) (hx : Continuous x) : Continuous (fun y => G.row (f y) (x y)) := by
  unfold row T X
  exact continuous_finsetSum _ fun b _ => continuous_finsetSum _ fun i _ =>
    Complex.continuous_normSq.comp (hx.inner ((G.g i).continuous.comp ((continuous_apply b).comp hf)))

theorem rectangular (he : Frame E) (hf : Frame F) :
    G.S E F ≤ min (2*(r:ℝ)*s) ((r:ℝ)*s+r+s) := by
  refine le_min (G.easy E F he hf) ?_
  let K := {u : Fin r → H | Frame u} ×ˢ {v : Fin s → H | Frame v}
  let f := fun t : (Fin r → H) × (Fin s → H) => G.S t.1 t.2
  let g := fun t : (Fin r → H) × (Fin s → H) => G.score t.1 t.2
  have c : IsCompact K := compact_frame.prod compact_frame
  have cf : Continuous f := continuous_finsetSum _ fun i _ =>
    G.cont_row continuous_snd ((continuous_apply i).comp continuous_fst)
  have cg : Continuous g := by
    unfold g score moment
    exact (continuous_finsetSum _ fun i _ =>
      (G.cont_row continuous_snd ((continuous_apply i).comp continuous_fst)).pow 2).add
      (continuous_finsetSum _ fun j _ =>
      (G.cont_row continuous_fst ((continuous_apply j).comp continuous_snd)).pow 2)
  obtain ⟨t,ht,mt⟩ := c.exists_isMaxOn ⟨(E,F),he,hf⟩ cf.continuousOn
  obtain ⟨⟨u,v⟩,⟨⟨hu,hv⟩,eq⟩,mg⟩ :=
    (c.inter_right (isClosed_eq cf (continuous_const (y := f t)))).exists_isMaxOn
      ⟨t,ht,rfl⟩ cg.continuousOn
  change G.S u v = f t at eq
  have be : G.Best u v := by
    intro x hx
    exact ⟨(mt (a := (x,v)) ⟨hx,hv⟩).trans_eq eq.symm,
      fun e => mg (a := (x,v)) ⟨⟨hx,hv⟩,e.trans eq⟩⟩
  have bf : G.Best v u := by
    intro y hy
    rw [G.swap u y,G.swap u v]
    have sw (z : Fin s → H) : G.score z u = G.score u z := add_comm _ _
    rw [sw,sw]
    exact ⟨(mt (a := (u,y)) ⟨hu,hy⟩).trans_eq eq.symm,
      fun e => mg (a := (u,y)) ⟨⟨hu,hy⟩,e.trans eq⟩⟩
  exact ((mt (a := (E,F)) ⟨he,hf⟩).trans_eq eq.symm).trans
    (G.stationary u v hu hv (G.eigen u v hu be) (G.eigen v u hv bf))

set_option maxRecDepth 4000 in
set_option maxHeartbeats 1200000 in
lemma table : ∀ a b : Fin 9, a.val+b.val ≤ 8 →
    2 ^ min (2*a.val*b.val) (a.val*b.val+a.val+b.val) ≤ (a.val+b.val)^(a.val+b.val) := by
  decide

theorem rankEight (he : Frame E) (hf : Frame F) (hd : r+s ≤ 8) :
    G.S E F * Real.log 2 ≤ (↑(r+s) : ℝ) * Real.log (↑(r+s)) := by
  by_cases hp : 0 < r + s
  · let k := min (2*r*s) (r*s+r+s)
    have p : 2 ^ k ≤ (r+s)^(r+s) := table ⟨r,by omega⟩ ⟨s,by omega⟩ hd
    have w : (2:ℝ)^k ≤ (↑(r+s):ℝ)^(r+s) := by exact_mod_cast p
    have bound : G.S E F ≤ (k:ℝ) := by
      unfold k
      simp only [Nat.cast_min,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
      exact G.rectangular E F he hf
    have h := Real.log_le_log (by positivity) w
    rw [Real.log_pow,Real.log_pow] at h
    exact (mul_le_mul_of_nonneg_right bound (Real.log_nonneg (by norm_num))).trans h
  · have hr : r = 0 := by omega
    have hs0 : s = 0 := by omega
    subst hr
    subst hs0
    have hrect := G.rectangular E F he hf
    simp only [Nat.cast_zero, mul_zero, add_zero, min_self] at hrect
    have hlog : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
    have hmul : G.S E F * Real.log 2 ≤ 0 * Real.log 2 :=
      mul_le_mul_of_nonneg_right hrect hlog
    simpa [Nat.cast_zero, Real.log_zero, add_zero, mul_zero] using hmul

end RH.Letters
end

/- Energy -/
open Finset ComplexConjugate
open scoped InnerProductSpace
noncomputable section
namespace RH.Letters
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

/-- The ordinary frame trace of the number operator on the projection. -/
def project (E : Fin r → H) (x : H) := ∑ a, ⟪E a,x⟫_ℂ • E a
def number (n : ℕ) (x : H) := (n:ℂ) • (project E x + project F x) -
  (2:ℂ)⁻¹ • ∑ i, G.g i (project E (G.g i x) + project F (G.g i x))
def energy (n : ℕ) := (∑ a, (⟪E a,G.number E F n (E a)⟫_ℂ).re) +
  ∑ b, (⟪F b,G.number E F n (F b)⟫_ℂ).re
def Quiet := ∀ a c i, G.X (E a) (E c) i = 0

lemma diagProj (x : H) :
    ⟪x, project E x⟫_ℂ = ↑(∑ a, Complex.normSq ⟪E a,x⟫_ℂ) := by
  simp only [project,inner_sum,inner_smul_right,Complex.ofReal_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [← Complex.mul_conj,inner_conj_symm]

lemma diagNum (n : ℕ) (he : Frame E) (h : G.Quiet E)
    (o : ∀ a b, ⟪F b,E a⟫_ℂ = 0) (a : Fin r) :
    (⟪E a,G.number E F n (E a)⟫_ℂ).re = n - G.row F (E a)/2 := by
  have id : project E (E a) = E a := by
    unfold project
    simp only [he _ a,ite_smul,one_smul,zero_smul,sum_ite_eq',mem_univ,ite_true]
  have zero : project F (E a) = 0 := by simp [project,o]
  have act0 (i) : project E (G.g i (E a)) = 0 := by
    have hh (c) : ⟪E c,G.g i (E a)⟫_ℂ = 0 := h c a i
    simp [project,hh]
  have t : ⟪E a,∑ i, G.g i (project F (G.g i (E a)))⟫_ℂ = ↑(G.row F (E a)) := by
    simp only [inner_sum,← G.adj,diagProj,← Complex.ofReal_sum]
    rw [sum_comm]
    refine congrArg Complex.ofReal (sum_congr rfl fun b _ => ?_)
    simp only [G.adj]
    exact G.sym (E a) (F b)
  rw [number,id,zero,add_zero,inner_sub_right,inner_smul_right,inner_smul_right,one E he,mul_one]
  simp only [act0,zero_add,t]
  rw [← Complex.ofReal_natCast,← Complex.ofReal_ofNat (n := 2),
    ← Complex.ofReal_inv,← Complex.ofReal_mul,← Complex.ofReal_sub,Complex.ofReal_re]
  ring

lemma normalized (n : ℕ) (he : Frame E) (hf : Frame F) (h : G.Quiet E) (k : G.Quiet F)
    (o : ∀ a b, ⟪F b,E a⟫_ℂ = 0) :
    G.energy E F n = n * (↑(r+s) : ℝ) - G.S E F := by
  have sw (x) : G.number E F n x = G.number F E n x := by
    unfold number
    simp only [add_comm (project E _) (project F _)]
  have oo (b a) : ⟪E a,F b⟫_ℂ = 0 := by rw [← inner_conj_symm,o,map_zero]
  unfold energy
  simp_rw [G.diagNum E F n he h o,sw,G.diagNum F E n hf k oo]
  simp only [sum_sub_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,← sum_div,
    Nat.cast_add]
  have w := G.swap E F
  unfold S at *
  linarith

theorem projectionHarper [FiniteDimensional ℂ H] (n : ℕ) (he : Frame E) (hf : Frame F)
    (h : G.Quiet E) (k : G.Quiet F) (o : ∀ a b, ⟪F b,E a⟫_ℂ = 0)
    (hp : 0 < r+s) (hd : r+s ≤ 8) :
    (↑(r+s) : ℝ) * Real.log ((2:ℝ)^n / (↑(r+s) : ℝ)) ≤ G.energy E F n * Real.log 2 := by
  have nz : (↑(r+s) : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  rw [Real.log_div (by positivity) nz,Real.log_pow,G.normalized E F n he hf h k o]
  linarith [G.rankEight E F he hf hd]

end RH.Letters
end

/- Join -/
namespace RH

/-- The scalar gain for retaining either of two consecutive dyadic bounds in each child. -/
lemma split_ordered (x y u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (hx : u ≤ x) (hy : v ≤ y) :
    2 * ((x-u)*(y-v)) ≤ x-u + (y-v) + max 0 (2*x*y-x-y) := by
  have a : 0 ≤ max 0 (2*x*y-x-y) := le_max_left _ _
  rcases le_total (2*(x-u)) 1 with ha|ha
  · nlinarith [mul_le_mul_of_nonneg_right ha (sub_nonneg.mpr hy)]
  rcases le_total (2*(y-v)) 1 with hb|hb
  · nlinarith [mul_le_mul_of_nonneg_right hb (sub_nonneg.mpr hx)]
  have b := le_max_right (0:ℝ) (2*x*y-x-y)
  linarith [mul_le_mul_of_nonneg_right ha hv,mul_le_mul_of_nonneg_right hb hu,mul_nonneg hu hv]

theorem dyadicSplit (x y u v : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    2 * (min x v + min u y) ≤ 2*(x*v+u*y) + max 0 (x+y-2*x*y) + max 0 (u+v-2*u*v) := by
  have id (a b : ℝ) : max 0 (a+b-2*a*b) = a+b-2*a*b + max 0 (2*a*b-a-b) := by
    rcases le_total (a+b-2*a*b) 0 with h|h
    · rw [max_eq_left h,max_eq_right (by linarith)]; ring
    rw [max_eq_right h,max_eq_left (by linarith)]; ring
  rw [id,id]
  have s := le_max_left (0:ℝ) (2*x*y-x-y)
  have t := le_max_left (0:ℝ) (2*u*v-u-v)
  have p := min_le_left x v
  have q := min_le_right x v
  have w := min_le_left u y
  have z := min_le_right u y
  rcases le_total u x with a|a <;> rcases le_total v y with b|b
  · linarith [split_ordered x y u v hu hv a b]
  · linarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]
  · linarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]
  · linarith [split_ordered u v x y hx hy a b]

end RH

namespace RH
open scoped InnerProductSpace

/-- The signed generator of the one-letter system is the identity. -/
theorem letters_witness : Nonempty (Letters ℂ 1) := by
  refine ⟨⟨fun _ => ContinuousLinearMap.id ℂ ℂ,fun _ _ _ => rfl,?_⟩⟩
  intro i j x
  simp [Subsingleton.elim i j,two_mul]
end RH

namespace RH
open scoped InnerProductSpace
noncomputable section
abbrev Spinor := EuclideanSpace ℂ Bool
def amp (i : Fin 2) (b : Bool) : ℂ := if i = 0 then 1 else if b then Complex.I else -Complex.I
def pauli (i : Fin 2) : Spinor →L[ℂ] Spinor := LinearMap.toContinuousLinearMap
  { toFun := fun x => WithLp.toLp 2 (fun b => amp i b * x (!b))
    map_add' := by
      intro x y
      ext b
      exact mul_add _ _ _
    map_smul' := by
      intro c x
      ext b
      exact mul_left_comm _ c _ }

lemma component (i : Fin 2) (x : Spinor) (b : Bool) :
    pauli i x b = amp i b * x (!b) := rfl

def twoLetters : Letters Spinor 2 where
  g := pauli
  adj := by
    intro i x y
    fin_cases i <;> simp [PiLp.inner_apply,component,amp] <;> ring
  car := by
    intro i j x
    ext b
    fin_cases i <;> fin_cases j <;> cases b <;>
      simp [component,amp,← mul_assoc,Complex.I_mul_I] <;> ring

def axis (b : Bool) (_ : Fin 1) : Spinor := EuclideanSpace.single b 1
theorem projection_witness :
    Frame (axis true) ∧ Frame (axis false) ∧ twoLetters.Quiet (axis true) ∧
    twoLetters.Quiet (axis false) ∧ (∀ a b, ⟪axis false b,axis true a⟫_ℂ = 0) ∧
    twoLetters.S (axis true) (axis false) = 2 := by
  have eq (a : Fin 1) : a = 0 := Subsingleton.elim _ _
  simp [Frame,Letters.Quiet,Letters.X,Letters.S,Letters.row,Letters.T,axis,twoLetters,
    EuclideanSpace.inner_single_left,component,amp,eq,Fin.sum_univ_two]
  norm_num
end
end RH
