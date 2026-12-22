import ObeliskV6.Analysis.Substrate.OperationalFusionIndex
import ObeliskV6.Analysis.Information.SystemONormalForm
import Obelisk.Recovery

namespace IndexEntropy
open Matrix
open scoped ComplexOrder MatrixOrder
open ObeliskV6.Analysis.Information.VonNeumannOneBit
open ObeliskV6.Analysis.Information.SystemONormalForm
open Obelisk.Substrate.FiniteInclusionIndex
noncomputable section

theorem tangent {x c : ℝ} (hx : 0 ≤ x) (hc : 0 < c) :
    eta x ≤ c - x - x * Real.log c := by
  rcases hx.eq_or_lt with h|h
  · rw [← h]; simp [hc.le]
  have t := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos hc h)) hx
  rw [Real.log_div hc.ne' h.ne',mul_sub x (c / x),mul_div_cancel₀ _ h.ne'] at t
  unfold eta
  linarith

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

omit [DecidableEq I] in
theorem ent_upper (p : I → ℝ) (hp : ∀ i, 0 ≤ p i) (t : ℝ) (ht : ∑ i, p i = t) :
    ∑ i, eta (p i) ≤ eta t + t * Real.log (Fintype.card I) := by
  have n : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  have h0 : 0 ≤ t := ht ▸ Finset.sum_nonneg (fun i _ => hp i)
  rcases h0.eq_or_lt with h|h
  · have hz := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => hp i)).mp (ht.trans h.symm)
    simp [← h,fun i => hz i (Finset.mem_univ i)]
  refine le_trans (Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => tangent (hp i) (div_pos h n))) ?_
  rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,← Finset.sum_mul,ht,
    Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_div_cancel₀ _ n.ne',
    Real.log_div h.ne' n.ne']
  unfold eta
  exact (by ring : _ = _).le

omit [DecidableEq I] [Nonempty I] in
theorem ent_lower (p : I → ℝ) (hp : ∀ i, 0 ≤ p i) (t : ℝ) (ht : ∑ i, p i = t) :
    eta t ≤ ∑ i, eta (p i) := by
  have h (i : I) : -(p i * Real.log t) ≤ eta (p i) := by
    rcases (hp i).eq_or_lt with a|a
    · simp [← a]
    have hi := (Finset.single_le_sum (f := p) (fun j _ => hp j) (Finset.mem_univ i)).trans ht.le
    exact neg_le_neg (mul_le_mul_of_nonneg_left (Real.log_le_log a hi) (hp i))
  simpa only [Finset.sum_neg_distrib,← Finset.sum_mul,ht,eta] using
    Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)

def diagonalEntropy (ρ : Matrix I I ℂ) := ∑ i, eta (ρ i i).re

theorem blockBound {ρ : Matrix I I ℂ} (h : ρ.PosSemidef) :
    diagonalEntropy ρ - vnEntropyC h.1 ≤ ρ.trace.re * Real.log (Fintype.card I) := by
  have dp (i : I) : 0 ≤ (ρ i i).re := (Complex.nonneg_iff.mp h.diag_nonneg).1
  have dt : ∑ i, (ρ i i).re = ρ.trace.re := by simp [Matrix.trace]
  have st : ∑ i, h.1.eigenvalues i = ρ.trace.re := by
    rw [h.1.trace_eq_sum_eigenvalues]
    simp
  have u := ent_upper _ dp _ dt
  have l := ent_lower _ h.eigenvalues_nonneg _ st
  unfold diagonalEntropy vnEntropyC
  linarith

variable {J : Type} [Fintype J] [DecidableEq J] [Nonempty J]
variable (κ : J → Type) [∀ j, Fintype (κ j)] [∀ j, DecidableEq (κ j)] [∀ j, Nonempty (κ j)]

