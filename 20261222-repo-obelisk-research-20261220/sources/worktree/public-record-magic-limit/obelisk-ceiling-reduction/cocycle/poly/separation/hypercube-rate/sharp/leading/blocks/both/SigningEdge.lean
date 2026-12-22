import Locality
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

def H (b : Edge D → ℂ) := ∑ e, gate b e
def count (D : Type) [DecidableEq D] [Fintype D] : ℝ := Fintype.card (Edge D)
def energy (v : Ket D) := ∑ e : Edge D, corr v (l e) (r e)

lemma total [Nonempty D] (v : Ket D) : energy v = count D * payoff (edges D) v := by
  have e : energy v = ∑ y, ∑ x ∈ hood y, corr v (false,x) (true,y) := by
    unfold energy
    rw [Fintype.sum_prod_type]
    exact sum_congr rfl fun y _ => by rw [hood,sum_image (inj y).injOn]; rfl
  rw [e,payoffEdges,profileByStar,count,Fintype.card_prod,Nat.cast_mul]
  field_simp

lemma gateHerm (b : Edge D → ℂ) (h : ∀ e, conj (b e) = -b e) (e : Edge D) :
    (gate b e).IsSymmetric := by
  intro u v
  have z : P (r e) (P (l e) v) = -P (l e) (P (r e) v) := by
    ext x
    have a : tip e ∈ hood e.1 := inside e
    simp [P,r,l,shift,a,phaseBool]
  change ⟪b e • P (l e) (P (r e) u),v⟫_ℂ = ⟪u,b e • P (l e) (P (r e) v)⟫_ℂ
  rw [inner_smul_left,inner_smul_right,moveP,moveP,z,inner_neg_right]
  simp [h]

lemma herm (b : Edge D → ℂ) (h : ∀ e, conj (b e) = -b e) : (H b).IsSymmetric := by
  intro u v
  simp only [H,LinearMap.sum_apply,sum_inner,inner_sum]
  exact sum_congr rfl fun e _ => gateHerm b h e u v

theorem align (v : Ket D) : ∃ b : Edge D → ℂ, (∀ e, ‖b e‖ = 1) ∧
    (∀ e, conj (b e) = -b e) ∧ ‖⟪v,H b v⟫_ℂ‖ = energy v := by
  let q := fun e : Edge D => ⟪v,pairOp (l e) (r e) v⟫_ℂ
  let b := fun e => if 0 ≤ (q e).re then Complex.I else -Complex.I
  refine ⟨b,fun e => by unfold b; split <;> simp,fun e => by unfold b; split <;> simp,?_⟩
  have a (e) : ⟪v,gate b e v⟫_ℂ = (corr v (l e) (r e) : ℂ) := by
    have m : r e ∈ nb (l e) := (support _ _).mpr ⟨by simp [l,r],(near _ _).mp (inside e)⟩
    obtain ⟨p,t⟩ := pairReal v (l e) (r e)
    have j : q e = ((q e).re : ℂ) := p
    have d : |(q e).re| = corr v (l e) (r e) := t
    rw [← d]
    change ⟪v,b e • P (l e) (P (r e) v)⟫_ℂ = _
    have eq : ⟪v,Complex.I • P (l e) (P (r e) v)⟫_ℂ = q e := by
      simp only [q,pairOp,ite_eq_left m]
    unfold b
    split_ifs with h
    · rw [eq,abs_of_nonneg h]; exact j
    · rw [neg_smul,inner_neg_right,eq,abs_of_neg (lt_of_not_ge h),Complex.ofReal_neg]
      exact congrArg Neg.neg j
  have pos : 0 ≤ energy v := sum_nonneg fun _ _ => norm_nonneg _
  rw [H,LinearMap.sum_apply,inner_sum]
  simp only [a,← Complex.ofReal_sum]
  exact (Complex.norm_real _).trans (Real.norm_eq_abs _ |>.trans (abs_of_nonneg pos))

def branch (v : Ket D) : Prop :=
  ∃ (U : Op (Ket D)) (f : X D → Spin), (∀ x, ip (f x) (f x) = 1) ∧
    v = U (tens f) ∧ (∀ x, ‖U x‖ = ‖x‖) ∧
    ∀ b : Edge D → ℂ, (∀ e, ‖b e‖ = 1) → (∀ e, conj (b e) = -b e) →
      ∃ c : Edge D → ℂ, (∀ e, ‖c e‖ = 1) ∧ (∀ e, conj (c e) = -c e) ∧
      ∀ x, H b (U x) = U (H c x)

lemma primalBranch (f : X D → Spin) (hf : ∀ x, ip (f x) (f x) = 1) : branch (tens f) :=
  ⟨1,f,hf,rfl,fun _ => rfl,fun b hb h => ⟨b,hb,h,fun _ => rfl⟩⟩

def price (n k : ℕ) (t : ℝ) :=
  count (Dim n) * (productValue n / root n + t) +
    (2*k:ℝ)*(Fintype.card (Dim n):ℝ)^3*t⁻¹

lemma branchBound (n : ℕ) (v : Ket (Dim n)) (hv : branch v) (b : Edge (Dim n) → ℂ)
    (hb : ∀ e, ‖b e‖ = 1) (h : ∀ e, conj (b e) = -b e) (k : ℕ) (t : ℝ) (ht : 0 < t) :
    ‖(H b ^ k) v‖ ≤ price n k t ^ k := by
  obtain ⟨U,f,hf,rfl,un,tr⟩ := hv
  obtain ⟨c,hc,h',m⟩ := tr b hb h
  have trans (i : ℕ) : (H b ^ i) (U (tens f)) = U ((H c ^ i) (tens f)) := by
    induction i with
    | zero => simp
    | succ i ih => rw [pow_succ',pow_succ' (H c),mul_apply_eq_comp,mul_apply_eq_comp,ih,m]
  rw [trans,un]
  refine (concentration (gate c) (herm c h') _ _ _ (independent c hc f hf)
    k _ degClose t ht).trans ?_
  have nn : 0 ≤ energy (tens f) := sum_nonneg fun _ _ => norm_nonneg _
  have hr : 0 < root n := by unfold root; positivity
  have ub : energy (tens f) ≤ count (Dim n)*(productValue n/root n) := by
    rw [total]
    apply mul_le_mul_of_nonneg_left _ (by unfold count; positivity)
    rw [le_div_iff₀ hr,mul_comm]; exact productUpper _ f hf
  simp only [charge,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow]
  change (energy (tens f)+count (Dim n)*t+_)^k ≤ _
  unfold price
  rw [mul_add (count _)]
  apply pow_le_pow_left₀ (by unfold count; positivity)
  gcongr
end Cube.Both
