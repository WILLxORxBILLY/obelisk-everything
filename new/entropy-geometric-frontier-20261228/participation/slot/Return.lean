import Slot

/-! A known shortest word is a bijective register of answers. In a
forward crossing the right answer moves left unchanged. The left
answer moves right masked only by the old right answer. -/
set_option autoImplicit false
namespace TurnSlot
variable {V : Type} (P : Space V) (w : List V)

theorem read_back (D : LinearData P (run P w)) (x : V) :
    run P w (combination P w (coeff P w x)) = x := by
  rw [← displacement,D.linear,D.poly]

theorem all_patterns (ind : Independent P w)
    (D : LinearData P (run P w)) (s : List Bool) (len : s.length = w.length) :
    coeff P w (run P w (combination P w s)) = s := by
  apply ind _ _ (coeff_length P w _) len
  rw [← displacement,D.poly]

theorem register (ind : Independent P w) (D : LinearData P (run P w)) :
    ∀ s : List Bool, s.length = w.length → ∃ x, coeff P w x = s ∧ ∀ y, coeff P w y = s → y = x := by
  intro s len
  refine ⟨run P w (combination P w s), all_patterns P w ind D s len, ?_⟩
  intro x eq
  rw [← eq,read_back P w D]

variable {K : V → V}
theorem crossing_bits (D : LinearData P K) (alt : ∀ a, P.B a a = false)
    (x y v : V) :
    P.B (turn P x y) (turn P x v) = P.B y v ∧
    P.B x v = (P.B x (turn P y v) ^^ (P.B x y && P.B y v)) := by
  have left (a b c : V) : P.B (P.add a b) c = (P.B a c ^^ P.B b c) := by
    rw [D.symm,D.right,D.symm c a,D.symm c b]
  unfold turn
  cases h : P.B x y <;> cases e : P.B x v <;> cases j : P.B y v <;>
    simp [left,D.right,alt,D.symm y x,h,e,j]

/-- Each crossed edge contributes a known XOR if the inner original
bits have been read. The flags may vary arbitrarily along the route. -/
def transport (x : Bool) : List (Bool × Bool) → Bool
  | [] => x
  | (b,y)::l => transport (x ^^ (b && y)) l

theorem unmask (l : List (Bool × Bool)) (x : Bool) :
    transport x l = (x ^^ transport false l) := by
  induction l generalizing x with
  | nil => simp [transport]
  | cons a l ih =>
    obtain ⟨b,y⟩ := a
    rw [transport,transport,ih,ih (false ^^ (b && y))]
    cases x <;> cases b <;> cases y <;> cases transport false l <;> rfl

#print axioms read_back
#print axioms all_patterns
#print axioms register
#print axioms crossing_bits
#print axioms unmask
end TurnSlot
