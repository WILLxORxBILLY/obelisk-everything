import Inputs
import Product.Physical
import Product.IntervalGrowth

noncomputable section
namespace Phantom.Product
open Matrix Filter Classical Physical
set_option maxHeartbeats 1400000

def jointWeight {A : Type} [Fintype A] (x z : Vec A) : ℕ :=
  (Finset.univ.filter (fun i => x i ≠ 0 ∨ z i ≠ 0)).card

/-- Joint support for any nonstabilizer Pauli commuting with the checks. -/
def PauliBound {A I J : Type} [Fintype A] [Fintype I] [Fintype J]
    (X : I → Vec A) (Z : J → Vec A) (d : ℕ) : Prop :=
  ∀ x z : Vec A, (∀ j, Z j ⬝ᵥ x = 0) → (∀ i, X i ⬝ᵥ z = 0) →
    ¬ (Generated X x ∧ Generated Z z) → d ≤ jointWeight x z

variable {Q M S R T : Type} [Fintype Q] [Fintype M] [Fintype S] [Fintype R] [Fintype T]
variable {C : Base S R T} {B : Matrix M Q F} {P : Set Q} {k d : ℕ}

theorem joint_distance (hc : Certified C B P k d) :
    PauliBound (xrow C B) (zrow C B P) d := by
  intro x z hX hZ hn
  obtain ⟨p,rfl⟩ := pack_onto x
  obtain ⟨q,rfl⟩ := pack_onto z
  by_cases hg : Generated (xrow C B) (pack p)
  · have hn' : ¬ Generated (zrow C B P) (pack q) := fun h => hn ⟨hg,h⟩
    apply le_trans (hc.dz q ((zlogical_rows C B P hc.detect q).mpr ⟨hZ,hn'⟩))
    rw [← pack_weight, ← nn_eq]
    apply Finset.card_le_card
    intro i hi
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Or.inr (Finset.mem_filter.mp hi).2⟩
  · apply le_trans (hc.dx p ((xlogical_rows C B P hc.detect p).mpr ⟨hX,hg⟩))
    rw [← pack_weight, ← nn_eq]
    apply Finset.card_le_card
    intro i hi
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Or.inl (Finset.mem_filter.mp hi).2⟩

/-- Positive binary CSS realizations with the physical basis and gates exposed. -/
def PhantomCSS (k n d : ℕ) : Prop :=
  ∃ (Q M S R T : Type) (_ : Fintype Q) (_ : Fintype M) (_ : Fintype S)
    (_ : Fintype R) (_ : Fintype T) (C : Base S R T) (B : Matrix M Q F) (P : Set Q),
    n = Fintype.card (Sites Q M S R) ∧ Eight C B P ∧
    (∀ i j, zrow C B P j ⬝ᵥ xrow C B i = 0) ∧
    PauliBound (xrow C B) (zrow C B P) d ∧
    ∃ ψ : FrameCode.V k → State Q M S R,
      (∀ x, Stabilized C B P (ψ x)) ∧
      (∀ x y, Physical.inner (ψ x) (ψ y) = if x = y then 1 else 0) ∧
      (∀ φ, Stabilized C B P φ → ∃ a : FrameCode.V k → ℂ, φ = ∑ x, a x • ψ x) ∧
      ∀ τ : FrameCode.G k, ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
        ∀ a : FrameCode.V k → ℂ, gate σ ρ (∑ x, a x • ψ x) = ∑ x, a x • ψ (τ x)

theorem physical_realization {k n d : ℕ} (h : Realized k n d) : PhantomCSS k n d := by
  obtain ⟨Q,M,S,R,T,fQ,fM,fS,fR,fT,C,B,P,hn,hc⟩ := h
  refine ⟨Q,M,S,R,T,fQ,fM,fS,fR,fT,C,B,P,hn,hc.sparseChecks,?_,joint_distance hc,
    certified_states C B P hc⟩
  intro i j
  rw [← singleX_pack]
  exact (zrow_cycles C B P hc.detect _).mpr (chain C B _) j

theorem unconditional (k : ℕ) (hk : 1 ≤ k) :
    ∃ n d : ℕ, PhantomCSS k n d ∧ Rate.Band 1 14 k n ∧
      2^(k^2) ≤ 2*d ∧ 2*d^2 ≤ n ∧ n ≤ 6*d^2 := by
  obtain ⟨h,t⟩ := Interval.interval_growth hk
  exact ⟨_,_,physical_realization h,t⟩

open B03a.Gauge in
theorem b03a (pk : PK) (hll : HLL) {ε : ℝ} (he : 0 < ε) (he' : ε < 1) :
    ∃ L U : ℝ, 0 < L ∧ 0 < U ∧
    ∀ᶠ k : ℕ in atTop, ∃ n d : ℕ, PhantomCSS k n d ∧ 2^(k^2) ≤ n ∧
      8 < d ∧ L*k ≤ Real.sqrt (Real.log n) ∧ Real.sqrt (Real.log n) ≤ U*k ∧
      (n:ℝ)^(1-ε) ≤ d := by
  obtain ⟨a,ha,h⟩ := Rate.choose_scale 8 he
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨Real.sqrt ((a:ℝ)*Real.log 2),Real.sqrt (((a+1+8:ℕ):ℝ)*Real.log 2),
    by positivity,by positivity,?_⟩
  filter_upwards [construct_poly (transfer pk hll) a ha,eventually_ge_atTop 3] with k hkn hk
  obtain ⟨n,hn,hb⟩ := hkn
  obtain ⟨l,u⟩ := Rate.sqrtBounds hb
  have hd := Nat.pow_le_pow_right (by decide : 0 < 2)
    (Nat.le_mul_of_pos_left (k^2) ha)
  have h0 : 8 < (2:ℕ)^(k^2) := lt_of_lt_of_le (by decide : 8 < (2:ℕ)^4)
    (Nat.pow_le_pow_right (by decide) (by nlinarith))
  exact ⟨n,_,physical_realization hn,hd.trans hb.1,h0.trans_le hd,l,u,
    Rate.trade hb.2 le_rfl (by linarith) h⟩
end Phantom.Product

#print axioms Phantom.Product.b03a
#print axioms Phantom.Product.unconditional
#print axioms Phantom.Product.joint_distance
#print axioms Phantom.Product.Physical.physical_cnot
#print axioms Phantom.Product.Physical.strings_coordinates
#print axioms Phantom.Product.Physical.unitary
#check Phantom.Product.b03a

