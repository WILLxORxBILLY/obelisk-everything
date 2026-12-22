import Geometry
import Prices
import Counts
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [Fintype B] [DecidableEq B]

def biases (u : Ket D) (f : X D → B) (y : X D) (l : B) := bias u (part f y l)
def factors (u : Ket D) (f : X D → B) : Prop :=
  ∀ y, ∀ i ∈ hood y, corr u (false,i) (true,y) =
    response u (part f y (f i)) i * other (biases u f y) (f i)
def keep (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) :=
  hood y \ discarded f (biases u f) (η^2) L y
def groupK (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) (l : B) :=
  (keep u f η L y).filter fun x => f x = l

omit [Fintype B] in
lemma sizeK (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) (l : B) :
    (groupK u f η L y l).card ≤ L := by
  by_cases z : (groupK u f η L y l).Nonempty
  · obtain ⟨x,hx⟩ := z
    obtain ⟨h0,rfl⟩ := mem_filter.mp hx
    obtain ⟨a,d⟩ := mem_sdiff.mp h0
    have m : groupK u f η L y (f x) ⊆ part f y (f x) := filter_subset_filter _ sdiff_subset
    exact (card_le_card m).trans (le_of_not_gt (fun t => d (mem_filter.mpr ⟨a,Or.inl t⟩)))
  · simp [not_nonempty_iff_eq_empty.mp z]

omit [Fintype B] in
lemma quietGram (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B)
    (η : ℝ) (hp : 0 < η) (L : ℕ) (y : X D) (l : B)
    (low : 1 - biases u f y l ^ 2 ≤ η^2)
    (i : X D) (hi : i ∈ groupK u f η L y l) (j : X D) (_ : j ∈ groupK u f η L y l)
    (ne : i ≠ j) : |⟪leftZ u i,leftZ u j⟫_ℝ| ≤ η := by
  obtain ⟨a,rfl⟩ := mem_filter.mp hi
  obtain ⟨a,b⟩ := mem_sdiff.mp a
  have q : y ∈ quiet f (biases u f) (η^2) i := mem_filter.mpr ⟨revH a,low⟩
  have fail : ¬ quiet f (biases u f) (η^2) i ⊆ hood i ∩ hood j := by
    intro sub
    exact b (mem_filter.mpr ⟨a,Or.inr ⟨q,(card_le_card sub).trans (hoodOverlap i j ne)⟩⟩)
  obtain ⟨z,hz,nz⟩ := not_subset.mp fail
  obtain ⟨m,r⟩ := mem_filter.mp hz
  have p := separatedGram u hu (part f z (f i)) i j (mem_filter.mpr ⟨revH m,rfl⟩)
    (fun h => nz (mem_inter.mpr ⟨m,revH (mem_filter.mp h).1⟩))
  exact (sq_le_sq₀ (abs_nonneg _) hp.le).mp (p.trans r)

theorem oneGroup (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (fac : factors u f)
    (η q : ℝ) (hp : 0 < η) (hq : 0 < q) (L : ℕ) (y : X D) (l : B) :
    (∑ i ∈ groupK u f η L y l, corr u (false,i) (true,y)) ≤
    q * (groupK u f η L y l).card / 2 +
    (1+η*L) * fee (fun j => 1-biases u f y j ^ 2) (η^2) l / (2*q) +
    (L * (2/η^2)) * fee (fun j => 1-biases u f y j) 1 l := by
  let b := biases u f y
  let s := groupK u f η L y l
  have cap (j) : 0 ≤ b j ∧ b j ≤ 1 := ⟨abs_nonneg _,biasCap u hu _⟩
  have lim : (s.card:ℝ) ≤ L := by exact_mod_cast sizeK u f η L y l
  have eq : (∑ i ∈ s, corr u (false,i) (true,y)) =
      (∑ i ∈ s, response u (part f y l) i) * other b l := by
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    obtain ⟨hi,e⟩ := mem_filter.mp hi
    rw [fac y i (mem_sdiff.mp hi).1,e]
  have up : 0 ≤ fee (fun j => 1-b j^2) (η^2) l :=
    mul_nonneg (by nlinarith [(cap l).1,(cap l).2]) (Real.exp_pos _).le
  have up' : 0 ≤ fee (fun j => 1-b j) 1 l :=
    mul_nonneg (by linarith [(cap l).2]) (Real.exp_pos _).le
  change (∑ i ∈ s, _) ≤ q*s.card/2+(1+η*L)*fee (fun j => 1-b j^2) (η^2) l/(2*q) +
    (L*(2/η^2))*fee (fun j => 1-b j) 1 l
  rw [eq]
  by_cases low : 1-b l^2 ≤ η^2
  · refine le_trans ?_ (le_add_of_nonneg_right (by positivity))
    obtain ⟨v,hv,e⟩ := tangent u hu (part f y l)
    simp_rw [e]
    refine young _ _ _ _ _ _ _ (by positivity) (by positivity) up hq ?_ (smallPrice b cap _ l low)
    have m := gram s (leftZ u) v η hp.le (fun i _ => (normP _ _).trans hu)
      (quietGram u hu f η hp L y l low)
    refine m.trans ?_
    change ‖v‖^2 = 1 - b l ^ 2 at hv
    rw [← hv]
    gcongr
  · refine le_trans ?_ (le_add_of_nonneg_left (by positivity))
    have t : (∑ i ∈ s, response u (part f y l) i) ≤ L := by
      have a := sum_le_card_nsmul s (response u (part f y l)) 1 (fun i _ => by
        simpa [response,leftZ,normP,norm_smul,parityNorm,hu] using
          abs_real_inner_le_norm (leftZ u i) (Complex.I • parity (part f y l) u))
      simpa only [nsmul_eq_mul,mul_one] using a.trans (by simpa using lim : s.card • (1:ℝ) ≤ L)
    rw [mul_assoc (L:ℝ)]
    exact mul_le_mul t (highPrice b cap _ (by positivity) l (le_of_not_ge low))
      (prod_nonneg fun i _ => (cap i).1) (by positivity)

theorem starBlock (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (fac : factors u f)
    (η q : ℝ) (hp : 0 < η) (hq : 0 < q) (L : ℕ) (y : X D) :
    (∑ i ∈ keep u f η L y, corr u (false,i) (true,y)) ≤
    q * Fintype.card D / 2 + (1+η*L) * Real.exp (η^2-1) / (2*q) + L*(2/η^2) := by
  have h := sum_le_sum (s := univ) fun l _ => oneGroup u hu f fac η q hp hq L y l
  have e : (∑ l, ((groupK u f η L y l).card:ℝ)) ≤ Fintype.card D := by
    have t := sum_fiberwise (keep u f η L y) f (fun _ => (1:ℝ))
    simp only [sum_const,nsmul_eq_mul,mul_one] at t
    rw [show (∑ l, ((groupK u f η L y l).card:ℝ)) = _ from t]
    exact_mod_cast (card_le_card (show keep u f η L y ⊆ hood y from sdiff_subset)).trans_eq (deg y)
  conv_lhs at h => unfold groupK; rw [sum_fiberwise]
  simp only [sum_add_distrib,← sum_div,← mul_sum] at h
  refine h.trans (add_le_add (add_le_add ?_ ?_) ?_)
  · gcongr
  · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (totalFee _ _) (by positivity))
      (by positivity)
  · have z := totalFee (fun j => 1-biases u f y j) 1
    rw [sub_self,Real.exp_zero] at z
    exact mul_le_of_le_one_right (by positivity) z
