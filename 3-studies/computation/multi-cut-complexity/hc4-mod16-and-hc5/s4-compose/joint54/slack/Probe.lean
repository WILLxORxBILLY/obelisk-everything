import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
open Module
namespace Coupled
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
variable {d k : Nat} {ι : Type}
def Sends (A : ι → B d →ₗ[K] B k) (F : Submodule K (B d)) (U : Submodule K (B k)) :=
  ∀ i x, x ∈ F → A i x ∈ U
theorem restrictGap (A : ι → B d →ₗ[K] B k)
    (F E : Submodule K (B d)) (U V : Submodule K (B k))
    (s : Sends A F U) (u : Sends A E V)
    (feasible : finrank K U + 4 ≤ finrank K F)
    (best : ∀ X Y, Sends A X Y →
      finrank K X + finrank K V ≤ finrank K E + finrank K Y) :
    Sends A (F ⊓ E) (U ⊓ V) ∧
    finrank K (U ⊓ V : Submodule K (B k)) + 4 ≤ finrank K (F ⊓ E : Submodule K (B d)) := by
  have join : Sends A (F ⊔ E) (U ⊔ V) := by
    intro i x hx
    obtain ⟨y,hy,z,hz,rfl⟩ := Submodule.mem_sup.mp hx
    rw [map_add]
    exact Submodule.mem_sup.mpr ⟨_,s i y hy,_,u i z hz,rfl⟩
  refine ⟨fun i x hx => ⟨s i x hx.1, u i x hx.2⟩,?_⟩
  have a := best _ _ join
  have b := Submodule.finrank_sup_add_finrank_inf_eq F E
  have c := Submodule.finrank_sup_add_finrank_inf_eq U V
  omega
theorem concrete : ∃ A : Unit → B 5 →ₗ[K] B 1, Sends A ⊤ ⊥ ∧
    ∀ X Y, Sends A X Y → finrank K X + finrank K (⊥ : Submodule K (B 1)) ≤
      finrank K (⊤ : Submodule K (B 5)) + finrank K Y := by
  refine ⟨fun _ => 0, fun _ _ _ => by simp, fun X Y _ => ?_⟩
  exact Nat.add_le_add (Submodule.finrank_mono le_top) (Submodule.finrank_mono bot_le)
#print axioms restrictGap
#print axioms concrete
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Coupled
