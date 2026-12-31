import Std
namespace Guard
-- The actual gate changes both input bits representing a given dual coefficient.
def transfer (p s : Bool) : Bool × Bool := (p ^^ (p ^^ s),s ^^ (p ^^ s))
theorem swap (p s : Bool) : transfer p s = (s,p) := by
  cases p <;> cases s <;> rfl
theorem undo (p s : Bool) : transfer (transfer p s).1 (transfer p s).2 = (p,s) := by
  simp [swap]

variable {I : Type}
def hub (edge : I → I → Prop) (R : I → Prop) (i : I) :=
  R i ∧ ∃ j k, j ≠ k ∧ edge i j ∧ edge i k ∧ R j ∧ R k
def gate (edge : I → I → Prop) (R : I → Prop) (i : I) :=
  R i ∧ (hub edge R i ∨ ∀ j, edge i j → ¬ hub edge R j)
def left (edge : I → I → Prop) (R : I → Prop) (i : I) :=
  R i ∧ ¬ gate edge R i

theorem nonblocking (edge : I → I → Prop) (R : I → Prop) (i : I) (h : R i) :
    ∃ j, gate edge R j := by
  by_cases e : ∃ j, hub edge R j
  · obtain ⟨j,r⟩ := e
    exact ⟨j,r.1,Or.inl r⟩
  · exact ⟨i,h,Or.inr (fun j _ a => e ⟨j,a⟩)⟩

theorem two (edge : I → I → Prop) (R : I → Prop) (i : I) :
    ¬ left edge (left edge R) i := by
  intro h
  apply h.2
  refine ⟨h.1,Or.inr ?_⟩
  intro j _ p
  obtain ⟨hj,k,l,neq,ek,el,hk,hl⟩ := p
  exact hj.2 ⟨hj.1,Or.inl ⟨hj.1,k,l,neq,ek,el,hk.1,hl.1⟩⟩

-- A deterministic invariant initial state can never emit a nonfixed actor.
variable {S : Type}
theorem memory (f : S → S) (out : S → I) (g : S → S) (h : I → I)
    (step : ∀ s, f (g s) = g (f s)) (symm : ∀ s, out (g s) = h (out s))
    (s : S) (fix : g s = s) (run : Nat → S) (start : run 0 = s)
    (advance : ∀ n, run (n+1) = f (run n)) :
    ∀ n, h (out (run n)) = out (run n) := by
  have H : ∀ n, g (run n) = run n := by
    intro n
    induction n with
    | zero => rw [start,fix]
    | succ n ih => rw [advance,← step,ih]
  intro n
  rw [← symm,H]

#print axioms swap
#print axioms undo
#print axioms nonblocking
#print axioms two
#print axioms memory
end Guard
