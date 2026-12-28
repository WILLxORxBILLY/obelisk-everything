import Persistence

/-! Compare two trials at each position. A difference between change
records is exactly a switch of the inter-trial disagreement bit. -/
namespace ChangeQuestion.Balance
open Return Record Triangle
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S)

def gap (p t : S) (i : Q) := xor (M.answer i p) (M.answer i t)
def delta (p t : S) (i j : Q) := xor (diff M p i j) (diff M t i j)

theorem switch (p t : S) (i j : Q) :
    delta M p t i j = xor (gap M p t i) (gap M (M.step i p) (M.step i t) j) := by
  unfold delta diff gap
  cases M.answer i p <;> cases M.answer i t <;>
    cases M.answer j (M.step i p) <;> cases M.answer j (M.step i t) <;> rfl

/-- Process the word w, with one further question j to read the last gap.
Only the XOR of differences between change records is accumulated. -/
def emitted (p t : S) : List Q → Q → Bool
  | [], _ => false
  | i::w, j => xor (delta M p t i (w.headD j)) (emitted (M.step i p) (M.step i t) w j)

theorem balance (p t : S) (w : List Q) (j : Q) :
    emitted M p t w j = xor (gap M p t (w.headD j)) (gap M (go M p w) (go M t w) j) := by
  induction w generalizing p t with
  | nil => simp [emitted,go]
  | cons i w ih =>
    rw [emitted,switch,ih,go,go,List.headD_cons]
    simp [← Bool.xor_assoc]

theorem merge (p t : S) (w : List Q) (j : Q) (e : go M p w = go M t w) :
    emitted M p t w j = gap M p t (w.headD j) := by simp [balance,e,gap]

/-- When all questions compare the same single bit, up to a question
dependent complement, there is one raw gap D for every question. -/
def Common (D : S → S → Bool) := ∀ p t i, gap M p t i = D p t

theorem blindness (D : S → S → Bool) (h : Common M D) (p t : S) :
    Same M p t ↔ ∀ w, D (go M p w) (go M t w) = D p t := by
  have local_iff (x y : S) (i j : Q) :
      diff M x i j = diff M y i j ↔ D (M.step i x) (M.step i y) = D x y := by
    have e := switch M x y i j
    rw [h,h,delta] at e
    revert e
    cases diff M x i j <;> cases diff M y i j <;> cases D (M.step i x) (M.step i y) <;>
      cases D x y <;> decide
  constructor
  · intro eq w
    induction w generalizing p t with
    | nil => rfl
    | cons i w ih =>
      have s := (local_iff p t i i).mp (eq [i,i] [] i i [] rfl)
      exact (ih _ _ (stable M eq [i])).trans s
  · intro a _ u i j _ _
    apply (local_iff _ _ i j).mpr
    have l := a (u ++ [i])
    rw [Return.append,Return.append,go,go,go,go] at l
    exact l.trans (a u).symm

theorem raw (D : S → S → Bool) (binary : Binary D)
    (q : Q → S) (rows : ∀ i p, M.answer i p = D (q i) p) : Common M D := by
  obtain ⟨b,a⟩ := (binary_iff D).mp binary
  intro p t i
  rw [gap,rows,rows,a,a,a]
  cases b (q i) <;> cases b p <;> cases b t <;> rfl

theorem visible_loss (D : S → S → Bool) (h : Common M D)
    (p t : S) (edge : D p t = true) (obs : ¬ Same M p t) :
    ∃ w, D (go M p w) (go M t w) = false := by
  apply Classical.byContradiction
  intro n
  apply obs
  apply (blindness M D h p t).mpr
  intro w
  rw [edge]
  cases e : D (go M p w) (go M t w) with
  | true => rfl
  | false => exact (n ⟨w,e⟩).elim

theorem two_values (D : S → S → Bool) (h : Common M D)
    (sep : ∀ p t, D p t = false ↔ p = t) (p t : S) :
    ∃ w, go M p w = go M t w ∨ Same M p t := by
  by_cases eq : Same M p t
  · exact ⟨[],Or.inr eq⟩
  have edge : D p t = true := by
    cases a : D p t with
    | true => rfl
    | false => exact (eq ((sep p t).mp a ▸ same_refl _ _)).elim
  obtain ⟨w,a⟩ := visible_loss M D h p t edge eq
  exact ⟨w,Or.inl ((sep _ _).mp a)⟩

end ChangeQuestion.Balance
#print axioms ChangeQuestion.Balance.switch
#print axioms ChangeQuestion.Balance.balance
#print axioms ChangeQuestion.Balance.merge
#print axioms ChangeQuestion.Balance.blindness
#print axioms ChangeQuestion.Balance.raw
#print axioms ChangeQuestion.Balance.visible_loss
#print axioms ChangeQuestion.Balance.two_values
