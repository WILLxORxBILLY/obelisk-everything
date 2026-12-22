import Return

/-! A partial experiment may be unavailable, or it may produce any
state. There is one rule on comparison tables. Consistency asks what
happens when we present an induced subtable with fresh labels.
No prior closure of the legal questions under exchange is imposed. -/
namespace ChangeQuestion.Deletion
open Return
set_option autoImplicit false
abbrev Rule := (S : Type) → (S → S → Bool) → S → S → Option S
variable {S : Type} {D : S → S → Bool} {R : Rule}

/-- Consistency only needs to be tested on nonempty diagrams with
at most two points. There is no bound on the ambient type S. -/
def Stable (R : Rule) (D : S → S → Bool) :=
  ∀ (A : Type) (i : A → S), Function.Injective i → ∀ x y : A, (∀ z, z = x ∨ z = y) →
    R S D (i x) (i y) = (R A (fun a b => D (i a) (i b)) x y).map i

def edge (p q : S) : Bool → S := fun b => if b then q else p

theorem injection {p q : S} (ne : p ≠ q) : Function.Injective (edge p q) := by
  intro a b e
  cases a <;> cases b <;> simp_all [edge,Ne.symm ne]

def Local (R : Rule) (D : S → S → Bool) (p q : S) :=
  ∀ (A : Type) (i : A → S), Function.Injective i → ∀ x y : A, (∀ z, z = x ∨ z = y) →
    ((i x = p ∧ i y = q) ∨ (i x = q ∧ i y = p)) →
    R S D (i x) (i y) = (R A (fun a b => D (i a) (i b)) x y).map i

theorem vertex (p : S) (ok : Local R D p p) :
    R S D p p = none ∨ R S D p p = some p := by
  have a := ok Unit (fun _ => p) (fun _ _ _ => rfl) () () (fun _ => .inl rfl) (.inl ⟨rfl,rfl⟩)
  change R S D p p = _ at a
  rw [a]
  cases R Unit (fun _ _ => D p p) () () <;> simp

theorem pair (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
    {p q : S} (ok : Local R D p q) (ne : p ≠ q) :
    (R S D p q = none ∧ R S D q p = none) ∨
    (R S D p q = some p ∧ R S D q p = some q) ∨
    (R S D p q = some q ∧ R S D q p = some p) := by
  have cover : ∀ b : Bool, b = false ∨ b = true := by decide
  have a := ok Bool _ (injection ne) false true cover (.inl ⟨rfl,rfl⟩)
  have b := ok Bool _ (injection (Ne.symm ne)) false true cover (.inr ⟨rfl,rfl⟩)
  have eq : (fun i j => D (edge q p i) (edge q p j)) =
      (fun i j => D (edge p q i) (edge p q j)) := by
    funext i j
    cases i <;> cases j <;> simp [edge,diag,symm p q]
  rw [eq] at b
  change R S D p q = _ at a
  change R S D q p = _ at b
  rw [a,b]
  cases R Bool (fun i j => D (edge p q i) (edge p q j)) false true with
  | none => exact .inl ⟨rfl,rfl⟩
  | some v => cases v
              · exact .inr (.inl ⟨rfl,rfl⟩)
              · exact .inr (.inr ⟨rfl,rfl⟩)

theorem response (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
    {p q r : S} (ok : Local R D p q) (h : R S D p q = some r) :
    (r = p ∧ R S D r q = some p) ∨ (r = q ∧ R S D r p = some p) := by
  by_cases e : p = q
  · subst q
    rcases vertex p ok with a|a <;> simp_all
  rcases pair diag symm ok e with a|a|a <;> grind

/-- Only legal words have a run. Each step can have a different menu. -/
inductive Run (R : Rule) (D : S → S → Bool) : S → List S → S → Prop
  | nil (p) : Run R D p [] p
  | cons {p q r t w} : R S D p q = some r → Run R D r w t → Run R D p (q::w) t

theorem join {s t u : S} {w v : List S} (a : Run R D s w t) (b : Run R D t v u) :
    Run R D s (w ++ v) u := by
  induction a with
  | nil => exact b
  | cons h _ ih => exact .cons h (ih b)

theorem restore (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
    (ok : Stable R D) {p r : S} {w : List S} (a : Run R D p w r) :
    ∃ v, v.length = w.length ∧ Run R D r v p := by
  induction a with
  | nil s => exact ⟨[],rfl,.nil _⟩
  | @cons s q t u w h _ ih =>
    obtain ⟨v,sz,path⟩ := ih
    rcases response diag symm (fun A i a x y z _ => ok A i a x y z) h with ⟨_,again⟩|⟨_,again⟩
    · exact ⟨v ++ [q],by simp [sz], join path (.cons again (.nil _))⟩
    · exact ⟨v ++ [s],by simp [sz], join path (.cons again (.nil _))⟩

/-- A failure of return has a witness at an actual encounter in the run,
possibly when tested in the opposite order. -/
theorem witness (diag : ∀ p, D p p = false) (symm : ∀ p q, D p q = D q p)
    {p r : S} {w : List S} (a : Run R D p w r) (loss : ¬ ∃ v, Run R D r v p) :
    ∃ u s q t v, w = u ++ q::v ∧ Run R D p u s ∧ R S D s q = some t ∧
      Run R D t v r ∧ ¬ Local R D s q := by
  induction a with
  | nil => exact False.elim (loss ⟨[],.nil _⟩)
  | @cons s q t r w h tail ih =>
    by_cases b : ∃ v, Run R D r v t
    · obtain ⟨v,hv⟩ := b
      refine ⟨[],s,q,t,w,rfl,.nil _,h,tail,fun ok => ?_⟩
      rcases response diag symm ok h with ⟨_,again⟩|⟨_,again⟩
      · exact loss ⟨v ++ [q],join hv (.cons again (.nil _))⟩
      · exact loss ⟨v ++ [s],join hv (.cons again (.nil _))⟩
    obtain ⟨u,p,i,j,v,e,first,next,rest,bad⟩ := ih b
    exact ⟨q::u,p,i,j,v,by rw [e,List.cons_append],.cons h first,next,rest,bad⟩

def onlyOthers : Rule := fun _ E p q => if E p q then some q else none

theorem onlyOthers_stable (D : S → S → Bool) : Stable onlyOthers D := by
  intro A i _ x y _
  simp only [onlyOthers]
  split <;> rfl

theorem unavailable (diag : ∀ p, D p p = false) (p : S) :
    onlyOthers S D p p = none := by simp [onlyOthers,diag]

end ChangeQuestion.Deletion
#print axioms ChangeQuestion.Deletion.vertex
#print axioms ChangeQuestion.Deletion.pair
#print axioms ChangeQuestion.Deletion.response
#print axioms ChangeQuestion.Deletion.join
#print axioms ChangeQuestion.Deletion.restore
#print axioms ChangeQuestion.Deletion.witness
#print axioms ChangeQuestion.Deletion.onlyOthers_stable
#print axioms ChangeQuestion.Deletion.unavailable
