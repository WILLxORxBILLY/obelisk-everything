import Product.Rows
import Flags.Flags
import Rates
import Mathlib.Data.Nat.Log

namespace Phantom.Product
noncomputable section
open Matrix Filter
open scoped BigOperators
open Classical
set_option maxHeartbeats 1200000
variable {Q M S R T : Type}
variable [Fintype Q] [Fintype M] [Fintype S] [Fintype R] [Fintype T]

structure InnerGood (C : Base S R T) (d : ℕ) : Prop where
  light : Light C
  size : Fintype.card R ≤ Fintype.card S
  long : d ≤ Fintype.card S
  dx : ∀ x, C.E *ᵥ x = 0 → (¬ ∃ t, x = C.A *ᵥ t) → d ≤ wt x
  dz : ∀ z, (∀ t, z ⬝ᵥ (C.A *ᵥ t) = 0) → z ⬝ᵥ C.u ≠ 0 → d ≤ wt z

def Supply : Prop :=
  ∃ c : ℕ, ∀ d : ℕ, 2 ≤ d →
    ∃ (S R T : Type) (_ : Fintype S) (_ : Fintype R) (_ : Fintype T)
      (C : Base S R T), InnerGood C d ∧ Fintype.card S ≤ c*d*(1+Nat.log 2 d)

abbrev Homology (C : Base S R T) (B : Matrix M Q F) :=
  (LinearMap.ker (d₂Lin C B) ⧸ LinearMap.range (boundaryMap C B))

def Full (C : Base S R T) (B : Matrix M Q F) (P : Set Q) (k : ℕ) : Prop :=
  ∃ e : FrameCode.V k ≃ₗ[F] Homology C B,
    ∀ τ : FrameCode.G k, ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
    (∀ j q, B (ρ j) (σ q) = B j q) ∧ (∀ q, σ q ∈ P ↔ q ∈ P) ∧
    ∀ (x : FrameCode.V k) (p : LinearMap.ker (d₂Lin C B)),
      Submodule.Quotient.mk p = e x →
      ∃ p' : LinearMap.ker (d₂Lin C B), p'.val = permute σ ρ p.val ∧
        Submodule.Quotient.mk p' = e (τ x)

structure Certified (C : Base S R T) (B : Matrix M Q F) (P : Set Q)
    (k d : ℕ) : Prop where
  sparseChecks : Eight C B P
  detect : ∀ w, B *ᵥ w = 0 → (∀ q ∈ P, w q = 0) → w = 0
  full_action : Full C B P k
  dx : ∀ p, XLogical C B p → d ≤ weight p
  dz : ∀ z, ZLogical C B z → d ≤ weight z

def Realized (k n d : ℕ) : Prop :=
  ∃ (Q M S R T : Type) (_ : Fintype Q) (_ : Fintype M) (_ : Fintype S)
    (_ : Fintype R) (_ : Fintype T) (C : Base S R T) (B : Matrix M Q F) (P : Set Q),
    n = Fintype.card (Sites Q M S R) ∧ Certified C B P k d

