import IndexEntropy

/-!
Saturation at a fixed display cut. Conditional states are represented by
their normalized spectra and display probabilities. Values at empty blocks
are irrelevant, and every claim of rigidity is restricted to positive mass.
-/
namespace SaturationRigidity
open Matrix IndexEntropy
open scoped ComplexOrder
open ObeliskV6.Analysis.Information.VonNeumannOneBit
open ObeliskV6.Analysis.Information.SystemONormalForm
open Obelisk.Substrate.FiniteInclusionIndex
noncomputable section

def bits (x : ℝ) := Real.log x / Real.log 2
theorem ln2 : 0 < Real.log 2 := Real.log_pos (by norm_num)

section Scalar
variable {I : Type} [Fintype I]
def entropy (q : I → ℝ) := (∑ i, eta (q i)) / Real.log 2
def uniformKL (q : I → ℝ) :=
  (∑ i, q i * Real.log (q i * (Fintype.card I : ℝ))) / Real.log 2

theorem entropy_nonneg (q : I → ℝ) (pos : ∀ i, 0 ≤ q i) (tot : ∑ i, q i = 1) :
    0 ≤ entropy q := by
  apply div_nonneg _ ln2.le
  simpa [eta] using ent_lower q pos 1 tot

variable [Nonempty I]
theorem size_pos (I : Type) [Fintype I] [Nonempty I] :
    0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos

theorem kl_formula (q : I → ℝ) (tot : ∑ i, q i = 1) :
    uniformKL q = bits (Fintype.card I) - entropy q := by
  have step (i : I) :
      q i * Real.log (q i * Fintype.card I) =
      q i * Real.log (Fintype.card I) - eta (q i) := by
    by_cases h : q i = 0
    · simp [h]
    rw [Real.log_mul h (size_pos I).ne']
    unfold eta
    ring
  unfold uniformKL bits entropy
  simp_rw [step]
  rw [Finset.sum_sub_distrib,← Finset.sum_mul,tot,one_mul,sub_div]

theorem kl_nonneg (q : I → ℝ) (pos : ∀ i, 0 ≤ q i) (tot : ∑ i, q i = 1) :
    0 ≤ uniformKL q := by
  rw [kl_formula q tot,sub_nonneg]
  apply div_le_div_of_nonneg_right _ ln2.le
  simpa [eta] using ent_upper q pos 1 tot

theorem tangent_eq {x c : ℝ} (hx : 0 ≤ x) (hc : 0 < c) :
    c - x - x * Real.log c - eta x = 0 ↔ x = c := by
  constructor
  · intro h
    by_contra ne
    rcases hx.eq_or_lt with e|p
    · simp [← e] at h
      exact hc.ne' h
    · linarith [strictTangent p hc ne]
  · rintro rfl
    unfold eta
    ring

theorem kl_zero (q : I → ℝ) (pos : ∀ i, 0 ≤ q i) (tot : ∑ i, q i = 1) :
    uniformKL q = 0 ↔ ∀ i, q i = 1 / (Fintype.card I : ℝ) := by
  let c := 1 / (Fintype.card I : ℝ)
  have cp : 0 < c := div_pos one_pos (size_pos I)
  let f := fun i => c - q i - q i * Real.log c - eta (q i)
  have nn (i : I) : 0 ≤ f i := sub_nonneg.mpr (tangent (pos i) cp)
  have eq : uniformKL q = (∑ i, f i) / Real.log 2 := by
    rw [kl_formula q tot]
    unfold f bits entropy c
    rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,Finset.sum_sub_distrib,
      ← Finset.sum_mul,tot,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,
      mul_div_cancel₀ _ (size_pos I).ne',Real.log_div one_ne_zero (size_pos I).ne',Real.log_one]
    ring
  rw [eq,div_eq_zero_iff,or_iff_left ln2.ne',
    Finset.sum_eq_zero_iff_of_nonneg (fun i _ => nn i)]
  exact ⟨fun h i => (tangent_eq (pos i) cp).mp (h i (Finset.mem_univ i)),
    fun h i _ => (tangent_eq (pos i) cp).mpr (h i)⟩
end Scalar

section Normalization
variable {I : Type} [Fintype I]
def normalize (t : ℝ) (v : I → ℝ) := fun i => v i / t

