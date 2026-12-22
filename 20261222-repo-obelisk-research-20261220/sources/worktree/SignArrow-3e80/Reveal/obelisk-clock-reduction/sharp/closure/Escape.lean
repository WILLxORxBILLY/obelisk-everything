import Horizon
open Filter Topology
namespace Escape
def chance (k : ℕ) (c : ℝ) := 1 - c ^ (2*k)
theorem repair (k : ℕ) (hk : 0 < k) {Y R : Type} (edge : Y) (tag : Set.Ioo (0:ℝ) 1 → R) :
    (∃ decode : {y // ∃ x, (edge,tag x) = y} → ℝ,
      ∀ x, decode ⟨(edge,tag x),x,rfl⟩ = chance k x.val) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (edge,tag x))
    (fun x => chance k x.val)]
  constructor
  · intro h x y e
    have v := h x y (by simp [e])
    unfold chance at v
    apply Subtype.ext
    exact (pow_left_strictMonoOn₀ (show 2*k ≠ 0 by omega)).injOn x.property.1.le
      y.property.1.le (by linarith)
  · intro h x y e
    rw [h (congrArg Prod.snd e)]
theorem infimum (k : ℕ) (hk : 0 < k) :
    IsGLB (Set.range (fun c : Set.Ioo (0:ℝ) 1 => chance k c.val)) 0 ∧
    ∀ c : Set.Ioo (0:ℝ) 1, 0 < chance k c.val := by
  have p : ∀ c : Set.Ioo (0:ℝ) 1, 0 < chance k c.val :=
    fun c => sub_pos.mpr (pow_lt_one₀ c.property.1.le c.property.2 (by omega))
  refine ⟨⟨?_,?_⟩,p⟩
  · rintro _ ⟨x,rfl⟩
    exact (p x).le
  · intro b hb
    have t : Tendsto (chance k) (𝓝[<] (1:ℝ)) (𝓝 0) := by
      have g : Continuous (chance k) := by unfold chance; fun_prop
      simpa [chance] using (g.continuousWithinAt (x := 1) (s := Set.Iio 1)).tendsto
    apply ge_of_tendsto t
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (lt_mem_nhds (zero_lt_one : (0:ℝ)<1))] with x hx h
    exact hb ⟨⟨x,h,hx⟩,rfl⟩
#print axioms Escape.repair
#print axioms Escape.infimum
