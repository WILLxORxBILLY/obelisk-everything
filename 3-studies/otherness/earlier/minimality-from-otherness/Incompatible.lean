import Fifth
import Three

/-! The nine trials force some histories to stay separate. Two different
instruments that pass all nine make individually maximal, incompatible
identifications, even relative to just those necessary separations. -/
namespace ChangeQuestion.Incompatible
open Return Record Layer
set_option autoImplicit false
abbrev Q := Fin 3
abbrev Word := List Q
abbrev Rel := Word → Word → Prop

def kernel {S : Type} (M : Machine Q S) (s : S) : Rel :=
  fun u v => go M s u = go M s v

def future {S : Type} (M : Machine Q S) (s : S) : Rel :=
  fun u v => Same M (go M s u) (go M s v)

def Extends (R T : Rel) : Prop := ∀ u v, T u v → R u v

structure Necessary (R : Rel) : Prop where
  eqv : Equivalence R
  right : ∀ u v w, R u v → R (u ++ w) (v ++ w)
  first : ∀ i, ¬ R [] [i]
  apart : ∀ i j, i ≠ j → ¬ R [i] [j,i]

theorem future_ok {S : Type} {M : Machine Q S} {s : S} (d : Data M s) :
    Necessary (future M s) := by
  refine ⟨⟨fun _ => same_refl _ _,fun e => same_symm _ e,fun e f => same_trans _ e f⟩,
    ?_,Three.first d,fun _ _ e => Three.apart d e.symm⟩
  intro u v w e
  rw [future,Return.append,Return.append]
  exact stable M e w

theorem follows {S : Type} (M : Machine Q S) (s : S) :
    Extends (future M s) (kernel M s) := by
  intro u v e
  unfold kernel at e
  rw [future,e]
  exact same_refl _ _

theorem kernel_ok {S : Type} {M : Machine Q S} {s : S} (d : Data M s) :
    Necessary (kernel M s) := by
  have h := future_ok d
  refine ⟨⟨fun _ => rfl,fun e => Eq.symm e,fun e f => Eq.trans e f⟩,
    ?_,fun i e => h.first i (follows M s _ _ e),
    fun i j ne e => h.apart i j ne (follows M s _ _ e)⟩
  intro u v w e
  unfold kernel at e
  rw [kernel,Return.append,Return.append,e]

def four := kernel Sharp.native none
def five := kernel Fifth.rival Fifth.initial

theorem valid : Necessary four ∧ Necessary five :=
  ⟨kernel_ok Fifth.both.1,kernel_ok Fifth.both.2⟩

/-- Even transitive closure contradicts one observed distinction. -/
theorem incompatible {R : Rel} (trans : ∀ {u v w}, R u v → R v w → R u w)
    (separate : ¬ R [] [0]) (a : Extends R four) (b : Extends R five) : False := by
  exact separate (trans (a [] [0,0] rfl)
    (trans (b [0,0] [0,0,0] rfl) (a [0,0,0] [0] rfl)))

theorem no_common : ¬ ∃ R, Necessary R ∧ Extends R four ∧ Extends R five := by
  rintro ⟨R,h,a,b⟩
  exact incompatible (R:=R) (fun l r => h.eqv.trans l r) (h.first 0) a b

variable {R : Rel} (h : Necessary R)

/-- For any two different active names i,j, ask the remaining name
and then i. Both machines reach j. -/
theorem third : ∀ i j : Q, i ≠ j →
    ∃ k : Q, i ≠ k ∧ go Sharp.native none [k,i] = go Sharp.native none [j] ∧
      go Fifth.rival Fifth.initial [k,i] = go Fifth.rival Fifth.initial [j] := by
  decide +kernel

include h

theorem active (extension : Extends R four ∨ Extends R five) (i j : Q)
    (e : R [i] [j]) : i = j := by
  by_cases ne : i = j
  · exact ne
  obtain ⟨k,ik,a,b⟩ := third i j ne
  have move : R [j] [k,i] := extension.elim
    (fun f => f _ _ a.symm) (fun f => f _ _ b.symm)
  exact (h.apart i k ik (h.eqv.trans e move)).elim

def rep4 : Fifth.Four → Word
  | none => []
  | some i => [i]

def rep5 : Fifth.Five → Word
  | none => [0,0]
  | some p => rep4 p

omit h in
theorem reaches4 (p : Fifth.Four) : go Sharp.native none (rep4 p) = p := by
  cases p <;> rfl

