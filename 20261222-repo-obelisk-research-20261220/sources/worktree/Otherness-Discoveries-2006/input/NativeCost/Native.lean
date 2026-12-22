import Three
import MinimalChange
import ObeliskV6.Bridges.RefinementTable

/-! The charge labels and alternating comparisons here are the repository's
actual ones. The two copies are taken as perpendicular to each other. -/
namespace Native
attribute [local instance] Three.prodAll
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable

theorem names : Three.p = gZ ∧ Three.q = gX ∧ Three.plus Three.p Three.q = gXZ :=
  ⟨rfl,rfl,rfl⟩

theorem native_pair : ∀ x y : G, Three.pair x y = chiB x y := by decide
theorem native_join : ∀ x y : G, Three.plus x y = add x y := by decide

def cells : Response.Algebra Three.W where
  test := Three.B
  join := Three.add
  sym := Three.symmetry
  diag := by intro x; exact (by decide : ∀ z, Three.B z z = false) x
  law := Three.respects_add
  sep := by
    intro x y same
    have e1 := same (Three.left Three.p)
    have e2 := same (Three.left Three.q)
    have e3 := same (Three.right Three.p)
    have e4 := same (Three.right Three.q)
    simp [Three.left,Three.right,Three.zero,Three.p,Three.q,Three.B,Three.pair] at e1 e2 e3 e4
    exact Prod.ext (Prod.ext e2 e1) (Prod.ext e4 e3)

theorem induced (F : Three.W → Three.W → Three.W)
    (hreversible : ∀ v, cells.IsAuto (F v))
    (hrename : ∀ g, cells.IsAuto g → ∀ v x, g (F v x) = F (g v) (g x))
    (hchange : ∃ v, F v ≠ id) : F = Three.T :=
  cells.unique_response F hreversible hrename hchange

theorem matching : ∀ v x : Three.W, cells.flipAt v x = Three.T v x := by decide

#print axioms names
#print axioms native_pair
#print axioms native_join
#print axioms induced
#print axioms matching
end Native
