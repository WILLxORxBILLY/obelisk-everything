import Destination

/-! The Missing Triangle Theorem. A purely static condition governs
what every repeatable two-endpoint expression can erase. -/
namespace ChangeQuestion.Fork
open Return Record Terms
set_option autoImplicit false
variable {S : Type} (D : S → S → Bool)

def Closed := ∀ p q r, D p q = false → D q r = false → D p r = false
def Repeats (t : Term) := ∀ q p, D q (eval D t p q) = D q p
def NoLoss (t : Term) := ∀ s u v w,
   ¬ Same (model D t) (go (model D t) s u) (go (model D t) s v) →
   ¬ Same (model D t) (go (model D t) s (u ++ w)) (go (model D t) s (v ++ w))
def Holds (t : Term) := ∀ p r w, D p r = true →
    D (go (model D t) p w) (go (model D t) r w) = true

def adopt : Term := .branch .question .current .current .question

theorem update (p q : S) : eval D adopt p q = if D q p then p else q := rfl

variable (diag : ∀ x, D x x = false) (symm : ∀ x y, D x y = D y x)
include diag in
theorem repeats : Repeats D adopt := by
  intro q p
  rw [update]
  split <;> simp_all

include diag symm
omit diag in
theorem row (h : Closed D) (p q : S) (e : D q p = false) (r : S) :
    D r p = D r q := by
  have a : D r p = false → D r q = false :=
    fun f => h r p q f ((symm p q).trans e)
  have b : D r q = false → D r p = false := fun f => h r q p f e
  revert a b
  cases D r p <;> cases D r q <;> decide

theorem unchanged (h : Closed D) (t : Term) (rep : Repeats D t) (p : S) (u : List S) (r : S) :
    D r (go (model D t) p u) = D r p := by
  induction u generalizing p with
  | nil => rfl
  | cons q u ih =>
    rw [go,ih]
    change D r (eval D t p q) = D r p
    have f := rep q p
    rw [collapse D diag symm] at f ⊢
    split
    · rename_i a
      rw [ite_eq_left a,diag] at f
      exact (row D symm h p q f.symm r).symm
    · rfl

theorem motionless (h : Closed D) (t : Term) (rep : Repeats D t) (s : S) (u v : List S) :
    Same (model D t) (go (model D t) s u) (go (model D t) s v) := by
  intro w a i j b _
  have formula (c : List S) :
      diff (model D t) (go (model D t) s c) i j = xor (D i s) (D j s) := by
    have f := unchanged D diag symm h t rep s (c ++ [i]) j
    rw [Return.append,go,go] at f
    change xor (D i (go (model D t) s c)) (D j ((model D t).step i (go (model D t) s c))) = _
    rw [f,unchanged D diag symm h t rep]
  rw [← Return.append,← Return.append,formula,formula]

/-- Start from the middle q. One letter prepares each endpoint. A fresh
p,q change distinguishes them. One q silently collapses them. -/
theorem loss (p q r : S) (l : D p q = false) (b : D q r = false) (a : D p r = true) :
    let M := model D adopt
    go M q [p] = p ∧ go M q [r] = r ∧
    diff M p p q = false ∧ diff M r p q = true ∧
    D q p = D q r ∧ M.step q p = q ∧ M.step q r = q ∧
    ¬ NoLoss D adopt ∧ ¬ Holds D adopt := by
  let M := model D adopt
  have x : M.step p q = p := by change eval D adopt q p = p; rw [update,l]; rfl
  have y : M.step r q = r := by change eval D adopt q r = r; rw [update,symm r q,b]; rfl
  have k : D q p = false := (symm q p).trans l
  have z : M.step q p = q := by change eval D adopt p q = q; rw [update,k]; rfl
  have e : M.step q r = q := by change eval D adopt r q = q; rw [update,b]; rfl
  have f : diff M p p q = false := by simp [M,model,diff,update,diag,k]
  have g : diff M r p q = true := by simp [M,model,diff,update,a,b]
  refine ⟨x,y,f,g,k.trans b.symm,z,e,?_,?_⟩
  · intro no
    apply no q [p] [r] [q]
    · intro same
      have test : diff M (M.step p q) p q = diff M (M.step r q) p q :=
        same [p,q] [] p q [] rfl
      rw [x,y,f,g] at test
      contradiction
    · change Same M (M.step q (M.step p q)) (M.step q (M.step r q))
      rw [x,y,z,e]
      exact same_refl _ _
  · intro holds
    have fail : D (M.step q p) (M.step q r) = true := holds p r [q] a
    rw [z,e,diag] at fail
    contradiction

theorem triangle :
    Closed D ↔ ∀ t, Repeats D t → NoLoss D t := by
  constructor
  · exact fun h t rep s u v _ ne => (ne (motionless D diag symm h t rep s u v)).elim
  intro h p q r a b
  cases e : D p r with
  | false => rfl
  | true =>
    obtain ⟨_,_,_,_,_,_,_,bad,_⟩ := loss D diag symm p q r a b e
    exact (bad (h adopt (repeats D diag))).elim

theorem raw :
    Closed D ↔ ∀ t, Repeats D t → Holds D t := by
  constructor
  · intro h t rep p r w e
    rw [unchanged D diag symm h t rep,symm,unchanged D diag symm h t rep,symm,e]
  intro h p q r a b
  cases e : D p r with
  | false => rfl
  | true =>
    obtain ⟨_,_,_,_,_,_,_,_,bad⟩ := loss D diag symm p q r a b e
    exact (bad (h adopt (repeats D diag))).elim

end ChangeQuestion.Fork
#print axioms ChangeQuestion.Fork.update
#print axioms ChangeQuestion.Fork.repeats
#print axioms ChangeQuestion.Fork.row
#print axioms ChangeQuestion.Fork.unchanged
#print axioms ChangeQuestion.Fork.motionless
#print axioms ChangeQuestion.Fork.loss
#print axioms ChangeQuestion.Fork.triangle
#print axioms ChangeQuestion.Fork.raw
