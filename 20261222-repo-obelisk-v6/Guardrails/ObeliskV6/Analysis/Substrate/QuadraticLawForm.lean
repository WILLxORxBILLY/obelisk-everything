import ObeliskV6.Analysis.Substrate.QuadraticLawForm

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.QuadraticLawForm`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.QuadraticLawForm — `ObeliskV6/Analysis/Substrate/QuadraticLawForm.lean` -/

/--
info: 'Obelisk.Substrate.QuadraticLawForm.law_iff_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.law_iff_form

/--
info: Obelisk.Substrate.QuadraticLawForm.law_iff_form.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (N : V → ℝ) :
  (∃ (J : Obelisk.Substrate.QuadraticLaw (ℝ × V)),
      J.e = (1, 0) ∧ ∀ (x : ℝ × V), J.mul x x = (x.1 ^ 2 + N x.2 ^ 2, (2 * x.1) • x.2)) ↔
    ∃ (B : LinearMap.BilinForm ℝ V),
      (∀ (u v : V), ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) v = ((B : V → V →ₗ[ℝ] ℝ) v : V → ℝ) u) ∧
        ∀ (u : V), N u ^ 2 = ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) u
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.law_iff_form

/--
info: 'Obelisk.Substrate.QuadraticLawForm.parallelogram_of_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.parallelogram_of_form

/--
info: Obelisk.Substrate.QuadraticLawForm.parallelogram_of_form.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (N : V → ℝ)
  (B : LinearMap.BilinForm ℝ V)
  (hB : ∀ (u v : V), ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) v = ((B : V → V →ₗ[ℝ] ℝ) v : V → ℝ) u)
  (hN : ∀ (u : V), N u ^ 2 = ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) u) (u v : V) :
  N (u + v) ^ 2 + N (u - v) ^ 2 = 2 * N u ^ 2 + 2 * N v ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.parallelogram_of_form

/--
info: 'Obelisk.Substrate.QuadraticLawForm.parallelogram_of_law' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.parallelogram_of_law

/--
info: Obelisk.Substrate.QuadraticLawForm.parallelogram_of_law.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (N : V → ℝ)
  (J : Obelisk.Substrate.QuadraticLaw (ℝ × V)) (hJe : J.e = (1, 0))
  (hJ : ∀ (x : ℝ × V), J.mul x x = (x.1 ^ 2 + N x.2 ^ 2, (2 * x.1) • x.2)) (u v : V) :
  N (u + v) ^ 2 + N (u - v) ^ 2 = 2 * N u ^ 2 + 2 * N v ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.parallelogram_of_law

/--
info: def Obelisk.Substrate.QuadraticLawForm.refl.{u_1} : {V : Type u_1} →
  [inst : AddCommGroup V] → [inst_1 : Module ℝ V] → LinearMap.BilinForm ℝ V → V → V →ₗ[ℝ] V :=
fun {V : Type u_1} [AddCommGroup V] [Module ℝ V] (B : LinearMap.BilinForm ℝ V) (w : V) =>
  { toFun := fun (x : V) => x - (2 * ((B : V → V →ₗ[ℝ] ℝ) x : V → ℝ) w / ((B : V → V →ₗ[ℝ] ℝ) w : V → ℝ) w) • w,
    map_add' := ⋯, map_smul' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.QuadraticLawForm.refl

/--
info: 'Obelisk.Substrate.QuadraticLawForm.reflection_isometry' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.reflection_isometry

/--
info: Obelisk.Substrate.QuadraticLawForm.reflection_isometry.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  (B : LinearMap.BilinForm ℝ V)
  (hB : ∀ (u v : V), ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) v = ((B : V → V →ₗ[ℝ] ℝ) v : V → ℝ) u) (w : V)
  (hw : ((B : V → V →ₗ[ℝ] ℝ) w : V → ℝ) w ≠ 0) (x : V) :
  ((B : V → V →ₗ[ℝ] ℝ) ((Obelisk.Substrate.QuadraticLawForm.refl B w : V → V) x) : V → ℝ)
      ((Obelisk.Substrate.QuadraticLawForm.refl B w : V → V) x) =
    ((B : V → V →ₗ[ℝ] ℝ) x : V → ℝ) x
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.reflection_isometry

/--
info: 'Obelisk.Substrate.QuadraticLawForm.transitive_of_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.transitive_of_form

/--
info: Obelisk.Substrate.QuadraticLawForm.transitive_of_form.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (N : V → ℝ)
  (hN0 : ∀ (u : V), 0 ≤ N u) (B : LinearMap.BilinForm ℝ V)
  (hB : ∀ (u v : V), ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) v = ((B : V → V →ₗ[ℝ] ℝ) v : V → ℝ) u)
  (hBpos : ∀ (u : V), u ≠ 0 → 0 < ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) u)
  (hN : ∀ (u : V), N u ^ 2 = ((B : V → V →ₗ[ℝ] ℝ) u : V → ℝ) u) (u v : V) (hu : N u = 1) (hv : N v = 1) :
  ∃ (g : V →ₗ[ℝ] V), (∀ (x : V), N ((g : V → V) x) = N x) ∧ (g : V → V) u = v
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.transitive_of_form

/--
info: 'Obelisk.Substrate.QuadraticLawForm.region_preserved' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.QuadraticLawForm.region_preserved

/--
info: Obelisk.Substrate.QuadraticLawForm.region_preserved.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (N : V → ℝ)
  (g : V →ₗ[ℝ] V) (hg : ∀ (x : V), N ((g : V → V) x) = N x) (a : ℝ) (x : V) :
  (N x ≤ a ↔ N ((g : V → V) x) ≤ a) ∧ (LinearMap.id.prodMap g : ℝ × V → ℝ × V) (1, 0) = (1, 0)
-/
#guard_msgs in
#check Obelisk.Substrate.QuadraticLawForm.region_preserved