theorem normalized_total (t : ℝ) (v : I → ℝ) (tot : ∑ i, v i = t) (ht : 0 < t) :
    ∑ i, normalize t v i = 1 := by
  unfold normalize
  rw [← Finset.sum_div,tot,div_self ht.ne']

theorem weighted_entropy (t : ℝ) (v : I → ℝ) (pos : ∀ i, 0 ≤ v i) (tot : ∑ i, v i = t) :
    t * entropy (normalize t v) =
      ((∑ i, eta (v i)) - eta t) / Real.log 2 := by
  have ht : 0 ≤ t := tot ▸ Finset.sum_nonneg (fun i _ => pos i)
  rcases ht.eq_or_lt with z|p
  · have zero := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => pos i)).mp (tot.trans z.symm)
    simp [← z,fun i => zero i (Finset.mem_univ i)]
  have eq (i : I) : eta (v i) =
      t * eta (normalize t v i) - t * Real.log t * normalize t v i := by
    unfold normalize
    rw [← eta_mul p (div_nonneg (pos i) p.le)]
    simp [mul_div_cancel₀ _ p.ne']
  simp_rw [eq]
  rw [Finset.sum_sub_distrib,← Finset.mul_sum,← Finset.mul_sum, normalized_total t v tot p]
  unfold entropy eta
  ring
end Normalization

section Blocks
variable {I : Type} [Fintype I] [DecidableEq I]
def visible (X : Matrix I I ℂ) := normalize X.trace.re (fun i => (X i i).re)
def conditionalS {X : Matrix I I ℂ} (h : X.PosSemidef) :=
  entropy (normalize X.trace.re h.1.eigenvalues)

omit [DecidableEq I] in
theorem diag_total (X : Matrix I I ℂ) :
    ∑ i, (X i i).re = X.trace.re := by simp [Matrix.trace]

theorem eig_total {X : Matrix I I ℂ} (h : X.PosSemidef) :
    ∑ i, h.1.eigenvalues i = X.trace.re := by
  rw [h.1.trace_eq_sum_eigenvalues]
  simp

omit [DecidableEq I] in
theorem mass_nn {X : Matrix I I ℂ} (h : X.PosSemidef) :
    0 ≤ X.trace.re := (Complex.nonneg_iff.mp h.trace_nonneg).1

omit [DecidableEq I] in
theorem visible_nn {X : Matrix I I ℂ} (h : X.PosSemidef) (i : I) :
    0 ≤ visible X i :=
  div_nonneg (Complex.nonneg_iff.mp h.diag_nonneg).1 (mass_nn h)

variable [Nonempty I]
def gap {X : Matrix I I ℂ} (h : X.PosSemidef) (r : ℝ) :=
  X.trace.re * (bits (r / (Fintype.card I : ℝ)) + uniformKL (visible X) + conditionalS h)

theorem block_gap {X : Matrix I I ℂ} (h : X.PosSemidef) (r : ℝ) (hr : 0 < r) :
    gap h r = X.trace.re * bits r - (diagonalEntropy X - vnEntropyC h.1) / Real.log 2 := by
  have v := weighted_entropy X.trace.re (fun i => (X i i).re)
    (fun i => (Complex.nonneg_iff.mp (h.diag_nonneg (i:=i))).1) (diag_total X)
  have s := weighted_entropy X.trace.re _ h.eigenvalues_nonneg (eig_total h)
  change X.trace.re * entropy (visible X) = (diagonalEntropy X - eta X.trace.re) / _ at v
  change X.trace.re * conditionalS h = (vnEntropyC h.1 - eta X.trace.re) / _ at s
  have k : X.trace.re * uniformKL (visible X) =
      X.trace.re * (bits (Fintype.card I) - entropy (visible X)) := by
    rcases (mass_nn h).eq_or_lt with a|a
    · rw [← a,zero_mul,zero_mul]
    · rw [kl_formula (visible X) (normalized_total _ _ (diag_total X) a)]
  have l : bits (r / (Fintype.card I : ℝ)) = bits r - bits (Fintype.card I) := by
    unfold bits
    rw [Real.log_div hr.ne' (size_pos I).ne',sub_div]
  unfold gap
  rw [l,mul_add,mul_add,k,mul_sub,mul_sub,v,s]
  ring

def Saturates {X : Matrix I I ℂ} (h : X.PosSemidef) (r : ℝ) :=
  (Fintype.card I : ℝ) = r ∧
  (∀ i, visible X i = 1 / (Fintype.card I : ℝ)) ∧ conditionalS h = 0

theorem block_rigidity {X : Matrix I I ℂ} (h : X.PosSemidef) (r : ℝ)
    (hr : (Fintype.card I : ℝ) ≤ r) :
    0 ≤ gap h r ∧ (gap h r = 0 ↔ (0 < X.trace.re → Saturates h r)) := by
  unfold gap
  rcases (mass_nn h).eq_or_lt with a|a
  · simp [← a]
  have tot : ∑ i, visible X i = 1 := normalized_total _ _ (diag_total X) a
  have k := kl_nonneg _ (visible_nn h) tot
  have s : 0 ≤ conditionalS h := entropy_nonneg _
    (fun i => div_nonneg (h.eigenvalues_nonneg i) a.le)
    (normalized_total _ _ (eig_total h) a)
  have u : 1 ≤ r / (Fintype.card I : ℝ) := (one_le_div (size_pos I)).mpr hr
  have l : 0 ≤ bits (r / (Fintype.card I : ℝ)) := div_nonneg (Real.log_nonneg u) ln2.le
  refine ⟨mul_nonneg a.le (add_nonneg (add_nonneg l k) s),?_⟩
  rw [mul_eq_zero,or_iff_right a.ne', imp_iff_right a]
  constructor
  · intro z
    refine ⟨?_,(kl_zero _ (visible_nn h) tot).mp (by linarith),by linarith⟩
    by_contra ne
    have pos := Real.log_pos ((one_lt_div (size_pos I)).mpr (lt_of_le_of_ne hr ne))
    have lt : 0 < bits (r / (Fintype.card I : ℝ)) := div_pos pos ln2
    linarith
  · rintro ⟨e,uniform,pure⟩
    rw [← e,div_self (size_pos I).ne', (kl_zero _ (visible_nn h) tot).mpr uniform,pure]
    simp [bits]
end Blocks

section Main
variable {J : Type} [Fintype J] [DecidableEq J] [Nonempty J]
variable (κ : J → Type) [∀ j, Fintype (κ j)] [∀ j, DecidableEq (κ j)] [∀ j, Nonempty (κ j)]
variable (w : J → ℝ) (hw : ∀ j, 0 < w j)
variable (ρ : ∀ j, Matrix (κ j) (κ j) ℂ) (h : ∀ j, (ρ j).PosSemidef)
variable (mass : ∑ j, (ρ j).trace.re = 1)
local notation "idx" => finiteCompleteIndex (data κ w hw)

theorem size_le (j : J) : (Fintype.card (κ j) : ℝ) ≤ idx := by
  rw [indexFormula]
  exact Finset.le_sup' (fun i => (Fintype.card (κ i) : ℝ)) (Finset.mem_univ j)

include mass in
theorem gap_identity :
    bits idx - dephasingRelative κ ρ h =
      ∑ j, (ρ j).trace.re * (bits (idx / (Fintype.card (κ j) : ℝ)) +
        uniformKL (visible (ρ j)) + conditionalS (h j)) := by
  have pos : 0 < idx :=
    (size_pos (κ (Classical.arbitrary J))).trans_le (size_le κ w hw _)
  change _ = ∑ j, gap (h j) idx
  simp_rw [block_gap _ _ pos]
  rw [Finset.sum_sub_distrib,← Finset.sum_mul,← Finset.sum_div,mass,one_mul,relative_eq]
  rfl

include mass in
theorem saturation_iff :
    dephasingRelative κ ρ h = bits idx ↔
      ∀ j, 0 < (ρ j).trace.re →
        (Fintype.card (κ j) : ℝ) = idx ∧
        (∀ i, visible (ρ j) i = 1 / (Fintype.card (κ j) : ℝ)) ∧
        conditionalS (h j) = 0 := by
  rw [eq_comm,← sub_eq_zero,gap_identity κ w hw ρ h mass]
  change (∑ j, gap (h j) idx) = 0 ↔ ∀ j, 0 < (ρ j).trace.re → Saturates (h j) idx
  have b (j : J) := block_rigidity (h j) _ (size_le κ w hw j)
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun j _ => (b j).1)]
  exact ⟨fun H j => (b j).2.mp (H j (Finset.mem_univ _)),fun H j _ => (b j).2.mpr (H j)⟩
end Main

section Operational
variable {I K : Type} [Fintype I] [DecidableEq I] [Nonempty I] [Fintype K]
variable (E X : K → Matrix I I ℂ) (he : ∀ k, (E k).PosSemidef)
variable (hx : ∀ k, (X k).PosSemidef)
variable (tr : ∀ k, (X k).trace.re = 1) (get : ∀ k, E k * X k = X k)
variable (total : ∑ k, (E k).trace.re = (Fintype.card I : ℝ))

-- Zero error for all d distinct labels fixes the state entropy of every competitor.
include he tr get total in
omit [Nonempty I] in
theorem full_return (count : Fintype.card K = Fintype.card I) :
    ∀ k, vnEntropyC (hx k).1 = 0 := by
  have up := Finset.sum_le_sum (s := Finset.univ)
    (fun k _ => budget (he k) (hx k) (get k) (show (0:ℝ) < 1 by norm_num))
  simp only [tr,mul_one,Real.log_one,mul_zero,sub_zero,Finset.sum_sub_distrib,total,
    Finset.sum_const,Finset.card_univ,nsmul_eq_mul,count,sub_self] at up
  have lo (k : K) : 0 ≤ vnEntropyC (hx k).1 := by
    have l := ent_lower _ (hx k).eigenvalues_nonneg 1 ((eig_total (hx k)).trans (tr k))
    simpa [eta,vnEntropyC] using l
  have eq := le_antisymm up (Finset.sum_nonneg (fun k _ => lo k))
  exact fun k => (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => lo i)).mp eq k (Finset.mem_univ _)

