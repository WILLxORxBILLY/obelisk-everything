import Std
set_option autoImplicit false
namespace Relay
variable {α : Type}

def steps (f : α → α) (x : α) : Nat → α
  | 0 => x
  | k + 1 => f (steps f x k)

-- A finite carrier has a list containing every point (duplicates allowed).
theorem repeatPoint (f : α → α) (x : α) (L : List α)
    (inc : ∀ i, steps f x i ∈ L) :
    ∃ i j : Nat, i < j ∧ steps f x i = steps f x j := by
  induction L generalizing x with
  | nil => simpa using inc 0
  | cons h t ih =>
    by_cases hit : ∃ i, steps f x i = h
    · obtain ⟨i,hi⟩ := hit
      have shift (k : Nat) : steps f (steps f x (i+1)) k = steps f x (i+1+k) := by
        induction k with
        | zero => rfl
        | succ k hk => simp only [steps] at hk ⊢;rw [hk];rfl
      by_cases again : ∃ j, i < j ∧ steps f x j = h
      · obtain ⟨j,jg,he⟩ := again
        exact ⟨i,j,jg,hi.trans he.symm⟩
      have part : ∀ k, steps f (steps f x (i+1)) k ∈ t := by
        intro k
        rw [shift]
        exact (List.mem_cons.mp (inc _)).resolve_left (fun eq => again ⟨_,by omega,eq⟩)
      obtain ⟨a,b,ab,eq⟩ := ih _ part
      rw [shift,shift] at eq
      exact ⟨_,_,by omega,eq⟩
    · exact ih x (fun i => (List.mem_cons.mp (inc i)).resolve_left (fun e => hit ⟨i,e⟩))

theorem powered (f : α → α) (x : α) (L : List α)
    (inc : ∀ y, y ∈ L) (inj : Function.Injective f) :
    ∃ p : Nat, 0 < p ∧ steps f x p = x := by
  obtain ⟨i,j,lt,eq⟩ := repeatPoint f x L (fun _ => inc _)
  induction i generalizing j with
  | zero => exact ⟨j,lt,eq.symm⟩
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j => exact ih (j:=j) (by omega) (inj eq)

-- U and V here act on the finite observer when the signed bank has
-- completed one four-hit loop. The suffix may itself include any readout.
theorem opposed {β : Type} (u v : α → α) (x : α)
    (L : List α) (inc : ∀ y, y ∈ L)
    (a : Function.Injective u) (b : Function.Injective v) (suffix : α → β) :
    ∃ p q : Nat, 0 < p ∧ 0 < q ∧
      suffix (steps v (steps u x p) q) = suffix x ∧
      suffix (steps u (steps v x q) p) = suffix x := by
  obtain ⟨p,hp,A⟩ := powered u x L inc a
  obtain ⟨q,hq,B⟩ := powered v x L inc b
  exact ⟨p,q,hp,hq,by rw [A,B],by rw [B,A]⟩
#print axioms repeatPoint
#print axioms powered
#print axioms opposed
end Relay
