import Terms
/-! Swapping the order of the quantifiers introduces a much stronger
goal. A hidden-state-independent return word is a two-sided inverse
in the monoid of realizable operations. -/
namespace ChangeQuestion.Uniform
open Return Terms
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S)

def Blind := ∀ w : List Q, ∃ v : List Q, ∀ p, go M p (w ++ v) = p
def Unit (w : List Q) := ∃ v : List Q,
  (∀ p, go M p (w ++ v) = p) ∧ (∀ p, go M p (v ++ w) = p)

theorem injective (h : Blind M) (w : List Q) {p t : S} (e : go M p w = go M t w) :
    p = t := by
  obtain ⟨v,k⟩ := h w
  have a := k p
  have b := k t
  rw [Return.append,e] at a
  rw [Return.append] at b
  exact a.symm.trans b

theorem iff_units : Blind M ↔ ∀ w, Unit M w := by
  constructor
  · intro h w
    obtain ⟨v,r⟩ := h w
    refine ⟨v,r,?_⟩
    intro p
    apply injective M h v
    rw [Return.append,← Return.append,r]
  · intro h w
    obtain ⟨v,r,_⟩ := h w
    exact ⟨v,r⟩

theorem pair_only (D : S → S → Bool) (diag : ∀ p, D p p = false)
    (symm : ∀ p q, D p q = D q p) (t : Term) :
    Blind (model D t) ↔ ∀ q p, (model D t).step q p = p := by
  constructor
  · intro h q p
    have same : (model D t).step q q = q := by
      change eval D t q q = q
      rw [collapse D diag symm]
      split <;> rfl
    change eval D t p q = p
    rw [collapse D diag symm]
    split
    · rename_i hit
      apply injective _ h [q]
      change (model D t).step q q = eval D t p q
      rw [same,collapse D diag symm,hit]; rfl
    · rfl
  · intro fixed w
    refine ⟨[],?_⟩
    intro p
    rw [List.append_nil]
    induction w with
    | nil => rfl
    | cons i w ih => rw [go,fixed,ih]

/-- The copy operation can even erase two starts that emit the same
first answer. No subsequent test, whether short or long, distinguishes
the past states after that merge. -/
theorem indistinguishable (D : S → S → Bool) (p t q : S)
    (hit : D q p = D q t) :
    let A := model D .question
    (∀ w, Agrees A A p t (q::w)) ∧ (∀ w, go A p (q::w) = go A t (q::w)) := by
  let A := model D .question
  refine ⟨?_,fun _ => rfl⟩
  intro w u i j v h
  cases u with
  | nil =>
    have e : q = i := (List.cons.inj h).1
    subst i
    simp [diff,go,model,eval,hit]
  | cons a u =>
    have e : q = a := (List.cons.inj h).1
    subst a; rfl

end ChangeQuestion.Uniform
#print axioms ChangeQuestion.Uniform.injective
#print axioms ChangeQuestion.Uniform.iff_units
#print axioms ChangeQuestion.Uniform.pair_only
#print axioms ChangeQuestion.Uniform.indistinguishable
