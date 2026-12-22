import Third
import Rows

/-! A loss of return has a static witness in the comparison table or
a symmetry violation in the legal moves. The general statement does
not assume the moves respect any symmetry. -/
namespace ChangeQuestion.Witness
open Return Order
open scoped Classical
set_option autoImplicit false
variable {S Q : Type} {D : S → S → Bool} {R : S → S → Prop} {p t : S}

def Outside (D : S → S → Bool) (p t : S) :=
  ∃ r, r ≠ p ∧ r ≠ t ∧ D r p ≠ D r t

noncomputable def swap (p t a : S) : S := if a = p then t else if a = t then p else a

theorem twice (p t a : S) : swap p t (swap p t a) = a := by
  unfold swap
  grind

theorem involution (diag : ∀ a, D a a = false) (symm : ∀ a b, D a b = D b a)
    (p t : S) : (∀ a b, D (swap p t a) (swap p t b) = D a b) ↔ ¬ Outside D p t := by
  constructor
  · rintro h ⟨r,u,v,ne⟩
    exact ne (by simpa [swap,u,v] using (h r p).symm)
  · intro none a b
    have same (r : S) (u : r ≠ p) (v : r ≠ t) : D r p = D r t :=
      Classical.byContradiction fun ne => none ⟨r,u,v,ne⟩
    have other (r : S) (u : r ≠ p) (v : r ≠ t) : D p r = D t r := by
      rw [symm p r,symm t r,same r u v]
    unfold swap
    grind

/-- The asymmetric step can be located on the very path in question. -/
theorem broken {a b : S} (forward : Path R a b) (f : S → S)
    (bad : ¬ Path R (f a) (f b)) :
    ∃ u v, Path R a u ∧ R u v ∧ Path R v b ∧ ¬ R (f u) (f v) := by
  induction forward with
  | stay => exact (bad (.stay _)).elim
  | @step a u b h tail ih =>
    by_cases e : R (f a) (f u)
    · obtain ⟨i,j,first,edge,rest,no⟩ := ih fun k => bad (.step e k)
      exact ⟨i,j,.step h first,edge,rest,no⟩
    exact ⟨a,u,.stay _,h,tail,e⟩

theorem alternative (diag : ∀ a, D a a = false) (symm : ∀ a b, D a b = D b a)
    (loss : OneWay R p t) :
    Outside D p t ∨
      ((∀ a b, D (swap p t a) (swap p t b) = D a b) ∧
      ∃ u v, Path R p u ∧ R u v ∧ Path R v t ∧ ¬ R (swap p t u) (swap p t v)) := by
  by_cases e : Outside D p t
  · exact .inl e
  have ne : t ≠ p := fun h => loss.2 (h ▸ Path.stay _)
  right
  refine ⟨(involution diag symm p t).mpr e, broken loss.1 _ ?_⟩
  simpa [swap,ne] using loss.2

theorem necessary (diag : ∀ a, D a a = false) (symm : ∀ a b, D a b = D b a)
    (inv : Invariant D R) (loss : OneWay R p t) : Outside D p t := by
  rcases alternative diag symm loss with h|⟨keep,i,j,_,edge,_,bad⟩
  · exact h
  exact (bad (inv ⟨swap p t,swap p t,twice p t,twice p t,keep⟩ i j edge)).elim

theorem after_word (diag : ∀ a, D a a = false) (symm : ∀ a b, D a b = D b a)
    (M : Machine Q S) (inv : Invariant D (Arrow M)) (p : S) (w : List Q)
    (none : ¬ ∃ v, go M p (w ++ v) = p) : Outside D p (go M p w) := by
  refine necessary diag symm inv ⟨(path_iff _ _ _).mpr ⟨w,rfl⟩,?_⟩
  intro back
  obtain ⟨v,hv⟩ := (path_iff _ _ _).mp back
  exact none ⟨v,by rw [Return.append,hv]⟩

/-- Three states suffice. Point 0 is isolated, 1 and 2 are other.
The only outside witness to the loss from 0 to 1 is 2. -/
def tri (i j : Fin 3) := decide (i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j)

theorem sharp :
    Rows.Law tri (Third.machine tri).step ∧
    (Third.machine tri).step 1 0 = 1 ∧
    (∀ v, go (Third.machine tri) 0 (1::v) = 1) ∧
    (∀ r : Fin 3, (r ≠ 0 ∧ r ≠ 1 ∧ tri r 0 ≠ tri r 1) ↔ r = 2) ∧
    (diff (Third.machine tri) 0 0 2 = false ∧ diff (Third.machine tri) 1 0 2 = true) := by
  have diag : ∀ a, tri a a = false := by decide
  have symm : ∀ a b, tri a b = tri b a := by decide
  have up : Third.lt tri 0 1 := by
    unfold Third.lt Third.extend
    decide
  have top : Third.Maximal tri 1 := by
    unfold Third.Maximal Third.lt Third.extend
    decide
  have step := (Third.contrast tri diag symm 0 1 up).1
  refine ⟨⟨Third.repeatable tri diag,Third.equivariant tri⟩,step,?_,by decide,?_⟩
  · intro v
    rw [go,step,Third.fixed tri 1 top]
  · rw [Third.baseline tri diag symm 0 0 (fun _ h => h) 2,
        Third.baseline tri diag symm 0 1 up.1 2]
    decide

end ChangeQuestion.Witness
#print axioms ChangeQuestion.Witness.twice
#print axioms ChangeQuestion.Witness.involution
#print axioms ChangeQuestion.Witness.broken
#print axioms ChangeQuestion.Witness.alternative
#print axioms ChangeQuestion.Witness.necessary
#print axioms ChangeQuestion.Witness.after_word
#print axioms ChangeQuestion.Witness.sharp
