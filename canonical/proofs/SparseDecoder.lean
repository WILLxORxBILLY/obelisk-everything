import Std

namespace SparseDecoder

abbrev Row (α : Type) := (α → Bool) × Bool

def select {α : Type} (x : α) (b : Bool) (rs : List (Row α)) :=
  rs.filter (fun r => r.1 x == b)

def mux (x yes no : Bool) := no ^^ (x && (yes ^^ no))

theorem mux_correct (x yes no : Bool) :
    mux x yes no = if x then yes else no := by
  cases x <;> cases yes <;> cases no <;> decide

def full {α : Type} : List α → List (Row α) → (α → Bool) → Bool
  | [], rs, _ => (rs.head?.map Prod.snd).getD false
  | x::xs, rs, input => mux (input x)
      (full xs (select x true rs) input) (full xs (select x false rs) input)

def sparse {α : Type} : List α → List (Row α) → (α → Bool) → Bool
  | [], rs, _ => (rs.head?.map Prod.snd).getD false
  | _::_, [], _ => false
  | x::xs, r::rs, input => mux (input x)
      (sparse xs (select x true (r::rs)) input) (sparse xs (select x false (r::rs)) input)

theorem full_empty {α : Type} (xs : List α) (input : α → Bool) :
    full xs [] input = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [full, select, ih, mux]

theorem prune {α : Type} (xs : List α) (rs : List (Row α)) (input : α → Bool) :
    sparse xs rs input = full xs rs input := by
  induction xs generalizing rs with
  | nil => rfl
  | cons x xs ih =>
    cases rs with
    | nil => rw [full_empty, sparse]
    | cons r rs => simp only [sparse, full, ih]

theorem correct {α : Type} (xs : List α) (rs : List (Row α)) (input : α → Bool)
    (answer : Bool) (present : (input, answer) ∈ rs)
    (covers : ∀ r ∈ rs, (∀ x ∈ xs, r.1 x = input x) → r.2 = answer) :
    sparse xs rs input = answer := by
  rw [prune]
  induction xs generalizing rs with
  | nil =>
    cases rs with
    | nil => simp at present
    | cons r rs =>
      exact covers r (by simp) (by simp)
  | cons x xs ih =>
    have here : (input, answer) ∈ select x (input x) rs := by
      simp [select, present]
    have rest : ∀ r ∈ select x (input x) rs, (∀ y ∈ xs, r.1 y = input y) → r.2 = answer := by
      intro r hr ha
      simp only [select, List.mem_filter, beq_iff_eq] at hr
      apply covers r hr.1
      intro y hy
      rcases List.mem_cons.mp hy with h | h
      · subst y
        exact hr.2
      · exact ha y h
    have step := ih _ here rest
    rw [full, mux_correct]
    cases h : input x <;> simp [h] at step ⊢ <;> exact step

#print axioms prune
#print axioms correct
end SparseDecoder
