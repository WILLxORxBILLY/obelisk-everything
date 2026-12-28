import Std
set_option autoImplicit false

/- The same transition system, including its entire tree of counterfactual
   continuations, can have different designated actual prefixes. -/
namespace Boundary
variable {A R : Type}

def Forces (read : List A → R) (admit : List A → Prop) (r : R)
    (fact : List A → Prop) : Prop :=
  (∃ h, admit h ∧ read h = r) ∧ ∀ h, admit h → read h = r → fact h

theorem occurrence_iff (read : List A → R) (admit : List A → Prop)
    (empty : admit []) (r : R) (seen : ∃ h, admit h ∧ read h = r) :
    Forces read admit r (fun h => h ≠ []) ↔ read [] ≠ r := by
  constructor
  · intro f eq
    exact f.2 [] empty eq rfl
  · exact fun ne => ⟨seen, fun h _ eq nil => ne (nil ▸ eq)⟩

/-- Even a complete specification of all possible futures cannot distinguish
    two designations of the actual history when that specification is fixed. -/
theorem free (spec : R) (admit : List A → Prop)
    (empty : admit []) (w : List A) (ok : admit w) (pos : w ≠ []) :
    ¬ Forces (fun _ => spec) admit spec (fun h => h ≠ []) ∧
    ¬ Forces (fun _ => spec) admit spec (fun h => h = []) :=
  ⟨fun f => f.2 [] empty rfl rfl, fun f => pos (f.2 w ok rfl)⟩

/-- A legal positive path returning to the initial future class is exactly
    the obstruction to recovering whether any event has happened. -/
def profile (view : List A → R) (h t : List A) := view (h ++ t)

theorem invisible_return (view : List A → R) (admit : List A → Prop)
    (empty : admit []) :
    (∀ h k, admit h → admit k → profile view h = profile view k → (h = [] ↔ k = [])) ↔
    ¬ ∃ h, admit h ∧ h ≠ [] ∧ ∀ t, view (h ++ t) = view t := by
  constructor
  · rintro d ⟨h,ok,ne,same⟩
    exact ne ((d h [] ok empty (funext same)).mpr rfl)
  · intro bad h k ah ak e
    constructor
    · rintro rfl
      exact Classical.byContradiction fun ne => bad ⟨k,ak,ne,fun t => congrFun e.symm t⟩
    · rintro rfl
      exact Classical.byContradiction fun ne => bad ⟨h,ah,ne,fun t => congrFun e t⟩

#print axioms occurrence_iff
#print axioms free
#print axioms invisible_return
end Boundary
