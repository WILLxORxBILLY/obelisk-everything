/-
Descend.lean -- a copy and everything made from it: is there more in it than its place in the trace? Lean 4.15.0 core only. No `sorry`. Any size.
Record as in Twice.lean: every act adds an entry, a repeat too. An act names two PLACES, so it can use the copy instead of the original.
-/
import Twice
namespace Descend
open Remember Twice
/-- two runs that differ only in which of several equal entries each act used -/
inductive Alike (k : Nat) : List (Nat × Nat) → List (Nat × Nat) → Prop where
  | nil : Alike k [] []
  | act {a a' p p'} : Alike k a a' → nth (build k a) p.1 = nth (build k a') p'.1 → nth (build k a) p.2 = nth (build k a') p'.2 → Alike k (p :: a) (p' :: a')
/-- **Using the copy instead of the original changes no entry.** The two records are the same list of derivations. -/
theorem same_record (k : Nat) : ∀ {a a'}, Alike k a a' → build k a = build k a' := by
  intro a a' h
  induction h with
  | nil => rfl
  | act _ e1 e2 ih => rw [ih] at e1 e2; simp only [build]; rw [ih, e1, e2]
/-- **Entry k + n is act n and nothing else:** its derivation is read off the n-th act. So what tells two equal entries apart is their place in the trace. -/
theorem entry_is_act (k : Nat) (a : List (Nat × Nat)) (p : Nat × Nat) : (build k (p :: a)).length = k + a.length + 1 ∧
    nth (build k (p :: a)) (build k a).length = .made (nth (build k a) p.1) (nth (build k a) p.2) := by
  have len : ∀ a : List (Nat × Nat), (build k a).length = k + a.length := by
    intro a; induction a with
    | nil => simp [build]
    | cons q a ih => simp [build, ih]; omega
  refine ⟨by rw [len]; rfl, ?_⟩
  simp [build, nth]
/-- x, y; [x, y] at place 2 and again at place 3; then y acts on place 2 or on place 3 -/
theorem example_alike : build 2 [(3, 1), (0, 1), (0, 1)] = build 2 [(2, 1), (0, 1), (0, 1)] := by decide
#print axioms same_record
#print axioms entry_is_act
#print axioms example_alike
end Descend
