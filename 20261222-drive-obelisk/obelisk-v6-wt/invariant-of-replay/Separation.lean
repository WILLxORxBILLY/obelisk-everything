import Cut

/-! A converse to observable replay. Enlarge the indistinguishability
relation one question at a time while keeping a selected word distinct
from the empty word. The resulting two classes supply a conserved test.
Finiteness is used only for the supplied list of question names. -/
namespace ChangeQuestion.Separation
open Return Triangle Factor Cut
set_option autoImplicit false
variable {Q S : Type}

structure Relation (Q : Type) where
  eq : List Q → List Q → Prop
  refl : ∀ u, eq u u
  symm : ∀ {u v}, eq u v → eq v u
  trans : ∀ {u v w}, eq u v → eq v w → eq u w
  right : ∀ {u v}, eq u v → ∀ w, eq (u ++ w) (v ++ w)
  square : ∀ u w, eq ((u ++ w) ++ w) u

namespace Relation
variable (R : Relation Q)

theorem cancel (u v w : List Q) : R.eq (u ++ w) (v ++ w) ↔ R.eq u v := by
  refine ⟨fun e => ?_,fun e => R.right e w⟩
  exact R.trans (R.symm (R.square u w)) (R.trans (R.right e w) (R.square v w))

theorem swap (u a b : List Q) : R.eq (u ++ a ++ b) (u ++ b ++ a) := by
  have e := R.right (R.square u (a ++ b)) (b ++ a)
  have f := R.right (R.square (u ++ a ++ b ++ a) b) a
  have g := R.square (u ++ a ++ b) a
  simp only [List.append_assoc] at *
  exact R.trans (R.symm (R.trans f g)) e

theorem commute (u v : List Q) : R.eq (u ++ v) (v ++ u) := R.swap [] u v

def merge (i : Q) : Relation Q where
  eq u v := R.eq u v ∨ R.eq (u ++ [i]) v
  refl u := .inl (R.refl u)
  symm := by
    rintro a b (h|h)
    · exact .inl (R.symm h)
    exact .inr (R.trans (R.right (R.symm h) [i]) (R.square a [i]))
  trans := by
    rintro a b c (h|h) (g|g)
    · exact .inl (R.trans h g)
    · exact .inr (R.trans (R.right h [i]) g)
    · exact .inr (R.trans h g)
    exact .inl (R.trans (R.symm (R.square a [i])) (R.trans (R.right h [i]) g))
  right := by
    rintro a b (h|h) w
    · exact .inl (R.right h w)
    exact .inr (R.trans (R.swap a w [i]) (R.right h w))
  square u w := .inl (R.square u w)

def Includes (T : Relation Q) := ∀ {u v}, R.eq u v → T.eq u v

/-- Retain distinction of z and the empty word. Any named question
that cannot be merged with the empty word already agrees with z. -/
theorem extend (L : List Q) (z : List Q) (bad : ¬ R.eq [] z) :
    ∃ T : Relation Q, R.Includes T ∧ ¬ T.eq [] z ∧
      ∀ i ∈ L, T.eq [i] [] ∨ T.eq [i] z := by
  induction L generalizing R with
  | nil => exact ⟨R,fun h => h,bad,by simp⟩
  | cons i L ih =>
    by_cases yes : R.eq [i] z
    · obtain ⟨T,inc,ne,all⟩ := ih R bad
      refine ⟨T,inc,ne,?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with rfl|hj
      · exact .inr (inc yes)
      exact all j hj
    have still : ¬ (R.merge i).eq [] z := fun h => h.elim bad yes
    obtain ⟨T,inc,ne,all⟩ := ih _ still
    refine ⟨T,fun h => inc (.inl h),ne,?_⟩
    intro j hj
    rcases List.mem_cons.mp hj with rfl|hj
    · exact .inl (inc (.inr (R.square [] [j])))
    exact all j hj

theorem dichotomy (z : List Q) (atoms : ∀ i, R.eq [i] [] ∨ R.eq [i] z) (u : List Q) :
    R.eq u [] ∨ R.eq u z := by
  induction u with
  | nil => exact .inl (R.refl [])
  | cons i u ih =>
    rcases atoms i with e|e
    · have f : R.eq (i::u) u := R.right e u
      exact ih.imp (R.trans f) (R.trans f)
    have f : R.eq (i::u) (u ++ z) := R.trans (R.right e u) (R.commute z u)
    rcases ih with h|h
    · exact .inr (R.trans f (R.right h z))
    exact .inl (R.trans f (R.trans (R.right h z) (R.square [] z)))


open scoped Classical
noncomputable def bit (u : List Q) : Bool := decide (R.eq u [])

