import Occurrence
open Origin Motion Occurrence
namespace Guard
variable {V : Type} (M : Rows V)
def prod (a x : V) := if M.B x a then M.add x a else M.z

theorem nonzero (a x : V) (h : M.B x a = true) : M.add x a ≠ M.z := by
  intro f
  have g := (cancel M x a).mp f
  rw [g,M.alt] at h
  contradiction

theorem sandwich (a b : V) (ha : a ≠ M.z) (hb : b ≠ M.z) :
    (∀ x, prod M a (prod M b (prod M a x)) = M.z) ↔ M.B a b = true := by
  rw [← Occurrence.otherness M a b ha hb]
  unfold pairTest Possible
  rw [not_exists]
  apply forall_congr'
  intro x
  have miss (u v : V) (e : M.B v u = false) : prod M u v = M.z := by simp [prod,e]
  have empty (u : V) : prod M u M.z = M.z := by simp [prod,M.empty]
  have pos (u v : V) (e : M.B v u = true) : prod M u v = turn M u v := by simp [prod,turn,e]
  simp only [Runs]
  cases e : M.B x a with
  | false => simp [miss _ _ e, empty]
  | true =>
    rw [pos _ _ e]
    cases f : M.B (turn M a x) b with
    | false => simp [miss _ _ f, empty]
    | true =>
      rw [pos _ _ f]
      cases g : M.B (turn M b (turn M a x)) a with
      | false => simp [miss _ _ g]
      | true => simp [prod,g,nonzero M _ _ g]

-- The first test on a whole half must be that half's own test.
theorem first (a b : V) (ha : a ≠ M.z)
    (all : ∀ x, M.B x a = true → M.B x b = true) : a = b := by
  apply nested M _ _ ha
  intro x eq
  rw [fixed] at eq ⊢
  cases g : M.B x a with
  | false => rfl
  | true => have f := all x g; rw [eq] at f; contradiction

theorem pure (a : V) (ha : a ≠ M.z) (w : List V)
    (all : ∀ x, M.B x a = true → Runs M x w) : ∀ b ∈ w, b = a := by
  induction w with
  | nil => simp
  | cons c t ih =>
    have g := first M a c ha (fun x hx =>
      (show M.B x c = true ∧ Runs M (turn M c x) t from all x hx).1)
    subst c
    have h (x : V) (hx : M.B x a = true) : Runs M x t := by
      have hit : M.B (turn M a x) a = true := by simp [turn,hx,M.lin,M.alt]
      have r := all (turn M a x) hit
      rw [Runs, double_turn] at r
      exact r.2
    intro b hb
    rcases List.mem_cons.mp hb with e|e
    · exact e
    · exact ih h b e

#print axioms sandwich
#print axioms pure
end Guard
