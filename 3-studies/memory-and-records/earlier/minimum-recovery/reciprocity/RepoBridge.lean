import Split
import ObeliskV6.Bridges.RefinementTable

/-! Match the verified factorization to the actual Obelisk v6 charge labels,
fusion and commutator. The portable proofs in Split do not import Obelisk. -/
set_option autoImplicit false
namespace Response.Algebra
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
variable {W : Type} (B : Algebra W) {s : List W} {x : W}

theorem missing_cell (span : ∀ t, B.InSpan (x :: s) t) (ind : ¬ B.InSpan s x) :
    ∃ u, B.Silent s u ∧ B.InSpan s u ∧ B.test x u = true ∧
      B.code x u x = gX ∧ B.code x u u = gZ ∧
      B.code x u (B.join x u) = gXZ ∧ B.code x u (B.join x x) = zero ∧
      (∀ a b, B.code x u (B.join a b) = add (B.code x u a) (B.code x u b)) ∧
      (∀ a b, B.test a b = xor (B.test (B.residual x u a) (B.residual x u b))
        (chiB (B.code x u a) (B.code x u b))) := by
  obtain ⟨u,silent,edge,_⟩ := B.unique_dual span ind
  obtain ⟨cx,cu,cy,cz⟩ := B.labels edge
  exact ⟨u,silent,B.dual_survives span silent edge,edge,cx,cu,cy,cz,
         B.code_join x u,B.split_pairing edge⟩
end Response.Algebra
#print axioms Response.Algebra.missing_cell
