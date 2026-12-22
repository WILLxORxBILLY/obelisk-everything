import Order

/-!
On a finite comparison table, universal return of the covariant machines
is equivalent to transitivity of the table symmetries. Only the symmetries
are permutations. No update of a machine under test has to be invertible.
-/
set_option autoImplicit false
namespace ChangeQuestion.Order
open Return
variable {S V : Type} {D : S → S → V}

def TransitiveAction (D : S → S → V) : Prop :=
  ∀ p q, ∃ g : Symmetry D, g.act p = q

/-- For each pair choose one symmetry taking the first point to the
second, with further applications of that same symmetry returning it.
The set may be infinite and the symmetry may have infinite order. -/
def CyclicAction (D : S → S → V) : Prop :=
  ∀ p q, ∃ g : Symmetry D, g.act p = q ∧ Path (fun i j => g.act i = j) q p

/-- One orbit ordered below its complement gives an invariant strict
relation whenever the complement is nonempty. No size bound is used. -/
theorem transitive_of_no_order (free : NoOrder D) : TransitiveAction D := by
  intro p q
  let inOrbit (x : S) := ∃ g : Symmetry D, g.act p = x
  let across (x y : S) := inOrbit x ∧ ¬ inOrbit y
  have inv : Invariant D across := by
    rintro g x y ⟨⟨h,hx⟩,outside⟩
    refine ⟨⟨g.comp h,congrArg g.act hx⟩,?_⟩
    rintro ⟨k,hk⟩
    exact outside ⟨g.inverse.comp k,(congrArg g.undo hk).trans (g.left y)⟩
  have strict : Strict across :=
    ⟨fun _ h => h.2 h.1, fun _ _ _ h k => ⟨h.1,k.2⟩⟩
  apply Classical.byContradiction
  intro outside
  exact free across inv strict p q ⟨⟨Symmetry.id D,rfl⟩,outside⟩

/-- Transport an initial comparison along successive applications of g. -/
private theorem along {R : S → S → Prop} (inv : Invariant D R) (g : Symmetry D)
    {a b : S} (path : Path (fun i j => g.act i = j) a b) (edge : R a (g.act a)) :
    Path R a b := by
  induction path with
  | stay => exact .stay _
  | step eq _ ih =>
    subst_vars
    exact .step edge (ih (inv g _ _ edge))

theorem no_order_of_cycles (cycles : CyclicAction D) : NoOrder D := by
  intro R inv strict p q edge
  obtain ⟨g,rfl,back⟩ := cycles p q
  have path := along inv g back (inv g _ _ edge)
  rcases path.strict strict with eq | rev
  · rw [eq] at edge
    exact strict.1 p edge
  · exact strict.1 p (strict.2 _ _ _ edge rev)

/-- Finiteness enters only here. Apply the finite return theorem to an
auxiliary machine iterating the chosen symmetry, with one dummy input. -/
theorem finite_cycles (states : List S) (cover : ∀ p, p ∈ states)
    (trans : TransitiveAction D) : CyclicAction D := by
  intro p q
  obtain ⟨g,rfl⟩ := trans p q
  let M : Machine Unit S := ⟨fun _ => g.act,fun _ _ => false⟩
  have inj : ∀ u, Function.Injective (M.step u) := by
    intro u a b e
    exact (g.left a).symm.trans ((congrArg g.undo e).trans (g.left b))
  obtain ⟨w,h⟩ := finite_return M states cover inj p [()]
  have back : Path (Arrow M) (g.act p) p := (path_iff M _ _).mpr ⟨w,h⟩
  refine ⟨g,rfl,Path.lift ?_ back⟩
  rintro i j ⟨_,eq⟩
  exact eq

theorem finite_iff (D : S → S → V) (states : List S) (cover : ∀ p, p ∈ states) :
    NoOrder D ↔ TransitiveAction D :=
  ⟨transitive_of_no_order,fun trans => no_order_of_cycles (finite_cycles states cover trans)⟩

theorem finite_universal_iff (D : S → S → V) (states : List S) (cover : ∀ p, p ∈ states) :
    TransitiveAction D ↔
      ∀ (Q : Type) (M : Machine Q S), Covariant D M → ∀ s, Returns M s :=
  (finite_iff D states cover).symm.trans (universal_iff D)

end ChangeQuestion.Order

#print axioms ChangeQuestion.Order.transitive_of_no_order
#print axioms ChangeQuestion.Order.no_order_of_cycles
#print axioms ChangeQuestion.Order.finite_cycles
#print axioms ChangeQuestion.Order.finite_iff
#print axioms ChangeQuestion.Order.finite_universal_iff
