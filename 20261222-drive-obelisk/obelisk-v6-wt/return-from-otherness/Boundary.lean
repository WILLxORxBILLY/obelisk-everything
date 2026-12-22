import Growth
import Third
import Rows
import Access
import Neutral

/-! Compare the two-endpoint language to selection with one additional
bound variable. The same infinite table is used on both sides. -/
namespace ChangeQuestion.Boundary
open Return Growth
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false

theorem diagonal (p : S) : D p p = false := (distinction p p).1
theorem symmetric (p t : S) : D p t = D t p := (distinction p t).2.1

theorem strict_successor (p : S) : Third.lt D p (next p) :=
  (strict _ _).mpr ⟨rfl,by simp [next]; omega⟩

/-- Full access, repeatability, equivariance, and two possible outputs.
Even so, looking at the other rows allows escape at every state. -/
theorem boundary :
    (∀ t p, Returns (Terms.model D t) p) ∧
    (∀ p q, (Third.machine D).step q p = p ∨ (Third.machine D).step q p = q) ∧
    Rows.Law D (Third.machine D).step ∧
    ∀ p, ¬ Returns (Third.machine D) p ∧ ¬ Record.Back (Third.machine D) p := by
  refine ⟨Terms.returns D diagonal symmetric,
    fun p q => Third.endpoints D q p,
    ⟨Third.repeatable D diagonal,Third.equivariant D⟩,?_⟩
  intro p
  have no : ¬ Third.Maximal D p := fun h => h (next p) (strict_successor p)
  exact ⟨fun r => no ((Third.returns_iff D diagonal symmetric p).mp r),
    fun r => no ((Third.back_iff D diagonal symmetric p).mp r)⟩

/-- On the Obelisk table the ambient inclusion test reduces to a single
existential query. Zero alone has an empty set of positive answers. -/
theorem native_inclusion (p q : G) : Third.lt chiB p q ↔ p = zero ∧ q ≠ zero := by
  have base : ∀ p q : G, (∀ r, chiB r p = true → chiB r q = true) ↔ p = zero ∨ p = q := by
    simp only [G,Prod.forall]
    decide +kernel
  unfold Third.lt Third.extend
  rw [base,base]
  grind

theorem native_step (q p : G) : (Third.machine chiB).step q p = Neutral.wider.step q p := by
  simp only [Third.machine,native_inclusion,(Neutral.formulas q p).2.1]
  split <;> split <;> grind

/-- A direct proof connecting a local term with the observable loss
witness. The branches agree on the first move, and both repeat. -/
theorem fork (p : S) :
    let q := next p
    let A := Terms.model D Third.rival
    let B := Third.machine D
    A.step q p = q ∧ B.step q p = q ∧
    A.step p q = p ∧ B.step p q = q ∧
    ∃ r, diff B p p r = false ∧ ∀ w, diff B (go B p (q::w)) p r = true := by
  have a := strict_successor p
  obtain ⟨l,r,u,v,_⟩ := Third.contrast D diagonal symmetric _ _ a
  exact ⟨r,l,v,u,Third.detector D diagonal symmetric p _ a⟩

end ChangeQuestion.Boundary
#print axioms ChangeQuestion.Boundary.boundary
#print axioms ChangeQuestion.Boundary.native_inclusion
#print axioms ChangeQuestion.Boundary.native_step
#print axioms ChangeQuestion.Boundary.fork
