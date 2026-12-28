import Flat

/-! The Fifteen Distinctions Theorem. These are all the forced edges
of the nine Obelisk trials on the entire infinite set of histories. -/
namespace ChangeQuestion.Graph
open Return Record Conflict Boundary Overlap
set_option autoImplicit false
abbrev Word := List I

inductive Forward : Word → Word → Prop where
  | first (i : I) : Forward [] [i]
  | second {i j : I} : i ≠ j → Forward [] [i,j]
  | side {i j : I} : i ≠ j → Forward [j] [i,j]

def Edge (u v : Word) := Forward u v ∨ Forward v u

variable {u v w r : Word}
theorem reverse (h : Edge u v) : Edge v u := Or.symm h

theorem direct (h : Forward u v) : Apart Nine u v := by
  rintro ⟨S,M,s,e,g⟩
  have d := (given M s).mp e
  cases h with
  | first i => exact Three.first d i g
  | second a => exact Three.second d a g
  | side a => exact Three.apart d a g

theorem only_name : ∀ i j k l : I, i ≠ j → j ≠ k → i ≠ k → l ≠ k → l ≠ i → l = j := by
  have a : ∀ i j k l : Fin 3, (i ≠ j ∧ j ≠ k ∧ i ≠ k ∧ l ≠ k ∧ l ≠ i) → l=j := by decide +kernel
  exact fun i j k l b c d e f => a i j k l ⟨b,c,d,e,f⟩

theorem sign {i j : I} (a : Nine u i j true) (b : Nine v i j false) :
    ∃ k, j ≠ k ∧ v = [j,k] ∧ (u=[] ∨ u=[k]) := by
  cases b with
  | twice =>
    cases a with
    | first _ _ _ h _ _ => contradiction
    | mid _ _ _ _ h _ => contradiction
  | last l k p e f g =>
    refine ⟨k,e,rfl,?_⟩
    cases a with
    | first => exact .inl rfl
    | mid q _ _ h _ d =>
      right
      rw [only_name _ _ _ _ e f g h d]

theorem shape (a : Opposite Nine u v) :
    (∃ i j, i ≠ j ∧ v=[i,j] ∧ (u=[] ∨ u=[j])) ∨
    (∃ i j, i ≠ j ∧ u=[i,j] ∧ (v=[] ∨ v=[j])) := by
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := a
  · exact .inl ⟨j,sign a b⟩
  · exact .inr ⟨j,sign b a⟩

theorem ends {i j : I} (d : i ≠ j) (a : v ++ w = [i,j])
    (b : u ++ w = [] ∨ u ++ w = [j]) : Forward u v := by
  cases w with
  | nil =>
    simp only [List.append_nil] at a b
    subst v
    rcases b with rfl|rfl
    · exact .second d
    · exact .side d
  | cons t w =>
    have h := congrArg List.length a
    simp only [List.length_append,List.length_cons,List.length_nil] at h
    have e : u ++ t::w = [j] := b.resolve_left (by simp)
    have l := congrArg List.length e
    simp only [List.length_append,List.length_cons,List.length_nil] at l
    obtain rfl : u = [] := List.length_eq_zero_iff.mp (by omega)
    obtain rfl : w = [] := List.length_eq_zero_iff.mp (by omega)
    cases v with
    | nil => simp at a
    | cons k v =>
      obtain rfl : v = [] := List.length_eq_zero_iff.mp (by simp only [List.length_cons,List.length_nil] at h; omega)
      exact .first k

theorem shift (a : Opposite Nine (u ++ w) (v ++ w)) : Edge u v := by
  rcases shape a with ⟨_,_,d,e,f⟩|⟨_,_,d,e,f⟩
  · exact .inl (ends d e f)
  · exact .inr (ends d e f)

theorem nested (n : Nat) (a : Opposite Nine (u ++ w) (u ++ power r n ++ w)) :
    Edge u (u ++ r) := by
  cases n with
  | zero =>
    simp only [power_zero,List.append_nil] at a
    rcases shape a with ⟨_,_,_,e,f⟩|⟨_,_,_,e,f⟩ <;> simp [e] at f
  | succ n =>
    rw [power_succ,← List.append_assoc] at a
    have l : (u ++ w).length ≤ (u ++ r ++ power r n ++ w).length := by
      simp only [List.length_append]; omega
    rcases shape a with ⟨i,j,d,e,f⟩|⟨i,j,d,e,f⟩
    · rw [List.append_assoc] at e
      have pre : (u ++ r ++ power r n ++ w) = [i,j] := by simpa [List.append_assoc] using e
      have un : u=[] := by
        cases u with
        | nil => rfl
        | cons k u =>
          simp at f pre
          exact (d (pre.1.symm.trans f.1)).elim
      subst u
      have nz : r ≠ [] := by
        intro eq
        subst r
        have z : power ([] : Word) n = [] := List.length_eq_zero_iff.mp (by simp)
        rw [z] at pre
        simp at pre f
        simp [pre] at f
      cases r with
      | nil => contradiction
      | cons x r =>
        cases r with
        | nil => exact .inl (.first x)
        | cons y r =>
          simp at pre
          obtain ⟨rfl,rfl,rfl,_⟩ := pre
          exact .inl (.second d)
    · rw [e] at l
      rcases f with eq|eq <;> rw [eq] at l <;> simp at l

theorem consistent : ∀ w i j, Nine w i j true → ¬ Nine w i j false :=
  Flat.local_consistency Nine split_ok.1

theorem exactly (u v : Word) : Apart Nine u v ↔ Edge u v := by
  constructor
  · intro a
    by_cases e : List.IsPrefix u v
    · obtain ⟨r,rfl⟩ := e
      obtain ⟨w,n,_,h⟩ := (nested_apart Nine consistent u r).mp a
      exact nested n h
    by_cases f : List.IsPrefix v u
    · obtain ⟨r,rfl⟩ := f
      obtain ⟨w,n,_,h⟩ := (nested_apart Nine consistent v r).mp (apart_reverse Nine a)
      exact reverse (nested n h)
    obtain ⟨w,h⟩ := (incomparable_apart Nine consistent e f).mp a
    exact shift h
  · rintro (h|h)
    · exact direct h
    · exact apart_reverse Nine (direct h)

end ChangeQuestion.Graph
#print axioms ChangeQuestion.Graph.reverse
#print axioms ChangeQuestion.Graph.direct
#print axioms ChangeQuestion.Graph.only_name
#print axioms ChangeQuestion.Graph.sign
#print axioms ChangeQuestion.Graph.shape
#print axioms ChangeQuestion.Graph.ends
#print axioms ChangeQuestion.Graph.shift
#print axioms ChangeQuestion.Graph.nested
#print axioms ChangeQuestion.Graph.consistent
#print axioms ChangeQuestion.Graph.exactly