-- One diagonal atom per basis position. Ambient weights can be arbitrary.
def data (w : J → ℝ) (hw : ∀ j, 0 < w j) : InclusionData (Σ j, κ j) J where
  m := fun _ => 1
  m_pos := fun _ => Nat.zero_lt_one
  a := fun i j => if i.1 = j then 1 else 0
  col_nonempty := fun j => ⟨⟨j, Classical.arbitrary _⟩,by simp⟩
  row_nonempty := fun i => ⟨i.1,by simp⟩
  t := w
  t_pos := hw

variable (w : J → ℝ) (hw : ∀ j, 0 < w j)
omit [Nonempty J] in
theorem indexBlock (j : J) :
    blockIndex (data κ w hw) j = (Fintype.card (κ j) : ℝ) := by
  rw [blockIndex,Fintype.sum_sigma]
  rw [Finset.sum_eq_single j]
  · simp [s,data,(hw j).ne']
  · intro i _ hi
    simp [data,hi]
  · simp

theorem indexFormula :
    finiteCompleteIndex (data κ w hw) =
      Finset.univ.sup' Finset.univ_nonempty (fun j => (Fintype.card (κ j) : ℝ)) := by
  rw [finiteCompleteIndex_eq,inclusionIndex]
  simp_rw [indexBlock]

-- This is D(ρ || Δρ) in bits in the block spectral representation.
def coherence (ρ : ∀ j, Matrix (κ j) (κ j) ℂ) (h : ∀ j, (ρ j).PosSemidef) :=
  (∑ j, (diagonalEntropy (ρ j) - vnEntropyC (h j).1)) / Real.log 2

theorem relativeEntropy_le_log_index
    (ρ : ∀ j, Matrix (κ j) (κ j) ℂ) (h : ∀ j, (ρ j).PosSemidef)
    (mass : ∑ j, (ρ j).trace.re = 1) :
    coherence κ ρ h ≤ Real.log (finiteCompleteIndex (data κ w hw)) / Real.log 2 := by
  apply div_le_div_of_nonneg_right _ (Real.log_pos (by norm_num : (1:ℝ)<2)).le
  let r := finiteCompleteIndex (data κ w hw)
  calc
    _ ≤ ∑ j, (ρ j).trace.re * Real.log r := by
      apply Finset.sum_le_sum
      intro j _
      have b : (Fintype.card (κ j) : ℝ) ≤ r := by
        unfold r
        rw [indexFormula]
        exact Finset.le_sup' (fun k => (Fintype.card (κ k) : ℝ)) (Finset.mem_univ j)
      exact (blockBound (h j)).trans (mul_le_mul_of_nonneg_left
        (Real.log_le_log (by exact_mod_cast Fintype.card_pos) b)
        (Complex.nonneg_iff.mp (h j).trace_nonneg).1)
    _ = _ := by rw [← Finset.sum_mul,mass,one_mul]

-- Orthogonality forced by a common future binary POVM.
abbrev Two := Matrix (Fin 2) (Fin 2) ℂ

omit [Nonempty I] in
theorem zeroProduct {E X : Matrix I I ℂ} (he : E.PosSemidef) (hx : X.PosSemidef)
    (h : (E * X).trace = 0) : E * X = 0 := by
  obtain ⟨C,hc⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp he.nonneg
  obtain ⟨D,hd⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hx.nonneg
  rw [Matrix.star_eq_conjTranspose] at hc hd
  rw [hc,hd] at h ⊢
  have q : C * Dᴴ = 0 := by
    apply Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp
    rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,Matrix.mul_assoc,
        Matrix.trace_mul_comm D]
    simpa only [Matrix.mul_assoc] using h
  rw [Matrix.mul_assoc,← Matrix.mul_assoc C,q,Matrix.zero_mul,Matrix.mul_zero]

