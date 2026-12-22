import Separation

/-! Remove the finite menu from the separation theorem. A chain of
equivalences has a union. Close the starting equivalence under one
chosen enlargement and all nonempty chain unions. The resulting tower
is itself a chain and its union is fixed by the enlargement. -/
namespace ChangeQuestion.Separation.Relation
open Return Triangle Factor Cut
set_option autoImplicit false
variable {Q : Type}
local infix:50 " ≼ " => Includes
variable {R T U : Relation Q}

theorem le_refl (R : Relation Q) : R ≼ R := fun e => e
theorem pass (a : R ≼ T) (b : T ≼ U) : R ≼ U := fun e => b (a e)
theorem antisymm (a : R ≼ T) (b : T ≼ R) : R = T := by
  have e : R.eq = T.eq := funext fun u => funext fun v => propext ⟨a,b⟩
  cases R
  cases T
  congr

def Chain (A : Relation Q → Prop) :=
  ∀ R, A R → ∀ T, A T → R ≼ T ∨ T ≼ R

def sup (A : Relation Q → Prop) (ne : ∃ R, A R) (c : Chain A) : Relation Q where
  eq u v := ∃ R, A R ∧ R.eq u v
  refl u := ne.elim fun R h => ⟨R,h,R.refl u⟩
  symm := by
    rintro u v ⟨R,h,e⟩
    exact ⟨R,h,R.symm e⟩
  trans := by
    rintro u v w ⟨R,h,e⟩ ⟨T,k,f⟩
    rcases c R h T k with a|a
    · exact ⟨T,k,T.trans (a e) f⟩
    exact ⟨R,h,R.trans e (a f)⟩
  right := by
    rintro u v ⟨R,h,e⟩ w
    exact ⟨R,h,R.right e w⟩
  square u w := ne.elim fun R h => ⟨R,h,R.square u w⟩

theorem above {A : Relation Q → Prop} {ne c} (h : A R) : R ≼ sup A ne c :=
  fun e => ⟨R,h,e⟩

theorem least {A : Relation Q → Prop} {ne c} (h : ∀ R, A R → R ≼ T) :
    sup A ne c ≼ T := by
  rintro u v ⟨R,k,e⟩
  exact h R k e

inductive Tower (B : Relation Q) (F : Relation Q → Relation Q) : Relation Q → Prop where
  | base : Tower B F B
  | next {R : Relation Q} : Tower B F R → Tower B F (F R)
  | join (A : Relation Q → Prop) (ne : ∃ R, A R) (c : Chain A) :
      (∀ R, A R → Tower B F R) → Tower B F (sup A ne c)

variable {B : Relation Q} {F : Relation Q → Relation Q}
variable (inc : ∀ R, R ≼ F R)
include inc

theorem bottom (h : Tower B F R) : B ≼ R := by
  induction h with
  | base => exact le_refl _
  | next h ih => exact pass ih (inc _)
  | join A ne c h ih =>
    obtain ⟨T,t⟩ := ne
    exact pass (ih T t) (above t)

def Good (B : Relation Q) (F : Relation Q → Relation Q) (R : Relation Q) :=
  ∀ T, Tower B F T → T ≼ R → T ≠ R → F T ≼ R

theorem compare (h : Tower B F R) (good : Good B F R) (t : Tower B F T) :
    T ≼ R ∨ F R ≼ T := by
  induction t with
  | base => exact .inl (bottom inc h)
  | @next T t ih =>
    rcases ih with a|a
    · by_cases e : T = R
      · subst T; exact .inr (le_refl _)
      exact .inl (good T t a e)
    exact .inr (pass a (inc _))
  | join A ne c h ih =>
    by_cases low : ∀ T, A T → T ≼ R
    · exact .inl (least low)
    obtain ⟨U,bad⟩ := Classical.not_forall.mp low
    have u : A U := Classical.byContradiction fun n => bad fun e => (n e).elim
    exact .inr (pass ((ih U u).resolve_left (fun k => bad fun _ => k)) (above u))

theorem good_all (h : Tower B F R) : Good B F R := by
  induction h with
  | base =>
    intro T t a n
    exact (n (antisymm a (bottom inc t))).elim
  | @next R h ih =>
    intro T t a n
    rcases compare inc h ih t with k|k
    · by_cases e : T = R
      · subst T; exact le_refl _
      exact pass (ih T t k e) (inc R)
    exact (n (antisymm a k)).elim
  | join A ne c h ih =>
    intro T t a n
    by_cases k : ∀ U, A U → U ≼ T
    · exact (n (antisymm a (least k))).elim
    obtain ⟨U,bad⟩ := Classical.not_forall.mp k
    have u : A U := Classical.byContradiction fun no => bad fun e => (no e).elim
    have d : ¬ U ≼ T := fun l => bad fun _ => l
    rcases compare inc (h U u) (ih U u) t with l|l
    · have neq : T ≠ U := fun e => d (by rw [e]; exact le_refl _)
      exact pass (ih U u T t l neq) (above u)
    exact (d (pass (inc U) l)).elim