omit h in
theorem reaches5 (p : Fifth.Five) : go Fifth.rival Fifth.initial (rep5 p) = p := by
  rcases p with _|(_|_) <;> rfl

theorem within4 (extension : Extends R four ∨ Extends R five) (p t : Fifth.Four)
    (e : R (rep4 p) (rep4 t)) : p = t := by
  rcases p with _|i <;> rcases t with _|j
  · rfl
  · exact (h.first j e).elim
  · exact (h.first i (h.eqv.symm e)).elim
  · exact congrArg some (active h extension i j e)

/-- Absorption plus right extension prevents even one active state
from merging with the sink. -/
theorem no_sink (extension : Extends R five) (i : Q) : ¬ R [i] [0,0] := by
  intro e
  obtain ⟨j,ij,_⟩ := Three.spare i i
  have step : R [i,j] [0,0,j] := h.right [i] [0,0] [j] e
  have fixed : R [0,0,j] [0,0] := extension _ _ rfl
  have swap : ∀ a b : Q, go Fifth.rival Fifth.initial [a,b] =
      go Fifth.rival Fifth.initial [b,a] := by decide +kernel
  have merge := h.eqv.trans e (h.eqv.symm (h.eqv.trans step fixed))
  exact h.apart i j ij (h.eqv.trans merge (extension _ _ (swap i j)))

theorem outside (extension : Extends R five) (p : Fifth.Four) : ¬ R (rep4 p) [0,0] := by
  cases p with
  | some i => exact no_sink h extension i
  | none =>
    intro e
    have step : R [0] [0,0,0] := h.right [] [0,0] [0] e
    exact no_sink h extension 0 (h.eqv.trans step (extension _ _ rfl))

theorem within5 (extension : Extends R five) (p t : Fifth.Five)
    (e : R (rep5 p) (rep5 t)) : p = t := by
  rcases p with _|i <;> rcases t with _|j
  · rfl
  · exact (outside h extension j (h.eqv.symm e)).elim
  · exact (outside h extension i e).elim
  · exact congrArg some (within4 h (.inr extension) i j e)

theorem exact_of_reps {S : Type} (M : Machine Q S) (s : S) (repr : S → Word)
    (reaches : ∀ p, go M s (repr p) = p)
    (extension : Extends R (kernel M s)) (distinct : ∀ p t, R (repr p) (repr t) → p = t) :
    R = kernel M s := by
  funext u v
  apply propext
  refine ⟨?_,extension _ _⟩
  intro e
  exact distinct _ _ (h.eqv.trans (extension _ _ (reaches (go M s u)))
    (h.eqv.trans e (extension _ _ (reaches (go M s v)).symm)))

theorem maximal_four (extension : Extends R four) : R = four :=
  exact_of_reps h Sharp.native none rep4 reaches4 extension (within4 h (.inl extension))

theorem maximal_five (extension : Extends R five) : R = five :=
  exact_of_reps h Fifth.rival Fifth.initial rep5 reaches5 extension (within5 h extension)

omit h in
theorem measured :
    future Sharp.native none = four ∧ future Fifth.rival Fifth.initial = five :=
  ⟨maximal_four (future_ok Fifth.both.1) (follows _ _),
   maximal_five (future_ok Fifth.both.2) (follows _ _)⟩

end ChangeQuestion.Incompatible
#print axioms ChangeQuestion.Incompatible.future_ok
#print axioms ChangeQuestion.Incompatible.follows
#print axioms ChangeQuestion.Incompatible.kernel_ok
#print axioms ChangeQuestion.Incompatible.valid
#print axioms ChangeQuestion.Incompatible.incompatible
#print axioms ChangeQuestion.Incompatible.no_common
#print axioms ChangeQuestion.Incompatible.third
#print axioms ChangeQuestion.Incompatible.active
#print axioms ChangeQuestion.Incompatible.reaches4
#print axioms ChangeQuestion.Incompatible.reaches5
#print axioms ChangeQuestion.Incompatible.within4
#print axioms ChangeQuestion.Incompatible.no_sink
#print axioms ChangeQuestion.Incompatible.outside
#print axioms ChangeQuestion.Incompatible.within5
#print axioms ChangeQuestion.Incompatible.exact_of_reps
#print axioms ChangeQuestion.Incompatible.maximal_four
#print axioms ChangeQuestion.Incompatible.maximal_five
#print axioms ChangeQuestion.Incompatible.measured
