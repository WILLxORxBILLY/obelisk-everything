import Obelisk.Recovery
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic.Linarith

namespace Reuse
open Module
variable {V K : Type} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem alternative (A : V →ₗ[K] Dual K V) (b : Dual K V)
    (sym : ∀ x y, A x y = A y x) :
    Recovers A b ↔ ∃ u, A u = b := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have mem : b ∈ (LinearMap.ker A).dualAnnihilator := by
      rw [Submodule.mem_dualAnnihilator]
      intro x hx
      exact (h x 0 ((LinearMap.mem_ker.mp hx).trans (map_zero A).symm)).trans (map_zero b)
    rw [← LinearMap.range_dualMap_eq_dualAnnihilator_ker] at mem
    obtain ⟨f,hf⟩ := mem
    obtain ⟨u,hu⟩ := (Module.evalEquiv K V).surjective f
    refine ⟨u,?_⟩
    rw [← hf, ← hu]
    ext x
    exact sym u x
  · rintro ⟨u,rfl⟩ x y eq
    rw [sym u x, sym u y, eq]

theorem split (A : V →ₗ[K] Dual K V) (b : Dual K V)
    (sym : ∀ x y, A x y = A y x) (h : ¬ ∃ u, A u = b) :
    ∃ v, A v = 0 ∧ b v ≠ 0 := by
  have no := mt (alternative A b sym).mp h
  unfold Recovers at no
  rw [Obelisk.recovery_iff_constant_on_fibres] at no
  push Not at no
  obtain ⟨x,y,eq,ne⟩ := no
  exact ⟨x-y,by rw [map_sub,eq,sub_self],by rw [map_sub]; exact sub_ne_zero.mpr ne⟩

omit [FiniteDimensional K V] in
theorem extended (A : V →ₗ[K] Dual K V) (b : Dual K V)
    (alt : ∀ u, A u u = 0) :
    (∃ u, A u = b) ↔ ∃ u, A u = b ∧ b u = 0 := by
  constructor
  · rintro ⟨u,rfl⟩
    exact ⟨u,rfl,alt u⟩
  · rintro ⟨u,h,_⟩
    exact ⟨u,h⟩
end Reuse

namespace Reuse
open Module
variable {V K : Type} [Field K] [AddCommGroup V] [Module K V]

def border (A : V →ₗ[K] Dual K V) (b : Dual K V) (x : V × K) :=
  (A x.1 + x.2 • b, b x.1)

theorem oldImage (A : V →ₗ[K] Dual K V) (b : Dual K V)
    (sym : ∀ x y, A x y = A y x) (alt : ∀ x, A x x = 0) {u} (hu : A u = b) :
    ∀ f t, (f,t) ∈ Set.range (border A b) ↔ f ∈ Set.range A ∧ t = f u := by
  intro f t
  subst b
  constructor
  · rintro ⟨⟨x,k⟩,h⟩
    change (A x + k • A u, A u x) = (f,t) at h
    cases h
    refine ⟨⟨x + k • u, by simp⟩,?_⟩
    simp [alt,sym u x]
  · rintro ⟨⟨x,rfl⟩,rfl⟩
    exact ⟨(x,0),by simp [border,sym u x]⟩

theorem freshImage (A : V →ₗ[K] Dual K V) (b : Dual K V)
    {v} (hv : A v = 0) (live : b v ≠ 0) :
    ∀ f t, (f,t) ∈ Set.range (border A b) ↔ ∃ g ∈ Set.range A, ∃ k : K, f = g + k • b := by
  intro f t
  constructor
  · rintro ⟨⟨x,k⟩,h⟩
    exact ⟨A x,⟨x,rfl⟩,k,(congrArg Prod.fst h).symm⟩
  · rintro ⟨_,⟨x,rfl⟩,k,rfl⟩
    refine ⟨(x + ((t-b x)/b v) • v,k),?_⟩
    simp [border,hv,div_mul_cancel₀ _ live]

theorem uniqueCoeff (A : V →ₗ[K] Dual K V) (b : Dual K V)
    (sym : ∀ x y, A x y = A y x) {v} (hv : A v = 0) (live : b v ≠ 0)
    {x y : V} {k l : K} (eq : A x + k • b = A y + l • b) :
    k = l ∧ A x = A y := by
  have e := LinearMap.congr_fun eq v
  simp [sym x v,sym y v,hv] at e
  have same := e.resolve_right live
  exact ⟨same,add_right_cancel (by rw [same] at eq; exact eq)⟩
end Reuse

namespace Reuse
variable {X Y Z : Type}
theorem repair (read : X → Y) (target : X → Z) {W : Type} (extra : X → W) :
    Recovers (fun x => (read x,extra x)) target ↔
      ∀ x y, read x = read y → target x ≠ target y → extra x ≠ extra y := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y same diff eq
    exact diff (h x y (Prod.ext same eq))
  · intro h x y e
    exact Classical.byContradiction fun diff =>
      h x y (congrArg Prod.fst e) diff (congrArg Prod.snd e)

theorem supplement (read : X → Y) (target : X → Z) :
    Recovers (fun x => (read x,target x)) target := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ h => congrArg Prod.snd h

-- true marks a rank jump. The list describes any flag of principal submatrices.
theorem accounting (rest : List Bool) (n r : Nat)
    (hn : n = rest.length) (hr : r = 2 * rest.count true) (bound : r ≤ n) :
    2 * rest.count false = 2*n-r ∧ n ≤ 2 * rest.count false := by
  have h : rest.count true + rest.count false = rest.length := by
    clear hn hr bound
    induction rest with
    | nil => rfl
    | cons b bs ih => cases b <;> simp <;> omega
  omega
end Reuse

namespace Reuse
open Module
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V]

theorem fullRecovery (A : V →ₗ[K] Dual K V) :
    Recovers A id ↔ ∀ v, A v = 0 → v = 0 := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x hx
    exact h x 0 (hx.trans (map_zero A).symm)
  · intro h x y eq
    exact sub_eq_zero.mp (h (x-y) (by rw [map_sub,eq,sub_self]))

theorem dependencyBudget (births splits n r : ℕ)
    (h : n = births + splits) (hr : r = 2*splits) (bound : r ≤ n) :
    births = splits + (n-r) := by omega
end Reuse
