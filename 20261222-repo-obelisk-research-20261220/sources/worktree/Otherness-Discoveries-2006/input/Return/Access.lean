import Terms

/-! Which questions can actually be asked? The available names are an
arbitrary image. A displaced name outside that image is lost forever. -/
namespace ChangeQuestion.Access
open Return Terms
set_option autoImplicit false

variable {S Q : Type} (D : S → S → Bool) (t : Term) (name : Q → S)
def restricted : Machine Q S where
  answer q p := D (name q) p
  step q p := eval D t p (name q)

variable (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
include diag symm

theorem endpoint (q : Q) (p : S) :
    (restricted D t name).step q p = p ∨ (restricted D t name).step q p = name q := by
  simp only [restricted,collapse D diag symm]
  split <;> simp

theorem source (p : S) (w : List Q) :
    go (restricted D t name) p w = p ∨
      ∃ q, name q = go (restricted D t name) p w := by
  induction w generalizing p with
  | nil => exact .inl rfl
  | cons q w ih =>
    rw [go]
    rcases ih ((restricted D t name).step q p) with e|e
    · rcases endpoint D t name diag symm q p with a|b
      · exact .inl (e.trans a)
      · exact .inr ⟨q,(e.trans b).symm⟩
    · exact .inr e

theorem available (p : S) (present : ∃ q, name q = p) (w : List Q) :
    ∃ v, v.length = w.length ∧ go (restricted D t name) p (w ++ v) = p := by
  induction w generalizing p with
  | nil => exact ⟨[],rfl,rfl⟩
  | cons q w ih =>
    let A := restricted D t name
    have stays : ∃ i, name i = A.step q p := by
      rcases endpoint D t name diag symm q p with a|b
      · rw [show A.step q p = p from a]; exact present
      · exact ⟨q,b.symm⟩
    obtain ⟨v,sz,back⟩ := ih _ stays
    obtain ⟨i,hi⟩ := present
    refine ⟨v ++ [i],by simp [sz],?_⟩
    rw [List.cons_append,go,← List.append_assoc,Return.append,back,go,go]
    change eval D t (eval D t p (name q)) (name i) = p
    rw [hi,Terms.one_step D diag symm]

/-- No assumption that the starting name is an admissible question. -/
theorem capacity (p : S) :
    Returns (restricted D t name) p ↔
      (∀ q, (restricted D t name).step q p = p) ∨ ∃ i, name i = p := by
  constructor
  · intro ret
    by_cases fixed : ∀ q, (restricted D t name).step q p = p
    · exact .inl fixed
    obtain ⟨q,hq⟩ := Classical.not_forall.mp fixed
    obtain ⟨v,h⟩ := ret [q]
    change go (restricted D t name) ((restricted D t name).step q p) v = p at h
    have src := source D t name diag symm ((restricted D t name).step q p) v
    rw [h] at src
    exact .inr (src.resolve_left (Ne.symm hq))
  · rintro (fixed|present) w
    · refine ⟨[],?_⟩
      rw [List.append_nil]
      induction w with
      | nil => rfl
      | cons q w ih => rw [go,fixed,ih]
    obtain ⟨v,_,e⟩ := available D t name diag symm p present w
    exact ⟨v,e⟩

end ChangeQuestion.Access
#print axioms ChangeQuestion.Access.endpoint
#print axioms ChangeQuestion.Access.source
#print axioms ChangeQuestion.Access.available
#print axioms ChangeQuestion.Access.capacity
