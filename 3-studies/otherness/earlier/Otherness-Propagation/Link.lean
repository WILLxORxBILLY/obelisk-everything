import Schedule
import Branch
import Native
set_option autoImplicit false
noncomputable section
namespace Otherness.Link
open Otherness.Branch Otherness.Schedule Otherness.Return
variable {V A : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
    (S : A → Module.End F V)

def allows (x y : V) := ∃ i, S i x = y

theorem fromOneMove [Finite V] (alt : B.IsAlt) (nd : B.Nondegenerate)
    (symmetry : Covariant B (allows S)) (change : Live (allows S))
    (rev : ∀ i, Function.Injective (S i)) :
    ∃ w, universal S w := by
  apply (iffSchedule S rev).mp
  intro W p st
  apply noSector alt nd symmetry change W p
  rintro x hx _ ⟨i,rfl⟩
  exact st i x hx

theorem deterministic (alt : B.IsAlt) (nd : B.Nondegenerate)
    (T : Module.End F V) (symmetry : Covariant B (fun x y => T x = y))
    (rev : Function.Injective T) : T = LinearMap.id := by
  ext x
  by_cases nx : x = 0
  · subst x; exact map_zero T
  exact Branch.rigid alt nd T (fun q x => symmetry q x _ rfl)
    (fun _ h e => h (rev (e.trans (map_zero T).symm))) x nx
end Otherness.Link
