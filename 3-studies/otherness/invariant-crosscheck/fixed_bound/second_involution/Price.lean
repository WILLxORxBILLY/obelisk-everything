import Three
namespace Second
open PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

def Complete (G : Graph V) :=
  ∃ d : {g // ∃ w, rec G w = g} → Graph V,
    ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w
def FixedCost {A : Type} (G : Graph V) (tag : Answers G → A) :=
  ∃ d : {g // ∃ w, (rec G w,tag w) = g} → Graph V,
    ∀ w, d ⟨(rec G w,tag w),w,rfl⟩ = goal G w

theorem recovery (r : View G) : Complete G ↔ Exact G := by
  unfold Complete
  rw [Obelisk.recovery_iff_constant_on_fibres (rec G) (goal G),criterion r.property,
    ← all_cases (forget r.property)]
  exact ⟨fun f _ _ a b => f ⟨_,a⟩ ⟨_,b⟩ rfl,fun f a b _ => f _ _ a.property b.property⟩

theorem one_or_infinite (r : View G) :
    Complete G ↔ Finite (View G) := by
  rw [recovery r]
  constructor
  · intro h
    let _ : Subsingleton (View G) := ⟨fun a b => Subtype.ext (h _ _ a.property b.property)⟩
    infer_instance
  intro f _ _ p q
  by_contra ne
  have u : (⟨_,p⟩ : View G) ≠ ⟨_,q⟩ := fun d => ne (congrArg Subtype.val d)
  have := infinite_views u
  exact not_finite (View G)

theorem cost {A : Type} (tag : Answers G → A) :
    FixedCost G tag ↔ Function.Injective tag := by
  unfold FixedCost
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (rec G w,tag w)) (goal G)]
  exact ⟨fun h _ _ eq => Subtype.ext (h _ _ (Prod.ext rfl eq)),
    fun h _ _ eq => congrArg _ (h (Prod.mk.inj eq).2)⟩

theorem attained (G : Graph V) : FixedCost G (id : Answers G → Answers G) :=
  (cost _).mpr Function.injective_id

theorem finite_repair (r : View G) :
    (∃ (A : Type) (_ : Finite A) (tag : Answers G → A), FixedCost G tag) ↔ Complete G := by
  constructor
  · rintro ⟨A,f,tag,h⟩
    let _ := f
    let incl (s : View G) : Answers G := ⟨s.val,forget s.property⟩
    have inj : Function.Injective incl := fun _ _ e => Subtype.ext (congrArg (fun a : Answers G => a.val) e)
    exact (one_or_infinite r).mpr (Finite.of_injective (tag ∘ incl) (((cost tag).mp h).comp inj))
  intro h
  refine ⟨Unit,inferInstance,fun _ => (),?_⟩
  apply (cost _).mpr
  intro a b _
  have e := (recovery r).mp h
  exact Subtype.ext ((all_cases (forget r.property)).mpr ((criterion r.property).mp e)
    _ _ a.property b.property)

theorem exact_forms (r : View G) (x : V) :
    (Complete G ↔ ∃! u, IsMirror G x u) ∧
    (Complete G ↔ TwoStep G x) ∧
    (Complete G ↔ (byMirror r).Finite) := by
  have t := (recovery r).trans (two_mirrors r.property x)
  exact ⟨t,t.trans (sphere_criterion r x),t.trans (no_small_orbit r x)⟩

theorem finite_alternatives (r : View G) (x : V) :
    (∃! u, IsMirror G x u) ↔ Finite (View G) :=
  (exact_forms r x).1.symm.trans (one_or_infinite r)
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.recovery
#print axioms Second.one_or_infinite
#print axioms Second.cost
#print axioms Second.attained
#print axioms Second.finite_repair
#print axioms Second.exact_forms
#print axioms Second.finite_alternatives
