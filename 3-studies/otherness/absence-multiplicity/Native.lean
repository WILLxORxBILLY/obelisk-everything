import Pattern
open Absence
namespace Native
-- A table of actual positions, with no missing positions inserted.
inductive Name (I : Type) where
  | anchor : Bool → Name I
  | item : I → Name I
  | test : {v : I → Bool // ∃ i, v i = true} → Bool → Name I
open Name
variable {I : Type}
def B : Name I → Name I → Bool
  | anchor a, anchor b => decide (a ≠ b)
  | anchor _, test _ b | test _ b, anchor _ => b
  | item i, test v _ | test v _, item i => v.val i
  | _,_ => false

theorem sym (a b : Name I) : B a b = B b a := by
  cases a <;> cases b <;> simp [B,ne_comm]
theorem alt (a : Name I) : B a a = false := by cases a <;> simp [B]

abbrev left (I : Type) : Name I := anchor false
abbrev right (I : Type) : Name I := anchor true
theorem missing (i : I) : Missing B (left I) (right I) (item i) := by
  rintro ⟨y,k⟩
  have a := k (left I)
  have b := k (right I)
  cases y with
  | anchor c => cases c <;> contradiction
  | item _ => contradiction
  | test v _ =>
    obtain ⟨j,h⟩ := v.property
    have e := k (item j)
    change v.val j = false at e
    rw [h] at e
    contradiction

theorem all_failures (x : Name I) :
    Missing B (left I) (right I) x ↔ ∃ i, x = item i := by
  constructor
  · intro f
    cases x with
    | item i => exact ⟨i,rfl⟩
    | anchor a =>
      exfalso
      apply f
      refine ⟨anchor (!a),?_⟩
      intro t
      cases t with
      | anchor b => cases a <;> cases b <;> rfl
      | item _ => rfl
      | test _ b => cases b <;> rfl
    | test v a =>
      exfalso
      apply f
      refine ⟨test v (!a),?_⟩
      intro t
      cases t with
      | anchor b => cases a <;> cases b <;> rfl
      | item j => simp [required,gap,B]
      | test _ b => cases b <;> rfl
  · rintro ⟨i,rfl⟩
    exact missing i

theorem realizes (v : I → Bool) :
    ∃ t : Name I, ∀ i, required B (left I) (right I) (item i) t = v i := by
  by_cases h : ∃ i, v i = true
  · refine ⟨test ⟨v,h⟩ false,?_⟩
    intro i
    simp [required,gap,B]
  · by_cases n : Nonempty I
    · obtain ⟨j⟩ := n
      refine ⟨item j,?_⟩
      intro i
      cases e : v i
      · rfl
      · exact False.elim (h ⟨i,e⟩)
    · exact ⟨left I,fun i => False.elim (n ⟨i⟩)⟩

theorem distinct_items (i j : I) (ne : i ≠ j) :
    ∃ t : Name I, B t (item i) ≠ B t (item j) := by
  classical
  exact ⟨test ⟨fun x => decide (i = x),i,by simp⟩ false,by simp [B,ne]⟩
end Native
#print axioms Native.sym
#print axioms Native.alt
#print axioms Native.all_failures
#print axioms Native.realizes
#print axioms Native.distinct_items
