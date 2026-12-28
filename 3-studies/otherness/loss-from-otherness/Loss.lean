import Pattern
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Basic.Denumerable
import Mathlib.Logic.Equiv.Sum

open Absence Pattern
namespace Loss
variable {I Y : Type}

-- Only pair comparisons of surviving slots are supplied. E is a set of omissions.
def read (E : Set I) (v : I → Bool) (x y : {i // i ∉ E}) := rel v x.val y.val
def robust (T : (I → Bool) → Y) := ∀ i, Rec (read {i}) T

theorem fibres (E : Set I) (v w : I → Bool) :
    read E v = read E w ↔
    (∀ i, i ∉ E → v i = w i) ∨ (∀ i, i ∉ E → v i = !(w i)) := by
  have h := complete (fun i : {i // i ∉ E} => v i.val) (fun i => w i.val)
  rw [show read E v = read E w ↔ _ from h]
  constructor
  · rintro (a | a)
    · exact Or.inl fun i k => congrFun a ⟨i,k⟩
    · exact Or.inr fun i k => a ⟨i,k⟩
  · rintro (a | a)
    · exact Or.inl (funext fun i => a i.val i.property)
    · exact Or.inr fun i => a i.val i.property

theorem finite_edit {T : (I → Bool) → Y} (h : robust T)
    (E : Set I) (fin : E.Finite) (v w : I → Bool)
    (same : ∀ i, i ∉ E → v i = w i) : T v = T w := by
  classical
  induction E, fin using Set.Finite.induction_on generalizing v with
  | empty => exact congrArg T (funext fun i => same i (by simp))
  | @insert i E _ _ ih =>
    let u := fun j => if j = i then w j else v j
    have first := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h i)
    refine (first v u ((fibres _ _ _).mpr (.inl ?_))).trans (ih u ?_)
    · intro j hj
      have ne : j ≠ i := hj
      simp [u,ne]
    · intro j hj
      by_cases g : j = i
      · simp [u,g]
      · simp [u,g,same j (by simp [g,hj])]

theorem all_finite [Nonempty I] (T : (I → Bool) → Y) :
    robust T ↔ ∀ E : Set I, E.Finite → Rec (read E) T := by
  constructor
  · intro r E fin
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro v w eq
    rcases (fibres _ _ _).mp eq with k|k
    · exact finite_edit r E fin v w k
    obtain ⟨i⟩ := ‹Nonempty I›
    refine (finite_edit r E fin v (fun j => !(w j)) k).trans ?_
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (r i) _ w
      ((fibres _ _ _).mpr (.inr fun _ _ => rfl))
  · exact fun h i => h _ (Set.finite_singleton i)

theorem finite_rigidity [Finite I] (T : (I → Bool) → Y) :
    robust T ↔ ∀ v w, T v = T w := by
  constructor
  · intro h v w
    exact finite_edit h Set.univ (Set.finite_univ) v w (by simp)
  · intro h i
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun v w _ => h v w

def anonymous (T : (I → Bool) → Y) :=
  ∀ v w, (∃ f : I ≃ I, ∀ i j, rel v i j = rel w (f i) (f j)) → T v = T w

theorem every_slot [Finite I] (T : (I → Bool) → Y) (a : anonymous T)
    (nontriv : ∃ v w, T v ≠ T w) (i : I) : ¬ Rec (read {i}) T := by
  classical
  intro dec
  have h : robust T := by
    intro j
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro v w k
    let f := Equiv.swap i j
    have rename (u : I → Bool) : T (u ∘ f) = T u :=
      a _ _ ⟨f,fun _ _ => rfl⟩
    have send (x : {u // u ∉ ({i} : Set I)}) : f x.val ∉ ({j} : Set I) := by
      intro eq
      have h1 : f x.val = j := eq
      have h2 : f i = j := by simp [f]
      exact x.property (f.injective (h1.trans h2.symm))
    rw [← rename v,← rename w]
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec
    funext x y
    exact congrFun (congrFun k ⟨f x.val,send x⟩) ⟨f y.val,send y⟩
  obtain ⟨v,w,e⟩ := nontriv
  exact e ((finite_rigidity T).mp h v w)

def split (v : I → Bool) := ∃ i j, v i ≠ v j

theorem no_named_choice (v : I → Bool) : split v ↔ ∃ i j, rel v i j = true := by
  simp [split,rel]

theorem collision (i j : I) (ne : i ≠ j) : ¬ Rec (read {i}) (@split I) := by
  classical
  intro dec
  let v : I → Bool := fun _ => false
  let w := fun k => decide (k = i)
  have same : read {i} v = read {i} w := by
    apply (fibres _ _ _).mpr
    left
    intro k hk
    have n : k ≠ i := hk
    simp [v,w,n]
  have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec v w same
  have yes : split w := ⟨i,j,by simp [w,Ne.symm ne]⟩
  obtain ⟨_,_,d⟩ := bad.mpr yes
  exact d rfl
end Loss
#print axioms Loss.finite_rigidity
#print axioms Loss.every_slot
#print axioms Loss.collision
#print axioms Loss.all_finite