omit [DecidableEq I] in
theorem flat_entropy (Y : Matrix I I ℂ)
    (f : ∀ i, (Y i i).re = 1 / (Fintype.card I : ℝ)) :
    diagonalEntropy Y = Real.log (Fintype.card I) := by
  unfold diagonalEntropy
  simp_rw [f]
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  unfold eta
  rw [Real.log_div one_ne_zero (size_pos I).ne',Real.log_one]
  field_simp [(size_pos I).ne']
  ring

-- One state per label, or one representative from each recovery class.
-- A competitor may use every dimension of I, with no algebra restriction.
include he tr get total in
theorem flat_lower (p : K → ℝ) (pp : ∀ k, 0 < p k) (pt : ∑ k, p k = 1)
    (flat : ∀ k i, (X k i i).re = 1 / (Fintype.card I : ℝ)) :
    entropy p ≤ ∑ k, p k * ((diagonalEntropy (X k) - vnEntropyC (hx k).1) / Real.log 2) := by
  let d : ℝ := Fintype.card I
  have dp : 0 < d := size_pos I
  have point (k : K) :
      eta (p k) + p k - (E k).trace.re / d ≤
      p k * (diagonalEntropy (X k) - vnEntropyC (hx k).1) := by
    have b := budget (he k) (hx k) (get k) (div_pos one_pos (mul_pos dp (pp k)))
    rw [tr k, Real.log_div one_ne_zero (mul_pos dp (pp k)).ne',
      Real.log_one,Real.log_mul dp.ne' (pp k).ne'] at b
    have z := mul_le_mul_of_nonneg_left b (pp k).le
    rw [mul_sub,mul_sub,show p k * ((E k).trace.re * (1 / (d * p k))) =
      (E k).trace.re / d by field_simp [dp.ne',(pp k).ne']] at z
    rw [flat_entropy _ (flat k)]
    change _ ≤ p k * (Real.log d - _)
    unfold eta
    linarith
  have a := Finset.sum_le_sum (s := Finset.univ) (fun k _ => point k)
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.sum_div,pt,total,
    show (Fintype.card I : ℝ) / d = 1 from div_self dp.ne',add_sub_cancel_right] at a
  simp_rw [← mul_div_assoc]
  rw [← Finset.sum_div]
  exact div_le_div_of_nonneg_right a ln2.le

-- No larger-algebra competitor can improve a flat balanced r-label code
-- once an r-block realization attains this bound.
include he tr get total in
theorem balanced [Nonempty K]
    (flat : ∀ k i, (X k i i).re = 1 / (Fintype.card I : ℝ)) :
    bits (Fintype.card K) ≤
      ∑ k, (1 / (Fintype.card K : ℝ)) *
        ((diagonalEntropy (X k) - vnEntropyC (hx k).1) / Real.log 2) := by
  let p : K → ℝ := fun _ => 1 / (Fintype.card K : ℝ)
  have pp (k : K) : 0 < p k := div_pos one_pos (size_pos K)
  have pt : ∑ k, p k = 1 := by
    rw [show (∑ k, p k) = ∑ _k : K, 1 / (Fintype.card K : ℝ) from rfl,
      Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_div_cancel₀ _ (size_pos K).ne']
  have s := (kl_zero p (fun k => (pp k).le) pt).mpr (fun _ => rfl)
  rw [kl_formula p pt,sub_eq_zero] at s
  rw [s]
  exact flat_lower E X he hx tr get total p pp pt flat
end Operational

section Rival
abbrev Four := Matrix (Fin 4) (Fin 4) ℂ
-- Two perfectly distinguishable labels, with frequencies 1/4 and 3/4.
-- Equal display laws, no restriction on an alternative's residual partition.
structure Contest where
  E : Bool → Four
  X : Bool → Four
  he : ∀ b, (E b).PosSemidef
  hx : ∀ b, (X b).PosSemidef
  one : E false + E true = 1
  tr : ∀ b, (X b).trace.re = 1
  hit : ∀ b, E b * X b = X b
  flat : ∀ b i, (X b i i).re = 1/4

def prior (b : Bool) : ℝ := if b then 3/4 else 1/4
def mean (z : Contest) := ∑ b, prior b *
  ((diagonalEntropy (z.X b) - vnEntropyC (z.hx b).1) / Real.log 2)

theorem rival_lower (z : Contest) : h₂ (1/4) ≤ mean z := by
  have t : ∑ b, (z.E b).trace.re = (Fintype.card (Fin 4) : ℝ) := by
    have a := congrArg (fun m : Four => m.trace.re) z.one
    simpa [Fintype.sum_bool,add_comm] using a
  have v : entropy prior = h₂ (1/4) := by
    norm_num [entropy,prior,h₂,Fintype.sum_bool,add_comm]
  rw [← v]
  exact flat_lower z.E z.X z.he z.hx z.tr z.hit t prior
    (fun b => by cases b <;> norm_num [prior])
    (by norm_num [Fintype.sum_bool,prior]) (fun b i => by simpa using z.flat b i)

-- An orthogonal projector of trace t with constant diagonal.
structure Frame (t : ℝ) where
  P : Four
  herm : Pᴴ = P
  sq : P * P = P
  diag : ∀ i, P i i = (t : ℂ)/4

def Frame.other {t : ℝ} (f : Frame t) : Frame (4-t) where
  P := 1 - f.P
  herm := by rw [Matrix.conjTranspose_sub,Matrix.conjTranspose_one,f.herm]
  sq := by rw [sub_mul,one_mul,mul_sub,mul_one,f.sq,sub_self,sub_zero]
  diag := by intro i; simp [f.diag]; ring

variable {t : ℝ} (f : Frame t)
def state := ((t:ℂ)⁻¹) • f.P

theorem frame_ps : f.P.PosSemidef := by
  simpa only [f.herm,f.sq] using Matrix.posSemidef_conjTranspose_mul_self f.P

theorem state_ps (ht : 0 < t) : (state f).PosSemidef := by
  apply (frame_ps f).smul
  rw [← Complex.ofReal_inv]
  simp [Complex.nonneg_iff,ht.le]

theorem state_flat (ht : 0 < t) (i : Fin 4) : (state f i i).re = 1/4 := by
  have t0 : (t:ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  unfold state
  rw [Matrix.smul_apply,f.diag,smul_eq_mul,← mul_div_assoc,inv_mul_cancel₀ t0]
  norm_num

theorem state_trace (ht : 0 < t) : (state f).trace.re = 1 := by
  rw [← diag_total]
  simp_rw [state_flat f ht]
  norm_num

theorem state_entropy (ht : 0 < t) (ps : (state f).PosSemidef) :
    vnEntropyC ps.1 = Real.log t := by
  have sq : state f * state f = ((↑(t⁻¹):ℂ)) • state f := by
    unfold state
    rw [Matrix.smul_mul,Matrix.mul_smul,f.sq,Complex.ofReal_inv]
  rw [vnEntropyC_eq_neg_log_of_scaled_idem _ (inv_pos.mpr ht) (state_trace f ht) sq,
    Real.log_inv,neg_neg]

def play (ht : 0 < t) (hu : t < 4) : Contest where
  E := fun b => if b then f.other.P else f.P
  X := fun b => if b then state f.other else state f
  he := by intro b; cases b; exact frame_ps f; exact frame_ps f.other
  hx := by intro b; cases b; exact state_ps f ht; exact state_ps f.other (by linarith)
  one := by simp [Frame.other]
  tr := by intro b; cases b; exact state_trace f ht; exact state_trace f.other (by linarith)
  hit := by intro b; cases b <;> simp [state,f.sq,f.other.sq]
  flat := by
    intro b i
    cases b
    · exact state_flat f ht i
    · exact state_flat f.other (by linarith) i

theorem play_cost (ht : 0 < t) (hu : t < 4) :
    mean (play f ht hu) =
      ((Real.log 4 - Real.log t) + 3*(Real.log 4 - Real.log (4-t))) / (4*Real.log 2) := by
  let z := play f ht hu
  have e (b : Bool) : diagonalEntropy (z.X b) = Real.log 4 := by
    rw [flat_entropy _ (by simpa using z.flat b)]
    norm_num
  have a : vnEntropyC (z.hx false).1 = Real.log t := state_entropy f ht (z.hx false)
  have c : vnEntropyC (z.hx true).1 = Real.log (4-t) :=
    state_entropy f.other (by linarith) (z.hx true)
  change mean z = _
  rw [mean,Fintype.sum_bool,e,e,a,c]
  simp only [prior, Bool.false_eq_true, ite_false, ite_true]
  ring

def narrow : Frame 2 where
  P := Matrix.of fun i j => if i.val / 2 = j.val / 2 then 1/2 else 0
  herm := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num
  sq := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp only [Matrix.mul_apply,Fin.sum_univ_four] <;> norm_num
  diag := by intro i; norm_num

def wide : Frame 1 where
  P := Matrix.of fun _ _ => 1/4
  herm := by ext i j; norm_num
  sq := by ext i j; norm_num [Matrix.mul_apply,Fin.sum_univ_four]
  diag := by intro i; norm_num

def restricted := play narrow (by norm_num) (by norm_num)
def expanded := play wide (by norm_num) (by norm_num)

theorem log_four : Real.log 4 = 2 * Real.log 2 := by
  rw [show (4:ℝ) = 2^2 by norm_num,Real.log_pow]; norm_num

theorem restricted_cost : mean restricted = bits 2 := by
  unfold restricted
  rw [play_cost,log_four,show (4:ℝ)-2 = 2 by norm_num]
  unfold bits
  ring

theorem expanded_cost : mean expanded = h₂ (1/4) := by
  unfold expanded h₂ eta
  rw [play_cost,show (4:ℝ)-1 = 3 by norm_num,show (1:ℝ)-1/4 = 3/4 by norm_num,
    Real.log_div (by norm_num) (by norm_num),Real.log_div (by norm_num) (by norm_num),Real.log_one]
  ring

theorem sharp_undercut :
    (∀ z : Contest, mean expanded ≤ mean z) ∧ mean expanded < mean restricted := by
  rw [expanded_cost,restricted_cost,bits,div_self ln2.ne']
  exact ⟨rival_lower,(binaryGap (by norm_num) (by norm_num) (by norm_num)).2⟩
end Rival
end
end SaturationRigidity
#print axioms SaturationRigidity.gap_identity
#print axioms SaturationRigidity.saturation_iff
#print axioms SaturationRigidity.full_return
#print axioms SaturationRigidity.flat_lower
#print axioms SaturationRigidity.sharp_undercut
#print axioms SaturationRigidity.balanced
