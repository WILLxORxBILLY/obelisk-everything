import Sparse
namespace ReturnSpace
open scoped InnerProductSpace
set_option autoImplicit false
variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
variable (M : Submodule ℂ V) (U D : V ≃ₗᵢ[ℂ] V)
def pairCode (x y : V) := D (U x) + U (D y)
theorem record
    (u : ∀ x ∈ M, U x ∈ M) (d : ∀ x ∈ M, D x ∈ M)
    (sep : ∀ x ∈ M, ∀ y ∈ M, inner ℂ (D x) (U y)=0)
    {x y a b : V} (hx : x ∈ M) (hy : y ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    inner ℂ (pairCode U D x y) (pairCode U D a b) =
      inner ℂ x a + inner ℂ y b := by
  have cross : inner ℂ (U (D y)) (D (U a))=0 := by
    rw [← inner_conj_symm,sep _ (u _ ha) _ (d _ hy),map_zero]
  unfold pairCode
  rw [inner_add_left,inner_add_right,inner_add_right,sep _ (u _ hx) _ (d _ hb),cross,
    D.inner_map_map,U.inner_map_map,U.inner_map_map,D.inner_map_map,zero_add,add_zero]
theorem inside
    (u : ∀ x ∈ M, U x ∈ M) (d : ∀ x ∈ M, D x ∈ M)
    {x y : V} (hx : x ∈ M) (hy : y ∈ M) : pairCode U D x y ∈ M :=
  M.add_mem (d _ (u _ hx)) (u _ (d _ hy))
theorem singleStep (P : V →ₗ[ℂ] V) (self : ∀ x y, inner ℂ (P x) y=inner ℂ x (P y))
    (T : V ≃ₗᵢ[ℂ] V) (x y : V) (h : P x=x) (k : P y=0) :
    inner ℂ (T x) (T y)=0 := by
  have e := self x y
  rw [h,k,inner_zero_right] at e
  rw [T.inner_map_map,e]
end ReturnSpace
#print axioms ReturnSpace.record
#print axioms ReturnSpace.inside
#print axioms ReturnSpace.singleStep
