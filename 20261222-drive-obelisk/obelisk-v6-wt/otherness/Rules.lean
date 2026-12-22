import Otherness
import ObeliskV6.Bridges.DistinctionGroup

/-! A correspondence between the name-free pair rules and the four existing
names. This is a reading of the names, not a postulate of four physical states. -/
namespace Otherness.Rules
open ObeliskV6.Bridges.DistinctionGroup (Name toG onIs onBoth)
variable {A : Type}

def invariantUnder (D : A → A → Prop) (f : A → A → Bool) : Prop :=
  ∀ e : Equiv.Perm A, (∀ x y, D (e x) (e y) ↔ D x y) → ∀ x y, f (e x) (e y) = f x y

open Classical in
noncomputable def rule (D : A → A → Prop) (p : Bool × Bool) (x y : A) :=
  if D x y then p.2 else p.1

/-- For an arbitrary irreflexive relation, its truth value exhausts invariant
Boolean tests on pairs exactly when the relation means inequality.
Nonempty off-diagonal support is needed separately to count four rules. -/
theorem exhaustive_iff (D : A → A → Prop) (irr : ∀ x, ¬ D x x) :
    (∀ f : A → A → Bool, invariantUnder D f → ∃ p, f = rule D p) ↔
      (∀ x y, D x y ↔ x ≠ y) := by
  classical
  constructor
  · intro h
    let f := fun x y : A => if x = y then true else false
    have hn : invariantUnder D f := by
      intro e _ x y
      simp [f, e.injective.eq_iff]
    obtain ⟨p,hp⟩ := h f hn
    intro x y
    constructor
    · rintro hd rfl
      exact irr _ hd
    · intro ne
      by_contra miss
      have a : f x x = f x y := by rw [hp]; simp [rule,irr,miss]
      simp [f,ne] at a
  · intro hd f hf
    have inv : neutral f := by
      intro e
      exact hf e (by intro x y; simp only [hd, ne_eq, e.injective.eq_iff])
    by_cases ex : ∃ x y : A, x ≠ y
    · obtain ⟨a,b,ab⟩ := ex
      obtain ⟨p,hp,_⟩ := (pair_classification ab f).mp inv
      refine ⟨p, ?_⟩
      rw [hp]
      funext x y
      by_cases eq : x = y <;> simp [interpret,rule,hd,eq]
    · by_cases ha : Nonempty A
      · obtain ⟨a⟩ := ha
        refine ⟨(f a a,false), ?_⟩
        funext x y
        have hxa : x = a := Classical.byContradiction (fun n => ex ⟨x,a,n⟩)
        have hya : y = a := Classical.byContradiction (fun n => ex ⟨y,a,n⟩)
        subst x; subst y
        simp [rule,irr]
      · exact ⟨(false,false), by funext x; exact (ha ⟨x⟩).elim⟩

def nameOf : Bool × Bool → Name
  | (true,false) => .is
  | (false,true) => .isNot
  | (true,true) => .both
  | (false,false) => .neither

theorem code_inverse (p : Bool × Bool) : toG (nameOf p) = p := by
  rcases p with ⟨a,b⟩
  cases a <;> cases b <;> rfl

theorem name_inverse (n : Name) : nameOf (toG n) = n := by cases n <;> rfl

/-- For the inequality reading and any two distinct witnesses, every
renaming-invariant binary Boolean predicate has exactly one of the four names. -/
theorem exactly_four {a b : A} (ab : a ≠ b) (f : A → A → Bool) :
    neutral f ↔ ∃! n : Name, f = interpret (toG n) := by
  constructor
  · intro h
    obtain ⟨p,hp,uniq⟩ := (pair_classification ab f).mp h
    refine ⟨nameOf p, by simpa only [code_inverse] using hp, ?_⟩
    intro m hm
    rw [← uniq (toG m) hm, name_inverse]
  · rintro ⟨n,rfl,_⟩
    exact interpret_neutral _

theorem dualities (n : Name) :
    toG (onIs n) = ((toG n).2,(toG n).1) ∧
    toG (onBoth n) = (!(toG n).2,!(toG n).1) ∧
    toG (onIs (onBoth n)) = (!(toG n).1, !(toG n).2) := by
  cases n <;> decide

/-- A single nonconstant neutral Boolean pair test is either equality or
inequality. No observer, preferred pair, orientation or metric is selected. -/
theorem one_question {a b : A} (ab : a ≠ b) (f : A → A → Bool)
    (inv : neutral f) (varies : ∃ x y u v, f x y ≠ f u v) :
    f = interpret (toG .is) ∨ f = interpret (toG .isNot) := by
  classical
  obtain ⟨n,h,_⟩ := (exactly_four ab f).mp inv
  obtain ⟨x,y,u,v,hne⟩ := varies
  cases n with
  | is => exact Or.inl h
  | isNot => exact Or.inr h
  | both => simp [h,interpret,toG] at hne
  | neither => simp [h,interpret,toG] at hne

end Otherness.Rules
#print axioms Otherness.Rules.exhaustive_iff
#print axioms Otherness.Rules.code_inverse
#print axioms Otherness.Rules.name_inverse
#print axioms Otherness.Rules.exactly_four
#print axioms Otherness.Rules.dualities
#print axioms Otherness.Rules.one_question
