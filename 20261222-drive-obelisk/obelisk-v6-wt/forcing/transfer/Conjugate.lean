import Commutator
import Shears

/-! The deciding observation can be one silent commutator, tested for
each pair of histories. It uses no comparison of nonzero outputs. -/
namespace Obelisk.Transfer
open Obelisk.Grouping.Replies
variable {G : Type*} [Group G] {r : G}

def Return (G : Type*) [Group G] := ∀ x p : G, K (x*p*x⁻¹) p = 1

theorem conjugate_iff (x p : G) :
    K (x*p*x⁻¹) p = 1 ↔ Commute (K x p) p := by
  rw [silent,K]
  constructor
  · exact fun h => h.mul_left (Commute.refl p).inv_left
  · intro h
    simpa using h.mul_left (Commute.refl p)

theorem return_iff (cover : Covers r) : Return G ↔ Central G := by
  exact ⟨fun h => central_of_engel cover (fun x p => (conjugate_iff x p).mp (h x p)),
    fun h x p => (conjugate_iff x p).mpr (h x p p)⟩

theorem criterion (cover : Covers r) :
    Transfers K 1 r ↔ Return G := (central_iff cover).trans (return_iff cover).symm

namespace Witness
open Shears

theorem centrality : Central Form := by
  intro x p y
  change Shears.K x p * y = y * Shears.K x p
  rw [commutator,commutes]

theorem full : Covers v := by
  intro x p
  exact ⟨⟨x.a * p.b - p.a * x.b,0,0⟩,(commutator x p).trans (hits _).symm⟩

theorem success : Return Form ∧ Transfers (Obelisk.Transfer.K) 1 v ∧
    Obelisk.Transfer.K u v ≠ 1 := by
  refine ⟨(return_iff full).mpr centrality, transfers centrality v,?_⟩
  change Shears.K u v ≠ 1
  rw [commutator]
  intro h
  have impossible := congrArg Form.c h
  exact (by decide : (1:ℤ) ≠ 0) impossible

end Witness
end Obelisk.Transfer
#print axioms Obelisk.Transfer.conjugate_iff
#print axioms Obelisk.Transfer.return_iff
#print axioms Obelisk.Transfer.criterion
#print axioms Obelisk.Transfer.Witness.success
