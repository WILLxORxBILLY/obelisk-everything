import Std
namespace Leaf
variable {A : Type}
def run (f : A → A) (x : A) : Nat → A
  | 0 => x
  | n+1 => f (run f x n)

theorem add (f : A → A) (x : A) (n m : Nat) :
    run f (run f x n) m = run f x (n+m) := by
  induction m with
  | zero => rfl
  | succ m ih => exact congrArg f ih

-- A unique site is reached on precisely the two consecutive darts at a leaf.
def hits (f : A → A) (u v : A) :=
  ∀ x, ∃ n, run f x n = u ∨ run f x n = v

-- No finiteness hypothesis. Once every start reaches v, v is periodic.
-- Injectivity pulls every x onto its finite forward orbit.
theorem bounded (f : A → A) (h : ∀ x y, f x = f y → x = y)
    (u v : A) (leaf : f u = v) (p : hits f u v) :
    ∃ k : Nat, 0 < k ∧ run f v k = v ∧ ∀ x, ∃ i < k, run f v i = x := by
  have reach (x : A) : ∃ n, run f x n = v := by
    obtain ⟨n,t|t⟩ := p x
    · exact ⟨n+1,by rw [run,t,leaf]⟩
    · exact ⟨n,t⟩
  obtain ⟨m,r⟩ := reach (f v)
  have period : run f v (m+1) = v := by
    rw [Nat.add_comm,← add]; exact r
  refine ⟨m+1,Nat.succ_pos _,period,?_⟩
  intro x
  obtain ⟨n,e⟩ := reach x
  induction n generalizing x with
  | zero => exact ⟨0,Nat.succ_pos _,e.symm⟩
  | succ n ih =>
    have t : run f (f x) n = v := by
      change run f (run f x 1) n = v
      rw [add,Nat.add_comm]; exact e
    obtain ⟨i,b,g⟩ := ih (f x) t
    cases i with
    | zero => exact ⟨m,Nat.lt_succ_self _,h _ _ (period.trans g)⟩
    | succ i => exact ⟨i,by omega,h _ _ g⟩

theorem service (f : A → A) (h : ∀ x y, f x = f y → x = y)
    (u v : A) (leaf : f u = v) :
    hits f u v ↔ ∀ x y : A, ∃ n, run f x n = y := by
  constructor
  · intro p x y
    obtain ⟨_,_,_,cover⟩ := bounded f h u v leaf p
    obtain ⟨j,_,g⟩ := cover y
    obtain ⟨i,t|t⟩ := p x
    · exact ⟨i+1+j,by rw [← add,run,t,leaf,g]⟩
    · exact ⟨i+j,by rw [← add,t,g]⟩
  · intro p x
    obtain ⟨n,e⟩ := p x v
    exact ⟨n,Or.inr e⟩
#print axioms bounded
#print axioms service
end Leaf
