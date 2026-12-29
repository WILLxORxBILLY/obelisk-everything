import «Return»
set_option autoImplicit false
namespace Context
open Return
variable {A Y Z : Type}

-- q is already the response *state* on a trace. For a full F22 state,
-- 'follows' below holds by definition. R may keep more than q.
def follows (q : List A → Y) :=
  ∀ u v, q u = q v → ∀ t, q (u++t) = q (v++t)

def covers (r : List A → Z) (q : List A → Y) :=
  ∀ u v, r u = r v → q u = q v

def context (q : List A → Y) (u p : List A) := q (p++u)

def cancellation (r : List A → Z) :=
  ∀ p u v, r (p++u) = r (p++v) → r u = r v

def preserves (r : List A → Z) :=
  ∀ (p : List A) (a : A) u v,
    r (p++a::u) = r (p++a::v) → r (p++u) = r (p++v)

theorem full_cancel {r : List A → Z} (safe : preserves r) : cancellation r := by
  suffices aux : ∀ w p u v, r (p++(w++u)) = r (p++(w++v)) →
      r (p++u) = r (p++v) from fun w => aux w []
  intro w
  induction w with
  | nil => exact fun _ _ _ e => e
  | cons a w ih =>
    intro p u v e
    apply safe p a
    have h := ih (p++[a]) u v (by simpa using e)
    simpa using h

theorem needed {q : List A → Y} {r : List A → Z}
    (fin : List Z) (bound : ∀ t, r t ∈ fin) (safe : preserves r)
    (suff : covers r q) : covers r (context q) := by
  intro u v h
  funext p
  exact suff _ _ ((same_partition (q:=r) (w:=p) (full_cancel safe p) fin bound u v).mpr h)

theorem enough (q : List A → Y) : covers (context q) q :=
  fun _ _ h => congrFun h []

theorem reusable {q : List A → Y} (f : follows q) : follows (context q) := by
  intro u v e t
  funext p
  simp only [context,← List.append_assoc]
  exact f _ _ (congrFun e p) t

/-- If every state can occur just after each command, the complete
    contextual record preserves distinctions at every stage. -/
theorem onto {q : List A → Y} (f : follows q)
    (surj : ∀ (a : A) (x : List A), ∃ y, q (y++[a]) = q x) :
    preserves (context q) := by
  have rebase : ∀ (x w : List A), ∃ y, q (y++w) = q x := by
    intro x w
    induction w generalizing x with
    | nil => exact ⟨x,by simp⟩
    | cons a w ih =>
      obtain ⟨z,h⟩ := ih x
      obtain ⟨y,e⟩ := surj a z
      exact ⟨y,by simpa using (f _ _ e w).trans h⟩
  intro p a u v eq
  funext t
  obtain ⟨y,e⟩ := rebase (t++p) (p++[a])
  have h := congrFun eq y
  have old : q ((y++(p++[a]))++u) = q ((y++(p++[a]))++v) := by
    simpa [context] using h
  simpa [context] using (f _ _ e u).symm.trans (old.trans (f _ _ e v))

/-- A finite preserving extension forces the old commands
    to be surjective on the states actually reached. -/
theorem necessary {q : List A → Y} {r : List A → Z}
    (fin : List Z) (bound : ∀ t, r t ∈ fin) (safe : preserves r)
    (suff : covers r q) (a : A) (x : List A) :
    ∃ y, q (y++[a]) = q x := by
  obtain ⟨n,e⟩ : ∃ n, fac fin.length = n+1 :=
    ⟨fac fin.length - 1, by have := positive fin.length; omega⟩
  have h := cyclic (q:=r) (w:=[a]) (full_cancel safe [a]) fin bound
  rw [e] at h
  have root : r (power [a] (n+1)) = r [] := by simpa [shift] using congrFun h []
  have ctx := needed fin bound safe (q:=r) (fun _ _ e => e) _ _ root
  refine ⟨x++power [a] n, suff _ _ ?_⟩
  have t := congrFun ctx x
  rw [plus] at t
  simpa [context,show power [a] 1 = [a] from rfl] using t

theorem exact_test {q : List A → Y} (fin : List Y) (bound : ∀ t, q t ∈ fin)
    (f : follows q) :
    preserves q ↔ covers q (context q) ∧
      ∀ (a : A) (x : List A), ∃ y, q (y++[a]) = q x := by
  have same : covers q q := fun _ _ e => e
  constructor
  · exact fun h => ⟨needed fin bound h same,necessary fin bound h same⟩
  · rintro ⟨ctx,surj⟩ p a u v e
    exact enough q _ _ (onto f surj p a u v (ctx _ _ e))

#print axioms exact_test
#print axioms full_cancel
#print axioms needed
#print axioms reusable
#print axioms onto
#print axioms necessary
end Context
