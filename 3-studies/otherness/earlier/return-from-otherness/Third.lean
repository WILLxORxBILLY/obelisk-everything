import Terms
import Order
import Record

/-! Only the two endpoints can be selected, but the branch condition
may compare their neighborhoods across every row of the same table.
Any strict enlargement has a fixed two-question witness that works
after every continuation. No finiteness or decidability is assumed. -/
namespace ChangeQuestion.Third
open Return Order
open scoped Classical
set_option autoImplicit false
variable {S : Type} (D : S → S → Bool)

def extend (p t : S) := ∀ r, D r p = true → D r t = true
def lt (p t : S) := extend D p t ∧ ¬ extend D t p
def Maximal (p : S) := ∀ q, ¬ lt D p q

noncomputable def machine : Machine S S where
  answer := D
  step q p := if lt D p q then q else p

def rival : Terms.Term :=
  .branch .current .question .current .question

theorem endpoints (q p : S) :
    (machine D).step q p = p ∨ (machine D).step q p = q := by
  unfold machine
  dsimp only
  split <;> simp

theorem respects (g : Symmetry D) (p t : S) :
    extend D (g.act p) (g.act t) ↔ extend D p t := by
  constructor
  · intro h r e
    have a := h (g.act r) (by rw [g.keep]; exact e)
    rwa [g.keep] at a
  · intro h r
    rw [← g.right r,g.keep,g.keep]
    exact h _

theorem equivariant (g : Symmetry D) (q p : S) :
    (machine D).step (g.act q) (g.act p) = g.act ((machine D).step q p) := by
  simp only [machine,lt,respects]
  by_cases h : extend D p q ∧ ¬ extend D q p <;> simp [h]

theorem forward (p : S) (w : List S) : extend D p (go (machine D) p w) := by
  induction w generalizing p with
  | nil => exact fun _ h => h
  | cons q w ih =>
    have one : extend D p ((machine D).step q p) := by
      simp only [machine]
      split
      · rename_i h
        exact h.1
      exact fun _ h => h
    exact fun r h => ih _ r (one r h)

theorem fixed (p : S) (maximal : Maximal D p) (w : List S) :
    go (machine D) p w = p := by
  induction w with
  | nil => rfl
  | cons q w ih =>
    have step : (machine D).step q p = p := ite_eq_right (maximal q)
    rw [go,step,ih]

theorem maximal_returns (p : S) (maximal : Maximal D p) : Returns (machine D) p :=
  fun w => ⟨[],fixed D p maximal (w ++ [])⟩

variable (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)

include diag in
theorem silent (p q : S) (h : extend D p q) : D q p = false := by
  cases e : D q p with
  | false => rfl
  | true => exact (h q e).symm.trans (diag q)

include diag in
theorem repeatable (q p : S) : D q ((machine D).step q p) = D q p := by
  simp only [machine]
  split
  · rename_i h
    rw [diag,silent D diag p q h.1]
  rfl

include diag symm

theorem rival_repeatable (q p : S) : D q ((Terms.model D rival).step q p) = D q p := by
  change D q (if D p q then p else q) = D q p
  rw [symm p q]
  cases h : D q p <;> simp [h,diag]

/-- On the strict pair the two rules agree in the forward direction.
Only the endpoint term also takes the reverse step. -/
theorem contrast (p q : S) (h : lt D p q) :
    (machine D).step q p = q ∧ (Terms.model D rival).step q p = q ∧
    (machine D).step p q = q ∧ (Terms.model D rival).step p q = p ∧ p ≠ q := by
  have a := silent D diag p q h.1
  have b := (symm p q).trans a
  have no : ¬ lt D q p := fun e => h.2 e.1
  have ne : p ≠ q := by
    rintro rfl
    exact h.2 h.1
  simp [machine,Terms.model,rival,Terms.eval,h,no,a,b,ne]

/-- Asking p at any state above p leaves that state unchanged and
provides a zero baseline for reading any other question r. -/
theorem baseline (p t : S) (h : extend D p t) (r : S) :
    diff (machine D) t p r = D r t := by
  have no : ¬ lt D t p := fun e => e.2 h
  have zero := (symm p t).trans (silent D diag p t h)
  simp [diff,machine,no,zero]

theorem detector (p q : S) (h : lt D p q) :
    ∃ r, diff (machine D) p p r = false ∧
      ∀ w, diff (machine D) (go (machine D) p (q::w)) p r = true := by
  obtain ⟨r,bad⟩ := Classical.not_forall.mp h.2
  have yes : D r q = true := Classical.byContradiction fun no => bad fun e => (no e).elim
  have off : D r p = false := by
    cases e : D r p with
    | false => rfl
    | true => exact (bad fun _ => e).elim
  refine ⟨r,(baseline D diag symm p p (fun _ e => e) r).trans off,?_⟩
  intro w
  rw [go,(contrast D diag symm p q h).1]
  have grow := forward D q w
  rw [baseline D diag symm p _ (fun i e => grow i (h.1 i e))]
  exact grow r yes

theorem lost (p q : S) (h : lt D p q) :
    ∀ w, ¬ Record.Same (machine D) (go (machine D) p (q::w)) p := by
  obtain ⟨r,old,new⟩ := detector D diag symm p q h
  intro w same
  have e := same [p,r] [] p r [] rfl
  simp only [go] at e
  exact Bool.noConfusion ((new w).symm.trans (e.trans old))

theorem back_iff (p : S) : Record.Back (machine D) p ↔ Maximal D p := by
  constructor
  · intro back q step
    obtain ⟨w,e⟩ := back [q]
    exact lost D diag symm p q step w e
  · intro maximal w
    refine ⟨[],?_⟩
    rw [fixed D p maximal]
    exact Record.same_refl _ _

theorem returns_iff (p : S) : Returns (machine D) p ↔ Maximal D p := by
  constructor
  · intro back
    apply (back_iff D diag symm p).mp
    intro w
    obtain ⟨v,h⟩ := back w
    exact ⟨v,by rw [h]; exact Record.same_refl _ _⟩
  exact maximal_returns D p

theorem no_term (p q : S) (h : lt D p q) : ¬ ∃ t, machine D = Terms.model D t := by
  rintro ⟨t,e⟩
  have back : Returns (machine D) p := by rw [e]; exact Terms.returns D diag symm t p
  exact (returns_iff D diag symm p).mp back q h

end ChangeQuestion.Third
#print axioms ChangeQuestion.Third.endpoints
#print axioms ChangeQuestion.Third.equivariant
#print axioms ChangeQuestion.Third.forward
#print axioms ChangeQuestion.Third.repeatable
#print axioms ChangeQuestion.Third.rival_repeatable
#print axioms ChangeQuestion.Third.contrast
#print axioms ChangeQuestion.Third.baseline
#print axioms ChangeQuestion.Third.detector
#print axioms ChangeQuestion.Third.lost
#print axioms ChangeQuestion.Third.back_iff
#print axioms ChangeQuestion.Third.returns_iff
#print axioms ChangeQuestion.Third.no_term
