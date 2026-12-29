import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Group.Subgroup.Defs

/-! The full trace query updates by prepending one command. A smaller
    retained answer updates iff it already determines that full query.
    On a connected manual fibre the remaining hidden quotient is additive. -/
set_option autoImplicit false
namespace PacketFuture
variable {X A L : Type} (act : A → X → X) (q : X → L)

def future (x : X) (w : List A) := q (w.foldl (fun y a => act a y) x)
def works (r : X → L) := ∀ a x y, r x = r y → r (act a x) = r (act a y)

theorem compiled : works act (future act q) := by
  intro a x y e
  exact funext fun w => congrFun e (a::w)

theorem criterion : works act q ↔
    ∀ x y, q x = q y → future act q x = future act q y := by
  constructor
  · intro ok x y e
    funext w
    induction w generalizing x y with
    | nil => exact e
    | cons a w ih => exact ih _ _ (ok a x y e)
  · intro h a x y e
    exact congrFun (h x y e) [a]

/-- Equality of the full response rows is the coarsest stable refinement. -/
theorem minimal {B : Type} (r : X → B) (update : works act r)
    (reads : ∀ x y, r x = r y → q x = q y) (x y : X) (e : r x = r y) :
    future act q x = future act q y := by
  funext w
  apply reads
  exact congrFun ((criterion act r).mp update x y e) w

variable {G I : Type} [AddCommGroup G]

/-- Transport the same pair through every possible common rank shift
    and visible destination. Only the difference remains in the kernel. -/
def kernel (r : I → G → L) (i : I)
    (transport : ∀ i j u v d, r i u = r i v → r j (u+d) = r j (v+d)) :
    AddSubgroup G where
  carrier := {a | r i a = r i 0}
  zero_mem' := rfl
  add_mem' := by
    intro a b ha hb
    exact (transport i i a 0 b ha).trans (by rw [zero_add]; exact hb)
  neg_mem' := by
    intro a ha
    simpa using (transport i i a 0 (-a) ha).symm

theorem cosets (r : I → G → L) (i j : I)
    (tr : ∀ i j u v d, r i u = r i v → r j (u+d) = r j (v+d)) (u v : G) :
    r j u = r j v ↔ u - v ∈ kernel r i tr := by
  change r j u = r j v ↔ r i (u-v) = r i 0
  constructor
  · intro e
    simpa [sub_eq_add_neg] using tr j i u v (-v) e
  · intro e
    simpa using tr i j (u-v) 0 v e

theorem exception (r : I → G → L) (i : I)
    (tr : ∀ i j u v d, r i u = r i v → r j (u+d) = r j (v+d))
    (separates : ∀ a, r i a = r i 0 → a = 0) (j : I) :
    Function.Injective (r j) := by
  intro u v e
  exact sub_eq_zero.mp (separates _ ((cosets r i j tr u v).mp e))

#print axioms compiled
#print axioms criterion
#print axioms minimal
#print axioms cosets
#print axioms exception
end PacketFuture