theorem sharp {X Y : Two} (hx : X.trace = 1) (hy : Y.trace = 1)
    (h : X * Y = 0) : X * X = X := by
  have hd : X.det = 0 := by
    by_contra hn
    have t := congrArg (fun Z => X⁻¹ * Z) h
    rw [← Matrix.mul_assoc,Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hn),
      Matrix.one_mul,Matrix.mul_zero] at t
    simp [t] at hy
  rw [Matrix.det_fin_two] at hd
  rw [Matrix.trace_fin_two] at hx
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [Matrix.mul_apply,Fin.sum_univ_two] <;>
    norm_num <;> rw [show X 1 1 = 1 - X 0 0 by linear_combination hx] at * <;>
    first | ring1 | linear_combination -hd

structure Return (p : ℝ) where
  X : Two
  Y : Two
  E : Two
  xps : X.PosSemidef
  yps : Y.PosSemidef
  first : (X 0 0).re = p
  second : (Y 0 0).re = 1-p
  hx : X.trace = 1
  hy : Y.trace = 1
  yes : E.PosSemidef
  no : (1-E).PosSemidef
  xerr : ((1-E)*X).trace = 0
  yerr : (E*Y).trace = 0

variable {p : ℝ}
theorem projections (z : Return p) : z.X*z.X = z.X ∧ z.Y*z.Y = z.Y := by
  have a := zeroProduct z.no z.xps z.xerr
  rw [sub_mul,one_mul,sub_eq_zero] at a
  have b := zeroProduct z.yes z.yps z.yerr
  have h : z.Y * z.X = 0 := by
    have t := congrArg Matrix.conjTranspose b
    rw [Matrix.conjTranspose_mul,z.yes.1.eq,z.yps.1.eq,Matrix.conjTranspose_zero] at t
    rw [a,← Matrix.mul_assoc,t,Matrix.zero_mul]
  have g := congrArg Matrix.conjTranspose h
  rw [Matrix.conjTranspose_mul,z.xps.1.eq,z.yps.1.eq,Matrix.conjTranspose_zero] at g
  exact ⟨sharp z.hx z.hy g, sharp z.hy z.hx h⟩

theorem entropyZero {X : Two} (ps : X.PosSemidef) (tr : X.trace = 1)
    (idp : X * X = X) : vnEntropyC ps.1 = 0 := by
  simpa using vnEntropyC_eq_neg_log_of_scaled_idem ps.1 (c:=1) (by norm_num)
    (by simp [tr]) (by simpa using idp)

def h₂ (p : ℝ) := (eta p + eta (1-p)) / Real.log 2
def loss (z : Return p) :=
  ((diagonalEntropy z.X - vnEntropyC z.xps.1) +
   (diagonalEntropy z.Y - vnEntropyC z.yps.1)) / (2 * Real.log 2)

theorem exactLoss (z : Return p) : loss z = h₂ p := by
  have tx := congrArg Complex.re z.hx
  have ty := congrArg Complex.re z.hy
  simp only [trace_fin_two,Complex.add_re,Complex.one_re,z.first,z.second] at tx ty
  unfold loss diagonalEntropy h₂
  rw [entropyZero z.xps z.hx (projections z).1,entropyZero z.yps z.hy (projections z).2,
    Fin.sum_univ_two,Fin.sum_univ_two,z.first,z.second,
    show (z.X 1 1).re = 1-p by linarith,show (z.Y 1 1).re = p by linarith]
  ring

theorem needsJointBlock (z : Return p) (hp : 0 < p) (hq : p < 1) : z.X 0 1 ≠ 0 := by
  intro h
  have s := congrFun (congrFun (projections z).1 0) 0
  simp only [Matrix.mul_apply,Fin.sum_univ_two,h,zero_mul,add_zero] at s
  have a : z.X 0 0 * (z.X 0 0 - 1) = 0 := by rw [mul_sub,mul_one,s,sub_self]
  rcases mul_eq_zero.mp a with k|k
  · have := z.first; rw [k,Complex.zero_re] at this; linarith
  · have := z.first; rw [sub_eq_zero.mp k,Complex.one_re] at this; linarith

