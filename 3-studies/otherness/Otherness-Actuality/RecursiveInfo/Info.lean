import Transvection
import Obelisk.Recovery
set_option autoImplicit false
noncomputable section
namespace Otherness.Info
open Module Submodule LinearMap Otherness.Return
variable {U W Q : Type} [AddCommGroup U] [Module F U]
    [AddCommGroup W] [Module F W] [AddCommGroup Q] [Module F Q]

/-- On internally closed expressions every radical value has a lift.
Use f = evaluation and g = the current comparison profile, or
f = the previous profile onto its image and g = restriction to the new tests. -/
theorem liftExact (f : U →ₗ[F] W) (g : W →ₗ[F] Q) (onto : Function.Surjective f) :
    ((g.comp f).ker).map f = g.ker := by
  rw [LinearMap.ker_comp,Submodule.map_comap_eq,LinearMap.range_eq_top.mpr onto,top_inf_eq]

theorem count [FiniteDimensional F U] [FiniteDimensional F W]
    (f : U →ₗ[F] W) (g : W →ₗ[F] Q) (onto : Function.Surjective f) :
    finrank F (g.comp f).ker = finrank F f.ker + finrank F g.ker := by
  have r : (g.comp f).range = g.range := by
    ext x
    rw [LinearMap.mem_range,LinearMap.mem_range]
    constructor
    · rintro ⟨y,rfl⟩
      exact ⟨f y,rfl⟩
    rintro ⟨y,rfl⟩
    obtain ⟨z,rfl⟩ := onto y
    exact ⟨z,rfl⟩
  have u := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr onto,finrank_top] at u
  have v := (g.comp f).finrank_range_add_finrank_ker
  rw [r] at v
  have w := g.finrank_range_add_finrank_ker
  omega

theorem oneBit [FiniteDimensional F U] [FiniteDimensional F W]
    (f : U →ₗ[F] W) (g : W →ₗ[F] Q) (onto : Function.Surjective f)
    (h : finrank F (g.comp f).ker ≤ 1) :
    finrank F g.ker ≤ 1 ∧ (g.ker ≠ ⊥ → f.ker = ⊥) := by
  rw [count f g onto] at h
  constructor
  · omega
  intro n
  have k : finrank F g.ker ≠ 0 := fun e => n (Submodule.finrank_eq_zero.mp e)
  apply Submodule.finrank_eq_zero.mp
  omega

abbrev Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem noRead (g : W →ₗ[F] Q) :
    Rec g id ↔ g.ker = ⊥ := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres,LinearMap.ker_eq_bot]
  exact ⟨fun h _ _ => h _ _,fun h _ _ => @h _ _⟩

theorem repair {Y : Type} (g : W →ₗ[F] Q) (r : W → Y) :
    Rec (fun x => (g x,r x)) id ↔
      ∀ x z : W, z ∈ g.ker → z ≠ 0 → r (x+z) ≠ r x := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x z k n e
    have b : x+z = x := h (x+z) x (Prod.ext (by rw [map_add,LinearMap.mem_ker.mp k,add_zero]) e)
    exact n (add_eq_left.mp b)
  intro h x y e
  have eq : g x = g y := congrArg Prod.fst e
  change x = y
  by_contra n
  have b : x-y ∈ g.ker := by rw [LinearMap.mem_ker,map_sub,eq,sub_self]
  apply h y (x-y) b (sub_ne_zero.mpr n)
  rw [add_comm,sub_add_cancel]
  exact congrArg Prod.snd e

theorem minRepair {Y : Type} (g : W →ₗ[F] Q) (r : W → Y)
    (k : Rec (fun x => (g x,r x)) id) :
    Function.Injective (fun x : g.ker => r x.val) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at k
  intro x y e
  exact Subtype.ext (k x.val y.val (Prod.ext ((LinearMap.mem_ker.mp x.property).trans
    (LinearMap.mem_ker.mp y.property).symm) e))

theorem factors {Y : Type} (g : W →ₗ[F] Q) (r : Q → Y)
    (n : g.ker ≠ ⊥) : ¬ Rec (fun x => (g x,r (g x))) id := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  apply n
  rw [LinearMap.ker_eq_bot]
  exact fun x y eq => k x y (Prod.ext eq (congrArg r eq))

theorem closedRead (f : U →ₗ[F] W) (g : W →ₗ[F] Q) (onto : Function.Surjective f)
    (bit : W →ₗ[F] F) :
    Rec (fun x : (g.comp f).ker => bit (f x.val)) (fun x => f x.val) ↔
      ∀ z ∈ g.ker, bit z = 0 → z = 0 := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k z hz e
    obtain ⟨u,rfl⟩ := onto z
    have h : u ∈ (g.comp f).ker := hz
    have w := k ⟨u,h⟩ 0 (by simpa using e)
    simpa using w
  intro k x y e
  apply sub_eq_zero.mp
  apply k
  · exact g.ker.sub_mem (show f x.val ∈ g.ker from x.property) (show f y.val ∈ g.ker from y.property)
  rw [map_sub,e,sub_self]
end Otherness.Info