theorem constant {u v : List Q} (h : R.eq u v) : R.bit u = R.bit v := by
  have e : R.eq u [] ↔ R.eq v [] := ⟨R.trans (R.symm h),R.trans h⟩
  simp [bit,e]

theorem bit_eq (z : List Q) (atoms : ∀ i, R.eq [i] [] ∨ R.eq [i] z) (u v : List Q) :
    R.bit u = R.bit v ↔ R.eq u v := by
  refine ⟨fun h => ?_,R.constant⟩
  have e : R.eq u [] ↔ R.eq v [] := by simpa [bit] using h
  by_cases hu : R.eq u []
  · exact R.trans hu (R.symm (e.mp hu))
  exact R.trans ((R.dichotomy z atoms u).resolve_left hu)
    (R.symm ((R.dichotomy z atoms v).resolve_left (mt e.mpr hu)))

noncomputable def test (u v : List Q) := xor (R.bit u) (R.bit v)

theorem preserved (z : List Q) (atoms : ∀ i, R.eq [i] [] ∨ R.eq [i] z) :
    Preserved R.test := by
  intro u v w
  have e : R.bit (u ++ w) = R.bit (v ++ w) ↔ R.bit u = R.bit v := by
    rw [R.bit_eq z atoms,R.bit_eq z atoms,R.cancel]
  unfold test
  revert e
  cases R.bit (u ++ w) <;> cases R.bit (v ++ w) <;>
    cases R.bit u <;> cases R.bit v <;> decide

end Relation

variable {M : Machine Q S} {s : S}

def Replay (M : Machine Q S) (s : S) :=
  ∀ u w, Record.Same M (go M s (u ++ w ++ w)) (go M s u)

def observable (h : Replay M s) : Relation Q where
  eq u v := Record.Same M (go M s u) (go M s v)
  refl _ := Record.same_refl M _
  symm e := Record.same_symm M e
  trans a b := Record.same_trans M a b
  right e w := by
    rw [Return.append,Return.append]
    exact Record.stable M e w
  square := h

theorem commutes (h : Replay M s) (u a b : List Q) :
    Record.Same M (go M s (u ++ a ++ b)) (go M s (u ++ b ++ a)) :=
  (observable h).swap u a b

theorem distinguish (L : List Q) (cover : ∀ i, i ∈ L) (h : Replay M s)
    (a b : List Q) (ne : ¬ Record.Same M (go M s a) (go M s b)) :
    ∃ D, Law M s D ∧ D a b = true := by
  let R := observable h
  let z := a ++ b
  have apart : ¬ R.eq [] z := by
    intro back
    have f : R.eq (a ++ b) (b ++ b) :=
      R.trans (R.symm back) (R.symm (R.square [] b))
    exact ne ((R.cancel a b b).mp f)
  obtain ⟨T,inc,out,all⟩ := R.extend L z apart
  have atoms := fun i => all i (cover i)
  have law : Law M s T.test := by
    refine ⟨(binary_iff _).mpr ⟨T.bit,fun _ _ => rfl⟩,T.preserved z atoms,?_⟩
    intro u v r t x y
    rw [Relation.test,Relation.test,T.constant (inc x),T.constant (inc y)]
  have diff : T.bit a ≠ T.bit b := by
    intro e
    have same := (T.bit_eq z atoms a b).mp e
    exact out (T.symm (T.trans (T.right same b) (T.square [] b)))
  refine ⟨T.test,law,?_⟩
  unfold Relation.test
  revert diff
  cases T.bit a <;> cases T.bit b <;> decide

theorem separates (L : List Q) (cover : ∀ i, i ∈ L) (h : Replay M s) :
    Separates M s := by
  intro a b linked
  apply Classical.byContradiction
  intro bad
  obtain ⟨D,law,diff⟩ := distinguish L cover h a b bad
  have e : D a b = D [] [] := linked D law [] []
  have zero := law.1 [] [] []
  rw [Bool.xor_self] at zero
  exact Bool.noConfusion (zero.trans (e.symm.trans diff))

theorem equivalence (L : List Q) (cover : ∀ i, i ∈ L) :
    Separates M s ↔ Replay M s :=
  ⟨Cut.inevitable,separates L cover⟩

end ChangeQuestion.Separation
#print axioms ChangeQuestion.Separation.Relation.cancel
#print axioms ChangeQuestion.Separation.Relation.swap
#print axioms ChangeQuestion.Separation.Relation.extend
#print axioms ChangeQuestion.Separation.Relation.dichotomy
#print axioms ChangeQuestion.Separation.Relation.bit_eq
#print axioms ChangeQuestion.Separation.Relation.preserved
#print axioms ChangeQuestion.Separation.commutes
#print axioms ChangeQuestion.Separation.distinguish
#print axioms ChangeQuestion.Separation.separates
#print axioms ChangeQuestion.Separation.equivalence