omit [Fintype M] [Fintype T] in
theorem full_of_action (C : Base S R T) (B : Matrix M Q F) (P : Set Q)
    {k : ℕ} (b : FrameCode.V k ≃ₗ[F] LinearMap.ker B.mulVecLin)
    (hb : ∀ τ : FrameCode.G k, ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
      (∀ j q, B (ρ j) (σ q) = B j q) ∧
      (∀ x q, (b x).val (σ q) = (b (τ x)).val q) ∧
      (∀ q, σ q ∈ P ↔ q ∈ P)) : Full C B P k := by
  refine ⟨b.trans (quotientEquiv C B).symm, ?_⟩
  intro τ
  obtain ⟨σ,ρ,hB,hact,hm⟩ := hb τ
  refine ⟨σ,ρ,hB,hm,?_⟩
  intro x p hp
  have hc : d₂ C B p.val = 0 := p.property
  have hv : d₂ C B (permute σ ρ p.val) = 0 := by
    rw [d₂_permute C B σ ρ hB, hc]; rfl
  let p' : LinearMap.ker (d₂Lin C B) := ⟨permute σ ρ p.val,hv⟩
  refine ⟨p', rfl, (quotientEquiv C B).injective ?_⟩
  have hx : project C p.val = (b x).val := by
    rw [← quotientEquiv_mk, hp, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
  rw [LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
  apply Subtype.ext
  rw [quotientEquiv_mk]
  change project C (permute σ ρ p.val) = _
  rw [project_permute, hx]
  exact funext (hact x)

theorem nonzero_weight {c : Vec Q} (hc : c ≠ 0) : 1 ≤ wt c := by
  rw [← nn_eq]
  obtain ⟨q,h⟩ := Function.ne_iff.mp hc
  exact Finset.card_pos.mpr ⟨q,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩⟩

theorem assemble {d : ℕ} {C : Base S R T} (h : InnerGood C d) (k : ℕ) :
    Certified C FrameCode.check (FrameCode.marks k) k d := by
  refine ⟨sparse C _ _ h.light ⟨FrameCode.row_degree,FrameCode.col_degree,
    FrameCode.marks_degree⟩,FrameCode.mark_test,
    full_of_action C _ _ (FrameCode.bits k) FrameCode.all_actions,?_,?_⟩
  · intro p hp
    simpa only [one_mul] using
      x_lower C FrameCode.check (D:=1) (fun _ _ hc => nonzero_weight hc) h.dx hp
  · exact fun _ hz => z_lower C _ h.dz hz

theorem size_bounds (hq : 1 ≤ Fintype.card Q)
    (hr : Fintype.card R ≤ Fintype.card S) :
    Fintype.card S ≤ Fintype.card (Sites Q M S R) ∧
    Fintype.card (Sites Q M S R) ≤
      (Fintype.card Q + Fintype.card M)*Fintype.card S := by
  simp only [Sites,Fintype.card_sum,Fintype.card_prod,add_mul]
  exact ⟨le_trans (by simpa only [one_mul] using Nat.mul_le_mul_right (Fintype.card S) hq)
    (Nat.le_add_right _ _),Nat.add_le_add_left (Nat.mul_le_mul_left _ hr) _⟩


theorem absorb {c a k : ℕ} (ha : 1 ≤ a) (hc : c ≤ k) (hak : a ≤ k)
    (hk : 5 ≤ k) :
    c*2^(a*k^2)*(1+Nat.log 2 (2^(a*k^2))) ≤ 2^((a+1)*k^2) := by
  rw [Nat.log_pow (by decide : 1 < 2)]
  have ht : k ≤ 2^k := Nat.lt_two_pow_self.le
  have hp : 0 < k := by omega
  have hl : 1 ≤ a*k^2 := Nat.mul_pos ha (by positivity)
  calc
    _ = 2^(a*k^2)*(c*(1+a*k^2)) := by ring
    _ ≤ 2^(a*k^2)*(2^k*(2*(2^k*(2^k)^2))) := by
      apply Nat.mul_le_mul_left
      apply Nat.mul_le_mul (hc.trans ht)
      apply le_trans (show 1+a*k^2 ≤ 2*(a*k^2) by omega)
      exact Nat.mul_le_mul_left _ (Nat.mul_le_mul (hak.trans ht) (Nat.pow_le_pow_left ht _))
    _ = 2^(a*k^2+4*k+1) := by
      rw [show a*k^2+4*k+1=a*k^2+(k+(1+(k+k*2))) by ring]
      simp only [pow_add,pow_one,pow_mul]
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by nlinarith)

theorem construct (hs : Supply) (a : ℕ) (ha : 0 < a) :
    ∀ᶠ k : ℕ in atTop, ∃ n : ℕ, Realized k n (2^(a*k^2)) ∧
      Rate.Band a (a+1+7) k n := by
  obtain ⟨c,hc⟩ := hs
  filter_upwards [eventually_ge_atTop c,eventually_ge_atTop a,eventually_ge_atTop 5]
    with k hkc hka hk
  have hp : 0 < k := by omega
  have hd : 2 ≤ (2:ℕ)^(a*k^2) := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < 2)
      (show 1 ≤ a*k^2 from Nat.mul_pos ha (by positivity))
  obtain ⟨S,R,T,fS,fR,fT,C,h,hl⟩ := hc _ hd
  have hu := hl.trans (absorb ha hkc hka hk)
  have hz := size_bounds (M:=FrameCode.Row k) (Q:=FrameCode.Site k)
    (by exact le_trans (by exact Nat.pow_pos (by decide : 0 < 2)) FrameCode.lower_size) h.size
  refine ⟨_,⟨_,_,_,_,_,_,_,_,_,_,_,_,_,rfl,assemble h k⟩, h.long.trans hz.1, hz.2.trans ?_⟩
  rw [show (a+1+7)*k^2=7*k^2+(a+1)*k^2 by ring, pow_add]
  exact Nat.mul_le_mul (FrameCode.upper_size hp) hu

theorem one_minus (hs : Supply) {ε : ℝ} (he : 0 < ε) (he' : ε < 1) :
    ∃ L U : ℝ, 0 < L ∧ 0 < U ∧
    ∀ᶠ k : ℕ in atTop, ∃ n d : ℕ, Realized k n d ∧ 2^(k^2) ≤ n ∧
      L*k ≤ Real.sqrt (Real.log n) ∧ Real.sqrt (Real.log n) ≤ U*k ∧
      (n:ℝ)^(1-ε) ≤ d := by
  obtain ⟨a,ha,h⟩ := Rate.choose_scale 7 he
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨Real.sqrt ((a:ℝ)*Real.log 2),Real.sqrt (((a+1+7:ℕ):ℝ)*Real.log 2),
    by positivity,by positivity,?_⟩
  filter_upwards [construct hs a ha] with k hkn
  obtain ⟨n,hn,hb⟩ := hkn
  obtain ⟨l,u⟩ := Rate.sqrtBounds hb
  exact ⟨n,_,hn,le_trans (Nat.pow_le_pow_right (by decide)
    (Nat.le_mul_of_pos_left _ ha)) hb.1,l,u,Rate.trade hb.2 le_rfl (by linarith) h⟩

end
end Phantom.Product