theorem linear (B : Relation Q) : Chain (Tower B F) := by
  intro R h T t
  rcases compare inc h (good_all inc h) t with a|a
  · exact .inr a
  exact .inl (pass (inc _) a)

theorem fixed (B : Relation Q) : ∃ R, Tower B F R ∧ F R ≼ R := by
  have ne : ∃ R, Tower B F R := ⟨B,.base⟩
  let R := sup _ ne (linear inc B)
  have top : Tower B F R := .join _ ne (linear inc B) (fun _ h => h)
  exact ⟨R,top,above (.next top)⟩

omit inc
open scoped Classical

def OpenName (z : List Q) (R : Relation Q) (i : Q) := ¬ R.eq [i] [] ∧ ¬ R.eq [i] z
noncomputable def grow (z : List Q) (R : Relation Q) :=
  if h : ∃ i, OpenName z R i then R.merge (Classical.choose h) else R

theorem extensive (z : List Q) (R : Relation Q) : R ≼ grow z R := by
  unfold grow
  split
  · exact fun e => .inl e
  exact le_refl _

theorem avoids (z : List Q) (apart : ¬ B.eq [] z) (h : Tower B (grow z) R) :
    ¬ R.eq [] z := by
  induction h with
  | base => exact apart
  | @next R h ih =>
    unfold grow
    split
    · rename_i p
      exact fun e => e.elim ih (Classical.choose_spec p).2
    exact ih
  | join A ne c h ih =>
    rintro ⟨U,u,e⟩
    exact ih U u e

theorem two_classes (z : List Q) (apart : ¬ B.eq [] z) :
    ∃ T : Relation Q, B.Includes T ∧ ¬ T.eq [] z ∧ ∀ i, T.eq [i] [] ∨ T.eq [i] z := by
  obtain ⟨R,h,r⟩ := fixed (extensive z) B
  refine ⟨R,bottom (extensive z) h,avoids z apart h,?_⟩
  intro i
  apply Classical.byContradiction
  intro bad
  have p : ∃ j, OpenName z R j :=
    ⟨i,fun e => bad (.inl e),fun e => bad (.inr e)⟩
  unfold grow at r
  rw [dite_eq_left p] at r
  exact (Classical.choose_spec p).1 (r (.inr (R.square [] [Classical.choose p])))

end ChangeQuestion.Separation.Relation

namespace ChangeQuestion.Unbounded
open Return Triangle Factor Cut Separation
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S} {s : S}

theorem distinguish (h : Replay M s) (a b : List Q)
    (ne : ¬ Record.Same M (go M s a) (go M s b)) :
    ∃ D, Law M s D ∧ D a b = true := by
  let R := observable h
  let z := a ++ b
  have apart : ¬ R.eq [] z := by
    intro back
    have f : R.eq (a ++ b) (b ++ b) :=
      R.trans (R.symm back) (R.symm (R.square [] b))
    exact ne ((R.cancel a b b).mp f)
  obtain ⟨T,inc,out,atoms⟩ := Relation.two_classes z apart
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

theorem equivalence : Separates M s ↔ Replay M s := by
  refine ⟨Cut.inevitable,?_⟩
  intro h a b linked
  apply Classical.byContradiction
  intro bad
  obtain ⟨D,law,diff⟩ := distinguish h a b bad
  have e : D a b = D [] [] := linked D law [] []
  have zero := law.1 [] [] []
  rw [Bool.xor_self] at zero
  exact Bool.noConfusion (zero.trans (e.symm.trans diff))

end ChangeQuestion.Unbounded
#print axioms ChangeQuestion.Separation.Relation.bottom
#print axioms ChangeQuestion.Separation.Relation.compare
#print axioms ChangeQuestion.Separation.Relation.good_all
#print axioms ChangeQuestion.Separation.Relation.linear
#print axioms ChangeQuestion.Separation.Relation.fixed
#print axioms ChangeQuestion.Separation.Relation.extensive
#print axioms ChangeQuestion.Separation.Relation.avoids
#print axioms ChangeQuestion.Separation.Relation.two_classes
#print axioms ChangeQuestion.Unbounded.distinguish
#print axioms ChangeQuestion.Unbounded.equivalence
