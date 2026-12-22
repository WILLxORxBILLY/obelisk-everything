import OrbitTests

/-! Sizes and comparison counts for two cyclically ordered triples. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : V →ₗ[F] V}

def comparePair (B : LinearMap.BilinForm F V) (J : V →ₗ[F] V) (x y : V) :=
  (B x y, B x (J y))

theorem six_or_none (cycle : Cycles J) (adj : B.IsSelfAdjoint J) (x y : V) :
    (∑ i : Fin 3, ∑ j : Fin 3, indicator (B (visit J x i) (visit J y j))) =
    if comparePair B J x y = 0 then 0 else 6 := by
  simp_rw [orbit_table cycle adj]
  exact (by decide +kernel : ∀ p q : F,
    (∑ i : Fin 3, ∑ j : Fin 3, indicator (response p q (i+j))) =
    if (p,q) = 0 then 0 else 6) _ _

theorem determinant (cycle : Cycles J) (adj : B.IsSelfAdjoint J) (x y : V) :
    B x y * B (J x) (J y) - B x (J y) * B (J x) y = 0 ↔
    (∀ i j, B (visit J x i) (visit J y j) = 0) := by
  have h (z w : V) : B (J z) w = B z (J w) := adj z w
  rw [two_tests cycle adj,h,h,cycle y,map_add]
  exact (by decide +kernel : ∀ p q : F, p*(p+q)-q*q = 0 ↔ p = 0 ∧ q = 0) _ _

theorem onto_pair (nd : B.Nondegenerate) (cycle : Cycles J) {x : V} (hx : x ≠ 0) :
    Function.Surjective (comparePair B J x) := by
  have live : ∃ y, B x y = 1 := by
    by_contra h
    exact hx (nd.1 x (fun z => (binary _).resolve_right (fun e => h ⟨z,e⟩)))
  obtain ⟨y,hy⟩ := live
  have all : ∀ b : F, ∀ c : F × F, c = 0 ∨ c = (1,b) ∨
      c = (b,1+b) ∨ c = (1+b,1) := by decide +kernel
  intro c
  rcases all (B x (J y)) c with rfl|rfl|rfl|rfl
  · exact ⟨0,by simp [comparePair]⟩
  · exact ⟨y,by simp [comparePair,hy]⟩
  · exact ⟨J y,by simp [comparePair,cycle y,map_add,hy]⟩
  · exact ⟨J (J y),by unfold comparePair; rw [third_power cycle,cycle y,map_add,hy]⟩

theorem pair_add (x u v : V) :
    comparePair B J x (u+v) = comparePair B J x u + comparePair B J x v := by
  simp [comparePair,map_add,Prod.mk_add_mk]

theorem quarter [Fintype V] (nd : B.Nondegenerate) (cycle : Cycles J)
    {x : V} (hx : x ≠ 0) :
    Fintype.card V = 4 * Fintype.card {y // comparePair B J x y = 0} := by
  let f := comparePair B J x
  choose s hs using (show ∀ c, ∃ y, comparePair B J x y = c from onto_pair nd cycle hx)
  let e : V ≃ (F × F) × {y // comparePair B J x y = 0} :=
    { toFun := fun y => (f y,⟨y+s (f y),by rw [pair_add,hs]; exact double _⟩)
      invFun := fun w => w.2.val + s w.1
      left_inv := fun y => by simp only [add_assoc,double,add_zero]
      right_inv := fun w => by
        have h : f (w.2.val+s w.1) = w.1 := by
          unfold f
          rw [pair_add,w.2.property,hs,zero_add]
        exact Prod.ext h (Subtype.ext (show (w.2.val+s w.1)+s (f (w.2.val+s w.1)) = w.2.val by
          rw [h,add_assoc,double,add_zero])) }
  rw [Fintype.card_congr e,Fintype.card_prod,Fintype.card_prod]
  simp [F,ZMod.card]

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.six_or_none
#print axioms Otherness.Return.Quarter.determinant
#print axioms Otherness.Return.Quarter.onto_pair
#print axioms Otherness.Return.Quarter.quarter