theorem strictTangent {x c : ℝ} (hx : 0 < x) (hc : 0 < c) (ne : x ≠ c) :
    eta x < c - x - x * Real.log c := by
  have t := mul_lt_mul_of_pos_left
    (Real.log_lt_sub_one_of_pos (div_pos hc hx) (by
      intro e; exact ne ((div_eq_one_iff_eq hx.ne').mp e).symm)) hx
  rw [Real.log_div hc.ne' hx.ne',mul_sub x (c / x),mul_div_cancel₀ _ hx.ne'] at t
  unfold eta
  linarith

theorem binaryGap (hp : 0 < p) (hq : p < 1) (ne : p ≠ 1/2) : 0 < h₂ p ∧ h₂ p < 1 := by
  have l : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have a := strictTangent hp (by norm_num : (0:ℝ)<1/2) ne
  have b := tangent (by linarith : 0 ≤ 1-p) (by norm_num : (0:ℝ)<1/2)
  rw [Real.log_div (by norm_num) (by norm_num),Real.log_one] at a b
  unfold h₂
  constructor
  · apply div_pos _ l
    unfold eta
    have i := mul_neg_of_pos_of_neg hp (Real.log_neg hp hq)
    have j := mul_neg_of_pos_of_neg (by linarith : 0 < 1-p) (Real.log_neg (by linarith : 0 < 1-p) (by linarith))
    linarith
  · apply (div_lt_one l).mpr
    linarith

-- Rational amplitudes 3/5 and 4/5. This effect also gives the first state.
def pure : Two := !![9/25,12/25;12/25,16/25]
theorem pureHermitian : pureᴴ = pure := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [pure]
theorem pureSq : pure * pure = pure := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [Matrix.mul_apply, Fin.sum_univ_two] <;>
    norm_num [pure]

def biased : Return (9/25) := by
  have a : pure.PosSemidef := by
    simpa only [pureHermitian,pureSq] using Matrix.posSemidef_conjTranspose_mul_self pure
  have b : (1-pure).PosSemidef := by
    have h := Matrix.posSemidef_conjTranspose_mul_self (1-pure)
    rw [Matrix.conjTranspose_sub, Matrix.conjTranspose_one,pureHermitian,
      sub_mul,one_mul,mul_sub,mul_one,pureSq,sub_self,sub_zero] at h
    exact h
  refine ⟨pure,1-pure,pure,a,b,?_,?_,?_,?_,a,b,?_,?_⟩
  · norm_num [pure]
  · norm_num [pure]
  · norm_num [Matrix.trace_fin_two,pure]
  · norm_num [Matrix.trace_fin_two,pure]
  · rw [sub_mul,one_mul,pureSq,sub_self,Matrix.trace_zero]
  · rw [mul_sub,mul_one,pureSq,sub_self,Matrix.trace_zero]

def fullTwo := data (fun _ : Unit => Fin 2) (fun _ => 1) (by intro; norm_num)
theorem fullTwoIndex : finiteCompleteIndex fullTwo = 2 := by
  unfold fullTwo
  rw [indexFormula]
  simp

theorem separating :
    Nonempty (Return (9/25)) ∧
    ∀ z : Return (9/25), z.X 0 1 ≠ 0 ∧ loss z = h₂ (9/25) ∧ 0 < loss z ∧
      loss z < Real.log (finiteCompleteIndex fullTwo) / Real.log 2 := by
  refine ⟨⟨biased⟩,fun z => ⟨needsJointBlock z (by norm_num) (by norm_num),exactLoss z,?_⟩⟩
  rw [fullTwoIndex,div_self (Real.log_pos (by norm_num : (1:ℝ)<2)).ne',exactLoss]
  exact binaryGap (by norm_num) (by norm_num) (by norm_num)

-- Any partition supporting the cut states has a single two-site block.
theorem forcedBlock {Y : Type} (z : Return p) (hp : 0 < p) (hq : p < 1)
    (π : Fin 2 → Y) (fits : ∀ i j, π i ≠ π j → z.X i j = 0) :
    ∀ i j, π i = π j := by
  have k : π 0 = π 1 := by
    by_contra hn
    exact needsJointBlock z hp hq (fits 0 1 hn)
  intro i j
  fin_cases i <;> fin_cases j <;> simp [k]

-- A stochastic divider's first row cannot recover (1,0) from the two noisy inputs.
theorem biasedNoDivider (a b : ℝ) (ha : 0 ≤ a) (_hb : 0 ≤ b)
    (x : 9/25*a + 16/25*b = 1) (y : 16/25*a + 9/25*b = 0) : False := by
  linarith

-- Spectral Tr ρ log ρ minus Tr ρ log Δρ. The second log is diagonal.
def dephasingRelative (ρ : ∀ j, Matrix (κ j) (κ j) ℂ)
    (h : ∀ j, (ρ j).PosSemidef) :=
  (∑ j, ((∑ i, (h j).1.eigenvalues i * Real.log ((h j).1.eigenvalues i)) -
         (∑ i, (ρ j i i).re * Real.log (ρ j i i).re))) / Real.log 2

omit [DecidableEq J] [Nonempty J] [∀ j, Nonempty (κ j)] in
theorem relative_eq (ρ : ∀ j, Matrix (κ j) (κ j) ℂ)
    (h : ∀ j, (ρ j).PosSemidef) :
    dephasingRelative κ ρ h = coherence κ ρ h := by
  unfold dephasingRelative coherence diagonalEntropy vnEntropyC eta
  simp only [Finset.sum_neg_distrib,sub_neg_eq_add]
  simp only [sub_eq_add_neg,add_comm]

theorem relative_bound (ρ : ∀ j, Matrix (κ j) (κ j) ℂ)
    (h : ∀ j, (ρ j).PosSemidef) (mass : ∑ j, (ρ j).trace.re = 1) :
    dephasingRelative κ ρ h ≤ Real.log (finiteCompleteIndex (data κ w hw)) / Real.log 2 := by
  rw [relative_eq]
  exact relativeEntropy_le_log_index κ w hw ρ h mass

open Obelisk.Substrate.OperationalFusionIndex

theorem tyBridge (n : Nat) [NeZero n] (m : Fin (n+1) → Nat) (hm : ∀ i, 0 < m i) :
    let F := ofCoreFusionRing (ObeliskV6.Fusion.tyRing n (NeZero.pos n))
    let χ := tyDimChar n (NeZero.pos n)
    let line : F.Obj := ⟨n, Nat.lt_succ_self n⟩
    finiteCompleteIndex (fusionFPData F χ m hm line) =
      finiteCompleteIndex (data (fun _ : Fin n => Fin n) (fun _ => 1) (by intro; norm_num)) ∧
    finiteCompleteIndex (fusionFPData F χ m hm line) = (n : ℝ) := by
  intro F χ line
  have a := (ty_line_completeIndex_eq_n n (NeZero.pos n) m hm).1
  refine ⟨?_,a⟩
  rw [a,indexFormula]
  simp

-- The nonuniform ternary distribution is one column of |I-2·11ᵀ/3|².
def h₃ := (eta (1/9) + 2 * eta (4/9)) / Real.log 2

theorem ternaryGap : 1 < h₃ ∧ h₃ < Real.log 3 / Real.log 2 := by
  have pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have a := Real.log_lt_log (by norm_num : (0:ℝ)<2^25) (by norm_num : (2:ℝ)^25 < 3^18)
  have b := Real.log_lt_log (by norm_num : (0:ℝ)<3^9) (by norm_num : (3:ℝ)^9 < 2^16)
  rw [Real.log_pow, Real.log_pow] at a b
  norm_num at a b
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4:ℝ) = 2^2 by norm_num,Real.log_pow]; norm_num
  have h9 : Real.log 9 = 2 * Real.log 3 := by
    rw [show (9:ℝ) = 3^2 by norm_num,Real.log_pow]; norm_num
  unfold h₃ eta
  rw [Real.log_div (by norm_num) (by norm_num),Real.log_div (by norm_num) (by norm_num),
    Real.log_one,h4,h9]
  constructor
  · apply (lt_div_iff₀ pos).mpr; linarith
  · apply (div_lt_div_iff_of_pos_right pos).mpr; linarith

-- A perfect label can occupy at most the trace budget of its decoding effect.
-- This form is homogeneous in the (possibly subnormalized) state X.
omit [Nonempty I] in
theorem budget {E X : Matrix I I ℂ} (he : E.PosSemidef) (hx : X.PosSemidef)
    (get : E * X = X) {c : ℝ} (hc : 0 < c) :
    vnEntropyC hx.1 ≤ E.trace.re * c - X.trace.re - X.trace.re * Real.log c := by
  let U : Matrix I I ℂ := hx.1.eigenvectorUnitary
  let D := diagonal (fun i => (hx.1.eigenvalues i : ℂ))
  let F := Uᴴ * E * U
  have fs : F.PosSemidef := he.conjTranspose_mul_mul_same U
  have l : Uᴴ * U = 1 := Unitary.coe_star_mul_self hx.1.eigenvectorUnitary
  have r : U * Uᴴ = 1 := Unitary.coe_mul_star_self hx.1.eigenvectorUnitary
  have spec : U * D * Uᴴ = X := by
    simpa [U,D,Unitary.conjStarAlgAut_apply,Function.comp_def,Matrix.star_eq_conjTranspose]
      using hx.1.spectral_theorem.symm
  have hit : F * D = D := by
    have t := congrArg (fun Y => Uᴴ * Y * U) get
    change Uᴴ * (E * X) * U = Uᴴ * X * U at t
    rw [← spec] at t
    simpa only [F,Matrix.mul_assoc,l,Matrix.mul_one,← Matrix.mul_assoc Uᴴ U,
      Matrix.one_mul] using t
  have ft : ∑ i, (F i i).re = E.trace.re := by
    have a : F.trace = E.trace := by
      unfold F
      rw [Matrix.trace_mul_comm,← Matrix.mul_assoc,r,Matrix.one_mul]
    rw [← a]; simp [Matrix.trace]
  have xt : ∑ i, hx.1.eigenvalues i = X.trace.re := by
    rw [hx.1.trace_eq_sum_eigenvalues]; simp
  have pt (i : I) : eta (hx.1.eigenvalues i) ≤
      (F i i).re * c - hx.1.eigenvalues i - hx.1.eigenvalues i * Real.log c := by
    by_cases hz : hx.1.eigenvalues i = 0
    · simpa [hz] using mul_nonneg (Complex.nonneg_iff.mp (fs.diag_nonneg (i:=i))).1 hc.le
    have a := congrFun (congrFun hit i) i
    simp only [D,Matrix.mul_diagonal,Matrix.diagonal_apply_eq] at a
    have b : F i i = 1 := mul_right_cancel₀ (by exact_mod_cast hz :
        (hx.1.eigenvalues i : ℂ) ≠ 0) (by rw [one_mul]; exact a)
    rw [b,Complex.one_re,one_mul]
    exact tangent (hx.eigenvalues_nonneg i) hc
  have ans := Finset.sum_le_sum (s := Finset.univ) fun i _ => pt i
  simpa only [vnEntropyC,Finset.sum_sub_distrib,← Finset.sum_mul,ft,xt] using ans

omit [Nonempty I] in
theorem threeLabels {E X : Fin 3 → Matrix I I ℂ}
    (he : ∀ k, (E k).PosSemidef) (hx : ∀ k, (X k).PosSemidef)
    (get : ∀ k, E k * X k = X k)
    (te : ∑ k, (E k).trace.re = 9) (tx : ∀ k, (X k).trace.re = 1) :
    ∑ k, vnEntropyC (hx k).1 ≤ 3 * Real.log 3 := by
  have a := Finset.sum_le_sum (s:=Finset.univ) (fun k _ =>
    budget (he k) (hx k) (get k) (show (0:ℝ)<1/3 by norm_num))
  simp only [tx,Finset.sum_sub_distrib,← Finset.sum_mul,te,Finset.sum_const,
    Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Real.log_div (by norm_num : (1:ℝ)≠0)
    (by norm_num : (3:ℝ)≠0),Real.log_one] at a
  norm_num at a
  linarith

-- Fix any one of the three input orientations. Each choice must meet this bound.
abbrev Tri := Matrix (Fin 3) (Fin 3) ℂ
abbrev Nine := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ
def prob (k j : Fin 3) : ℝ := if j=k then 1/9 else 4/9

structure Ternary where
  X : Fin 3 → Nine
  E : Fin 3 → Nine
  ps : ∀ k, (X k).PosSemidef
  tr : ∀ k, (X k).trace.re = 1
  diag : ∀ k i j, (X k (i,j) (i,j)).re = prob k j / 3
  effect : ∀ k, (E k).PosSemidef
  complete : ∑ k, E k = 1
  gets : ∀ k, E k * X k = X k

def mean₃ (z : Ternary) :=
  (∑ k, (diagonalEntropy (z.X k) - vnEntropyC (z.ps k).1)) / (3 * Real.log 2)

theorem diag₃ (z : Ternary) (k : Fin 3) :
    diagonalEntropy (z.X k) = Real.log 3 + (eta (1/9) + 2 * eta (4/9)) := by
  have f (j : Fin 3) : eta (prob k j / 3) =
      (1/3) * eta (prob k j) + (1/3) * Real.log 3 * prob k j := by
    rw [show prob k j / 3 = (1/3) * prob k j by ring, eta_mul (by norm_num)
      (by unfold prob; split <;> norm_num),Real.log_div (by norm_num) (by norm_num),Real.log_one]
    ring
  unfold diagonalEntropy
  rw [Fintype.sum_prod_type]
  simp only [z.diag,f,Fin.sum_univ_three]
  fin_cases k <;> norm_num [prob] <;> ring

theorem ternaryLower (z : Ternary) : h₃ ≤ mean₃ z := by
  have t : ∑ k, (z.E k).trace.re = 9 := by
    have a := congrArg (fun m : Nine => m.trace.re) z.complete
    simpa [Matrix.trace_sum] using a
  have h := threeLabels z.effect z.ps z.gets t z.tr
  unfold mean₃ h₃
  rw [Finset.sum_sub_distrib]
  simp only [diag₃,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  rw [div_le_div_iff₀ (Real.log_pos (by norm_num)) (by have := Real.log_pos (by norm_num : (1:ℝ)<2); positivity)]
  push_cast
  nlinarith [mul_le_mul_of_nonneg_right h (Real.log_pos (by norm_num : (1:ℝ)<2)).le]

open scoped Kronecker
def amp (k j : Fin 3) : ℂ := if j=k then -1 else 2
def P (k : Fin 3) : Tri := Matrix.of fun i j => amp k i * amp k j / 9
def R (k : Fin 3) : Nine := (1 : Tri) ⊗ₖ P k

theorem P_sq (k : Fin 3) : P k * P k = P k := by
  ext i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply,Fin.sum_univ_three] <;> norm_num [P,amp]

theorem R_sq (k : Fin 3) : R k * R k = R k := by
  unfold R
  rw [← Matrix.mul_kronecker_mul,one_mul,P_sq]

theorem R_ps (k : Fin 3) : (R k).PosSemidef := by
  have h : (P k)ᴴ = P k := by
    ext i j
    by_cases hi : i = k <;> by_cases hj : j = k <;> norm_num [P,amp,hi,hj]
  have p : (P k).PosSemidef := by
    simpa only [h,P_sq] using Matrix.posSemidef_conjTranspose_mul_self (P k)
  exact Matrix.PosSemidef.one.kronecker p

theorem R_sum : ∑ k, R k = 1 := by
  have a : P 0 + P 1 + P 2 = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [P,amp,Matrix.one_apply]
  rw [Fin.sum_univ_three]
  unfold R
  rw [← Matrix.kronecker_add,← Matrix.kronecker_add,a,Matrix.one_kronecker_one]

def ternaryWitness : Ternary := by
  refine ⟨fun k => ((1:ℂ)/3) • R k,R,?_,?_,?_,R_ps,R_sum,?_⟩
  · intro k
    exact (R_ps k).smul (by norm_num [Complex.nonneg_iff] : (0:ℂ) ≤ 1/3)
  · intro k
    have tp : (P k).trace = 1 := by
      fin_cases k <;> norm_num [Matrix.trace,Fin.sum_univ_three,P,amp]
    rw [Matrix.trace_smul]
    unfold R
    rw [Matrix.trace_kronecker,tp]
    norm_num
  · intro k i j
    simp [R,P,prob,amp]
    split <;> norm_num
  · intro k
    rw [Matrix.mul_smul,R_sq]

theorem ternaryAttains : mean₃ ternaryWitness = h₃ := by
  have a (k : Fin 3) : vnEntropyC (ternaryWitness.ps k).1 = Real.log 3 := by
    have b : ternaryWitness.X k * ternaryWitness.X k =
        ((↑((1:ℝ)/3)):ℂ) • ternaryWitness.X k := by
      change ((1:ℂ)/3) • R k * ((1:ℂ)/3) • R k = _
      rw [Matrix.smul_mul,Matrix.mul_smul,R_sq]
      push_cast
      rfl
    rw [vnEntropyC_eq_neg_log_of_scaled_idem _ (by norm_num) (ternaryWitness.tr k) b,
      Real.log_div (by norm_num) (by norm_num), Real.log_one]
    ring
  simp only [mean₃,diag₃,a,h₃,Fin.sum_univ_three]
  ring

-- The three remaining columns are fully supported, so a later certain
-- label is incompatible with any stochastic postprocessing.
theorem ternaryNoDivider (d : Fin 3 × Fin 3 → ℝ) (hd : ∀ i, 0 ≤ d i)
    (yes : (∑ i, d i * (prob 0 i.2 / 3)) = 1)
    (no : (∑ i, d i * (prob 1 i.2 / 3)) = 0) : False := by
  have pos (i : Fin 3 × Fin 3) : 0 < prob 1 i.2 / 3 := by
    unfold prob
    split <;> norm_num
  have h := (Finset.sum_eq_zero_iff_of_nonneg (s:=Finset.univ)
    (fun i _ => mul_nonneg (hd i) (pos i).le)).mp no
  have zero (i) : d i = 0 :=
    (mul_eq_zero.mp (h i (Finset.mem_univ _))).resolve_right (pos i).ne'
  simp [zero] at yes

theorem ternarySeparation : Nonempty Ternary ∧
    (∀ z : Ternary, mean₃ ternaryWitness ≤ mean₃ z) ∧
    1 < mean₃ ternaryWitness ∧ mean₃ ternaryWitness < Real.log 3 / Real.log 2 := by
  rw [ternaryAttains]
  exact ⟨⟨ternaryWitness⟩,ternaryLower,ternaryGap⟩

end
end IndexEntropy
#print axioms IndexEntropy.relative_bound
#print axioms IndexEntropy.indexFormula
#print axioms IndexEntropy.separating
#print axioms IndexEntropy.forcedBlock
#print axioms IndexEntropy.biasedNoDivider
#print axioms IndexEntropy.tyBridge
#print axioms IndexEntropy.ternarySeparation
#print axioms IndexEntropy.ternaryNoDivider
