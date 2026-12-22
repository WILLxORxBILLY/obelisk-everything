import Return

/-! Operations expressed entirely by comparisons and selection on
the two endpoints. The syntax makes the scope restriction visible.
It has no named constants, hidden registers or third argument. -/
namespace ChangeQuestion.Terms
open Return
set_option autoImplicit false
variable {S : Type} (D : S → S → Bool)

inductive Term where
  | current
  | question
  | branch (a b yes no : Term)

def eval : Term → S → S → S
  | .current, p, _ => p
  | .question, _, q => q
  | .branch a b y n, p, q =>
    if D (eval a p q) (eval b p q) then eval y p q else eval n p q

/-- false selects the current state, true the question. -/
def choose : Term → Bool → Bool
  | .current, _ => false
  | .question, _ => true
  | .branch a b y n, d =>
    if d && xor (choose a d) (choose b d) then choose y d else choose n d

variable (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
include diag symm

theorem collapse (t : Term) (p q : S) :
    eval D t p q = if choose t (D p q) then q else p := by
  have bits (i j : Bool) :
      D (if i then q else p) (if j then q else p) = (D p q && xor i j) := by
    cases i <;> cases j <;> simp [diag,symm q p]
  induction t with
  | current => rfl
  | question => rfl
  | branch a b y n ha hb hy hn =>
    rw [eval,ha,hb,bits,hy,hn,choose]
    split <;> rfl

/-- The earlier state can be supplied as the next question. It need
not be known to the experimenter for this existential statement. -/
theorem one_step (t : Term) (p q : S) : eval D t (eval D t p q) p = p := by
  rw [collapse D diag symm t p q]
  split
  · rename_i h
    rw [collapse D diag symm t q p, symm q p, h]
    rfl
  · rw [collapse D diag symm t p p]
    split <;> rfl

def model (t : Term) : Machine S S where
  answer q s := D q s
  step q s := eval D t s q

theorem bounded (t : Term) (s : S) (w : List S) :
    ∃ v, v.length = w.length ∧ go (model D t) s (w ++ v) = s := by
  induction w generalizing s with
  | nil => exact ⟨[],rfl,rfl⟩
  | cons q w ih =>
    obtain ⟨v,sz,h⟩ := ih ((model D t).step q s)
    refine ⟨v ++ [s],by simp [sz],?_⟩
    rw [List.cons_append,go,← List.append_assoc,Return.append,h]
    exact one_step D diag symm _ _ _

theorem returns (t : Term) (s : S) : Returns (model D t) s :=
  fun w => let ⟨r,_,h⟩ := bounded D diag symm t s w; ⟨r,h⟩

theorem shared {C : Type} (t : Term) (s : S) (ref : Machine S C) (pool : List C)
    (closed : ∀ q c, c ∈ pool → ref.step q c ∈ pool)
    (fits : ∀ w, ∃ c ∈ pool, Agrees (model D t) ref s c w) :
    ∃ c ∈ pool, ∀ w, Agrees (model D t) ref s c w :=
  Return.fixed _ _ _ _ (returns D diag symm t s) closed fits

omit diag symm in
theorem destructive (x y q : S) (ne : x ≠ y) :
    (model D .question).step q x = (model D .question).step q y ∧
    ¬ ∃ w, ∀ p, go (model D .question) p ([q] ++ w) = p := by
  refine ⟨rfl,?_⟩
  rintro ⟨w,h⟩
  exact ne ((h x).symm.trans (h y))

end ChangeQuestion.Terms
#print axioms ChangeQuestion.Terms.collapse
#print axioms ChangeQuestion.Terms.one_step
#print axioms ChangeQuestion.Terms.bounded
#print axioms ChangeQuestion.Terms.returns
#print axioms ChangeQuestion.Terms.shared
#print axioms ChangeQuestion.Terms.destructive
